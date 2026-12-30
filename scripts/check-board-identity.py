#!/usr/bin/env python3
"""Board identity + cross-board consistency check.

Answers two questions from the artifacts alone, with no prose:

  1. "Is this the same machine?" — `machine.id` is a hash over the hardware
     tuple (os|arch|cpu|ncpu). Two boards with different ids are provably not
     the same machine. Same id is necessary, not sufficient: load, firmware
     and kernel still differ, so absolute times are only compared within an id
     group and still flagged when they drift.

  2. "Which numbers should we distrust?" — a language's time *relative to the
     board's own C column* is machine-independent in first order (both run on
     the same box under the same protocol). A language/C ratio that differs
     3x+ between boards is a broken port or build, not a machine difference —
     because a real machine delta moves every language together. Absolute
     time deltas across ids are expected and are reported, not flagged.

  python3 scripts/check-board-identity.py [--threshold 3.0] [--json]

Exit 1 when a flag is raised, 0 otherwise (so CI can hold the line).
"""

import argparse
import glob
import hashlib
import json
import math
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
REF_LANG = "c"  # the machine-relative reference; present on every full board
KORU_ARMS = ("koru", "koru-fold", "koru-par", "koru-expert")
BEND_ARMS = ("bend", "bend-par")


# Historical boards may contain sieve and parallel results under primes.
with open(os.path.join(ROOT, "suites/osprey-compute-kernels/comparator-labels.json")) as labels:
    PRIMES_PORTS, = [set(r["langs"]) for r in json.load(labels)["rules"]
                     if "primes" in r["kernels"] and r["class"] == "serial-trial-division"]


def boards():
    paths = [os.path.join(ROOT, "results", "latest.json")]
    paths += sorted(glob.glob(os.path.join(ROOT, "results", "droplet", "*.json")))
    paths += sorted(glob.glob(os.path.join(ROOT, "results", "runs", "*.json")))
    for p in paths:
        if not os.path.isfile(p):
            continue
        try:
            d = json.load(open(p))
        except (json.JSONDecodeError, OSError):
            continue
        if not d.get("kernels"):
            continue
        yield os.path.relpath(p, ROOT), d


def measured(cell):
    if isinstance(cell, dict) and cell.get("status") == "measured":
        return cell.get("mean_ms")
    return None


def geomean(values):
    vals = [v for v in values if v and v > 0]
    if not vals:
        return None
    return math.exp(sum(math.log(v) for v in vals) / len(vals))


def lang_geomean(board, lang, kernels):
    return geomean(measured(board["kernels"].get(k, {}).get(lang)) for k in kernels)


def best_arm(board, arms, kernels):
    """Per-kernel minimum across a language's arms, then geomean — the
    'best spelling the language can bring' composite the posts quote."""
    vals = []
    for k in kernels:
        cells = [measured(board["kernels"].get(k, {}).get(a)) for a in arms
                 if k != "primes" or a in PRIMES_PORTS]
        cells = [c for c in cells if c]
        if cells:
            vals.append(min(cells))
    return geomean(vals)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--threshold", type=float, default=3.0,
                    help="flag a language whose C-relative ratio varies by more than this (default 3.0)")
    ap.add_argument("--machine-threshold", type=float, default=2.0,
                    help="flag absolute drift within one machine id beyond this (default 2.0)")
    ap.add_argument("--cell-threshold", type=float, default=3.0,
                    help="flag a comparator cell this far above its cross-board median (default 3.0)")
    ap.add_argument("--json", action="store_true")
    args = ap.parse_args()

    rows = []
    for path, b in boards():
        kernels = sorted(b["kernels"])
        machine = b.get("machine") or {}
        # Boards written before the stamp carry no machine.id. Derive the same
        # hash from whatever tuple they do carry so the historical corpus can
        # still be grouped; the "~" marks it as derived, not stamped.
        derived = hashlib.sha256("|".join([
            str(machine.get("os")), str(machine.get("arch")),
            str(machine.get("cpu")), str(machine.get("ncpu")),
        ]).encode()).hexdigest()[:12]
        rows.append({
            "path": path,
            "class": b.get("board_class"),
            "machine_id": machine.get("id") or ("~" + derived),
            "stamped_id": bool(machine.get("id")),
            "cpu": machine.get("cpu"),
            "ncpu": machine.get("ncpu"),
            "load": machine.get("load_avg"),
            "generated_at": b.get("generated_at"),
            "commit": (b.get("koru") or {}).get("commit"),
            "dirty": (b.get("koru") or {}).get("dirty"),
            "source_run": b.get("source_run"),
            "kernels": kernels,
            # The curated alternative can use a different algorithm.
            "langs": [lang for lang in b.get("langs") or [] if lang != "koru-ideal"],
            "board": b,
        })

    # Restrict every cross-board comparison to kernels present everywhere, so a
    # differing cell count can't masquerade as a differing ratio.
    common = None
    for r in rows:
        ks = {k for k in r["kernels"] if r["board"]["kernels"][k].get(REF_LANG)}
        common = ks if common is None else (common & ks)
    common = sorted(common or [])

    for r in rows:
        b = r["board"]
        r["geomean"] = {lang: lang_geomean(b, lang, common) for lang in r["langs"]}
        r["koru_best"] = best_arm(b, KORU_ARMS, common)
        r["bend_best"] = best_arm(b, BEND_ARMS, common)
        ref = r["geomean"].get(REF_LANG)
        r["rel"] = {lang: (g / ref if g and ref else None) for lang, g in r["geomean"].items()}

    # latest.json and its archived copy are one run; compare it once.
    seen, unique = set(), []
    for r in rows:
        key = (r["machine_id"], r["generated_at"], r["commit"])
        if key in seen:
            continue
        seen.add(key)
        unique.append(r)
    rows = unique

    flags = []

    # 1. machine-relative stability: lang/C ratio across all boards
    if len(rows) > 1:
        # Koru's own arms move with the compiler (a new pass changes koru-par),
        # so they are only comparable at one commit. The comparators do not move
        # unless the toolchain or the machine did — those are the weeding signal.
        for lang in sorted({lang for r in rows for lang in r["langs"]}):
            if lang in KORU_ARMS:
                continue
            pairs = [(r["path"], r["rel"][lang]) for r in rows if r["rel"].get(lang)]
            if len(pairs) < 2:
                continue
            vals = [v for _, v in pairs]
            lo, hi = min(vals), max(vals)
            if lo > 0 and hi / lo > args.threshold:
                worst_lo = min(pairs, key=lambda p: p[1])[0]
                worst_hi = max(pairs, key=lambda p: p[1])[0]
                flags.append({
                    "kind": "lang-ratio-spread",
                    "lang": lang,
                    "spread": round(hi / lo, 2),
                    "slowest": worst_lo,
                    "fastest": worst_hi,
                    "detail": f"{lang}/C varies {hi / lo:.1f}x across boards "
                              f"({lo:.3f} .. {hi:.3f}) — one of these boards has a broken "
                              f"{lang} cell or build, since a machine delta would move all langs",
                })

    # 2. absolute drift within one machine id
    by_machine = {}
    for r in rows:
        if r["machine_id"]:
            by_machine.setdefault(r["machine_id"], []).append(r)
    for mid, group in by_machine.items():
        if len(group) < 2:
            continue
        for lang in sorted({lang for r in group for lang in r["langs"]}):
            # A Koru arm legitimately moves between commits (a pass lands); only
            # its comparators are expected to hold still across a compiler change.
            pool = group
            if lang in KORU_ARMS:
                commits = {(r["commit"] or "") for r in group}
                if len(commits) > 1:
                    continue
            pairs = [(r["path"], r["geomean"][lang]) for r in pool if r["geomean"].get(lang)]
            if len(pairs) < 2:
                continue
            vals = [v for _, v in pairs]
            lo, hi = min(vals), max(vals)
            if lo > 0 and hi / lo > args.machine_threshold:
                flags.append({
                    "kind": "same-machine-absolute-drift",
                    "machine_id": mid,
                    "lang": lang,
                    "spread": round(hi / lo, 2),
                    "detail": f"same machine id {mid}: {lang} geomean moves {hi / lo:.1f}x "
                              f"between runs — check load, thermal state or a changed build",
                })

    # 3. cell-level outliers, machine-normalized. Absolute times differ by rig,
    # so the comparable quantity is a cell's time over its own board's C time for
    # that kernel. A comparator whose C-relative cost is 3x its cross-board
    # median is a broken port or a one-board artifact — the thing that shows up
    # as a 20x "lead" that is really a defect.
    cell_series = {}
    for r in rows:
        b = r["board"]
        for k in common:
            ref = measured(b["kernels"].get(k, {}).get(REF_LANG))
            if not ref:
                continue
            for lang in r["langs"]:
                if lang in KORU_ARMS or lang == REF_LANG:
                    continue
                v = measured(b["kernels"].get(k, {}).get(lang))
                if v:
                    cell_series.setdefault((k, lang), []).append((r["path"], v / ref))
    for (k, lang), series in sorted(cell_series.items()):
        if len(series) < 3:
            continue
        vals = sorted(v for _, v in series)
        med = vals[len(vals) // 2]
        if med <= 0:
            continue
        worst = max(series, key=lambda p: p[1] / med)
        ratio = worst[1] / med
        if ratio > args.cell_threshold:
            flags.append({
                "kind": "cell-outlier",
                "kernel": k, "lang": lang, "board": worst[0],
                "ratio": round(ratio, 1),
                "detail": f"{k}/{lang} costs {ratio:.1f}x its cross-board median relative to C "
                          f"(n={len(series)}, board {worst[0]}) — broken port or one-board "
                          f"artifact, not a language delta",
            })

    if args.json:
        print(json.dumps({"boards": [{k: v for k, v in r.items() if k != "board"} for r in rows],
                          "common_kernels": common, "flags": flags}, indent=2))
        return 1 if flags else 0

    hdr = f"{'board':58} {'class':16} {'machine':12} {'ncpu':>4} {'load':>12} {'koru/C':>7} {'koru/bend':>9} {'src':>4}"
    print(hdr)
    print("-" * len(hdr))
    for r in sorted(rows, key=lambda r: (r["generated_at"] or "", r["path"])):
        koru_c = r["rel"].get("koru")
        kb = (r["bend_best"] / r["koru_best"]) if r.get("koru_best") and r.get("bend_best") else None
        print(f"{r['path'][:58]:58} {str(r['class'])[:16]:16} {str(r['machine_id'])[:12]:12} "
              f"{str(r['ncpu']):>4} {str(r['load'])[:12]:>12} "
              f"{(f'{koru_c:.2f}x' if koru_c else '—'):>7} {(f'{kb:.2f}x' if kb else '—'):>9} "
              f"{('yes' if r['source_run'] else '—'):>4}")

    print(f"\ncommon kernels across boards: {len(common)}")
    if flags:
        print(f"\n{len(flags)} flag(s):")
        for f in flags:
            print(f"  ✗ [{f['kind']}] {f['detail']}")
    else:
        print("\nno cross-board inconsistency beyond threshold")
    return 1 if flags else 0


if __name__ == "__main__":
    sys.exit(main())
