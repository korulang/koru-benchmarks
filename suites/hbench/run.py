#!/usr/bin/env python3
"""Run the pinned hbench harness with Koru as an additional cold-process target."""
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
COMPILER = HERE.parents[2] / "koru"
KORUC = os.environ.get("KORUC", str(COMPILER / "zig-out/bin/koruc"))
MODE = os.environ.get("HBENCH_OPT", "ReleaseFast")
sys.dont_write_bytecode = True
from reference.scripts import run as upstream


def build(source, dest):
    # koruc writes into its working directory. Retain only the measured program.
    with tempfile.TemporaryDirectory(dir=dest.parent) as tmp:
        name = source.parent.name + ".k"
        shutil.copyfile(source, Path(tmp) / name)
        os.environ.setdefault("KORU_STDLIB", str(COMPILER / "koru_std"))
        compiler = shutil.which(KORUC)
        if not compiler:
            raise SystemExit(f"Compiler missing: {KORUC}")
        proc = subprocess.run([str(Path(compiler).resolve()), "build", name, "-O" + MODE],
                              cwd=tmp, timeout=int(os.getenv("KORU_BENCH_TIMEOUT", "600")))
        if proc.returncode:
            return 1
        shutil.move(Path(tmp) / "a.out", dest)
    return 0


def main():
    original = upstream.get_lang_specs

    def languages(cc):
        specs = original(cc)
        # Keep the prescribed double operations separate on FMA-capable hosts.
        compile_c = specs["c"]["compile"]
        specs["c"]["compile"] = lambda src, out: [cc, "-ffp-contract=off", *compile_c(src, out)[1:]]
        specs["c"]["label"] += " -ffp-contract=off"
        specs["koru"] = {
            "label": f"Koru ({MODE})", "ext": "k", "tool": KORUC,
            "version_cmd": [KORUC, "--version"],
            "compile": lambda src, out: [sys.executable, str(Path(__file__).resolve()),
                                         "_build", str(src), str(out)],
            "run": lambda src, out: [str(out)],
        }
        return specs

    upstream.get_lang_specs = languages
    if not any(arg == "--langs" or arg.startswith("--langs=") for arg in sys.argv):
        sys.argv.extend(["--langs", "c,koru"])
    with tempfile.TemporaryDirectory(prefix="hbench-") as tmp:
        upstream.BUILD_DIR = Path(tmp) / "build"
        upstream.BENCH_DIR = shutil.copytree(HERE / "reference/benchmarks", Path(tmp) / "benchmarks")
        expected = json.loads((upstream.BENCH_DIR / "expected.json").read_text())
        if {p.name for p in upstream.BENCH_DIR.iterdir() if p.is_dir()} != set(expected):
            raise SystemExit("Reference directory list differs from expected.json")
        for name, result in expected.items():
            port = HERE / "koru" / name
            source = port / (name + ".k")
            if not source.exists():
                continue  # The upstream runner fails missing sources on selected rows.
            if (port / "expected.txt").read_bytes() != (result + "\n").encode():
                raise SystemExit(f"Incorrect Koru fixture for {name}")
            shutil.copyfile(source, upstream.BENCH_DIR / name / "bench.k")
        return upstream.main()


if __name__ == "__main__":
    if sys.argv[1:2] == ["_build"]:
        raise SystemExit(build(Path(sys.argv[2]), Path(sys.argv[3])))
    raise SystemExit(main())
