#!/usr/bin/env python3
"""Exit 0 only when a Lean source selects at least one case.

The focused tier treats one file as the unit of elaboration, so a missing,
empty or comment-only file selects no case. Lean block comments nest, and
comment markers inside string literals are not comments; this scanner tracks
both instead of using a non-nesting regular expression.
"""
from __future__ import annotations

import sys


def visible_source(text: str) -> str:
    out: list[str] = []
    depth = 0
    in_string = False
    i = 0
    while i < len(text):
        char = text[i]
        nxt = text[i + 1] if i + 1 < len(text) else ""
        if depth:
            if char == "/" and nxt == "-":
                depth += 1
                i += 2
                continue
            if char == "-" and nxt == "/":
                depth -= 1
                i += 2
                continue
            i += 1
            continue
        if in_string:
            out.append(char)
            if char == "\\" and nxt:
                out.append(nxt)
                i += 2
                continue
            if char == '"':
                in_string = False
            i += 1
            continue
        if char == '"':
            in_string = True
            out.append(char)
            i += 1
            continue
        if char == "/" and nxt == "-":
            depth = 1
            i += 2
            continue
        if char == "-" and nxt == "-":
            newline = text.find("\n", i)
            if newline < 0:
                break
            i = newline
            continue
        out.append(char)
        i += 1
    return "".join(out)


def main() -> int:
    if len(sys.argv) != 2:
        print("lean-source-has-content: expected one .lean path", file=sys.stderr)
        return 2
    text = open(sys.argv[1], encoding="utf-8", errors="replace").read()
    return 0 if visible_source(text).strip() else 1


if __name__ == "__main__":
    raise SystemExit(main())
