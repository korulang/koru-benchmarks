#!/usr/bin/env python3
"""Backfill comparator_class/comparator_note onto measured board artifacts.

bench.sh has emitted these labels since e60ab30, but boards measured before
that commit carry none. This applies the suite's comparator-labels.json —
the same file bench.sh reads — to any osprey-compute-kernels artifact that
predates them, so every published board is self-describing. Idempotent:
rerunning overwrites labels with the current table's wording.

Usage: apply-comparator-labels.py [results.json ...]
Default: every results/**/*.json in the repo whose suite is
osprey-compute-kernels.
"""

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LABELS = json.loads(
    (ROOT / "suites/osprey-compute-kernels/comparator-labels.json").read_text()
)

NOTES = {}
for rule in LABELS["rules"]:
    for kernel in rule["kernels"]:
        for lang in rule["langs"]:
            NOTES[(kernel, lang)] = (rule["class"], rule["note"])


def targets(argv):
    if argv:
        return [Path(p) for p in argv]
    out = []
    for path in sorted(ROOT.glob("results/**/*.json")):
        try:
            if json.loads(path.read_text()).get("suite") == "osprey-compute-kernels":
                out.append(path)
        except (OSError, json.JSONDecodeError):
            pass
    return out


def main():
    changed = []
    for path in targets(sys.argv[1:]):
        board = json.loads(path.read_text())
        touched = 0
        for kernel, langs in board.get("kernels", {}).items():
            for lang, cell in langs.items():
                if not isinstance(cell, dict):
                    continue
                note = NOTES.get((kernel, lang))
                if note and cell.get("comparator_class") != note[0]:
                    cell["comparator_class"], cell["comparator_note"] = note
                    touched += 1
        if touched:
            path.write_text(json.dumps(board, indent=2) + "\n")
            changed.append((path, touched))
    for path, n in changed:
        print(f"labeled {n:2d} cells  {path.relative_to(ROOT)}")
    if not changed:
        print("no artifacts needed labels")


if __name__ == "__main__":
    main()
