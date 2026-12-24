"""A small repository without a finding, and changed copies of it for the self-tests."""

from __future__ import annotations

import tempfile
from pathlib import Path

from leaf_rules.tree import Tree, read_tree

DECLARED_PORTS = '{"entries": [{"id": "op.size", "inputs": [{"id": "obj.set"}]}, {"id": "op.lift"}]}\n'
FILES = {
    "leaves.json": """{
  "backends": [
    {"name": "alpha", "command": "python3", "args": ["backends/alpha.py"]},
    {"name": "beta", "command": "python3", "args": ["backends/beta.py"]}
  ],
  "registrations": [
    {"operation": "op.size", "input": "obj.set", "backend": "alpha"},
    {"operation": "op.lift#obj", "input": "obj.set", "backend": "beta"}
  ]
}
""",
    "backends/alpha.py": """import tempfile

from cas_port import serve
from codec import number


def size(value):
    with tempfile.NamedTemporaryFile("w") as file:
        file.write(str(value))
    return number(len(value))


serve("alpha", "1", "0.1.0", {"op.size": size})
""",
    "backends/beta.py": """from cas_port import serve

LIFT = "op.lift"


def lift(value):
    return value


serve("beta", "1", "0.1.0", {LIFT + "#obj": lift})
""",
    "backends/codec.py": """def number(value):
    return {"ctor": "finite", "args": [value]}
""",
}


def changed_tree(path: str = "", old: str = "", new: str = "") -> Tree:
    """The tree of the example; with a path, `old` is replaced by `new` once in that file."""
    files = dict(FILES)
    if path:
        if files[path].count(old) != 1:
            raise ValueError(f"{old!r} does not occur once in {path}")
        files[path] = files[path].replace(old, new)
    with tempfile.TemporaryDirectory() as directory:
        root = Path(directory)
        (root / "backends").mkdir()
        for name, text in files.items():
            (root / name).write_text(text, encoding="utf-8")
        return read_tree(root, DECLARED_PORTS)
