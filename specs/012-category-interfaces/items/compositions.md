# compositions: Compositions, integer vectors and contingency matrices
objects: Compositions: finite sequences of positive integers with sum n. Integer vectors: finite or finitely supported sequences in N (or Z). Matrices in N^{m×n} with prescribed margins.
morphisms: Refinement β ≤ α (α by summing consecutive parts of β); reversal; for vectors, additive maps.
kind: both-none
paired-with: none
equality: Equality of sequences.
forgets-to: compositions.forget-to-words
parallel-routes: none

### compositions.composition
kind: constructor
statement: From a list, a subset of [n-1] (partial sums), a binary code, or descents; size, length, partial sums, major index.
as-functor: Compositions of n ≅ subsets of {1,…,n-1}, natural for concatenation of intervals.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.composition {Composition, Compositions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/composition.html), sage.combinat.composition Composition.{to_subset, to_code, partial_sums, descents, major_index, peaks}, sage.combinat.composition Compositions.{from_code, from_descents, from_subset}; Oscar: composition (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/compositions.jl)
formal: mathlib Composition, CompositionAsSet, compositionEquiv, composition_card, Composition.sizeUpTo (partial sums) ; new for descents and major index
needs: words.word
test: 2^{n-1} compositions of n ≥ 1; not: (1,0,2) is a composition.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.composition *

### compositions.forget-to-words
kind: functor
statement: Compositions as words over the positive integers: free monoid; also near concatenation adding last and first parts.
as-functor: Monoid isomorphism ⊔ Comp(n) ≅ free monoid on N_{>0}, graded by sum.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.composition Composition.{near_concatenation, shuffle_product, size} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/composition.html)
formal: new ; mathlib Composition.append, Composition.append_blocks (concatenation as words of positive integers)
needs: compositions.composition 012.free-monoid
test: (1,2)·(3) = (1,2,3); not: near concatenation has a unit among non-empty compositions.
from: cap:combinatorics.enumeration-and-structures

### compositions.refinement-order
kind: constructor
statement: α ≤ β if α refines β: Boolean lattice of rank n-1; meet, join, finer and fatter lists, complement, refinement splitting.
as-functor: Poset isomorphism with the power set of [n-1] (reversed).
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.composition Composition.{finer, fatter, fatten, is_finer, join, meet, refinement_splitting, complement} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/composition.html), sage.combinat.posets.poset_examples Posets.IntegerCompositions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/poset_examples.html)
formal: new ; mathlib Composition.gather (the coarsening of a by a composition of its length), compositionEquiv (transport to subsets)
needs: compositions.composition 007.boolean-algebra
test: (1,1,1) is the finest; not: (1,2) and (2,1) are comparable.
from: cap:combinatorics.enumeration-and-structures

### compositions.involutions
kind: map
statement: Reversal, complement, conjugate (= both). On subsets of [n−1] complement is the set complement and reversal is i ↦ n−i.
as-functor: Klein four-group acting on Comp(n); reversal and complement are order (anti)automorphisms as stated: complement reverses refinement.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.composition Composition.{reversed, complement, conjugate, ribbon_decomposition, to_skew_partition, to_partition} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/composition.html)
formal: mathlib Composition.reverse (reversal) ; new for complement and conjugate
needs: compositions.refinement-order
test: conjugate of (3) is (1,1,1); not: reversal exchanges finest and coarsest.
from: cap:combinatorics.enumeration-and-structures

### compositions.signed-and-weak
kind: constructor
statement: Signed compositions (nonzero parts with signs): 2·3^{n-1} of size n; weak compositions with k parts: binom(n+k-1,k-1); weighted integer vectors Σw_iv_i = n.
as-functor: Functor on sets of positions for weak compositions (pushforward sum).
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.composition_signed SignedCompositions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/composition_signed.html), sage.combinat.integer_vector {IntegerVectors, IntegerVector} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/integer_vector.html), sage.combinat.integer_vector_weighted {WeightedIntegerVectors} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/integer_vector_weighted.html); Oscar: weak_compositions (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/weak_compositions.jl)
formal: mathlib Finset.piAntidiag, Finset.Nat.antidiagonalTuple, Finset.map_sym_eq_piAntidiag, Sym.card_sym_eq_choose (weak compositions and their number) ; new for signed compositions and weighted vectors
needs: compositions.composition
test: weak compositions of 2 in 2 parts: 3; not: signed compositions of 2: 4 (there are 6).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.composition_signed * combinat.integer_vector * combinat.integer_vector_weighted *

### compositions.constrained-lists
kind: constructor
statement: All integer sequences with bounds on sum, length, parts (floor and ceiling envelopes) and slopes, enumerated in inverse lexicographic order; envelope functions; finiteness test.
as-functor: Contravariant in the constraints (inclusion).
why: finite when sum and length are bounded, otherwise an enumeration may miss elements
origin: native
compute: lookahead search
engines: Sage: sage.combinat.integer_lists.invlex IntegerListsLex (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/integer_lists/invlex.html), sage.combinat.integer_lists.base {Envelope, IntegerListsBackend} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/integer_lists/base.html), sage.combinat.integer_lists.nn IntegerListsNN (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/integer_lists/nn.html), sage.combinat.integer_lists.lists IntegerLists (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/integer_lists/lists.html)
formal: new
needs: 046.enumeration
test: partitions of n are the case slope ≤ 0; not: enumeration always terminates.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.integer_lists.* *

### compositions.margin-matrices
kind: constructor
statement: Matrices in N^{m×n} with row sums r and column sums c: finite set, empty unless Σr = Σc; for 0-1 matrices the Gale-Ryser criterion c ≤ r' in dominance with an explicit matrix; correspond to double cosets S_r\S_N/S_c.
as-functor: Functor of pairs (r,c) under merging rows or columns.
why: finitely many rows and columns with bounded entries give a finite set
origin: native
compute: direct
engines: Sage: sage.combinat.integer_matrices {IntegerMatrices, integer_matrices_generator} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/integer_matrices.html), sage.combinat.integer_vector {gale_ryser_theorem, is_gale_ryser} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/integer_vector.html)
formal: new
needs: integer-partitions.dominance-order matrices-r.matrix
test: r = c = (1,1): 2 matrices; not: a 0-1 matrix exists for r = (2,0), c = (2,0).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.integer_matrices *

### compositions.vectors-mod-group
kind: constructor
statement: Orbits of a subgroup G ≤ S_k on N^k with fixed sum, by canonical representatives (lexicographically maximal), generated by a tree; orbit of a vector; canonicity test.
as-functor: Orbit functor N^k → N^k/G; counted by Molien/Pólya.
why: finite G
origin: native
compute: strong generating system
engines: Sage: sage.combinat.integer_vectors_mod_permgroup IntegerVectorsModPermutationGroup (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/integer_vectors_mod_permgroup.html), sage.combinat.enumeration_mod_permgroup {canonical_representative_of_orbit_of, is_canonical, orbit} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/enumeration_mod_permgroup.html)
formal: mathlib MulAction.orbitRel.Quotient, MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group (orbit set and Burnside's count) ; new for canonical representatives and the generating tree
needs: compositions.signed-and-weak 046.enumeration
test: G = S_k gives partitions with ≤ k parts; not: the number of orbits is the number of vectors over |G|.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.integer_vectors_mod_permgroup * combinat.enumeration_mod_permgroup *
