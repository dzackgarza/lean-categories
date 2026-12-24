"""The files, the manifest and the contract names that the five leaf rules read."""

from __future__ import annotations

import ast
import json
from collections.abc import Iterator
from dataclasses import dataclass
from pathlib import Path


@dataclass(frozen=True)
class Source:
    """One Python file of `backends/`, with its text and its syntax tree."""

    text: str
    syntax: ast.Module


@dataclass(frozen=True)
class Registration:
    operation: str
    input: str
    backend: str


@dataclass(frozen=True)
class Tree:
    """`sources` has the path of each file of `backends/`, and `backends` for the path of
    each file that the manifest starts the names of the entries that start it."""

    sources: dict[str, Source]
    backends: dict[str, frozenset[str]]
    registrations: tuple[Registration, ...]
    declared: frozenset[str]


def identifiers(value: object) -> Iterator[str]:
    """The values of the key `id` at any depth."""
    if isinstance(value, dict):
        if "id" in value:
            yield value["id"]
        for item in value.values():
            yield from identifiers(item)
    elif isinstance(value, list):
        for item in value:
            yield from identifiers(item)


def read_tree(root: Path, declared_ports: str) -> Tree:
    """Read the repository at `root`; `declared_ports` is the text of the contract export."""
    sources = {}
    for file in sorted((root / "backends").glob("*.py")):
        text = file.read_text(encoding="utf-8")
        path = f"backends/{file.name}"
        sources[path] = Source(text, ast.parse(text, path))
    manifest = json.loads((root / "leaves.json").read_text(encoding="utf-8"))
    names: dict[str, set[str]] = {}
    for entry in manifest["backends"]:
        started = [argument for argument in entry["args"] if argument in sources]
        if len(started) != 1:
            raise ValueError(f"the entry {entry['name']} does not start one file of backends/")
        names.setdefault(started[0], set()).add(entry["name"])
    known = {name for entries in names.values() for name in entries}
    registrations = tuple(
        Registration(item["operation"], item["input"], item["backend"])
        for item in manifest["registrations"]
    )
    for registration in registrations:
        if registration.backend not in known:
            raise ValueError(f"a registration names the unknown backend {registration.backend}")
    return Tree(
        sources=sources,
        backends={path: frozenset(names[path]) for path in sorted(names)},
        registrations=registrations,
        declared=frozenset(identifiers(json.loads(declared_ports))),
    )
