"""Values of tests/core-transport/C11.cas and C12.cas, with a map as the tuple of its values."""

def after(g, f):
    return tuple(g[y] for y in f)

# C11: the diagonal of {0, 1}; the map m with the values 0, 2
diagonal = tuple((x, x) for x in range(2))
assert [p[0] for p in diagonal] == [0, 1] == [p[1] for p in diagonal]
m = (0, 2)
assert tuple((m[a], m[b]) for a, b in diagonal) == tuple((y, y) for y in m)

# C12: maps between P = {0, 1} and Q = {0, 1, 2}, all with 0 at 0
h, k, u, v, w = (0, 2), (0, 1, 0), (0, 1), (0, 0, 1), (0, 1, 0)
assert after(k, u) == after(v, h) == (0, 1)
assert after(w, h) == (0, 0) != after(k, u)
# all squares from h to k: which pairs of pointed maps satisfy the equation
squares = [(a, b) for a in [(0, x) for x in range(3)] for b in [(0, x, y) for x in range(2) for y in range(2)]
           if after(k, a) == after(b, h)]
assert (u, v) in squares and (u, w) not in squares and len(squares) == 6
print("squares from h to k:", len(squares), "of 12")
print("CoreArrows.py: all values agree")
