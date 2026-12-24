# 066-core-well-ordered-sets: Well-ordered sets and isomorphisms
objects: the well-ordered sets.
morphisms: order isomorphisms W → W′; a monotone bijection with monotone inverse. A bijection of underlying sets is not enough. Between two objects there is at most one arrow.
kind: both-none
paired-with: none
equality: two arrows W → W′ are always equal; objects are compared by isomorphism, decided by 066.order-type.
forgets-to: 066.inclusion, 066.order-type
parallel-routes: none

### 066.core-isomorphism
kind: constructor
statement: From mutually inverse monotone maps, or from a monotone bijection of well-orders, whose inverse is then monotone. Refuses a bijection that is not monotone.
as-functor: arrow of Core(WellOrd); composition and inverse are those of maps.
why: none
origin: native
compute: check for finite orders; for infinite ones a proof or a notation.
engines: none
formal: mathlib OrderIso
needs: 065.is-well-ordered 009.isomorphism
test: n ↦ 2n from ℕ to the even numbers. not: the swap of 0 and 1 on ℕ.
from: api:066-A01 leaf:066-r01

### 066.inclusion
kind: functor
statement: Core(WellOrd) → WellOrd, identity on objects and arrows. Any functor on WellOrd restricts along it; invariants such as cardinality and type are functors on the core.
as-functor: faithful, not full; universal among functors from groupoids into WellOrd.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib CategoryTheory.Core.inclusion
needs: 066.core-isomorphism 065.is-well-ordered
test: identity on ω. not: n ↦ n+1 on ω is in the image.
from: ; the core construction

### 066.at-most-one-arrow
kind: theorem
statement: Hom(W,W′) has at most one element, so Core(WellOrd) is equivalent to the discrete category on its isomorphism classes; and "the" isomorphism can be used without naming a choice.
as-functor: the groupoid is equivalent to a discrete category.
why: none
origin: derived 065.lower-bounded-maps 066.inclusion
compute: none needed.
engines: none
formal: mathlib InitialSeg.eq
needs: 065.lower-bounded-maps 066.inclusion
test: Aut(ω) is trivial. not: Aut(ℤ) in linear orders is trivial.
from: ; Mathlib Order/InitialSeg.lean

### 066.order-type
kind: functor
statement: type : Core(WellOrd) → Ordinals, W ↦ its order type; isomorphic W, W′ have the same type and an isomorphism is sent to the identity. type(W) = type(W′) iff W ≅ W′.
as-functor: Core(WellOrd) → the discrete category of ordinals, fully faithful after discretization; every ordinal is in the image.
why: none
origin: native
compute: finite W: |W|. ℕ: ω. Orders built from these by sum and product: ordinal arithmetic on notations.
engines: none
formal: lean-categories LeanCategories.Foundation.WellOrderedSetCat.orderTypeFunctor
needs: 066.at-most-one-arrow 068.ordinal
test: type(ℕ ⊕ 1) = ω+1. not: type(1 ⊕ ℕ) = ω+1.
from: api:066-A02 leaf:066-r02

### 066.embedding-monotonicity
kind: theorem
statement: An order embedding W → W′ gives type(W) ≤ type(W′), so type extends to a functor from well-ordered sets with embeddings to the ordered class of ordinals. It does not extend to all monotone maps: the constant map ω → [1] would give ω ≤ 1.
as-functor: type : (WellOrd, embeddings) → Ordinals.
why: none
origin: native
compute: as 066.order-type.
engines: none
formal: mathlib Ordinal.type_le_iff' (order embeddings on the objects) ; new for the functor
needs: 066.order-type 065.comparison-theorem 068.le
test: evens ⊂ ℕ: ω ≤ ω. not: a surjective monotone map W → W′ gives type(W) ≤ type(W′).
from: ; Mathlib SetTheory/Ordinal/Basic.lean
