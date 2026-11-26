"""Deterministic GitHub-shaped reference state machine for wire-protocol.

This is the independent oracle. It is deliberately small and total: every
operation returns a named branch, never raises for a domain mistake, and never
depends on wall-clock time or object identity. Protocol arms are compared
against this model; they are not themselves the oracle.
"""

from __future__ import annotations

from copy import deepcopy
from typing import Any


Json = dict[str, Any]


def outcome(branch: str, value: Any = None) -> Json:
    return {"branch": branch, "value": deepcopy(value)}


class GitHubShapedModel:
    def __init__(self) -> None:
        self.users: dict[str, Json] = {
            "ada": {"login": "ada", "name": "Ada Lovelace"},
            "grace": {"login": "grace", "name": "Grace Hopper"},
            "outsider": {"login": "outsider", "name": "Outside Contributor"},
        }
        self.repos: dict[tuple[str, str], Json] = {
            ("korulang", "koru"): {
                "owner": "korulang",
                "name": "koru",
                "description": "The Koru compiler and toolchain",
                "default_branch": "main",
                "maintainers": ["ada"],
                "labels": {
                    "bug": {"name": "bug", "color": "d73a4a"},
                    "enhancement": {"name": "enhancement", "color": "a2eeef"},
                    "triaged": {"name": "triaged", "color": "0e8a16"},
                    "documentation": {"name": "documentation", "color": "0075ca"},
                },
                "issues": {
                    1: {
                        "number": 1,
                        "title": "Teach the parser one-line flows",
                        "body": "Single-line wire programs should not pay multiline parser machinery.",
                        "author": "grace",
                        "state": "open",
                        "labels": ["enhancement"],
                        "comments": [
                            {
                                "id": 1,
                                "author": "ada",
                                "body": "This is a compiler cost, not merely a benchmark cost.",
                            }
                        ],
                    }
                },
                "next_issue_number": 2,
                "next_comment_id": 2,
            },
            ("korulang", "orisha"): {
                "owner": "korulang",
                "name": "orisha",
                "description": "The Orisha web server",
                "default_branch": "main",
                "maintainers": ["ada"],
                "labels": {
                    "bug": {"name": "bug", "color": "d73a4a"},
                    "performance": {"name": "performance", "color": "fbca04"},
                    "triaged": {"name": "triaged", "color": "0e8a16"},
                },
                "issues": {
                    1: {
                        "number": 1,
                        "title": "Keep the pump honest under keep-alive",
                        "body": "The connection lifecycle is part of the benchmark surface.",
                        "author": "ada",
                        "state": "closed",
                        "labels": ["performance"],
                        "comments": [],
                    }
                },
                "next_issue_number": 2,
                "next_comment_id": 1,
            },
        }

    def repo(self, owner: str, name: str) -> Json | None:
        return self.repos.get((owner, name))

    def issue(self, owner: str, name: str, number: int) -> Json | None:
        repo = self.repo(owner, name)
        if repo is None:
            return None
        return repo["issues"].get(int(number))

    @staticmethod
    def public_issue(issue: Json, include_comments: bool = False) -> Json:
        out = {
            "number": issue["number"],
            "title": issue["title"],
            "body": issue["body"],
            "author": issue["author"],
            "state": issue["state"],
            "labels": list(issue["labels"]),
        }
        if include_comments:
            out["comments"] = deepcopy(issue["comments"])
        return out

    def unknown_actor(self, actor: str) -> Json | None:
        if actor not in self.users:
            return outcome("unknown-actor", {"actor": actor})
        return None

    def missing_repo_or_issue(self, owner: str, name: str, number: int | None = None) -> Json | None:
        if self.repo(owner, name) is None:
            return outcome("missing", {"repository": f"{owner}/{name}"})
        if number is not None and self.issue(owner, name, number) is None:
            return outcome("missing", {"issue": number})
        return None

    def maintainer_required(self, actor: str, repo: Json) -> Json | None:
        if actor not in repo["maintainers"]:
            return outcome("forbidden", {"actor": actor, "required": "maintainer"})
        return None

    def execute(self, op: str, args: Json) -> Json:
        method = getattr(self, f"op_{op}", None)
        if method is None:
            return outcome("unknown-operation", {"op": op})
        return method(**args)

    def op_get_repository(self, owner: str, name: str) -> Json:
        repo = self.repo(owner, name)
        if repo is None:
            return outcome("missing", {"repository": f"{owner}/{name}"})
        return outcome("found", {
            "owner": repo["owner"],
            "name": repo["name"],
            "description": repo["description"],
            "default_branch": repo["default_branch"],
            "open_issues": sum(1 for i in repo["issues"].values() if i["state"] == "open"),
        })

    def op_list_labels(self, owner: str, name: str) -> Json:
        repo = self.repo(owner, name)
        if repo is None:
            return outcome("missing", {"repository": f"{owner}/{name}"})
        return outcome("found", sorted((deepcopy(v) for v in repo["labels"].values()), key=lambda x: x["name"]))

    def op_list_issues(self, owner: str, name: str) -> Json:
        repo = self.repo(owner, name)
        if repo is None:
            return outcome("missing", {"repository": f"{owner}/{name}"})
        rows = [self.public_issue(repo["issues"][n]) for n in sorted(repo["issues"])]
        return outcome("found", rows)

    def op_get_issue(self, owner: str, name: str, number: int) -> Json:
        missing = self.missing_repo_or_issue(owner, name, number)
        if missing:
            return missing
        return outcome("found", self.public_issue(self.issue(owner, name, number)))

    def op_get_issue_thread(self, owner: str, name: str, number: int) -> Json:
        missing = self.missing_repo_or_issue(owner, name, number)
        if missing:
            return missing
        return outcome("found", self.public_issue(self.issue(owner, name, number), include_comments=True))

    def op_create_issue(self, actor: str, owner: str, name: str, title: str, body: str, labels: list[str]) -> Json:
        bad_actor = self.unknown_actor(actor)
        if bad_actor:
            return bad_actor
        repo = self.repo(owner, name)
        if repo is None:
            return outcome("missing", {"repository": f"{owner}/{name}"})
        if not title or not body:
            return outcome("invalid", {"reason": "title and body are required"})
        unknown = [x for x in labels if x not in repo["labels"]]
        if unknown:
            return outcome("invalid", {"reason": "unknown labels", "labels": unknown})
        number = repo["next_issue_number"]
        repo["next_issue_number"] += 1
        issue = {
            "number": number,
            "title": title,
            "body": body,
            "author": actor,
            "state": "open",
            "labels": list(dict.fromkeys(labels)),
            "comments": [],
        }
        repo["issues"][number] = issue
        return outcome("created", self.public_issue(issue, include_comments=True))

    def op_add_comment(self, actor: str, owner: str, name: str, number: int, body: str) -> Json:
        bad_actor = self.unknown_actor(actor)
        if bad_actor:
            return bad_actor
        missing = self.missing_repo_or_issue(owner, name, number)
        if missing:
            return missing
        if not body:
            return outcome("invalid", {"reason": "body is required"})
        repo = self.repo(owner, name)
        issue = self.issue(owner, name, number)
        comment = {"id": repo["next_comment_id"], "author": actor, "body": body}
        repo["next_comment_id"] += 1
        issue["comments"].append(comment)
        return outcome("commented", deepcopy(comment))

    def op_close_issue(self, actor: str, owner: str, name: str, number: int) -> Json:
        bad_actor = self.unknown_actor(actor)
        if bad_actor:
            return bad_actor
        missing = self.missing_repo_or_issue(owner, name, number)
        if missing:
            return missing
        repo = self.repo(owner, name)
        forbidden = self.maintainer_required(actor, repo)
        if forbidden:
            return forbidden
        issue = self.issue(owner, name, number)
        if issue["state"] == "closed":
            return outcome("already-closed", self.public_issue(issue))
        issue["state"] = "closed"
        return outcome("closed", self.public_issue(issue))

    def op_add_label(self, actor: str, owner: str, name: str, number: int, label: str) -> Json:
        bad_actor = self.unknown_actor(actor)
        if bad_actor:
            return bad_actor
        missing = self.missing_repo_or_issue(owner, name, number)
        if missing:
            return missing
        repo = self.repo(owner, name)
        forbidden = self.maintainer_required(actor, repo)
        if forbidden:
            return forbidden
        if label not in repo["labels"]:
            return outcome("invalid", {"reason": "unknown label", "label": label})
        issue = self.issue(owner, name, number)
        if label in issue["labels"]:
            return outcome("already-labeled", self.public_issue(issue))
        issue["labels"].append(label)
        issue["labels"].sort()
        return outcome("labeled", self.public_issue(issue))

    def op_get_comment_count(self, owner: str, name: str, number: int) -> Json:
        missing = self.missing_repo_or_issue(owner, name, number)
        if missing:
            return missing
        return outcome("found", {"count": len(self.issue(owner, name, number)["comments"])})
