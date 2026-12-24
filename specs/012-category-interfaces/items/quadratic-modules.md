# quadratic-modules: Quadratic modules with values in a module
objects: (M,q) with R a commutative ring, M and W R-modules, W fixed, and q: M → W a quadratic map: q(rx) = r²q(x) and b_q(x,y) = q(x+y) − q(x) − q(y) bilinear; 2 need not be invertible, M need not be free or finitely generated
morphisms: R-linear f: M → M' with q'(f(x)) = q(x)
kind: both-none
paired-with: none; based-quadratic-modules carries a chosen ordered basis; functor based-quadratic-modules.forget-basis
equality: of quadratic maps as functions, tested on generators and pairs of generators; of morphisms as maps; isometry of objects
forgets-to: quadratic-modules.forget quadratic-modules.polar
parallel-routes: forget against 032.forget after polar: cell quadratic-modules.polar-carrier (identity)


### quadratic-modules.quadratic-map
kind: constructor
statement: A map q: M → W with q(rx) = r²q(x) and bilinear polar form. Quad(M,W) is an R-module, contravariant in M and covariant in W.
as-functor: Functor Quad: Mod_R^op × Mod_R → Mod_R; the category is the category of elements of Quad(−,W).
why: none
origin: native
compute: For M free on e_i: values q(e_i) and b_q(e_i,e_j), i<j; for M presented, check relations.
engines: Sage: QuadraticForm (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib QuadraticMap ; lean-categories LeanCategories.Modules.Quadratic.Valued.QuadModuleCat (the category), LeanCategories.Modules.Quadratic.Valued.quadraticMaps (contravariant functor of M, values in sets)
needs: 025.hom-module
test: q(x,y) = xy on ℤ² has b_q(e_1,e_2) = 1. not: q(x) = |x| on ℤ is quadratic.
from:  ; Mathlib LinearAlgebra/QuadraticForm/Basic, spec 003 FR-006

### quadratic-modules.forget
kind: functor
statement: (M,q) ↦ M, faithful and a discrete fibration: for f: K → M the lift is (K, q∘f). Submodules carry the restriction.
as-functor: QuadMod(R,W) → Mod_R.
why: none
origin: native
compute: Composition.
engines: none
formal: mathlib QuadraticMap.restrict
needs: quadratic-modules.quadratic-map
test: Restricting xy to ℤ(1,1) gives x². not: the restriction of an anisotropic form can be isotropic.
from:  ; Mathlib QuadraticMap.comp

### quadratic-modules.representing-module
kind: universal
statement: Γ_2(M), the degree-2 divided power module, with γ: M → Γ_2(M), x ↦ x^{[2]}, universal: Quad(M,W) ≅ Hom_R(Γ_2(M),W). For M free on (e_i), i in an ordered set, Γ_2(M) is free on e_i^{[2]} and e_ie_j (i<j).
as-functor: Left adjoint description: Γ_2: Mod_R → Mod_R represents Quad(M,−); commutes with base change (Roby).
why: none
origin: native
compute: Presentation from a presentation of M.
engines: none
formal: mathlib DividedPowerAlgebra (the whole algebra) ; new its degree 2 part and the universal property for quadratic maps
needs: quadratic-modules.quadratic-map
test: Γ_2(ℤ²) ≅ ℤ³. not: Γ_2(M) ≅ Sym²(M) naturally over ℤ: x^{[2]} ↦ ½x² is not integral.
from:  ; spec 003 FR-006 Γ_2 representability

### quadratic-modules.polar
kind: functor
statement: P(q) = b_q, symmetric with b_q(x,x) = 2q(x) (alternating if 2W = 0); P: QuadMod(R,W) → Sym(R,W) ⊂ BilinModule(R,W), identity on maps. ker P on Quad(M,W) = {q additive}; P is injective if W has no 2-torsion.
as-functor: Faithful functor; on Quad(M,W) a linear natural transformation.
why: no 2-torsion: truth, x² and 0 over 𝔽_2 on 𝔽_2 have the same polar form 0
origin: native
compute: Polarize.
engines: Sage: QuadraticForm.bilinear_map (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib QuadraticMap.polarBilin, QuadraticMap.polarBilin_injective (2 a unit of R)
needs: quadratic-modules.quadratic-map 032.symmetric
test: P(x²) = 2xy. not: P(xy) = 0 over 𝔽_2.
from: m:forms:bilinear_map ; spec 003 FR-006 P

### quadratic-modules.polar-carrier
kind: cell
statement: forget = 032.forget ∘ P with identity components.
as-functor: Invertible 2-cell of functors QuadMod(R,W) → Mod_R.
why: none
origin: native
compute: Identity.
engines: none
formal: new (definitional)
needs: quadratic-modules.polar quadratic-modules.forget
test: At xy on ℤ² it is id. not: the components are multiplication by 2.
from:  ; category structure

### quadratic-modules.diagonal
kind: functor
statement: D(b)(x) = b(x,x); D: BilinModule(R,W) → QuadMod(R,W), identity on maps. P D(b) = b + bᵗ, D P(q) = 2q; so on symmetric forms PD = 2 = DP. If M is projective D: Bil(M,W) → Quad(M,W) is surjective with kernel the alternating forms.
as-functor: Functor; for projective M an exact sequence 0 → Alt(M,W) → Bil(M,W) → Quad(M,W) → 0.
why: projective: truth, on M = 𝔽_2 over R = ℤ/4 with W = ℤ/4 the map q(x) = x² (x = 0,1) is quadratic and Bil(M,W) has only 0 and 2xy
origin: native
compute: Evaluate; a preimage of q is the upper triangular form.
engines: none
formal: mathlib LinearMap.BilinMap.toQuadraticMap, LinearMap.BilinMap.toQuadraticMap_surjective (M free) ; new the exact sequence for projective M
needs: quadratic-modules.polar 032.alternating
test: D([[0,1],[0,0]]) = xy. not: every q over ℤ is D(b) with b symmetric: xy is not.
from:  ; spec 003 FR-006 D

### quadratic-modules.polar-image
kind: theorem
statement: For M free with basis e_i, im(P: Quad(M,W) → Sym(M,W)) = {b : b(x,x) ∈ 2W for all x} = {b : b(e_i,e_i) ∈ 2W}. If 2 is invertible on W, P is an isomorphism with inverse b ↦ ½D(b).
as-functor: Natural description of the image of quadratic-modules.polar; the inverse is a functor Sym(R,W) → QuadMod(R,W).
why: free: q is defined by choosing w_i with 2w_i = b(e_i,e_i) on a basis, which on a presented module must also respect relations; 2 invertible: truth, ⟨1⟩ over ℤ is not a polar form
origin: native
compute: Halve diagonal entries.
engines: Sage: QuadraticForm.matrix (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib QuadraticMap.associated
needs: quadratic-modules.polar quadratic-modules.diagonal
test: [[2,1],[1,2]] is the polar form of x²+xy+y². not: [[1,0],[0,1]] is a polar form over ℤ.
from:  ; spec 003 FR-006 im(P)

### quadratic-modules.quadratic-refinement
kind: method
statement: For a symmetric b on M the set Ref(b) = {q : P(q) = b} is empty or a torsor under {additive q_0 with q_0(rx) = r²q_0(x)}; for R = 𝔽_2, W = 𝔽_2 and b alternating on V it is a torsor under V^*.
as-functor: Fibre of P, contravariant in (M,b).
why: no hypothesis for the torsor statement; for 𝔽_2 finiteness of V is only needed to count: 2^{dim V} refinements
origin: native
compute: Linear algebra over the ground ring.
engines: none
formal: new (kernel of .polar)
needs: quadratic-modules.polar-image
test: The hyperbolic plane over 𝔽_2 has 4 refinements: 3 of Arf invariant 0 and 1 of Arf invariant 1. not: every symmetric b has a refinement.
from:  ; spec 003 FR-006 Ref(b)

### quadratic-modules.unique-refinement
kind: theorem
statement: Let 2 be injective on W. For every R-module M the polar map Quad(M,W)→Sym(M,W) is injective with image {b : b(x,x)∈2W for all x∈M}, and the quadratic map with polar form b is q(x)=½b(x,x), where ½w is the unique element w' with 2w'=w.
as-functor: a natural isomorphism between Quad(−,W) and the subfunctor of even symmetric forms of Sym(−,W).
why: 2 injective on W: over 𝔽_2 the form b=0 on 𝔽_2 has the two refinements 0 and x².
origin: derived quadratic-modules.polar quadratic-modules.quadratic-refinement
compute: for M free with a basis: divide the diagonal of the Gram matrix by 2
engines: none
formal: mathlib QuadraticMap.polarBilin_injective (2 a unit of R), QuadraticMap.associated (½b, 2 invertible) ; new the case where 2 is only injective on W, with the image
needs: quadratic-modules.polar quadratic-modules.quadratic-refinement
test: over ℤ the form with Gram matrix [[2,1],[1,2]] has the unique refinement x²+xy+y². not: over 𝔽_2 every alternating form has exactly one refinement.
from: ; lean-categories #262

### quadratic-modules.orthogonal-sum
kind: functor
statement: (M,q)⊥(M',q') = (M⊕M', q(x)+q'(x')); maps out are pairs of isometries with orthogonal images for the polar form. Also for arbitrary families.
as-functor: Symmetric monoidal structure, preserved by P, D and forget.
why: none
origin: native
compute: Concatenate coefficients.
engines: Sage: GenusSymbol_global_ring.direct_sum (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/genera/genus.html)
formal: mathlib QuadraticMap.prod, QuadraticMap.pi (finite families), QuadraticMap.polar_prod
needs: quadratic-modules.quadratic-map
test: x² ⊥ y² = x²+y². not: ⊥ is a coproduct.
from: m:forms:direct_sum

### quadratic-modules.base-change
kind: functor
statement: For q: R → S and (M,Q) there is a unique quadratic map Q_S: S⊗M → S⊗W over S with Q_S(1⊗x) = 1⊗Q(x) (Roby); Q_S(Σs_i⊗x_i) = Σs_i²⊗Q(x_i) + Σ_{i<j}s_is_j⊗b_Q(x_i,x_j).
as-functor: Pseudofunctorial in S; the induced isomorphism is S⊗Γ_2(M) ≅ Γ_2(S⊗M).
why: none
origin: native
compute: Apply the homomorphism to coefficients.
engines: Sage: QuadraticForm.change_ring (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: lean-categories QuadraticMap.baseChange' (any commutative rings and modules), QuadraticMap.baseChange'_tmul, QuadraticMap.baseChangePolar ; mathlib QuadraticForm.baseChange (2 invertible) ; new uniqueness without 2 invertible
needs: quadratic-modules.representing-module 025.extension-of-scalars
test: x²+xy+y² over ℤ stays anisotropic over 𝔽_2. not: base change preserves zero radicals: 2xy along ℤ → 𝔽_2 is 0.
from: m:forms:change_ring ; spec 003 FR-006 Roby base change

### quadratic-modules.change-value
kind: functor
statement: For α: W → W', (M,q) ↦ (M,αq); αP(q) = P(αq).
as-functor: W ↦ QuadMod(R,W) is a functor Mod_R → Cat, commuting with P, D.
why: none
origin: native
compute: Compose.
engines: none
formal: mathlib LinearMap.compQuadraticMap, LinearMap.compQuadraticMap_polar ; lean-categories LeanCategories.Modules.Quadratic.Valued.quadraticValueFibers (the functor Mod_R → Cat)
needs: quadratic-modules.quadratic-map
test: x² over ℤ along ℤ → ℤ/2 is additive. not: change of value preserves the radical.
from:  ; spec 003 FR-006

### quadratic-modules.tensor
kind: functor
statement: (M,b)⊗(N,q) for b symmetric bilinear and q quadratic is the quadratic form on M⊗N with (b⊗q)(x⊗y) = b(x,x)q(y) and polar form b⊗P(q). Two quadratic forms have a product with polar form P(q)⊗P(q') only after a factor 2, i.e. P(q)⊗q'.
as-functor: Action of the monoidal category Sym(R,R) on QuadMod(R,W).
why: no hypothesis on 2: this is why the first factor is bilinear
origin: native
compute: Coefficients.
engines: none
formal: mathlib QuadraticForm.tmul (2 invertible)
needs: quadratic-modules.polar 032.tensor-product
test: ⟨2⟩⊗(xy) = 2xy. not: q⊗q' with (q⊗q')(x⊗y) = q(x)q'(y) and polar form P(q)⊗P(q'): for x²⊗y² the polar forms are 2 and 4.
from:  ; Mathlib QuadraticForm/TensorProduct

### quadratic-modules.radical
kind: universal
statement: rad(P(q)) = M^⊥ and the quadratic radical Rad(q) = {x ∈ M^⊥ : q(x) = 0}, a submodule when q|_{M^⊥} is additive, which always holds. q descends uniquely to M/Rad(q).
as-functor: Functor on Core; M ↦ M/Rad(q) is left adjoint to the inclusion of forms with zero quadratic radical among surjective isometries.
why: none
origin: native
compute: Kernel, then the zero set of a Frobenius-semilinear map if 2 = 0.
engines: none
formal: mathlib QuadraticMap.radical, QuadraticMap.le_radical_iff (q descends to M/N iff N ≤ Rad(q)) ; new the adjunction
needs: quadratic-modules.polar 032.radicals
test: Over 𝔽_2: x²+yz has polar radical ⟨e_1⟩ and quadratic radical 0. not: Rad(q) = M^⊥ in characteristic 2.
from: m:forms:is_zero_singular m:forms:is_zero_nonsingular

### quadratic-modules.regular
kind: decision
statement: (M,q), M finite projective, W = R: regular (nonsingular) iff P(q) is perfect; semiregular of odd rank n iff its half-discriminant is a unit. Anisotropic iff q(x) = 0 ⇒ x = 0.
as-functor: Full subcategories stable under base change (regular, semiregular).
why: finite projective: truth, perfection needs M ≅ M**; semiregular: truth, over 𝔽_2 no odd-rank form is regular, x² is semiregular
origin: native
compute: Determinant of the polar matrix; half-determinant polynomial for odd n.
engines: none
formal: lean-categories LeanCategories.Modules.Quadratic.Valued.QuadModuleCat.IsPerfect ; mathlib QuadraticMap.Anisotropic ; new semiregular forms and the half-discriminant
needs: quadratic-modules.polar 031.perfect
test: xy is regular over ℤ. not: x² is regular over ℤ, though semiregular.
from: m:forms:is_anisotropic m:forms:is_zero

### quadratic-modules.isotropic
kind: decision
statement: A vector x ≠ 0 with q(x) = 0; q is isotropic iff one exists. A submodule S is totally singular iff q|_S = 0. If S is a totally singular direct summand of a regular form then H(S) = S⊕S* embeds as an orthogonal summand.
as-functor: Subfunctor of points M ∖ 0; singular submodules are stable under isometries.
why: regular: truth, for x² + 0·y² the vector e_2 does not lie in a hyperbolic plane
origin: native
compute: Arithmetic base only: quadratic-spaces.isotropic.
engines: none
formal: mathlib QuadraticMap.not_anisotropic_iff_exists ; new totally singular submodules and the hyperbolic summand
needs: quadratic-modules.radical quadratic-modules.regular
test: e is singular in xy. not: in characteristic 2 b_q(x,x) = 0 implies q(x) = 0.
from: m:forms:is_isotropic

### quadratic-modules.hyperbolic
kind: constructor
statement: H(P) = (P⊕P*, q(x,ℓ) = ℓ(x)), regular for P finite projective, with polar form 032.hyperbolic(P). H(P⊕Q) ≅ H(P)⊥H(Q); (M,q)⊥(M,−q) ≅ H(M) for q regular.
as-functor: Functor Core(projective modules) → QuadMod(R,R).
why: finite projective: truth, as 032.hyperbolic; regular: truth, for q = x² over ℤ the sum x²−y² has polar form diag(2,−2)
origin: native
compute: Block coefficients.
engines: Sage: HyperbolicPlane_quadratic_form (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/all.html)
formal: mathlib QuadraticForm.dualProd
needs: quadratic-modules.regular 032.hyperbolic
test: H(R) = xy. not: x²−y² ≅ xy over ℤ.
from: m:forms:is_hyperbolic

### quadratic-modules.isometry-group
kind: constructor
statement: O(M,q) = Aut in QuadMod(R,W) ≤ O(M,P(q)), equal if W has no 2-torsion. For M finite projective the special subgroup is the kernel of det when 2 is a non-zero-divisor and the kernel of the Dickson invariant for regular even rank in general.
as-functor: Functor Core → Groups; compatible with base change.
why: no 2-torsion: truth, over 𝔽_2, |O(xy)| = 2 and |Sp_2(𝔽_2)| = 6
origin: native
compute: Finite groups: orders by formula and generators; orthogonal groups over fields by reflections (Cartan–Dieudonné).
engines: Magma: AutomorphismGroup (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action)
formal: mathlib QuadraticMap.IsometryEquiv (the set of isometries) ; lean-categories LeanCategories.Lattices.Valued.instGroupIsometryEquiv (group structure, real quadratic forms only) ; new the group in general and the special subgroup and the Dickson invariant
needs: quadratic-modules.polar 032.isometry-group
test: O(xy over ℤ) ≅ (ℤ/2)². not: O(M,q) = O(M,P(q)) in characteristic 2.
from: m:forms:orthogonal_group

### quadratic-modules.clifford-algebra
kind: universal
statement: Cl(M,q) for W = R: the associative algebra with linear j: M → Cl, j(x)² = q(x), universal among such maps. It is ℤ/2-graded with even part Cl_0, has the grading involution, reversal, Cl(M⊥M') ≅ Cl(M) ⊗̂ Cl(M'), Cl(q_S) ≅ S⊗Cl(q); for M free of rank n free of rank 2^n.
as-functor: Functor QuadMod(R,R) → superalgebras, left adjoint style: algebra maps Cl → A ↔ linear f with f(x)² = q(x).
why: none
origin: native
compute: Structure constants on ordered products of basis vectors.
engines: Sage: CliffordAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/clifford_algebra.html)
formal: mathlib CliffordAlgebra.lift
needs: quadratic-modules.quadratic-map 075.free-algebra
test: Cl(0) = Λ(M); Cl(−x² over ℝ) = ℂ. not: Cl(x² over ℝ) = ℂ (it is ℝ×ℝ).
from:  ; Mathlib CliffordAlgebra

### quadratic-modules.pfister
kind: constructor
statement: ⟨⟨a_1,…,a_k⟩⟩ = ⊗⟨1,−a_i⟩ over a field of characteristic ≠ 2, of dimension 2^k; it is isotropic iff hyperbolic, and round: a represented nonzero value c satisfies cφ ≅ φ.
as-functor: Function on k-tuples of square classes to Core(quadratic spaces), symmetric in the a_i.
why: field with 2 ≠ 0: truth, ⟨1,−a⟩ degenerates otherwise and roundness uses multiplicativity of norm forms
origin: native
compute: Tensor product of binary forms.
engines: Sage: DiagonalQuadraticForm (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/all.html)
formal: new (tensor products of ⟨1,−a⟩)
needs: quadratic-modules.tensor quadratic-spaces.space
test: ⟨⟨−1,−1⟩⟩ = ⟨1,1,1,1⟩. not: ⟨1,1,1⟩ is a Pfister form.
from:  ; Pfister forms
