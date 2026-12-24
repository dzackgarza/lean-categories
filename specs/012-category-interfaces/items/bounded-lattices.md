# bounded-lattices: Bounded lattices
objects: a lattice L with a least element 0 and a greatest element 1. Bounds are unique; 0 = 1 only for the one-point lattice.
morphisms: lattice maps with f(0) = 0 and f(1) = 1.
kind: both-none
paired-with: none
equality: as in order-lattices.
forgets-to: bounded-lattices.forget-to-lattices bounded-lattices.forget-to-bounded-posets
parallel-routes: (bounded-lattices.forget-to-lattices then to posets) and (bounded-lattices.forget-to-bounded-posets then bounded-posets.forget-to-partial-orders): cell bounded-lattices.poset-comparison

### bounded-lattices.bounded-lattice
kind: constructor
statement: A lattice with bounds supplied or found. Every nonempty finite lattice is bounded, 0 being the meet and 1 the join of all elements; the empty joins and meets are then 0 and 1, so all finite joins and meets exist.
as-functor: object of BddLat.
why: finite joins: definition; the statement about finite L is a sufficient condition, not a hypothesis.
origin: native
compute: finite nonempty: automatic.
engines: none
formal: mathlib BddLat, Fintype.toBoundedOrder (a finite nonempty lattice is bounded)
needs: order-lattices.lattice bounded-posets.bounded-poset
test: {0} ∪ {1/n} ⊂ ℚ is bounded. not: (ℤ,≤) is bounded.
from: ; Mathlib Order/Category/BddLat.lean

### bounded-lattices.forget-to-lattices
kind: functor
statement: BddLat → Lat, faithful, not full; right adjoint of bounded-lattices.with-bounds.
as-functor: creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib BddLat.hasForgetToLat, latToBddLatForgetAdjunction (the adjunction)
needs: bounded-lattices.bounded-lattice order-lattices.lattice
test: a constant map between bounded lattices is a map of lattices. not: a constant map to a lattice with 0 ≠ 1 preserves both bounds.
from: ; Mathlib Order/Category/BddLat.lean

### bounded-lattices.forget-to-bounded-posets
kind: functor
statement: BddLat → BddOrd, L ↦ its bounded order.
as-functor: faithful; creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib BddLat.hasForgetToBddOrd
needs: bounded-lattices.bounded-lattice bounded-posets.bounded-poset
test: bounds of divisors of 12 are 1 and 12. not: a bound-preserving monotone map preserves ∧.
from: ; Mathlib Order/Category/BddLat.lean

### bounded-lattices.poset-comparison
kind: cell
statement: Both routes BddLat → PartOrd return the same order; identity comparison.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib BddLat.forget_lat_partOrd_eq_forget_bddOrd_partOrd
needs: bounded-lattices.forget-to-lattices bounded-lattices.forget-to-bounded-posets
test: component at the 2-chain is the identity. not: the component is the order dual.
from: ; owner of the diamond

### bounded-lattices.with-bounds
kind: functor
statement: L ↦ {0} ⊕ L ⊕ {1}. Bound-preserving lattice maps out are lattice maps from L, uniquely.
as-functor: Lat → BddLat, left adjoint to bounded-lattices.forget-to-lattices.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib latToBddLat, latToBddLatForgetAdjunction (the universal property)
needs: bounded-lattices.forget-to-lattices bounded-posets.with-bounds
test: ℤ with ±∞ added. not: with-bounds(L) ≅ L for bounded L with 0 ≠ 1.
from: ; Mathlib Order/Category/BddLat.lean

### bounded-lattices.complement
kind: map
statement: The set of complements of x: {y : x ∧ y = 0, x ∨ y = 1}. It may be empty or have several elements. A choice of complement for each x is extra data.
as-functor: U(L) → 2^{U L}, natural only as an inclusion f(compl x) ⊆ compl f(x).
why: none
origin: native
compute: finite L: search.
engines: Sage: FiniteLatticePoset.complements (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib IsCompl
needs: bounded-lattices.bounded-lattice bounded-posets.is-complemented-pair
test: an atom of M₃ has 2 complements. not: 2 has a complement in divisors of 4.
from: m:orders:complements

### bounded-lattices.is-complemented
kind: decision
statement: Whether every x ∈ L has a complement.
as-functor: isomorphism-invariant truth value: functor Core(BddLat) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_complemented (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib ComplementedLattice
needs: bounded-lattices.complement
test: the pentagon and M₃ are complemented. not: the 3-chain is complemented.
from: m:orders:is_complemented

### bounded-lattices.is-relatively-complemented
kind: decision
statement: Relatively complemented: every closed interval [a,b] is a complemented lattice. Sectionally complemented: every [0,b] is; cosectionally complemented: every [a,1] is. No bounds are needed for the first.
as-functor: isomorphism-invariant truth value: functor Core(BddLat) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_relatively_complemented, is_sectionally_complemented, is_cosectionally_complemented (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib IsModularLattice.complementedLattice_Icc, IsModularLattice.complementedLattice_Iic, IsModularLattice.complementedLattice_Ici (a complemented modular lattice is relatively complemented) ; new for the three conditions, from ComplementedLattice of intervals
needs: bounded-lattices.is-complemented 008.interval
test: Boolean lattices and geometric lattices are relatively complemented. not: the pentagon is relatively complemented.
from: m:orders:is_relatively_complemented m:orders:is_sectionally_complemented m:orders:is_cosectionally_complemented

### bounded-lattices.orthocomplementation
kind: constructor
statement: A map x ↦ x^⊥ with x^⊥⊥ = x, x ≤ y ⇒ y^⊥ ≤ x^⊥, x ∧ x^⊥ = 0, x ∨ x^⊥ = 1. It is data: a lattice may have none, one or many. is-orthocomplemented asks whether one exists; "unique" asks for exactly one.
as-functor: objects of the category of ortholattices over BddLat.
why: none
origin: native
compute: finite L: search over order antiautomorphisms.
engines: Sage: FiniteLatticePoset.is_orthocomplemented (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new ortholattice structure on a bounded lattice
needs: bounded-lattices.complement 008.dual
test: subspaces of ℝⁿ with orthogonal complement. not: M₃ has an orthocomplementation.
from: m:orders:is_orthocomplemented

### bounded-lattices.pseudocomplement
kind: map
statement: x* = greatest y with x ∧ y = 0, if it exists; L is pseudocomplemented if it always does. Dually the join-pseudocomplement x⁺ = least y with x ∨ y = 1, which is pseudocomplement in L^op.
as-functor: partial map U(L) ⇀ U(L); antitone where defined; preserved by isomorphisms.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.pseudocomplement, is_pseudocomplemented, is_join_pseudocomplemented (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: lean-categories CasCatalogue.ClassifierIdentity.IsPseudocomplement (a function x↦x* on a lattice with ⊥, that is a pseudocomplemented lattice) ; mathlib le_compl_iff_disjoint_right (Heyting algebras) ; new for one element x, uniqueness and the join-pseudocomplement
needs: bounded-lattices.complement 008.greatest-element
test: in divisors of 12, 2* = 3. not: M₃ is pseudocomplemented.
from: m:orders:pseudocomplement m:orders:is_pseudocomplemented m:orders:is_join_pseudocomplemented

### bounded-lattices.center
kind: map
statement: Z(L): the elements x that are neutral and complemented; L ≅ ↓x × ↓x′ for x ∈ Z(L) with complement x′. Z(L) is a Boolean sublattice, and direct product decompositions of L in two factors correspond to its elements.
as-functor: Core(BddLat) → BoolAlg.
why: none
origin: native
compute: finite L: test elements.
engines: Sage: FiniteLatticePoset.center (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new center of a bounded lattice
needs: order-lattices.neutral-elements bounded-lattices.complement 007.boolean-algebra
test: Z(divisors of 12) = {1,3,4,12}. not: 2 ∈ Z(divisors of 12).
from: m:orders:center

### bounded-lattices.direct-decomposition
kind: map
statement: An isomorphism L ≅ L₁ × … × L_k with L_i directly indecomposable and |L_i| > 1; for L of finite length it exists and the set of factors, as intervals [0,z_i] for the atoms z_i of Z(L), is unique.
as-functor: Core(BddLat finite length) → families of quotients of L.
why: finite length: truth, 2^ℕ modulo finite sets has no indecomposable factor.
origin: native
compute: finite L from bounded-lattices.center. Sage names the poset-level product factorization "factor".
engines: Sage: FinitePoset.factor (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new decomposition by atoms of the center
needs: bounded-lattices.center order-lattices.limit
test: divisors of 12 ≅ 3-chain × 2-chain. not: the 3-chain is a product of two 2-chains.
from: m:orders:factor

### bounded-lattices.surjections-preserve-bounds
kind: theorem
statement: A lattice map between bounded lattices that is surjective preserves 0 and 1; so BddLat and Lat have the same surjections between bounded lattices, and the same quotients.
as-functor: the functor bounded-lattices.forget-to-lattices is full on surjections.
why: none
origin: native
compute: none needed.
engines: none
formal: new surjective lattice homomorphisms preserve bounds
needs: bounded-lattices.forget-to-lattices
test: gcd(−,4): divisors of 12 → divisors of 4 preserves 1 and top. not: every lattice map of bounded lattices preserves 1.
from: ; mathematics
