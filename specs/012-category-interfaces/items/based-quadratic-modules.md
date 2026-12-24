# based-quadratic-modules: Quadratic forms in chosen variables
objects: q = Σ_{i≤j} a_ij x_i x_j with a_ij ∈ R (R commutative), i.e. a quadratic module on R^n with values in R and its standard ordered basis; the zero form and degenerate forms are included
morphisms: linear substitutions A: R^m → R^n with q∘A = p, for p in m and q in n variables
kind: chosen
paired-with: quadratic-modules; functor based-quadratic-modules.forget-basis
equality: coefficientwise equality of polynomials; equivalence under GL_n(R) is a different relation (based-quadratic-modules.equivalent); decidable equality when R has it
forgets-to: based-quadratic-modules.forget-basis based-quadratic-modules.to-polynomials based-quadratic-modules.hessian
parallel-routes: Gram matrix of the polar form against Hessian of the polynomial: cell based-quadratic-modules.hessian-comparison (equality of matrices)


### based-quadratic-modules.coefficients
kind: constructor
statement: The form with coefficients (a_ij)_{i≤j}; Quad(R^n,R) is free of rank n(n+1)/2 on x_ix_j. Diagonal form Σ a_i x_i². Coefficient extraction is the inverse isomorphism.
as-functor: Isomorphism of R-modules R^{n(n+1)/2} ≅ Quad(R^n,R).
why: finite n: the polynomial has finitely many variables; quadratic-modules has no such restriction
origin: native
compute: Table lookup.
engines: Sage: QuadraticForm.coefficients, DiagonalQuadraticForm (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib QuadraticMap.weightedSumSquares (diagonal case)
needs: quadratic-modules.quadratic-map
test: (1,1,1) in 2 variables is x²+xy+y². not: its polar matrix is [[1,1],[1,1]].
from: m:forms:QuadraticForm m:forms:DiagonalQuadraticForm m:forms:coefficients m:forms:dim

### based-quadratic-modules.forget-basis
kind: functor
statement: Σ a_ij x_ix_j ↦ (R^n,q); fully faithful with essential image the quadratic modules on finite free modules.
as-functor: based-quadratic-modules(R) → QuadMod(R,R).
why: finite free: essential image, a projective nonfree module has no basis
origin: native
compute: Identity on data.
engines: none
formal: lean-categories LeanCategories/Modules/Quadratic/Valued/Based.lean:38 (coordQuadModuleToQuad, on pairs of a quadratic module and coordinates) ; mathlib QuadraticMap.basisRepr ; new for the essential image
needs: based-quadratic-modules.coefficients 054.basis
test: x²+xy+y² and x²−xy+y² have isometric images. not: they are equal forms.
from:  ; category structure

### based-quadratic-modules.to-polynomials
kind: functor
statement: q ↦ the homogeneous polynomial of degree 2 in R[x_1..x_n]; an isomorphism of Quad(R^n,R) with R[x]_2. The inverse reads a homogeneous quadratic polynomial in a chosen order of variables. A substitution A corresponds to f ↦ f∘A.
as-functor: Contravariant functor in the variables, to based polynomial rings with degree-2 elements.
why: none
origin: native
compute: Coefficient transfer.
engines: Sage: QuadraticForm.polynomial, BinaryQF.from_polynomial (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: new (sum of a_ij X_i X_j in MvPolynomial)
needs: based-quadratic-modules.coefficients 022.polynomial-ring
test: from_polynomial(x²+3xy) has a_12 = 3. not: x²+x is accepted.
from: m:forms:polynomial m:forms:from_polynomial

### based-quadratic-modules.hessian
kind: method
statement: The symmetric matrix H(q) = (b_q(e_i,e_j)) with H_ii = 2a_ii, H_ij = a_ij; q(x) = ½xᵀHx when 2 is not a zero divisor. The Gram matrix ½H exists iff all a_ij, i<j, are divisible by 2, or over R[½].
as-functor: Functor to symmetric matrices with even diagonal, A ↦ A with AᵀH(q)A = H(q∘A).
why: 2 not a zero divisor: truth, over 𝔽_2 H does not determine a_ii
origin: derived based-quadratic-modules.forget-basis quadratic-modules.polar
compute: Copy.
engines: Sage: QuadraticForm.matrix, QuadraticForm.Hessian_matrix, QuadraticForm.Gram_matrix, QuadraticForm.Gram_matrix_rational, QuadraticForm.has_integral_Gram_matrix (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib LinearMap.BilinForm.toMatrix' (of the polar form)
needs: quadratic-modules.polar 032.gram-point
test: H(x²+xy+y²) = [[2,1],[1,2]]. not: q(x) = xᵀHx.
from: m:forms:matrix m:forms:Hessian_matrix m:forms:Gram_matrix m:forms:Gram_matrix_rational m:forms:has_integral_Gram_matrix

### based-quadratic-modules.hessian-comparison
kind: cell
statement: The Gram matrix of the polar form in the standard basis equals the matrix of second partial derivatives of the polynomial of q.
as-functor: Equality of the two functors based-quadratic-modules(R) → matrices.
why: none
origin: native
compute: Differentiate.
engines: none
formal: new (polarization of monomials)
needs: based-quadratic-modules.hessian based-quadratic-modules.to-polynomials
test: For xy both give [[0,1],[1,0]]. not: the second derivative matrix of x² is [[1]].
from:  ; category structure

### based-quadratic-modules.evaluate
kind: method
statement: q(v) for v ∈ R^n, and more generally q∘A ∈ Quad(R^m,R) for A ∈ Mat_{n×m}(S), S an R-algebra; matrix form AᵀHA with halves on the diagonal. A vector is the case m = 1.
as-functor: The functorial action of matrices on Quad(R^−,R); at m = 1 a natural transformation from points of R^n to points of R.
why: none
origin: native
compute: Polynomial evaluation, O(n²).
engines: Sage: QFEvaluateVector, QFEvaluateMatrix (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib QuadraticMap.comp
needs: based-quadratic-modules.coefficients
test: (x²+xy+y²)(1,1) = 3. not: q∘(A+B) = q∘A + q∘B.
from: m:forms:QFEvaluateMatrix m:forms:QFEvaluateVector

### based-quadratic-modules.substitute
kind: map
statement: Elementary changes of variables: swap x_i,x_j; x_i ↦ c x_i; x_i ↦ x_i + c x_j; and extraction of the subform on a subset of variables, division x_i ↦ x_i/c if c | a_ij (j≠i) and c² | a_ii.
as-functor: Cases of based-quadratic-modules.evaluate for elementary, diagonal and inclusion matrices.
why: divisibility: truth, x² has no integral division by 2 in x
origin: derived based-quadratic-modules.evaluate matrices-r.matrix
compute: O(n).
engines: Sage: QuadraticForm.swap_variables, QuadraticForm.multiply_variable, QuadraticForm.divide_variable, QuadraticForm.elementary_substitution, QuadraticForm.add_symmetric, QuadraticForm.extract_variables (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib Matrix.transvection (one kind of substitution) ; new for the operations on forms
needs: based-quadratic-modules.evaluate
test: x ↦ x+y in x² gives x²+2xy+y². not: scaling a variable by 2 preserves the determinant.
from: m:forms:divide_variable m:forms:elementary_substitution m:forms:extract_variables m:forms:multiply_variable m:forms:swap_variables m:forms:add_symmetric

### based-quadratic-modules.content
kind: method
statement: content(q) = ideal generated by all a_ij; over a PID q = c·q_0 with q_0 primitive (content R), unique up to units. The ideal generated by the values q(R^n) is content(q).
as-functor: Functor to the poset of ideals: content(q∘A) ⊆ content(q).
why: PID (primitive part): truth, over ℤ[√−5] the form 2x²+(1+√−5)y² has nonprincipal content
origin: native
compute: gcd.
engines: Sage: BinaryQF.content, gcd, TernaryQF.primitive, BinaryQF.is_primitive (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/binary_qf.html); Magma: Content (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (ideal span of values)
needs: based-quadratic-modules.coefficients 047.ideal
test: content(2x²+4xy) = 2ℤ. not: content(x²+xy+y²) = 2ℤ.
from: m:forms:content m:forms:gcd m:forms:primitive m:forms:is_primitive

### based-quadratic-modules.discriminants
kind: method
statement: det H(q) (Hessian determinant), det(½H) (Gram determinant) and disc(q) = (−1)^{n/2} det H for n even, ½(−1)^{(n−1)/2} det H for n odd; the odd case is an integral polynomial in the a_ij (half-discriminant). Under q∘A, A ∈ Mat_n, each is multiplied by det(A)².
as-functor: Functions from objects to R, invariant under GL_n(R) up to squares of units: a functor Core → R/(R^×)² (discrete).
why: none
origin: native
compute: Determinant; exact division by 2 for n odd.
engines: Sage: QuadraticForm.det, QuadraticForm.disc, QuadraticForm.Gram_det (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib QuadraticForm.discr (Gram determinant, 2 invertible) ; new for the integral normalizations
needs: based-quadratic-modules.hessian 032.determinant-line
test: disc(x²+xy+y²) = −3; disc(x²) = 1. not: disc(q) = det H for binary forms.
from: m:forms:disc m:forms:det m:forms:Gram_det m:forms:determinant m:forms:discriminant

### based-quadratic-modules.adjoint
kind: universal
statement: The adjoint form q^adj with H(q^adj) = adj(H(q)) for n even and 2·adj(H(q)) for n odd, so that its coefficients lie in R; q^adj/content is the primitive adjoint; an antiadjoint of p is a q with q^adj = p. For n = 3 over ℤ: Ω(q) = content(q^adj) up to sign, the reciprocal form is q^adj/Ω, and Δ(q) = Ω(reciprocal).
as-functor: Contravariant functor on GL_n: (q∘A)^adj = q^adj∘adj(A)ᵀ.
why: coefficients: H(q^adj) determines q^adj only for 2 a nonzerodivisor; in general q^adj is given by the universal polynomials over ℤ in the a_ij; n ≥ 2: the adjugate of a 1×1 matrix is 1; antiadjoint needs det ≠ 0 and an (n−1)-th root: truth
origin: native
compute: Cofactors.
engines: Sage: TernaryQF.adjoint, QuadraticForm.adjoint_primitive, QuadraticForm.antiadjoint, QuadraticForm.is_adjoint, TernaryQF.reciprocal, TernaryQF.omega, TernaryQF.delta, QuadraticForm.discrec (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/ternary_qf.html)
formal: mathlib Matrix.adjugate
needs: based-quadratic-modules.hessian based-quadratic-modules.content
test: For q = x²+y²+z² the adjoint is a multiple of x²+y²+z². not: adj is an involution without scalar factor.
from: m:forms:adjoint m:forms:adjoint_primitive m:forms:antiadjoint m:forms:is_adjoint m:forms:reciprocal m:forms:omega m:forms:delta m:forms:discrec

### based-quadratic-modules.level
kind: method
statement: For R = ℤ (or a PID) and det H ≠ 0 the least N with N·H⁻¹ integral with even diagonal; the level ideal over a Dedekind domain. The dual form of level N is ½N xᵀH⁻¹x. If q primitive regular the forms q and its N-dual have the same level.
as-functor: Isometry invariant.
why: det H ≠ 0: truth, H⁻¹ is used; Dedekind or PID: the level ideal exists over any domain, a generator needs principality
origin: derived based-quadratic-modules.forget-basis 034.level
compute: Denominators of H⁻¹.
engines: Sage: TernaryQF.level, QuadraticForm.level_ideal, QuadraticForm.level__Tornaria (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/ternary_qf.html)
formal: new (034.level at the polar lattice)
needs: 034.level based-quadratic-modules.hessian
test: x²+y²: 4; x²+xy+y²: 3. not: the level of x² is 2.
from: m:forms:level m:forms:level_ideal m:forms:level__Tornaria

### based-quadratic-modules.equivalent
kind: decision
statement: p ~ q iff p = q∘A for some A ∈ GL_n(R); proper equivalence uses SL_n(R). For R = ℤ: finitely many classes for given n and det ≠ 0.
as-functor: Equality in π_0 of the action groupoid of GL_n(R), equal to isometry of the quadratic modules.
why: R = ℤ, det ≠ 0 (finiteness): truth, the forms cx², c ∈ ℤ, in two variables all have det H = 0 and are pairwise inequivalent
origin: native
compute: As 034.isometric on the polar lattice; for finite fields and ℚ by invariants.
engines: Sage: QuadraticForm.is_globally_equivalent_to, QuadraticForm.is_rationally_isometric (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: is_isometric_with_isometry (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: mathlib QuadraticMap.Equivalent
needs: 034.isometric based-quadratic-modules.forget-basis
test: x²+xy+y² ~ x²−xy+y². not: x²+6y² ~ 2x²+3y².
from: m:forms:is_globally_equivalent_to

### based-quadratic-modules.reduce-ternary
kind: universal
statement: Reduction of ternary forms: for positive definite q the Minkowski/Dickson/Eisenstein-reduced representative with conditions on the six coefficients and a transformation; unique in each class for Eisenstein reduction.
as-functor: Section of the quotient by GL_3(ℤ) on positive definite forms.
why: positive definite, n = 3: truth, indefinite ternary classes have no such canonical inequalities
origin: native
compute: Finite reduction algorithm.
engines: Sage: QuadraticForm.reduced_ternary_form__Dickson (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: new (finite inequalities)
needs: based-quadratic-modules.equivalent based-lattices.minkowski
test: x²+y²+z² is reduced. not: x²+y²+z²+2xy is positive definite.
from: m:forms:reduced_ternary_form__Dickson

### based-quadratic-modules.complementary-subform
kind: method
statement: For v ∈ R^n with q(v) ≠ 0 over a field with 2 ≠ 0 a basis (v,w_2..w_n) with w_i ⊥ v and the form on ⟨w_i⟩; over ℤ the sublattice v^⊥ with its form.
as-functor: Function of (q,v), equivariant for O(q).
why: q(v) ≠ 0: truth, for isotropic v v ∈ v^⊥
origin: derived based-quadratic-modules.forget-basis 034.orthogonal-complement
compute: Integer kernel.
engines: Sage: QuadraticForm.complementary_subform_to_vector, QuadraticForm.split_local_cover (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib LinearMap.BilinForm.isCompl_span_singleton_orthogonal (over a field) ; new over ℤ
needs: 034.orthogonal-complement
test: For x²+y², v = (1,1) gives 2z². not: ℤv ⊥ v^⊥ = ℤ² here.
from: m:forms:complementary_subform_to_vector m:forms:split_local_cover

### based-quadratic-modules.represent-coprime
kind: method
statement: For q primitive over ℤ and N ≠ 0 there is v with gcd(q(v),N) = 1; explicit search, with v primitive. At a prime p the value has minimal valuation v_p(content).
as-functor: Existence statement, multivalued in v.
why: primitive: truth, 2x²+2y² takes no odd value
origin: native
compute: Local solutions mod p for p | N, then Chinese remaindering.
engines: Sage: QuadraticForm.basiclemma, QuadraticForm.basiclemmavec, QuadraticForm.find_entry_with_minimal_scale_at_prime (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: new (Chinese remainder theorem)
needs: based-quadratic-modules.content based-quadratic-modules.evaluate
test: x²+3y² with N = 6: v = (2,1) gives 7. not: 2x²+2xy+2y² has a value coprime to 2.
from: m:forms:basiclemma m:forms:basiclemmavec m:forms:find_entry_with_minimal_scale_at_prime

### based-quadratic-modules.ternary-xi
kind: method
statement: Genus characters of a ternary form: for p dividing Ω resp. Δ, xi_p(q) = (c/p) for any value c of the primitive form prime to p, and xi_rec for the reciprocal form.
as-functor: Functions on genera of primitive ternary forms to {±1}.
why: p odd dividing the invariant: truth, otherwise all square classes are represented
origin: native
compute: Find one coprime value.
engines: Sage: TernaryQF.xi, TernaryQF.xi_rec (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/ternary_qf.html)
formal: new (Legendre symbols of represented values)
needs: based-quadratic-modules.represent-coprime based-quadratic-modules.adjoint
test: x²+3y²+3z² at 3: xi = (1/3) = 1. not: 2x²+3y²+3z² at 3 has xi = 1.
from: m:forms:xi m:forms:xi_rec
