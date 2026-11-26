#!/usr/bin/env python3
"""Prove the oracle can say no.

The reference scenarios passing is not enough. A gate that cannot fail a
wrong implementation is not a gate. Each mutation below deliberately breaks
one load-bearing semantic and must make at least one scenario red.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

from model import GitHubShapedModel, outcome
from run import OracleFailure, run_scenario


ROOT = Path(__file__).resolve().parent


class CloseIgnoresPermission(GitHubShapedModel):
    def op_close_issue(self, actor: str, owner: str, name: str, number: int):
        missing = self.missing_repo_or_issue(owner, name, number)
        if missing:
            return missing
        issue = self.issue(owner, name, number)
        if issue["state"] == "closed":
            return outcome("already-closed", self.public_issue(issue))
        issue["state"] = "closed"
        return outcome("closed", self.public_issue(issue))


class CreateDoesNotPersist(GitHubShapedModel):
    def op_create_issue(self, actor: str, owner: str, name: str, title: str, body: str, labels: list[str]):
        result = super().op_create_issue(actor, owner, name, title, body, labels)
        if result["branch"] == "created":
            repo = self.repo(owner, name)
            del repo["issues"][result["value"]["number"]]
        return result


class CloseDoesNotMutate(GitHubShapedModel):
    def op_close_issue(self, actor: str, owner: str, name: str, number: int):
        result = super().op_close_issue(actor, owner, name, number)
        if result["branch"] == "closed":
            self.issue(owner, name, number)["state"] = "open"
        return result


MUTATIONS = {
    "close-ignores-permission": CloseIgnoresPermission,
    "create-does-not-persist": CreateDoesNotPersist,
    "close-does-not-mutate": CloseDoesNotMutate,
}


def mutation_is_caught(name: str, factory, scenarios) -> tuple[bool, str]:
    evidence = []
    for scenario in scenarios:
        try:
            run_scenario(scenario, model_factory=factory)
        except OracleFailure as exc:
            evidence.append(f"{scenario['name']}: {exc}")
    if evidence:
        return True, evidence[0]
    return False, "mutation passed every scenario"


def main() -> int:
    scenarios = json.loads((ROOT / "scenarios.json").read_text())
    failures = []
    for name, factory in MUTATIONS.items():
        caught, evidence = mutation_is_caught(name, factory, scenarios)
        if caught:
            print(f"PASS mutation {name} caught — {evidence}")
        else:
            failures.append(f"mutation {name} was not caught")
    if failures:
        print("\nFAILURES:")
        for failure in failures:
            print(f"  {failure}")
        return 1
    print(f"\nMUTATION GATE GREEN mutations={len(MUTATIONS)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
