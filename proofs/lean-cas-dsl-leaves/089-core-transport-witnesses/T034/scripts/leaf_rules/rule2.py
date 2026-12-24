"""Rule 2: the manifest registers only operations and inputs that the contract declares."""

from __future__ import annotations

from leaf_rules.tree import Tree

CASES = [
    (
        "leaves.json",
        '"input": "obj.set", "backend": "alpha"',
        '"input": "obj.bag", "backend": "alpha"',
        "rule 2: obj.bag is not declared by the contract",
    ),
]


def findings(tree: Tree) -> list[str]:
    registered = set()
    for registration in tree.registrations:
        registered.update({registration.operation, registration.input})
    return [
        f"rule 2: {identifier} is not declared by the contract"
        for identifier in sorted(registered)
        if identifier.split("#", 1)[0] not in tree.declared
    ]
