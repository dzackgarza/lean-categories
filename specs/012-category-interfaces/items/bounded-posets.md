# bounded-posets: Bounded posets
objects: a poset P that has a least element 0̂ and a greatest element 1̂. The bounds are unique, so they are a property of P, not a choice. P may be one point (0̂ = 1̂).
morphisms: monotone maps f with f(0̂) = 0̂ and f(1̂) = 1̂. The full subcategory of posets on the same objects has more maps; it is reached by bounded-posets.bounds-need-not-be-preserved.
kind: both-none
paired-with: none
equality: as in 008-partial-orders.
forgets-to: bounded-posets.forget-to-partial-orders
parallel-routes: none

### bounded-posets.bounded-poset
kind: constructor
statement: A poset P with a least element 0̂ and a greatest element 1̂, given as points or found by search; if either is missing the constructor refuses.
as-functor: object of the subcategory BddOrd of PartOrd (bound-preserving arrows, so not full).
why: none
origin: native
compute: finite P: find unique minimal and maximal elements. Infinite P: 0̂ and 1̂ supplied with proof.
engines: none
formal: mathlib BddOrd
needs: 008.greatest-element 008.dual
test: divisors of 12 with 0̂ = 1, 1̂ = 12. not: the 2-antichain is bounded.
from: cat:posets:Posets.Bounded op:posets:Posets.SubcategoryMethods.Bounded op:posets:Posets.Bounded.ParentMethods.is_bounded

### bounded-posets.forget-to-partial-orders
kind: functor
statement: BddOrd → PartOrd, P ↦ P, f ↦ f. Faithful, not full; right adjoint of bounded-posets.with-bounds.
as-functor: right adjoint; creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib BddOrd.hasForgetToPartOrd
needs: bounded-posets.bounded-poset 008.poset
test: constant map 0̂ on {0<1} is an arrow in PartOrd. not: it is an arrow of BddOrd.
from: ; Mathlib Order/Category/BddOrd.lean

### bounded-posets.bounds-need-not-be-preserved
kind: functor
statement: The subcategory inclusion of BddOrd in the full subcategory of PartOrd on bounded posets: same objects, more maps in the target. f preserves 0̂ and 1̂ iff f(0̂) ≤ 0̂ and 1̂ ≤ f(1̂); surjective monotone maps always do.
as-functor: identity on objects, faithful, not full.
why: none
origin: native
compute: evaluate f at two points.
engines: none
formal: mathlib BoundedOrderHom.toOrderHom (the arrows of BddOrd inside monotone maps); new the full subcategory as a category
needs: bounded-posets.bounded-poset
test: every surjective monotone map of bounded posets preserves bounds. not: the inclusion {0<1} → {0<1<2} preserves 1̂.
from: ; mathematics

### bounded-posets.with-bounds
kind: functor
statement: P̂ = 1 ⊕ P ⊕ 1: a new least and a new greatest element are always added, even if P has them. Monotone maps P → Q with Q bounded are the same as bound-preserving monotone maps P̂ → Q, uniquely.
as-functor: PartOrd → BddOrd, left adjoint to bounded-posets.forget-to-partial-orders.
why: none
origin: native
compute: immediate, any P.
engines: Sage: FinitePoset.with_bounds (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::adjoinMin, adjoinMax, augmentPoset (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new (the functor WithTop ∘ WithBot from PartOrd to BddOrd with its adjunction; on maps mathlib OrderHom.withBotMap and OrderHom.withTopMap, for lattices latToBddLat)
needs: 008.ordinal-sum bounded-posets.forget-to-partial-orders
test: ∅̂ is the 2-chain. not: P̂ = P when P is already bounded.
from: m:orders:with_bounds

### bounded-posets.without-bounds
kind: functor
statement: P̄ = P ∖ {0̂,1̂}, the proper part, as a subposet. (P̂)‾ = P; and (P̄)^ ≅ P when 0̂ ≠ 1̂.
as-functor: functor on Core(BddOrd) and on maps with f⁻¹(0̂) = {0̂}, f⁻¹(1̂) = {1̂}; monotone bounded maps in general do not restrict.
why: none
origin: native
compute: immediate.
engines: Sage: FinitePoset.without_bounds (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new Subtype of a BoundedOrder excluding ⊥ and ⊤
needs: bounded-posets.bounded-poset 008.subposet
test: proper part of the Boolean lattice on 2 atoms is a 2-antichain. not: it is a 2-chain.
from: m:orders:without_bounds

### bounded-posets.atoms
kind: map
statement: Atoms are the upper covers of 0̂; coatoms are the lower covers of 1̂, that is the atoms of P^op. For the one-point poset both sets are empty. Only the relevant bound is used.
as-functor: subset of U(P), functorial for isomorphisms.
why: none
origin: native
compute: finite P. Infinite P: covers are not decidable.
engines: Sage: FiniteLatticePoset.atoms, coatoms (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) ; Macaulay2: Posets::atoms (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html) ; Oscar: atoms, coatoms (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: mathlib IsAtom, IsCoatom
needs: 008.covers bounded-posets.bounded-poset
test: atoms of divisors of 12 are 2, 3. not: 4 is an atom of divisors of 12.
from: m:orders:atoms m:orders:coatoms

### bounded-posets.product
kind: universal
statement: ∏P_i as posets with 0̂ = (0̂)_i and 1̂ = (1̂)_i; projections preserve bounds and the mediator of bound-preserving maps does too, uniquely. The terminal object is one point; the initial object is the 2-chain.
as-functor: right adjoint to the diagonal; created by bounded-posets.forget-to-partial-orders.
why: none
origin: derived 008.product bounded-posets.forget-to-partial-orders
compute: as 008.product.
engines: none
formal: mathlib Prod.instBoundedOrder, Pi.instBoundedOrder (objects); new the product in BddOrd
needs: 008.product bounded-posets.forget-to-partial-orders
test: Hom({0<1}, P) has exactly one element. not: the one-point poset is initial.
from: ; survey 2.3

### bounded-posets.star-product
kind: constructor
statement: P * Q = (P∖{1̂}) ⊕ (Q∖{0̂}) for bounded posets with at least two elements each. It is bounded, associative, with the 2-chain as two-sided unit.
as-functor: functor on Core(BddOrd_{0̂≠1̂})². Satisfies Ψ_{P*Q} = Ψ_P Ψ_Q for cd-indices of Eulerian posets.
why: at least two elements: truth of associativity and unit laws.
origin: derived 008.ordinal-sum 008.ordinal-sum
compute: immediate.
engines: Sage: FinitePoset.star_product (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new Sum.Lex of two subtypes
needs: 008.ordinal-sum bounded-posets.bounded-poset
test: 3-chain * 3-chain is a 4-chain. not: 3-chain * 3-chain is a 6-chain.
from: m:orders:star_product

### bounded-posets.vertical-composition
kind: constructor
statement: P with its 1̂ glued to the 0̂ of Q: the quotient of P ⊕ Q identifying 1̂_P with 0̂_Q, so |P∘Q| = |P|+|Q|−1 for finite ones. Bounded; associative with unit one point. For lattices the result is a lattice.
as-functor: functor BddOrd × BddOrd → BddOrd; the pushout of posets P ← 1 → Q along 1̂_P and 0̂_Q.
why: none for the construction; finiteness only for the counting formula.
origin: derived 008.colimit 008.colimit
compute: immediate.
engines: Sage: FiniteLatticePoset.vertical_composition (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new gluing of bounded posets
needs: 008.colimit bounded-posets.bounded-poset
test: 2-chain ∘ 2-chain is a 3-chain. not: 2-chain ∘ 2-chain is a 4-chain.
from: m:orders:vertical_composition

### bounded-posets.vertical-decomposition
kind: map
statement: The elements x ∉ {0̂,1̂} comparable to every element of P form a chain c₁ < c₂ < …; when finitely many, P is the bounded-posets.vertical-composition of the intervals [0̂,c₁], [c₁,c₂], …, and this is the unique decomposition into vertically indecomposable pieces with more than one element.
as-functor: Core(BddOrd) → Sets: the chain of cut elements.
why: finiteness of the chain of cut elements: truth, ℕ ∪ {∞} has no last cut.
origin: native
compute: finite P.
engines: Sage: FiniteLatticePoset.is_vertically_decomposable, vertical_decomposition (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new cut elements of a bounded order
needs: bounded-posets.vertical-composition
test: a 4-chain has 3 pieces. not: the Boolean lattice on 2 atoms is vertically decomposable.
from: m:orders:is_vertically_decomposable m:orders:vertical_decomposition

### bounded-posets.is-complemented-pair
kind: decision
statement: Whether x, y have only 0̂ as common lower bound and only 1̂ as common upper bound. In a lattice this is x ∧ y = 0̂ and x ∨ y = 1̂.
as-functor: subset of U(P)², functorial for isomorphisms.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: none
formal: mathlib IsCompl
needs: bounded-posets.bounded-poset 008.upper-bounds
test: 4 and 3 in divisors of 12. not: 2 and 6 in divisors of 12.
from: ; Mathlib Order/Disjoint.lean
