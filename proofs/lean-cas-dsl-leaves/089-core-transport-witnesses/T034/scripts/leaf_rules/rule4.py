"""Rule 4: no file of `backends/` names the program or the tests that use the leaves."""

from __future__ import annotations

import re

from leaf_rules.tree import Tree

REFUSED = re.compile(r"CasElaborator|tests/(?:acceptance|core|fixed|generated)")
CASES = [
    (
        "backends/codec.py",
        "def number(value):\n",
        "def number(value):  # as in tests/core\n",
        "rule 4: backends/codec.py:1 names tests/core",
    ),
]


def findings(tree: Tree) -> list[str]:
    return [
        f"rule 4: {path}:{number} names {text}"
        for path, source in tree.sources.items()
        for number, line in enumerate(source.text.splitlines(), start=1)
        for text in REFUSED.findall(line)
    ]
