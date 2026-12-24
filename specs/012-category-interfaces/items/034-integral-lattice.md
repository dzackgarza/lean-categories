# 034-integral-lattice: Integral lattices over a domain
objects: pairs (L,b) with R an integral domain, 2 ≠ 0 in R, K = Frac(R), L a finitely generated projective R-module and b: L × L → R symmetric bilinear with b_K on L_K = K ⊗_R L nondegenerate; no basis, sign or positivity is part of the object
morphisms: R-linear maps f with b'(fx,fy) = b(x,y); they are automatically injective
kind: existence
paired-with: based-lattices (chosen basis); functor based-lattices.forget-basis
equality: of elements as in 025; of morphisms as maps; of sublattices as submodules; isomorphism is isometry (034.isometric); the first three are decidable over a ring with effective ideal arithmetic, isometry over ℤ and orders in number fields
forgets-to: 034.forget-form 034.rational-space 034.to-rational-lattices 034.to-even-quadratic
parallel-routes: rational space through 032.base-change against through rational-lattices.ambient: cell 034.rational-space-comparison (canonical K⊗L ≅ KL); K ⊗ metric dual against dual of K ⊗ L: cell rational-lattices.dual-localization


### 034.lattice
kind: constructor
statement: From a finitely generated projective R-module L and a symmetric bilinear b: L×L → R whose adjoint λ_b: L → Hom_R(L,R) is injective, the lattice (L,b). Injectivity of λ_b is equivalent to nondegeneracy of b_K.
as-functor: Full subcategory of BilinModule(R,R); an isomorphism of modules transports b, so the construction is functorial on Core.
why: finitely generated: truth, on ℤ^(ℕ) with the dot form L^#/L is not finite and L → L^** differs; projective: truth, 034.metric-dual needs L = L^##, which fails for non-reflexive L
origin: native
compute: Projective module given by an idempotent matrix or pseudo-basis; symmetry and det ≠ 0 checked on generators.
engines: Sage: IntegralLattice (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: integer_lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: LatticeWithGram (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.FractionFieldPerfectFiniteProjectiveLatticeCat
needs: 032.form 032.symmetric 032.radicals
test: (ℤ, 2xy) is a lattice. not: (ℤ², diag(1,0)) is one.
from: api:034-A01 leaf:034-r01 m:forms:IntegralLattice m:forms:FreeQuadraticModule_integer_symmetric ; spec 003 FR-003

### 034.forget-form
kind: functor
statement: FF: IntegralLattice(R) → BilinModule(R,R), (L,b) ↦ (L,b); fully faithful.
as-functor: Full subcategory inclusion; composing with 032.fixed-value gives integralForm: IntegralLattice(R) → BilWForm(R), (L,b) ↦ (L,R,b).
why: none
origin: native
compute: Identity on data.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.integralLatticeForget (to modules), LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat ; new for full faithfulness
needs: 034.lattice 032.fixed-value
test: FF(E8) has carrier ℤ^8. not: FF is essentially surjective onto symmetric forms.
from: api:034-A01 leaf:034-r01 api:031-A06 leaf:031-r06 ; spec 003 FR-001

### 034.injective
kind: theorem
statement: Every form map f: (L,b) → (M,c) between integral lattices is injective, and rk L ≤ rk M. An endomorphism f satisfies d(L) = det(f)² d(L) with d(L) ≠ 0, so det(f)² = 1 and f is an automorphism.
as-functor: Every morphism of the category is a monomorphism.
why: none
origin: native
compute: Nothing to compute; the kernel is contained in the radical.
engines: none
formal: new (kernel lies in the radical, 032.hom)
needs: 034.forget-form 032.radicals
test: Every form map ⟨2⟩ → ⟨2⟩ over ℤ is ±1. not: over ℤ every injective form map is an isometry onto its target: ⟨4⟩ → ⟨1⟩.
from:  ; category structure

### 034.rank
kind: method
statement: rk L = dim_K L_K ∈ ℕ, also the rank of L at every prime (L has constant rank, R being a domain). rk(L⊥M) = rk L + rk M.
as-functor: Functor Core(IntegralLattice(R)) → discrete category ℕ, monoidal for ⊥; it equals 031.carrier followed by the rank functor of finitely generated projective modules.
why: none
origin: derived 034.forget-form 032.forget 058.finitely-generated
compute: Rank of the idempotent or number of basis vectors.
engines: Magma: Rank (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: rank (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: mathlib Module.finrank, Module.finrank_baseChange (rk L=dim_K L_K for free L), Module.finrank_prod (additivity, free modules), Module.rankAtStalk, Module.isLocallyConstant_rankAtStalk (constant rank over a domain)
needs: 034.forget-form
test: rk E8 = 8. not: isometric K-spaces force equal discriminant groups.
from: api:034-A02 leaf:034-r02 api:034-A03 leaf:034-r03 m:forms:dim

### 034.underlying-cardinality
kind: method
statement: |U(L)| for L ≠ 0 equals |R| when R is infinite, since R embeds in L and L is a quotient of R^n. For R = ℤ the set is countable and an enumeration of ℤ and a basis give one of L.
as-functor: Composite IntegralLattice(R) → Mod_R → Sets → Cardinals.
why: R = ℤ (second sentence only): countability of ℤ; the cardinality statement holds for every infinite R
origin: derived 025.forget-to-sets 002.cardinality
compute: Transport only; no lattice algorithm.
engines: none
formal: mathlib Cardinal.mk, Cardinal.mk_finsupp_lift_of_infinite (free modules) ; new for |U(L)|=|R| of a projective lattice and the enumeration
needs: 034.forget-form 025.forget-to-sets 002.cardinality
test: |E8| = ℵ_0. not: E8 has a canonical enumeration independent of a basis.
from: api:034-A02 leaf:034-r02

### 034.rational-space
kind: functor
statement: L ↦ (V,b_K) = (K⊗_R L, b_K), a nondegenerate symmetric bilinear space over K of dimension rk L, with the injective R-map L → V.
as-functor: IntegralLattice(R) → nondegenerate forms over K, the restriction of 032.base-change to q: R → K.
why: none
origin: derived 034.forget-form 032.base-change
compute: Same Gram matrix over K.
engines: Hecke: rational_span (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.baseChangeIntegral, LeanCategories.Lattices.Valued.baseChangeIntegralCarrierEquiv ; new for nondegeneracy over the fraction field
needs: 034.forget-form 032.base-change
test: A1 ⊗ ℚ = ⟨2⟩. not: L ↦ V is injective on isometry classes: ⟨1⟩ and ⟨4⟩ over ℤ.
from: m:forms:ambient_vector_space ; spec 003 FR-001

### 034.rational-space-comparison
kind: cell
statement: The canonical isometry from K⊗_R L to the ambient space of L regarded in rational-lattices, r⊗x ↦ rx.
as-functor: Invertible natural transformation between the two functors to quadratic spaces over K.
why: none
origin: native
compute: Identity on coordinates.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.rationalization (the functor) ; new for the comparison
needs: 034.rational-space 034.to-rational-lattices rational-lattices.ambient
test: At A1 it is the identity of ⟨2⟩ over ℚ. not: it is an isometry L → V.
from:  ; spec 003 FR-001

### 034.to-rational-lattices
kind: functor
statement: L ↦ (L ⊂ V, b_K), an R-lattice with values in K; fully faithful with image the lattices of scale contained in R.
as-functor: IntegralLattice(R) → rational-lattices.
why: none
origin: native
compute: Identity on data.
engines: Magma: IsIntegral (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.rationalization ; new for full faithfulness and the image
needs: 034.rational-space rational-lattices.lattice rational-lattices.integral
test: The image of A2 has scale ℤ. not: its essential image contains A2^#.
from: m:forms:has_integral_Gram_matrix ; spec 003 FR-002

### 034.norm
kind: method
statement: N_L: U(L) → U(R), N_L(x) = b(x,x); N(rx) = r²N(x), N(x+y) − N(x) − N(y) = 2b(x,y), so N determines b as 2 ≠ 0 in the domain R.
as-functor: Natural transformation of set-valued functors on IntegralLattice(R); element-valued via points x: 1 → U(L).
why: none
origin: native
compute: Bilinear evaluation.
engines: Magma: Norm (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: mathlib LinearMap.BilinMap.toQuadraticMap
needs: 034.lattice 031.pairing
test: In A2 the norm of e_1+e_2 is 2. not: N is additive.
from: api:034-A02 leaf:034-r02

### 034.even
kind: decision
statement: L is even iff N_L(L) ⊆ 2R, equivalently b(x,x) ∈ 2R for x in a generating set; else odd. If 2 is a unit every lattice is even.
as-functor: Full subcategory EvenLattice(R); parity is a functor from Core to {even, odd} with even as unit for ⊥.
why: none
origin: native
compute: Diagonal of a Gram matrix.
engines: Sage: GenusSymbol_global_ring.is_even, QuadraticForm.is_odd (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/genera/genus.html); Hecke: iseven (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: IsEven (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.IsEven, LeanCategories.Lattices.Valued.isEven_of_basis
needs: 034.norm
test: A2 is even and ⟨1⟩ is odd. not: a ℤ-lattice whose Gram matrix has even diagonal can take an odd norm.
from: m:forms:is_even m:forms:is_odd m:forms:parity

### 034.to-even-quadratic
kind: functor
statement: On even lattices q(x) = ½ b(x,x) ∈ R is the unique quadratic form with polar form b; EvenLattice(R) → QuadraticModules(R,R) is an isomorphism onto nondegenerate quadratic modules on finitely generated projective modules.
as-functor: Isomorphism of categories, identity on maps; inverse q ↦ polar form.
why: even: truth, ⟨1⟩ over ℤ would give q(1) = ½
origin: native
compute: Halve the diagonal.
engines: Sage: FreeQuadraticModule_integer_symmetric.quadratic_form (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html)
formal: lean-categories LeanCategories.Lattices.Valued.EvenLatticeCat ; mathlib QuadraticMap.associated (when 2 is invertible) ; new for the isomorphism of categories
needs: 034.even quadratic-modules.polar
test: A2 ↦ x² − xy + y². not: ⟨1⟩ ↦ x² with polar form ⟨1⟩.
from: m:forms:quadratic_form

### 034.even-sublattice
kind: universal
statement: L_ev = {x ∈ L : N(x) ∈ 2R}. For R = ℤ it is a sublattice, the kernel of the linear map x ↦ N(x) mod 2, of index 1 or 2, and the largest even sublattice.
as-functor: Right adjoint of the inclusion EvenLattice(ℤ) → IntegralLattice(ℤ): every form map from an even lattice to L lands in L_ev.
why: R = ℤ: truth, x ↦ N(x) mod 2R is only semilinear for the Frobenius of R/2R, and its zero set is an R-submodule, but the linear description needs r² = r in R/2R
origin: native
compute: Kernel of a map to ℤ/2.
engines: Hecke: even_sublattice (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/ZLattices.jl); Magma: EvenSublattice (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (kernel of the parity character)
needs: 034.even 025.kernel
test: The even sublattice of ⟨1⟩^{⊥n} is D_n. not: L_ev of an odd unimodular lattice is unimodular (determinant 4).
from:  ; Magma Lattices, even sublattice

### 034.characteristic-vector
kind: method
statement: For every ℤ-lattice L there is w ∈ L with b(w,x) ≡ N(x) mod 2 for all x, because the diagonal of a symmetric matrix over 𝔽_2 lies in its column space. If det L is odd w is unique mod 2L. If L is unimodular of signature (s,t), N(w) ≡ s−t mod 8.
as-functor: For det L odd the coset w+2L is a point of L/2L natural for isometries.
why: unimodular (last claim): truth, for ⟨3⟩ w = 1 has N(w) = 3 ≢ 1 mod 8; det odd: truth, for ⟨2⟩ both 0 and 1 are characteristic
origin: native
compute: Solve a linear system over 𝔽_2.
engines: none
formal: new (solvability of Gw = diag G over 𝔽_2)
needs: 034.even 034.unimodular 032.riesz-element
test: For ⟨1⟩^{⊥8}, w = (1,…,1), N(w) = 8 ≡ 8. not: 0 is characteristic for ⟨1⟩.
from:  ; van der Blij lemma

### 034.metric-dual
kind: universal
statement: L^# = {x ∈ V : b_K(x,L) ⊆ R}, a finitely generated projective R-submodule of V containing L, with values of b_K in K. x ↦ b_K(x,−) is an isomorphism L^# ≅ Hom_R(L,R), and L^## = L.
as-functor: Contravariant on finite-index inclusions in fixed V; on Core covariant: L ↦ (L^#,b_K) ∈ rational-lattices.
why: none for the definition; finite projectivity comes from 034.lattice and gives L^## = L: truth, for non-reflexive modules L^## is larger
origin: native
compute: Inverse Gram matrix: dual basis G⁻¹.
engines: Sage: FreeQuadraticModule_integer_symmetric.dual_lattice (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: dual (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: Dual, DualBasisLattice (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.metricDual
needs: 034.rational-space 032.riesz-element
test: A1^# = ½A1 and N = ½ at the generator. not: (L ⊥ M)^# contains elements outside L^# ⊥ M^#.
from: api:034-A04 leaf:034-r04 api:034-A05 leaf:034-r05 api:031-A07 leaf:031-r07 m:forms:dual_lattice ; spec 003 FR-005

### 034.dual-comparison
kind: comparison
statement: The map x ↦ b_K(x,−): L^# → L^* is an isomorphism carrying the inclusion L → L^# to λ_b: L → L^*. Hence L^#/L ≅ coker λ_b = Def(L).
as-functor: Natural isomorphism on Core(IntegralLattice(R)) between metric dual and module dual.
why: none
origin: native
compute: Matrix G on coordinates.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.metricDualToValueDual, LeanCategories.Lattices.Valued.rieszToMetricDual_metricDualToValueDual, LeanCategories.Lattices.Valued.discriminantCarrierEquivDefect
needs: 034.metric-dual 031.left-defect
test: For ⟨n⟩ both quotients are ℤ/n. not: the comparison is an isometry for the dot form on L^*.
from: api:034-A05 leaf:034-r05 ; spec 003 FR-005 adjoint defect comparison

### 034.discriminant-group
kind: universal
statement: A_L = L^#/L, a finitely generated torsion R-module, with projection L^# → A_L; for R = ℤ finite of order |det G|. A_{L⊥M} ≅ A_L ⊕ A_M.
as-functor: Functor Core(IntegralLattice(R)) → torsion R-modules; an isometry g acts by g_K on L^#.
why: R = ℤ (finiteness): truth, over k[t] with k infinite A_L is an infinite k-vector space
origin: native
compute: Smith form of G; over Dedekind domains of the relation module.
engines: Sage: FreeQuadraticModule_integer_symmetric.discriminant_group (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: discriminant_group (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Magma: DualQuotient (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.discriminantGroup, LeanCategories.Lattices.Valued.natCard_defect_eq_natAbs_determinant ; new for additivity
needs: 034.metric-dual 025.quotient
test: A_{A2} ≅ ℤ/3, A_{D4} ≅ (ℤ/2)². not: A_L determines rk L.
from: api:034-A05 leaf:034-r05 m:forms:discriminant_group ; spec 003 FR-005

### 034.discriminant-bilinear-form
kind: functor
statement: b_A: A_L × A_L → K/R, ([x],[y]) ↦ b_K(x,y) + R, a perfect symmetric pairing in the torsion sense: A_L ≅ Hom_R(A_L,K/R).
as-functor: Functor disc_b: Core(IntegralLattice(R)) → Core(torsion bilinear modules with values K/R), monoidal for ⊥.
why: none
origin: native
compute: G⁻¹ modulo R on generators of A_L.
engines: Magma: DualQuotient (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: discriminant_group (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories.Lattices.Valued.discriminantBilinObject
needs: 034.discriminant-group finite-quadratic-modules.bilinear
test: For ⟨n⟩ over ℤ, b_A(1/n,1/n) = 1/n. not: b_A is defined with values in K.
from: api:034-A05 leaf:034-r05 api:031-A07 leaf:031-r07 ; spec 003 FR-005

### 034.discriminant-quadratic-form
kind: functor
statement: For even L, q_A: A_L → K/2R, [x] ↦ b_K(x,x) + 2R; then q_A(x+y) − q_A(x) − q_A(y) = 2 b_A(x,y) in K/2R. In the convention of ½N it takes values in K/R.
as-functor: Functor disc_q: Core(EvenLattice(R)) → Core(torsion quadratic modules), monoidal for ⊥; its polar form is disc_b.
why: even: truth, for ⟨1⟩ ⊥ ⟨1⟩ the shift x ↦ x + l changes b(x,x) by the odd number 1
origin: native
compute: Diagonal of G⁻¹ modulo 2R on generators.
engines: Sage: FreeQuadraticModule_integer_symmetric.discriminant_group (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: discriminant_group (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories.Lattices.Valued.discriminantQuadraticMap, LeanCategories.Lattices.Valued.evenDiscriminantQuadraticFormModule
needs: 034.discriminant-bilinear-form 034.even finite-quadratic-modules.quadratic
test: A1: q_A(generator) = ½ mod 2; E7: 3/2 mod 2. not: A1 and E7 have isometric q_A, though A1^# /A1 ≅ E7^#/E7.
from: api:034-A05 leaf:034-r05 ; spec 003 FR-005

### 034.discriminant-form-arrows
kind: map
statement: In BilWForm(R) the arrows (L,R,b) → (L^#,K,b_K) → (A_L,K/R,b_A), with carrier maps inclusion and projection and value maps R ⊂ K → K/R. The composite is (0,0) and the second is the cokernel of the first.
as-functor: Natural transformations of functors Core(IntegralLattice(R)) → BilWForm(R).
why: none
origin: native
compute: Assembly.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.discriminantSymBilWFormProjection, LeanCategories.Lattices.Valued.discriminantSymBilWFormIsCokernel
needs: 034.discriminant-bilinear-form 031.cokernel
test: For ⟨2⟩ the last object is (ℤ/2, ℚ/ℤ, ½xy). not: the value map of the second arrow is injective.
from: api:034-A04 leaf:034-r04 api:031-A07 leaf:031-r07 api:031-A09 leaf:031-r09

### 034.determinant
kind: method
statement: d(L) = (Λ^n L, Λ^n b), whose value ideal 𝔡(L) = Λ^n b((Λ^nL)²) ⊆ R is the discriminant ideal; it equals the Fitting ideal of A_L. For L free, det G ∈ (R∖0)/(R^×)². For R = ℤ, |A_L| = |det G|.
as-functor: Monoid functor Core(IntegralLattice(R)) → rank-one forms with ⊗.
why: none
origin: derived 034.forget-form 032.determinant-line
compute: Determinant of G.
engines: Sage: FreeQuadraticModule_generic.determinant, FreeQuadraticModule_generic.discriminant (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module.html); Hecke: det (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: Determinant (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.determinant, LeanCategories.Lattices.Valued.determinantIdeal (with a basis), LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.determinantAdjoint, LeanCategories.Lattices.Valued.natCard_defect_eq_natAbs_determinant ; new for the comparison with the Fitting ideal
needs: 032.determinant-line 034.discriminant-group
test: det E8 = 1, det A_n = n+1, det D_n = 4. not: d(L⊥M) = d(L)+d(M).
from: m:based:discriminant m:based:volume m:forms:disc m:forms:det m:forms:Gram_det ; spec 003 FR-010 discriminant ideal, Fitting ideal

### 034.unimodular
kind: decision
statement: L is unimodular iff λ_b is an isomorphism iff L^# = L iff A_L = 0 iff 𝔡(L) = R.
as-functor: Full subcategory closed under ⊥, ⊗ and base change R → S of domains.
why: none
origin: native
compute: det G is a unit.
engines: Hecke: is_unimodular (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/ZGenus.jl)
formal: lean-categories LeanCategories.Lattices.Valued.IsUnimodular, LeanCategories.Lattices.Valued.isUnimodular_iff_toMetricDual_surjective ; new for the criterion by the discriminant ideal
needs: 034.metric-dual 034.determinant 031.perfect
test: E8 and U are unimodular. not: A2 is unimodular.
from: m:forms:is_adjoint ; spec 003 FR-005

### 034.elementary
kind: decision
statement: For an ideal I, L is I-elementary iff I L^# ⊆ L, equivalently I annihilates A_L. For R = ℤ and I = (p) A_L ≅ (ℤ/p)^a. For p = 2 and L even the invariants are (r,a,δ), with δ = 0 iff q_A takes values in ℤ/2ℤ.
as-functor: Full subcategory stable under ⊥ and duality twisted by I.
why: none
origin: native
compute: Exponent of A_L from the Smith form.
engines: Hecke: is_elementary, is_primary (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories/Lattices/Valued/Elementary.lean (the predicates I-elementary and p-elementary as annihilation of A_L, and the residue rank a) ; new for the equivalence with I L^# ⊆ L, A_L ≅ (ℤ/p)^a and the invariant δ
needs: 034.discriminant-quadratic-form
test: E8(2) has (r,a,δ) = (8,8,0); A1 has (1,1,1). not: A2 is 2-elementary.
from:  ; spec 003 FR-023 I-elementary, (r,a,δ)

### 034.level
kind: method
statement: For an even ℤ-lattice, or R a PID, the level N is a generator of {r ∈ R : r q_A = 0 in K/2R}, the least N > 0 with N G⁻¹ even integral. Then A_L is killed by N, det L divides N^{rk L}.
as-functor: Isometry invariant Core(EvenLattice(ℤ)) → (ℕ_{>0}, divisibility), ⊥ ↦ lcm.
why: PID: an ideal is defined over any R; the generator needs principality
origin: native
compute: lcm of denominators of the entries of G⁻¹ and halves of the diagonal.
engines: Sage: TernaryQF.level (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/ternary_qf.html); Magma: Level (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.levelIdeal, LeanCategories.Lattices.Valued.level (even ℤ-lattices) ; new for R a PID, the characterization by N G⁻¹ even, and det L | N^{rk L}
needs: 034.discriminant-quadratic-form
test: level A1 = 4, level A2 = 3, level E8 = 1. not: the level equals the exponent of A_L: A1 has exponent 2.
from: m:forms:level m:forms:level__Tornaria m:forms:level_ideal

### 034.orthogonal-sum
kind: functor
statement: L ⊥ M with block form, injections L → L⊥M ← M; rank, signature, A_L, q_A are additive and d multiplicative. Unit: 0.
as-functor: Symmetric monoidal structure on IntegralLattice(R); restriction of 032.orthogonal-sum.
why: none
origin: derived 034.forget-form 032.orthogonal-sum
compute: Block matrix.
engines: Sage: IntegralLatticeDirectSum (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Magma: DirectSum (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: direct_sum (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories.Lattices.Valued.orthogonalSum, LeanCategories.Lattices.Valued.finiteProjectiveOrthogonalSum ; new for the additivity of the invariants
needs: 034.forget-form 032.orthogonal-sum
test: U ⊥ U has signature (2,2). not: cancellation L⊥N ≅ M⊥N ⇒ L ≅ M: E8⊥⟨1⟩⊥⟨−1⟩ ≅ ⟨1⟩^{⊥8}⊥⟨1⟩⊥⟨−1⟩ over ℤ.
from: api:034-A06 leaf:034-r06 m:forms:IntegralLatticeDirectSum m:forms:direct_sum

### 034.orthogonal-decomposition
kind: universal
statement: A definite ℤ-lattice has a unique decomposition L = L_1 ⊥ … ⊥ L_k into indecomposable sublattices, unique as a set of submodules (Eichler–Kneser).
as-functor: Functor Core(definite ℤ-lattices) → finite sets with lattice labels; Aut(L) permutes the L_i.
why: definite: truth, the indefinite lattice E8⊥⟨1⟩⊥⟨−1⟩ ≅ ⟨1⟩^{⊥9}⊥⟨−1⟩ has two different decompositions
origin: native
compute: Short vectors up to the largest basis norm, connected components of non-orthogonality among indecomposable vectors.
engines: Magma: OrthogonalDecomposition (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: irreducible_components (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: new (components of the graph of indecomposable vectors)
needs: 034.orthogonal-sum definite-lattices.short-vectors
test: A1⊥A1⊥A2 has 3 components. not: D4 decomposes.
from:  ; Kneser 1954

### 034.scaling
kind: functor
statement: For r ∈ R∖0, L(r) = (L, r b), identity on maps. L(r)^# = r⁻¹L^# in V(r), |A_{L(r)}| = r^n|A_L| for R = ℤ, r > 0; L(−1) reverses the signature. O(L(r)) = O(L).
as-functor: Endofunctor of IntegralLattice(R), L(rs) = L(r)(s), an action of the monoid R∖0.
why: none
origin: derived 032.scaling 034.forget-form
compute: Multiply G.
engines: Hecke: rescale (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Sage: FreeQuadraticModule_integer_symmetric.twist (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html)
formal: lean-categories LeanCategories.Lattices.Valued.scaleLattice, LeanCategories.Lattices.Valued.gramMatrix_scaleLattice ; new for the dual, the discriminant group and the isometry group
needs: 032.scaling 034.orthogonal-group
test: A1 = ⟨1⟩(2). not: A_{L(r)} ≅ A_L ⊗ R/r: for ⟨2⟩(2) it is ℤ/4.
from: api:034-A06 leaf:034-r06 m:forms:twist ; spec 003 FR-032

### 034.rank-one
kind: constructor
statement: For a ∈ R∖0 the lattice ⟨a⟩ = (R, axy); more generally for an invertible module P with an injective map β: P⊗P → R the lattice (P,β). ⟨a⟩ ≅ ⟨a'⟩ iff a' = u²a, u ∈ R^×.
as-functor: Functor from pairs (P,β) with isomorphisms to IntegralLattice(R); ⊗ on both sides agree.
why: none
origin: native
compute: Immediate; comparison: squares of units.
engines: Sage: DiagonalQuadraticForm (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/all.html)
formal: mathlib QuadraticMap.weightedSumSquares (one variable) ; new for invertible modules and the isometry criterion
needs: 034.lattice
test: ⟨2⟩ ≅ ⟨2⟩ over ℤ by ±1. not: ⟨1⟩ ≅ ⟨−1⟩ over ℤ.
from: api:034-A06 leaf:034-r06

### 034.hyperbolic-plane
kind: constructor
statement: U = (R², [[0,1],[1,0]]), even unimodular of signature (1,1) for R ⊂ ℝ; U ≅ U(−1). An even unimodular rank-2 lattice over ℤ of signature (1,1) is ≅ U. Splitting: e ∈ L isotropic with b(e,L) = R splits off U or an odd unimodular plane [[0,1],[1,c]].
as-functor: Object H(R) of 032.hyperbolic with n-fold sums U^{⊥n} = H(R^n).
why: none
origin: derived 032.hyperbolic 034.forget-form
compute: Immediate.
engines: Hecke: hyperbolic_plane_lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.hyperbolicPlane, LeanCategories.Lattices.Valued.hyperbolicPlane_isEven, LeanCategories.Lattices.Valued.hyperbolicPlane_isUnimodular, LeanCategories.Lattices.Valued.hyperbolicPlane_integralSignature (over ℤ) ; new for a general ring, uniqueness and splitting
needs: 032.hyperbolic 034.orthogonal-sum
test: In U, N(e+f) = 2. not: U ≅ ⟨1⟩⊥⟨−1⟩ over ℤ.
from: api:034-A06 leaf:034-r06 ; spec 003 named lattice U, spec 008 hyperbolic plane

### 034.root-lattice
kind: constructor
statement: For a finite simply laced root system Φ of type A_n, D_n, E_6, E_7, E_8 the lattice ℤΦ with b(α,α) = 2 (positive definite). A_n = {x ∈ ℤ^{n+1}: Σx_i = 0}, D_n = {x ∈ ℤ^n : Σx_i even}. For other types the W-invariant form normalised with short roots of norm 2.
as-functor: Functor from Core(finite root systems) to Core(IntegralLattice(ℤ)). The negative definite convention is its composite with 034.scaling at −1.
why: finite root system: truth, an affine root system spans a lattice with degenerate form
origin: native
compute: Cartan matrix in simple roots.
engines: Hecke: root_lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Sage: IntegralLattice (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html)
formal: lean-categories LeanCategories.Lattices.Valued.dRootFiniteLattice, LeanCategories.Lattices.Valued.e6Lattice, LeanCategories.Lattices.Valued.e8Lattice, LeanCategories.Lattices.Integral.rootA ; new for the types that are not simply laced
needs: 034.lattice 034.scaling
test: E8 is even of determinant 1 with 240 vectors of norm 2. not: D3 ≇ A3.
from: api:034-A01 leaf:034-r01 api:034-A03 leaf:034-r03 api:034-A06 leaf:034-r06 ; spec 003 ADE, simply laced root lattices, E8

### 034.root-a-dual
kind: map
statement: For A_n over ℤ: A_n^#/A_n ≅ ℤ/(n+1), generated by the class of ω_1 with b_A(ω_1,ω_1) = n/(n+1), q_A(ω_1) = n/(n+1) mod 2. The named arrows rootA(n) → rootADual(n) → rootADiscriminant(n) in BilWForm(ℤ) are 034.discriminant-form-arrows at A_n.
as-functor: Values at one object of the functors 034.metric-dual, 034.discriminant-bilinear-form.
why: none
origin: derived 034.discriminant-form-arrows 034.root-lattice
compute: Inverse Cartan matrix.
engines: Hecke: root_lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Integral.rootA, LeanCategories.Lattices.Integral.rootADual, LeanCategories.Lattices.Integral.rootAToDual, CasCatalogue.rootADiscriminant (the objects and the first arrow) ; new for A_n^#/A_n ≅ ℤ/(n+1) and the values b_A, q_A on ω_1
needs: 034.discriminant-form-arrows 034.root-lattice
test: n = 1: ½; n = 2: q_A = 2/3 mod 2. not: A_{A_n} ≅ (ℤ/2)^n for n > 1.
from: api:031-A06 leaf:031-r06

### 034.even-unimodular
kind: constructor
statement: For s,t with s+t > 0 and s ≡ t mod 8 an even unimodular ℤ-lattice of signature (s,t) exists; for s,t ≥ 1 it is unique up to isometry, II_{s,t} ≅ U^{⊥min(s,t)} ⊥ E8(±1)^{⊥|s−t|/8}. K3 lattice: Λ_K3 = U^{⊥3} ⊥ E8(−1)^{⊥2}.
as-functor: Objects determined up to non-unique isometry; not a functor of (s,t).
why: s ≡ t mod 8: truth, Milgram's formula (finite-quadratic-modules.milgram) excludes others; indefinite (uniqueness): truth, E8² and D16⁺ in signature (16,0)
origin: native
compute: Block matrix.
engines: Hecke: k3_lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.k3Lattice, LeanCategories.Lattices.Valued.k3Lattice_isEven, LeanCategories.Lattices.Valued.k3Lattice_isUnimodular, LeanCategories.Lattices.Valued.k3Lattice_integralSignature (one example) ; new for existence and uniqueness
needs: 034.hyperbolic-plane 034.root-lattice 034.orthogonal-sum
test: Λ_K3 has signature (3,19) and determinant −1. not: an even unimodular lattice of signature (4,0) exists.
from:  ; spec 003 FR-028 named lattices, II_{s,t}, Λ_K3

### 034.odd-unimodular
kind: theorem
statement: An odd unimodular indefinite ℤ-lattice of signature (s,t) is isometric to I_{s,t} = ⟨1⟩^{⊥s} ⊥ ⟨−1⟩^{⊥t}.
as-functor: Classification of Core of indefinite odd unimodular ℤ-lattices by (s,t).
why: indefinite: truth, E8⊥⟨1⟩ ≇ I_{9,0}; unimodular and odd: truth, U is even
origin: native
compute: Isotropic vector search then splitting.
engines: none
formal: new (existence of an isotropic vector and induction on rank)
needs: 034.orthogonal-sum 034.rank-one 034.unimodular
test: U ⊥ ⟨1⟩ ≅ I_{2,1}. not: E8 ⊥ ⟨1⟩ ≅ I_{9,0}.
from:  ; Milnor's classification

### 034.primitive
kind: decision
statement: A form map i: L → M is primitive iff M/i(L) is torsion-free, equivalently i(L) = M ∩ K i(L), equivalently i(L) is a direct summand when R is a Dedekind domain. A vector x ≠ 0 is primitive iff Rx is so (for R a PID).
as-functor: Class of morphisms closed under composition; a presheaf condition on subobjects.
why: Dedekind (summand version): truth, over k[x,y] the quotient of R² by R(x,y) is torsion-free and not projective
origin: native
compute: Smith form of the matrix of i: all invariant factors units.
engines: Hecke: is_primitive (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: PureLattice (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.IsPrimitiveSubmodule, LeanCategories.Lattices.Valued.PrimitiveEmbedding, LeanCategories.Lattices.Valued.isPrimitiveSubmodule_iff_saturation_eq ; new for the direct summand over a Dedekind domain
needs: 050.saturation 034.injective
test: ℤ(1,1) → ℤ² is primitive. not: ℤ(2,0) → ℤ² is primitive.
from: api:034-A07 leaf:034-r07 m:forms:is_primitive m:forms:primitive ; spec 003 FR-012

### 034.orthogonal-complement
kind: universal
statement: For R Dedekind and i: L → M, L^⊥ = ker(M → L^*), a primitive sublattice, a lattice (nondegenerate, since L_K is), with L ⊥ L^⊥ → M injective of finite index over ℤ, rk L^⊥ = rk M − rk L.
as-functor: Functor from pairs (M, sublattice) with isometries to IntegralLattice(R).
why: R Dedekind for L^⊥ projective: truth, over k[x,y,z] the complement of (x,y,z) in ⟨1,1,1⟩ is the kernel of (x,y,z): R³ → R, which is not projective; R = ℤ for the index
origin: derived 034.forget-form 032.orthogonal-complement
compute: Integer kernel.
engines: Hecke: orthogonal_complement (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md); Sage: FreeQuadraticModule_integer_symmetric.orthogonal_complement (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html)
formal: mathlib LinearMap.BilinForm.orthogonal (the submodule) ; new for primitivity, finite index and the rank
needs: 032.orthogonal-complement 034.primitive
test: A1^⊥ in E8 is E7. not: L⊥L^⊥ = M for A1 ⊂ A2 (index 2, complement ⟨6⟩).
from: api:034-A07 leaf:034-r07 m:forms:orthogonal_complement ; spec 003 FR-012

### 034.primitive-glue
kind: comparison
statement: For R Dedekind, M unimodular and L ⊂ M primitive with T = L^⊥: M/(L⊥T) is the graph of an isomorphism γ: A_L → A_T with b_T(γx,γy) = −b_L(x,y), and q_T(γx) = −q_L(x) for M even.
as-functor: Equivalence of groupoids: primitive extensions of L,T to unimodular lattices and anti-isometries A_L → A_T.
why: R Dedekind: truth, otherwise T need not be projective (034.orthogonal-complement); unimodular: truth, for M = ⟨2⟩ ⊥ ⟨2⟩ and L = ⟨2⟩ the quotient M/(L⊥T) is 0 and A_L ≠ 0; primitive: truth, L = 2ℤ in ⟨1⟩ has T = 0 and A_L ≠ 0; even: q is defined for even lattices only
origin: native
compute: Projections of M^# = M to L^# and T^#.
engines: Hecke: primitive_extension (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.EvenDiscriminantAntiIsometry, LeanCategories.Lattices.Valued.EvenDiscriminantGluingData (the anti-isometry as data) ; new for its construction from a unimodular overlattice
needs: 034.orthogonal-complement 034.discriminant-quadratic-form 034.overlattice
test: E7 and A1 in E8: q_{E7} = 3/2 = −½ mod 2. not: E6 and A1⊥A1 are complements in E8.
from: api:034-A07 leaf:034-r07 ; spec 003 FR-013 gluing

### 034.overlattice
kind: universal
statement: For R Dedekind, overlattices L ⊆ M ⊆ L^# with M integral correspond to b_A-isotropic submodules H = M/L of A_L (b_A(H,H) = 0): M = L_H is the preimage. M^#/M ≅ H^⊥/H with induced form. If R = ℤ, d(L) = [M:L]² d(M).
as-functor: Isomorphism of posets, equivariant for O(L) → O(A_L); functorial on Core.
why: R Dedekind: truth, over k[x,y] the lattice U(x) with Gram matrix (0 x; x 0) has the integral overmodule x⁻¹(x,y)e ⊕ Rf, isotropic modulo L and not projective; R = ℤ for the index formula
origin: native
compute: Lift generators of H; Hermite form.
engines: Sage: FreeQuadraticModule_integer_symmetric.overlattice (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: overlattices (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/ZLattices.jl)
formal: lean-categories LeanCategories.Lattices.Valued.overlatticeFromIsotropicSubgroup, LeanCategories.Lattices.Valued.Overlattice.glue ; new for the dual of the overlattice and the index formula
needs: 034.discriminant-bilinear-form 025.pullback
test: D8 with a spinor class s, q(s) = 2: L_H = E8. not: every subgroup of A_L gives an integral overlattice: A1 with H = A_{A1}.
from: api:034-A08 leaf:034-r08 m:forms:overlattice m:forms:sublattice ; spec 003 FR-013

### 034.even-overlattice
kind: theorem
statement: For R Dedekind and even L, H ↦ L_H is a bijection from submodules H with q_A|_H = 0 to even overlattices, and q_{L_H} ≅ q_A on H^⊥/H.
as-functor: Isomorphism of posets natural on Core(EvenLattice(R)).
why: even: truth, for odd L q_A is not defined ; R Dedekind: truth, as in 034.overlattice
origin: native
compute: Enumerate isotropic subgroups of a finite quadratic module up to isometries.
engines: Sage: IntegralLatticeGluing (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: overlattices (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/ZLattices.jl)
formal: lean-categories LeanCategories.Lattices.Valued.evenDiscriminantIsotropicSubgroupEquivEvenOverlattice
needs: 034.overlattice 034.discriminant-quadratic-form finite-quadratic-modules.isotropic-submodules
test: D16 has the even overlattice D16⁺. not: D4 has a proper even overlattice (its nonzero classes have q = 1 mod 2).
from: api:034-A08 leaf:034-r08 m:forms:IntegralLatticeGluing ; spec 003 FR-013

### 034.glue
kind: universal
statement: For R Dedekind, lattices L_1,…,L_k and H ≤ ⊕A_{L_i} isotropic, the lattice (⊥L_i)_H with the inclusions L_i → (⊥L_i)_H; L_i is primitive in it iff H ∩ A_{L_i} = 0.
as-functor: Functor from (families, isotropic subgroup) with isometries to IntegralLattice(R).
why: R Dedekind: truth, as in 034.overlattice
origin: derived 034.orthogonal-sum 034.overlattice
compute: As 034.overlattice.
engines: Sage: IntegralLatticeGluing (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html)
formal: lean-categories LeanCategories.Lattices.Valued.overlatticeFromIsotropicSubgroup, LeanCategories.Lattices.Valued.finiteProjectiveIndexedOrthogonalSum ; new for primitivity of the summands
needs: 034.orthogonal-sum 034.overlattice
test: A2⊥E6 glued along ℤ/3 is E8. not: A2 ⊥ A2 can be glued along a diagonal ℤ/3 (there q = 2/3+2/3 = 4/3 ≠ 0 mod 2).
from: m:forms:IntegralLatticeGluing ; spec 003 FR-013

### 034.maximal-overlattice
kind: universal
statement: For R Dedekind an even (resp. integral) lattice is maximal iff A_L has no nonzero q_A- (resp. b_A-) isotropic submodule. Every lattice over a Noetherian R has a maximal overlattice; over ℤ it is found prime by prime, and at p gives anisotropic (A_L)_p.
as-functor: Not functorial: maximal overlattices are not unique; a multivalued construction, O(A_L)-equivariant.
why: Noetherian: truth, chains of overlattices lie in the finitely generated L^# ; Dedekind: truth, otherwise an isotropic submodule need not give a projective overmodule
origin: native
compute: Repeatedly add an isotropic element of A_L.
engines: Sage: FreeQuadraticModule_integer_symmetric.maximal_overlattice (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: maximal_even_lattice (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/ZLattices.jl)
formal: new from the correspondence evenDiscriminantIsotropicSubgroupEquivEvenOverlattice of LeanCategories/Lattices/Valued/EvenGluing.lean
needs: 034.even-overlattice
test: A maximal even overlattice of A1^{⊥8} is E8. not: every maximal overlattice of a lattice is unimodular: A2.
from: m:forms:maximal_overlattice

### 034.extend-isometry
kind: theorem
statement: Let M be an overlattice of L⊥T with L,T primitive, glue graph γ: H_L → H_T, H_L ≤ A_L, H_T ≤ A_T. A pair (g,h) ∈ O(L)×O(T) extends to M iff ḡ(H_L) = H_L, h̄(H_T) = H_T and γḡ = h̄γ. If M is unimodular, g extends for some h iff γḡγ⁻¹ lies in the image of O(T) → O(q_T or b_T).
as-functor: Fibre product description of the stabilizer: O(M,L) = O(L) ×_{Aut(γ)} O(T).
why: none
origin: native
compute: Finite group membership on discriminant groups.
engines: Hecke: primitive_extension (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.OrthogonalGroup.discriminantRepresentation (the action on the discriminant group) ; new for the extension criterion
needs: 034.primitive-glue 034.discriminant-representation
test: (−1 on A1, 1 on E7) extends to E8. not: (−1 on A2, 1 on E6) extends to E8.
from: api:034-A07 leaf:034-r07 ; spec 003 FR-014 isometry extension criterion

### 034.primitive-embedding-exists
kind: theorem
statement: Let L be even of signature (s,t) and II_{p,q} even unimodular, s ≤ p, t ≤ q. L embeds primitively in II_{p,q} iff an even lattice of signature (p−s,q−t) with discriminant form −q_L exists. Sufficient: p+q−s−t > ℓ(A_L). Unique up to O(II_{p,q}) if p > s, q > t and p+q−s−t ≥ 2+ℓ(A_L).
as-functor: Existence statement on isomorphism classes; the set of embeddings mod O is a set of glue classes.
why: p > s and q > t (uniqueness): truth, U embeds in the unimodular lattice of signature (1,17) in two orbits, with complements E8(−1)^{⊥2} and the negative of D16⁺
origin: native
compute: lattice-genera.exists for the complement, then 034.primitive-glue.
engines: Hecke: embed_in_unimodular (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: new (Nikulin, Theorem 1.12.2, 1.14.4)
needs: 034.primitive-glue lattice-genera.exists lattice-genera.nikulin-unique
test: Every even lattice of signature (1,ρ−1) with ρ ≤ 10 embeds primitively in Λ_K3. not: U(2)⊥E8(−2)^{⊥2}, of rank 18 and ℓ = 18, embeds primitively in Λ_K3 (this needs ℓ ≤ 4).
from:  ; spec 003 FR-033 Nikulin 1.12, 1.14.4

### 034.divisibility
kind: method
statement: For x ∈ L, div(x) = b(x,L), an ideal of R; for x primitive over ℤ and div(x) = dℤ, x/d ∈ L^# has order d in A_L.
as-functor: Natural function on Core(IntegralLattice(R)) from U(L) to ideals of R.
why: none
origin: native
compute: gcd of the coordinates of xᵀG.
engines: Hecke: divisibility (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.divisibility ; new for the element of the discriminant group
needs: 034.metric-dual 031.left-adjoint-map
test: In A1, div(α) = 2. not: div(x) = N(x)R always.
from:  ; spec 003 FR-030

### 034.reflection
kind: map
statement: For v ∈ L with N(v) ≠ 0, s_v(x) = x − 2b(x,v)/N(v) · v ∈ O(V); s_v² = 1, det s_v = −1, s_v = s_{cv}, g s_v g⁻¹ = s_{gv}. s_v ∈ O(L) iff 2b(x,v)v ∈ N(v)L for all x ∈ L; for v primitive over a PID iff N(v) | 2 div(v).
as-functor: Equivariant map from anisotropic lines of V to the involutions of O(V).
why: R a PID (last criterion): truth, div(v) and primitivity are used as generators of ideals; the criterion with 2b(x,v)v ∈ N(v)L holds over every R
origin: native
compute: Rank-one update of the identity.
engines: Hecke: reflection (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/RootLattices.jl)
formal: mathlib LinearMap.IsReflective ; lean-categories LeanCategories.Lattices.Valued.finiteFormReflection (over a field), LeanCategories.Lattices.Valued.latticeReflection (over ℤ) ; new for the divisibility criterion
needs: 034.rational-space 034.divisibility
test: In A2, s_{e_1}(e_2) = e_1+e_2. not: s_v ∈ O(L) for v = (1,1,1) in ⟨1,1,1⟩ (N = 3).
from:  ; spec 003 FR-030, spec 006 reflections

### 034.roots
kind: method
statement: Roots(L) = {v ∈ L primitive : s_v ∈ O(L)}; for a set of norms S, Roots_S(L). For even L, norm-2 vectors (and norm −2) are roots, and for unimodular L roots have N(v) ∈ {±1,±2}. The root sublattice is their span with inclusion.
as-functor: Functor Core(IntegralLattice(R)) → Sets, and to root systems for definite L.
why: definite (computability): in an indefinite lattice the set is infinite and is given by finitely many orbits
origin: native
compute: Definite ℤ-lattices: short vectors of norm dividing 2·exponent of A_L. Indefinite: Vinberg's algorithm for orbit representatives.
engines: Hecke: root_sublattice (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/RootLattices.jl)
formal: lean-categories LeanCategories.Lattices.Valued.IsRoot, LeanCategories.Lattices.Valued.ReflectiveRoot, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.rootSet ; new for a set of norms and the root sublattice
needs: 034.reflection
test: Roots(⟨1⟩^{⊥n}) has 2n vectors of norm 1 and 2n(n−1) of norm 2. not: every primitive vector of norm 4 is a root.
from: api:034-A10 leaf:034-r10 ; spec 003 FR-030

### 034.orthogonal-group
kind: constructor
statement: O(L) = Aut(L) ≤ GL_R(L), with SO(L) = ker det, det: O(L) → {±1}. O(L) = {g ∈ O(V) : gL = L}. For R = ℤ it is finitely generated, finite iff L is definite or of rank ≤ 1, or a rational rank-2 isotropic case.
as-functor: Functor Core(IntegralLattice(R)) → Groups by conjugation; O(L) ≤ O(V) is the group of R-points of a group scheme.
why: R = ℤ (finiteness claims): truth, arithmetic groups are finitely generated by Borel–Harish-Chandra
origin: native
compute: Definite: backtracking on short vectors. Indefinite: reduction theory; Vinberg in signature (n,1); generators by covering K-orbits.
engines: Hecke: automorphism_group_generators (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: AutomorphismGroup (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action); Sage: FreeQuadraticModule_integer_symmetric.orthogonal_group (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html)
formal: lean-categories LeanCategories.Lattices.Valued.OrthogonalGroup ; new for the determinant, finite generation and finiteness
needs: 034.lattice 032.isometry-group
test: |O(E8)| = 696729600, O(U) ≅ (ℤ/2)². not: O(L) is finite for L = ⟨1⟩⊥⟨−2⟩ (Pell units).
from: m:forms:automorphisms m:forms:orthogonal_group ; spec 003 FR-029 SO(L)

### 034.discriminant-representation
kind: map
statement: r_L: O(L) → O(A_L,b_A), and O(L) → O(A_L,q_A) for even L, g ↦ g_K mod L. The stable orthogonal group Õ(L) is its kernel, S̃O(L) = Õ(L) ∩ SO(L).
as-functor: Group homomorphism natural on Core; 034.discriminant-group on automorphisms.
why: none
origin: derived 034.discriminant-quadratic-form 034.orthogonal-group
compute: Apply generators to generators of A_L; Õ(L) by orbit-stabilizer when O(L) is given by generators.
engines: Sage: FreeQuadraticModule_integer_symmetric.orthogonal_group (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html)
formal: lean-categories LeanCategories.Lattices.Valued.OrthogonalGroup.discriminantRepresentation, LeanCategories.Lattices.Valued.OrthogonalGroup.stableOrthogonalGroup, LeanCategories.Lattices.Valued.OrthogonalGroup.actOnEvenDiscriminantQuadraticForm, LeanCategories.Lattices.Valued.OrthogonalGroup.stableEvenOrthogonalGroup
needs: 034.orthogonal-group 034.discriminant-quadratic-form
test: s_v ∈ Õ(L) for N(v) = ±2. not: −1 ∈ Õ(A2).
from: api:034-A07 leaf:034-r07 ; spec 003 FR-014, FR-029

### 034.discriminant-surjective
kind: theorem
statement: Let L be even, indefinite over ℤ with rk L ≥ ℓ((A_L)_p)+2 for odd p, and, if rk L = ℓ((A_L)_2), q_2 has a summand u(2) or v(2). Then L is unique in its genus and O(L) → O(q_L) is surjective.
as-functor: Statement on Core(EvenLattice(ℤ)).
why: indefinite: truth, for definite L with |O(q_L)| > |O(L)| it fails; e.g. rank-one ⟨2pq⟩ has image {±1} and O(q) of order 4
origin: native
compute: Check ranks of p-parts.
engines: none
formal: new (Nikulin, Theorem 1.14.2)
needs: 034.discriminant-representation finite-quadratic-modules.length lattice-genera.nikulin-unique
test: U ⊥ ⟨2n⟩ satisfies it: O(L) → O(q) is onto. not: O(⟨12⟩) → O(q) is onto.
from:  ; spec 003 FR-033 Nikulin 1.14.2

### 034.signature
kind: method
statement: For each ordering v of K (real place), sig_v(L) = (r_v,s_v), the numbers of positive and negative entries in any diagonalization of V over the real closure; r_v+s_v = rk L. L is totally positive (negative) definite if s_v = 0 (r_v = 0) for all v, indefinite at v if r_v s_v > 0, Lorentzian for R = ℤ if (1,n) or (n,1).
as-functor: Monoid functor Core(IntegralLattice(R)) → ∏_v ℕ², through 034.rational-space.
why: ordering of K: truth, no signature exists for K = ℚ(i)
origin: derived 034.rational-space quadratic-spaces.signature
compute: Diagonalize over K, signs of real embeddings.
engines: Hecke: signature_tuple (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Sage: FreeQuadraticModule_integer_symmetric.signature_pair (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Magma: Signature (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.signature (over an ordered field, with the null rank), LeanCategories.Lattices.Valued.signature_sum, LeanCategories.Lattices.Valued.integralSignature (over ℤ), LeanCategories.Lattices.Valued.IsLorentzianLattice ((1,n) or (n,1)) ; new for a lattice over R at each ordering of K
needs: 034.rational-space quadratic-spaces.signature
test: sig(U) = (1,1). not: sig determines L.
from: m:forms:signature m:forms:signature_pair ; spec 003 FR-027 signatures, loci, Lorentzian

### 034.o-plus
kind: constructor
statement: For R ⊂ ℝ and signature (s,t): O⁺(L) is the subgroup of O(L) of elements preserving the orientation of maximal positive definite subspaces, equivalently of real spinor norm +1 for the spinor norm of −b. SO⁺(L) = O⁺ ∩ SO, S̃O⁺ = O⁺ ∩ S̃O. For signature (1,n) it is the stabilizer of a component of {N > 0}.
as-functor: Functor Core → Groups; O⁺(L) has index ≤ 2.
why: real embedding: truth, orientation is a real notion
origin: native
compute: Sign of the determinant of the projection of g to a positive definite subspace.
engines: none
formal: lean-categories LeanCategories/Lattices/Valued/PositiveCone.lean (for a real form of signature (1,n) the stabilizer of a sheet of the positive cone, of index at most 2), LeanCategories/Lattices/Valued/CobleLattice.lean (O⁺, S̃O⁺ for one lattice of signature (2,9)) ; new for general signature and the comparison with the real spinor norm
needs: 034.orthogonal-group 034.signature quadratic-spaces.spinor-norm
test: In signature (1,n), −1 ∉ O⁺(L) and s_v ∈ O⁺(L) for N(v) < 0. not: s_v ∈ O⁺(L) for N(v) > 0.
from:  ; spec 003 FR-029 O⁺, SO⁺, S̃O⁺, positive cone

### 034.eichler-transvection
kind: map
statement: For e ∈ L isotropic and a ∈ e^⊥ ⊂ L (L even): t(e,a)(x) = x − b(a,x)e + b(e,x)a − ½N(a)b(e,x)e ∈ S̃O(L), and ∈ S̃O⁺(L) for R ⊂ ℝ; t(e,a)t(e,a') = t(e,a+a'), g t(e,a) g⁻¹ = t(ge,ga).
as-functor: Group homomorphism e^⊥/Re → SO(L) acting trivially on A_L, natural for isometries of pairs (L,e); for R ⊂ ℝ the image lies in S̃O⁺(L).
why: even: truth, ½N(a) must lie in R
origin: native
compute: Closed formula.
engines: none
formal: new (formula and identity check)
needs: 034.orthogonal-group 034.discriminant-representation
test: t(e,a)e = e. not: t(e,a) = t(e,a') implies a = a' (they differ by a multiple of e).
from:  ; spec 003 FR-030

### 034.eichler-criterion
kind: theorem
statement: Let L = U ⊥ U ⊥ M even over ℤ. Primitive v,w ∈ L lie in one S̃O⁺(L)-orbit iff N(v) = N(w) and v/div(v) ≡ w/div(w) in A_L.
as-functor: Classification of orbits of primitive vectors by (N, class in A_L).
why: two copies of U: truth, for U⊥M the isotropic orbits can be more numerous, e.g. U⊥E8² ≅ U⊥D16⁺ has two orbits of primitive isotropic vectors with class 0
origin: native
compute: Compare two invariants; Eichler transvections give the element.
engines: none
formal: new (reduction by Eichler transvections)
needs: 034.eichler-transvection 034.divisibility
test: In Λ_K3 all primitive vectors of norm 2d form one orbit. not: in U⊥E8² the primitive isotropic vectors form one orbit.
from: api:034-A10 leaf:034-r10 ; spec 003 FR-030 Eichler criterion

### 034.isotropic-reduction
kind: universal
statement: For P ≤ L primitive totally isotropic of rank r (R Dedekind), P^⊥/P with descended form is a lattice of rank n−2r and signature (s−r,t−r); it is even if L is; A_{P^⊥/P} ≅ H^⊥/H for H the image of KP ∩ L^# in A_L. If L is unimodular so is P^⊥/P.
as-functor: Functor from pairs (L,P) with isometries to IntegralLattice(R).
why: Dedekind and primitive: truth, P^⊥/P must be projective
origin: derived 032.isotropic-reduction 034.forget-form
compute: Kernel and quotient basis.
engines: Hecke: orthogonal_complement (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md)
formal: lean-categories LeanCategories/Lattices/Valued/IsotropicReduction.lean (the reduction P^⊥/P with its form, nondegenerate), LeanCategories/Lattices/Valued/EvenReduction.lean (R a PID: projective, even if L is), LeanCategories/Lattices/Valued/IsotropicReductionDiscriminant.lean (the isometric injection A_{P^⊥/P}→H^⊥/H) ; new for Dedekind R, rank and signature, surjectivity of the last map, and the unimodular case
needs: 032.isotropic-reduction 034.primitive 034.overlattice
test: e^⊥/e for e ∈ II_{1,17} is E8² or D16⁺ up to sign. not: the class of e^⊥/e is the same for all primitive isotropic e ∈ II_{1,17}.
from: api:034-A09 leaf:034-r09 ; spec 003 FR-034 isotropic reduction, spec 008 cusp lattices

### 034.base-change
kind: functor
statement: For an injective homomorphism R → S of domains with S⊗: IntegralLattice(R) → IntegralLattice(S), L ↦ S⊗L. A_{S⊗L} ≅ S⊗A_L for S flat over R.
as-functor: Restriction of 032.base-change; pseudofunctorial in R → S.
why: injective: truth, ⟨2⟩ along ℤ → 𝔽_2 is degenerate; flat: truth, comparison of L^# uses exactness
origin: derived 032.base-change 034.forget-form
compute: Same Gram matrix.
engines: Hecke: base_change (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/elliptic_curves/basics.md)
formal: lean-categories LeanCategories.Lattices.Valued.baseChangeIntegral ; new for the discriminant group under flat extension
needs: 032.base-change 034.discriminant-group
test: A2 over ℤ[1/3] is unimodular. not: A2 over ℤ[1/2] is unimodular.
from:  ; spec 003 FR-015 base change

### 034.tensor
kind: functor
statement: L⊗M with b⊗c; rk multiplicative, d(L⊗M) = d(L)^{rk M} d(M)^{rk L}, signatures (r,s), (r',s') give (rr'+ss', rs'+sr'). The product is even if one factor is even.
as-functor: Symmetric monoidal structure on IntegralLattice(R) with unit ⟨1⟩, distributive over ⊥.
why: none
origin: derived 032.tensor-product 034.forget-form
compute: Kronecker product.
engines: Magma: TensorProduct (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: tensor_product (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/abelian/structural.md)
formal: lean-categories LeanCategories.Lattices.Valued.tensorProductLattice, LeanCategories.Lattices.Valued.tensorProductLattice_pairing_tmul ; new for the determinant, the signature and parity
needs: 032.tensor-product 034.determinant 034.signature
test: U⊗L is even of signature (n,n) for rk L = n. not: A2⊗A2 is unimodular (d = 81).
from: m:forms:tensor_product

### 034.isometric
kind: decision
statement: L ≅ M iff a bijective form map exists; output an isometry. Necessary: equal rank, signatures, d, A_L, genus.
as-functor: Equality in π_0 of Core(IntegralLattice(R)).
why: R = ℤ or the integers of a number field: computability
origin: native
compute: Definite: Plesken–Souvignier. Indefinite rank ≥ 3: genus, spinor genus, and one-class theorem; isometry itself by search. Rank 2: reduction of binary forms.
engines: Hecke: is_isometric_with_isometry (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Sage: QuadraticForm.is_globally_equivalent_to (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Magma: IsIsometric (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action)
formal: mathlib LinearMap.BilinForm.IsometryEquiv ; lean-categories LeanCategories.Lattices.Valued.IsGloballyIsometric (over ℤ) ; new for the decision
needs: 034.injective lattice-genera.same-genus lattice-genera.spinor-genus definite-lattices.isometry
test: U⊥E8² ≅ U⊥D16⁺. not: E8² ≅ D16⁺.
from: m:forms:is_globally_equivalent_to

### 034.represents
kind: decision
statement: For lattices N, L: does a (primitive) form map N → L exist; for N = ⟨a⟩: is a = N(x) for some x ∈ L. Local representability at all places is necessary; for L indefinite of rank ≥ rk N + 3 it is sufficient.
as-functor: Hom-functor nonemptiness; Hom(N,L) with action of O(L)×O(N).
why: rank ≥ rk N+3 (sufficiency): truth, spinor exceptions occur in codimension 2
origin: native
compute: Definite L: enumeration. Indefinite: local conditions plus spinor exceptions.
engines: Sage: QuadraticForm.is_locally_represented_number (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.representationSet (integers represented) ; new for lattices and the local conditions
needs: 034.injective local-lattices.represents lattice-genera.spinor-genus
test: ⟨1,1,1⟩ represents 3. not: ⟨1,1,1⟩ represents 7.
from:  ; spec 003 FR-030

### 034.homogeneous-space
kind: method
statement: For a lattice L over ℤ and a ≠ 0 the set {x ∈ L : N(x) = a} is a finite union of O(L)-orbits; it is finite for definite L. For a = 0 the primitive isotropic vectors form finitely many orbits.
as-functor: O(L)-set valued functor on Core(IntegralLattice(ℤ)).
why: R = ℤ: truth, Borel–Harish-Chandra finiteness for arithmetic groups
origin: native
compute: Definite: short vectors. Two copies of U: 034.eichler-criterion. Otherwise: orbits by gluing ⟨a⟩ with its complements.
engines: Hecke: vectors_of_square_and_divisibility (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: new (orbits under an arithmetic group)
needs: 034.orthogonal-group 034.primitive-glue definite-lattices.short-vectors
test: E8 has one orbit of norm-2 vectors. not: ⟨1⟩⊥⟨−2⟩ has finitely many vectors of norm 1.
from: api:034-A10 leaf:034-r10 ; spec 003 FR-030
