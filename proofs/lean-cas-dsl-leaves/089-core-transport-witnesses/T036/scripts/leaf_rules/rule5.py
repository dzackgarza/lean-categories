"""Rule 5: a value leaves a backend only as a contract value."""

from __future__ import annotations

import ast

from leaf_rules.tree import Source, Tree

CHANNELS = {"socket", "multiprocessing", "pickle", "shelve"}
WRITERS = {"write_text", "write_bytes"}
CASES = [
    (
        "backends/beta.py",
        "    return value\n",
        '    open("/data/value", "w").write(str(value))\n    return value\n',
        "rule 5: backends/beta.py:7 uses open",
    ),
]


def temporary_names(source: Source) -> set[str]:
    """`tempfile`, and the names whose value is made from it by assignments and `with`."""
    bindings = []
    for node in ast.walk(source.syntax):
        if isinstance(node, ast.ImportFrom) and node.module == "tempfile":
            bindings += [({alias.asname or alias.name}, {"tempfile"}) for alias in node.names]
        elif isinstance(node, ast.Assign):
            for target in node.targets:
                bindings.append((names_in(target), names_in(node.value)))
        elif isinstance(node, ast.withitem) and node.optional_vars is not None:
            bindings.append((names_in(node.optional_vars), names_in(node.context_expr)))
    temporary = {"tempfile"}
    for _ in bindings:
        for targets, used in bindings:
            if used & temporary:
                temporary |= targets
    return temporary


def names_in(node: ast.AST) -> set[str]:
    return {item.id for item in ast.walk(node) if isinstance(item, ast.Name)}


def written_path(call: ast.Call) -> tuple[str, ast.expr] | None:
    """For a call that opens a file for writing: its name, and the expression of the path."""
    mode = next((item.value for item in call.keywords if item.arg == "mode"), None)
    function = call.func
    if isinstance(function, ast.Attribute) and function.attr in WRITERS:
        return function.attr, function.value
    if isinstance(function, ast.Name) and function.id == "open" and call.args:
        name, path, mode = "open", call.args[0], mode or (call.args[1:2] or [None])[0]
    elif isinstance(function, ast.Attribute) and function.attr == "open":
        name, path = "open", ast.Tuple([function.value, *call.args[:1]], ast.Load())
        modes = [mode] if mode else call.args[:2]
        constant = [item for item in modes if isinstance(item, ast.Constant)]
        mode = next((item for item in constant if is_mode(item.value)), None)
    else:
        return None
    if mode is None or (isinstance(mode, ast.Constant) and not set("wax+") & set(str(mode.value))):
        return None
    return name, path


def is_mode(value: object) -> bool:
    return isinstance(value, str) and bool(value) and set(value) <= set("rwaxbt+")


def findings(tree: Tree) -> list[str]:
    result = []
    for path, source in tree.sources.items():
        temporary, used = temporary_names(source), set()
        for node in ast.walk(source.syntax):
            if isinstance(node, ast.Import):
                modules = {alias.name.split(".")[0] for alias in node.names}
                used |= {(node.lineno, name) for name in modules & CHANNELS}
            elif isinstance(node, ast.ImportFrom):
                used |= {(node.lineno, name) for name in {(node.module or "").split(".")[0]} & CHANNELS}
            elif isinstance(node, ast.Call):
                written = written_path(node)
                if written and not names_in(written[1]) & temporary:
                    used.add((node.lineno, written[0]))
        result += [f"rule 5: {path}:{line} uses {name}" for line, name in sorted(used)]
    return result
