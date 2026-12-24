# 031-bil-wform: Bilinear forms with variable value module
objects: triples (M, W, b) with M, W modules over a fixed commutative ring R and b: M ⊗_R M → W linear; no symmetry, finiteness or nondegeneracy is assumed
morphisms: pairs (f: M → M', α: W → W') of R-linear maps with α(b(x,y)) = b'(f(x), f(y)); both components are data
kind: both-none
paired-with: none; the version with a Gram matrix is based-lattices for finite free M and matrices-r for the matrix itself
equality: of elements of M and of W (as in 025); of morphisms componentwise; of subobjects as pairs of submodules; isomorphism is 031.isomorphism and needs both components invertible; equality of elements, morphisms and subobjects is decidable for finitely presented M, W over a ring with solvable linear systems, existence of an isomorphism is not known to be in general
forgets-to: 031.carrier 031.value
parallel-routes: carrier after base change against base change after carrier: cell 031.base-change-carrier (components the identity S⊗M → S⊗M); left against right adjoint map: two functors 031.left-adjoint-map 031.right-adjoint-map


### 031.formed
kind: constructor
statement: For a commutative ring R, R-modules M, W and a bilinear map b: M × M → W, the object formed(M,W,b), equal to the comma-category object b: M ⊗_R M → W of (T ↓ Id), T(M) = M ⊗_R M.
as-functor: Object part of the comma category (T ↓ Id_Mod_R); the assignment (M,W,b) ↦ b̂ is natural in all three arguments.
why: none
origin: native
compute: Any R; b is given by its values on pairs of generators, checked on relations of M; for finitely presented M, W over a ring with solvable linear systems the check is finite.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.of (object of the Grothendieck construction LeanCategories.Modules.Bilinear.Valued.BilWFormCat), CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilWForm ; new for the equivalence with the comma category (T ↓ Id)
needs: 025.tensor
test: formed(ℤ, ℤ, xy) has b(2,3) = 6. not: (x,y) ↦ x² y is a bilinear map ℤ × ℤ → ℤ.
from: api:031-A01 leaf:031-r01

### 031.hom
kind: method
statement: Given (M,W,b), (M',W',b') and linear f: M → M', α: W → W' with α∘b = b'∘(f × f), the pair (f,α) is a morphism. Identities are (id,id) and (f',α')∘(f,α) = (f'f, α'α).
as-functor: Hom-functor of (T ↓ Id): the equalizer in Sets of Hom(M,M') × Hom(W,W') ⇉ Hom(M ⊗ M, W').
why: none
origin: native
compute: Check α(b(e_i,e_j)) = b'(f e_i, f e_j) on generators e_i of M; decidable when M is finitely generated and equality in W' is decidable.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.homMk, LeanCategories.Modules.Bilinear.Valued.BilWFormCat.hom_ext, LeanCategories.Modules.Bilinear.Valued.BilWFormCat.carrierMap_comp, LeanCategories.Modules.Bilinear.Valued.BilWFormCat.valueMap_comp
needs: 031.formed 025.hom-module
test: (x ↦ 2x, w ↦ 4w) is an endomorphism of (ℤ,ℤ,xy). not: (x ↦ 2x, w ↦ 2w) is one.
from: api:031-A02 leaf:031-r02 api:031-A04 leaf:031-r04

### 031.isomorphism
kind: decision
statement: (f,α) is an isomorphism iff f and α are both bijective; the inverse is (f⁻¹,α⁻¹), which automatically preserves the pairings. The decision problem asks whether an isomorphism of two given objects exists.
as-functor: Core(BilWForm(R)); existence of an isomorphism is a relation on the connected components of the core.
why: none
origin: native
compute: Inverting a given pair: linear algebra. Existence of a pair between two lattices over ℤ is decidable (reduction theory); over ℤ[x_1..x_n] no algorithm is known in general, so the decision is offered on arithmetic subcategories only.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.isoMk (from bijective f and α) ; new for the converse as a statement and for the decision problem
needs: 031.hom
test: (ℤ,ℤ,xy) ≅ (ℤ,ℤ,−xy) by (id, −1). not: these two are isomorphic by a pair with α = id.
from: api:031-A04 leaf:031-r04

### 031.carrier
kind: functor
statement: Carrier: BilWForm(R) → Mod_R, (M,W,b) ↦ M, (f,α) ↦ f. It has the left adjoint 031.free-form and the right adjoint 031.zero-form, so it preserves all limits and colimits.
as-functor: The projection of the comma category to its first factor.
why: none
origin: native
compute: Projection of data.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.carrierFunctor (expression CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilWFormCarrier) ; new for the two adjoints
needs: 031.hom 031.free-form 031.zero-form
test: Carrier(ℤ²,ℤ,dot product) = ℤ². not: Carrier is faithful: (0, α) and (0, α') on (0,ℤ,0) have the same carrier map 0.
from: api:031-A01 leaf:031-r01 api:031-A03 leaf:031-r03

### 031.value
kind: functor
statement: Value: BilWForm(R) → Mod_R, (M,W,b) ↦ W, (f,α) ↦ α. Its left adjoint is W ↦ (0,W,0). It has no right adjoint when R ≠ 0, because M ↦ Hom(M⊗M,V) does not turn direct sums into products.
as-functor: The projection of the comma category to its second factor.
why: none
origin: native
compute: Projection of data.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.valueProjection ; new for the left adjoint and the absence of a right adjoint
needs: 031.hom 031.value-only
test: Value(ℤ²,ℤ,dot) = ℤ. not: Value preserves binary coproducts: (ℤ,0) ⊔ (ℤ,0) has value module ℤ² by 031.colimit.
from: api:031-A03 leaf:031-r03

### 031.value-only
kind: functor
statement: V: Mod_R → BilWForm(R), W ↦ (0,W,0); Hom((0,W,0),(N,U,c)) ≅ Hom_R(W,U), so V is left adjoint to 031.value, and it is fully faithful.
as-functor: A functor Mod_R → BilWForm(R), α ↦ (0,α).
why: none
origin: native
compute: Data construction.
engines: none
formal: new from LeanCategories.Modules.Bilinear.Valued.BilWFormCat.of and the zero module
needs: 031.hom
test: Hom((0,ℤ,0),(ℤ²,ℤ,dot)) ≅ ℤ. not: V is right adjoint to Value.
from:  ; comma category structure

### 031.zero-form
kind: functor
statement: Z: Mod_R → BilWForm(R), M ↦ (M,0,0); Hom((M,W,b),(N,0,0)) ≅ Hom_R(M,N), so Z is right adjoint to 031.carrier, and it is fully faithful.
as-functor: A functor Mod_R → BilWForm(R), f ↦ (f,0).
why: none
origin: native
compute: Data construction.
engines: none
formal: new from LeanCategories.Modules.Bilinear.Valued.BilWFormCat.of and the zero module
needs: 031.hom
test: Hom((ℤ²,ℤ,dot),(ℤ,0,0)) ≅ ℤ². not: Hom((ℤ,0,0),(ℤ,ℤ,xy)) ≅ ℤ; it is 0, since f(x)² = 0 forces f = 0.
from:  ; comma category structure

### 031.free-form
kind: universal
statement: For every M, the object (M, M⊗_R M, ⊗) with the universal bilinear map: for each (N,W,c) and f: M → N there is a unique α: M⊗M → W, α(x⊗y) = c(fx,fy), making (f,α) a morphism.
as-functor: Left adjoint of 031.carrier; the adjunction bijection Hom((M,M⊗M),(N,W,c)) ≅ Hom_R(M,N) is natural.
why: none
origin: native
compute: M⊗M for finitely presented M from generators e_i⊗e_j; any module with a presentation has one.
engines: none
formal: new from LeanCategories.Modules.Bilinear.Valued.BilWFormCat.of with the identity of M⊗M, and TensorProduct.lift
needs: 031.hom 025.tensor
test: On M = ℤ² the value module is ℤ⁴. not: its value module is Sym²(ℤ²) = ℤ³ (that is universal for symmetric forms only).
from:  ; comma category structure

### 031.pairing
kind: method
statement: For (M,W,b) the function U(M) × U(M) → U(W), (x,y) ↦ b(x,y), and the linear map M⊗M → W.
as-functor: Natural transformation U∘Carrier × U∘Carrier ⇒ U∘Value; on points x,y: 1 → U(M) it returns the point b(x,y): 1 → U(W).
why: none
origin: native
compute: Bilinear expansion on coordinates in generators; exact when R has exact arithmetic.
engines: Sage: FreeModuleElement.inner_product (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx)
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.pairing, LeanCategories.Modules.Bilinear.Valued.BilWFormCat.form ; mathlib LinearMap.BilinMap
needs: 031.formed 025.forget-to-sets 001.product
test: For the form with matrix [[0,1],[0,0]] on ℤ², b(e1,e2) = 1. not: b(e2,e1) = 1.
from: api:031-A03 leaf:031-r03

### 031.left-adjoint-map
kind: map
statement: λ_b: M → Hom_R(M,W), x ↦ b(x,−); it is linear, and b ↦ λ_b is the tensor-Hom bijection.
as-functor: Natural for isomorphisms: for (f,α) invertible, λ_{b'} f = α_* (f⁻¹)^* λ_b. For a general morphism only f^*∘λ_{b'}∘f = α_*∘λ_b holds.
why: none
origin: native
compute: Finitely presented M: images of generators as homomorphisms.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.adjoint ; mathlib TensorProduct.lift.equiv (the tensor-Hom bijection)
needs: 031.pairing 025.hom-module
test: For matrix G on R^n acting by b(x,y) = xᵀGy, λ(x) is the functional xᵀG. not: λ is natural for all morphisms as a map M → Hom(M,W) of functors; Hom(M,W) is contravariant in M.
from: api:031-A03 leaf:031-r03

### 031.right-adjoint-map
kind: map
statement: ρ_b: M → Hom_R(M,W), y ↦ b(−,y); ρ_b = λ_{bᵗ} with bᵗ(x,y) = b(y,x). λ_b = ρ_b iff b is symmetric.
as-functor: Composite of 031.transpose with 031.left-adjoint-map.
why: none
origin: derived 031.transpose 031.left-adjoint-map
compute: As 031.left-adjoint-map.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.rightAdjoint, LeanCategories.Modules.Bilinear.Valued.BilWFormCat.IsSymmetric ; mathlib LinearMap.flip (bᵗ)
needs: 031.left-adjoint-map 031.transpose
test: For G = [[0,1],[0,0]]: ρ(e2) = (x ↦ x1), ρ(e1) = 0. not: ρ(e2) = 0 for this form.
from: api:031-A03 leaf:031-r03

### 031.transpose
kind: functor
statement: (M,W,b) ↦ (M,W,bᵗ), bᵗ(x,y) = b(y,x), identity on (f,α). It is an involution of BilWForm(R) and commutes strictly with 031.carrier and 031.value.
as-functor: An automorphism functor of BilWForm(R) of order 2.
why: none
origin: native
compute: Swap of arguments.
engines: none
formal: mathlib LinearMap.flip (bᵗ for any value module; LinearMap.BilinForm.flip is W=R) ; new for the functor
needs: 031.hom
test: bᵗᵗ = b. not: (M,W,b) ≅ (M,W,bᵗ) always: on M = ℤ ⊕ ℤ/2 with b((a,s),(a',s')) = s a' ∈ ℤ/2, rad_L = ℤ ⊕ 0 and rad_R = 2ℤ ⊕ ℤ/2 are not isomorphic.
from:  ; spec 003 FR-004

### 031.left-radical
kind: universal
statement: rad_L(M,W,b) = ker λ_b = {x : b(x,y) = 0 for all y}, with inclusion into M; universal among maps g: N → M with b(g−,−) = 0. Similarly rad_R = ker ρ_b.
as-functor: Functor on isomorphisms Core(BilWForm(R)) → Subobjects(Mod_R); a surjective f with α arbitrary maps rad_L(M) into rad_L(M').
why: none
origin: native
compute: Kernel of a linear map M → Hom(M,W); finitely presented M,W over a coherent ring with solvable linear systems.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.leftRadical, LeanCategories.Modules.Bilinear.Valued.BilWFormCat.rightRadical
needs: 031.left-adjoint-map 025.kernel 028.submodule
test: For [[0,1],[0,0]] on ℤ²: rad_L = ℤe2, rad_R = ℤe1. not: rad_L = rad_R for every form.
from: api:031-A03 leaf:031-r03 ; spec 003 FR-004

### 031.left-defect
kind: universal
statement: Def_L = coker(λ_b: M → Hom_R(M,W)) and Def_R = coker(ρ_b), with projections; if b is symmetric λ = ρ and the two are equal.
as-functor: Functor Core(BilWForm(R)) → Mod_R; functorial for isomorphisms because Hom(M,W) is contravariant in M and covariant in W.
why: none
origin: native
compute: Cokernel of a map of finitely presented modules.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.defect, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.defectProjection (for the left adjoint) ; new for the right defect
needs: 031.left-adjoint-map 025.cokernel
test: For (ℤ,ℤ,3xy), Def_L ≅ ℤ/3. not: Def = 0 for every form with zero radicals.
from: api:031-A03 leaf:031-r03 ; spec 003 FR-005

### 031.defect-package
kind: theorem
statement: For every (M,W,b) the sequence 0 → rad_L → M → Hom_R(M,W) → Def_L → 0 with middle map λ_b is exact; the same with rad_R, ρ_b, Def_R.
as-functor: An exact sequence of functors on Core(BilWForm(R)).
why: none
origin: native
compute: Joint kernel and cokernel computation (one Smith form over a PID).
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.exact_leftRadical_adjoint, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.exact_adjoint_defect, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.exact_rightRadical_rightAdjoint ; new for the right defect
needs: 031.left-radical 031.left-defect
test: On (ℤ²,ℤ, diag(0,2)): rad = ℤe1, Def ≅ ℤ ⊕ ℤ/2. not: rank rad = 0 when Def is torsion-free.
from: api:031-A03 leaf:031-r03 ; spec 003 FR-005 defect package

### 031.nondegenerate
kind: decision
statement: b is left separating iff rad_L = 0, right separating iff rad_R = 0, nondegenerate iff both vanish.
as-functor: A subterminal-valued functor on Core(BilWForm(R)); the full subcategory of nondegenerate objects.
why: no hypothesis on M: for non-free or infinite M the two conditions stay different, which is why both are named
origin: native
compute: Vanishing of a kernel; matrices of full column and row rank over a domain.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.IsNondegenerate, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.isNondegenerate_iff_radicals_eq_bot, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.isLeftNondegenerate_iff_leftRadical_eq_bot, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.isRightNondegenerate_iff_rightRadical_eq_bot ; mathlib LinearMap.Nondegenerate, LinearMap.separatingLeft_iff_ker_eq_bot
needs: 031.left-radical
test: (ℤ,ℤ,2xy) is nondegenerate. not: left separating implies right separating: on ℤ^(ℕ) with b(e_i,e_j) = 1 if j = i+1 and 0 otherwise, rad_L = 0 and rad_R = ℤe_0.
from:  ; spec 003 FR-004

### 031.perfect
kind: decision
statement: b is left (right) perfect iff λ_b (ρ_b) is an isomorphism M → Hom_R(M,W); perfect iff both. If b is left perfect, then it is right perfect iff the biduality map η_M: M → Hom_R(Hom_R(M,W),W) is an isomorphism; so for W = R and M finite projective the two conditions agree.
as-functor: Full subcategory of BilWForm(R) stable under isomorphism.
why: biduality (last sentence): truth, ρ_b = λ_b^*∘η_M with λ_b^* = Hom(λ_b,W); η_M is bijective for M finite projective and W = R, and is not for a vector space of infinite dimension and W = R
origin: native
compute: Radical and defect vanish; for a Gram matrix over R, the determinant is a unit.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.IsLeftPerfect, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.IsRightPerfect, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.IsPerfect ; mathlib LinearMap.IsPerfPair (W=R only) ; new for the comparison with the biduality map
needs: 031.left-radical 031.left-defect
test: (ℤ,ℤ,xy) is perfect. not: (ℤ,ℤ,2xy) is perfect, although nondegenerate.
from:  ; spec 003 FR-004

### 031.change-value
kind: functor
statement: For α: W → W' and (M,W,b), changedValues = (M,W',α∘b) with the morphism (id_M, α): (M,W,b) → (M,W',αb). This morphism is cocartesian over (id_M, α) for the functor (Carrier, Value): BilWForm(R) → Mod_R × Mod_R.
as-functor: For fixed carrier an action of Mod_R on forms: (βα)∘b = β∘(α∘b); as a functor on pairs ((M,W,b), α) it is the pushforward of the comma category along the second factor.
why: none
origin: native
compute: Compose b with α on generators.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.valueBaseChangeObject, LeanCategories.Modules.Bilinear.Valued.valueBaseChangeHom, LeanCategories.Modules.Bilinear.Valued.valueBaseChangeHom_isStronglyCocartesian (cocartesian over α for the value projection) ; new for the functor to pairs (Carrier, Value)
needs: 031.hom
test: Changing (ℤ,ℤ,xy) along ℤ → ℤ/2 gives a form with b(1,1) = 1. not: change of value preserves nondegeneracy: (ℤ,ℤ,2xy) changed along ℤ → ℤ/2 is 0.
from: api:031-A05 leaf:031-r05 api:031-A09 leaf:031-r09

### 031.base-change
kind: functor
statement: For q: R → S a homomorphism of commutative rings, q_*(M,W,b) = (S⊗_R M, S⊗_R W, b_S) with b_S(s⊗x, t⊗y) = st⊗b(x,y), and q_*(f,α) = (S⊗f, S⊗α). It is left adjoint to restriction of scalars q^*(N,V,c) = (N,V,c) over R.
as-functor: BilWForm(R) → BilWForm(S), pseudofunctorial in q with coherent isomorphisms T⊗_S(S⊗_R M) ≅ T⊗_R M.
why: none
origin: native
compute: Apply q to values on generators.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.baseChangeBilWForm, LeanCategories.Lattices.Valued.baseChangeAlong ; new for the restriction functor and the adjunction
needs: 031.hom 025.extension-of-scalars 025.restriction-of-scalars
test: ℤ → ℚ sends (ℤ,ℤ,2xy) to (ℚ,ℚ,2xy), which is perfect. not: base change preserves zero radicals: along ℤ → ℤ/2 the form 2xy becomes 0.
from: api:031-A05 leaf:031-r05 api:031-A09 leaf:031-r09

### 031.base-change-carrier
kind: cell
statement: The natural isomorphism Carrier∘q_* ≅ q_*∘Carrier whose component at (M,W,b) is the identity of S⊗_R M, and likewise for Value.
as-functor: An invertible 2-cell between functors BilWForm(R) → Mod_S; for composable q, r it is compatible with the associativity isomorphisms of extension of scalars.
why: none
origin: native
compute: Identity on representatives.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.baseChangeAlong_comp_valueProjection (Value: equality of functors), LeanCategories.Lattices.Valued.carrierMap_baseChangeBilWForm_map (Carrier: on morphisms) ; new for the isomorphism of functors for Carrier
needs: 031.base-change 031.carrier 031.value
test: At (ℤ²,ℤ,dot), q: ℤ → 𝔽_5, the component is id of 𝔽_5². not: the cell also identifies rad(q_*b) with S⊗rad(b) for all q.
from: api:031-A09 leaf:031-r09

### 031.radical-base-change
kind: theorem
statement: For q flat and M finitely presented, S⊗rad_L(b) ≅ rad_L(b_S) and S⊗Def_L(b) ≅ Def_L(b_S). For arbitrary q there is only the canonical map S⊗rad_L(b) → rad_L(b_S).
as-functor: A natural transformation on Core(BilWForm(R)), invertible under the hypotheses.
why: flat: truth, 2xy over ℤ → ℤ/2 has rad 0 before and 𝔽_2 after; finite presentation: truth, S⊗Hom(M,W) → Hom(S⊗M,S⊗W) fails to be onto for M = ℤ^(ℕ), W = ℤ, S = ℚ
origin: native
compute: Compare the two kernels.
engines: none
formal: mathlib LinearMap.tensorKerEquiv (flat base change of a kernel), Module.FinitePresentation.isBaseChange_map (flat base change of Hom_R(M,W) for M finitely presented) ; new for the two isomorphisms of the form
needs: 031.base-change 031.left-radical 031.left-defect
test: For ℤ → ℚ and diag(0,2): both radicals are one-dimensional. not: it holds along ℤ → ℤ/2.
from:  ; spec 003 FR-004

### 031.limit
kind: universal
statement: BilWForm(R) has all small limits, computed componentwise: carrier lim M_i, value lim W_i and pairing (lim M)⊗(lim M) → lim(M_i⊗M_i) → lim W_i; projections and mediators are componentwise and unique.
as-functor: lim: BilWForm(R)^J → BilWForm(R), created by (Carrier, Value).
why: none
origin: native
compute: Finite diagrams of finitely presented modules over a coherent ring; products of enumerated families by coordinates.
engines: none
formal: new from CategoryTheory.Comma.coneOfPreservesIsLimit, CategoryTheory.Comma.hasLimit (limits in a comma category) after the equivalence of LeanCategories.Modules.Bilinear.Valued.BilWFormCat with (T ↓ Id)
needs: 031.hom 001.limit 025.product 025.kernel
test: (ℤ,ℤ,xy) × (ℤ,ℤ,xy) = (ℤ²,ℤ²,((x,x'),(y,y')) ↦ (xy,x'y')). not: its value module is ℤ.
from:  ; comma category structure

### 031.colimit
kind: universal
statement: BilWForm(R) has all small colimits: carrier M = colim M_i, value the pushout W of colim W_i ← colim(M_i⊗M_i) → M⊗M, pairing the second leg. A cocone (f_i,α_i) to (N,V,c) factors uniquely.
as-functor: colim: BilWForm(R)^J → BilWForm(R), preserved by Carrier.
why: none
origin: native
compute: Pushout of finitely presented modules for finite diagrams.
engines: none
formal: new (CategoryTheory.Comma.hasColimit does not apply: M↦M⊗M does not preserve colimits) ; the case of a cokernel is lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.cokernelIsColimit
needs: 031.hom 031.free-form 001.colimit 025.direct-sum 025.cokernel
test: The coproduct of (M,W,b), (M',W',b') has value W ⊕ W' ⊕ (M⊗M') ⊕ (M'⊗M). not: the coproduct is (M⊕M', W⊕W', b⊕b').
from:  ; comma category structure

### 031.kernel
kind: universal
statement: ker(f,α) = (ker f, ker α, b restricted) for (f,α): L → L'; b maps ker f × ker f into ker α since αb(x,y) = b'(fx,fy) = 0. It is the equalizer of (f,α) with the zero morphism through the zero object (0,0,0).
as-functor: Kernel functor Arr(BilWForm(R)) → BilWForm(R), a case of 031.limit.
why: none
origin: derived 031.limit 025.kernel
compute: Two kernel computations.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.Kernels.formedKernel, CasCatalogue.Modules.Bilinear.Valued.Kernels.formedKernelInclusion (fixed value module) ; new for the kernel of the value map and the universal property
needs: 031.limit
test: The kernel of (mod 2, mod 2): (ℤ,ℤ,xy) → (ℤ/2,ℤ/2,xy) is (2ℤ,2ℤ,xy). not: its value module is 4ℤ, the submodule generated by the values of the pairing on 2ℤ.
from:  ; spec 003 FR-005

### 031.cokernel
kind: universal
statement: For (f,α): (M,W,b) → (M',W',b') the cokernel is C = (coker f, W'/N, b̄), N = im α + b'(im f, M') + b'(M', im f), b̄([x],[y]) = [b'(x,y)]. For (g,β): L' → T with (g,β)(f,α) = 0 there is a unique mediator C → T.
as-functor: Cokernel functor Arr(BilWForm(R)) → BilWForm(R), a case of 031.colimit. N = im α iff both cross terms already lie in im α.
why: none
origin: native
compute: Quotients of finitely presented modules.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.cokernelCofork, LeanCategories.Modules.Bilinear.Valued.BilWFormCat.cokernelIsColimit
needs: 031.colimit 025.cokernel
test: For (2·,4·): (ℤ,ℤ,xy) → (ℤ,ℤ,xy), N = 4ℤ+2ℤ = 2ℤ and the cokernel is (ℤ/2,ℤ/2,xy). not: its value module is ℤ/4, on which xy is not defined for x,y mod 2.
from: api:031-A08 leaf:031-r08 api:031-A10 leaf:031-r10

### 031.tensor
kind: functor
statement: (M,W,b) ⊗ (M',W',b') = (M⊗M', W⊗W', b⊗b') with (b⊗b')(x⊗x', y⊗y') = b(x,y)⊗b'(x',y'), unit (R,R,xy). This is a symmetric monoidal structure, and Carrier, Value are strong monoidal.
as-functor: Bifunctor BilWForm(R)² → BilWForm(R); associator and symmetry are those of Mod_R in each component.
why: none
origin: native
compute: Tensor of presentations.
engines: none
formal: mathlib LinearMap.BilinMap.tmul (any W, W') ; new for the symmetric monoidal structure and the two strong monoidal functors
needs: 031.hom 025.tensor
test: The tensor of matrices G, G' is the Kronecker product G⊗G'. not: the radical of a tensor product is the tensor product of the radicals: 0-form ⊗ unit form on ℤ ⊗ ℤ has radical ℤ while ℤ ⊗ 0 = 0.
from: m:forms:tensor_product

### 031.scaling-endomorphism
kind: theorem
statement: For r ∈ R the pair (r·, r²·) is an endomorphism of every (M,W,b), natural in the object.
as-functor: A monoid homomorphism from the multiplicative monoid of R to the natural endomorphisms of the identity functor of BilWForm(R).
why: none
origin: native
compute: Scalar multiplication.
engines: none
formal: new from LeanCategories.Modules.Bilinear.Valued.BilWFormCat.homMk and bilinearity
needs: 031.hom
test: For r = −1 it is (−id, id), an isometry of every form. not: (r·, r·) is an endomorphism for every r.
from:  ; spec 003 FR-032
