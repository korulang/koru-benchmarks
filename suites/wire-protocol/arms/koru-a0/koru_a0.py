#!/usr/bin/env python3
"""Koru A0 arm driver.

This first slice implements the dependent-issue-creation scenario. The Python
side is the protocol client: it renders one wire program, submits it to the
Koru gate in one bridge turn, and canonicalizes the bridge's call_step stream
into A0 JSONL. Unsupported scenarios fail loudly rather than degrading.
"""

from __future__ import annotations

import json
import subprocess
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


def q(value: str) -> str:
    return json.dumps(value, ensure_ascii=False)


def wire_value(value: Any) -> str:
    if isinstance(value, str):
        return q(value)
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, (int, float)):
        return str(value)
    if isinstance(value, list):
        # The current wire admits scalar expressions and carries composite
        # values as JSON text. This is explicit protocol encoding, and the
        # canonicalizer below decodes it back to the logical value.
        return q(json.dumps(value, separators=(",", ":"), ensure_ascii=False))
    raise ArmFailure(f"cannot wire-encode value {value!r}")


def wire_call(op: str, args: dict[str, Any], bindings: dict[str, str]) -> str:
    parts = []
    for key, value in args.items():
        if isinstance(value, str) and value.startswith("$"):
            parts.append(f"{key}: {wire_ref(value, bindings)}")
        else:
            parts.append(f"{key}: {wire_value(value)}")
    return f"{op.replace('_', '-')}(" + ", ".join(parts) + ")"


def wire_ref(ref: str, bindings: dict[str, str]) -> str:
    parts = ref[1:].split(".")
    if len(parts) < 3 or parts[1] != "value":
        raise ArmFailure(f"unsupported reference shape {ref!r}")
    step = parts[0]
    if step not in bindings:
        raise ArmFailure(f"reference {ref!r} names a step not bound in the wire program")
    return bindings[step] + "." + ".".join(parts[2:])


def compile_dependent_issue_creation(scenario: dict[str, Any]) -> tuple[str, dict[str, str]]:
    steps = scenario["steps"]
    if len(steps) != 3 or steps[0]["op"] != "create_issue":
        raise ArmFailure("dependent-issue-creation shape changed; wire compiler must be extended")
    first, second, third = steps
    bindings = {first["id"]: "c"}
    first_call = wire_call(first["op"], first["args"], bindings)
    second_call = wire_call(second["op"], second["args"], bindings)
    third_call = wire_call(third["op"], third["args"], bindings)
    source = (
        f"{first_call}\n"
        f"| created c |> {second_call}\n"
        f"    | labeled l |> {third_call}\n"
        f"        | commented done |> {wire_call(scenario['assertions'][0]['op'], scenario['assertions'][0]['args'], bindings)}\n"
        f"            | found final |> {wire_call(scenario['assertions'][1]['op'], scenario['assertions'][1]['args'], bindings)}\n"
        f"                | found count |> finish()"
    )
    return source, bindings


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
    return {
        "record": "step",
        "id": scenario_step["id"],
        "op": expected_op,
        "args": args,
        "branch": call["branch"],
        "value": value,
        "depends_on": scenario_step.get("depends_on", []),
        "requires_branch": scenario_step.get("requires_branch"),
    }


def trace_dependent_issue_creation(scenario: dict[str, Any]) -> list[dict[str, Any]]:
    source, _bindings = compile_dependent_issue_creation(scenario)
    proc = subprocess.run([str(ARM / "a.out"), source], cwd=ARM, text=True, capture_output=True)
    if proc.returncode != 0:
        raise ArmFailure(f"gate exited {proc.returncode}: {proc.stderr[:500]}")
    calls = [c for c in extract_calls(proc.stdout) if c.get("verb") != "finish"]
    scenario_steps = scenario["steps"]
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
        },
    })
    return records


def main() -> int:
    scenarios = json.loads((ORACLE / "scenarios.json").read_text())
    selected = sys.argv[1:] or ["dependent-issue-creation"]
    supported = {"dependent-issue-creation"}
    try:
        for name in selected:
            if name not in supported:
                raise ArmFailure(f"Koru A0 arm does not implement scenario {name!r} yet")
            scenario = next(s for s in scenarios if s["name"] == name)
            for record in trace_dependent_issue_creation(scenario):
                print(json.dumps(record, sort_keys=True, separators=(",", ":")))
    except (ArmFailure, json.JSONDecodeError, KeyError, ValueError) as exc:
        print(f"KORU A0 ARM ERROR: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
