# infinite-sets: Infinite sets
objects: a set X that is not finite: no bijection with any [n]. Under countable choice equivalent to: an injection ℕ→X exists, and to: some injection X→X is not surjective.
morphisms: all functions (full subcategory of Sets).
kind: existence
paired-with: none (a chosen injection ℕ→X is the pair (X, a sequence of distinct points), used as an input of infinite-sets.absorb)
equality: as in 001; whether a set given by a program is infinite is undecidable.
forgets-to: infinite-sets.forget-to-sets
parallel-routes: none

### infinite-sets.is-infinite
kind: decision
statement: X is infinite iff for every finite list of points of X there is a point of X not on it.
as-functor: a property invariant under isomorphism; the complement of the property 005 finite.
why: equivalence with the existence of an injection ℕ→X uses countable choice (truth).
origin: native
compute: decided for presentations with a cardinality (listed finite sets, congruence-sets, interval-unions, regular languages); for a semi-decidable subset of ℕ it is not semi-decidable.
engines: Sage: is_finite cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py) ; GAP: IsFinite (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Infinite, Infinite.exists_notMem_finset
needs: 005.is-finite
test: the set of primes is infinite. not: a set with infinitely many names (a listing with repeats) is infinite.
from: op:sets_cat:Sets.Infinite.ParentMethods.is_empty op:sets_cat:Sets.Infinite.ParentMethods.is_finite op:sets_cat:Sets.Infinite.ParentMethods.cardinality op:finite_sets:FiniteSets.SubcategoryMethods.Infinite op:sets_cat:Sets.Infinite.SubcategoryMethods.Finite ; survey 1.4, Mathlib.Data.Fintype.EquivFin

### infinite-sets.forget-to-sets
kind: functor
statement: the inclusion of infinite sets into Sets, fully faithful, replete. No infinite set is finite, and every set is one or the other (excluded middle).
as-functor: full subcategory inclusion, categories.full-subcategory for the property infinite.
why: finite sets are excluded: they form the complementary full subcategory (truth).
origin: native
compute: identity on data.
engines: Sage: Infinite (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py)
formal: mathlib Infinite, CategoryTheory.ObjectProperty.ι, not_finite_iff_infinite, finite_or_infinite
needs: infinite-sets.is-infinite categories.full-subcategory
test: ℕ and ℝ are objects. not: the intersection with finite sets contains ∅.
from: cat:sets_cat:Sets.Infinite cat:sets_cat:Sets.Infinite.SubcategoryMethods cat:infinite_enumerated_sets:InfiniteEnumeratedSets.ParentMethods ; survey 1.4

### infinite-sets.embed-naturals
kind: theorem
statement: For X infinite there is an injection ℕ→X. If X is enumerated it is the enumeration itself; in general it is not natural in X.
as-functor: no functorial choice: a transposition of X does not fix a chosen sequence.
why: countable choice (truth: without it there can be infinite sets with no injection from ℕ).
origin: native
compute: enumerated X: total. X with decidable equality and a listing with repeats: skip repeats, total because X is infinite.
engines: none
formal: mathlib Infinite.natEmbedding
needs: infinite-sets.is-infinite 046.enumeration
test: ℝ contains the image of n↦n. not: the injection can be chosen surjective for ℝ.
from: none ; Mathlib.Data.Fintype.EquivFin

### infinite-sets.absorb
kind: method
statement: For an injection s:ℕ→X: X⊔1≅X by ∗↦s_0, s_n↦s_{n+1}, other points fixed; X⊔ℕ≅X by s_n↦s_{2n}, n↦s_{2n+1}. Under choice X×X≅X for every infinite X.
as-functor: natural for bijections of X preserving s only.
why: choice for X×X≅X for all X (truth); for ℕ the bijection is 046.box-traversal.
origin: native
compute: total when membership in the image of s and its inverse are computable.
engines: none
formal: mathlib Cardinal.add_one_eq, Cardinal.mul_eq_self (cardinal form) ; new for the explicit bijections
needs: infinite-sets.embed-naturals 001.coproduct
test: ℕ⊔1≅ℕ by ∗↦0, n↦n+1. not: [n]⊔1≅[n].
from: none ; Mathlib.SetTheory.Cardinal.Arithmetic

### infinite-sets.closure-properties
kind: universal
statement: X infinite: X⊔Y, X×Y for Y≠∅, P(X), Y^X for |Y|≥2, X^Y for Y≠∅, X∖F for F finite are infinite. Images under maps with finite fibres are infinite; a map from an infinite set to a finite set has an infinite fibre.
as-functor: the subcategory has coproducts of nonempty families and products of nonempty families, computed in Sets; it has no terminal or initial object and equalizers and coequalizers may leave it.
why: Y≠∅: X×∅=∅. |Y|≥2: 1^X=1. Finite fibres: ℕ→1. Choice for a product of an infinite family to be nonempty (truth).
origin: native
compute: as the underlying operations of Sets.
engines: none
formal: mathlib Sum.infinite_of_left, Prod.infinite_of_left, Infinite.set, Function.infinite_of_left, Function.infinite_of_right, Set.Infinite.sdiff, Finite.exists_infinite_fiber, Infinite.of_injective, Infinite.of_surjective, Filter.TendstoCofinite.finite_preimage (maps with finite fibres: preimages of finite sets are finite)
needs: infinite-sets.forget-to-sets 001.product 001.coproduct
test: the equalizer of n↦n and n↦0 on ℕ is {0}, finite. not: infinite sets have a terminal object.
from: none ; survey 1.4
