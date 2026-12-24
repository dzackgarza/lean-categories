# matroids: Matroids
objects: Pairs M = (E,𝓘) with 𝓘 a family of subsets of E that is non-empty, closed under subsets, satisfies the exchange axiom on maximal members, and (for infinite E) the maximality axiom of Bruhn et al.; finite matroids as main case.
morphisms: Isomorphisms are bijections preserving independence; strong maps E → E' ∪ {0} are those for which preimages of flats are flats; weak maps on a common ground set are those for which every independent set of the target is independent in the source.
kind: existence
paired-with: a representation over a field, a graph or a bipartite graph presenting M is chosen data
equality: Equality of ground set and independent sets; isomorphism is separate.
forgets-to: 001.map (ground set)
parallel-routes: geometric lattices for simple matroids; rank functions; closure operators with exchange

### matroids.matroid
kind: constructor
statement: Equivalent presentations: independent sets, bases, circuits, rank function, closure, flats, hyperplanes, spanning sets, circuit closures; validity test for each; ground set, equality of matroids; presentations convert into each other (cryptomorphism).
as-functor: Each presentation is an equivalence of groupoids.
why: infinite matroids need the maximality axiom so that bases exist
origin: native
compute: oracle conversions; exchange test on bases
engines: Sage: sage.matroids.constructor Matroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/constructor.html), sage.matroids.matroid Matroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html), sage.matroids.matroid Matroid.{groundset, is_valid, equals, size}, sage.matroids.basis_matroid BasisMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/basis_matroid.html), sage.matroids.circuits_matroid CircuitsMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/circuits_matroid.html), sage.matroids.flats_matroid FlatsMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/flats_matroid.html), sage.matroids.rank_matroid RankMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/rank_matroid.html), sage.matroids.circuit_closures_matroid CircuitClosuresMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/circuit_closures_matroid.html); Oscar: matroid_from_bases (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/matroids.jl), matroid_from_circuits, matroid_from_hyperplanes; Macaulay2: matroid (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2)
formal: mathlib Matroid, IndepMatroid, IndepMatroid.ofFinset, Matroid.ofExistsMatroid, Matroid.ExchangeProperty (bases, independent sets), Matroid.ext_isCircuit, Matroid.ext_spanning, Matroid.ext_indep (determination by circuits, spanning sets, independent sets) ; new for construction from circuits, rank, closure, flats and hyperplanes
needs: 001.powerset
test: all bases of a matroid have the same cardinality when one is finite; not: {{1},{2,3}} is the set of bases of a matroid.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.matroid Matroid.* matroids.unpickling * matroids.utilities * matroids.set_system * matroids.constructor * matroids.basis_matroid * matroids.circuits_matroid * matroids.flats_matroid * matroids.circuit_closures_matroid * matroids.basis_exchange_matroid * matroids.rank_matroid *

### matroids.independence
kind: method
statement: Independence test, independent sets of each size, dependent sets, a maximal independent subset of a set, augmentation, bases and their number, nonbases, f-vector.
as-functor: Presheaf on subsets of E; natural for isomorphisms.
why: the maximality axiom gives bases of subsets for infinite E
origin: native
compute: greedy with an oracle
engines: Sage: sage.matroids.matroid Matroid.{is_independent, is_dependent, is_basis, independent_sets, dependent_sets, max_independent, augment, bases, nonbases, f_vector} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Oscar: bases (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/properties.jl), nonbases, independent_sets; Macaulay2: bases (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), isDependent
formal: mathlib Matroid.Indep, Matroid.Dep, Matroid.IsBasis, Matroid.IsBase, Matroid.Indep.augment, Matroid.exists_isBasis ; new for counting (number of bases, f-vector) and for tests
needs: matroids.matroid
test: U_{2,4} has 6 bases; not: every maximal independent subset of a set is a basis of the matroid.
from: cap:matroids.combinatorial

### matroids.rank
kind: method
statement: Rank r(X) as cardinality of a maximal independent subset, submodularity r(X∪Y)+r(X∩Y) ≤ r(X)+r(Y), full rank, corank function of the dual, connectivity function r(X)+r(E∖X)−r(E).
as-functor: Function on the power set natural for isomorphisms.
why: cardinal-valued rank is well behaved for finitary matroids; for finite rank it is a natural number
origin: native
compute: greedy
engines: Sage: sage.matroids.matroid Matroid.{rank, corank, full_rank, full_corank, connectivity} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Oscar: rank (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/CliffordAlgOrd/src/CliffordOrder.jl), corank (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/properties.jl), nullity
formal: mathlib Matroid.eRk, Matroid.eRank, Matroid.IsBasis.encard_eq_eRk, Matroid.eRk_inter_add_eRk_union_le, Matroid.eRk_dual_add_eRank ; new for the connectivity function
needs: matroids.independence
test: r(X) ≤ |X|; not: r(X∪Y) = r(X)+r(Y) for disjoint X, Y.
from: cap:matroids.combinatorial

### matroids.circuits
kind: method
statement: Minimal dependent sets, fundamental circuit of an element and a basis, elimination axiom, circuits containing given data, girth, broken circuits for an order, no-broken-circuit sets, circuit closures, cocircuits as circuits of the dual.
as-functor: Determines M; natural for isomorphisms.
why: circuits are finite only in finitary matroids
origin: native
compute: bases and closure
engines: Sage: sage.matroids.matroid Matroid.{circuit, circuits, is_circuit, fundamental_circuit, girth, nonspanning_circuits, cocircuits, cocircuit, fundamental_cocircuit, broken_circuits, no_broken_circuits_sets, circuit_closures} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Oscar: circuits (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/properties.jl), fundamental_circuit, cocircuits; Macaulay2: circuits (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), fundamentalCircuit
formal: mathlib Matroid.IsCircuit, Matroid.fundCircuit, Matroid.IsCocircuit, Matroid.IsCircuit.strong_elimination ; new for girth, broken circuits and circuit closures
needs: matroids.independence 009.linear-order
test: a circuit and a cocircuit never meet in exactly one element; not: symmetric differences of circuits are always disjoint unions of circuits, which holds exactly for binary matroids.
from: cap:matroids.combinatorial

### matroids.closure-and-flats
kind: method
statement: Closure operator, flats of each rank, hyperplanes, coflats, the lattice of flats (geometric: atomistic and semimodular), k-closure, flat covers, modular cuts and linear subclasses.
as-functor: Geometric lattices are equivalent to simple matroids; strong maps correspond to join preserving maps sending atoms to atoms or 0.
why: finite rank for a lattice of finite length
origin: native
compute: closure from rank
engines: Sage: sage.matroids.matroid Matroid.{closure, flats, hyperplanes, is_closed, coclosure, coflats, lattice_of_flats, k_closure, flat_cover, modular_cut, linear_subclasses} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Oscar: flats (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/properties.jl), closure (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/Schemes/AffineAlgebraicSet/Objects/Constructors.jl), hyperplanes (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/InjectiveResolutions/src/MonoidAlgebra.jl), lattice_of_flats (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/PartiallyOrderedSet/functions.jl); Macaulay2: flats (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), latticeOfFlats, modularCut
formal: mathlib Matroid.closure, Matroid.subtypeClosure, Matroid.IsFlat, Matroid.closure_exchange ; new for hyperplanes, the lattice of flats, k-closure and modular cuts
needs: matroids.rank 008.poset
test: the lattice of flats of the free matroid on 3 elements is the Boolean lattice; not: flats are closed under union.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.extension LinearSubclasses*

### matroids.duality
kind: functor
statement: M* with bases the complements of bases, corank r*(X) = |X| − r(E) + r(E∖X), coindependent sets, coclosure; M** = M; representable and binary classes closed; the graphic class is not.
as-functor: Contravariant involution exchanging deletion and contraction; for strong maps on a fixed ground set quotient reverses.
why: the formula for r* requires finite E; the definition by bases does not
origin: native
compute: complement
engines: Sage: sage.matroids.matroid Matroid.{dual, cobasis, is_cobasis, is_coindependent, max_coindependent} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html), sage.matroids.dual_matroid DualMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/dual_matroid.html); Oscar: dual_matroid (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/matroids.jl)
formal: mathlib Matroid.dual, Matroid.dual_dual, Matroid.dual_isBase_iff, Matroid.Coindep, Matroid.eRk_dual_add_eRank ; new for closure of classes under duality
needs: matroids.independence
test: U_{k,n}* = U_{n−k,n}; not: the dual of the cycle matroid of K_5 is graphic.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.dual_matroid *

### matroids.minors
kind: functor
statement: Deletion M∖X, contraction M/X, minors M/C∖D, test for a minor isomorphic to N, simplification and cosimplification, truncation, link; a Boolean interval of minors with independence of the order of operations.
as-functor: Deletion is an embedding of ground sets, contraction a strong map.
why: a minor test enumerates finitely many minors for finite E
origin: native
compute: rank function r(X∪C) − r(C)
engines: Sage: sage.matroids.matroid Matroid.{delete, contract, minor, has_minor, has_line_minor, simplify, cosimplify, truncation, link} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html), sage.matroids.minor_matroid MinorMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/minor_matroid.html); Oscar: deletion (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/matroids.jl), contraction, minor; Macaulay2: deletion (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), contraction, hasMinor, simpleMatroid
formal: mathlib Matroid.delete, Matroid.contract, Matroid.IsMinor, Matroid.contract_delete_comm, Matroid.dual_contract ; new for simplification, truncation, link and the test up to isomorphism
needs: matroids.duality
test: (M/X)* = M*∖X; not: M/e = M∖e for every e.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.minor_matroid *

### matroids.sums-and-unions
kind: functor
statement: Direct sum, matroid union (independent sets I_1∪I_2), 1-, 2- and series–parallel connections, partition matroids; rank formula of the union min over X of Σ r_i(X) + |E∖X|.
as-functor: Direct sum is symmetric monoidal and a coproduct for strong maps with zero; union is a commutative operation on a fixed ground set.
why: the rank formula is for finite matroids
origin: native
compute: augmenting paths for union
engines: Sage: sage.matroids.matroid Matroid.{direct_sum, union, partition} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html), sage.matroids.union_matroid {MatroidUnion, MatroidSum, PartitionMatroid} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/union_matroid.html), sage.matroids.graphic_matroid GraphicMatroid.one_sum (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/graphic_matroid.html); Oscar: direct_sum (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/Objects/DirectSum.jl); Macaulay2: sum2 (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), seriesConnection
formal: mathlib Matroid.disjointSum, Matroid.sigma, Matroid.sum, Matroid.sum_indep_iff (direct sums) ; new for matroid union with its rank formula, for connections and for partition matroids
needs: matroids.rank
test: U_{1,2} ∨ U_{1,2} on the same set is free; not: the union of two binary matroids is binary.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.union_matroid *

### matroids.connectivity
kind: decision
statement: Components (equivalence: e = f or e, f in a common circuit), k-connectivity by separations of order below k, 3- and 4-connectedness, tests by bridging or intersection, separating certificate.
as-functor: Decomposition M = ⊕ components, unique.
why: finite ground set for higher connectivity searches
origin: native
compute: matroid intersection
engines: Sage: sage.matroids.matroid Matroid.{components, is_connected, is_kconnected, is_3connected, is_4connected} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Oscar: connected_components (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Methods.jl), is_connected (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Properties.jl); Macaulay2: is3Connected (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), getSeparation
formal: new
needs: matroids.circuits matroids.sums-and-unions
test: for n ≥ 2 the matroid U_{1,n} is connected; not: a 2-connected graph has a 3-connected cycle matroid.
from: cap:matroids.combinatorial

### matroids.loops-and-simplicity
kind: decision
statement: Loops, coloops, parallel classes, simple and cosimple matroids, paving and sparse paving matroids, chordality of circuits and of the matroid.
as-functor: Isomorphism invariant properties.
why: chordality checks finitely many circuits
origin: native
compute: closure of the empty set
engines: Sage: sage.matroids.matroid Matroid.{loops, coloops, is_simple, is_cosimple, is_paving, is_sparse_paving, is_circuit_chordal, is_chordal, chordality} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Oscar: loops (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/properties.jl), coloops, is_simple (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/FiniteRingUnits/src/Ktheory.jl); Macaulay2: loops (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), coloops
formal: mathlib Matroid.loops, Matroid.coloops, Matroid.Loopless, Matroid.IsNonloop, Matroid.removeLoops, Matroid.dual_loops ; new for parallel classes, simple and paving matroids and chordality
needs: matroids.circuits
test: a coloop lies in every basis; not: a simple matroid has no coloops.
from: cap:matroids.combinatorial

### matroids.isomorphism
kind: decision
statement: Isomorphism test, one isomorphism, automorphism group, relabelling, one representative per isomorphism class.
as-functor: Groupoid of finite matroids.
why: finite search
origin: native
compute: canonical graph of bases or circuits with refinement
engines: Sage: sage.matroids.matroid Matroid.{is_isomorphic, isomorphism, is_isomorphism, automorphism_group, relabel} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html), sage.matroids.utilities get_nonisomorphic_matroids (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/utilities.html); Oscar: is_isomorphic (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/AlgebraicStatistics/test/PhylogeneticModels.jl), automorphism_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/GModule/src/Cohomology.jl); Macaulay2: getIsos (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), quickIsomorphismTest
formal: mathlib Matroid.mapEquiv, Matroid.mapSetEmbedding, Matroid.map (relabelling) ; new for a type of isomorphisms, for tests and for representatives
needs: matroids.matroid graphs.isomorphism
test: the automorphism group of U_{r,n} is S_n; not: matroids with equal Tutte polynomials are isomorphic.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.utilities {cmp_elements_key, newlabel}

### matroids.represented
kind: constructor
statement: Vector matroid of a family of vectors in a K-module or of a matrix over a division ring: independent sets are the linearly independent subfamilies; as a chosen representation, equivalence by row operations, column scaling and field automorphism; fundamental cycles, cross ratios.
as-functor: From families of vectors with injective or projective-equivalence maps to matroids; covariant for strong maps from linear maps.
why: a division ring is used so that exchange holds; vectors may be infinitely many
origin: native
compute: Gaussian elimination
engines: Sage: sage.matroids.linear_matroid LinearMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/linear_matroid.html), sage.matroids.linear_matroid LinearMatroid.{representation, is_field_equivalent, is_field_isomorphic, fundamental_cycle, cross_ratios, representation_vectors}; Oscar: matroid_from_matrix_columns (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/matroids.jl); Macaulay2: getRepresentation (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), setRepresentation
formal: new
needs: 054.basis matrices-r.matrix matroids.matroid
test: the columns e1, e2, e1+e2 give U_{2,3}; not: the Vámos matroid is representable over a field.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.linear_matroid LinearMatroid.* matroids.linear_matroid * matroids.lean_matrix * matroids.utilities {lift_cross_ratios, lift_map, make_regular_matroid_from_matroid}

### matroids.representability
kind: decision
statement: Binary (no U_{2,4} minor), ternary, quaternary and regular matroids (representable over every field, totally unimodular), graphic matroids; excluded minors (Tutte, Bixby–Seymour, Geelen–Gerards–Kapoor); realization spaces as schemes over Z.
as-functor: Properties closed under minors and duality for representability.
why: finite fields have finite tests; over infinite fields existence is a system of polynomial equations
origin: native
compute: constructing the unique binary or ternary candidate; Gröbner bases for the realization space
engines: Sage: sage.matroids.matroid Matroid.{is_binary, is_ternary, is_quaternary, is_regular, is_graphic, binary_matroid, ternary_matroid} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html), sage.matroids.linear_matroid BinaryMatroid.{bicycle_dimension, brown_invariant} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/linear_matroid.html), sage.matroids.linear_matroid TernaryMatroid.character; Oscar: realization_space (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/MatroidRealizationSpaces/src/SelfProjectingMatroidRealizations.jl), is_realizable (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/MatroidRealizationSpaces/src/realization_space.jl), is_binary (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/properties.jl), is_ternary, is_regular (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/test/WeylGroup-test.jl); Macaulay2: isBinary (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), searchRepresentation
formal: new
needs: matroids.represented matroids.minors
test: the Fano matroid is representable exactly in characteristic 2; not: a matroid representable over F_2 is representable over Q.
from: cap:matroids.combinatorial

### matroids.graphic
kind: functor
statement: Cycle matroid of a multigraph: independent sets are forests; cographic dual; 2-isomorphism theorem of Whitney; recovering a graph; twist operations; regular representation by the oriented incidence matrix.
as-functor: Functor from graphs with injective maps on edges to matroids.
why: infinite graphs give the finitary cycle matroid
origin: native
compute: Tutte's or Cunningham's recognition
engines: Sage: sage.matroids.graphic_matroid GraphicMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/graphic_matroid.html), sage.matroids.graphic_matroid GraphicMatroid.{graph, twist, subgraph_from_set, regular_matroid, graphic_extensions}; Oscar: cycle_matroid (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/matroids.jl), bond_matroid
formal: new
needs: graphs.trees matroids.matroid
test: M(K_3) = U_{2,3}; not: non-isomorphic graphs have non-isomorphic cycle matroids, since any two trees with m edges have the free matroid.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.graphic_matroid * matroids.utilities {spanning_forest, spanning_stars, split_vertex}

### matroids.transversal-and-gammoids
kind: constructor
statement: Transversal matroids from a set system: partial transversals; strict gammoids and gammoids from linkings in a digraph; reduced presentations; duality between transversal matroids and strict gammoids.
as-functor: From bipartite graphs and digraphs with terminals to matroids, on isomorphisms.
why: infinite families need care: partial transversals of an infinite family may fail the maximality axiom; restrict to finite rank or locally finite systems
origin: native
compute: bipartite matching, Menger
engines: Sage: sage.matroids.transversal_matroid TransversalMatroid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/transversal_matroid.html), sage.matroids.transversal_matroid TransversalMatroid.{sets, transversal_extensions, reduce_presentation}, sage.matroids.gammoid Gammoid (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/gammoid.html)
formal: mathlib Finset.all_card_le_biUnion_card_iff_exists_injective (Hall's theorem on transversals of a set system) ; new for the matroids
needs: graphs.matchings matroids.duality
test: every uniform matroid is transversal; not: M(K_4) is a gammoid.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.transversal_matroid * matroids.gammoid *

### matroids.extensions
kind: method
statement: Single-element extensions by modular cuts (Crapo), coextensions by duality, linear extensions within a field, elementary quotients, enumeration of all extensions.
as-functor: Extensions correspond bijectively to modular cuts of flats.
why: finite matroid for enumeration
origin: native
compute: dancing over linear subclasses
engines: Sage: sage.matroids.matroid Matroid.{extension, extensions, coextension, coextensions} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html), sage.matroids.extension MatroidExtensions (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/extension.html), sage.matroids.linear_matroid LinearMatroid.{linear_extensions, linear_extension_chains, linear_coextensions} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/linear_matroid.html); Oscar: principal_extension (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/matroids.jl), free_extension; Macaulay2: extension (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), coextension
formal: new
needs: matroids.closure-and-flats
test: the modular cut containing only E gives the free extension when r(E) ≥ 1; not: two modular cuts can give the same extension.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.extension *

### matroids.weighted-basis
kind: method
statement: Maximum weight basis by the greedy algorithm, which is correct for all weights iff the independence system is a matroid; matroid intersection with and without weights (Edmonds), uniqueness and genericity tests.
as-functor: Optimization functor from weighted matroids.
why: a finite matroid ensures the maximum exists
origin: native
compute: greedy; augmenting paths
engines: Sage: sage.matroids.matroid Matroid.{max_weight_independent, max_weight_coindependent, is_max_weight_independent_generic, intersection, intersection_unweighted} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Macaulay2: maxWeightBasis (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2)
formal: new
needs: matroids.independence
test: max |I| over common independent sets equals min r_1(X)+r_2(E∖X); not: greedy finds a maximum common independent set.
from: cap:matroids.combinatorial

### matroids.characteristic-polynomial
kind: method
statement: χ_M(t) = Σ_{A⊆E} (−1)^{|A|} t^{r(M)−r(A)}; it is 0 if M has a loop and Σ_F μ(0,F) t^{r(M)−r(F)} over flats if M is loopless; Whitney numbers of both kinds, Crapo beta invariant, log-concavity (Adiprasito–Huh–Katz), relation with chromatic polynomials of graphs.
as-functor: Isomorphism invariant; deletion–contraction recursion χ_M = χ_{M∖e} − χ_{M/e} for e neither loop nor coloop.
why: finite E for the sum over subsets (for loopless M finite rank and finitely many flats suffice)
origin: native
compute: Möbius function or no-broken-circuit sets
engines: Sage: sage.matroids.matroid Matroid.{characteristic_polynomial, whitney_numbers, whitney_numbers2, beta_invariant} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Oscar: characteristic_polynomial (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/CliffordAlgOrd/src/CliffordOrder.jl), reduced_characteristic_polynomial (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/properties.jl)
formal: new
needs: matroids.closure-and-flats matroids.circuits
test: χ of U_{2,3} is t² − 3t + 2; not: χ of a matroid with a loop is non-zero.
from: cap:matroids.combinatorial

### matroids.tutte-polynomial
kind: method
statement: T_M(x,y) = Σ_{A⊆E} (x−1)^{r(E)−r(A)}(y−1)^{|A|−r(A)}; universal deletion–contraction invariant; T_{M*}(x,y) = T_M(y,x); multiplicative on direct sums; T(1,1) counts bases.
as-functor: Homomorphism from the Grothendieck ring of minors to Z[x,y].
why: finite E
origin: native
compute: internal and external activities, or recursion
engines: Sage: sage.matroids.matroid Matroid.tutte_polynomial (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Oscar: tutte_polynomial (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/properties.jl); Macaulay2: tutteEvaluate (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2)
formal: new
needs: matroids.minors 022.polynomial-ring
test: T of U_{1,2} is x + y; not: T determines whether M is graphic.
from: cap:matroids.combinatorial

### matroids.orlik-solomon
kind: functor
statement: The Orlik–Solomon algebra of M (exterior algebra on E modulo the boundaries of the circuits, with no-broken-circuit basis) and the Orlik–Terao algebra of a chosen representation of M, obtained by applying the constructions on arrangements to the matroid and its representation.
as-functor: Covariant, e_i ↦ e_{f(i)}, for maps f: E → E' sending each dependent set to a dependent set or non-injectively; the Orlik–Terao algebra only for isomorphisms of represented matroids.
why: finite E for finite dimension
origin: derived arrangement-algebras.orlik-solomon arrangement-algebras.orlik-terao
compute: Gröbner basis given by broken circuits
engines: Sage: sage.matroids.matroid Matroid.orlik_solomon_algebra (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html), sage.matroids.linear_matroid LinearMatroid.orlik_terao_algebra (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/linear_matroid.html); Macaulay2: idealOrlikSolomonAlgebra (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2)
formal: new
needs: matroids.characteristic-polynomial matroids.represented arrangement-algebras.orlik-solomon arrangement-algebras.orlik-terao
test: the Hilbert series for U_{2,3} is 1 + 3t + 2t²; not: the Orlik–Terao algebra depends only on the matroid.
from: cap:matroids.combinatorial

### matroids.chow-ring
kind: functor
statement: A*(M) = Z[x_F]/(incomparable products, Σ_{F∋i}x_F − Σ_{F∋j}x_F) for proper non-empty flats, augmented version, degree map, Poincaré duality, Lefschetz elements, hard Lefschetz and Hodge–Riemann; Feichtner–Yuzvinsky and atom-free presentations.
as-functor: Ring maps A*(M∖i) → A*(M) for i not a coloop and restriction A*(M) → A*(M|F) ⊗ A*(M/F) to the divisor of a proper non-empty flat F; Aut(M) acts, with graded characters.
why: M loopless of finite rank with finitely many flats
origin: native
compute: Feichtner–Yuzvinsky Gröbner basis
engines: Sage: sage.matroids.matroid Matroid.chow_ring (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html), sage.matroids.chow_ring ChowRing (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/chow_ring.html), sage.matroids.chow_ring ChowRing.{poincare_pairing, lefschetz_element, graded_character}, sage.matroids.chow_ring_ideal {ChowRingIdeal, AugmentedChowRingIdeal_fy, AugmentedChowRingIdeal_atom_free} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/chow_ring_ideal.html); Oscar: chow_ring (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/IntersectionTheory/src/blowup.jl), augmented_chow_ring (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/ChowRings.jl); Macaulay2: idealChowRing (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), cogeneratorChowRing
formal: new
needs: matroids.closure-and-flats 022.quotient
test: for U_{3,3} the ranks are 1, 4, 1; not: the Chow ring is trivial above degree 0 for every matroid of rank 3.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.chow_ring * matroids.chow_ring_ideal *

### matroids.complexes-and-polytopes
kind: functor
statement: Independence complex, broken circuit complex (shellable), Bergman complex and augmented Bergman complex, basis polytope conv{e_B} with edges parallel to e_i − e_j, independence polytope, Bergman fan.
as-functor: Natural for isomorphisms; polytope of a sum is a product.
why: finite E for polytopes in R^E
origin: native
compute: facets from connected flats
engines: Sage: sage.matroids.matroid Matroid.{broken_circuit_complex, bergman_complex, augmented_bergman_complex, matroid_polytope, independence_matroid_polytope} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html); Macaulay2: basisIndicatorMatrix (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2)
formal: new
needs: matroids.closure-and-flats
test: the basis polytope of U_{2,4} is an octahedron; not: every 0-1 polytope is a basis polytope.
from: cap:matroids.combinatorial

### matroids.families
kind: constructor
statement: Uniform matroids U_{r,n}, affine and projective geometries, wheels and whirls, spikes, thetas, Dowling geometries, named matroids (Fano, Pappus, Vámos), collections of all matroids of small size.
as-functor: Uniform matroids functorial in bijections of the ground set.
why: named ones are finite; the free and uniform matroids of finite rank exist on every set
origin: native
compute: stored representations
engines: Sage: sage.matroids.database_matroids {Uniform, PG, AG, Wheel, Whirl, Fano, Vamos, Pappus, Spike, Theta} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/database_matroids.html), sage.matroids.database_collections AllMatroids (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/database_collections.html); Oscar: uniform_matroid (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Matroids/matroids.jl), fano_matroid, projective_plane; Macaulay2: uniformMatroid (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2), allMatroids, specificMatroid
formal: mathlib Matroid.emptyOn, Matroid.freeOn, Matroid.loopyOn, Matroid.uniqueBaseOn (at most one base: U_{n,n}, U_{0,n} and their sums), Matroid.finite_setOfPred_matroid (finitely many on a finite set) ; new for all other families
needs: matroids.matroid
test: PG(2,2) is the Fano matroid; not: AG(3,2) and its relaxation AG(3,2)' are isomorphic.
from: cap:matroids.combinatorial; Sage names of the same operation: matroids.database_matroids * matroids.database_collections * matroids.matroids_plot_helpers * matroids.matroids_catalog *

### matroids.zonotopal-algebras
kind: functor
statement: For a finite family X of vectors spanning V over a field of characteristic 0 and m(η) = #{x ∈ X : η(x) ≠ 0} for η ∈ V*: quotients of Sym(V*) by the powers η^{m(η)} (central) and η^{m(η)−1} (internal) for η with kernel spanned by members of X, and η^{m(η)+1} for all η ≠ 0 (external). Graded, of dimension T(1,1), T(0,1), T(2,1) for the Tutte polynomial T of X.
as-functor: On linear isomorphisms carrying X to X' up to order and scalars.
why: characteristic 0: powers of linear forms span all forms only there; X finite: exponents
origin: native
compute: linear algebra in each degree, or a Gröbner basis
engines: Sage: sage.matroids.linear_matroid LinearMatroid.{central_zonotopal_algebra, internal_zonotopal_algebra, zonotopal_algebra} (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/linear_matroid.html)
formal: new
needs: matroids.represented matroids.tutte-polynomial
test: e1, e2, e1+e2 give dimensions 3, 1, 7; not: the dimension of the central algebra is the number of independent sets.
from: none
