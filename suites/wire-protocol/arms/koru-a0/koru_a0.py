#!/usr/bin/env python3
"""Koru A0 arm driver.

This first slice implements the dependent-issue-creation scenario. The Python
side is now thin harness glue: it asks the Koru renderer to author the wire
program, submits that program to the Koru gate in one bridge turn, and
canonicalizes the bridge's call_step stream into A0 JSONL. Unsupported
scenarios fail loudly rather than degrading.
"""

from __future__ import annotations

import json
import os
import re
import subprocess
import time
import sys
from pathlib import Path
from typing import Any

ARM = Path(__file__).resolve().parent
SUITE = ARM.parents[1]
ORACLE = SUITE / "oracle"
sys.path.insert(0, str(ORACLE))

from a0 import SCHEMA_VERSION, canonical_bytes, dependency_rounds  # noqa: E402


class ArmFailure(Exception):
    pass


def wire_token_count(source: str) -> int:
    """Deterministic development proxy for authoring cost, not an LLM tokenizer."""
    return len(re.findall(r'"(?:\\.|[^"\\])*"|[A-Za-z_][A-Za-z0-9_-]*|\d+|\S', source))


def render_wire_program(scenario_name: str, wire_shape: str = "covered") -> str:
    """Ask the Koru renderer to author the wire program.

    Python deliberately does not know how protocol text is constructed. The
    renderer reads the scenario contract, resolves step references, lays out
    continuation ownership, and applies the current composite-input encoding.
    """
    started = time.perf_counter()
    proc = subprocess.run(
        [str(ARM / "render_wire_bin"), str(ORACLE / "scenarios.json"), scenario_name, wire_shape],
        cwd=ARM,
        text=True,
        capture_output=True,
    )
    if proc.returncode != 0:
        raise ArmFailure(f"Koru wire renderer exited {proc.returncode}: {proc.stderr[:500]}")
    source = proc.stdout.rstrip("\n")
    source += "\0" + str(int((time.perf_counter() - started) * 1_000_000)) if False else ""
    if not source or source.startswith("RENDER-ERROR") or source.startswith("usage:"):
        raise ArmFailure(f"Koru wire renderer failed: {proc.stdout[:500]}")
    return source


def extract_calls(output: str) -> list[dict[str, Any]]:
    begin = "A0-CALLS-BEGIN\n"
    end = "\nA0-CALLS-END"
    if begin not in output or end not in output:
        raise ArmFailure("gate did not emit a call frame: " + output[:500])
    inner = output.split(begin, 1)[1].split(end, 1)[0]
    rows = []
    for line in inner.splitlines():
        if line.strip():
            rows.append(json.loads(line))
    return rows


def decode_arg_value(name: str, value: Any) -> Any:
    if name == "labels" and isinstance(value, str):
        return json.loads(value)
    if name == "number" and isinstance(value, str):
        return int(value)
    return value


def decode_payload_value(key: str, value: Any) -> Any:
    if key in {"labels", "comments"} and isinstance(value, str):
        return json.loads(value)
    return value


def canonicalize_step(call: dict[str, Any], scenario_step: dict[str, Any]) -> dict[str, Any]:
    expected_op = scenario_step["op"]
    actual_op = call["verb"].replace("-", "_")
    if actual_op != expected_op:
        raise ArmFailure(f"call order mismatch: got {actual_op}, expected {expected_op}")
    args = {a["name"]: decode_arg_value(a["name"], a.get("value")) for a in call["args"]}
    payload = call.get("payload") or {}
    fields = payload.get("fields")
    if isinstance(fields, dict):
        value = {k: decode_payload_value(k, v) for k, v in fields.items()}
    elif "value" in payload:
        value = payload["value"]
    else:
        value = fields
    if expected_op == "get_comment_count":
        value = {"count": value}
    if expected_op == "list_labels" and isinstance(value, str):
        value = json.loads(value)
    if call["branch"] == "missing" and isinstance(value, int):
        value = {"issue": value}
    return {
        "record": "step",
        "id": scenario_step["id"],
        "op": expected_op,
        "args": args,
        "branch": call["branch"].replace("_", "-"),
        "value": value,
        "depends_on": scenario_step.get("depends_on", []),
        "requires_branch": scenario_step.get("requires_branch"),
    }


def trace_scenario(scenario: dict[str, Any], wire_shape: str = "covered") -> list[dict[str, Any]]:
    trace_started = time.perf_counter()
    render_started = time.perf_counter()
    source = render_wire_program(scenario["name"], wire_shape)
    render_wall_us = int((time.perf_counter() - render_started) * 1_000_000)
    gate_started = time.perf_counter()
    proc = subprocess.run([str(ARM / "gate_bin"), source], cwd=ARM, text=True, capture_output=True)
    gate_wall_us = int((time.perf_counter() - gate_started) * 1_000_000)
    if proc.returncode != 0:
        raise ArmFailure(f"gate exited {proc.returncode}: {proc.stderr[:500]}")
    all_calls = extract_calls(proc.stdout)
    failure_match = re.search(r"^A0-WIRE-FAILURES (\d+)$", proc.stdout, re.MULTILINE)
    if failure_match and int(failure_match.group(1)) != 0:
        raise ArmFailure(f"wire had {failure_match.group(1)} parse-level failures")
    calls = [c for c in all_calls if c.get("verb") != "finish"]
    scenario_steps = scenario["steps"]
    if scenario["name"] == "independent-repository-fanout":
        item_indices = {int(c.get("step") or 0) for c in calls}
        if len(item_indices) != len(scenario_steps):
            raise ArmFailure(
                "independent fan-out collapsed into nested wire: "
                f"domain calls occupied item indices {sorted(item_indices)}, expected {len(scenario_steps)} distinct items"
            )
    assertion_count = len(scenario.get("assertions", []))
    if len(calls) != len(scenario_steps) + assertion_count:
        raise ArmFailure(f"gate emitted {len(calls)} domain calls; scenario has {len(scenario_steps)} steps and {assertion_count} assertions")
    steps = [canonicalize_step(call, step) for call, step in zip(calls[:len(scenario_steps)], scenario_steps)]
    for index, (call, spec) in enumerate(zip(calls[len(scenario_steps):], scenario.get("assertions", []))):
        pseudo = {"id": f"assertion_{index}", "op": spec["op"], "depends_on": [], "requires_branch": None}
        row = canonicalize_step(call, pseudo)
        row["verification"] = True
        row["assertion"] = index
        steps.append(row)
    logical_rows = [{"id": s["id"], "depends_on": s.get("depends_on", []), "requires_branch": s.get("requires_branch")} for s in steps[:len(scenario_steps)]]
    rounds = dependency_rounds(logical_rows)
    responses = [{"branch": s["branch"], "value": s["value"]} for s in steps]
    records: list[dict[str, Any]] = [{
        "record": "start",
        "schema": SCHEMA_VERSION,
        "arm": "koru-a0",
        "scenario": scenario["name"],
        "class": scenario["class"],
        "wire_shape": wire_shape,
    }, {
        "record": "message",
        "id": "m1",
        "operations": [s["id"] for s in steps],
        "logical_round": 1,
        "request_bytes": len(source.encode()),
        "response_bytes": sum(canonical_bytes(r) for r in responses),
    }]
    records.extend(steps)
    records.append({
        "record": "end",
        "status": "complete",
        "counters": {
            "operations": len(steps),
            "logical_rounds": len(rounds),
            "protocol_messages": 1,
            "client_orchestration_boundaries": 0,
            "value_dependent_steps": sum(1 for s in steps if s.get("depends_on") and not s.get("requires_branch")),
            "outcome_dependent_steps": sum(1 for s in steps if s.get("requires_branch")),
            "negative_outcomes": sum(1 for s in steps if s["branch"] in {"missing", "forbidden", "invalid", "unknown-actor", "unknown-operation"}),
            "server_rows_scanned": 0,
            "server_bytes_scanned": 0,
            "client_bytes_transmitted": sum(canonical_bytes(r) for r in responses),
            "wire_token_count": wire_token_count(source),
            "koru_dispatch_count": len(all_calls),
            "koru_domain_dispatch_count": len(calls),
            "koru_interpreter_budget_used": sum(int(c.get("used") or 0) for c in all_calls),
            "koru_wire_item_count": max((int(c.get("of") or 0) for c in all_calls), default=0),
            "koru_independent_wire_items": len({int(c.get("step") or 0) for c in calls}),
            "render_process_wall_us": render_wall_us,
            "gate_process_wall_us": gate_wall_us,
            "trace_process_wall_us": int((time.perf_counter() - trace_started) * 1_000_000),
        },
    })
    return records


def main() -> int:
    scenarios = json.loads((ORACLE / "scenarios.json").read_text())
    selected = sys.argv[1:] or ["dependent-issue-creation"]
    supported = {"dependent-issue-creation", "outcome-close-open-path", "outcome-close-already-closed-path", "negative-forbidden-close", "negative-missing-issue", "repository-overview-read", "issue-thread-read", "independent-repository-fanout"}
    try:
        for name in selected:
            if name not in supported:
                raise ArmFailure(f"Koru A0 arm does not implement scenario {name!r} yet")
            scenario = next(s for s in scenarios if s["name"] == name)
            for record in trace_scenario(scenario, os.environ.get("KORU_A0_WIRE_SHAPE", "covered")):
                print(json.dumps(record, sort_keys=True, separators=(",", ":")))
    except (ArmFailure, json.JSONDecodeError, KeyError, ValueError) as exc:
        print(f"KORU A0 ARM ERROR: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
