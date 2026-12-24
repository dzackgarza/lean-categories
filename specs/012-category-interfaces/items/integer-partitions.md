# integer-partitions: Integer partitions
objects: Finitely supported weakly decreasing sequences λ = (λ_1 ≥ λ_2 ≥ …) of natural numbers, equivalently Young diagrams (finite order ideals of N×N) or finite multisets of positive integers. Skew partitions, partition tuples, superpartitions and vector partitions are named below.
morphisms: In the poset category: containment λ ⊆ μ (Young's lattice). A second category has dominance order on partitions of fixed size.
kind: both-none
paired-with: none
equality: Equality of sequences without trailing zeros.
forgets-to: integer-partitions.to-composition
parallel-routes: none

### integer-partitions.partition
kind: constructor
statement: A partition from a list, multiplicities 1^{m_1}2^{m_2}…, Frobenius coordinates (a|b), zero-one sequence, beta numbers, or a diagram. Size, length, parts, multiplicities.
as-functor: Bijections between encodings; the set Par is the free commutative monoid on the positive integers under multiset union.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition {Partition, Partitions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html), sage.combinat.partition Partitions_all.{from_exp, from_frobenius_coordinates, from_zero_one, from_beta_numbers}, sage.combinat.partition Partition.{size, length, to_exp, to_list, frobenius_coordinates, zero_one_sequence, beta_numbers}; Oscar: partition (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/partitions.jl); GAP: Partitions (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: mathlib Nat.Partition, YoungDiagram, YoungDiagram.equivPartition, YoungDiagram.equivListRowLens ; new for Frobenius coordinates, zero-one sequences and beta numbers
needs: 021.free-commutative-monoid
test: (3,1,1) has Frobenius rank 1 and coordinates (2|2); not: (1,2) is a partition.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.partition Partition.*

### integer-partitions.to-composition
kind: functor
statement: Inclusion of partitions in compositions, with left inverse sorting; permutation cycle type gives S_n-conjugacy classes ↔ partitions of n. The fibre over λ is the set of distinct rearrangements of its parts.
as-functor: Retraction of sets.
why: none
origin: native
compute: sort
engines: Sage: sage.combinat.partition Partition.{conjugacy_class_size, centralizer_size, sign} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html)
formal: mathlib Equiv.Perm.partition
needs: integer-partitions.partition
test: z_λ = Πi^{m_i}m_i!, class size n!/z_λ; not: sorting is injective.
from: cap:combinatorics.enumeration-and-structures

### integer-partitions.conjugate
kind: map
statement: λ'_j = #{i : λ_i ≥ j}: transposition of the diagram; involution, order automorphism of Young's lattice, antiautomorphism of dominance.
as-functor: Involution of both posets as stated.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition Partition.{conjugate, is_symmetric} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html); Oscar: conjugate (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/partitions.jl)
formal: mathlib Nat.Partition.conjugate, Nat.Partition.conjugate_conjugate, YoungDiagram.transpose, YoungDiagram.transposeOrderIso ; new for the antiautomorphism of dominance
needs: integer-partitions.partition
test: (3,1)' = (2,1,1); not: conjugation preserves dominance.
from: cap:combinatorics.enumeration-and-structures

### integer-partitions.young-lattice
kind: constructor
statement: Containment order: distributive lattice J_f(N²), meet and join componentwise min and max; covers add one cell; rank |λ|; up and down operators with DU-UD = 1 (1-differential).
as-functor: Poset; locally finite, graded.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition Partition.{contains, up, up_list, down, down_list, add_cell, remove_cell, corners, outside_corners} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html), sage.combinat.posets.poset_examples Posets.YoungsLattice (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/poset_examples.html)
formal: mathlib YoungDiagram.instDistribLattice ; new for the covers and the up and down operators
needs: integer-partitions.partition 008.poset
test: (2) ∨ (1,1) = (2,1); not: each partition covers as many as cover it.
from: cap:combinatorics.enumeration-and-structures

### integer-partitions.dominance-order
kind: constructor
statement: On Par(n): λ ⊵ μ iff all partial sums λ_1+…+λ_k ≥ μ_1+…+μ_k; a lattice, not graded for n ≥ 7; also order by refinement.
as-functor: Functor on n under stretching λ ↦ kλ.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition Partition.{dominates, dominated_partitions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html), sage.combinat.posets.poset_examples Posets.IntegerPartitionsDominanceOrder (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/poset_examples.html); Oscar: dominates (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/partitions.jl)
formal: new
needs: integer-partitions.partition 008.poset
test: total for n ≤ 5; not: total for n = 6.
from: cap:combinatorics.enumeration-and-structures

### integer-partitions.cells-arms-legs-hooks
kind: method
statement: Cells, arm, leg, content j-i, hook length h = a+l+1, hook product, hook polynomials with parameters (q,t), rim, border strips, k-rim and boundary statistics; residues mod e; addable and removable cells.
as-functor: Functions on pointed diagrams; content is additive for translations.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition Partition.{cells, arm_length, leg_length, hook_length, hook_lengths, content, residue, rim, hook_product, upper_hook, lower_hook, generalized_pochhammer_symbol, arms_legs_coeff, weighted_size} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html); Oscar: hook_length (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/tableaux.jl), hook_lengths
formal: mathlib YoungDiagram.cells, YoungDiagram.rowLen, YoungDiagram.colLen ; new for arm, leg, content, hooks, rim, residues, addable and removable cells
needs: integer-partitions.partition
test: f^λ = n!/Πh; not: Σh = n² for every λ.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.partition Partition.*

### integer-partitions.border-strips
kind: method
statement: Adding or removing horizontal strips (no two cells in a column), vertical strips, rim hooks of length k with height (-1)^{ht}; Pieri and Murnaghan-Nakayama index sets.
as-functor: Relations on Par, monotone.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition Partition.{add_horizontal_border_strip, add_vertical_border_strip, remove_horizontal_border_strip} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html)
formal: new
needs: integer-partitions.cells-arms-legs-hooks
test: rim hooks of λ of length k ↔ cells with hook length k; not: a horizontal strip is connected.
from: cap:combinatorics.enumeration-and-structures

### integer-partitions.cores
kind: constructor
statement: e-core: no hook of length e; core reached by removing rim e-hooks, independent of order; e-quotient (e-tuple of partitions) and weight: Par ≅ Cores_e × Par^e with |λ| = |core|+eΣ|λ^(i)|; e-cores ≅ Z^{e-1}, affine Weyl action and strong and weak orders, bounded partitions.
as-functor: Bijection; affine symmetric group acts on cores.
why: none
origin: native
compute: abacus
engines: Sage: sage.combinat.core {Core, Cores} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/core.html), sage.combinat.partition Partition.{core, quotient, is_core, to_core, block, defect} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html), sage.combinat.partition Partitions_all.from_core_and_quotient, sage.combinat.core Core.{to_bounded_partition, affine_symmetric_group_action, strong_covers, weak_covers}
formal: new
needs: integer-partitions.border-strips
test: 2-cores are staircases; not: every partition of 4 has empty 2-core and 3-core.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.core *

### integer-partitions.regular-and-restricted
kind: decision
statement: e-regular: no part repeated e times; e-restricted: λ_i-λ_{i+1} < e; Glaisher and Franklin bijections with partitions without parts divisible by e; k-bounded, irreducible.
as-functor: Subsets exchanged by conjugation.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition Partition.{is_regular, is_restricted, glaisher_franklin, glaisher_franklin_inverse, is_k_bounded, k_irreducible} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html), sage.combinat.partition {RegularPartitions, RestrictedPartitions_generic}
formal: mathlib Nat.Partition.countRestricted (e-regular), Nat.Partition.restricted, Nat.Partition.card_restricted_eq_card_countRestricted (Glaisher, as equality of counts) ; new for e-restricted, the bijections, k-bounded and irreducible partitions
needs: integer-partitions.conjugate
test: odd parts ↔ distinct parts; not: e-regular = e-restricted.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.partition *

### integer-partitions.kleshchev
kind: method
statement: For e and multicharge: normal, good, conormal and cogood cells of partition tuples by residue signature; crystal of highest weight module of sl^_e; Kleshchev multipartitions; Mullineux conjugate.
as-functor: Embeds in the crystal B(Λ).
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition_kleshchev {KleshchevPartitions, KleshchevPartition, KleshchevPartitionTuple} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition_kleshchev.html), sage.combinat.partition_kleshchev KleshchevPartition.{good_cells, normal_cells, mullineux_conjugate}
formal: new
needs: integer-partitions.cells-arms-legs-hooks highest-weight-crystals.highest-weight-crystal
test: level 1: Kleshchev = e-restricted or e-regular by convention; not: the Mullineux map is conjugation for e = 3.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.partition_kleshchev *

### integer-partitions.counting
kind: method
statement: p(n) with generating function Π(1-q^k)^{-1}; restricted counts (length, largest part, parts in a set, in an a×b box: Gaussian binomial); Hardy-Ramanujan-Rademacher exact evaluation; rank, crank.
as-functor: Generating function is multiplicative for disjoint sets of allowed parts.
why: none
origin: native
compute: exact
engines: Sage: sage.combinat.partition {number_of_partitions, number_of_partitions_length, number_of_partitions_max_length_max_part, PartitionsInBox, Partitions_parts_in} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html), sage.combinat.partition Partition.crank; GAP: NrPartitions (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd); Oscar: number_of_partitions (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/partitions.jl)
formal: mathlib Nat.Partition.genFun, Nat.Partition.hasProd_genFun, Nat.Partition.hasProd_powerSeriesMk_card_restricted (parts in a set; all parts give p(n)) ; new for Gaussian binomials, the exact evaluation, rank and crank
needs: integer-partitions.partition
test: p(5) = 7; not: p(n) is multiplicative.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.partitions *

### integer-partitions.enumeration
kind: constructor
statement: Enumerations of Par(n) in reverse lexicographic order with next and previous, with constraints (min and max part, slope, inner and outer), next within bounds, ranks; random uniform and Plancherel.
as-functor: Enumerated set structure on each Par(n) and on Par by size.
why: none
origin: native
compute: constant amortized time
engines: Sage: sage.combinat.partition {Partitions, Partitions_n} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html), sage.combinat.partition Partitions_n.{random_element_uniform, random_element_plancherel}, sage.combinat.partition Partition.{next_within_bounds, plancherel_measure}; Oscar: partitions (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/partitions.jl); GAP: Partitions (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: new
needs: integer-partitions.partition 046.enumeration
test: first of Par(4) is (4); not: consecutive partitions in the list are always comparable in dominance ((4,1,1) and (3,3) are not).
from: cap:combinatorics.enumeration-and-structures

### integer-partitions.skew-partition
kind: constructor
statement: Pairs μ ⊆ λ up to equality of cell sets λ/μ, or keeping (λ,μ); row and column lengths, connectedness, ribbon, overlap, corners, conjugate, quotient; from row and column lengths.
as-functor: Intervals of Young's lattice; conjugation functor.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.skew_partition {SkewPartition, SkewPartitions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/skew_partition.html), sage.combinat.skew_partition SkewPartition.{is_ribbon, is_connected, overlap, conjugate, row_lengths, to_dag}
formal: new (pairs μ ≤ λ of mathlib YoungDiagram)
needs: integer-partitions.young-lattice
test: (3,2)/(1) has size 4; not: the cell set determines (λ,μ).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.skew_partition *

### integer-partitions.partition-tuples
kind: constructor
statement: ℓ-tuples (λ^1,…,λ^ℓ) with total size n: index set for G(ℓ,1,n) irreducibles; dominance across components; contents with multicharge.
as-functor: Product Par^ℓ, functor in ℓ.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition_tuple {PartitionTuple, PartitionTuples, RegularPartitionTuples} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition_tuple.html), sage.combinat.partition_tuple PartitionTuple.{dominates, conjugate, content}
formal: new
needs: integer-partitions.dominance-order 001.product
test: 5 bipartitions of 2; not: conjugation keeps the order of components for the type B convention.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.partition_tuple *

### integer-partitions.superpartitions
kind: constructor
statement: (antisymmetric part strictly decreasing; symmetric part) with fermionic and bosonic degree; circled diagrams; conjugation, dominance.
as-functor: Z×Z-graded set.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.superpartition {SuperPartition, SuperPartitions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/superpartition.html), sage.combinat.superpartition SuperPartition.{conjugate, dominates, bi_degree, to_circled_diagram}
formal: new
needs: integer-partitions.partition
test: (1,0;) is allowed, with 0 as an antisymmetric part; not: (1,1;) is allowed.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.superpartition *

### integer-partitions.vector-partitions
kind: constructor
statement: Multisets of non-zero vectors in N^k with given sum; ordered enumeration; k = 1 gives partitions.
as-functor: Functor on additive maps N^k → N^l with no kernel on non-zero vectors.
why: none
origin: native
compute: recursion
engines: Sage: sage.combinat.vector_partition {VectorPartition, VectorPartitions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/vector_partition.html), sage.combinat.fast_vector_partitions fast_vector_partitions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/fast_vector_partitions.html); Oscar: partitions (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/partitions.jl)
formal: new
needs: integer-partitions.partition
test: (1,1) has 2 vector partitions; not: (2,1) has 3 (it has 4).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.vector_partition * combinat.fast_vector_partitions *

### integer-partitions.similarity-class-types
kind: method
statement: Green types: multisets of (degree d, partition) indexing similarity classes of n×n matrices over F_q; number of classes, centralizer order and dimension, class size, as polynomials in q; order of GL_n; matrix pairs.
as-functor: Function of q; compatible with block sums.
why: finite field for counts
origin: native
compute: exact polynomials
engines: Sage: sage.combinat.similarity_class_type {SimilarityClassType, SimilarityClassTypes, PrimarySimilarityClassType, matrix_similarity_classes, order_of_general_linear_group} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/similarity_class_type.html)
formal: new
needs: integer-partitions.partition 022.polynomial-ring
test: n = 2: q²+q classes of 2×2 matrices; not: q² classes.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.similarity_class_type *

### integer-partitions.k-schur-operations
kind: method
statement: k-bounded partitions: k-conjugate, k-split, k-skew, k-interior and boundary, bijection with (k+1)-cores and affine Grassmannian elements, k-atoms.
as-functor: Involution ω_k on k-bounded partitions.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition Partition.{k_conjugate, k_split, k_skew, k_atom, k_interior, k_boundary, to_core, from_kbounded_to_grassmannian, from_kbounded_to_reduced_word} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html)
formal: new
needs: integer-partitions.cores affine-weyl-groups.window-notation
test: for k ≥ hook length of (1,1) the k-conjugate is the conjugate; not: k-conjugation is conjugation for all k.
from: cap:combinatorics.enumeration-and-structures

### integer-partitions.promotions-and-slides
kind: map
statement: Suter's cyclic diagonal slide on partitions with hook ≤ n-1; t-completion; stretch λ ↦ kλ; dual equivalence graph; Garnir and ladder tableaux attached to λ.
as-functor: Suter slide generates Z/n on the ideal of 2^{n-1} partitions.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition Partition.{suter_diagonal_slide, t_completion, stretch, dual_equivalence_graph, garnir_tableau, ladder_tableau, ladders} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition.html)
formal: new
needs: integer-partitions.cells-arms-legs-hooks
test: n slides give the identity; not: the slide preserves size.
from: cap:combinatorics.enumeration-and-structures
