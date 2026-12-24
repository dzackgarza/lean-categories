"""Rule 3: the handlers of a backend are the operations that the manifest registers for it."""

from __future__ import annotations

import ast

from leaf_rules.tree import Source, Tree

CASES = [
    (
        "backends/beta.py",
        '{LIFT + "#obj": lift}',
        '{LIFT + "#obj": lift, "op.size": lift}',
        "rule 3: backends/beta.py handles unregistered op.size",
    ),
    (
        "backends/alpha.py",
        '{"op.size": size}',
        "{}",
        "rule 3: backends/alpha.py has no handler for op.size",
    ),
    (
        "backends/beta.py",
        '{LIFT + "#obj": lift}',
        '{LIFT + "#obj": lift, lift(LIFT): lift}',
        "rule 3: backends/beta.py:10 handler key is not constant",
    ),
]


def module_constants(source: Source) -> dict[str, ast.expr]:
    """The values of the names that the module assigns exactly once, at its top level."""
    values, stored = {}, []
    for node in ast.walk(source.syntax):
        if isinstance(node, ast.Name) and isinstance(node.ctx, ast.Store):
            stored.append(node.id)
    for node in source.syntax.body:
        if isinstance(node, ast.Assign):
            for target in node.targets:
                if isinstance(target, ast.Name) and stored.count(target.id) == 1:
                    values[target.id] = node.value
    return values


def text_of(key: ast.expr | None, constants: dict[str, ast.expr]) -> str | None:
    """The value of a constant expression of strings and module constants, or None."""
    if isinstance(key, ast.Constant) and isinstance(key.value, str):
        return key.value
    if isinstance(key, ast.Name) and key.id in constants:
        rest = {name: value for name, value in constants.items() if name != key.id}
        return text_of(constants[key.id], rest)
    if isinstance(key, ast.BinOp) and isinstance(key.op, ast.Add):
        left, right = text_of(key.left, constants), text_of(key.right, constants)
        return None if left is None or right is None else left + right
    return None


def handlers(source: Source) -> tuple[set[str], list[int]]:
    """The handler keys of the calls of `serve`, and the lines of keys that are not constant."""
    constants, keys, lines = module_constants(source), set(), []
    for node in ast.walk(source.syntax):
        if not isinstance(node, ast.Call):
            continue
        name = getattr(node.func, "id", getattr(node.func, "attr", ""))
        if name != "serve":
            continue
        table = node.args[-1] if node.args else None
        if isinstance(table, ast.Name):
            table = constants.get(table.id)
        if not isinstance(table, ast.Dict):
            lines.append(node.lineno)
            continue
        for key, value in zip(table.keys, table.values):
            text = text_of(key, constants)
            if text is None:
                lines.append((key or value).lineno)
            else:
                keys.add(text)
    return keys, sorted(lines)


def findings(tree: Tree) -> list[str]:
    result = []
    for path, names in tree.backends.items():
        registered = {item.operation for item in tree.registrations if item.backend in names}
        handled, lines = handlers(tree.sources[path])
        result += [f"rule 3: {path} handles unregistered {key}" for key in sorted(handled - registered)]
        if lines:
            result += [f"rule 3: {path}:{line} handler key is not constant" for line in lines]
        else:
            result += [f"rule 3: {path} has no handler for {key}" for key in sorted(registered - handled)]
    return result
