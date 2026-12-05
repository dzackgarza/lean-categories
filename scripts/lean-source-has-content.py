#!/usr/bin/env python3
"""Exit 0 only when a Lean source selects at least one case.

The focused tier treats one file as the unit of elaboration, so a missing,
empty or comment-only file selects no case. This is the selector check that the
byte-size test cannot make; it strips Lean line and block comments and requires
some remaining source text.
"""
from __future__ import annotations

import re
import sys


def main() -> int:
    if len(sys.argv) != 2:
        print("lean-source-has-content: expected one .lean path", file=sys.stderr)
        return 2
    text = open(sys.argv[1], encoding="utf-8", errors="replace").read()
    text = re.sub(r"/-.*?-/", "", text, flags=re.S)
    text = re.sub(r"--[^\n]*", "", text)
    return 0 if text.strip() else 1


if __name__ == "__main__":
    raise SystemExit(main())
