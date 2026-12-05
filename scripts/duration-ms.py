#!/usr/bin/env python3
"""Print a positive duration (60s, 300s, 10m, 1h) as milliseconds.

Shared by the admission boundary and the Beam release step so both use one
definition of the focused budget.
"""
from __future__ import annotations

import math
import re
import sys


def main() -> int:
    if len(sys.argv) != 2:
        print("duration-ms: expected one duration", file=sys.stderr)
        return 2
    text = sys.argv[1]
    match = re.fullmatch(r"([0-9]+(?:\.[0-9]+)?)(ms|s|m|h)?", text)
    if match is None:
        print(
            f"duration-ms: expected a positive duration such as 60s, 300s, 10m or 1h; got {text!r}",
            file=sys.stderr,
        )
        return 2
    units = {"ms": 1, "s": 1000, "m": 60_000, "h": 3_600_000}
    value = float(match.group(1)) * units[match.group(2) or "s"]
    if not math.isfinite(value) or value <= 0:
        print(f"duration-ms: duration must be positive and finite; got {text!r}", file=sys.stderr)
        return 2
    print(math.ceil(value))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
