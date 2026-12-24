# set-partitions: Set partitions
objects: A set X with a set of non-empty pairwise disjoint subsets (blocks) covering it, equivalently an equivalence relation. X arbitrary; enumeration for finite X. Ordered set partitions have a total order on the finite set of blocks.
morphisms: For fixed X: refinement π ≤ σ. For varying X: injections or bijections with pullback of partitions along any map f: Y → X.
kind: existence
paired-with: ordered set partitions (chosen order of blocks); restricted growth words use an order of X
equality: Equality of relations.
forgets-to: set-partitions.as-equivalence
parallel-routes: none

### set-partitions.set-partition
kind: constructor
statement: From blocks, from an equivalence relation, or from fibres of a map; block count, sizes (shape), restriction to subsets, relabelling.
as-functor: Contravariant functor X ↦ Part(X) by pullback f^*π; covariant for surjections by generated equivalence.
why: none
origin: native
compute: finite X
engines: Sage: sage.combinat.set_partition {SetPartition, SetPartitions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/set_partition.html), sage.combinat.set_partition SetPartition.{shape, restriction, apply_permutation, standardization}; GAP: PartitionsSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: mathlib Setoid.IsPartition, Setoid.Partition.orderIso (equivalence relations = partitions), Setoid.ker (fibres of a map), Setoid.comap (restriction and relabelling) | mathlib Finpartition, Finpartition.ofSetoid, Finpartition.restrict
needs: 001.quotient
test: B(3) = 5; not: the empty set has no partition.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.set_partition *

### set-partitions.as-equivalence
kind: comparison
statement: Partitions of X ≅ equivalence relations on X ≅ quotients of X up to isomorphism under X. The equivalence classes are the blocks; a map X → Y pulls a partition of Y back to a partition of X.
as-functor: Natural isomorphism of contravariant functors.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.set_partition AbstractSetPartition.base_set (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/set_partition.html)
formal: mathlib Setoid.Partition.orderIso
needs: set-partitions.set-partition 001.quotient
test: discrete relation ↔ singletons; not: every relation gives a partition.
from: cap:combinatorics.enumeration-and-structures

### set-partitions.refinement-order
kind: constructor
statement: π ≤ σ if each block of π lies in a block of σ: complete lattice; for finite nonempty X, n = |X|, geometric of rank |X|-1 with μ(0,1) = (-1)^{n-1}(n-1)!; meet by intersections, join by transitive closure; coarsenings and refinements.
as-functor: Part(X) is a contravariant functor to complete lattices preserving meets.
why: the lattice is complete for every X; the rank and the Möbius function need X finite and nonempty
origin: native
compute: finite X
engines: Sage: sage.combinat.set_partition AbstractSetPartition.{sup, coarsenings} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/set_partition.html), sage.combinat.set_partition SetPartition.{refinements, strict_coarsenings}, sage.combinat.set_partition SetPartitions.is_less_than, sage.combinat.posets.poset_examples Posets.SetPartitions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/poset_examples.html)
formal: mathlib Setoid.completeLattice, Setoid.Partition.orderIso, Setoid.inf_iff_and (meet), Setoid.sup_eq_eqvGen (join) ; new for geometric, the rank and the value of IncidenceAlgebra.mu
needs: set-partitions.set-partition 008.poset
test: {1|23} ∨ {12|3} = {123}; not: Part(X) is distributive for |X| = 3.
from: cap:combinatorics.enumeration-and-structures

### set-partitions.principal-intervals
kind: theorem
statement: For a partition π of a set X, the partitions σ with π≤σ (the coarsenings of π) correspond to the partitions of the set X/π of blocks: {σ: π≤σ} ≅ Part(X/π), an isomorphism of lattices. The partitions ρ≤π (the refinements of π) correspond to families of partitions of the blocks: {ρ: ρ≤π} ≅ ∏_{B∈π}Part(B). For X finite with k blocks of sizes n_1,…,n_k there are B(k) coarsenings and B(n_1)⋯B(n_k) refinements, B the Bell numbers.
as-functor: natural for bijections of X that carry π to π'.
why: finite X only for the two numbers; the isomorphisms hold for every set X.
origin: derived set-partitions.refinement-order set-partitions.as-equivalence
compute: enumerate the partitions of the set of blocks and take unions; enumerate the partitions of each block and take the disjoint union
engines: Sage: coarsenings refinements (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/set_partition.py)
formal: mathlib Setoid.correspondence (the coarsenings, as order isomorphism), Finpartition.bind (a refinement from partitions of the blocks) ; new for the isomorphism of the refinements with the product and for the counts (Nat.bell is defined by recursion)
needs: set-partitions.refinement-order set-partitions.as-equivalence set-partitions.counting
test: {{1},{2,4},{3}} has 5 coarsenings and 2 refinements, itself included in both. not: {{1},{2,4},{3}} has 4 coarsenings.
from: ; lean-categories #228

### set-partitions.ordered-coarsening
kind: method
statement: X a finite linearly ordered set, π a partition of X into nonempty blocks. The blocks have the partial order B<C iff max B<min C. σ is an ordered coarsening of π if it arises from π by finitely many steps that each replace two blocks B<C by B∪C. The ordered coarsenings of π are exactly the coarsenings σ for which the π-blocks inside each σ-block form a chain. The relation is a partial order on Part(X), contained in refinement.
as-functor: natural for order isomorphisms of X.
why: finite X: max and min of blocks exist and finitely many steps reach every σ; the linear order is needed to state max B<min C.
origin: derived set-partitions.principal-intervals 009.compare
compute: partitions of the finite poset of blocks into chains, enumerated by adding one block at a time
engines: Sage: strict_coarsenings (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/set_partition.py)
formal: new Setoid.correspondence and the block order
needs: set-partitions.principal-intervals 009.compare 008.poset
test: {{1},{2,4},{3}} has the ordered coarsenings {{1},{2,4},{3}}, {{1,2,4},{3}} and {{1,3},{2,4}}, and no other. not: every coarsening of {{1},{2,4},{3}} is an ordered coarsening ({2,4} and {3} are not comparable).
from: ; lean-categories #228

### set-partitions.crossings-nestings
kind: method
statement: For X linearly ordered finite: arcs, openers, closers, crossings, nestings; noncrossing (Catalan count, lattice), nonnesting (Catalan), atomic, connected.
as-functor: Invariant under order isomorphisms; noncrossing invariant under rotation.
why: finite linear order: arcs connect consecutive elements of blocks
origin: native
compute: direct
engines: Sage: sage.combinat.set_partition SetPartition.{arcs, crossings, nestings, is_noncrossing, is_nonnesting, is_atomic, openers, closers, number_of_crossings, number_of_nestings} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/set_partition.html); Oscar: is_non_crossing (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/SetPartitions/src/PartitionProperties.jl)
formal: new
needs: set-partitions.set-partition 009.linear-order
test: {13|24} has one crossing; not: every partition of 4 is noncrossing.
from: cap:combinatorics.enumeration-and-structures

### set-partitions.restricted-growth-words
kind: map
statement: Partitions of [n] ↔ words w_1…w_n with w_1 = 0, w_{i+1} ≤ 1+max; variants with blocks and intertwining statistics; rook placements in a staircase (four bijections).
as-functor: Bijections natural for initial segments.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.set_partition SetPartition.{to_restricted_growth_word, to_rook_placement, to_rook_placement_gamma, to_rook_placement_psi, to_rook_placement_rho} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/set_partition.html), sage.combinat.set_partition SetPartitions.{from_restricted_growth_word, from_rook_placement, from_arcs}, sage.combinat.restricted_growth RestrictedGrowthArrays (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/restricted_growth.html), sage.combinat.set_partition_iterator {set_partition_iterator, set_partition_iterator_blocks} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/set_partition_iterator.html)
formal: new
needs: set-partitions.set-partition
test: {1,3|2} ↦ 010; not: 0 2 1 is a growth word.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.restricted_growth * combinat.set_partition_iterator *

### set-partitions.counting
kind: method
statement: Bell numbers B(n), Stirling S(n,k) = S(n-1,k-1)+kS(n-1,k), by shape n!/Π(i!)^{m_i}m_i!; exponential generating function exp(e^x-1); Touchard polynomial values Σ_kS(n,k)a^k.
as-functor: Exponential structure (species E∘E_+).
why: none
origin: native
compute: recursion
engines: Sage: sage.combinat.combinat {bell_number, stirling_number2, bell_polynomial} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/combinat.html), sage.combinat.expnums {expnums, expnums2} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/expnums.html); GAP: Bell (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd), Stirling2
formal: mathlib Nat.stirlingSecond
needs: set-partitions.set-partition
test: S(4,2) = 7; not: S(4,2) = 6.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.expnums *

### set-partitions.ordered-set-partition
kind: constructor
statement: Ordered set partitions of a finite set = surjections X → [k] = packed words = faces of the permutohedron; fuse adjacent blocks (finer, fatter, strongly finer), reversal, complement, inversions; ordered Bell counts.
as-functor: Contravariant for injections (restriction and dropping empties); functor to compositions by sizes.
why: finite number of blocks with a total order
origin: native
compute: direct
engines: Sage: sage.combinat.set_partition_ordered {OrderedSetPartition, OrderedSetPartitions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/set_partition_ordered.html), sage.combinat.set_partition_ordered OrderedSetPartition.{finer, fatter, to_packed_word, to_composition, number_of_inversions}
formal: new surjections X → Fin k (Mathlib OrderedFinpartition fixes the order of the blocks)
needs: set-partitions.set-partition compositions.composition
test: 13 for n = 3; not: forgetting the order is injective.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.set_partition_ordered *

### set-partitions.multiset-partitions
kind: constructor
statement: Ordered multiset partitions into sets: sequences of non-empty finite sets with given multiset union; minimaj, major index, split blocks, crystal structure of type A (Benkart et al.).
as-functor: Functor on injective maps of alphabets.
why: finite multisets, so that the statistics are integers
origin: native
compute: direct
engines: Sage: sage.combinat.multiset_partition_into_sets_ordered {OrderedMultisetPartitionIntoSets, OrderedMultisetPartitionsIntoSets, MinimajCrystal} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/multiset_partition_into_sets_ordered.html)
formal: new
needs: set-partitions.ordered-set-partition crystals.operators
test: ({1,2},{1}) is one for the multiset {1,1,2}; not: {1,1} is an allowed block.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.multiset_partition_into_sets_ordered *

### set-partitions.perfect-matchings
kind: constructor
statement: Partitions of a finite set into pairs = fixed-point-free involutions; (2n-1)!! of them; loop type of two matchings, noncrossing matchings, crossing statistics; Weingarten matrix and function for O(d).
as-functor: Functor on bijections; Gelfand pair (S_2n,B_n).
why: finite even set; Weingarten inverse for d outside finitely many integers
origin: native
compute: direct
engines: Sage: sage.combinat.perfect_matching {PerfectMatching, PerfectMatchings} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/perfect_matching.html), sage.combinat.perfect_matching PerfectMatching.{loop_type, number_of_loops, Weingarten_function, to_graph, to_noncrossing_set_partition}
formal: mathlib Equiv.Perm.card_of_cycleType (number of permutations of a given cycle type, so of the involutions without fixed point), Nat.doubleFactorial ; new for the bijection with partitions into pairs, (2n−1)‼, loop type, crossings and the Weingarten matrix
needs: set-partitions.crossings-nestings graphs.matchings
test: 3 on four points; not: a set of 3 points has one.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.perfect_matching *
