# complete-lattices: Complete lattices
objects: a poset L in which every subset, of any cardinality, has a supremum; then every subset has an infimum, and L is a bounded lattice.
morphisms: maps preserving all suprema and all infima. Two larger categories on the same objects: Sup (maps preserving suprema) and Inf; they are distinct categories and are named in the entries.
kind: both-none
paired-with: none
equality: as in 008-partial-orders; suprema are unique.
forgets-to: complete-lattices.forget-to-bounded-lattices complete-lattices.forget-to-sup
parallel-routes: (complete-lattices.forget-to-bounded-lattices then to posets) and (complete-lattices.forget-to-sup then to posets): cell complete-lattices.poset-comparison

### complete-lattices.is-complete
kind: decision
statement: Whether every subset of a poset L has a supremum. One-sided suffices: inf S = sup of the lower bounds of S. sup ∅ is least and inf ∅ is greatest.
as-functor: isomorphism-invariant truth value: functor Core(PartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: quantifies over all subsets, finite or not; a nonempty finite lattice qualifies.
origin: native
compute: true for finite nonempty lattices; otherwise by proof.
engines: none
formal: mathlib CompleteLat (completeLatticeOfSup)
needs: 008.supremum
test: (ℕ,∣) with 0 as greatest element. not: (ℚ ∩ [0,2],≤).
from: ; Mathlib Order/Category/CompleteLat.lean

### complete-lattices.supremum
kind: map
statement: ⋁ : 2^{U L} → U(L) and ⋀ = supremum in L^op; ⋁ is left adjoint to x ↦ ↓x from L to lower sets. sup of an indexed family is sup of its image.
as-functor: natural for maps preserving suprema: f(⋁S) = ⋁f(S).
why: none
origin: derived complete-lattices.forget-to-bounded-lattices 008.supremum
compute: finite S or closed forms; for an infinite S given by a program not computable.
engines: none
formal: mathlib SupSet.sSup, InfSet.sInf, isLUB_sSup
needs: complete-lattices.is-complete
test: ⋁ of the primes in (ℕ,∣) is 0. not: ⋁{2,4,8,…} = 8 in (ℕ,∣).
from: ; Mathlib Order/CompleteLattice/Defs.lean

### complete-lattices.forget-to-bounded-lattices
kind: functor
statement: CompleteLat → BddLat, faithful, not full: a lattice map need not preserve infinite suprema.
as-functor: creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib CompleteLat.hasForgetToBddLat
needs: complete-lattices.is-complete bounded-lattices.bounded-lattice
test: finite complete lattices: every bounded lattice map preserves all suprema. not: this holds for 2^ℕ (an ultrafilter gives a counterexample).
from: ; Mathlib Order/Category/CompleteLat.lean

### complete-lattices.forget-to-sup
kind: functor
statement: CompleteLat → Sup, identity on objects. In Sup, a map f has a right adjoint f_*(y) = ⋁{x : f(x) ≤ y}, and f ↦ f_* gives Sup^op ≅ Inf and, with order duals, Sup^op ≅ Sup.
as-functor: faithful, bijective on objects.
why: none
origin: native
compute: finite: evaluate the adjoint.
engines: none
formal: mathlib sSupHom, sSupHom.adjEquiv, sSupHom.adjOrderIsoDual (f↦f_* on hom sets), sSupHom.dual ; new for the category Sup, for the functor and for the equivalences
needs: complete-lattices.supremum preorders.galois-connection
test: the preimage map of a function has both adjoints. not: every sup-preserving map preserves ⋀.
from: ; Mathlib Order/Hom/CompleteLattice.lean

### complete-lattices.poset-comparison
kind: cell
statement: Both routes to PartOrd keep the same order and functions; identity comparison.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: new identity 2-cell
needs: complete-lattices.forget-to-bounded-lattices complete-lattices.forget-to-sup
test: identity at 2^ℕ. not: the component is complementation.
from: ; owner of the diamond

### complete-lattices.limit
kind: universal
statement: Limits are set limits with componentwise order and suprema; mediators preserve ⋁ and ⋀ and are unique. In Sup, products are also coproducts, for any index set.
as-functor: right adjoint to constant diagrams; created by the functor to Sets.
why: none
origin: derived 008.limit complete-lattices.forget-to-bounded-lattices
compute: as 008.limit.
engines: none
formal: new from Pi.instCompleteLattice (products of underlying lattices)
needs: 008.limit complete-lattices.supremum
test: 2^X = ∏_X {0<1}. not: products are coproducts in CompleteLat.
from: ; survey 2.3

### complete-lattices.free-sup-completion
kind: universal
statement: For a poset P, the lower sets L(P) with x ↦ ↓x: every monotone f : P → M to a complete lattice extends to exactly one sup-preserving map, S ↦ ⋁f(S).
as-functor: L : PartOrd → Sup, left adjoint to the forgetful functor.
why: none
origin: derived 008.lower-sets 008.lower-sets
compute: finite P.
engines: none
formal: mathlib LowerSet (the universal property is new)
needs: 008.lower-sets complete-lattices.forget-to-sup
test: L(∅) is one point. not: the free object on X in CompleteLat with both ⋁ and ⋀ preserved exists for |X| = 3 (it is a proper class).
from: ; Mathlib Order/UpperLower/CompleteLattice.lean

### complete-lattices.fixed-points
kind: theorem
statement: (Knaster–Tarski) For monotone f : L → L, the set Fix(f) is a complete lattice in the induced order, with least element ⋀{x : f(x) ≤ x} and greatest element ⋁{x : x ≤ f(x)}. Suprema in Fix(f) may differ from those in L.
as-functor: lfp, gfp : L^L → L monotone.
why: none
origin: native
compute: least fixed point by iteration from 0, finite when the ascending chain stops; transfinite in general.
engines: none
formal: mathlib fixedPoints.completeLattice, OrderHom.isLeast_lfp, OrderHom.isGreatest_gfp
needs: complete-lattices.supremum 008.monotone-map
test: f(S) = {0} ∪ (S+2) on 2^ℤ has least fixed point {0,2,4,…}. not: its greatest fixed point is {0,2,4,…} (it is ℤ).
from: ; Mathlib Order/FixedPoints.lean

### complete-lattices.closure-system
kind: constructor
statement: A subset C ⊆ L closed under ⋀ (including 1 = ⋀∅) is a complete lattice, and c(x) = ⋀{y ∈ C : x ≤ y} is a closure operator with C as closed elements; a bijection by preorders.closure-operator. Suprema in C are c(⋁S).
as-functor: closure operators on L ↔ sub-Inf-objects of L.
why: none
origin: derived preorders.closure-operator complete-lattices.forget-to-sup
compute: finite L.
engines: none
formal: mathlib ClosureOperator.ofCompletePred, ClosureOperator.gi, GaloisInsertion.liftCompleteLattice ; new for the bijection between closure operators and closed subsets
needs: preorders.closure-operator complete-lattices.supremum
test: subgroups of G inside 2^G. not: unions of subgroups are closed for this operator.
from: ; Mathlib Order/Closure.lean

### complete-lattices.concept-lattice
kind: constructor
statement: For a relation R ⊆ X × Y: pairs (A,B), A = {x : xRy ∀y∈B}, B = {y : xRy ∀x∈A}, ordered by A ⊆ A′. Every complete lattice arises (take ≤ on L×L).
as-functor: objects over relations; functorial for bonds.
why: none
origin: native
compute: finite X, Y: NextClosure enumeration.
engines: none
formal: mathlib Concept, Concept.instCompleteLattice, DedekindCut.principalIso (a complete lattice is the concept lattice of its ≤)
needs: 008.upper-bounds complete-lattices.is-complete
test: R = "≠" on an n-set gives the Boolean lattice 2^n. not: R = "=" on a 3-set gives a chain.
from: ; Mathlib Order/Concept.lean

### complete-lattices.compact-element
kind: decision
statement: c is compact if c ≤ ⋁S implies c ≤ ⋁F for a finite F ⊆ S. L is algebraic (compactly generated) if every x is a supremum of compact elements.
as-functor: subset of U(L); f preserves compact elements when its right adjoint preserves directed suprema.
why: the finite F is the content of the notion.
origin: native
compute: all elements are compact in a finite lattice.
engines: none
formal: mathlib IsCompactElement, IsCompactlyGenerated
needs: complete-lattices.supremum
test: finitely generated subgroups in Sub(G). not: ℕ is compact in 2^ℕ.
from: ; Mathlib Order/CompactlyGenerated/Basic.lean

### complete-lattices.is-continuous-lattice
kind: decision
statement: x ≪ y if every directed D with y ≤ ⋁D has some d ≥ x; L is continuous if every y is the directed supremum of {x : x ≪ y}. Algebraic implies continuous.
as-functor: isomorphism-invariant truth value: functor Core(CompleteLat) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: by proof; not computable from ≤.
engines: none
formal: new way-below relation
needs: complete-lattices.compact-element 008.directed-completeness
test: [0,1] is continuous and x ≪ y iff x < y or x = 0. not: [0,1] is algebraic.
from: ; Gierz et al.
