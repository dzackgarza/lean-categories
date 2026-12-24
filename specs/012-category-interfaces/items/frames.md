# frames: Frames and locales
objects: a complete lattice L with x ∧ ⋁S = ⋁{x ∧ s : s ∈ S} for every x and every subset S. Locales are the objects of the opposite category.
morphisms: maps preserving finite meets (including 1) and arbitrary joins. They need not preserve infinite meets.
kind: both-none
paired-with: none
equality: as in complete-lattices.
forgets-to: frames.forget-to-sup frames.to-heyting
parallel-routes: (frames.forget-to-sup then to posets) and (frames.to-heyting then to posets, on Heyting morphisms only): two functors frames.forget-to-sup frames.to-heyting — the domains differ, since a frame map need not preserve ⇒.

### frames.frame
kind: constructor
statement: A complete lattice in which finite meets distribute over all joins. Every complete Boolean algebra and every lattice of open sets is one; a finite lattice is one iff it is distributive.
as-functor: object of Frm; Loc = Frm^op.
why: finite meets: definition; infinite meets need not distribute over joins.
origin: native
compute: finite L: test distributivity.
engines: none
formal: mathlib Order.Frame, Frm, Locale, CompleteBooleanAlgebra.toCompleteDistribLattice, Fintype.toCompleteDistribLattice
needs: complete-lattices.is-complete
test: opens of ℝ. not: closed subsets of ℝ under inclusion ({0} against the join of [1/n,1]).
from: ; Mathlib Order/Category/Frm.lean

### frames.forget-to-sup
kind: functor
statement: Frm → Sup, L ↦ L, f ↦ f. Faithful, not full.
as-functor: monadic over Sets as well.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib FrameHom.tosSupHom (action on morphisms) ; new for the functor to complete join-semilattices and its monadicity
needs: frames.frame complete-lattices.forget-to-sup
test: preimage of opens under a continuous map. not: every frame map preserves infinite meets.
from: ; Mathlib Order/Hom/CompleteLattice.lean

### frames.to-heyting
kind: functor
statement: x ⇒ y = ⋁{z : z ∧ x ≤ y} makes a frame a complete Heyting algebra, and every complete Heyting algebra is a frame. Same objects; frame maps preserving ⇒ are the open maps when they also preserve ⋀.
as-functor: Core(Frm) ≅ Core(complete Heyting algebras); on all frame maps not a functor to HeytAlg.
why: none
origin: native
compute: finite L.
engines: none
formal: mathlib Order.Frame (it extends HeytingAlgebra), himp_eq_sSup ; new for the isomorphism of cores
needs: frames.frame heyting-algebras.implication
test: in opens of ℝ, (ℝ∖0 ⇒ ∅) = ∅. not: every continuous map's preimage preserves ⇒.
from: ; Mathlib Order/CompleteBooleanAlgebra.lean

### frames.opens
kind: functor
statement: O(X) = open subsets of a topological space X, f ↦ f⁻¹.
as-functor: Top^op → Frm; equivalently Top → Loc, left adjoint to frames.points.
why: none
origin: native
compute: a frame presented by a basis when X is; membership questions only.
engines: none
formal: mathlib topCatOpToFrm, topToLocale, Locale.adjunctionTopToLocalePT
needs: frames.frame 082.topological-space
test: O(Sierpiński space) is a 3-chain. not: O is faithful on non-T₀ spaces.
from: ; Mathlib Topology/Category/Locale.lean

### frames.points
kind: functor
statement: pt(L): frame maps L → {0<1}, equivalently completely prime filters, with opens {p : p(x)=1}. Top → Loc ⊣ pt; the unit X → pt O(X) is the sobrification, the counit an isomorphism iff L is spatial.
as-functor: Loc → Top, right adjoint to frames.opens.
why: none
origin: native
compute: finite L: points are the meet-prime elements.
engines: none
formal: mathlib Locale.pt
needs: frames.opens 082.is-sober
test: pt(3-chain) is the Sierpiński space. not: the complete Boolean algebra of regular open sets of ℝ has points.
from: ; Mathlib Topology/Order/Category/FrameAdjunction.lean

### frames.nucleus
kind: constructor
statement: A closure operator j on L with j(x∧y) = j(x)∧j(y). Its fixed points form a frame L_j and x ↦ j(x) is a surjective frame map; all surjective frame maps arise so: sublocales. Double negation is a nucleus with Boolean L_j.
as-functor: nuclei on L ↔ regular quotients of L in Frm.
why: none
origin: native
compute: finite L.
engines: none
formal: mathlib Nucleus, Sublocale
needs: frames.frame preorders.closure-operator
test: ¬¬ on opens of ℝ gives the regular opens. not: topological closure is a nucleus on O(ℝ).
from: ; Mathlib Order/Nucleus.lean, Order/Sublocale.lean

### frames.limit-and-colimit
kind: universal
statement: Limits of frames are set limits. Colimits exist (Frm is monadic over Sets) and are given by generators and relations; the coproduct L ⊗ M is the product of locales, with map to O(X×Y) from O(X) ⊗ O(Y), an isomorphism if X is locally compact.
as-functor: right and left adjoints to constant diagrams.
why: none
origin: native
compute: presentations only.
engines: none
formal: new coproducts of frames
needs: frames.frame frames.opens
test: O(ℝ) ⊗ O(ℝ) ≅ O(ℝ²). not: O(ℚ) ⊗ O(ℚ) ≅ O(ℚ²).
from: ; Johnstone, Stone Spaces
