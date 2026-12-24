# 065-well-ordered-sets: Well-ordered sets
objects: a linear order W in which every nonempty subset has a least element. The empty order qualifies.
morphisms: monotone maps; full subcategory of 009-linear-orders. Two smaller classes, order embeddings and initial-segment embeddings, are named in the entries.
kind: both-none
paired-with: none
equality: as in 009-linear-orders. Isomorphisms between well-ordered sets are unique, so W ≅ W′ is a property; it is still not equality.
forgets-to: 065.forget-to-linear-orders
parallel-routes: none

### 065.is-well-ordered
kind: decision
statement: Whether a linear order is well-founded: every nonempty subset has a least element; equivalently (dependent choice) there is no infinite strictly descending sequence. The constructor of the category.
as-functor: isomorphism-invariant truth value: functor Core(LinOrd) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: derived 008.is-well-founded 009.forget-to-partial-orders
compute: true for every finite linear order and for named orders by proof; undecidable for computable infinite orders.
engines: none
formal: mathlib IsWellOrder
needs: 008.is-well-founded 009.linear-order 009.forget-to-partial-orders
test: ℕ ⊕ ℕ. not: ℚ_{≥0}.
from: api:065-A01 leaf:065-r01

### 065.forget-to-linear-orders
kind: functor
statement: Full inclusion WellOrd ⊂ LinOrd; closed under suborders, finite sums and products. Composite with 009.forget-to-sets gives the underlying set.
as-functor: fully faithful.
why: finite sums and products: truth, the sum of copies of 1 indexed by the dual of ω and the lexicographic power 2^ω are not well-ordered.
origin: native
compute: immediate.
engines: none
formal: lean-categories LeanCategories.Foundation.WellOrderedSetCat.toLinearOrder
needs: 065.is-well-ordered 009.linear-order
test: ω ↦ ℕ with ≤. not: every countable linear order is in the image.
from: api:065-A01 leaf:065-r01

### 065.least-element
kind: map
statement: For a nonempty subset S ⊆ W, min S. It gives a choice function on nonempty subsets of W, so a well-order is choice data for the set W.
as-functor: nonempty subsets of U(W) → U(W); monotone for reverse inclusion; f(min S) = min f(S).
why: none
origin: native
compute: decidable S with a given member: search below it when lower segments are listed; otherwise not computable.
engines: none
formal: mathlib WellFounded.min
needs: 065.is-well-ordered
test: min{5,3,8} = 3 in ℕ. not: ℤ has min for every nonempty subset.
from: ; Mathlib Order/WellFounded.lean

### 065.transfinite-recursion
kind: universal
statement: For a set Y and G : ∐_{x∈W} Y^{{y<x}} → Y there is exactly one f : W → Y with f(x) = G(x, f|_{y<x}). Transfinite induction is the case of a property.
as-functor: the unique map from the initial algebra structure; natural in Y.
why: none
origin: native
compute: computable when the predecessors used are finitely many or f is evaluated lazily.
engines: none
formal: mathlib WellFounded.fix (Lean core), WellFounded.fix_eq
needs: 065.is-well-ordered 001.map
test: f(n) = Σ_{m<n} f(m) + 1 gives 2^n on ℕ. not: such a rule determines f on ℤ.
from: ; Mathlib Order/WellFounded.lean

### 065.initial-segment
kind: constructor
statement: W_{<x} = {y : y < x}; every proper lower set of W has this form. An initial-segment embedding f : W → W′ is an embedding with lower-set image; between two given well-orders there is at most one.
as-functor: x ↦ W_{<x} is an isomorphism from W to the proper lower sets of W.
why: none
origin: native
compute: membership.
engines: none
formal: mathlib InitialSeg, PrincipalSeg
needs: 065.least-element 008.lower-sets
test: the proper lower sets of ω are the [n]. not: every proper lower set of ℚ has the form {y<x}.
from: ; Mathlib Order/InitialSeg.lean

### 065.comparison-theorem
kind: theorem
statement: For well-ordered W, W′ exactly one holds: W ≅ W′, W ≅ W′_{<x} for a unique x, or W′ ≅ W_{<x} for a unique x; each isomorphism is unique. W is not isomorphic to any W_{<x}.
as-functor: linearity of the order on isomorphism classes; basis of 066.order-type.
why: none
origin: native
compute: via notations for ordinals; no algorithm for arbitrary computable well-orders.
engines: none
formal: mathlib InitialSeg.total
needs: 065.initial-segment
test: ω ≅ (ω ⊕ 1)_{<top}. not: ω ≅ ω ⊕ 1.
from: ; Mathlib Order/InitialSeg.lean

### 065.finite-and-omega-isomorphisms
kind: map
statement: For finite W with n elements the unique isomorphism W ≅ [n] with increasing order, and for infinite W with every W_{<x} finite the unique isomorphism W ≅ ℕ; both are x ↦ |W_{<x}|.
as-functor: components of the isomorphism W ≅ 068 order type for types ≤ ω.
why: finiteness of the segments W_{<x}: truth, ranks beyond ω are infinite ordinals.
origin: native
compute: sorting; for type ω, next-element search.
engines: none
formal: mathlib Finset.orderIsoOfFin, Nat.Subtype.orderIsoOfNat
needs: 009.finite-classification 065.initial-segment
test: {2,5,9}: 5 ↦ 1. not: {2,5,9}: 5 ↦ 2.
from: api:065-A02 leaf:065-r02

### 065.sum-and-product
kind: constructor
statement: W ⊕ W′ (W first) and W × W′ with the last coordinate most significant are well-ordered, of types α+β and α·β. A lexicographically ordered finite power is well-ordered; infinite lexicographic powers are not, and one uses finitely supported functions with the largest differing index first, of type α^β.
as-functor: functors on embeddings; from 009.ordinal-sum and 009.lexicographic-product.
why: finite supports: truth, {0,1}^ℕ with lex has an infinite descending sequence.
origin: derived 009.ordinal-sum 065.forget-to-linear-orders
compute: from the parts.
engines: none
formal: mathlib Ordinal.type_sum_lex, Ordinal.type_prod_lex
needs: 009.ordinal-sum 009.lexicographic-product 065.forget-to-linear-orders
test: ω ⊕ 1 has a greatest element. not: {0,1}^ℕ with the lexicographic order is well-ordered.
from: ; mathematics

### 065.well-ordering-theorem
kind: theorem
statement: Every set carries a well-order (equivalent to the axiom of choice). The order is chosen data: no functor from Sets with bijections to well-ordered sets is a section of the forgetful functor.
as-functor: existence only; not natural.
why: none
origin: native
compute: none: for ℝ no definable instance is provable in ZFC. For an enumerated set use 009.order-from-enumeration.
engines: none
formal: mathlib WellOrderingRel, WellOrderingRel.isWellOrder ; lean-categories LeanCategories.Foundation.WellOrderedSetCat (the category) ; new for the absence of a natural choice
needs: 065.is-well-ordered 009.forget-to-sets
test: an enumerated set has a computable well-order. not: there is a natural choice for all 2-element sets.
from: ; Mathlib SetTheory/Cardinal/Order.lean

### 065.lower-bounded-maps
kind: theorem
statement: An injective monotone f : W → W satisfies x ≤ f(x) for all x; hence the only automorphism of W is the identity, and an embedding W → W′ implies type(W) ≤ type(W′).
as-functor: rigidity: Core(WellOrd) has trivial automorphism groups.
why: none
origin: native
compute: none needed.
engines: none
formal: mathlib StrictMono.le_apply
needs: 009.linear-order 065.is-well-ordered
test: n ↦ 2n satisfies n ≤ 2n. not: x ≤ f(x) for every injective monotone f : ℤ → ℤ.
from: ; Mathlib Order/WellFounded.lean
