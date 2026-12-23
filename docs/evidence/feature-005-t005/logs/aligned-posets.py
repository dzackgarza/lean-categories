"""Independent recomputation of T005 poset facts from the Lean definitions.

Carrier and order are read literally from Semantic.lean:3494-3497 (DayDoubling =
subposet of alpha x Bool: (x,false) iff x in lowerClosure S; (x,true) iff
x notin lowerClosure S or x in S; inherited product order), specialised to the
two intervals used in ClassifierIdentityTests.lean.
"""
from itertools import product, combinations


def down_closure(alpha, le, S):
    return {x for x in alpha if any(le(x, s) for s in S)}


def day_carrier(alpha, le, S):
    dc = down_closure(alpha, le, S)
    out = []
    for x in alpha:
        for tag in (False, True):
            if (x in dc) if not tag else (x not in dc or x in S):
                out.append((x, tag))
    return sorted(out, key=repr)


def lattice_from(carrier, le):
    n = len(carrier)
    idx = {p: i for i, p in enumerate(carrier)}
    sup = [[None] * n for _ in range(n)]
    inf = [[None] * n for _ in range(n)]
    for i, a in enumerate(carrier):
        for j, b in enumerate(carrier):
            ups = [c for c in carrier if le(a, c) and le(b, c)]
            lows = [c for c in carrier if le(c, a) and le(c, b)]
            sups = [c for c in ups if all(le(c, u) for u in ups)]
            infs = [c for c in lows if all(le(l, c) for l in lows)]
            if len(sups) != 1 or len(infs) != 1:
                return None, None, f"not a lattice at {a},{b}"
            sup[i][j], inf[i][j] = idx[sups[0]], idx[infs[0]]
    return sup, inf, None


def distributive(carrier, sup, inf):
    n = len(carrier)
    bad = []
    for i, j, k in product(range(n), repeat=3):
        if inf[i][sup[j][k]] != sup[inf[i][j]][inf[i][k]]:
            bad.append((i, j, k, "meet over join"))
        if sup[i][inf[j][k]] != inf[sup[i][j]][sup[i][k]]:
            bad.append((i, j, k, "join over meet"))
    return bad


def covers(carrier, le):
    return [(a, b) for a in carrier for b in carrier
            if a != b and le(a, b) and not any(
                c not in (a, b) and le(a, c) and le(c, b) for c in carrier)]


def left_modular(carrier, le, sup, inf, x):
    idx = {p: i for i, p in enumerate(carrier)}
    for y in carrier:
        for z in carrier:
            if not le(y, z):
                continue
            lhs = inf[sup[idx[y]][idx[x]]][idx[z]]
            rhs = sup[idx[y]][inf[idx[x]][idx[z]]]
            if lhs != rhs:
                return False, (y, z, carrier[lhs], carrier[rhs])
    return True, None


def longest_chain(carrier, le):
    """Longest strict chain, by DP over the finite order."""
    lt = lambda a, b: a != b and le(a, b)
    best = {p: [p] for p in carrier}
    for p in sorted(carrier, key=lambda p: sum(1 for q in carrier if lt(q, p))):
        below = [best[q] for q in carrier if lt(q, p)]
        if below:
            best[p] = max(below, key=len) + [p]
    return max(best.values(), key=len)


def downs_ets(elems, le):
    out = []
    for mask in range(1 << len(elems)):
        S = {elems[i] for i in range(len(elems)) if mask >> i & 1}
        if all((not le(b, a)) or b in S for a in S for b in elems):
            out.append(frozenset(S))
    return out


print("== 1. three-chain doubled at Icc 0 1 (the Lean DayDoubling carrier) ==")
alpha3 = [0, 1, 2]
leq3 = lambda a, b: a <= b
S3 = {0, 1}                                # Icc 0 1 in Fin 3
c3 = day_carrier(alpha3, leq3, S3)
print("carrier:", c3, "size:", len(c3))
sup3, inf3, err3 = lattice_from(c3, lambda p, q: p[0] <= q[0] and p[1] <= q[1])
le3 = lambda p, q: p[0] <= q[0] and p[1] <= q[1]
print("is a lattice:", err3 is None, err3 or "")
bad3 = distributive(c3, sup3, inf3)
print("distributive over all", len(c3) ** 3, "triples:", not bad3, bad3[:2])
print("covers:", covers(c3, le3))
print("is a chain:", all(le3(a, b) or le3(b, a) for a in c3 for b in c3))
names3 = {
    "chainThreeZeroZero": (0, False),
    "chainThreeZeroOne": (0, True),
    "chainThreeOneZero": (1, False),
    "chainThreeOneOne": (1, True),
    "chainThreeTwoOne": (2, True),
}
ix3 = {p: i for i, p in enumerate(c3)}
print("all five Lean named points lie in the carrier:",
      all(v in ix3 for v in names3.values()))
zz, zo, oz, oo, to = (ix3[names3[k]] for k in
                      ["chainThreeZeroZero", "chainThreeZeroOne", "chainThreeOneZero",
                       "chainThreeOneOne", "chainThreeTwoOne"])
print("zo sup oz == oo:", sup3[zo][oz] == oo, " zo inf oz == zz:", inf3[zo][oz] == zz)
print("the five order facts of chainThree_dayDoubling_fivePointLattice:",
      all(le3(c3[a], c3[b]) for a, b in [(zz, zo), (zz, oz), (zo, oo), (oz, oo), (oo, to)]))
print("chainThree_distinct (values pairwise distinct):",
      len({names3[k] for k in names3}) == 5)

print()
print("== 2. down-set lattice of the poset x < z, y < z ==")
P = ["x", "y", "z"]
ordP = {("x", "z"), ("y", "z")}
leP = lambda a, b: (a, b) in ordP
D = downs_ets(P, leP)
print("number of down-sets:", len(D), sorted([sorted(d) for d in D], key=lambda d: (len(d), d)))
P2 = ["b", "x", "y", "z"]
ordP2 = {("b", q) for q in P2} | ordP
leP2 = lambda a, b: a == b or (a, b) in ordP2
D2 = downs_ets(P2, leP2)
print("down-sets after adjoining a NEW BOTTOM:", len(D2),
      sorted([sorted(d) for d in D2], key=lambda d: (len(d), d)))
map3 = {
    frozenset():                names3["chainThreeZeroZero"],
    frozenset({"x"}):           names3["chainThreeOneZero"],
    frozenset({"y"}):           names3["chainThreeZeroOne"],
    frozenset({"x", "y"}):      names3["chainThreeOneOne"],
    frozenset({"x", "y", "z"}): names3["chainThreeTwoOne"],
}
print("keys are exactly the five down-sets:", set(map3) == set(D))
print("values are exactly the five carrier points:", set(map3.values()), set(map3.values()) == set(c3))
print("order isomorphism over all 25 pairs:",
      all((A <= B) == le3(map3[A], map3[B]) for A in D for B in D))
print("empty down-set |-> (0,false):", map3[frozenset()] == (0, False))
print("full down-set {x,y,z} |-> (2,true):", map3[frozenset(P)] == (2, True))

print()
print("== 3. N5 fixture: Fin 2 x Fin 2 doubled at Icc (0,1) (0,1) ==")
alpha4 = [(a, b) for a in (0, 1) for b in (0, 1)]
def leqA(u, v):  # componentwise order on Fin 2 x Fin 2
    return u[0] <= v[0] and u[1] <= v[1]


def leq4(u, v):  # product order on ((Fin 2 x Fin 2) x Bool)
    return leqA(u[0], v[0]) and u[1] <= v[1]
c5 = day_carrier(alpha4, leqA, {(0, 1)})
print("carrier:", c5, "size:", len(c5))
lab = {((0, 0), False): "0=bot", ((1, 0), True): "1=short", ((0, 1), False): "2=lower",
       ((0, 1), True): "3=upper", ((1, 1), True): "4=top"}
print("labelled covers:", sorted((lab[a], lab[b]) for a, b in covers(c5, leq4)))
sup5, inf5, err5 = lattice_from(c5, leq4)
print("is a lattice:", err5 is None, err5 or "")
print("distributive:", not distributive(c5, sup5, inf5))
i5 = {p: i for i, p in enumerate(c5)}
bot, short, lower, upper, top = (i5[k] for k in
    [((0, 0), False), ((1, 0), True), ((0, 1), False), ((0, 1), True), ((1, 1), True)])
print("2 sup 1 == 4:", sup5[lower][short] == top)
print("3 inf 1 == 0:", inf5[upper][short] == bot)
print("witness y=2 <= z=3:", leq4(c5[lower], c5[upper]))
print("  (2 sup 1) inf 3 =", lab[c5[inf5[sup5[lower][short]][upper]]],
      ";  2 sup (1 inf 3) =", lab[c5[sup5[lower][inf5[short][upper]]]])
lm = {lab[c5[i]]: left_modular(c5, leq4, sup5, inf5, c5[i])[0] for i in i5.values()}
print("left-modular elements:", sorted(k for k, v in lm.items() if v))
print("non-left-modular:", sorted(k for k, v in lm.items() if not v))
lc = longest_chain(c5, leq4)
print("longest chain:", [lab[p] for p in lc], "length", len(lc),
      "all left-modular:", all(left_modular(c5, leq4, sup5, inf5, p)[0] for p in lc))
cov5 = covers(c5, leq4)
js = [p for p in c5 if p != c5[bot] and sum(1 for q in c5 if (q, p) in cov5) == 1]
ms = [p for p in c5 if p != c5[top] and sum(1 for q in c5 if (p, q) in cov5) == 1]
print("krullDim:", len(lc) - 1, "| join-irred:", len(js), [lab[p] for p in js],
      "| meet-irred:", len(ms), [lab[p] for p in ms])
