#!/usr/bin/env python3
"""How much of the recent history realized definitions, and whether it touched the scheduler.

A commit counts as a realization when it adds `[realized]` to a mapping row that did not carry
it before, or when it rewrites a `[realized]` row together with Lean source (a false realization
rebuilt as an actual construction). Confirmations in the stub audit are reading, not construction,
and are not counted. Everything else — selector refreshes, records, acceptance
passes, reclassification, row edits without Lean — is not.

Catalogue-interface work and consumer intake form a third class: they expose mathematics that is
formalized already, or answer a consumer's request, and count neither for nor against the
selection of corpus units (`is_interface`).
Run before choosing the next unit (AGENTS.md, "Definitions are constructed, not deferred").
"""

from __future__ import annotations

import argparse
import re
import subprocess
import sys
from collections.abc import Sequence
from typing import NamedTuple

UNIT = re.compile(r"^[+-]\|\s*`([A-Z0-9]+-[A-Z0-9-]+)`")
SCHEDULER = (
    "scripts/foundational_frontier.py",
    "scripts/foundational_definition_index.py",
    "tests/test_foundational_frontier.py",
)
INTERFACE = ("LeanCategories/Catalogue/", "specs/012-category-interfaces/")


class Commit(NamedTuple):
    """What the report reads of one commit."""

    name: str
    parents: int
    subject: str
    paths: tuple[str, ...]
    new: frozenset[str]
    """Rows newly marked `[realized]`."""
    rewritten: frozenset[str]
    """`[realized]` rows rewritten in place."""


def git(*args: str) -> str:
    return subprocess.run(["git", *args], check=True, capture_output=True, text=True).stdout


def realized_rows(commit: str) -> tuple[set[str], set[str]]:
    """Rows newly marked `[realized]`, and `[realized]` rows rewritten in place."""
    before: set[str] = set()
    after: set[str] = set()
    for line in git("show", "--format=", "--unified=0", commit, "--", "corpus").splitlines():
        match = UNIT.match(line)
        if not match or "[realized]" not in line:
            continue
        (after if line.startswith("+") else before).add(match.group(1))
    return after - before, after & before


def is_interface(commit: Commit) -> bool:
    """Whether the commit is catalogue-interface work or consumer intake.

    A merge only joins other commits, which the report reads by themselves.
    """
    if commit.parents > 1:
        return False
    intake = "COMPLAINTS.md" in commit.paths and any(
        path.startswith("LeanCategories/") and path.endswith(".lean") for path in commit.paths
    )
    return (
        commit.subject.startswith("catalogue:")
        or any(path.startswith(INTERFACE) for path in commit.paths)
        or intake
    )


def report(commits: Sequence[Commit]) -> tuple[list[str], int]:
    """The printed lines and the exit code for the given commits, newest first."""
    lines: list[str] = []
    realizing = interface = 0
    for commit in commits:
        rebuilt = commit.rewritten if any(path.endswith(".lean") for path in commit.paths) else frozenset()
        if commit.new or rebuilt:
            realizing += 1
            mark = f"realized {len(commit.new)}" if commit.new else f"rebuilt {len(rebuilt)}"
        elif is_interface(commit):
            interface += 1
            mark = "interface work"
        else:
            mark = "no realization"
        scheduler = [path for path in commit.paths if path in SCHEDULER]
        flag = f"  SCHEDULER CHANGED: {', '.join(scheduler)}" if scheduler else ""
        lines.append(f"{commit.name}  {mark:<16} {commit.subject[:70]}{flag}")
    judged = len(commits) - interface
    lines += [
        "",
        f"{interface} of {len(commits)} recent commits are catalogue-interface work or consumer intake: not judged.",
    ]
    if judged < 5:
        lines.append(f"{judged} other commits since the governing rules last changed; too few to judge. Carry on.")
        return lines, 0
    share = realizing / judged
    lines.append(f"{realizing} of {judged} other commits realized a definition ({share:.0%}).")
    if share < 0.5:
        lines.append(
            "Below half: stop selecting units. Read these commits, name the rule or constraint being "
            "cycled on, and fix that governing text (or file it for the owner) before more repairs."
        )
        return lines, 1
    return lines, 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("-n", type=int, default=20, help="how many recent commits to read")
    args = parser.parse_args()

    # Judge only work done under the current rules: a window reaching back past the last change
    # to the governing section would tell a freshly corrected worker to stop and re-diagnose
    # history that has already been diagnosed.
    baseline = git(
        "log", "-1", "--format=%H", "-S", "## Definitions are constructed, not deferred", "--", "AGENTS.md"
    ).strip()
    span = [f"{baseline}..HEAD"] if baseline else []
    commits = []
    for entry in git("log", f"-{args.n}", "--format=%h%x09%p%x09%s", *span).splitlines():
        name, parents, subject = entry.split("\t", 2)
        new, rewritten = realized_rows(name)
        paths = git("show", "--format=", "--name-only", name).splitlines()
        commits.append(
            Commit(name, len(parents.split()), subject, tuple(paths), frozenset(new), frozenset(rewritten))
        )
    lines, code = report(commits)
    print("\n".join(lines))
    return code


if __name__ == "__main__":
    sys.exit(main())
