# toric-varieties: Toric varieties
objects: (X,T,ι) with X a separated flat scheme of finite presentation over a base ring R with geometrically normal fibres, containing a split torus T as an open subscheme dense in every fibre, with extended action; equivalently (N,Σ) with Σ a finite fan, X = X_Σ
morphisms: toric morphisms (equivariant extending torus homomorphisms); all R-morphisms X → Y as a larger hom-set
kind: chosen
paired-with: 037-schemes-over-ring; functor toric-varieties.to-schemes; the torus is part of the data, the fan is then determined
equality: of fans; of toric morphisms; isomorphism as varieties agrees with toric isomorphism for complete X over a field up to automorphisms
forgets-to: toric-varieties.to-schemes toric-varieties.to-fans
parallel-routes: X_Σ×X_Σ' against X_{Σ×Σ'}: cell toric-varieties.product-comparison


### toric-varieties.affine
kind: constructor
statement: σ pointed rational cone in N, S_σ = σ^∨∩M: U_σ = Spec R[S_σ]; torus T_N = Spec R[M]; face τ ≤ σ, τ = σ∩m^⊥, gives U_τ = D(χ^m) ⊂ U_σ open immersion; U_σ(A) = Hom_monoid(S_σ,(A,·)).
as-functor: Covariant functor from cones (N,σ) to schemes over R.
why: pointed: truth, otherwise T_N → U_σ is not an open immersion
origin: native
compute: Hilbert basis, toric ideal of relations.
engines: Sage: AffineToricVariety (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/all.html); Oscar: affine_normal_toric_variety (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/NormalToricVarieties.md); Macaulay2: normalToricVariety (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/NormalToricVarieties/html/index.html)
formal: lean-categories LeanCategories.AlgebraicGeometry.Toric.affineToricScheme
needs: rational-cones.to-monoids rational-cones.dual 037.relative-spec
test: cone{(1,0),(1,2)}: V(xz−y²) (dual cone monoid). not: U_τ ⊂ U_σ is closed.
from: cap:schemes.toric-varieties ; spec 006 FR-006 U_σ, open immersion of faces

### toric-varieties.from-fan
kind: functor
statement: X_Σ = colim_{σ∈Σ}U_σ over the face diagram, glued along U_{σ∩τ}; separated since S_{σ∩τ} = S_σ+S_τ; Σ ↦ X_Σ covariant: φ induces T_N → T_N' extended to X_Σ → X_Σ'.
as-functor: Equivalence of finite fans with toric varieties and toric morphisms (over a connected base).
why: finite: finite type; infinite fans give schemes locally of finite type
origin: native
compute: Charts from maximal cones.
engines: Sage: ToricVariety (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/all.html); Oscar: normal_toric_variety, toric_morphism (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/NormalToricVarieties.md); Macaulay2: normalToricVariety (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/NormalToricVarieties/html/index.html)
formal: lean-categories LeanCategories.AlgebraicGeometry.Toric.affineToricFunctor (spectra of the semigroup algebras of the rational dual cones, without the lattice M), LeanCategories.Lattices.Valued.Fan ; new for U_σ of the semigroup σ^∨∩M, open immersions of faces, gluing, separatedness and functoriality in Σ
needs: toric-varieties.affine polyhedral-fans.fan-morphism 036.glue
test: Fan of ℙ^n. not: X_Σ is projective for every complete Σ.
from: cap:schemes.toric-varieties ; spec 006 FR-007 X_Σ as colimit over the face diagram, covariant functor from fans

### toric-varieties.to-schemes
kind: functor
statement: (X,T,ι) ↦ X over Spec R.
as-functor: Faithful, not full.
why: none
origin: native
compute: Forget the torus.
engines: none
formal: new (forgetful)
needs: toric-varieties.from-fan 037.over
test: ℙ² ↦ ℙ². not: full (PGL_3).
from:  ; category structure

### toric-varieties.to-fans
kind: functor
statement: X_Σ ↦ (N,Σ): N = Hom(𝔾_m,T), σ ↔ limits lim_{t→0}λ(t) existing.
as-functor: Quasi-inverse of toric-varieties.from-fan.
why: normal, separated: truth, cuspidal and nonseparated torus embeddings have no fan; T dense in every fibre: over a discrete valuation ring the scheme glued from two copies of T along the generic fibre by λ(π) is flat with normal fibres and has no fan in N
origin: native
compute: Stored data.
engines: Sage: ToricVariety_field.fan (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/variety.html)
formal: new (cocharacter limits)
needs: toric-varieties.from-fan
test: ℙ¹×ℙ¹ ↦ product fan. not: defined on schemes without torus.
from:  ; category structure

### toric-varieties.product-comparison
kind: cell
statement: X_Σ×_RX_Σ' ≅ X_{Σ×Σ'}, base change X_Σ×_RR' ≅ X_{Σ,R'}, natural and equivariant.
as-functor: Invertible cells.
why: none
origin: native
compute: Identity on Cox coordinates.
engines: Sage: ToricVariety_field.cartesian_product (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/variety.html)
formal: mathlib AddMonoidAlgebra.tensorEquiv, AddMonoidAlgebra.scalarTensorEquiv (on rings: the monoid algebra of a product, as a linear equivalence, and base change, as algebras) ; new for multiplicativity of the first and for the toric varieties
needs: toric-varieties.from-fan 036.fibre-product
test: 𝔸¹×𝔸¹. not: fibre products over nontrivial toric bases are toric (normal).
from:  ; category structure

### toric-varieties.orbits
kind: method
statement: σ ↦ orbit O(σ) ≅ T_{N(σ)} of dimension rk N−dim σ, distinguished point; closure V(σ) = ∪_{τ⊇σ}O(τ) = X_{star σ}; closed subschemes, orbit strata, point counts |X(𝔽_q)| = Σ_σ(q−1)^{n−dim σ}, Euler number = number of n-dimensional cones.
as-functor: Order reversing bijection on cones.
why: none
origin: native
compute: Star fans.
engines: Sage: ToricVariety_field.orbit_closure, ToricVariety_field.Euler_number, ToricVariety_field.count_points (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/variety.html)
formal: new (.affine)
needs: toric-varieties.from-fan polyhedral-fans.star-comparison
test: ℙ²: 1+3+3 orbits. not: O(σ) is closed for σ = 0.
from: cap:schemes.toric-varieties

### toric-varieties.cox-ring
kind: constructor
statement: R[x_ρ: ρ ∈ Σ(1)] graded by Cl := coker(M → ℤ^{Σ(1)}) (= Cl(X_Σ) for R a field), irrelevant ideal B = (∏_{ρ⊄σ}x_ρ), X_Σ = (𝔸^{Σ(1)}∖V(B))//G, G = Hom(Cl,𝔾_m), if rays span N_ℚ; geometric quotient iff Σ simplicial; homogeneous coordinates of points; Stanley–Reisner ideal; subschemes by homogeneous ideals (all if simplicial).
as-functor: Contravariant for morphisms given by Cox data.
why: rays span: truth, torus factors need extra variables
origin: native
compute: Class group by Smith form.
engines: Sage: ToricVariety_field.coordinate_ring, ToricVariety_field.Stanley_Reisner_ideal, ToricVariety_field.linear_equivalence_ideal (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/variety.html); Oscar: cox_ring, irrelevant_ideal, stanley_reisner_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/NormalToricVarieties.md)
formal: new (graded polynomial ring)
needs: toric-varieties.from-fan toric-varieties.divisors
test: ℙ^n: standard ring. not: points = G-orbits for nonsimplicial Σ.
from: cap:schemes.toric-varieties

### toric-varieties.divisors
kind: method
statement: T-invariant Weil divisors ΣaρDρ; R a field: M → ℤ^{Σ(1)} → Cl(X) → 0 exact, injective on M iff rays span N_ℚ; Cartier iff linear data m_σ exist; Pic(X) free if Σ has a full-dimensional cone; canonical K = −ΣD_ρ; ℚ-Cartier, index; sections H⁰(X,O(D)) = ⊕_{m∈P_D∩M}Rχ^m, P_D = {m: ⟨m,ρ⟩ ≥ −a_ρ}.
as-functor: Exact sequence natural for toric morphisms on Cartier divisors.
why: R a field: for general R the class group of R itself enters; rays span: for the torus the map M → 0 is not injective
origin: native
compute: Smith normal form; lattice points of P_D.
engines: Sage: ToricDivisor, ToricDivisor_generic.is_Cartier, ToricDivisor_generic.polyhedron, ToricRationalDivisorClassGroup (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/divisor.html); Oscar: toric_divisor, class_group, picard_group (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/ToricDivisors.md); Macaulay2: classGroup, picardGroup (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/NormalToricVarieties/html/index.html)
formal: new (from divisors-line-bundles.weil)
needs: toric-varieties.from-fan divisors-line-bundles.weil divisors-line-bundles.cartier matrices-r.smith-form lattice-polytopes.lattice-points
test: ℙ(1,1,2): Cl = ℤ, Pic = 2ℤ. not: Cl is torsion-free for every Σ.
from: cap:schemes.toric-varieties

### toric-varieties.nef-cones
kind: method
statement: X_Σ complete (or full-dimensional convex support): Nef(X) = {D : D·V(τ) ≥ 0, dim τ = n−1} = classes with convex support function = basepoint free classes; Amp = interior (projective case); Mori cone NE(X) = cone of V(τ), dual, rational polyhedral; effective cone = cone of [D_ρ]; toric contractions and flips.
as-functor: Contravariant pullback of Nef.
why: convex support: truth of the criterion
origin: native
compute: Wall relations; cone duality.
engines: Sage: ToricVariety_field.Kaehler_cone, ToricVariety_field.Mori_cone (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/variety.html); Oscar: nef_cone, mori_cone, is_ample (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/NormalToricVarieties.md); Macaulay2: nefGenerators (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/NormalToricVarieties/html/index.html)
formal: new (finite check)
needs: toric-varieties.divisors rational-cones.dual divisors-line-bundles.positivity
test: 𝔽_n: Nef generated by fibre and positive section. not: nef does not imply globally generated on X_Σ.
from: cap:schemes.toric-varieties ; spec 006 nef, Mori, ample cones

### toric-varieties.cohomology
kind: method
statement: For D Cartier with support function φ_D: H^i(X_Σ,O(D))_m = H̃^{i−1}({u ∈ |Σ| : ⟨m,u⟩ < φ_D(u)}); Demazure vanishing for nef D; h^i by Čech over M-degrees; χ; Bott formula for Ω^p; Hodge numbers of anticanonical hypersurfaces.
as-functor: M-graded refinement of quasicoherent-sheaves.cohomology.
why: field coefficients: dimensions
origin: native
compute: Finite list of sign patterns.
engines: Sage: ToricDivisor_generic.cohomology (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/divisor.html); Oscar: all_cohomologies, cohomology (https://github.com/oscar-system/Oscar.jl/blob/master/src/deprecations.jl); Macaulay2: HH (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: new (graded Čech complex)
needs: toric-varieties.divisors quasicoherent-sheaves.cohomology simplicial-complexes.homology
test: h¹(ℙ¹,O(−2)) = 1. not: H^i = 0 for i > 0 and effective D.
from: cap:schemes.toric-varieties

### toric-varieties.chow-ring
kind: method
statement: Σ smooth complete: A^*(X) = H^{2*}(X,ℤ) = ℤ[D_ρ]/(SR ideal+linear relations); simplicial: over ℚ; intersection numbers from multiplicities; Chern class ∏(1+D_ρ), Todd class; volume form; general Σ: A_k generated by V(τ) with relations.
as-functor: Case of divisors-line-bundles.chow-ring.
why: simplicial for product over ℚ: truth
origin: native
compute: Gröbner basis of the quotient.
engines: Sage: ChowGroup, CohomologyRing, ToricVariety_field.Chern_class (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/chow_group.html); Oscar: chow_ring, cohomology_ring (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/matroids.md); Macaulay2: intersectionRing (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/NormalToricVarieties/html/index.html)
formal: new (graded quotient ring)
needs: toric-varieties.orbits toric-varieties.divisors divisors-line-bundles.chow-ring
test: Blow-up of ℙ²: E² = −1. not: rank A^1 = number of rays.
from: cap:schemes.toric-varieties

### toric-varieties.morphisms
kind: method
statement: Toric morphism from φ; proper iff φ⁻¹|Σ'| = |Σ|; blow-ups = star subdivisions; resolution by smooth refinement; fibrations and generic fibres; Demazure roots and Aut dimension; general maps to X_Σ by (L_ρ,u_ρ) data (Cox) for smooth Σ.
as-functor: Hom-functors; toric maps form a subfunctor.
why: none
origin: native
compute: From polyhedral-fans.fan-morphism.
engines: Sage: SchemeMorphism_fan_toric_variety, ToricVariety_field.resolve, ToricVariety_field.Demazure_roots (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/morphism.html); Oscar: toric_morphism, blow_up (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/ToricMorphisms.md); Macaulay2: blowup, makeSmooth (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/NormalToricVarieties/html/index.html)
formal: new (.from-fan on arrows)
needs: toric-varieties.from-fan polyhedral-fans.subdivide 037.proper
test: 𝔽_1 → ℙ². not: every morphism between toric varieties is toric after translation.
from: cap:schemes.toric-varieties ; spec 006 FR-007

### toric-varieties.polytope-variety
kind: constructor
statement: Full-dimensional lattice polytope Δ ⊂ M_ℚ ↦ (X_{Δ},D_Δ) with normal fan, D_Δ ample with polytope Δ; very ample iff monoid condition at vertices, (n−1)Δ always is for n ≥ 2; embedding by lattice points; Fano X ↔ reflexive Δ of −K (Gorenstein case); library: projective, weighted, Hirzebruch, del Pezzo, conifold.
as-functor: Equivalence: polarized projective toric varieties ↔ lattice polytopes up to translation.
why: full-dimensional: truth of pointed normal cones
origin: native
compute: Normal fan.
engines: Sage: CPRFanoToricVariety, ToricVarietyFactory (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/all.html); Oscar: projective_space, hirzebruch_surface, del_pezzo_surface (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/NormalToricVarieties.md)
formal: new (.from-fan with .divisors)
needs: toric-varieties.divisors lattice-polytopes.reflexive polyhedral-fans.predicates
test: Unit simplex: (ℙ^n,O(1)). not: Δ and 2Δ give different varieties.
from: cap:schemes.toric-varieties ; spec 007 toric examples

### toric-varieties.equivariant-bundles
kind: functor
statement: Klyachko: over a field k, toric vector bundles on X_Σ ↔ finite-dimensional k-vector spaces E with decreasing filtrations E^ρ(i), compatible on each σ by an M-grading; sums, tensor, dual, exterior powers; tangent and cotangent bundles; equivariant Chern classes, cohomology.
as-functor: Equivalence of categories.
why: compatibility: truth, two filtrations always split simultaneously, three generic ones do not
origin: native
compute: Filtration linear algebra.
engines: Sage: KlyachkoBundle_class, TangentBundle, CotangentBundle (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/sheaf/klyachko.html); Macaulay2: toricVectorBundle (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/ToricVectorBundles/html/index.html)
formal: new (filtered vector spaces)
needs: toric-varieties.from-fan quasicoherent-sheaves.locally-free 079.object
test: T_{ℙ²}. not: every bundle on ℙ² is toric.
from: cap:schemes.toric-varieties

### toric-varieties.hypersurfaces
kind: method
statement: Anticanonical hypersurfaces and nef complete intersections in Gorenstein Fano X_Δ: generic sections f = Σa_mχ^m, Calabi–Yau; Newton polytope Weierstrass forms: genus one curves in the 16 polygons to y²z = x³+fxz²+gz³ with j (char ≠ 2,3); K3 case: toric Picard lattice.
as-functor: Families over ℙ(H⁰(−K)).
why: Δ reflexive: truth of trivial canonical class
origin: native
compute: Classical invariant theory of ternary cubics, quartics, (2,2) forms.
engines: Sage: AnticanonicalHypersurface, NefCompleteIntersection, WeierstrassForm (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/fano_variety.html)
formal: new (sections of −K)
needs: toric-varieties.polytope-variety lattice-polytopes.nef-partition weierstrass-curves.coefficients
test: ℙ²: cubic. not: a generic anticanonical surface in a Gorenstein Fano toric threefold is always smooth (ADE points occur).
from: cap:schemes.toric-varieties
