# algebraic-stacks: Stacks, algebraic spaces and moduli problems
objects: categories fibred in groupoids 𝒳 → Schemes/S satisfying descent for fppf covers; full 2-subcategories of algebraic spaces, Deligne–Mumford stacks and algebraic stacks
morphisms: 1-morphisms: functors over Schemes/S preserving cartesian arrows; 2-morphisms: natural isomorphisms over identities
kind: existence
paired-with: groupoid presentations (chosen atlas) in algebraic-stacks.atlas
equality: of objects by isomorphisms; of 1-morphisms by 2-isomorphisms; never strict
forgets-to: algebraic-stacks.to-fibred-categories
parallel-routes: scheme → algebraic space → stack against scheme → stack: cell algebraic-stacks.representable-comparison


### algebraic-stacks.fibred-category
kind: constructor
statement: p: 𝒳 → 𝒞 with cartesian lifts φ: x' → x of every f: U → p(x): Hom(z,x') = Hom(z,x)×_{Hom(p z,p x)}Hom(p z,U); fibred in groupoids: all arrows cartesian; fibres 𝒳(U); pullback f^*.
as-functor: 2-category Fib(𝒞) equivalent to pseudofunctors 𝒞^op → Cat (Grothendieck construction).
why: none
origin: native
compute: Nothing to compute in general; presentations through pseudofunctors.
engines: none
formal: mathlib CategoryTheory.Functor.IsFibered, CategoryTheory.Functor.IsStronglyCartesian, CategoryTheory.Functor.Fiber ; new for categories fibred in groupoids
needs: 037.over
test: QCoh → Sch. not: the choice of f^* is strictly functorial.
from:  ; spec 007 FR-005 fibred categories, cartesian morphisms, fibred in groupoids

### algebraic-stacks.to-fibred-categories
kind: functor
statement: Stacks ⊂ categories fibred in groupoids over Schemes/S.
as-functor: Fully faithful 2-functor with left adjoint stackification.
why: none
origin: native
compute: Identity.
engines: none
formal: mathlib CategoryTheory.Pseudofunctor.CoGrothendieck.forget, CategoryTheory.Pseudofunctor.IsStack (a stack is a pseudofunctor to categories; its fibred category is the Grothendieck construction) ; new for the 2-category of stacks in groupoids and its inclusion
needs: algebraic-stacks.fibred-category algebraic-stacks.stack
test: BG. not: every category fibred in groupoids is a stack.
from:  ; category structure

### algebraic-stacks.descent-datum
kind: constructor
statement: For a cover {U_i → U}: objects x_i ∈ 𝒳(U_i), isomorphisms φ_ij on U_ij with cocycle condition; category Desc({U_i},𝒳), functor 𝒳(U) → Desc; effective if in the image up to isomorphism.
as-functor: Functor in 𝒳 and in refinements.
why: none
origin: native
compute: Gluing data on finite affine covers.
engines: none
formal: mathlib CategoryTheory.Pseudofunctor.DescentData
needs: algebraic-stacks.fibred-category
test: Line bundles by transition units. not: every étale descent datum of schemes is effective.
from:  ; spec 007 FR-005 descent data

### algebraic-stacks.stack
kind: decision
statement: Prestack: 𝒳(U) → Desc fully faithful for all fppf covers (Isom presheaves are sheaves); stack: equivalence. QCoh is an fppf (fpqc) stack; affine schemes and quasi-affine schemes satisfy effective descent.
as-functor: Full 2-subcategories closed under 2-limits.
why: none
origin: native
compute: Verify on a cover.
engines: none
formal: mathlib CategoryTheory.Pseudofunctor.IsPrestack, CategoryTheory.Pseudofunctor.IsPrestack.isSheaf, CategoryTheory.Pseudofunctor.IsStack, AlgebraicGeometry.Scheme.fppfTopology ; new for descent of quasi-coherent sheaves and of (quasi-)affine schemes
needs: algebraic-stacks.descent-datum quasicoherent-sheaves.quasi-coherent
test: QCoh. not: the presheaf of trivial G-torsors is a stack.
from:  ; spec 007 FR-005 prestacks, stacks for the fppf topology

### algebraic-stacks.algebraic-space
kind: decision
statement: fppf sheaf F with representable diagonal and étale surjection U → F from a scheme; equivalently U/R for an étale equivalence relation; points, étale topology, separatedness.
as-functor: Full subcategory AlgSp/S closed under finite limits and étale quotients.
why: none
origin: native
compute: Presentations (U,R).
engines: none
formal: new (sheaf with étale atlas)
needs: algebraic-stacks.stack 037.etale
test: Hironaka's quotient by an involution. not: every algebraic space is a scheme.
from:  ; spec 007 FR-006 algebraic spaces

### algebraic-stacks.representable-morphism
kind: decision
statement: f: 𝒳 → 𝒴 representable (by algebraic spaces) iff 𝒳×_𝒴T is an algebraic space for all schemes T; properties stable under base change and fppf local on the target are defined for such f; diagonal Δ_𝒳, representability of Δ ⇔ Isom(x,y) algebraic spaces.
as-functor: Class stable under composition and base change.
why: none
origin: native
compute: On an atlas.
engines: none
formal: mathlib CategoryTheory.Functor.relativelyRepresentable, CategoryTheory.MorphismProperty.relative (maps of presheaves representable by schemes, and properties of them) ; new for representability by algebraic spaces and for maps of stacks
needs: algebraic-stacks.algebraic-space algebraic-stacks.two-fibre-product 037.stability
test: pt → BG. not: BG → pt is representable for G ≠ 1.
from:  ; spec 007 FR-006 representable morphisms, diagonals

### algebraic-stacks.algebraic-stack
kind: decision
statement: Stack 𝒳 with diagonal representable by algebraic spaces and a smooth surjective U → 𝒳 from a scheme (atlas); Deligne–Mumford iff an étale atlas exists iff the diagonal is unramified; dimension dim U − rel.dim; inertia stack by algebraic-stacks.two-fibre-product.
as-functor: 2-subcategories closed under 2-fibre products.
why: none
origin: native
compute: Smooth groupoid presentations.
engines: none
formal: new (stack with atlas)
needs: algebraic-stacks.representable-morphism 037.smooth
test: B𝔾_m: algebraic, not DM, dimension −1. not: the stack of all quasi-coherent sheaves on a curve is algebraic.
from:  ; spec 007 FR-006 algebraic and Deligne–Mumford stacks, atlases

### algebraic-stacks.representable-comparison
kind: cell
statement: Fully faithful functors Schemes/S → AlgSp/S → DM/S → AlgSt/S whose composite is the 2-Yoneda embedding; Hom(T,𝒳) ≅ 𝒳(T).
as-functor: Invertible 2-cells; the last two are full sub-2-categories.
why: none
origin: native
compute: Identity.
engines: none
formal: mathlib CategoryTheory.yoneda, CategoryTheory.Bicategory.yoneda (the Yoneda pseudofunctor of a bicategory) ; new for algebraic spaces and stacks
needs: algebraic-stacks.algebraic-stack 036.functor-of-points
test: Hom(T,BG) = G-torsors on T. not: S ↦ 𝒳(S)/≅ determines 𝒳.
from:  ; spec 007 FR-006 Sch → AlgSp → DM → AlgSt

### algebraic-stacks.atlas
kind: method
statement: Smooth groupoid R ⇉ U with 𝒳 ≅ [U/R]; Morita equivalence of groupoids ↔ equivalence of stacks; quasi-coherent sheaves on 𝒳 = R-equivariant sheaves on U.
as-functor: Localization of smooth groupoids at Morita equivalences.
why: none
origin: native
compute: Finite presentation of U, R, structure maps.
engines: none
formal: new (internal groupoids)
needs: algebraic-stacks.algebraic-stack
test: [U/R] for R = G×U. not: the atlas is unique.
from:  ; spec 007 FR-006 atlas

### algebraic-stacks.torsor
kind: constructor
statement: For a flat finitely presented group scheme G/S: P → T with G-action, fppf locally ≅ G×T; morphisms equivariant, all isomorphisms; H¹_fppf(T,G); G smooth: étale locally trivial; G affine: P is a scheme.
as-functor: T ↦ G-Tors(T) is fibred in groupoids and satisfies descent.
why: flat and finitely presented: fppf descent of P; affine G: P is a scheme, for abelian schemes G an algebraic space suffices in general
origin: native
compute: Cocycles.
engines: none
formal: new (scheme torsors; group torsors in 086-torsors)
needs: 037.group-scheme 086.torsor algebraic-stacks.stack
test: Line bundles minus zero section: 𝔾_m-torsors. not: μ_p-torsors in char p are étale locally trivial.
from:  ; spec 007 FR-007 torsors

### algebraic-stacks.quotient-stack
kind: universal
statement: [X/G](T) = {G-torsor P → T, equivariant P → X}; BG = [S/G]; stack condition from descent for torsors and maps; algebraic for G smooth (or flat finitely presented); X → [X/G] is a G-torsor; [X/G] = X/G iff the action is free; coarse sheaf |[X/G]| = sheafified orbit presheaf.
as-functor: 2-functor from G-schemes; 2-colimit of the action groupoid in stacks.
why: flat and finitely presented: algebraicity (Artin); separated action data only for finite inertia
origin: native
compute: Action groupoid as atlas.
engines: none
formal: new (torsor groupoids)
needs: algebraic-stacks.torsor algebraic-stacks.algebraic-stack
test: [𝔸^{n+1}∖0/𝔾_m] = ℙ^n. not: [X/G] ≅ its coarse space for nonfree actions.
from:  ; spec 007 FR-007 BG, [X/G], stack condition

### algebraic-stacks.weighted-projective-stack
kind: constructor
statement: 𝒫(w_0..w_n) = [𝔸^{n+1}∖0/𝔾_m] with weights w, smooth proper; coarse space ℙ(w); stabilizers μ_{gcd}; M̄_{1,1} ≅ 𝒫(4,6) over ℤ[1/6]; root stacks and toric stacks from stacky fans.
as-functor: Instance of algebraic-stacks.quotient-stack.
why: w_i > 0: truth of properness; DM iff all w_i invertible on S
origin: derived algebraic-stacks.quotient-stack embedded-projective-schemes.weighted
compute: Weights.
engines: none
formal: new (.quotient-stack)
needs: algebraic-stacks.quotient-stack embedded-projective-schemes.weighted
test: 𝒫(2,2) is a μ_2-gerbe over ℙ¹. not: 𝒫(1,2) ≅ ℙ(1,2).
from:  ; spec 007 stacks

### algebraic-stacks.moduli-problem
kind: constructor
statement: Pseudofunctor ℳ: (Schemes/S)^op → Gpd; fine moduli object: representing X with universal family; coarse moduli space: ℳ → X initial among maps to algebraic spaces, bijective on geometric points; 𝒳 separated DM (finite inertia) has a coarse space (Keel–Mori), étale locally a finite quotient.
as-functor: Representability and left adjoint to AlgSp ⊂ stacks where defined.
why: finite inertia: truth, [𝔸¹/𝔾_m] has no coarse space separating orbits
origin: native
compute: Invariants on étale charts.
engines: none
formal: new (pseudofunctors in Mathlib)
needs: algebraic-stacks.algebraic-stack 037.finite-quotient
test: M_{1,1}: coarse 𝔸¹, no fine space. not: a coarse space carries a universal family.
from:  ; spec 007 FR-008 moduli problems, fine and coarse moduli

### algebraic-stacks.square-zero-extension
kind: constructor
statement: A' → A surjective with kernel M, M² = 0; Exal_R(A,M) ≅ Ext¹(L_{A/R},M); trivial extension A[M]; category with morphisms over A; thickenings T ⊂ T' of schemes.
as-functor: Contravariant in A, covariant in M.
why: none
origin: native
compute: Generators and relations.
engines: none
formal: mathlib TrivSqZeroExt (trivial extensions), Algebra.Extension ; new for Exal and thickenings of schemes
needs: 022.quotient 025.forget-to-sets
test: k[ε] → k. not: every square-zero extension splits as rings (ℤ/4 → ℤ/2).
from:  ; spec 007 FR-009 square-zero extensions

### algebraic-stacks.cotangent-complex
kind: constructor
statement: L_{X/Y} ∈ D^{≤0}_{qcoh}(X), derived left Kan extension of Ω from polynomial algebras; Hom(L_{B/A},M) = Der_A(B,M) in derived rings; H⁰ = Ω; for B = P/I: truncation τ_{≥−1} = [I/I² → Ω_P⊗B]; étale: 0; smooth: Ω; regular immersion: I/I²[1]; triangle f^*L_{Y/Z} → L_{X/Z} → L_{X/Y} → +1.
as-functor: Functor on arrows; exact triangles natural.
why: none
origin: native
compute: Truncation by Jacobian matrix; full complex by simplicial resolution.
engines: Macaulay2: cotangentCohomology1 (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/VersalDeformations/html/index.html)
formal: mathlib Algebra.H1Cotangent (the homology of the naive complex) ; new for the derived object
needs: quasicoherent-sheaves.differentials algebraic-stacks.square-zero-extension
test: k[x]/x²: L = [B x² → B dx]. not: L_{X/Y} = Ω_{X/Y} always.
from:  ; spec 007 FR-009 cotangent complex, universal property, transitivity triangle

### algebraic-stacks.lifting-problem
kind: method
statement: Given x: T → 𝒳 (over Y) and T ⊂ T' square-zero with ideal M: obstruction in Ext¹(x^*L_{𝒳/Y},M), if zero, lifts form a torsor under Ext⁰(x^*L,M), automorphisms of a lift Ext^{−1}(x^*L,M).
as-functor: Natural in (T,M) and 𝒳.
why: none
origin: native
compute: Linear algebra over A after truncation.
engines: none
formal: mathlib derivationToSquareZeroEquivLift (lifts of an algebra map along a square-zero ideal, given one lift, are the derivations: the affine case of the torsor) ; new for schemes and stacks, for the obstruction and for the automorphisms (.cotangent-complex)
needs: algebraic-stacks.cotangent-complex algebraic-stacks.algebraic-stack
test: 𝒳 = BG, x a torsor P: groups H^{i+1}(T,ad P⊗M), i = −1,0,1. not: Ext² occurs here.
from:  ; spec 007 FR-009 lifting problem, Ext^{−1,0,1}

### algebraic-stacks.deformation-groupoid
kind: constructor
statement: For X flat over A and A' → A with kernel M: groupoid of flat X'/A' with X'⊗A ≅ X; obstruction in Ext²(L_{X/A},M⊗O_X), isomorphism classes a torsor under Ext¹, automorphisms Ext⁰; smooth X: H²(T_X⊗M), H¹, H⁰; miniversal deformations (Schlessinger), T¹, T².
as-functor: Pseudofunctor on Art_k; comparison with algebraic-stacks.lifting-problem by algebraic-stacks.cotangent-complex triangle of T → 𝒳.
why: flat: truth, else classes are not controlled by Ext¹
origin: native
compute: Cotangent cohomology; order by order lifting of equations.
engines: Macaulay2: versalDeformation (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/VersalDeformations/html/index.html); Singular: versal (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/deform.lib)
formal: new (deformation functors)
needs: algebraic-stacks.cotangent-complex algebraic-stacks.lifting-problem 037.flat
test: Node xy = 0: xy = t; K3: h¹(T) = 20, h² = 0. not: deformations of every smooth projective variety are unobstructed.
from:  ; spec 007 FR-009 deformation groupoids, deformation of an object, Ext^{0,1,2}

### algebraic-stacks.stable-graph
kind: constructor
statement: Connected graph Γ with vertices v, genera g_v ≥ 0, half-edges, involution, n numbered legs, 2g_v−2+val(v) > 0; g(Γ) = b_1(Γ)+Σg_v. Morphisms: isomorphisms and edge contractions (loop contraction raises g_v by 1, other edges merge g_v+g_w). Finite set for given (g,n); Aut(Γ).
as-functor: Category Γ_{g,n} with contractions; the isomorphism classes form a poset (specialization), top one vertex.
why: stability: truth of finiteness
origin: native
compute: Enumerate by degenerations.
engines: none
formal: new (graphs with half-edges)
needs: 008.poset 005.cardinality
test: (0,4): 4 graphs; (1,1): 2; (2,0): 7. not: Aut(Γ) acts trivially on edges.
from:  ; spec 007 FR-014 stable marked graphs, contractions, specialization poset

### algebraic-stacks.stable-curves
kind: constructor
statement: M̄_{g,n}(T) = proper flat families of nodal connected curves of arithmetic genus g with n disjoint smooth sections, ω(Σp_i) ample; for 2g−2+n > 0 a smooth proper DM stack over ℤ of dimension 3g−3+n; strata M_Γ = [∏M_{g_v,n_v}/Aut Γ] of codimension |E(Γ)|, closure order = contraction order; gluing and forgetful maps, κ, ψ classes.
as-functor: Pseudofunctor; strata indexed contravariantly by algebraic-stacks.stable-graph.
why: 2g−2+n > 0: truth, finite automorphisms
origin: native
compute: Boundary strata, tautological intersection numbers by recursion.
engines: none
formal: new (stack of stable curves)
needs: algebraic-stacks.stable-graph algebraic-stacks.algebraic-stack algebraic-curves.genus
test: M̄_{0,4} = ℙ¹ with 3 boundary points. not: M̄_{g,n} is a scheme for g = 1, n = 1.
from:  ; spec 007 FR-014 M̄_{g,n}, stack condition

### algebraic-stacks.dual-graph
kind: functor
statement: Stable curve C over algebraically closed k ↦ Γ(C): vertices = components with geometric genus, edges = nodes, legs = marked points; g(Γ) = p_a(C); smoothing nodes = contracting edges.
as-functor: Functor from isomorphisms of stable curves to isomorphisms of graphs; specialization reverses contraction.
why: algebraically closed: components and branches are rational
origin: native
compute: Primary decomposition and normalization.
engines: none
formal: new (combinatorial)
needs: algebraic-stacks.stable-curves algebraic-stacks.stable-graph
test: Irreducible nodal genus 1 curve: one vertex, one loop. not: Γ(C) determines C.
from:  ; spec 007 FR-014 dual graph

### algebraic-stacks.two-fibre-product
kind: universal
statement: F: 𝒳 → 𝒵, G: 𝒴 → 𝒵: (𝒳×_𝒵𝒴)(T) = triples (x,y,α: F(x) ≅ G(y)), arrows = pairs (a,b) with G(b)α = α'F(a); projections p, q and the 2-cell Fp ⇒ Gq. A cone (p',q',θ) from 𝒲 is induced by a 1-morphism 𝒲 → 𝒳×_𝒵𝒴, unique up to a unique compatible 2-isomorphism. A stack, algebraic space, DM or algebraic stack if 𝒳, 𝒴, 𝒵 are. Inertia I_𝒳 = 𝒳×_{𝒳×_S𝒳}𝒳: pairs (x, g ∈ Aut(x)).
as-functor: 2-functor on cospans, invariant under equivalence; base change along T → 𝒵.
why: none
origin: native
compute: On atlases: U×_𝒳U = R for a presentation 𝒳 = [U/R].
engines: none
formal: mathlib CategoryTheory.Limits.CategoricalPullback, CategoryTheory.Limits.CategoricalPullback.functorEquiv (one fibre: the categories of triples and their universal property) ; new for stacks, for their algebraicity and for the inertia stack
needs: categories.iso-comma algebraic-stacks.stack
test: pt×_{BG}pt ≅ G. not: isomorphism classes of (𝒳×_𝒵𝒴)(T) are the fibre product of the sets of isomorphism classes (pt×_{BG}pt).
from: none ; category structure
