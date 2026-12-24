# abelian-varieties: Abelian varieties and complex tori
objects: proper smooth geometrically connected group schemes A over a field k (over a base S: abelian schemes); over ℂ also complex tori V/L
morphisms: homomorphisms of group schemes; isogenies form a subcategory; Hom(A,B) is a finitely generated free abelian group
kind: existence
paired-with: symplectic-modules (chosen symplectic basis of H_1), weierstrass-curves in dimension 1
equality: of homomorphisms; isomorphism and isogeny as separate relations
forgets-to: abelian-varieties.to-schemes abelian-varieties.to-group-objects
parallel-routes: H_1 of the analytification against the lattice of the torus: cell abelian-varieties.torus-comparison


### abelian-varieties.abelian-variety
kind: constructor
statement: Group variety A/k, proper; automatically commutative and projective; morphisms of varieties preserving 0 are homomorphisms (rigidity); [n]: A → A for n ≠ 0 finite of degree n^{2g}, étale iff char ∤ n (g ≥ 1); products, duals, base change.
as-functor: Additive category AbVar_k; up to isogeny Hom⊗ℚ is semisimple abelian (Poincaré).
why: proper: truth, GL_2 is a noncommutative connected group variety
origin: native
compute: From Jacobians, products of elliptic curves, modular symbols.
engines: Sage: ModularAbelianVariety_abstract (https://doc.sagemath.org/html/en/reference/modabvar/sage/modular/abvar/abvar.html)
formal: lean-categories LeanCategories/AlgebraicGeometry/AbelianVariety.lean (the structure AbelianVariety); mathlib AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral, AlgebraicGeometry.smooth_of_grpObj; new projectivity, rigidity for morphisms, degree of [n], semisimplicity up to isogeny
needs: 037.group-scheme 037.proper 037.smooth
test: Jacobians. not: 𝔾_m is an abelian variety.
from: cat:schemes:AbelianVarieties

### abelian-varieties.to-schemes
kind: functor
statement: A ↦ (A → Spec k).
as-functor: Faithful; full on maps with 0 ↦ 0.
why: none
origin: native
compute: Identity.
engines: none
formal: mathlib CategoryTheory.Grp.forget (for all group schemes over k); new its restriction to abelian varieties and fullness on maps that preserve 0
needs: abelian-varieties.abelian-variety
test: A ↦ A. not: full.
from:  ; category structure

### abelian-varieties.to-group-objects
kind: functor
statement: A ↦ the functor T ↦ A(T) ∈ Ab.
as-functor: Fully faithful into sheaves of abelian groups.
why: none
origin: native
compute: Points.
engines: none
formal: mathlib CategoryTheory.yonedaGrp (group-valued points of a group object); new the sheaf property and the restriction to abelian varieties
needs: abelian-varieties.abelian-variety 088.forget-to-sets
test: A(k̄)[n] ≅ (ℤ/n)^{2g} for char ∤ n. not: A(k) is finitely generated for k = ℂ.
from:  ; category structure

### abelian-varieties.hom-group
kind: method
statement: Hom_k(A,B) free of rank ≤ 4 dim A dim B; End(A)⊗ℚ semisimple with positive Rosati involution; composition bilinear; decomposition up to isogeny A ~ ∏A_i^{n_i}, A_i simple nonisogenous.
as-functor: Hom: AbVar^op×AbVar → finitely generated free abelian groups.
why: none
origin: native
compute: Saturation in Hom(T_ℓ) or in rational homology commuting with periods.
engines: Sage: ModularAbelianVariety_abstract.decomposition, ModularAbelianVariety_abstract.is_simple (https://doc.sagemath.org/html/en/reference/modabvar/sage/modular/abvar/abvar.html)
formal: new (additive category)
needs: abelian-varieties.abelian-variety 057.free-module
test: End(E×E) = M_2(End E). not: decomposition exists up to isomorphism.
from: cat:schemes:AbelianVarieties.Homsets

### abelian-varieties.isogeny
kind: decision
statement: φ: A → B surjective with finite kernel; deg φ = rank of ker; quotient A/G by finite subgroup scheme; φ isogeny ⇒ ψφ = [deg φ] for some ψ; isogeny classes over 𝔽_q ↔ characteristic polynomials of Frobenius (Tate, Honda).
as-functor: Class of morphisms closed under composition and duality; exactly the homomorphisms that become invertible in the category with Hom⊗ℚ.
why: finite field (classification): truth
origin: native
compute: Kernel through lattice quotients over ℂ.
engines: none
formal: new (lean-categories LeanCategories/AlgebraicGeometry/IsogenyData.lean defines isogenies of affine algebraic groups only)
needs: abelian-varieties.hom-group
test: E → E/⟨P⟩. not: isogenous implies isomorphic.
from: cat:schemes:AbelianVarieties.Homsets

### abelian-varieties.complex-torus
kind: constructor
statement: For L ⊂ V a full lattice in a ℂ-vector space of dimension g: T = V/L, compact complex Lie group; also V = L⊗ℝ with complex structure J, equivalently a ℤ-Hodge structure of type {(−1,0),(0,−1)} on L; Hom(T,T') = {ℂ-linear f: f(L) ⊂ L'}. Distinct from the torsion module (L⊗K)/L.
as-functor: Equivalence: full lattices in ℂ-vector spaces ≅ complex tori ≅ connected compact complex Lie groups.
why: full lattice: truth, compactness
origin: native
compute: Period matrix g×2g.
engines: none
formal: mathlib IsZLattice
needs: hodge-structures.pure 057.free-module complex-manifolds.quotient
test: ℂ/ℤ[i]. not: T is determined by L as an abstract group.
from:  ; spec 003 FR-023 complex torus V_ℂ/L

### abelian-varieties.torus-comparison
kind: cell
statement: For A over ℂ: A(ℂ) ≅ Lie(A)/H_1(A(ℂ),ℤ), natural in A; H_1 of the torus V/L is L.
as-functor: Fully faithful functor AbVar_ℂ → complex tori with invertible comparison; image = polarizable tori.
why: polarizable: truth, a general torus with g ≥ 2 has no nonconstant meromorphic function
origin: native
compute: Period matrices.
engines: Sage: ModularAbelianVariety_abstract.lattice (https://doc.sagemath.org/html/en/reference/modabvar/sage/modular/abvar/abvar.html)
formal: new (lean-categories LeanCategories/Lattices/Valued/ComplexTorus.lean has the torus V/L as a complex Lie group)
needs: abelian-varieties.complex-torus abelian-varieties.polarization algebraic-varieties.analytification
test: g = 1: every torus is algebraic. not: g = 2: every torus is.
from:  ; spec 003 complex torus

### abelian-varieties.dual
kind: universal
statement: A^∨ = Pic⁰_{A/k} with Poincaré bundle P on A×A^∨, representing algebraically trivial line bundles rigidified at 0; A → A^∨∨ isomorphism; φ^∨; over ℂ: dual torus V̄^*/L^*.
as-functor: Exact contravariant involution on AbVar_k.
why: none
origin: native
compute: Dual lattice.
engines: Sage: ModularAbelianVariety_abstract.dual (https://doc.sagemath.org/html/en/reference/modabvar/sage/modular/abvar/abvar.html)
formal: new (representability input)
needs: abelian-varieties.abelian-variety divisors-line-bundles.line-bundle
test: E^∨ ≅ E. not: A ≅ A^∨ for all A.
from:  ; spec 007 Picard

### abelian-varieties.polarization
kind: method
statement: λ: A → A^∨ isogeny, over k̄ of the form φ_L(x) = t_x^*L⊗L^{−1}, L ample; degree d², principal if isomorphism; over ℂ: E: L×L → ℤ alternating, E(Jx,Jy) = E(x,y), E(x,Jx) > 0 for x ≠ 0; type (d_1 | … | d_g).
as-functor: Category of polarized abelian varieties with isometries; forget to AbVar.
why: ample: truth, on E×E the bundle p_1^*M⊗p_2^*M^{−1}, M ample on E, gives an isogeny φ_L that is no polarization, and degenerate L give infinite kernels
origin: native
compute: Smith form of E.
engines: none
formal: lean-categories LeanCategories/Lattices/Valued/ComplexStructure.lean (IsRiemannForm, the form E over ℂ); new λ: A → A^∨ over a field and the type
needs: abelian-varieties.dual symplectic-modules.form
test: Jacobians: principal. not: every abelian variety has a principal polarization.
from:  ; spec 003 polarization

### abelian-varieties.siegel-moduli
kind: functor
statement: Principally polarized complex abelian varieties of dimension g up to isomorphism ↔ Sp_{2g}(ℤ)\ℌ_g, τ ↦ ℂ^g/(ℤ^g+τℤ^g); (A,λ) with chosen symplectic basis ↔ ℌ_g; theta functions θ(z,τ).
as-functor: Equivalence of [ℌ_g/Sp_{2g}(ℤ)] with the groupoid of such pairs.
why: none
origin: native
compute: Siegel reduction (g ≤ 2 fundamental domain).
engines: none
formal: mathlib UpperHalfPlane, jacobiTheta₂ (both only for g = 1); new the Siegel upper half space and the equivalence
needs: abelian-varieties.polarization symplectic-modules.symplectic-basis
test: g = 1: SL_2(ℤ)\ℌ. not: the action of Sp_{2g}(ℤ) is free.
from:  ; spec 008 period domains

### abelian-varieties.torsion-and-tate
kind: method
statement: A[n], T_ℓA = lim A[ℓ^m] ≅ ℤ_ℓ^{2g} (ℓ ≠ char), Weil pairing A[n]×A^∨[n] → μ_n perfect; finite subgroups, intersections of abelian subvarieties, torsion over number fields finite; bounds by reduction.
as-functor: T_ℓ: AbVar → ℤ_ℓ-representations of G_k, faithful on Hom⊗ℤ_ℓ.
why: ℓ ≠ char k: truth of the rank 2g; number field: truth of finiteness
origin: native
compute: Lattice quotients (1/n)L/L.
engines: Sage: FiniteSubgroup, TorsionPoint, QQbarTorsionSubgroup (https://doc.sagemath.org/html/en/reference/modabvar/sage/modular/abvar/abvar.html)
formal: new (lean-categories LeanCategories/AlgebraicGeometry/SerreEllAdicHomologyData.lean specifies a candidate Tate module of a Jacobian; the file does not compile with the pinned Mathlib)
needs: abelian-varieties.abelian-variety abelian-varieties.dual
test: |A[2]| = 16 for a surface, char ≠ 2. not: T_p has rank 2g in characteristic p.
from: cap:modabvar.modular-abelian-varieties

### abelian-varieties.modular-abelian-variety
kind: constructor
statement: Abelian subvarieties and quotients of J_0(N), J_1(N), J_H(N) over ℚ; newform f ↦ A_f of dimension [K_f:ℚ]; degeneracy maps, Hecke operators as endomorphisms, cuspidal and rational torsion subgroups, conductor N^{dim} for new A_f; sums, intersections, complements, quotients.
as-functor: Full subcategory of AbVar_ℚ up to isogeny generated by A_f; Hecke algebra acts by endomorphisms.
why: over ℚ: truth of the decomposition by newforms
origin: native
compute: Integral modular symbols and Hecke matrices.
engines: Sage: J0, J1, ModularAbelianVariety_abstract.newform_label, ModularAbelianVariety_abstract.degeneracy_map, ModularAbelianVariety_abstract.cuspidal_subgroup (https://doc.sagemath.org/html/en/reference/modabvar/sage/modular/abvar/all.html)
formal: new (modular Jacobians)
needs: abelian-varieties.hom-group abelian-varieties.torsion-and-tate algebraic-curves.jacobian
test: J_0(23): dimension 2, simple. not: every abelian variety over ℚ is modular.
from: cap:modabvar.modular-abelian-varieties cat:modular_abelian_varieties:ModularAbelianVarieties

### abelian-varieties.modular-homology
kind: method
statement: H_1(A,ℤ) with its action of End(A) and Hecke algebra; Hom(A,B) as the saturated subgroup of Hom(H_1(A),H_1(B)) commuting with Hecke or periods; Hom as finitely generated group, End as order; kernels, cokernels, images of morphisms.
as-functor: H_1: covariant faithful functor to finite free ℤ-modules.
why: finitely generated: truth, Hom(A,B) is torsion free of rank ≤ 4 dim A dim B over any field
origin: native
compute: Integer matrices; saturation.
engines: Sage: Homspace, EndomorphismSubring, Homology_abvar, Morphism_abstract (https://doc.sagemath.org/html/en/reference/modabvar/sage/modular/abvar/homspace.html)
formal: new (H_1 of the torus)
needs: abelian-varieties.modular-abelian-variety 025.hom-module
test: End(J_0(23)) ⊗ℚ = ℚ(√5). not: every endomorphism of H_1 is induced from A.
from: cap:modabvar.homology-and-homspaces cat:modular_abelian_varieties:ModularAbelianVarieties.Homsets

### abelian-varieties.modular-l-series
kind: method
statement: L(A_f,s) = ∏_σL(f^σ,s); rational part of L(A,1)/Ω_A; vanishing test at 1 by winding element; p-adic L-series; |A(𝔽_p)| and Frobenius polynomial for p ∤ N.
as-functor: Isogeny invariants.
why: over ℚ: truth, analytic continuation comes from newforms
origin: native
compute: Lattice index of winding submodule.
engines: Sage: Lseries_complex, Lseries_padic, ModularAbelianVariety_abstract.frobenius_polynomial (https://doc.sagemath.org/html/en/reference/modabvar/sage/modular/abvar/lseries.html)
formal: new (algebraic L-ratio)
needs: abelian-varieties.modular-abelian-variety
test: J_0(11): L-ratio 1/5. not: L(A,1) ≠ 0 for 37a.
from: cap:modabvar.modular-abelian-variety-lseries

### abelian-varieties.mordell-weil
kind: theorem
statement: k a number field, more generally a field finitely generated over its prime field: A(k) is a finitely generated abelian group (Mordell–Weil, Néron, Lang–Néron). For k a number field and L ample symmetric the canonical height ĥ_L: A(k) → ℝ is quadratic, zero exactly on torsion, positive definite on A(k)⊗ℝ.
as-functor: A ↦ A(k): AbVar_k → finitely generated abelian groups, additive; the rank is an isogeny invariant.
why: k finitely generated: truth, A(ℚ̄) has infinite rank and A(ℂ) is uncountable; symmetric: otherwise ĥ_L has a linear term
origin: native
compute: Torsion by reduction at good primes; upper rank bound by Selmer groups; generators by descent if some Ш(A/k)[p^∞] is finite, no unconditional algorithm known.
engines: none
formal: mathlib AddCommGroup.fg_of_descent (the descent step), WeierstrassCurve.Affine.finite_torsion (elliptic curves); new the theorem and the canonical height
needs: abelian-varieties.isogeny abelian-varieties.torsion-and-tate abelian-varieties.polarization 058.finitely-generated
test: J_0(23)(ℚ) ≅ ℤ/11, rank 0. not: A(k) is finite for every abelian variety of dimension ≥ 2 over ℚ.
from: none ; Mordell–Weil theorem in all dimensions
