# based-lattices: Integral lattices with a chosen ordered basis
objects: (L,b,e) with (L,b) an integral lattice over a domain R, L free of rank n and e = (e_1,…,e_n) an ordered basis; equivalently a symmetric matrix G ∈ Mat_n(R) with det G ≠ 0
morphisms: form maps of the underlying lattices; the basis is data of the object and is not preserved, so a morphism is a matrix A with AᵀG'A = G once both bases are used
kind: chosen
paired-with: 034-integral-lattice; functor based-lattices.forget-basis
equality: of objects as equality of matrices (decidable); of morphisms as matrices; isomorphism is integral congruence of Gram matrices (based-lattices.congruent); same underlying lattice in the same ambient is a third notion (rational-lattices.equal)
forgets-to: based-lattices.forget-basis based-lattices.to-based-module based-lattices.to-gram-matrix
parallel-routes: forget-basis then carrier against to-based-module then forget basis: cell based-lattices.carrier-comparison (identity)


### based-lattices.gram
kind: constructor
statement: For G ∈ Mat_n(R) symmetric with det G ≠ 0, the lattice (R^n, xᵀGy, standard basis). Every object is of this form up to a unique basis-preserving isometry.
as-functor: Bijection between symmetric nonsingular n×n matrices and basis-preserving isometry classes of based lattices of rank n.
why: finite n: truth, the determinant condition; infinite families use 032.gram-point
origin: native
compute: Symmetry and a determinant.
engines: Hecke: integer_lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: LatticeWithGram (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Sage: IntegralLattice (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html)
formal: mathlib LinearMap.BilinForm.toMatrix (inverse Matrix.toBilin)
needs: 034.lattice matrices-r.matrix 054.basis
test: [[2,1],[1,2]] gives A2. not: [[1,1],[1,1]] is accepted.
from: m:based:IntegerLattice m:forms:Gram_matrix m:forms:gram_matrix m:forms:matrix m:forms:FreeQuadraticModule_submodule_with_basis_pid ; spec 003 FR-002 SymMat_n(R)

### based-lattices.forget-basis
kind: functor
statement: (L,b,e) ↦ (L,b), fully faithful; its essential image is the lattices with free underlying module, all of them if R is a PID.
as-functor: based-lattices(R) → IntegralLattice(R).
why: PID (surjectivity): truth, for R = ℤ[√−5] I = (2,1+√−5) with b(x,y) = xy/2 is a lattice of rank 1 that is not free
origin: native
compute: Identity on data. A section is a choice of basis, 054.basis, and is not functorial.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat (the target) ; new for the functor and its image
needs: based-lattices.gram 034.lattice
test: Forgetting the basis of [[2,1],[1,2]] and of [[2,−1],[−1,2]] gives isometric lattices. not: the two based objects are equal.
from: m:forms:FreeQuadraticModule_submodule_pid

### based-lattices.to-based-module
kind: functor
statement: (L,b,e) ↦ (L,e), faithful, to finitely generated free modules with chosen basis.
as-functor: based-lattices(R) → 054-based-module.
why: finitely generated: part of the definition of based-lattices, not used by the functor
origin: native
compute: Projection.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.coordLatticeToCoord
needs: based-lattices.gram 054.basis
test: The image of the A2 Gram matrix is ℤ² with its standard basis. not: this functor is full.
from: m:forms:FreeQuadraticModule_submodule_with_basis_field

### based-lattices.carrier-comparison
kind: cell
statement: The module underlying (L,e) and the module underlying (L,b) are both L; the comparison is id_L.
as-functor: Invertible 2-cell between the two composites based-lattices(R) → Mod_R.
why: none
origin: native
compute: Identity.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.CoordLatticeCat (the iso field of the categorical pullback on objects) ; new for the natural isomorphism as a named cell
needs: based-lattices.forget-basis based-lattices.to-based-module
test: At A2 it is id of ℤ². not: the comparison is the Gram matrix.
from:  ; category structure

### based-lattices.to-gram-matrix
kind: functor
statement: (L,b,e) ↦ G = (b(e_i,e_j)) and a form map f ↦ its matrix A with AᵀG'A = G. This is an isomorphism to the category Gram(R) with objects symmetric nonsingular matrices and Hom(G,G') = {A : AᵀG'A = G}.
as-functor: based-lattices(R) → Gram(R); Gram(R) → matrices-r forgets the forms.
why: none
origin: native
compute: Evaluate b.
engines: Magma: GramMatrix (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: gram_matrix (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: mathlib LinearMap.BilinForm.toMatrix (on forms) ; new for the isomorphism of categories
needs: based-lattices.gram matrices-r.matrix
test: Hom([[4]],[[1]]) = {2,−2}. not: Hom([[2]],[[1]]) ≠ ∅.
from: m:forms:Gram_matrix ; spec 003 FR-002 category Gram_n(R)

### based-lattices.change-basis
kind: map
statement: For P ∈ GL_n(R), the based lattice with e'_j = Σ P_{ij} e_i has Gram matrix PᵀGP; (PQ) acts as P then Q. The orbits of GL_n(R) on symmetric nonsingular matrices are the isometry classes of free lattices of rank n.
as-functor: Right action of the group GL_n(R) on objects; the action groupoid is equivalent to Core of based lattices of rank n.
why: none
origin: native
compute: Two matrix products.
engines: Sage: QFEvaluateMatrix (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib LinearMap.BilinForm.toMatrix_mul_basis_toMatrix
needs: based-lattices.to-gram-matrix
test: P = [[1,1],[0,1]] sends diag(1,1) to [[1,1],[1,2]]. not: det(PᵀGP) = det G for all P ∈ GL_n(R) (it is multiplied by det(P)²).
from: api:034-A03 leaf:034-r03 ; spec 003 FR-002 basis change PᵀGP

### based-lattices.congruent
kind: decision
statement: Given G, G' find P ∈ GL_n(R) with PᵀG'P = G or report that none exists.
as-functor: Equality in π_0 of the action groupoid of based-lattices.change-basis.
why: R = ℤ or an order in a number field: computability
origin: derived based-lattices.forget-basis 034.isometric
compute: As 034.isometric.
engines: Hecke: is_isometric_with_isometry (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Magma: IsIsometric (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action)
formal: new (034.isometric through .to-gram-matrix)
needs: 034.isometric based-lattices.change-basis
test: [[2,1],[1,2]] and [[2,5],[5,14]] are congruent over ℤ. not: diag(1,6) and diag(2,3) are.
from:  ; spec 003 FR-002

### based-lattices.dual-basis
kind: method
statement: The K-basis e^#_j of V with b(e_i,e^#_j) = δ_ij; it is an R-basis of L^#, with coordinates the columns of G⁻¹ and Gram matrix G⁻¹.
as-functor: Functor (based lattices, basis-preserving isometries) → rational lattices with basis; contravariant for change of basis: P ↦ P^{−T}.
why: none
origin: derived based-lattices.forget-basis 034.metric-dual
compute: Invert G.
engines: Magma: DualBasisLattice (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: mathlib LinearMap.BilinForm.dualBasis ; new for the basis of the dual lattice and its Gram matrix
needs: 034.metric-dual based-lattices.gram
test: For [[2,1],[1,2]] e_1^# = (2e_1 − e_2)/3. not: the dual basis lies in L.
from:  ; spec 003 FR-005

### based-lattices.elementary-divisors
kind: method
statement: For R a PID, the Smith invariants d_1 | … | d_n of G; A_L ≅ ⊕ R/d_i, independent of e.
as-functor: Invariant of Core(free lattices).
why: PID: truth, diagonal reduction fails over ℤ[x], e.g. for (2, x)
origin: derived based-lattices.to-gram-matrix matrices-r.smith-form
compute: Smith form.
engines: Magma: ElementaryDivisors (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.defectEquivPiZMod, LeanCategories.Lattices.Valued.natCard_defect_eq_prod_smithCoefficients (over ℤ) ; new for a general principal ideal domain
needs: matrices-r.smith-form 034.discriminant-group
test: D4: (1,1,2,2). not: the elementary divisors determine G up to congruence.
from:  ; Magma Lattices

### based-lattices.gram-schmidt
kind: method
statement: For R ⊂ K and G with nonzero leading minors d_i there are unique e*_i = e_i − Σ_{j<i} μ_ij e*_j ∈ V pairwise orthogonal; b(e*_i,e*_i) = d_i/d_{i−1}, G = μ D μᵀ with μ unit lower triangular.
as-functor: Function on based lattices functorial only for basis-preserving isometries.
why: nonzero leading minors: truth, for [[0,1],[1,0]] e*_1 is isotropic and μ_21 is undefined
origin: native
compute: Fraction-free elimination, exact over K.
engines: Magma: Orthogonalize (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Sage: QuadraticForm.rational_diagonal_form (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib InnerProductSpace.gramSchmidt (over ℝ or ℂ, positive definite) ; new for a form with nonzero leading minors over a field
needs: based-lattices.gram quadratic-spaces.diagonalize
test: For [[2,1],[1,2]]: μ_21 = ½, norms 2, 3/2. not: the e*_i form a basis of L.
from:  ; LLL input data

### based-lattices.cholesky
kind: method
statement: For G positive definite over an ordered field K the unique upper triangular data q_ii > 0, q_ij with N(x) = Σ_i q_ii (x_i + Σ_{j>i} q_ij x_j)². Over ℝ, G = CᵀC with C upper triangular with positive diagonal.
as-functor: Function on positive definite based lattices, invariant under basis-preserving isometries.
why: positive definite: truth, for signature (1,1) no real C exists; the square roots exist in a real closed field only
origin: derived based-lattices.gram-schmidt
compute: Exact rational form; interval arithmetic for C.
engines: Sage: QuadraticForm.cholesky_decomposition (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib LDL.lower_conj_diag (S = L D Lᴴ over ℝ and ℂ, L unitriangular) ; new for ordered fields, uniqueness and G = CᵀC
needs: based-lattices.gram-schmidt
test: 2x²+2xy+2y² = 2(x+½y)² + (3/2)y². not: G = CᵀC with C rational for every rational positive definite G.
from: m:forms:cholesky_decomposition

### based-lattices.is-lll-reduced
kind: decision
statement: For ¼ < δ < 1 a positive definite based ℤ-lattice is δ-LLL reduced iff |μ_ij| ≤ ½ for j < i and N(e*_i) ≥ (δ − μ_{i,i−1}²) N(e*_{i−1}). Then N(e_1) ≤ α^{(n−1)/2} d(L)^{1/n}, α = 1/(δ−¼).
as-functor: Predicate on based lattices.
why: positive definite: truth, N(e*_i) must be positive for the bound
origin: native
compute: Exact rational comparison.
engines: Hecke: is_lll_reduced (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Matrix.jl)
formal: new (inequalities in .gram-schmidt data)
needs: based-lattices.gram-schmidt
test: [[2,1],[1,2]] is ¾-reduced. not: [[1,1],[1,2]] is (|μ_21| = 1).
from:  ; Lenstra–Lenstra–Lovász

### based-lattices.lll
kind: universal
statement: For a positive definite based ℤ-lattice and δ a unimodular P with PᵀGP δ-LLL reduced. Output depends on the input basis; no uniqueness. For a finite generating family of a sublattice of ℚ^n it returns a reduced basis and the relations.
as-functor: Multivalued basis choice: a map of based lattices over the identity of the underlying lattice; not functorial on lattices.
why: positive definite: truth for the reduction bounds, computability for termination; 1/4 < δ < 1 gives polynomial time
origin: native
compute: Exact Gram matrices over an ordered field, for ℤ-lattices; integer arithmetic or certified floating point.
engines: Sage: FreeQuadraticModule_integer_symmetric.LLL, FreeQuadraticModule_integer_symmetric.lll (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Magma: LLL, LLLGram (https://magma.maths.usyd.edu.au/magma/handbook/lattices); PARI: qflll (https://pari.math.u-bordeaux.fr/doc.html); Hecke: lll (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: new (well-founded descent on ∏ d_i)
needs: based-lattices.is-lll-reduced based-lattices.change-basis
test: Input [[1,3],[3,10]] gives diag(1,1). not: the first vector of an LLL-reduced basis is always a shortest vector.
from: m:based:update_reduced_basis m:forms:LLL m:forms:lll cap:lattices.lll-reduction

### based-lattices.indefinite-lll
kind: universal
statement: For G symmetric over ℤ, nonsingular and indefinite, and γ ≥ 4/3 a unimodular P such that the first column of P is isotropic or |g'_11|^n ≤ γ^{n(n−1)/2}|det G| for G' = PᵀGP.
as-functor: Multivalued basis choice over the identity of L.
why: nonsingular: truth, radical vectors are split off first
origin: native
compute: Simon's algorithm.
engines: Hecke: lll_gram_indef_with_transform, lll_gram_indef_isotropic (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/indefiniteLLL.jl); PARI: qflllgram (https://pari.math.u-bordeaux.fr/doc.html)
formal: new (Simon 2005 reduction)
needs: based-lattices.change-basis
test: [[0,1],[1,2]] reduces to U with an isotropic first vector. not: the output is unique.
from:  ; Simon, Solving quadratic equations using reduced unimodular quadratic forms

### based-lattices.size-reduced
kind: universal
statement: Pair and size reduction: replace e_i by e_i − ⌊μ_ij⌉ e_j until |μ_ij| ≤ ½ for all j < i (size reduced), or until N(e_i ± e_j) ≥ max(N(e_i),N(e_j)) for all pairs (pairwise reduced).
as-functor: Multivalued basis choice over the identity of L.
why: positive definite: computability, the descent of norms terminates only for discrete sets of positive norms
origin: native
compute: Greedy.
engines: Magma: PairReduce, Seysen (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (finite descent)
needs: based-lattices.gram-schmidt based-lattices.change-basis
test: (1,0),(5,1) reduces to (1,0),(0,1). not: every pairwise reduced basis contains a shortest vector in all ranks.
from:  ; Magma Lattices, pair and Seysen reduction

### based-lattices.hkz
kind: universal
statement: A basis is Hermite–Korkine–Zolotarev reduced iff size reduced and e*_i is a shortest nonzero vector of the projection of L to ⟨e_1..e_{i−1}⟩^⊥ for each i; every positive definite ℤ-lattice has one. β-BKZ: each block projection (i,…,i+β−1) is HKZ; β = n is HKZ, β = 2 is LLL with δ = 1.
as-functor: Multivalued basis choice over the identity of L.
why: positive definite: truth, shortest vectors must exist
origin: native
compute: Enumeration on blocks.
engines: Magma: HKZ, BKZ (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (existence of minima in discrete sets)
needs: based-lattices.is-lll-reduced definite-lattices.minimum
test: For HKZ bases N(e_1) = min L. not: a BKZ-β basis with β < n has N(e_1) = min L always.
from: m:based:HKZ ; BKZ, HKZ reduction

### based-lattices.minkowski
kind: universal
statement: A basis of a positive definite lattice is Minkowski reduced iff for all i and all x ∈ ℤ^n with gcd(x_i,…,x_n) = 1: N(x) ≥ N(e_i) (and b(e_i,e_{i+1}) ≥ 0). In each rank finitely many inequalities suffice; for n ≤ 4 the e_i reach the successive minima.
as-functor: Multivalued choice; the reduced cone is a fundamental domain of GL_n(ℤ) up to boundary.
why: n ≤ 4 (last clause): truth, in rank 5 the lattice generated by ℤ^5 and ½(1,1,1,1,1) has five independent norm-1 vectors that are no basis
origin: native
compute: Greedy algorithm for n ≤ 4, enumeration in general.
engines: Sage: QuadraticForm.minkowski_reduction, QuadraticForm.minkowski_reduction_for_4vars__SP (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Magma: MinkowskiReduction, GreedyReduction (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (finite set of inequalities)
needs: based-lattices.change-basis definite-lattices.successive-minima
test: diag(1,2) is Minkowski reduced. not: diag(2,1) is.
from: m:forms:minkowski_reduction m:forms:minkowski_reduction_for_4vars__SP

### based-lattices.short-basis
kind: universal
statement: For positive definite L, a basis consisting of vectors of norm ≤ B, with B minimal such that a basis of this kind exists. B can exceed the last successive minimum.
as-functor: Multivalued choice over the identity of L.
why: positive definite: truth, a finite set of candidates is needed
origin: native
compute: For increasing B in the finite list of norms: enumerate the short vectors and search the subsets of size n with determinant ±1 in a basis of L.
engines: Sage: QuadraticForm.basis_of_short_vectors (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: lean-categories LeanCategories/Lattices/Valued/ReducedBasis.lean:260 (exists_reduced_basis, all |b(e_i,e_j)| at most a bound in rank and determinant) ; new for the least B
needs: definite-lattices.short-vectors based-lattices.change-basis
test: For E8 a basis of norm-2 vectors exists. not: every positive definite lattice has a basis attaining its successive minima.
from: m:forms:basis_of_short_vectors

### based-lattices.nearest-plane
kind: method
statement: Babai rounding: for t ∈ V and a based positive definite lattice, x = Σ c_i e_i with c_n = ⌊coefficient of e*_n⌉ recursively; t − x lies in the box |coordinates| ≤ ½ in the e*_i. For a ¾-LLL-reduced basis N(t−x) ≤ 2^n · min_{y∈L} N(t−y).
as-functor: Function V → L depending on e; equivariant for translations by L.
why: positive definite: truth, distance is meaningless otherwise
origin: native
compute: Exact rational arithmetic; ties by rounding half up.
engines: Magma: ClosestVectors (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (.gram-schmidt recursion)
needs: based-lattices.gram-schmidt
test: In ℤ², t = (0.4,0.6) ↦ (0,1). not: the result is always a closest vector.
from: m:based:approximate_closest_vector m:based:babai ; Babai

### based-lattices.local-gram-swap
kind: map
statement: Elementary operations on a based lattice or form: e_i ↔ e_j; e_i ↦ u e_i with u a unit; e_i ↦ e_i + r e_j (i ≠ j). They generate the action of the elementary group, all of GL_n(R) for R Euclidean or local.
as-functor: Morphisms of the action groupoid based-lattices.change-basis.
why: Euclidean or local: truth, SL_2 of the ring of integers of ℚ(√−19), a PID, is not generated by elementary matrices
origin: derived based-lattices.change-basis
compute: O(n) operations.
engines: Sage: QuadraticForm.swap_variables, QuadraticForm.add_symmetric, QuadraticForm.elementary_substitution (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib Matrix.transvection (one kind of operation) ; new for the action on forms and generation
needs: based-lattices.change-basis
test: Swapping turns diag(1,2) into diag(2,1). not: e_1 ↦ 2e_1 is one of them over ℤ.
from: m:forms:add_symmetric
