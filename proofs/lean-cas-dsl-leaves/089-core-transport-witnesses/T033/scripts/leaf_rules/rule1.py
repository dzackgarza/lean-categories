"""Rule 1: a backend, and a helper that it uses, neither imports nor names another backend."""

from __future__ import annotations

import ast
from pathlib import PurePosixPath

from leaf_rules.tree import Source, Tree

CASES = [
    (
        "backends/codec.py",
        "def number(value):\n",
        "import beta\n\n\ndef number(value):\n",
        "rule 1: backends/codec.py uses backends/beta.py",
    ),
]


def used_files(source: Source, files: list[str]) -> set[str]:
    """The files of `files` that an import or a string constant of `source` names."""
    modules, strings = set(), []
    for node in ast.walk(source.syntax):
        if isinstance(node, ast.Import):
            modules.update(alias.name for alias in node.names)
        elif isinstance(node, ast.ImportFrom):
            modules.add(node.module or "")
            modules.update(alias.name for alias in node.names)
        elif isinstance(node, ast.Constant) and isinstance(node.value, str):
            strings.append(node.value)
    used = set()
    for file in files:
        path = PurePosixPath(file)
        parts = {part for module in modules for part in module.split(".")}
        if path.stem in parts or any(text == path.stem or path.name in text for text in strings):
            used.add(file)
    return used


def findings(tree: Tree) -> list[str]:
    files = list(tree.sources)
    uses = {path: used_files(source, files) - {path} for path, source in tree.sources.items()}
    reached = set(tree.backends)
    waiting = list(tree.backends)
    while waiting:
        for file in uses[waiting.pop()] - reached:
            reached.add(file)
            waiting.append(file)
    return [
        f"rule 1: {path} uses {file}"
        for path in sorted(reached)
        for file in sorted(uses[path])
        if file in tree.backends
    ]
