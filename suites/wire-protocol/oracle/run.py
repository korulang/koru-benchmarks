#!/usr/bin/env python3
"""Execute wire-protocol scenarios against the independent reference model.

This is the correctness seed of the suite. It does not benchmark anything; it
proves that the scenario contract itself is coherent before REST, GraphQL, or
Koru arms are asked to implement it.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path
from typing import Any

from model import GitHubShapedModel


ROOT = Path(__file__).resolve().parent
SCENARIOS = ROOT / "scenarios.json"


class OracleFailure(Exception):
    pass


def fail(msg: str) -> None:
    raise OracleFailure(msg)


def resolve(value: Any, context: dict[str, dict[str, Any]]) -> Any:
    if isinstance(value, list):
        return [resolve(v, context) for v in value]
    if isinstance(value, dict):
        return {k: resolve(v, context) for k, v in value.items()}
    if not isinstance(value, str) or not value.startswith("$"):
        return value

    parts = value[1:].split(".")
    if len(parts) < 2:
        fail(f"malformed reference {value!r}")
    step_id = parts[0]
    if step_id not in context:
        fail(f"reference {value!r} names unknown step {step_id!r}")
    current: Any = context[step_id]
    for part in parts[1:]:
        if isinstance(current, list):
            try:
                current = current[int(part)]
            except (ValueError, IndexError):
                fail(f"reference {value!r} misses list index {part!r}")
        elif isinstance(current, dict):
            if part not in current:
                fail(f"reference {value!r} misses field {part!r}")
            current = current[part]
        else:
            fail(f"reference {value!r} descends through non-container at {part!r}")
    return current


def nested_get(value: Any, dotted: str) -> Any:
    current = value
    for part in dotted.split("."):
        if not isinstance(current, dict) or part not in current:
            fail(f"assertion path {dotted!r} missing at {part!r}")
        current = current[part]
    return current


def check_assertion(model: GitHubShapedModel, raw: dict[str, Any], context: dict[str, dict[str, Any]]) -> None:
    op = raw["op"]
    args = resolve(raw.get("args", {}), context)
    result = model.execute(op, args)
    expected_branch = raw["branch"]
    if result["branch"] != expected_branch:
        fail(f"assertion {op} expected branch {expected_branch!r}, got {result['branch']!r}")
    for dotted, expected in raw.get("fields", {}).items():
        actual = nested_get(result.get("value"), dotted)
        if actual != expected:
            fail(f"assertion {op}.{dotted} expected {expected!r}, got {actual!r}")


def run_scenario(raw: dict[str, Any], model_factory=GitHubShapedModel) -> dict[str, Any]:
    model = model_factory()
    context: dict[str, dict[str, Any]] = {}
    counts = {
        "steps": len(raw["steps"]),
        "independent_steps": 0,
        "value_dependent_steps": 0,
        "outcome_dependent_steps": 0,
        "negative_steps": 0,
    }

    for step in raw["steps"]:
        step_id = step["id"]
        if step_id in context:
            fail(f"duplicate step id {step_id!r}")
        missing_deps = [dep for dep in step.get("depends_on", []) if dep not in context]
        if missing_deps:
            fail(f"step {step_id!r} depends on unknown steps {missing_deps!r}")

        args = resolve(step.get("args", {}), context)
        result = model.execute(step["op"], args)
        context[step_id] = result

        expected = step["branch"]
        if result["branch"] != expected:
            fail(
                f"{raw['name']}:{step_id} expected branch {expected!r}, "
                f"got {result['branch']!r} ({result.get('value')!r})"
            )

        requires = step.get("requires_branch")
        if requires:
            required = context[requires["step"]]["branch"]
            if required != requires["branch"]:
                fail(
                    f"step {step_id!r} required {requires['step']!r} branch "
                    f"{requires['branch']!r}, got {required!r}"
                )
            counts["outcome_dependent_steps"] += 1
        elif step.get("depends_on"):
            counts["value_dependent_steps"] += 1
        else:
            counts["independent_steps"] += 1

        if result["branch"] in {"missing", "forbidden", "invalid", "unknown-actor", "unknown-operation"}:
            counts["negative_steps"] += 1

    for assertion in raw.get("assertions", []):
        check_assertion(model, assertion, context)

    return counts


def main() -> int:
    scenarios = json.loads(SCENARIOS.read_text())
    failures: list[str] = []
    totals = {
        "scenarios": len(scenarios),
        "steps": 0,
        "independent_steps": 0,
        "value_dependent_steps": 0,
        "outcome_dependent_steps": 0,
        "negative_steps": 0,
    }

    for scenario in scenarios:
        try:
            counts = run_scenario(scenario)
        except OracleFailure as exc:
            failures.append(f"{scenario['name']}: {exc}")
            continue
        for key, value in counts.items():
            totals[key] += value
        print(
            f"PASS {scenario['name']} "
            f"steps={counts['steps']} independent={counts['independent_steps']} "
            f"value-dependent={counts['value_dependent_steps']} "
            f"outcome-dependent={counts['outcome_dependent_steps']} "
            f"negative={counts['negative_steps']}"
        )

    if failures:
        print("\nFAILURES:")
        for failure in failures:
            print(f"  {failure}")
        return 1

    print(
        f"\nORACLE GREEN scenarios={totals['scenarios']} steps={totals['steps']} "
        f"independent={totals['independent_steps']} "
        f"value-dependent={totals['value_dependent_steps']} "
        f"outcome-dependent={totals['outcome_dependent_steps']} "
        f"negative={totals['negative_steps']}"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
