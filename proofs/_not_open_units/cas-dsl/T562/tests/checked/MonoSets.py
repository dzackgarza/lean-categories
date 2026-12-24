"""Finite values of tests/fixed/087-mono-sets, found without lean-categories.

The set Fin(n) is range(n), a map is the tuple of its values and a subset is a frozenset. A point of
X + 1 is a point of X, or None for the added point. Sources of the counts: OEIS A007318 (Pascal's
triangle) and A008279 (injections), read by rows.
"""

from itertools import combinations, product


def after(g, f):
    """The composite g o f."""
    return tuple(g[y] for y in f)


def injective(f):
    return len(set(f)) == len(f)


def image(f, subset):
    return frozenset(f[x] for x in subset)


def indicator(size, subset):
    return tuple(int(x in subset) for x in range(size))


def partial_inverse(f, target):
    """The map from range(target) to the source of f with one added point."""
    return tuple(next((x for x, y in enumerate(f) if y == point), None) for point in range(target))


def subsets(size, k):
    return [frozenset(s) for s in combinations(range(size), k)]


checks = 0


def check(name, *equations):
    """Compare the pairs (computed value, value in the statements) and print one line."""
    global checks
    for found, expected in equations:
        assert found == expected, (name, found, expected)
    checks += 1
    print("ok", name)


f, g, c, d, h = (2, 0, 3), (1, 3, 4, 0), (1, 2, 0), (2, 0, 1), (0, 2)
p01, p02, p12, swap = (0, 1), (0, 2), (1, 2), (1, 0)

check("composites", (after(g, f), (4, 1, 0)), (after(c, c), d), (after(d, c), (0, 1, 2)), (after((0, 0), (1,)), (0,)))
check("different maps", (after(f, c) != f, True), (sorted(after(f, c)), sorted(f)))
check("the maps of the statements are injective",
      (all(map(injective, (f, g, c, d, h, p01, p02, p12, swap, (), (1,)))), True))

check("subsets listed by maps",
      (sorted(p01), [0, 1]), (sorted(p02), [0, 2]), (sorted(p12), [1, 2]), (sorted(after(p02, swap)), [0, 2]))
check("images under f", (image(f, p02), {2, 3}), (image(f, p01), {0, 2}), (image(f, p12), {0, 3}), (image(f, ()), set()))
check("images under g after f", (image(after(g, f), p02), {0, 4}), (image(g, image(f, p02)), {0, 4}))
check("image under the inclusion of {0, 1}", (image(p01, (0, 1)), {0, 1}))
check("the 3-cycle permutes the pairs", (image(c, p01), {1, 2}), (image(c, p12), {0, 2}), (image(c, p02), {0, 1}))
check("the transposition fixes {0, 1}", (image(swap, (0, 1)), {0, 1}))

check("indicators",
      (indicator(3, p02), (1, 0, 1)), (indicator(4, image(f, p02)), (0, 0, 1, 1)),
      (indicator(3, ()), (0, 0, 0)), (indicator(3, (0, 1, 2)), (1, 1, 1)), (indicator(3, (1,)), (0, 1, 0)))
check("x lies in S exactly when f(x) lies in f(S)",
      *((after(indicator(4, image(f, s)), f), indicator(3, s)) for k in range(4) for s in subsets(3, k)))

to_f, to_g, to_h = partial_inverse(f, 4), partial_inverse(g, 5), partial_inverse(h, 3)
check("partial inverses",
      (to_f, (1, None, 0, 2)), (to_g, (3, 0, None, 1, 2)), (to_h, (0, None, 1)),
      (partial_inverse((0, 1, 2), 3), (0, 1, 2)), (after(to_f, f), (0, 1, 2)), (after(to_g, g), (0, 1, 2, 3)))
check("the partial inverse of a composite",
      (tuple(None if y is None else to_f[y] for y in to_g), partial_inverse(after(g, f), 5)))
check("f after its partial inverse is not the identity at 1",
      (tuple(None if x is None else f[x] for x in to_f), (0, None, 2, 3)))

check("subsets of 3 elements", ([len(subsets(3, k)) for k in range(5)], [1, 3, 3, 1, 0]))
check("subsets of 5 elements", ([len(subsets(5, k)) for k in range(6)], [1, 5, 10, 10, 5, 1]))
check("injections into 3 elements",
      ([sum(map(injective, product(range(3), repeat=k))) for k in range(5)], [1, 3, 6, 6, 0]))
words = list(product(range(3), repeat=2))
check("positions of the words without a repeated letter",
      ([n for n, word in enumerate(words) if injective(word)], [1, 2, 3, 5, 6, 7]),
      ([words[n] for n in (0, 4, 8)], [(0, 0), (1, 1), (2, 2)]))
check("injections with the same image",
      *((after(words[a], swap), words[b]) for a, b in ((1, 3), (2, 6), (5, 7))))

# The refused files. The points of X + Y are the pairs (0, x) and (1, y).
refused = {
    "copairing-of-identities": [x for _, x in [(0, 0), (1, 0)]],
    "empty-subsets-of-noninjective": [0, 0],
    "noninjective": [0, 0],
    "partial-inverse-of-map": [0, 0],
    "projection": [pair[0] for pair in product(range(2), repeat=2)],
    "repeated-word-00": words[0],
    "repeated-word-11": words[4],
    "repeated-word-22": words[8],
    "subsets-of-noninjective": [0, 0],
    "three-into-two": [0, 1, 0],
}
for name, values in refused.items():
    same = [(x, y) for x, y in combinations(range(len(values)), 2) if values[x] == values[y]]
    check(f"refused {name}: a value is repeated", (bool(same), True))
check("refused wrong-size: no list of 3 different elements is a subset with 2 elements",
      ({len(set(word)) for word in product(range(3), repeat=3) if injective(word)}, {3}))
check("no injection from 3 into 2 elements", (any(map(injective, product(range(2), repeat=3))), False))

print("MonoSets.py: all values agree")
