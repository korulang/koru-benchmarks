"""A0 trace helpers for wire-protocol.

A0 is the no-web-server semantic altitude. An arm emits a JSONL trace of the
logical operations it executed. The oracle replays those operations against
its own state machine, so a protocol adapter cannot pass by merely echoing
the scenario file.
"""

from __future__ import annotations

import json
from typing import Any, Iterable

from model import GitHubShapedModel
from run import OracleFailure, nested_get, resolve


SCHEMA_VERSION = 1


def canonical_bytes(value: Any) -> int:
    return len(json.dumps(value, sort_keys=True, separators=(",", ":")).encode("utf-8"))


def execute_scenario_steps(scenario: dict[str, Any], model_factory=GitHubShapedModel) -> tuple[list[dict[str, Any]], dict[str, Any]]:
    """Resolve and execute one scenario, returning step trace rows + context."""
    model = model_factory()
    context: dict[str, Any] = {}
    rows: list[dict[str, Any]] = []
    for step in scenario["steps"]:
        args = resolve(step.get("args", {}), context)
        result = model.execute(step["op"], args)
        context[step["id"]] = result
        rows.append({
            "record": "step",
            "id": step["id"],
            "op": step["op"],
            "args": args,
            "branch": result["branch"],
            "value": result.get("value"),
            "depends_on": step.get("depends_on", []),
            "requires_branch": step.get("requires_branch"),
        })
    for index, assertion in enumerate(scenario.get("assertions", [])):
        args = resolve(assertion.get("args", {}), context)
        result = model.execute(assertion["op"], args)
        rows.append({
            "record": "step",
            "id": f"assertion_{index}",
            "op": assertion["op"],
            "args": args,
            "branch": result["branch"],
            "value": result.get("value"),
            "depends_on": [],
            "requires_branch": None,
            "verification": True,
            "assertion": index,
        })
    return rows, context


def dependency_rounds(rows: list[dict[str, Any]]) -> list[list[str]]:
    """Protocol-independent lower bound: dataflow rounds in execution order.

    Independent contiguous steps may share one round. A step that consumes a
    value or outcome from the open round starts a new round. This is not a
    claim that any particular protocol can batch the round; it is the logical
    floor against which protocol messages are counted.
    """
    rounds: list[list[str]] = []
    current: list[str] = []
    current_ids: set[str] = set()
    for row in rows:
        deps = set(row.get("depends_on", []))
        requires = row.get("requires_branch")
        if requires:
            deps.add(requires["step"])
        if current and deps & current_ids:
            rounds.append(current)
            current = []
            current_ids = set()
        current.append(row["id"])
        current_ids.add(row["id"])
    if current:
        rounds.append(current)
    return rounds


def reference_trace(scenario: dict[str, Any], arm: str = "logical-reference") -> list[dict[str, Any]]:
    rows, _context = execute_scenario_steps(scenario)
    rounds = dependency_rounds(rows)
    by_id = {row["id"]: row for row in rows}
    records: list[dict[str, Any]] = [{
        "record": "start",
        "schema": SCHEMA_VERSION,
        "arm": arm,
        "scenario": scenario["name"],
        "class": scenario["class"],
    }]
    for index, round_ids in enumerate(rounds, 1):
        payload = [by_id[x] for x in round_ids]
        records.append({
            "record": "message",
            "id": f"m{index}",
            "operations": round_ids,
            "logical_round": index,
            "request_bytes": sum(canonical_bytes({"op": r["op"], "args": r["args"]}) for r in payload),
            "response_bytes": sum(canonical_bytes({"branch": r["branch"], "value": r["value"]}) for r in payload),
        })
    records.extend(rows)
    records.append({
        "record": "end",
        "status": "complete",
        "counters": {
            "operations": len(rows),
            "logical_rounds": len(rounds),
            "protocol_messages": len(rounds),
            "client_orchestration_boundaries": max(0, len(rounds) - 1),
            "value_dependent_steps": sum(1 for r in rows if r.get("depends_on") and not r.get("requires_branch")),
            "outcome_dependent_steps": sum(1 for r in rows if r.get("requires_branch")),
            "negative_outcomes": sum(1 for r in rows if r["branch"] in {"missing", "forbidden", "invalid", "unknown-actor", "unknown-operation"}),
            "server_rows_scanned": 0,
            "server_bytes_scanned": 0,
            "client_bytes_transmitted": sum(canonical_bytes({"branch": r["branch"], "value": r["value"]}) for r in rows),
        },
    })
    return records


def load_jsonl(text: str) -> list[dict[str, Any]]:
    rows = []
    for lineno, line in enumerate(text.splitlines(), 1):
        if line.strip():
            try:
                rows.append(json.loads(line))
            except json.JSONDecodeError as exc:
                raise OracleFailure(f"trace line {lineno} is not JSON: {exc}") from exc
    return rows


def validate_trace(scenario: dict[str, Any], trace: Iterable[dict[str, Any]]) -> dict[str, Any]:
    rows = list(trace)
    if not rows or rows[0].get("record") != "start":
        raise OracleFailure("trace does not start with a start record")
    if rows[0].get("schema") != SCHEMA_VERSION:
        raise OracleFailure(f"unsupported trace schema {rows[0].get('schema')!r}")
    if rows[0].get("scenario") != scenario["name"]:
        raise OracleFailure(f"trace scenario {rows[0].get('scenario')!r} does not match {scenario['name']!r}")

    steps = [r for r in rows if r.get("record") == "step"]
    workload_steps = [r for r in steps if not r.get("verification")]
    verification_steps = [r for r in steps if r.get("verification")]
    messages = [r for r in rows if r.get("record") == "message"]
    end = next((r for r in reversed(rows) if r.get("record") == "end"), None)
    if end is None:
        raise OracleFailure("trace has no end record")
    if len(workload_steps) != len(scenario["steps"]):
        raise OracleFailure(f"trace has {len(workload_steps)} workload steps; scenario expects {len(scenario['steps'])}")

    replay = GitHubShapedModel()
    context: dict[str, Any] = {}
    for index, (expected_step, actual) in enumerate(zip(scenario["steps"], workload_steps), 1):
        if actual.get("id") != expected_step["id"]:
            raise OracleFailure(f"step {index} id {actual.get('id')!r}; expected {expected_step['id']!r}")
        if actual.get("op") != expected_step["op"]:
            raise OracleFailure(f"step {actual['id']} op {actual.get('op')!r}; expected {expected_step['op']!r}")
        resolved_args = resolve(expected_step.get("args", {}), context)
        if actual.get("args") != resolved_args:
            raise OracleFailure(f"step {actual['id']} args diverged: {actual.get('args')!r} != {resolved_args!r}")
        replayed = replay.execute(actual["op"], actual["args"])
        if replayed["branch"] != actual.get("branch"):
            raise OracleFailure(f"step {actual['id']} branch {actual.get('branch')!r}; oracle replay says {replayed['branch']!r}")
        if replayed.get("value") != actual.get("value"):
            raise OracleFailure(f"step {actual['id']} value diverges from oracle replay")
        if actual["branch"] != expected_step["branch"]:
            raise OracleFailure(f"step {actual['id']} branch {actual['branch']!r}; scenario expects {expected_step['branch']!r}")
        context[actual["id"]] = actual

    assertions = scenario.get("assertions", [])
    if len(verification_steps) != len(assertions):
        raise OracleFailure(f"trace has {len(verification_steps)} verification steps; scenario expects {len(assertions)}")
    for index, (spec, actual) in enumerate(zip(assertions, verification_steps)):
        if actual.get("assertion") != index:
            raise OracleFailure(f"verification step {actual.get('id')!r} has assertion index {actual.get('assertion')!r}; expected {index}")
        if actual.get("op") != spec["op"]:
            raise OracleFailure(f"assertion {index} op {actual.get('op')!r}; expected {spec['op']!r}")
        resolved_args = resolve(spec.get("args", {}), context)
        if actual.get("args") != resolved_args:
            raise OracleFailure(f"assertion {index} args diverged: {actual.get('args')!r} != {resolved_args!r}")
        replayed = replay.execute(actual["op"], actual["args"])
        if replayed["branch"] != actual.get("branch") or replayed.get("value") != actual.get("value"):
            raise OracleFailure(f"assertion {index} outcome diverges from oracle replay")
        if actual["branch"] != spec["branch"]:
            raise OracleFailure(f"assertion {index} branch {actual['branch']!r}; scenario expects {spec['branch']!r}")
        for dotted, expected in spec.get("fields", {}).items():
            got = nested_get(actual.get("value"), dotted)
            if got != expected:
                raise OracleFailure(f"assertion {index}.{dotted} expected {expected!r}, got {got!r}")

    step_ids = {s["id"] for s in steps}
    covered = []
    for message in messages:
        operations = message.get("operations")
        if not isinstance(operations, list) or not operations:
            raise OracleFailure(f"message {message.get('id')!r} has no operations")
        unknown = [x for x in operations if x not in step_ids]
        if unknown:
            raise OracleFailure(f"message {message.get('id')!r} names unknown steps {unknown!r}")
        covered.extend(operations)
    if sorted(covered) != sorted(step_ids):
        raise OracleFailure("message coverage does not exactly cover every trace step")

    counters = end.get("counters")
    if not isinstance(counters, dict):
        raise OracleFailure("end record has no counters object")
    required = {
        "operations": len(steps),
        "protocol_messages": len(messages),
        "value_dependent_steps": sum(1 for s in workload_steps if s.get("depends_on") and not s.get("requires_branch")),
        "outcome_dependent_steps": sum(1 for s in workload_steps if s.get("requires_branch")),
    }
    for key, expected in required.items():
        if counters.get(key) != expected:
            raise OracleFailure(f"counter {key} is {counters.get(key)!r}; derived trace says {expected!r}")
    return counters
