# quadratic-spaces: Nondegenerate quadratic spaces over fields
objects: (V,b), V a finite-dimensional vector space over a field K, b symmetric and nondegenerate with values in K, char K ≠ 2 unless an item says otherwise (then (V,q) with q regular or semiregular)
morphisms: K-linear isometric maps, automatically injective
kind: both-none
paired-with: based-quadratic-modules over K
equality: isometry of objects is the main relation, decided by complete invariants over finite, local and global fields; equality of vectors as in K
forgets-to: quadratic-spaces.to-forms quadratic-spaces.to-quadratic
parallel-routes: b ↦ q against q ↦ b: cell quadratic-spaces.bilinear-quadratic (mutually inverse equivalences)


### quadratic-spaces.space
kind: constructor
statement: (V,b) with λ_b: V → V* bijective; for a Gram matrix G ∈ Sym_n(K), det G ≠ 0.
as-functor: Full subcategory of BilinModule(K,K).
why: finite-dimensional: truth, for infinite dimension λ_b is never bijective (dim V* > dim V); field, char ≠ 2: separates b and q
origin: native
compute: Determinant.
engines: Sage: QuadraticSpace (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module.html); Hecke: quadratic_space (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/Zgenera.md)
formal: mathlib LinearMap.BilinForm.Nondegenerate
needs: 032.form 031.perfect
test: (ℚ²,diag(1,−1)) is a space. not: (ℚ²,diag(1,0)) is one.
from: m:forms:QuadraticSpace m:forms:FreeQuadraticModule_ambient_field m:forms:FreeQuadraticModule_generic_field m:forms:FreeQuadraticModule_submodule_field

### quadratic-spaces.to-forms
kind: functor
statement: Inclusion of quadratic spaces in BilinModule(K,K) as the symmetric perfect forms on finite-dimensional spaces, char K ≠ 2.
as-functor: Fully faithful; preserves ⊥ and ⊗ of forms.
why: none
origin: native
compute: Identity on data.
engines: none
formal: mathlib LinearMap.BilinForm.Nondegenerate
needs: quadratic-spaces.space 032.form
test: ⟨1⟩⊥⟨−1⟩ ↦ the form with Gram matrix diag(1,−1). not: the zero form on K is in the image.
from:  ; category structure

### quadratic-spaces.to-quadratic
kind: functor
statement: (V,b) ↦ (V, q(x) = ½b(x,x)), with inverse q ↦ polar form.
as-functor: Isomorphism onto regular quadratic modules on finite-dimensional K-spaces.
why: 2 ≠ 0 in K: truth, x² over 𝔽_2 has polar form 0
origin: native
compute: Halving.
engines: none
formal: mathlib QuadraticMap.associated
needs: quadratic-spaces.space quadratic-modules.regular
test: diag(2,2) ↦ x²+y². not: ⟨1⟩ ↦ x².
from:  ; category structure

### quadratic-spaces.bilinear-quadratic
kind: cell
statement: polar∘quadratic-spaces.to-quadratic = id and quadratic-spaces.to-quadratic∘polar = id on objects and maps.
as-functor: Two invertible 2-cells with identity components.
why: none
origin: native
compute: Identity.
engines: none
formal: mathlib QuadraticMap.associated
needs: quadratic-spaces.to-quadratic
test: At ⟨2⟩ both composites return ⟨2⟩. not: x ↦ b(x,x) followed by polar is the identity (it is 2b).
from:  ; spec 003 FR-006

### quadratic-spaces.diagonalize
kind: universal
statement: Every (V,b) has an orthogonal basis: V ≅ ⟨a_1,…,a_n⟩, a_i ∈ K^×, with transformation matrix. Not canonical; any two diagonalizations are linked by a chain of changes in two entries (Witt chain equivalence).
as-functor: Multivalued choice of orthogonal basis; no functor to based spaces.
why: char ≠ 2: truth, the alternating plane over 𝔽_2 has no orthogonal basis
origin: native
compute: Symmetric Gaussian elimination with a step x+y when all diagonal entries vanish.
engines: Sage: QuadraticForm.rational_diagonal_form (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: orthogonal_basis (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md); PARI: qfgaussred (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: mathlib LinearMap.BilinForm.exists_orthogonal_basis, QuadraticForm.equivalent_weightedSumSquares_units_of_nondegenerate' (V ≅ ⟨a_1,…,a_n⟩ with a_i units, nondegenerate) ; new for Witt chain equivalence
needs: quadratic-spaces.space 032.perfect-splitting
test: [[0,1],[1,0]] over ℚ ≅ ⟨2,−½⟩. not: the entries a_i are invariants of V.
from: m:forms:rational_diagonal_form

### quadratic-spaces.determinant
kind: method
statement: d(V) = a_1⋯a_n ∈ K^×/K^{×2}, and disc(V) = (−1)^{n(n−1)/2}d(V), an invariant with disc(H) = 1.
as-functor: Monoid homomorphism π_0(spaces,⊥) → K^×/K^{×2} for d; disc is a homomorphism on the even-dimensional classes of the Witt group.
why: none
origin: derived 032.determinant-line quadratic-spaces.to-forms
compute: Determinant, then square class.
engines: Hecke: discriminant (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md); Sage: QuadraticFormLocalRepresentationConditions.squareclass_vector (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form__local_representation_conditions.html)
formal: lean-categories LeanCategories.Lattices.Valued.finiteFormDeterminantSquareClass ; new for the signed discriminant
needs: 032.determinant-line quadratic-spaces.squareclass
test: d(⟨2,3⟩) = 6. not: disc(U) = −1.
from: m:forms:squareclass_vector m:forms:discriminant

### quadratic-spaces.squareclass
kind: method
statement: For a field K the group K^×/K^{×2} and the class of a: finite field (char ≠ 2) order 2; ℚ_p order 4 (p odd), 8 (p = 2), ℝ order 2; ℚ: free 𝔽_2-module on −1 and primes. u ∈ ℤ_p^× is a square iff (u/p) = 1, resp. u ≡ 1 mod 8. The quadratic defect of a is the ideal ∩_x (a−x²)ℤ_p; it is 0 iff a is a square.
as-functor: Functor from fields to 𝔽_2-vector spaces.
why: char ≠ 2: truth, in characteristic 2 squares form a subfield and the counts differ
origin: native
compute: Valuation and residue symbol; factorization for global fields.
engines: Hecke: is_local_square, quadratic_defect (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Misc.jl)
formal: lean-categories LeanCategories/Lattices/Valued/LocalInvariants.lean:22 (FieldSquareClass, K^×/K^{×2}), LeanCategories/Lattices/Valued/PadicHilbert.lean:92 (squares of p-adic units, p odd), LeanCategories/Lattices/Valued/DyadicSquares.lean:96 (p = 2: 1 mod 8) ; new for the orders of the groups, ℚ and the quadratic defect
needs: 023.fraction-field
test: 17 is a square in ℚ_2, −1 is not in ℚ_3. not: 5 is a square in ℚ_2.
from: cap:quadratic.padic-squares

### quadratic-spaces.hilbert-symbol
kind: method
statement: For a local field K, char ≠ 2, (a,b) = 1 if z² = ax²+by² has a nonzero solution, else −1. A nondegenerate symmetric bilinear pairing on K^×/K^{×2} with (a,−a) = 1 = (a,1−a). Over a global field ∏_v (a,b)_v = 1, with almost all factors 1.
as-functor: Pairing K^×/K^{×2} ⊗ K^×/K^{×2} → {±1}, natural for isomorphisms of local fields.
why: local: truth, over ℚ solvability is not bilinear in (a,b); char ≠ 2: Artin–Schreier theory replaces it
origin: native
compute: Closed formulas at p odd, p = 2, ∞; at primes over 2 of number fields by solving mod 4𝔭.
engines: PARI: hilbert (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html); Hecke: hilbert_symbol (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/number_fields/elements.md); Sage: hilbert_symbol (https://doc.sagemath.org/html/en/reference/rings_standard/sage/arith/all.html)
formal: lean-categories LeanCategories.Lattices.Valued.hilbertSymbol ; new for bilinearity and nondegeneracy over a local field
needs: quadratic-spaces.squareclass
test: (−1,−1)_2 = −1 = (−1,−1)_∞, and 1 elsewhere. not: (2,3)_3 = 1.
from: cap:quadratic.hilbert-symbol ; spec 003 FR-026

### quadratic-spaces.hilbert-realization
kind: method
statement: Given a ∈ ℚ^× and signs ε_v, almost all 1, there is b with (a,b)_v = ε_v for all v iff ∏ε_v = 1 and ε_v = 1 whenever a ∈ ℚ_v^{×2}. The same over number fields. Without a: a pair (a,b) exists iff ∏ε_v = 1.
as-functor: Image description of the map b ↦ ((a,b)_v)_v.
why: product 1: truth, reciprocity; almost all 1: truth
origin: native
compute: Chinese remaindering plus one auxiliary prime.
engines: Sage: hilbert_conductor_inverse (https://doc.sagemath.org/html/en/reference/rings_standard/sage/arith/all.html)
formal: new (reciprocity ; Dirichlet's theorem is in Mathlib: Nat.forall_exists_prime_gt_and_eq_mod)
needs: quadratic-spaces.hilbert-symbol
test: Signs −1 exactly at 2 and ∞ are realized by (−1,−1). not: signs −1 exactly at 2 are realized.
from: cap:quadratic.hilbert-symbol-realization

### quadratic-spaces.hasse-invariant
kind: method
statement: s(⟨a_1..a_n⟩) = ∏_{i<j}(a_i,a_j)_v ∈ {±1}, independent of the diagonalization; O'Meara's variant is ∏_{i≤j}, equal to s·∏_i(a_i,a_i) = s·(d,−1). s(V⊥W) = s(V)s(W)(dV,dW). The Hasse conductor is the product of primes with s_p = −1.
as-functor: Function on π_0(spaces over a local field), a twisted homomorphism.
why: local: truth, values use quadratic-spaces.hilbert-symbol
origin: native
compute: Diagonalize, evaluate symbols at p | 2∏a_i.
engines: Hecke: hasse_invariant (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/Zgenera.md); Sage: QuadraticForm.hasse_invariant, QuadraticForm.hasse_invariant__OMeara, QuadraticForm.hasse_conductor (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: lean-categories LeanCategories/Lattices/Valued/HasseInvariance.lean:323 (hasseMinkowskiInvariant), :328 (independence of the diagonalization), LeanCategories/Lattices/Valued/Hasse.lean:28 (hilbertSymbol; bilinear over ℝ and all ℚ_p) ; new for other local fields, s(V⊥W) and the Hasse conductor
needs: quadratic-spaces.hilbert-symbol quadratic-spaces.diagonalize
test: s_2(⟨−1,−1⟩) = −1. not: s is multiplicative for ⊥.
from: m:forms:hasse_invariant m:forms:hasse_invariant__OMeara m:forms:hasse_conductor ; spec 003 FR-026 Hasse invariant

### quadratic-spaces.clifford-invariant
kind: method
statement: c(V) ∈ Br(K)[2]: the class of Cl(V) for n even and of Cl_0(V) for n odd (Witt invariant); over a local field it is s(V) times an explicit symbol in −1 and d depending on n mod 8. Its conductor is the product of ramified primes.
as-functor: Function on π_0; a homomorphism I²(K) → Br(K)[2] on the square of the fundamental ideal.
why: char ≠ 2: the formula in Hilbert symbols; the class exists for regular forms in every characteristic
origin: native
compute: Hilbert symbols; structure of Cl.
engines: Sage: QuadraticForm.clifford_invariant, QuadraticForm.clifford_conductor (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: witt_invariant (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md)
formal: mathlib CliffordAlgebra.even (the algebra; its Brauer class is new)
needs: quadratic-spaces.hasse-invariant quadratic-modules.clifford-algebra
test: For ⟨1,1,1⟩ over ℝ: Cl_0 = ℍ, c = −1. not: c(H) = −1.
from: m:forms:clifford_invariant m:forms:clifford_conductor

### quadratic-spaces.signature
kind: method
statement: For an ordered field (K,≤): (r,s) = numbers of positive and negative a_i, independent of the diagonalization (Sylvester). V is positive definite iff s = 0. For a number field one pair for each real place.
as-functor: Homomorphism π_0(spaces,⊥) → ℕ² for each ordering of K.
why: ordering: truth, ⟨1⟩ ≅ ⟨−1⟩ over ℚ(i)
origin: native
compute: Signs of leading minors, or Descartes' rule on the characteristic polynomial, certified in real embeddings.
engines: Hecke: signature_tuple (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Sage: QuadraticForm.signature_vector, QuadraticForm.compute_definiteness, QuadraticForm.compute_definiteness_string_by_determinants (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); PARI: qfsign (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: mathlib QuadraticForm.equivalent_signType_weighted_sum_squared
needs: quadratic-spaces.diagonalize
test: sig(U) = (1,1). not: sig of ⟨1,2⟩ is (1,1).
from: m:forms:signature m:forms:signature_vector ; spec 003 FR-027

### quadratic-spaces.definite
kind: decision
statement: (V,b) over an ordered field is positive definite, negative definite, or indefinite, the cases being exclusive for V ≠ 0. If all leading principal minors d_i of a Gram matrix are nonzero (d_0 = 1), these are the cases where all, none, or some but not all quotients d_i/d_{i−1} are positive. Semidefinite forms allow a radical.
as-functor: Predicates on π_0, functions of quadratic-spaces.signature.
why: ordering: as quadratic-spaces.signature; d_i ≠ 0: the hyperbolic plane [[0,1],[1,0]] has d_1 = 0
origin: derived quadratic-spaces.signature quadratic-spaces.diagonalize
compute: Leading minors after pivoting.
engines: Sage: TernaryQF.is_definite, BinaryQF.is_indefinite, BinaryQF.is_positive_definite, BinaryQF.is_negative_definite (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/ternary_qf.html); Magma: IsPositiveDefinite (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: mathlib QuadraticMap.PosDef
needs: quadratic-spaces.signature
test: [[2,1],[1,2]] is positive definite. not: [[1,2],[2,1]] is.
from: m:forms:compute_definiteness m:forms:compute_definiteness_string_by_determinants m:forms:is_definite m:forms:is_indefinite m:forms:is_negative_definite m:forms:is_positive_definite

### quadratic-spaces.witt-decomposition
kind: universal
statement: V ≅ H^{⊥i} ⊥ V_an with V_an anisotropic; i = dimension of maximal totally isotropic subspaces (Witt index), V_an unique up to isometry.
as-functor: i and [V_an] are functions on π_0; the splitting itself is a multivalued choice.
why: K field and b nondegenerate: truth, over ℤ ⟨1,−1⟩ has no hyperbolic summand; for degenerate forms split the radical first
origin: native
compute: Repeated isotropic vectors.
engines: Hecke: _maximal_isotropic_subspace (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Quad/Spaces.jl)
formal: lean-categories LeanCategories/ForMathlib/QuadraticMapHyperbolicPlane.lean:64 (IsHyperbolic, planes), LeanCategories/Modules/Bilinear/Valued/Witt.lean:59 (IsLagrangian), :68 (IsAnisotropic) ; new for the decomposition and the Witt index
needs: quadratic-spaces.isotropic quadratic-spaces.witt-cancellation 032.hyperbolic
test: ⟨1,−1,2⟩ ≅ H ⊥ ⟨2⟩. not: the Witt index is additive for ⊥.
from:  ; spec 003 FR-034 Witt index

### quadratic-spaces.witt-cancellation
kind: theorem
statement: V⊥W ≅ V'⊥W ⇒ V ≅ V'. Extension: every isometry between subspaces of V extends to O(V). Hence O(V) acts transitively on totally isotropic subspaces of given dimension.
as-functor: Injectivity of −⊥W on π_0.
why: field, nondegenerate: truth, over ℤ cancellation fails (034.orthogonal-sum); char ≠ 2 or regular q: truth, for symmetric bilinear forms over 𝔽_2: H⊥⟨1⟩ ≅ ⟨1,1,1⟩
origin: native
compute: Constructive by reflections.
engines: Hecke: _witts_theorem (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Quad/Spaces.jl)
formal: lean-categories LeanCategories/ForMathlib/WittCancellation.lean:114 (isometryEquivOfProdLineForm, cancels a line ⟨a⟩ with a ≠ 0; char ≠ 2), LeanCategories/ForMathlib/QuadraticReflection.lean:118 (exists_isometryEquiv_apply_eq, extension for one vector with q(u) ≠ 0) ; new for general W (induction over a diagonalization) and for the extension of isometries of subspaces
needs: quadratic-spaces.reflections
test: ⟨1,1⟩⊥⟨3⟩ ≅ ⟨2,2⟩⊥⟨3⟩ over ℚ. not: cancellation holds for symmetric bilinear spaces over 𝔽_2.
from:  ; Witt's theorem

### quadratic-spaces.witt-ring
kind: functor
statement: W(K): classes of spaces modulo hyperbolic ones, sum ⊥, product ⊗; anisotropic spaces represent each class once. Augmentation dim mod 2 has kernel I(K), I/I² ≅ K^×/K^{×2} by disc, and Grothendieck–Witt ring GW(K) with W = GW/(H).
as-functor: Functor from fields to commutative rings; for K ⊂ L the restriction W(K) → W(L).
why: field: for rings use 032.metabolic classes
origin: native
compute: Compare anisotropic parts.
engines: Macaulay2: makeGWClass, getAnisotropicPart (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/A1BrouwerDegrees/html/index.html)
formal: lean-categories LeanCategories/Modules/Quadratic/Valued/WittRingData.lean:135 (QuadraticWittClass; sum, negative, product on representatives) ; new for the ring structure, I(K), the discriminant and GW(K)
needs: quadratic-spaces.witt-decomposition 032.tensor-product
test: W(ℝ) = ℤ, W(𝔽_3) = ℤ/4, W(ℂ) = ℤ/2. not: W(𝔽_5) ≅ ℤ/4 (it is 𝔽_2[ε]).
from:  ; Witt ring

### quadratic-spaces.isotropic
kind: decision
statement: Decide whether x ≠ 0 with b(x,x) = 0 exists, and find one. Finite fields: always for n ≥ 3; local nonarchimedean: always for n ≥ 5, n = 2: disc = 1, n = 3: s = (−1,−d), n = 4: d ≠ 1 or s = (−1,−1); ℝ: indefinite.
as-functor: Nonemptiness of the projective quadric's K-points.
why: per field: truth, u-invariants 2, 4 of finite and local fields
origin: native
compute: Global fields: quadratic-spaces.hasse-minkowski, then lattice reduction for a solution.
engines: Hecke: is_isotropic, is_isotropic_with_vector (https://github.com/thofma/Hecke.jl/blob/master/docs/src/tutorials/quaternion.md); PARI: qfsolve (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html); Sage: QuadraticForm.is_isotropic, QuadraticForm.is_anisotropic, QuadraticForm.anisotropic_primes (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib QuadraticMap.Anisotropic (the predicate) ; new for the decision
needs: quadratic-spaces.hasse-invariant quadratic-spaces.hasse-minkowski
test: x²+y²−3z² is anisotropic over ℚ (at 3). not: x²+y²−2z² is.
from: m:forms:is_isotropic m:forms:is_anisotropic m:forms:anisotropic_primes ; spec 003 FR-034 isotropic vectors

### quadratic-spaces.parametrize-quadric
kind: method
statement: If V of dimension n ≥ 3 has an isotropic x_0, the isotropic lines of V other than those in x_0^⊥ correspond to points of an affine space of dimension n−2; for n = 3 the conic is ≅ ℙ¹ by a polynomial parametrization of degree 2.
as-functor: Isomorphism of pointed quadrics with projective line for n = 3; birational in general.
why: K-point given: truth, an anisotropic conic is not ≅ ℙ¹ over K
origin: native
compute: Projection from x_0.
engines: PARI: qfparam (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: new (stereographic projection)
needs: quadratic-spaces.isotropic
test: x²+y²−z²: (1−t²,2t,1+t²). not: x²+y²+z² over ℚ has a parametrization.
from:  ; PARI qfparam

### quadratic-spaces.local-classification
kind: theorem
statement: Over a nonarchimedean local field, char ≠ 2, spaces are classified by (n,d,s); all triples occur except s = −1 for n = 1 and s = −1 for n = 2, d = −1 (H is the only space with n = 2, d = −1). Over a finite field by (n,d); over ℝ by (r,s); over ℂ by n.
as-functor: Bijection from π_0 to invariants.
why: the field: truth, over ℚ (n,d,s) at one place does not suffice
origin: native
compute: Compare invariants.
engines: Hecke: is_isometric (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.hasseMinkowskiInvariant (the invariant) ; new for the classification
needs: quadratic-spaces.hasse-invariant quadratic-spaces.determinant quadratic-spaces.witt-cancellation
test: ⟨1,1⟩ ≅ ⟨3,3⟩ over ℚ_p iff (3,3)_p = 1: true at p = 5. not: they are isometric over ℚ_3.
from: m:forms:is_locally_equivalent_to ; spec 003 FR-026

### quadratic-spaces.hasse-minkowski
kind: theorem
statement: For a global field K, char ≠ 2: V is isotropic iff V_v is for all places v; V ≅ W iff V_v ≅ W_v for all v; c ∈ K^× is represented iff represented at all v.
as-functor: The functor K-spaces → ∏_v K_v-spaces is injective on π_0 and reflects isotropy.
why: global field: truth, the proof uses reciprocity and class field theory; degree 2: truth, the cubic 3x³+4y³+5z³ = 0 is solvable locally everywhere and not over ℚ
origin: native
compute: Finite set of places dividing 2∞ and the diagonal entries.
engines: Hecke: is_isometric (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Sage: QuadraticForm.is_rationally_isometric (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: new (theorem of Hasse and Minkowski)
needs: quadratic-spaces.local-classification quadratic-spaces.hilbert-symbol
test: ⟨1,1⟩ ≅ ⟨5,5⟩ over ℚ. not: ⟨1,1⟩ ≅ ⟨3,3⟩ over ℚ.
from: m:forms:is_rationally_isometric ; spec 003 FR-026

### quadratic-spaces.from-invariants
kind: constructor
statement: Over ℚ (or a number field) a space with given n, d, signatures and Hasse invariants s_p exists iff each local triple exists, d has sign (−1)^s, almost all s_p = 1 and ∏_v s_v = 1; unique up to isometry.
as-functor: Inverse of the invariant map of quadratic-spaces.hasse-minkowski on its image.
why: product formula: truth, reciprocity
origin: native
compute: Construct a diagonal form recursively with quadratic-spaces.hilbert-realization.
engines: Sage: quadratic_form_from_invariants (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/all.html); Hecke: _quadratic_form_with_invariants (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Quad/Spaces.jl)
formal: new (existence part of the classification)
needs: quadratic-spaces.hasse-minkowski quadratic-spaces.hilbert-realization
test: n = 2, d = 1, positive, s_p = 1 for p odd and s_2 = 1: ⟨1,1⟩. not: the same with s_2 = −1 alone changed.
from: m:forms:quadratic_form_from_invariants

### quadratic-spaces.represents
kind: decision
statement: V represents c ∈ K^× iff V⊥⟨−c⟩ is isotropic; V contains W iff V ≅ W⊥W' for some W'. Over a nonarchimedean local field any V with n ≥ 4 represents all c.
as-functor: Points of the affine quadric b(x,x) = c.
why: nonarchimedean: truth, ⟨1,1,1,1⟩ over ℝ misses −1; n ≥ 4: truth, the norm form of an anisotropic ternary ⟨1,1,1⟩ over ℚ_2 misses −1
origin: derived quadratic-spaces.isotropic 032.orthogonal-sum
compute: quadratic-spaces.isotropic on V⊥⟨−c⟩.
engines: Hecke: is_represented_by (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md); PARI: qfsolve (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: lean-categories LeanCategories/Lattices/Valued/HasseInvariance.lean:56 (exists_cons_of_represents: a represented a ≠ 0 splits off ⟨a⟩) ; new for the isotropy criterion, subspaces and local fields
needs: quadratic-spaces.isotropic
test: ⟨1,1⟩ over ℚ represents 5. not: ⟨1,1⟩ over ℚ represents 3.
from:  ; spec 003 FR-026

### quadratic-spaces.reflections
kind: theorem
statement: For v with b(v,v) ≠ 0 the reflection τ_v ∈ O(V), det −1. Every g ∈ O(V) is a product of at most n = dim V reflections (Cartan–Dieudonné).
as-functor: The set of anisotropic lines with conjugation action generates O(V).
why: char ≠ 2: truth, over 𝔽_2 with q hyperbolic of dimension 4 reflections do not generate O(V)
origin: native
compute: Constructive elimination.
engines: Hecke: _witts_theorem (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Quad/Spaces.jl)
formal: lean-categories LeanCategories.Lattices.Valued.finiteFormReflection, LeanCategories.Lattices.Valued.reflectionsGenerate ; new for the bound n on the number of factors
needs: quadratic-spaces.space 034.reflection
test: −1 on ⟨1,1⟩ is τ_{e_1}τ_{e_2}. not: every g ∈ SO(V) is a reflection.
from:  ; Cartan–Dieudonné

### quadratic-spaces.spinor-norm
kind: map
statement: θ: O(V) → K^×/K^{×2}, θ(τ_{v_1}⋯τ_{v_k}) = ∏ b(v_i,v_i) (with q(v) in place of b(v,v) the value changes by 2^k); a homomorphism. Kernel in SO(V): image of Spin(V) ⊂ Cl_0(V)^×; the spinor kernel O'(V) = ker θ ∩ SO(V).
as-functor: Natural transformation of group functors on Core(spaces) and field extensions; connecting map of 1 → μ_2 → Spin → SO → 1.
why: char ≠ 2: truth for the values in square classes
origin: native
compute: Factor g into reflections; or Zassenhaus' determinant formula on ker of g+1.
engines: Hecke: spinor_norm (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Quad/GenusRep.jl)
formal: lean-categories LeanCategories/Lattices/Valued/SpinorNormDescent.lean:107 (spinorNormOfNondegenerate), LeanCategories/Lattices/Valued/Spinor.lean:79 (IsSpinorNorm, value on reflections), LeanCategories/Lattices/Valued/ReflectionGeneration.lean:334 (reflections generate), :339 (uniqueness) ; new for the kernel as image of Spin(V)
needs: quadratic-spaces.reflections quadratic-spaces.squareclass quadratic-modules.clifford-algebra
test: θ(τ_{e_1}τ_{e_2}) on ⟨a,b⟩ is ab. not: θ(−1) = 1 always: on ⟨1,2⟩ it is 2.
from:  ; spec 003 FR-025 spinor norm, spinor kernel

### quadratic-spaces.arf-invariant
kind: method
statement: For char K = 2 and (V,q) regular of dimension 2m with symplectic basis (e_i,f_i): Arf(q) = Σ q(e_i)q(f_i) ∈ K/℘(K), ℘(x) = x²+x. Over 𝔽_2 it is the value taken by q on the majority of vectors; (dim, Arf) classify regular forms over finite fields.
as-functor: Homomorphism from the Witt group of regular quadratic forms to K/℘(K).
why: char 2 regular: truth, it replaces the discriminant there
origin: native
compute: Symplectic basis reduction.
engines: Hecke: arf_normal_form (https://github.com/thofma/Hecke.jl/blob/master/src/RieSrf/Reconstruction/ThetaCharacteristics.jl)
formal: lean-categories LeanCategories/ForMathlib/CharacteristicTwoArfInvariant.lean:72 (arfClass, for a given symplectic basis), LeanCategories/ForMathlib/DemocraticArfInvariant.lean:44 (majority value over 𝔽_2) ; new for the independence of the basis, the comparison and the classification
needs: quadratic-modules.regular symplectic-modules.symplectic-basis
test: Arf(xy) = 0, Arf(x²+xy+y²) = 1 over 𝔽_2. not: Arf(x²+xy+y²) = 1 over 𝔽_4.
from:  ; Arf 1941

### quadratic-spaces.finite-field-count
kind: method
statement: For K finite, |K| = k, and q regular (n even) or semiregular (n odd) on K^n: number of solutions of q(x) = c. n = 2m, c = 0: k^{2m−1}+ε(k^m−k^{m−1}), ε = ±1 the type; c ≠ 0: k^{2m−1}−εk^{m−1}; n = 2m+1, so q ≅ hyperbolic ⊥ ax²: k^{2m} for c = 0 or k even, and k^{2m}+χ(ca)k^m for c ≠ 0, k odd, χ the quadratic character. |O^ε_{2m}(k)| = 2k^{m(m−1)}(k^m−ε)∏_{i<m}(k^{2i}−1).
as-functor: Function on π_0 of regular forms over finite fields.
why: finite field: the cardinalities are finite only there
origin: native
compute: Closed formula from type and dimension.
engines: Sage: QuadraticForm.count_modp_solutions__by_Gauss_sum (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: new (Gauss sums)
needs: quadratic-spaces.local-classification quadratic-spaces.arf-invariant
test: xy = 0 over 𝔽_3 has 5 solutions. not: x²+y² = 0 over 𝔽_3 has 5 solutions (it has 1).
from: m:forms:count_modp_solutions__by_Gauss_sum

### quadratic-spaces.quaternion
kind: comparison
statement: For a,b ∈ K^× the quaternion algebra (a,b)_K has norm form ⟨⟨a,b⟩⟩ = ⟨1,−a,−b,ab⟩; (a,b)_K splits iff this form is isotropic iff ax²+by² = z² has a solution. Isomorphism of quaternion algebras ↔ isometry of norm forms.
as-functor: Functor from quaternion algebras (isomorphisms and anti-isomorphisms) to 4-dimensional spaces of discriminant 1.
why: char ≠ 2: truth, (a,b)_K has another presentation in characteristic 2
origin: native
compute: quadratic-spaces.isotropic.
engines: Sage: QuaternionAlgebra (https://doc.sagemath.org/html/en/reference/quat_algebras/sage/algebras/quatalg/all.html)
formal: mathlib QuaternionAlgebra (the algebra), Quaternion.normSq (norm only for (−1,−1)) ; new for the norm form of (a,b)_K, splitting and the correspondence
needs: quadratic-spaces.isotropic quadratic-modules.pfister
test: (−1,−1)_ℚ is ramified exactly at 2 and ∞. not: (−1,−1)_{ℚ_3} is a division algebra.
from:  ; quaternion algebras
