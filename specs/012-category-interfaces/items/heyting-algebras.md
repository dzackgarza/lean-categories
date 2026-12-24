# heyting-algebras: Heyting algebras
objects: a bounded lattice H in which for all x, y the set {z : z ∧ x ≤ y} has a greatest element x ⇒ y. H is then distributive. Completeness is not required.
morphisms: bounded lattice maps preserving ⇒.
kind: both-none
paired-with: none
equality: as in order-lattices; ⇒ is determined by the order. Equality in finitely generated free Heyting algebras is decidable (PSPACE-complete).
forgets-to: heyting-algebras.forget-to-bounded-distributive-lattices
parallel-routes: none

### heyting-algebras.implication
kind: map
statement: x ⇒ y with z ≤ (x ⇒ y) iff z ∧ x ≤ y; (−∧x) ⊣ (x⇒−). The constructor asks this right adjoint for every x.
as-functor: natural transformation U² ⇒ U on HeytAlg; antitone in x, monotone in y.
why: none
origin: native
compute: finite distributive H: join of {z : z∧x ≤ y}.
engines: none
formal: mathlib HeytingAlgebra, le_himp_iff, HeytAlg
needs: distributive-lattices.is-distributive bounded-lattices.bounded-lattice preorders.galois-connection
test: in the 3-chain 0<a<1: a ⇒ 0 = 0. not: in the 3-chain a ⇒ 0 = a.
from: ; Mathlib Order/Heyting/Basic.lean

### heyting-algebras.forget-to-bounded-distributive-lattices
kind: functor
statement: HeytAlg → BddDistLat, faithful, not full.
as-functor: creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib HeytAlg.hasForgetToLat
needs: heyting-algebras.implication distributive-lattices.is-distributive
test: every bounded chain is in the image on objects. not: the lattice of finite subsets of ℕ together with ℕ is in the image ({0} ⇒ ∅ does not exist).
from: ; Mathlib Order/Category/HeytAlg.lean

### heyting-algebras.limit
kind: universal
statement: Limits are set limits with componentwise operations; mediators are Heyting maps and unique.
as-functor: created by the forgetful functor to Sets.
why: none
origin: derived bounded-lattices.forget-to-lattices order-lattices.limit
compute: as order-lattices.limit.
engines: none
formal: mathlib Pi.instHeytingAlgebra (products of objects); new limits in the category HeytAlg
needs: heyting-algebras.implication order-lattices.limit
test: product of two chains with componentwise ⇒. not: a sublattice of a Heyting algebra with bounds is closed under ⇒.
from: ; survey 2.3

### heyting-algebras.skeleton
kind: map
statement: x* = (x ⇒ 0), the pseudocomplement; x ≤ x**, x*** = x*. The set S(H) = {x* : x ∈ H} = {x : x = x**} is a Boolean algebra with the induced order, meets from H and join (x ∨ y)**. x ↦ x** is a Heyting map H → S(H).
as-functor: S : HeytAlg → BoolAlg, left adjoint to the inclusion of Boolean algebras.
why: none
origin: native
compute: finite H.
engines: Sage: FiniteLatticePoset.skeleton (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib Heyting.Regular, Heyting.Regular.toRegular (as order map); new that x ↦ x** is a Heyting map and the left adjoint HeytAlg → BoolAlg
needs: heyting-algebras.implication 007.boolean-algebra
test: skeleton of divisors of 12 is {1,3,4,12}. not: S(H) is always a sublattice of H.
from: m:orders:skeleton; Mathlib Order/Heyting/Regular.lean

### heyting-algebras.is-stone
kind: decision
statement: Whether a pseudocomplemented distributive lattice satisfies x* ∨ x** = 1 for all x; equivalently the skeleton is a sublattice. Every Boolean algebra and every bounded chain qualifies.
as-functor: isomorphism-invariant truth value: functor Core(pseudocomplemented distributive lattices) → Ω (Ω discrete); not functorial for other morphisms; ⇒ itself is not used, only x*.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_stone (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: lean-categories CasCatalogue.ClassifierIdentity.IsStone (finite bounded distributive lattices); new for infinite ones
needs: heyting-algebras.skeleton bounded-lattices.pseudocomplement
test: opens of an extremally disconnected space. not: the 5-element lattice of lower sets of the poset with two minimal elements below one top.
from: m:orders:is_stone cat:lattice_posets:LatticePosets.Stone op:lattice_posets:LatticePosets.SubcategoryMethods.Stone op:lattice_posets:LatticePosets.Stone.ParentMethods.is_stone

### heyting-algebras.free
kind: functor
statement: Free Heyting algebra on a set X: intuitionistic propositional formulas modulo provable equivalence. Infinite already for |X| = 1 (Rieger–Nishimura lattice).
as-functor: Sets → HeytAlg, left adjoint.
why: none
origin: native
compute: equality decidable by intuitionistic proof search.
engines: none
formal: new free Heyting algebra
needs: heyting-algebras.implication 001.map
test: p ≤ p** in the free algebra on p. not: p ∨ p* = 1 in the free algebra on p.
from: ; intuitionistic propositional logic

### heyting-algebras.is-boolean
kind: decision
statement: Whether x** = x for all x, equivalently x ∨ x* = 1; then H is a Boolean algebra with ¬x = x*.
as-functor: isomorphism-invariant truth value: functor Core(HeytAlg) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: none
formal: mathlib BooleanAlgebra.ofRegular
needs: heyting-algebras.skeleton
test: 2^X. not: opens of ℝ.
from: ; Mathlib Order/Heyting/Regular.lean

### heyting-algebras.filter-quotient
kind: universal
statement: For a filter F of H (nonempty upper set closed under ∧): x ~ y iff (x ⇒ y) ∧ (y ⇒ x) ∈ F is a congruence for ∧, ∨, ⇒, and H/F is a Heyting algebra; Heyting maps H → K sending F to 1 factor uniquely through H/F. F ↦ ~ is an isomorphism from the lattice of filters to the lattice of congruences, with inverse the class of 1.
as-functor: H ↦ Filt(H) ≅ Con(H), contravariant by preimage.
why: congruence for ⇒: truth, a lattice congruence of the 3-chain 0<a<1 with classes {0,a}, {1} comes from no filter.
origin: native
compute: finite H: every filter is principal, F = ↑c, and x ~ y iff x∧c = y∧c.
engines: none
formal: new from Order.PFilter and HeytingHom
needs: heyting-algebras.implication 001.quotient
test: in the 3-chain 0<a<1 the filter {a,1} gives the 2-chain. not: H/F is Boolean for every F.
from: ; Rasiowa–Sikorski, The Mathematics of Metamathematics
