# permutations: Permutations and their combinatorics
objects: For a finite set X: bijections X → X; the combinatorial structure (words, inversions, patterns) uses X = [n] with its chosen order. The group itself is an object of 013-groups; this category owns what depends on the order.
morphisms: Order isomorphisms of X; for pattern statements, order embeddings of index sets.
kind: chosen
paired-with: symmetric groups of unordered sets
equality: Equality of maps.
forgets-to: permutations.permutation 013.forget-to-monoids
parallel-routes: none

### permutations.permutation
kind: constructor
statement: One-line word σ(1)…σ(n), cycles, permutation matrix, Lehmer code, cocode, inversion vector, major code, rank, reduced word, standardization of a word; action on words and values. Composition (στ)(x) = σ(τ(x)).
as-functor: Aut(X); X ↦ S_X is a functor on bijections.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.permutation {Permutation, Permutations, from_cycles, from_lehmer_code, from_lehmer_cocode, from_major_code, from_rank, from_reduced_word, to_standard, bistochastic_as_sum_of_permutations} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html), sage.combinat.permutation Permutation.{inverse, to_cycles, to_matrix, to_lehmer_code, rank}; Oscar: perm (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/WeylGroup.jl); Macaulay2: permutation (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Permutations.m2)
formal: mathlib Equiv.Perm, Equiv.Perm.permMatrix, Equiv.Perm.cycleType, Equiv.Perm.toCycle ; new for one-line words, Lehmer code, major code, rank and standardization
needs: 001.identity
test: (12)(23) = (123) under this composition; not: S_X for X empty has 0 elements.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.SJT * combinat.permutation * combinat.permutation_cython * combinat.shuffle *

### permutations.cycle-structure
kind: method
statement: Cycles, cycle type, order, sign, fixed points, derangements, n-th roots and their number, cyclic and even permutations; double coset type for the hyperoctahedral subgroup.
as-functor: Class functions, invariant under conjugation by bijections.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.permutation Permutation.{cycle_type, sign, fixed_points, nth_roots, has_nth_root, number_of_nth_roots, hyperoctahedral_double_coset_type, is_derangement, is_even} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html), sage.combinat.derangements {Derangements, Derangement} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/derangements.html); GAP: CycleStructurePerm (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/permutat.g), SignPerm; Oscar: cycle_structure (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Groups/perm.jl)
formal: mathlib Equiv.Perm.cycleType | mathlib Equiv.Perm.sign
needs: permutations.permutation integer-partitions.partition
test: a transposition of 2 points has no square root in S_2; not: sign is the parity of the number of cycles.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.derangements *

### permutations.group-action
kind: constructor
statement: Action of S_X or a subgroup on X, orbits, stabilizers, action on tuples, sets, words; constellation: tuple (g_1..g_k) with product 1 and transitive action, profile, genus by Riemann-Hurwitz, braid action, isomorphism.
as-functor: G-sets; constellations ↔ connected coverings of the sphere with at most k branch points.
why: finite degree for genus
origin: native
compute: permutation group algorithms
engines: Sage: sage.combinat.constellation {Constellation, Constellations} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/constellation.html), sage.combinat.constellation Constellation_class.{genus, profile, braid_group_action, is_isomorphic}; GAP: Orbits (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/oprt.gi), Stabilizer (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/oprt.gd)
formal: mathlib Equiv.Perm.applyMulAction, MulAction.orbit, MulAction.stabilizer, MulAction.IsPretransitive ; new for constellations, their genus and the braid action
needs: permutations.permutation
test: g_1 = g_2^{-1} an n-cycle has genus 0; not: any tuple is a constellation.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.constellation *

### permutations.inversions-descents
kind: method
statement: Inversions, noninversions, length, descents (positions σ(i)>σ(i+1)), recoils, major index (several), peaks, runs, saliances; descent composition; Foata bijection carrying maj to inv; equidistribution [n]_q!.
as-functor: Functions on S_n for ordered [n]; equal to coxeter-systems descents for right action convention.
why: none
origin: native
compute: O(n log n)
engines: Sage: sage.combinat.permutation Permutation.{inversions, number_of_inversions, noninversions, descents, idescents, major_index, imajor_index, descents_composition, peaks, number_of_recoils, foata_bijection, foata_bijection_inverse, length} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html)
formal: new
needs: permutations.permutation compositions.composition coxeter-systems.descents
test: Σq^{inv} = [n]_q!; not: maj = inv for each σ.
from: cap:combinatorics.enumeration-and-structures

### permutations.bruhat-and-weak
kind: method
statement: Bruhat comparison by rank matrices, covers up and down, intervals; right and left weak order (permutohedron), join and meet by transitive closure of inversion sets; Bruhat greater, smaller.
as-functor: Orders on S_n; restriction functors to parabolic subgroups.
why: none
origin: native
compute: tableau criterion
engines: Sage: sage.combinat.permutation {bruhat_lequal, permutohedron_lequal} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html), sage.combinat.permutation Permutation.{bruhat_succ, bruhat_pred, permutohedron_join, permutohedron_meet, permutohedron_succ, bruhat_smaller}; Macaulay2: strongBruhatOrder (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Permutations.m2), weakBruhatOrder
formal: new
needs: permutations.inversions-descents coxeter-groups.bruhat-order
test: weak order is a lattice; not: Bruhat order on S_3 is a lattice.
from: cap:combinatorics.enumeration-and-structures

### permutations.reduced-words
kind: method
statement: Reduced words, their number and graph, reduced word from the code; Edelman-Greene; decomposition into adjacent transpositions.
as-functor: Paths in the weak order from the identity.
why: none
origin: native
compute: recursion on descents
engines: Sage: sage.combinat.permutation Permutation.{reduced_word, reduced_words, number_of_reduced_words, reduced_word_lexmin} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html); Macaulay2: reducedWords (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Permutations.m2)
formal: mathlib Equiv.Perm.mclosure_swap_castSucc_succ (adjacent transpositions generate), CoxeterSystem.IsReduced (reduced words of an abstract Coxeter system) ; new for S_n as Coxeter system, counting and Edelman–Greene
needs: permutations.bruhat-and-weak coxeter-systems.reduced-words
test: 321 has 2 reduced words; not: 4321 has 14 (it has 16).
from: cap:combinatorics.enumeration-and-structures

### permutations.patterns
kind: decision
statement: σ contains π if a subsequence is order isomorphic to π; positions; avoidance classes for one or several patterns with enumerations; simple permutations; vexillary, separable, Grassmannian classes.
as-functor: Contravariant in σ: containment is a partial order on ⊔S_n.
why: none
origin: native
compute: backtracking
engines: Sage: sage.combinat.permutation Permutation.{has_pattern, avoids, pattern_positions, is_simple} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html), sage.combinat.permutation {PatternAvoider, StandardPermutations_avoiding_generic}; Macaulay2: avoidsPattern (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Permutations.m2), isVexillary
formal: new
needs: permutations.permutation 008.poset
test: |Av_n(123)| = C_n; not: 2143 avoids 21.
from: cap:combinatorics.enumeration-and-structures

### permutations.classes
kind: constructor
statement: Baxter permutations (avoid vincular 2-41-3, 3-14-2; bijection with twin binary trees), affine and bounded affine permutations, decorated permutations (fixed points in two colours ↔ positroids), signed.
as-functor: Subsets or decorated coverings of S_n.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.baxter_permutations BaxterPermutations (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/baxter_permutations.html), sage.combinat.decorated_permutation {DecoratedPermutations, DecoratedPermutation} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/decorated_permutation.html), sage.combinat.permutation bounded_affine_permutation (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html)
formal: new
needs: permutations.patterns
test: 22 Baxter permutations of 4; not: all of S_4 is Baxter.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.baxter_permutations * combinat.decorated_permutation *

### permutations.trees-and-words
kind: map
statement: Binary search tree, increasing (decreasing) tree and shapes; hence sylvester classes; fundamental transformation; increasing subsequences (longest, number); complement, reverse, destandardization, shifted concatenation and shuffles.
as-functor: Surjections S_n → PBT_n which are lattice quotients of weak order.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.permutation Permutation.{binary_search_tree, increasing_tree, fundamental_transformation, longest_increasing_subsequences, complement, reverse, shifted_concatenation, shifted_shuffle, destandardize} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html)
formal: new
needs: permutations.bruhat-and-weak binary-trees.binary-tree
test: every permutation of n²+1 has a monotone subsequence of length n+1; not: the search tree is injective on S_3.
from: cap:combinatorics.enumeration-and-structures

### permutations.enumeration
kind: constructor
statement: S_n or arrangements in lexicographic, plain changes orders; next and previous; uniform random; permutations with given descents, recoils, cycle type, in a Bruhat interval.
as-functor: Enumerated structures.
why: none
origin: native
compute: constant amortized
engines: Sage: sage.combinat.permutation {Permutations_mset, StandardPermutations_descents, StandardPermutations_bruhat_smaller, CyclicPermutations} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html), sage.combinat.permutation Permutation.{next, prev}; GAP: PermutationsList (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: mathlib List.permutations, List.mem_permutations (all arrangements, not in lexicographic order), Equiv.Perm.card_of_cycleType (number with given cycle type) ; new for the orders, successor, and lists with given descents or in an interval
needs: permutations.permutation 046.enumeration
test: next of 132 is 213; not: 321 has a next.
from: cap:combinatorics.enumeration-and-structures

### permutations.statistic-search
kind: method
statement: Given finite sets A, B with |A|=|B| and τ:B→Z: all s:A→Z such that s=τ∘S for some bijection S:A→B satisfying prescribed constraints: s constant on given blocks, given values allowed at given elements, S compatible with given statistics or with partial operations, homomesy (the bijectionist).
as-functor: The set of solutions is a subset of Map(A,Z), closed under automorphisms of A that preserve the constraints.
why: finite sets
origin: native
compute: integer linear programming
engines: Sage: sage.combinat.bijectionist Bijectionist (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/bijectionist.html)
formal: new
needs: 001.map
test: |A|=2, B={0,1}, τ=id and no constraint: 2 solutions; A one block: none. not: a solution always exists.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.bijectionist *

### permutations.yang-baxter-graph
kind: constructor
statement: Graph generated from a root by operators with labels (swap on vectors, partitions); used for bases of irreducible representations and nonsymmetric polynomials.
as-functor: Functor from root and operators to rooted labelled digraphs.
why: none
origin: native
compute: search
engines: Sage: sage.combinat.yang_baxter_graph {YangBaxterGraph, SwapOperator} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/yang_baxter_graph.html)
formal: new
needs: permutations.reduced-words
test: for swaps the vertices are an S_n-orbit; not: the graph is always a tree.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.yang_baxter_graph *
