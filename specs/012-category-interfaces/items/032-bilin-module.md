# 032-bilin-module: Bilinear forms with fixed value module
objects: pairs (M,b) for a fixed commutative ring R and a fixed R-module W, with b: M ⊗_R M → W linear; symmetric, alternating and degenerate forms and modules of infinite rank are all included
morphisms: R-linear maps f: M → N with c(f(x),f(y)) = b(x,y); injectivity is not required
kind: both-none
paired-with: none; Gram matrices belong to based-lattices and matrices-r
equality: of elements as in 025; of morphisms as linear maps; of subobjects as submodules (050); isometry of objects is 032.isometric; decidable for finitely presented M over a ring with solvable linear systems, except isometry, which is stated on arithmetic subcategories
forgets-to: 032.forget 032.fixed-value quadratic-modules.diagonal
parallel-routes: forget against carrier after fixed-value: cell 032.forget-carrier (identity components); change of value against base change: cell 032.change-value-base-change (identity components on S⊗M); adjoint: two functors 031.left-adjoint-map 031.right-adjoint-map


### 032.form
kind: constructor
statement: For a commutative R, R-modules M, W and a bilinear b: M × M → W the object (M,b). The set B_W(M) of such b is the module Hom_R(M⊗M,W).
as-functor: B_W: Mod_R^op → Mod_R, f ↦ (b ↦ b∘(f×f)); BilinModule(R,W) is its category of elements.
why: none
origin: native
compute: Values on pairs of generators, checked on relations.
engines: Sage: FreeQuadraticModule (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module.html)
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat, LeanCategories.Modules.Bilinear.Valued.bilinearForms (B_W with values in sets), CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilinModule ; new for the values of B_W in Mod_R
needs: 025.tensor 025.hom-module
test: On ℤ² with W = ℤ the forms are a free module of rank 4. not: the forms with b(x,y) = b(y,x) are of rank 4 (rank 3).
from: api:032-A01 leaf:032-r01 api:032-A05 leaf:032-r05 api:032-A12 leaf:032-r12 m:forms:FreeQuadraticModule m:forms:FreeQuadraticModule_ambient m:forms:inner_product_matrix

### 032.hom
kind: method
statement: A form map (M,b) → (N,c) is a linear f with f^*c = b. Identities and composites of form maps are form maps. ker f lies in rad_L(b) ∩ rad_R(b).
as-functor: Hom-functor of the category of elements of B_W.
why: none
origin: native
compute: Equality of finitely many values c(f e_i, f e_j) = b(e_i,e_j).
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.homMk, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.map_pairing ; new for ker f≤rad_L(b)∩rad_R(b)
needs: 032.form
test: x ↦ (x,0) is a form map (ℤ,xy) → (ℤ²,dot). not: x ↦ (x,x) is one (it doubles the form).
from: api:032-A01 leaf:032-r01

### 032.forget
kind: functor
statement: U: BilinModule(R,W) → Mod_R, (M,b) ↦ M. U is faithful, reflects isomorphisms, and is a discrete fibration: for f: K → U(M,b) the lift is (K,f^*b).
as-functor: The projection from the category of elements.
why: none
origin: native
compute: Projection.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.forget, CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilinModuleForget ; new for the statement that U is a discrete fibration
needs: 032.hom 032.restriction
test: U(ℤ²,dot) = ℤ². not: U has a left adjoint for W = R = ℤ: the unit at ℤ would be an element of fixed norm mapping onto elements of every norm.
from: api:032-A02 leaf:032-r02

### 032.fixed-value
kind: functor
statement: FV: BilinModule(R,W) → BilWForm(R), (M,b) ↦ (M,W,b), f ↦ (f,id_W). It is faithful and conservative and is the inclusion of the fibre of 031.value over W.
as-functor: Fibre inclusion of the functor 031.value at (W, id_W).
why: none
origin: native
compute: Relabelling.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilinModule (its functor to CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilWForm)
needs: 032.hom 031.value
test: FV(ℤ,xy) = (ℤ,ℤ,xy). not: FV is full: (id, −id) from (ℤ,ℤ,0) to itself is not (f,id).
from: api:032-A02 leaf:032-r02

### 032.forget-carrier
kind: cell
statement: Carrier∘FV = U as functors BilinModule(R,W) → Mod_R; the comparison cell is the identity of M at (M,b).
as-functor: An invertible 2-cell with identity components; the two parallel routes to Mod_R give the same transported operations.
why: none
origin: native
compute: Identity.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilinModuleForget (compared with CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilWFormCarrier)
needs: 032.forget 032.fixed-value 031.carrier
test: At (ℤ²,dot) the cell is id of ℤ². not: Value∘FV ≅ U.
from: api:032-A02 leaf:032-r02

### 032.restriction
kind: universal
statement: For (M,b) and any linear f: K → M, the form f^*b on K and the form map f: (K,f^*b) → (M,b) are cartesian: every form map h: Y → (M,b) with U(h) = f∘g for linear g is g followed by it, with g a form map, uniquely. For a submodule N ≤ M this is restrict(b,N).
as-functor: For fixed (M,b), a functor Mod_R/M → BilinModule(R,W)/(M,b), an isomorphism of slice categories.
why: none
origin: native
compute: Evaluate b on images of generators of K; in matrices FᵀGF.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.restrict, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.restrictInclusion (submodules, any W) ; mathlib LinearMap.compl₁₂ (f^*b) ; new for the cartesian property and the isomorphism of slices
needs: 032.hom 025.kernel
test: dot on ℤ² restricted to ℤ(1,1) is 2xy. not: restriction preserves nondegeneracy: the hyperbolic plane restricted to ℤe is 0.
from: api:032-A03 leaf:032-r03 api:032-A04 leaf:032-r04 api:032-A05 leaf:032-r05 m:forms:span m:forms:span_of_basis

### 032.kernel-restriction
kind: universal
statement: For (M,b) and a linear map f: M → Y of modules (not a form map), the submodule ker f with restricted form and its inclusion form map into (M,b).
as-functor: The composite of the kernel functor on Mod_R/… with 032.restriction.
why: none
origin: derived 032.restriction 025.kernel
compute: Kernel, then restriction.
engines: none
formal: new (LinearMap.ker with LinearMap.BilinForm.restrict)
needs: 032.restriction 025.kernel
test: For the sum map ℤ³ → ℤ and the dot form the result is the root lattice A2 with matrix [[2,−1],[−1,2]]. not: the restricted form on ker f is always 0 (true when f is a form map).
from: api:032-A06 leaf:032-r06

### 032.rational-diagonal
kind: constructor
statement: For W = R and a_1,…,a_n ∈ R the form ⟨a_1,…,a_n⟩ on R^n, b(x,y) = Σ a_i x_i y_i; the case R = ℚ, n = 2, (2,3) is RationalDiagonal(2,3).
as-functor: Monoid functor from the groupoid of finite sequences in R (morphisms the permutations carrying one to the other) to Core(BilinModule(R,R)); concatenation goes to orthogonal sum.
why: none
origin: native
compute: Immediate.
engines: Sage: DiagonalQuadraticForm (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib Matrix.toBilin', Matrix.diagonal (the form of the diagonal matrix), QuadraticMap.weightedSumSquares (its quadratic form) ; new for the monoid functor
needs: 032.form 032.orthogonal-sum
test: ⟨2,3⟩ takes the value 5 at ((1,1),(1,1)). not: ⟨2,3⟩ ≅ ⟨1,1⟩ over ℚ: the determinants 6 and 1 differ by a non-square.
from: api:032-A07 leaf:032-r07 m:forms:DiagonalQuadraticForm

### 032.degenerate-plane
kind: constructor
statement: Over R the plane D = (R², b) with b(x,y) = x_1 y_1, its target line T = (R, xy) and the form map p: D → T, p(x) = x_1; ker p = R e_2 = rad(D). Its variant with an added dot value is the form (R², R², (x_1y_1, x·y)) whose two value components are x_1y_1 and the dot product.
as-functor: Objects and one morphism of BilinModule(R,R); the variant is an object of BilinModule(R,R²) with 032.change-value along the two projections.
why: none
origin: native
compute: Immediate.
engines: none
formal: new the form x_1y_1 over 032.form; the published lean-categories declarations CasCatalogue.Modules.Bilinear.Valued.DegeneratePlaneLifts.source and .formedMap are a second example, over ℚ with source form 2(x_1+x_2)(y_1+y_2), target form 2su+5tv and map (a,b)↦(a+b,0)
needs: 032.form 032.hom 032.change-value
test: p is a surjective, non-injective form map; in the published second example the kernel is ℚ(1,−1) and the map is not surjective. not: p has a section that is unique (e_1 + r e_2 for each r ∈ R gives one).
from: api:032-A07 leaf:032-r07 api:032-A13 leaf:032-r13

### 032.symmetric
kind: functor
statement: The full subcategory of forms with b(x,y) = b(y,x). For 2 invertible on W the inclusion splits: b ↦ ½(b + bᵗ) is a natural projection on forms over fixed M.
as-functor: Full inclusion Sym(R,W) → BilinModule(R,W); equalizer of the identity and 031.transpose.
why: 2 invertible (splitting only): truth, over 𝔽_2 no natural linear projection exists since b + bᵗ is alternating
origin: native
compute: Compare finitely many values.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.isSymmetricBilinModule, LeanCategories.Modules.Bilinear.Valued.SymBilinModuleCat (any W) ; mathlib LinearMap.BilinForm.IsSymm (W=R) ; new for the projection b↦½(b+bᵗ)
needs: 032.hom 031.transpose
test: [[1,2],[2,5]] is symmetric. not: [[1,2],[3,5]] is.
from:  ; spec 003 classifiers

### 032.alternating
kind: functor
statement: The full subcategory of forms with b(x,x) = 0 for all x; such forms satisfy b(x,y) = −b(y,x). Skew forms (b(x,y) = −b(y,x)) contain them, with equality iff the 2-torsion values b(x,x) vanish, e.g. when W has no 2-torsion.
as-functor: Full inclusions Alt(R,W) → Skew(R,W) → BilinModule(R,W).
why: no 2-torsion (last claim): truth, xy over 𝔽_2 is skew and not alternating
origin: native
compute: On generators: b(e_i,e_i) = 0 and b(e_i,e_j) = −b(e_j,e_i).
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.isAlternatingBilinModule, LeanCategories.Modules.Bilinear.Valued.alternatingToSkew, LeanCategories.Modules.Bilinear.Valued.isSkewSymmetricBilinModule ; mathlib LinearMap.BilinForm.IsAlt (W=R) ; new for the converse without 2-torsion
needs: 032.hom
test: [[0,1],[−1,0]] is alternating. not: every skew form over 𝔽_2 is alternating.
from:  ; spec 003 classifiers

### 032.reflexive
kind: decision
statement: b is reflexive iff b(x,y) = 0 implies b(y,x) = 0. Over an integral domain R with W = R a reflexive form is symmetric or alternating.
as-functor: Full subcategory of BilinModule(R,W); for reflexive b left and right complements coincide.
why: integral domain (last sentence): truth, on K×K the form that is symmetric nonalternating on one factor and alternating nonzero on the other (char K ≠ 2) is reflexive and neither; the domain case follows from the field case over Frac R
origin: native
compute: Over a domain with M finitely generated: test b = bᵗ or b(x,x) = 0 on generators and b = −bᵗ.
engines: none
formal: mathlib LinearMap.BilinForm.IsRefl ; new for the dichotomy over a domain
needs: 032.symmetric 032.alternating
test: Every symmetric form is reflexive. not: [[1,1],[0,1]] over ℚ is reflexive: b(e_2,e_1) = 0 and b(e_1,e_2) = 1.
from:  ; Mathlib LinearAlgebra/BilinearForm/Properties

### 032.radicals
kind: universal
statement: For (M,b): rad_L, rad_R with restricted form 0, their inclusions, and rad = rad_L ∩ rad_R. For symmetric or alternating b all three agree.
as-functor: Transport of 031.left-radical along 032.fixed-value; functorial for surjective form maps.
why: none
origin: derived 032.fixed-value 031.left-radical
compute: As 031.left-radical.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.leftRadical, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.rightRadical, LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.leftRadicalInclusion ; new for functoriality along surjective form maps
needs: 032.fixed-value 031.left-radical
test: rad of diag(1,0) on ℤ² is ℤe_2. not: rad(M,b) is preserved by every form map: ℤe → hyperbolic plane sends rad = ℤe outside rad = 0.
from: api:032-A08 leaf:032-r08 api:032-A15 leaf:032-r15

### 032.orthogonal-sum
kind: functor
statement: (M,b) ⊥ (N,c) = (M⊕N, b(x,x')+c(y,y')) with form maps i_M, i_N whose images are orthogonal on both sides. Form maps out of it are exactly pairs f: M → T, g: N → T with t(fx,gy) = 0 = t(gy,fx). Also for families (M_i) of any size, on ⊕ M_i.
as-functor: Symmetric monoidal structure on BilinModule(R,W) with unit 0; U is strong monoidal to (Mod_R,⊕).
why: none
origin: native
compute: Block-diagonal data.
engines: Sage: QuadraticForm.__add__ (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Magma: DirectSum (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: direct_sum (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories.Lattices.Valued.orthogonalSumBilinMap (two forms, any W), LeanCategories.Lattices.Valued.indexedOrthogonalSumBilinMap (finite families) ; new for the universal property, infinite families and the monoidal structure
needs: 032.hom 025.direct-sum
test: ⟨1⟩ ⊥ ⟨1⟩ has b(e_1,e_2) = 0. not: ⊥ is the coproduct: the two maps ⟨1⟩ → ⟨1⟩, id and id, do not extend to ⟨1,1⟩ → ⟨1⟩.
from: api:032-A09 leaf:032-r09 api:032-A15 leaf:032-r15 m:forms:direct_sum

### 032.scaling
kind: functor
statement: For an endomorphism φ of W (in particular φ = r ∈ R), [φ](M,b) = (M, φ∘b), identity on maps; [φψ] = [φ][ψ], and [φ] commutes with ⊥. Isom(M,b) ≤ Isom(M,φb), with equality if φ is injective.
as-functor: BilinModule(R,W) → BilinModule(R,W), the case W' = W of 032.change-value.
why: none
origin: derived 032.change-value 032.form
compute: Multiply values.
engines: Sage: QuadraticForm.scale_by_factor (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: rescale (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Magma: ScaledLattice (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.changeValue, LeanCategories.Modules.Bilinear.Valued.changeValue_comp ; new for the isometry groups and the orthogonal sum
needs: 032.change-value
test: A1 scaled by −1 is [[−2]]. not: id_M is a form map (M,b) → (M,2b) for b ≠ 0 without 2-torsion.
from: api:032-A09 leaf:032-r09 m:forms:scale_by_factor

### 032.orthogonal-complement
kind: universal
statement: For S ≤ M: S^{⊥L} = {x : b(x,s) = 0 for all s ∈ S} and S^{⊥R} = {y : b(s,y) = 0 for all s}, submodules with restricted form. They are the kernels of M → Hom(S,W). S ≤ T implies T^⊥ ≤ S^⊥; S ≤ (S^{⊥L})^{⊥R}.
as-functor: Order-reversing maps on the poset of submodules of a fixed ambient, a Galois connection (⊥L,⊥R); natural for isometries of the ambient.
why: none
origin: native
compute: Kernel of a linear map.
engines: Sage: FreeQuadraticModule_integer_symmetric.orthogonal_complement (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: orthogonal_complement (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md)
formal: mathlib Submodule.orthogonalBilin (S^{⊥R}, any value module), LinearMap.BilinForm.orthogonal (W=R), LinearMap.BilinForm.orthogonal_le, LinearMap.BilinForm.le_orthogonal_orthogonal (reflexive forms) ; new for the pair (⊥L,⊥R) as a Galois connection
needs: 032.restriction 025.kernel 028.submodule
test: In (ℤ²,dot), (ℤ(1,1))^⊥ = ℤ(1,−1). not: S ⊕ S^⊥ = M here (index 2), and not: S = S^{⊥⊥} for S = ℤ(2,2).
from: api:032-A09 leaf:032-r09 api:032-A15 leaf:032-r15 m:forms:orthogonal_complement

### 032.perfect-splitting
kind: theorem
statement: If S ≤ M and the restriction of b to S is perfect (S ≅ Hom_R(S,W) on both sides), then M = S ⊥ S^⊥ whenever b is reflexive; for general b, M = S ⊕ S^{⊥R} = S ⊕ S^{⊥L} as modules.
as-functor: A natural isomorphism S ⊥ S^⊥ → M on the category of ambient forms with a chosen perfect submodule and isometries.
why: perfection on S: truth, S = ℤ(1,1) in ⟨1,1⟩ has form ⟨2⟩, perfect only over ℤ[1/2], and S ⊕ S^⊥ has index 2; neither finiteness of S nor W = R is needed
origin: native
compute: Solve for the projection M → S by inverting λ on S (for S finite free and W = R, the Gram matrix of a basis).
engines: none
formal: mathlib LinearMap.BilinForm.isCompl_orthogonal_of_restrict_nondegenerate (field case) ; new over a commutative ring
needs: 032.orthogonal-complement 032.orthogonal-sum 031.perfect
test: In ⟨1⟩ ⊥ ⟨2⟩, S = ℤe_1 splits. not: S = ℤe_2 with b(e_2,e_2) = 2 splits off every ℤ-form: in [[2,1],[1,2]] it does not.
from:  ; spec 003 unimodular splitting

### 032.change-value
kind: functor
statement: For α: W → W', CV_α: BilinModule(R,W) → BilinModule(R,W'), (M,b) ↦ (M,αb), identity on maps. CV_{βα} = CV_β CV_α, CV_id = id, U∘CV_α = U.
as-functor: Functor for each α; W ↦ BilinModule(R,W) is a strict functor Mod_R → Cat.
why: none
origin: native
compute: Compose with α.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.changeValue, LeanCategories.Modules.Bilinear.Valued.changeValue_comp, LeanCategories.Modules.Bilinear.Valued.changeValue_id, LeanCategories.Modules.Bilinear.Valued.valueFibers (the functor Mod_R→Cat), CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilinModuleChangeValue
needs: 032.form 031.change-value
test: ℤ → ℤ/2 sends ⟨2⟩ to the zero form. not: CV_α is faithful on isomorphism classes: ⟨1⟩ and ⟨3⟩ over ℤ become isometric in values ℤ/2.
from: api:032-A10 leaf:032-r10

### 032.base-change
kind: functor
statement: For q: R → S, BC_q: BilinModule(R,W) → BilinModule(S,S⊗W), (M,b) ↦ (S⊗M,b_S), f ↦ S⊗f. For W = R the value module is S by the canonical isomorphism S⊗R ≅ S.
as-functor: Pseudofunctorial in q; comparison isomorphisms are those of extension of scalars.
why: none
origin: native
compute: Apply q to values.
engines: Sage: QuadraticForm.change_ring (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: ambient_space (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.baseChangeBilin (the functor, any W), CasCatalogue.Modules.Bilinear.Valued.Catalogue.BilinModuleBaseChange, LeanCategories.Lattices.Valued.BilinFormsOverRings (the total category of the pseudofunctor) ; mathlib LinearMap.BilinMap.baseChange
needs: 032.form 031.base-change
test: ⟨2⟩ over ℤ becomes ⟨2⟩ over ℚ, isometric there to ⟨8⟩. not: ⟨2⟩ ≅ ⟨8⟩ over ℤ.
from: api:032-A10 leaf:032-r10 m:forms:change_ring

### 032.change-value-base-change
kind: cell
statement: For α: W → W' and q: R → S, BC_q∘CV_α = CV_{S⊗α}∘BC_q, by the identity on S⊗M; and BC_q (M⊥N) ≅ BC_q M ⊥ BC_q N, BC_q [r] = [q(r)] BC_q.
as-functor: Invertible 2-cells between functors BilinModule(R,W) → BilinModule(S,S⊗W').
why: none
origin: native
compute: Identity on representatives; the second is distributivity of tensor over direct sum.
engines: none
formal: new (naturality of S⊗−)
needs: 032.change-value 032.base-change 032.orthogonal-sum 032.scaling
test: For ℤ → ℚ and α = 2 both routes send ⟨1⟩ to ⟨2⟩ over ℚ. not: BC_q commutes with radicals for q: ℤ → ℤ/2 (see 031.radical-base-change).
from: api:032-A14 leaf:032-r14

### 032.pulled-back
kind: universal
statement: For α: W → W', X = (M,b) with values W, K with values W' and a form map i: K → CV_α(X), the object pulledBack(α,X,i) = (K, i^*b) with the form map i: (K,i^*b) → X and an equality CV_α(pulledBack) = K, since α i^*b = i^*(αb).
as-functor: Cartesian lifting along CV_α, which is a discrete fibration because U and U∘CV_α = U are: a functor (BilinModule(R,W')/CV_α X) → BilinModule(R,W)/X, an isomorphism of categories.
why: none
origin: native
compute: Restriction of b along i; i need not be injective.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.ChangeValueLifts.pulledBack, CasCatalogue.Modules.Bilinear.Valued.ChangeValueLifts.pulledBackHom, CasCatalogue.Modules.Bilinear.Valued.ChangeValueLifts.pulledBackIso, CasCatalogue.Modules.Bilinear.Valued.ChangeValueLifts.changeValueMonoLift (the factorization, i a monomorphism) ; new for the factorization along any i and the isomorphism of slices
needs: 032.change-value 032.restriction
test: For X = (ℤ²,dot), α = mod 2, K = ⟨0⟩ over ℤ/2 on ℤ and i(1) = (1,1), the lift is ⟨2⟩. not: the lift is the zero form with values in ℤ.
from: api:032-A11 leaf:032-r11 api:032-A13 leaf:032-r13

### 032.quotient-descent
kind: universal
statement: For (M,b) and K ≤ M, a form on M/K with M → M/K a form map exists iff K ≤ rad_L ∩ rad_R, and is then unique; it is initial among form maps out of (M,b) killing K. In particular M/rad is defined for symmetric b, with zero radical.
as-functor: Left adjoint to the inclusion of forms with zero radical into symmetric forms with surjective form maps.
why: none
origin: native
compute: Check generators of K against generators of M; quotient module.
engines: none
formal: mathlib LinearMap.liftQ₂, LinearMap.IsRefl.liftQ₂ (the form on M/K, any W) ; lean-categories LeanCategories/Lattices/Valued/Radical.lean (M/rad for lattices) ; new for the equivalence, uniqueness and the adjunction
needs: 032.radicals 025.quotient
test: diag(1,0)/ℤe_2 ≅ ⟨1⟩. not: ⟨2⟩ on ℤ descends to ℤ/2 with values in ℤ.
from: api:032-A08 leaf:032-r08 api:032-A15 leaf:032-r15

### 032.coequalizer
kind: universal
statement: For form maps f,g: A → B the coequalizer exists iff im(f−g) ≤ rad_L(B) ∩ rad_R(B), and is then B/im(f−g). If the condition fails there is no cocone at all, because every form map B → T has kernel inside both radicals.
as-functor: Partial functor on parallel pairs; defined on the full subcategory where the condition holds.
why: none
origin: derived 032.quotient-descent 025.cokernel
compute: Submodule containment.
engines: none
formal: new from 032.quotient-descent (mathlib LinearMap.liftQ₂) ; lean-categories LeanCategories.Modules.Bilinear.Valued.BilWFormCat.cokernelIsColimit (the cokernel in the other category, whose morphisms also change the value module)
needs: 032.quotient-descent 032.hom
test: id and −id on ⟨1⟩ have no coequalizer. not: BilinModule(R,W) has all coequalizers.
from:  ; category structure

### 032.connected-limits
kind: universal
statement: U creates equalizers and pullbacks: the pullback of f: B → D ← C: g is the module pullback with form b(x,x') = c(y,y'). Hence all connected limits exist. A terminal object exists only for W = 0; binary products fail in general.
as-functor: Limit functors on connected finite diagrams, created by 032.forget.
why: none
origin: native
compute: Module pullback.
engines: none
formal: new (creation of connected limits by a discrete fibration)
needs: 032.restriction 001.pullback 001.equalizer
test: The pullback of ⟨1⟩ → ⟨1,1⟩ ← ⟨1⟩ by e_1, e_2 is 0. not: BilinModule(ℤ,ℤ) has a terminal object.
from:  ; category structure

### 032.filtered-colimit
kind: universal
statement: U creates filtered colimits: colim (M_i,b_i) carries the unique form compatible with all b_i, because M ↦ M⊗M commutes with filtered colimits.
as-functor: colim on filtered diagrams; with the initial object 0 these are the general colimits that exist.
why: filtered: truth, coproducts do not exist (see 032.orthogonal-sum)
origin: native
compute: Enumerated chains with decidable equality: evaluation at a finite stage.
engines: none
formal: new (tensor products commute with filtered colimits, mathlib TensorProduct.directLimitLeft)
needs: 032.hom 001.colimit
test: The union of ⟨1⟩^{⊥n}, n ∈ ℕ, is the dot form on ℤ^(ℕ). not: its adjoint ℤ^(ℕ) → Hom(ℤ^(ℕ),ℤ) is surjective.
from:  ; category structure

### 032.isotropic-reduction
kind: universal
statement: For reflexive (M,b) and a totally isotropic S (b|_S = 0) the form descends to S^⊥/S with form maps S^⊥ → M and S^⊥ → S^⊥/S. If b has values in R, is perfect, M is finite projective and S is a direct summand, then S^⊥/S is perfect of rank rk M − 2 rk S.
as-functor: Functor from pairs (form, totally isotropic submodule) with isometries preserving S to BilinModule(R,W).
why: finite projective, summand: truth, for S = 2ℤe in the hyperbolic plane S^⊥/S ≅ ℤ/2 is not projective
origin: derived 032.orthogonal-complement 032.quotient-descent
compute: Kernel then quotient.
engines: none
formal: mathlib LinearMap.liftQ₂ (the descent) ; lean-categories LeanCategories/Lattices/Valued/IsotropicReduction.lean (S^⊥/S and its form for a finite nondegenerate symmetric lattice and a primitive S) ; new for reflexive forms with any W, and for perfectness and rank
needs: 032.orthogonal-complement 032.quotient-descent
test: In U ⊥ ⟨2⟩ with S = ℤe the reduction is ⟨2⟩. not: S need not be contained in S^⊥ for the construction.
from: api:032-A15 leaf:032-r15

### 032.isometric
kind: decision
statement: For (M,b), (N,c) with the same W: existence of a bijective form map, and construction of one. Isometry implies isomorphism of carriers, radicals, defects and of all base changes.
as-functor: Relation on Core(BilinModule(R,W)).
why: stated for all forms; the algorithms need the arithmetic subcategories named in compute
origin: native
compute: Symmetric forms over finite fields, ℚ, number fields (local invariants), lattices over ℤ (definite by short vectors; indefinite by genus and spinor genus, or in low rank by reduction). For arbitrary R no algorithm is known.
engines: Hecke: is_isometric_with_isometry (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Magma: IsIsometric (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action)
formal: mathlib LinearMap.BilinForm.IsometryEquiv, LinearMap.BilinForm.Equivalent (W=R) ; lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.isoMk (any W) ; new for the invariants
needs: 032.hom 032.base-change
test: ⟨1,1⟩ ≅ ⟨2,2⟩ over ℚ via (1,1),(1,−1). not: they are isometric over ℤ.
from:  ; spec 003

### 032.isometry-group
kind: constructor
statement: O(M,b) = Aut in BilinModule(R,W), a subgroup of GL_R(M). For q: R → S a homomorphism O(M,b) → O(S⊗M,b_S). O(M,b) = O(M,rb) if r is a non-zero-divisor on W.
as-functor: Functor Core(BilinModule(R,W)) → Groups with conjugation; group-valued functor on commutative R-algebras S ↦ O(M_S).
why: none
origin: native
compute: Membership: finite check. Generators: finite groups for definite lattices; matrix equations XᵀGX = G over finite fields; finitely many generators exist for ℤ-lattices (arithmetic groups).
engines: Magma: AutomorphismGroup (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action); Hecke: automorphism_group_generators (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.OrthogonalGroup (any W), LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.OrthogonalGroup.congr, LeanCategories.Lattices.Valued.orthogonalGroupBaseChangeHom (finite projective, W=R) ; new for O(M,b)=O(M,rb) and base change of general forms
needs: 032.hom 013.forget-to-monoids
test: O(⟨1,1⟩ over ℤ) is dihedral of order 8. not: O(M,b) = GL(M) for b = xy on ℤ² with matrix [[0,1],[1,0]].
from: m:forms:automorphism_group m:forms:orthogonal_group ; spec 003

### 032.similitude
kind: method
statement: A similitude (M,b) → (N,c) with multiplier μ ∈ R is linear f with c(fx,fy) = μ b(x,y); composites multiply multipliers. GO(M,b) is the group of pairs (f,μ) with f: M → M bijective and μ ∈ R^×, with the homomorphism (f,μ) ↦ μ to R^×; μ is determined by f when the image of b has zero annihilator, and then GO(M,b) ≤ GL(M).
as-functor: Category Sim(R,W) with a functor μ to the one-object category of (R,·); a form map is a similitude with μ = 1.
why: zero annihilator: truth, for b = 0 every μ is a multiplier of every f
origin: native
compute: Proportionality of two finite tables.
engines: none
formal: new (.change-value with multiplier)
needs: 032.scaling 032.hom
test: x ↦ 3x is a similitude of ⟨1⟩ with multiplier 9. not: every similitude of ⟨1,−1⟩ over ℤ with unit multiplier is an isometry: the coordinate swap has μ = −1.
from:  ; spec 003 similitudes

### 032.adjoint-endomorphism
kind: method
statement: If ρ_b: y ↦ b(−,y) is injective, a linear φ: M → M has at most one adjoint φ* with b(φx,y) = b(x,φ*y); it exists for all φ if b is perfect. Adj is an anti-homomorphism: (φψ)* = ψ*φ*. Self-adjoint: φ* = φ; skew-adjoint: φ* = −φ.
as-functor: Anti-isomorphism of the ring End_R(M) for perfect b, natural for isometries.
why: perfect (existence): truth, for ⟨1⟩ ⊥ ⟨2⟩ over ℤ and φ = E_12 the adjoint needs ½
origin: native
compute: For b(x,y) = xᵀGy and φ = F on columns: F* = G⁻¹FᵀG.
engines: none
formal: mathlib LinearMap.IsAdjointPair (the relation), LinearMap.IsAdjointPair.mul, LinearMap.BilinForm.isAdjointPair_unique_of_nondegenerate, LinearMap.IsSelfAdjoint, LinearMap.IsSkewAdjoint, LinearMap.BilinForm.leftAdjointOfNondegenerate (vector spaces of finite dimension) ; new for the anti-isomorphism of End_R(M), b perfect over R
needs: 031.perfect 032.form
test: For the dot form φ* is the transpose. not: φ ↦ φ* is a ring homomorphism End(M) → End(M).
from:  ; Mathlib LinearAlgebra/SesquilinearForm

### 032.riesz-element
kind: method
statement: For b with λ_b bijective and ℓ ∈ Hom_R(M,W), the unique v with b(v,−) = ℓ. In general ℓ is representable iff its class in Def_L is 0; representatives form a coset of rad_L.
as-functor: The inverse natural isomorphism λ_b⁻¹ on perfect forms; element-valued on points ℓ: 1 → Hom(M,W).
why: none
origin: native
compute: Solve a linear system vᵀG = ℓ.
engines: none
formal: mathlib LinearMap.BilinForm.toDual (field case) ; new over a commutative ring and for the coset of the radical
needs: 031.left-adjoint-map 031.left-defect
test: For [[2,1],[1,2]] over ℚ and ℓ = e_1^*, v = (2/3,−1/3). not: v exists over ℤ for this form.
from:  ; spec 003 Riesz comparison

### 032.dual-form
kind: functor
statement: For perfect b with values in R on M, the form b^∨(ℓ,m) = b(λ⁻¹ℓ, λ⁻¹m) on M^* = Hom_R(M,R); λ_b: (M,b) → (M^*,b^∨) is an isometry. For b symmetric and M finite free the Gram matrix in the dual basis is G⁻¹.
as-functor: Functor Core(perfect forms) → Core(perfect forms), naturally isomorphic to the identity.
why: perfect: truth, for ⟨2⟩ over ℤ the transported form has value ½
origin: native
compute: Inverse matrix.
engines: none
formal: mathlib LinearMap.BilinForm.dualBasis (dual basis over a field) ; new for the form on M^* and its Gram matrix
needs: 032.riesz-element 025.dual
test: The dual of [[2,1],[1,2]] over ℚ has matrix ⅓[[2,−1],[−1,2]]. not: over ℤ that dual form is integral.
from:  ; spec 003

### 032.hyperbolic
kind: constructor
statement: For any module P and value module W: H(P) = P ⊕ Hom_R(P,W) with b((x,ℓ),(y,m)) = ℓ(y) + m(x), symmetric; the skew version has a minus sign. P and Hom(P,W) are totally isotropic. For P finite projective, W = R it is perfect. H(R) = U has matrix [[0,1],[1,0]].
as-functor: Functor Core(Mod_R) → BilinModule(R,W), φ ↦ φ ⊕ (φ⁻¹)^*; H(P⊕Q) ≅ H(P) ⊥ H(Q).
why: finite projective (perfection): truth, fails for P = ℤ^(ℕ)
origin: native
compute: Block matrix [[0,I],[I,0]].
engines: Hecke: hyperbolic_plane_lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: mathlib LinearMap.dualProd, LinearMap.isSymm_dualProd (W=R, on Dual⊕M), LinearMap.separatingLeft_dualProd ; new for general W, the skew version, perfectness and the functor
needs: 032.form 025.dual 025.hom-module
test: U takes value 2 at (1,1),(1,1). not: ⟨1,−1⟩ ≅ U over ℤ (U is even).
from: m:forms:is_hyperbolic ; spec 003 lattice U

### 032.metabolic
kind: decision
statement: A symmetric or alternating form with values in R on finite projective M is metabolic iff a direct summand L with L = L^⊥ (a Lagrangian) exists. For every (M,b) symmetric perfect, (M,b) ⊥ (M,−b) is metabolic via the diagonal. If 2 is invertible every metabolic symmetric perfect form is hyperbolic.
as-functor: Predicate on Core; the quotient of the monoid of perfect symmetric forms by metabolic ones is the Witt group W(R).
why: 2 invertible: truth, ⟨1,−1⟩ over ℤ is metabolic by (1,1) and not ≅ U; summand: truth, over ℤ/4 the form ⟨1⟩ has L = 2ℤ/4 = L^⊥, which is no summand, and ⟨1⟩ is not metabolic
origin: native
compute: Over fields by 032.isometric to a hyperbolic form.
engines: none
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.BilinModuleCat.IsMetabolic, LeanCategories.Modules.Bilinear.Valued.hyperbolicBilinModule_isMetabolic (over a field) ; new for the splitting statements
needs: 032.hyperbolic 032.orthogonal-complement
test: ⟨1,−1⟩ over ℤ has Lagrangian ℤ(1,1). not: ⟨1,1⟩ over ℝ is metabolic.
from:  ; Witt group of a ring

### 032.tensor-product
kind: functor
statement: (M,b) ⊗ (N,c) on M⊗N with values W⊗W', (b⊗c)(x⊗y,x'⊗y') = b(x,x')⊗c(y,y'). For W = W' = R values are in R, and this distributes over ⊥, with unit ⟨1⟩. Symmetric ⊗ symmetric and alternating ⊗ alternating are symmetric.
as-functor: Bifunctor BilinModule(R,W) × BilinModule(R,W') → BilinModule(R,W⊗W').
why: none
origin: derived 032.fixed-value 031.tensor
compute: Kronecker product.
engines: Sage: FreeQuadraticModule_integer_symmetric.tensor_product (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Magma: TensorProduct (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: tensor_product (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/abelian/structural.md)
formal: mathlib LinearMap.BilinMap.tmul (values in W⊗W'), LinearMap.BilinForm.tmul (W=W'=R), LinearMap.IsSymm.tmul ; new for alternating forms, distributivity and the bifunctor
needs: 031.tensor 032.orthogonal-sum
test: ⟨a⟩⊗⟨b⟩ ≅ ⟨ab⟩. not: the tensor of two even ℤ-lattices takes all norms in 4ℤ: e⊗e + f⊗f in U⊗U has norm 2.
from: m:forms:tensor_product

### 032.exterior-power-form
kind: functor
statement: For symmetric or arbitrary b with values in R, Λ^k b(x_1∧…∧x_k, y_1∧…∧y_k) = det(b(x_i,y_j)) on Λ^k M, and Sym^k b by the permanent on Sym^k M. For M free of rank n, Λ^n b is ⟨det G⟩.
as-functor: Functors BilinModule(R,R) → BilinModule(R,R), f ↦ Λ^k f; Λ²(M⊥N) ≅ Λ²M ⊥ (M⊗N) ⊥ Λ²N.
why: none
origin: native
compute: k×k minors.
engines: Magma: ExteriorSquare, SymmetricSquare (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: mathlib exteriorPower.pairingDual, exteriorPower.pairingDual_ιMulti_ιMulti (det of a matrix of values, for Λ^k(M^*)×Λ^k M), exteriorPower.map ; new for the form of b (composite with Λ^k of the adjoint map) and for Sym^k
needs: 032.form 025.tensor
test: Λ²⟨a,b⟩ = ⟨ab⟩. not: Λ² of an even lattice is even: Λ²(A2) = ⟨3⟩.
from:  ; determinant line in spec 003

### 032.determinant-line
kind: functor
statement: For M finite projective of constant rank n and b with values in R, det(M,b) = (Λ^n M, Λ^n b), a rank-one form. b is perfect iff det(M,b) is. The discriminant ideal is the image of Λ^n b: (Λ^n M)^{⊗2} → R.
as-functor: Functor from Core of such forms to rank-one forms, sending ⊥ to ⊗.
why: finite projective of constant rank: truth, Λ^n M must be invertible
origin: derived 032.exterior-power-form 032.form
compute: Determinant of a Gram matrix on each local free piece.
engines: Sage: FreeQuadraticModule_generic.determinant (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module.html); Magma: Determinant (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.determinantLine, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.determinantAdjoint, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.intrinsicDiscriminantIdeal (lattices over a domain) ; mathlib LinearMap.BilinForm.discr (free, with a chosen isomorphism Λ^n M≅R) ; new over a general commutative ring
needs: 032.exterior-power-form
test: det([[2,1],[1,2]]) = ⟨3⟩. not: the determinant of a free form is a well defined element of R (it is defined up to squares of units).
from: m:forms:det m:forms:discriminant ; spec 003 FR-010 determinant line

### 032.gram-point
kind: method
statement: For a finite family v: I → U(M), the matrix G(v)_{ij} = b(v_i,v_j) ∈ Mat_{I×I}(W). It is the form map pulled back along R^(I) → M evaluated on standard points.
as-functor: Functor from families in M (reindexing maps I → J as morphisms) to square W-matrices; in general an object of matrices, never a morphism.
why: finite I: computability; the statement holds for any I
origin: native
compute: |I|² evaluations.
engines: Sage: FreeQuadraticModule_generic.gram_matrix (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module.html)
formal: mathlib LinearMap.BilinForm.toMatrix (basis case)
needs: 032.restriction 031.pairing matrices-r.matrix
test: For (1,0),(1,1) in ℤ² with dot, G = [[1,1],[1,2]]. not: linear dependence of v is equivalent to det G(v) = 0 for all forms: isotropic vectors e in U give det 0.
from: m:forms:Gram_matrix m:forms:gram_matrix

### 032.orthogonal-family
kind: decision
statement: A family v_i in M is orthogonal iff b(v_i,v_j) = 0 for i ≠ j. If in addition annihilators of the b(v_i,v_i) in R are 0 the family is linearly independent.
as-functor: Subfunctor of families, natural for form maps.
why: none
origin: native
compute: Finite table for finite families; for enumerated families a counterexample is semidecidable.
engines: none
formal: mathlib LinearMap.BilinForm.iIsOrtho, LinearMap.IsOrthoᵢ (any value module), LinearMap.BilinForm.linearIndependent_of_iIsOrtho (fields) ; new for independence over a ring
needs: 032.gram-point
test: (1,1),(1,−1) is orthogonal in ℤ². not: an orthogonal family is always independent: (e, 2e) in the zero form.
from:  ; Mathlib LinearAlgebra/BilinearForm/Orthogonal
