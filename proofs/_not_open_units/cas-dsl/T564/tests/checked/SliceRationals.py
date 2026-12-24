"""Positions in ℚ and ℚ², found by listing codes and pairs in order.
The checked Lean file proves them from the published definitions; this file uses none of them."""
from fractions import Fraction
from math import gcd

def integer(a):
    """The integer at position a in 0, -1, 1, -2, 2, ..."""
    return a // 2 if a % 2 == 0 else -(a + 1) // 2

def by_code(bound):
    """All rationals whose pair (a, d) has both entries below the bound, sorted by code."""
    found = []
    for a in range(bound):
        for d in range(1, bound):
            if gcd(integer(a), d) == 1:
                found.append((d * d + a if a < d else a * a + a + d, Fraction(integer(a), d)))
    return sorted(found)

codes = by_code(60)
rationals = [q for _, q in codes]
place = {q: n for n, q in enumerate(rationals)}
F = Fraction
assert rationals[:12] == [F(0), F(-1), F(-1, 2), F(1), F(1, 2), F(-1, 3), F(1, 3), F(-2),
                          F(-2, 3), F(-1, 4), F(1, 4), F(2)]
assert [c for c, _ in codes[:12]] == [1, 3, 5, 7, 8, 10, 11, 13, 15, 17, 18, 21]

# pairs of positions, by their sum and then by the first entry
pairs = [(r, s - r) for s in range(40) for r in range(s + 1)]
square = [(rationals[r], rationals[s]) for r, s in pairs]
assert square[0] == (0, 0)
assert square[17] == (F(-1, 2), 1)
assert square[49] == (F(1, 2), F(-1, 3))
assert square[300] == (0, F(3, 2))
print("first rationals:", ", ".join(map(str, rationals[:8])))
print("17", tuple(map(str, square[17])), " 49", tuple(map(str, square[49])), " 300", tuple(map(str, square[300])))
print("SliceRationals.py: all values agree")
