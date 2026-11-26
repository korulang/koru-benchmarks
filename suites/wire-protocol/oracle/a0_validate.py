#!/usr/bin/env python3
"""Validate one or more A0 JSONL traces against the independent oracle."""

from __future__ import annotations

import json
import sys
from pathlib import Path

from a0 import load_jsonl, validate_trace
from run import OracleFailure


ROOT = Path(__file__).resolve().parent


def main() -> int:
    if len(sys.argv) < 2:
        print("usage: a0_validate.py <trace.jsonl> [<trace.jsonl> ...]", file=sys.stderr)
        return 2
    scenarios = {s["name"]: s for s in json.loads((ROOT / "scenarios.json").read_text())}
    failures = []
    checked = 0
    for arg in sys.argv[1:]:
        text = Path(arg).read_text()
        rows = load_jsonl(text)
        starts = [i for i, row in enumerate(rows) if row.get("record") == "start"]
        if not starts:
            failures.append(f"{arg}: no start record")
            continue
        starts.append(len(rows))
        for pos, start in enumerate(starts[:-1]):
            chunk = rows[start:starts[pos + 1]]
            name = chunk[0].get("scenario")
            scenario = scenarios.get(name)
            if scenario is None:
                failures.append(f"{arg}: unknown scenario {name!r}")
                continue
            try:
                counters = validate_trace(scenario, chunk)
            except OracleFailure as exc:
                failures.append(f"{arg}:{name}: {exc}")
                continue
            checked += 1
            print(
                f"PASS A0 {name} messages={counters['protocol_messages']} "
                f"ops={counters['operations']} value-deps={counters['value_dependent_steps']} "
                f"outcome-deps={counters['outcome_dependent_steps']}"
            )
    if failures:
        print("\nFAILURES:")
        for failure in failures:
            print(f"  {failure}")
        return 1
    print(f"\nA0 TRACE GATE GREEN traces={checked}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
