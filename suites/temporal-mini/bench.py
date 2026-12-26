#!/usr/bin/env python3
"""Temporal Mini seq3. All builds and logs live in a private working directory."""
import argparse
from contextlib import chdir
import hashlib
import os
from pathlib import Path
import platform
import resource
import shutil
import statistics
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
SRC = HERE.parents[2]
KORU = SRC / "koru"
REF = Path(os.environ.get("BLOOD_BENCHMARKS", SRC / "blood-benchmarks")).resolve()
LANGS = ("koru", "blood", "go")
MODES = ("in-mem", "buffered", "fsync")
WAL = Path("seq3.wal")


def build():
    upstream = REF / "benches/temporal-mini"
    blood = os.environ.get("BLOOD") or shutil.which("blood") or Path.home() / ".blood/bin/blood"
    koruc = os.environ.get("KORUC", KORU / "zig-out/bin/koruc")
    os.environ.setdefault("KORU_STDLIB", str(KORU / "koru_std"))
    os.environ.setdefault("BLOOD_JOBS", "2")
    shutil.copy(HERE / "seq3.k", ".")
    shutil.copytree(upstream / "blood", "source")
    print("Blood benchmark checkout", subprocess.check_output(
        ["git", "-C", REF, "rev-parse", "HEAD"], text=True).strip(), flush=True)
    subprocess.run([blood, "--version"], check=True)
    subprocess.run(["go", "version"], check=True)
    subprocess.run([koruc, "build", "seq3.k", "-O", "ReleaseFast", "-o", "koru"], check=True)
    subprocess.run([blood, "--db", Path.cwd() / "db", "build", "bflow.main", "--release",
                    "-o", Path.cwd() / "blood"], cwd="source", check=True)
    subprocess.run(["go", "build", "-o", Path.cwd() / "go", "."],
                   cwd=upstream / "go", check=True)


def invoke(lang, mode, count, batch):
    disk = mode != "in-mem"
    WAL.unlink(missing_ok=True)
    cmd = ["./" + lang]
    if lang == "koru":
        cmd += [mode, str(count), str(batch)]
    else:
        cmd += ["bench", "--mode", mode, "--workflows", str(count),
                "--steps", "3", "--batch", str(batch), "--wal", str(WAL)]
    before = resource.getrusage(resource.RUSAGE_CHILDREN)
    start = time.perf_counter_ns()
    if lang == "koru" and disk:
        with WAL.open("xb") as out:
            p = subprocess.run(cmd, stdout=out, stderr=subprocess.PIPE)
    else:
        p = subprocess.run(cmd, capture_output=True)
    wall = (time.perf_counter_ns() - start) / 1e6
    after = resource.getrusage(resource.RUSAGE_CHILDREN)
    summary, other = (p.stderr, p.stdout) if lang == "koru" else (p.stdout, p.stderr)
    if p.returncode or other or WAL.exists() != disk:
        raise RuntimeError((cmd, p.returncode, p.stderr[:512], p.stdout and p.stdout[:512]))
    return summary, (wall, 1000 * (after.ru_utime - before.ru_utime),
                     1000 * (after.ru_stime - before.ru_stime))


def verify(count, batch):
    # One oracle for every mode. Compare the entire log, including all CRCs.
    expected, _ = invoke("go", "fsync", count, batch)
    log = WAL.read_bytes()
    prefix = (f"mode=fsync steps=3 workflows={count} batch={batch} replay=0 "
              f"events={count * 8} wal_bytes={len(log)} commits={(count+batch-1)//batch} checksum=")
    if not expected.startswith(prefix.encode()) or not expected[len(prefix):].strip().isdigit():
        raise RuntimeError(expected)
    summaries = {}
    for mode in MODES:
        summaries[mode] = expected.replace(b"mode=fsync", b"mode=" + mode.encode())
        for lang in LANGS:
            got, _ = invoke(lang, mode, count, batch)
            if got != summaries[mode] or (mode != "in-mem" and WAL.read_bytes() != log):
                raise RuntimeError((lang, mode, "failed parity", got, summaries[mode]))
            if lang == "koru" and mode == "fsync":
                for reader in ("./blood", "./go"):
                    subprocess.run([reader, "verify-wal", WAL], check=True)
    print("PASS", expected.decode().strip(), "sha256", hashlib.sha256(log).hexdigest(), flush=True)
    return summaries, log


def measure(batch, rounds):
    summaries, log = verify(10000, batch)
    if not rounds:
        return
    samples = {(lang, mode): [] for mode in MODES for lang in LANGS}
    cases = list(samples)
    # Alternate forward and reverse sweeps. Verification stays outside each timer.
    for i in range(rounds):
        for lang, mode in (cases if i % 2 == 0 else reversed(cases)):
            got, timing = invoke(lang, mode, 10000, batch)
            if got != summaries[mode] or (mode != "in-mem" and WAL.read_bytes() != log):
                raise RuntimeError((i, lang, mode, "failed timed parity"))
            samples[lang, mode].append(timing)
    print(f"batch={batch} rounds={rounds}   median ms (whole process)")
    print("mode        language    wall     user      sys    wall min..max")
    for (lang, mode), rows in samples.items():
        wall, user, system = map(statistics.median, zip(*rows))
        print(f"{mode:11} {lang:8} {wall:7.2f}  {user:7.2f}  {system:7.2f}"
              f"    {min(rows)[0]:.2f}..{max(rows)[0]:.2f}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rounds", type=int, default=6, help="0 for verification only")
    args = parser.parse_args()
    if args.rounds < 0 or sys.byteorder != "little" or sys.maxsize < 2**63 - 1:
        parser.error("requires nonnegative rounds and a little-endian 64-bit host")
    with tempfile.TemporaryDirectory(prefix="seq3-") as tmp, chdir(tmp):
        build()
        print(platform.system(), platform.machine(), "local measurements only", flush=True)
        if sys.platform == "darwin":
            print("Different sync requests: Koru fsync, Blood and Go request F_FULLFSYNC.", flush=True)
        verify(251, 250)  # A complete batch followed by one short batch.
        print("Starting load", os.getloadavg(), flush=True)
        for size in (250, 1000):
            measure(size, args.rounds)
        print("Ending load", os.getloadavg())
