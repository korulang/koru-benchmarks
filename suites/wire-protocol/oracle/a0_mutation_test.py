#!/usr/bin/env python3
"""Prove the A0 trace validator can reject wrong executions."""

from __future__ import annotations

import copy
import json
import sys
from pathlib import Path

from a0 import reference_trace, validate_trace
from run import OracleFailure


ROOT = Path(__file__).resolve().parent


def scenario_named(name: str):
    scenarios = json.loads((ROOT / "scenarios.json").read_text())
    return next(s for s in scenarios if s["name"] == name)


def mutate(trace, record_index: int, field: str, value):
    out = copy.deepcopy(trace)
    rows = [r for r in out if r.get("record") == "step"]
    rows[record_index][field] = value
    return out


def mutate_message_coverage(trace):
    out = copy.deepcopy(trace)
    msg = next(r for r in out if r.get("record") == "message")
    msg["operations"] = msg["operations"][:-1]
    return out


def mutate_counter(trace):
    out = copy.deepcopy(trace)
    end = next(r for r in reversed(out) if r.get("record") == "end")
    end["counters"]["protocol_messages"] += 1
    return out


def expect_rejection(name: str, scenario, trace) -> tuple[bool, str]:
    try:
        validate_trace(scenario, trace)
    except OracleFailure as exc:
        return True, str(exc)
    return False, "corrupted trace validated green"


def main() -> int:
    scenario = scenario_named("dependent-issue-creation")
    clean = reference_trace(scenario)
    mutations = {
        "wrong-branch": mutate(clean, 0, "branch", "exploded"),
        "wrong-value": mutate(clean, 0, "value", {"number": 999}),
        "wrong-args": mutate(clean, 0, "args", {"actor": "grace", "owner": "korulang", "name": "koru", "title": "wrong", "body": "wrong", "labels": ["enhancement"]}),
        "incomplete-message-coverage": mutate_message_coverage(clean),
        "wrong-message-counter": mutate_counter(clean),
    }
    failures = []
    for name, trace in mutations.items():
        caught, evidence = expect_rejection(name, scenario, trace)
        if caught:
            print(f"PASS A0 mutation {name} caught — {evidence}")
        else:
            failures.append(f"A0 mutation {name} was not caught")
    if failures:
        print("\nFAILURES:")
        for failure in failures:
            print(f"  {failure}")
        return 1
    print(f"\nA0 MUTATION GATE GREEN mutations={len(mutations)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
