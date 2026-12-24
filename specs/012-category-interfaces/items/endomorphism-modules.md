# endomorphism-modules: Modules with an endomorphism
objects: pairs (M, f) with M an R-module, R commutative, and f ∈ End_R(M); equivalently R[x]-modules, x acting as f. M is arbitrary; items about characteristic polynomials take M finite free, items about canonical forms take R = k a field and dim M finite, and each says so.
morphisms: linear g : M → N with g f_M = f_N g; equivalently R[x]-linear maps. Isomorphism of (M,f) and (N,f') is similarity.
kind: both-none (f is structure given with M; no choice is involved)
paired-with: endomorphisms of based modules (056 with f), represented by square matrices; the comparison is endomorphism-modules.similarity
equality: morphisms as linear maps; f = f' as endomorphisms of the same module is stronger than (M,f) ≅ (M,f'). Isomorphism decidable for finite-dimensional M over a computable field.
forgets-to: endomorphism-modules.forget-to-modules endomorphism-modules.equivalence-polynomial-modules
parallel-routes: to Mod_R by endomorphism-modules.forget-to-modules and by endomorphism-modules.equivalence-polynomial-modules then 025.restriction-of-scalars along R → R[x]: cell endomorphism-modules.forget-square

### endomorphism-modules.from-endomorphism
kind: constructor
statement: Every f ∈ End_R(M) gives the object (M,f). A square matrix A ∈ M_n(R) gives (R^n, x ↦ Ax). (0,0) is the zero object.
as-functor: functor from square matrices with intertwiners {B : BA = A'B} to this category; Mat-objects with an endomorphism ≃ objects with M finite free.
why: none
origin: native
compute: storing f by its values on generators.
engines: Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2427) ; AbstractAlgebra: module_homomorphism (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/ModuleHomomorphism.jl#L257)
formal: mathlib Module.AEval', Matrix.toLin'
needs: 025.hom-module matrices-r.to-modules
test: (ℤ², (x,y) ↦ (y,x)). not: a map ℤ² → ℤ³ gives an object.
from: m:based:FiniteRankFreeModuleEndomorphism m:based:FreeModuleEndset m:based:endomorphism cat:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.Homsets.Endset.ElementMethods

### endomorphism-modules.equivalence-polynomial-modules
kind: comparison
statement: (M,f) ↦ M with p(x)·m = p(f)(m) is an isomorphism of categories to Mod_{R[x]}; the inverse sends an R[x]-module to its restriction to R with f = multiplication by x.
as-functor: isomorphism of categories, R-linear and exact; submodules correspond to f-stable submodules, R[x] with x to (R[x],x·).
why: R commutative for R[x]-linearity of scalars; for noncommutative R it holds with x central.
origin: derived 025.from-action 022.polynomial-ring
compute: change of representation only.
engines: AbstractAlgebra: module_homomorphism (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/ModuleHomomorphism.jl#L257)
formal: mathlib Module.AEval, Module.AEval.mapSubmodule, LinearEquiv.ofAEval; new the isomorphism of categories
needs: endomorphism-modules.from-endomorphism 025.from-action 022.polynomial-ring
test: k[x]/(x²) corresponds to (k²,J) with J nilpotent of rank 1. not: finitely generated R[x]-modules correspond to pairs with M finitely generated over R (R[x] itself).
from: none ; survey 5.4

### endomorphism-modules.forget-to-modules
kind: functor
statement: (M,f) ↦ M, faithful, exact, with left adjoint N ↦ (R[x]⊗N,x) and right adjoint N ↦ (Hom_R(R[x],N),x) = N^ℕ with the shift.
as-functor: restriction of scalars along R → R[x].
why: none
origin: derived endomorphism-modules.equivalence-polynomial-modules 025.restriction-of-scalars
compute: projection.
engines: none
formal: mathlib ModuleCat.restrictScalars, ModuleCat.extendRestrictScalarsAdj, ModuleCat.restrictCoextendScalarsAdj
needs: endomorphism-modules.equivalence-polynomial-modules 025.restriction-of-scalars
test: both (ℤ²,0) and (ℤ²,id) go to ℤ². not: the functor is full.
from: none ; survey 5.4

### endomorphism-modules.forget-square
kind: cell
statement: Restricting the R[x]-module of (M,f) to R gives M with its original module structure, because constant polynomials act through R.
as-functor: identity natural isomorphism.
why: none
origin: native
compute: identities.
engines: none
formal: mathlib Module.AEval.of (the identity as R-linear equivalence)
needs: endomorphism-modules.forget-to-modules endomorphism-modules.equivalence-polynomial-modules
test: x·m = f(m) and 2·m = 2m in both descriptions. not: restriction along the map R[x] → R, x ↦ 0 followed by this one recovers (M,f).
from: none ; coherence of the two routes

### endomorphism-modules.polynomial-action
kind: method
statement: For p ∈ R[x], p(f) = Σ p_i f^i ∈ End(M); p ↦ p(f) is the unique R-algebra map R[x] → End_R(M) with x ↦ f. Its image R[f] is commutative; every morphism g satisfies g p(f) = p(f') g. For f given by a matrix this is evaluation p(A).
as-functor: natural endomorphisms: R[x] → End(id of the category), an isomorphism onto the centre of Mod_{R[x]}.
why: commutativity of R.
origin: derived endomorphism-modules.equivalence-polynomial-modules
compute: Horner or Paterson–Stockmeyer.
engines: Sage: subs (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L147) ; AbstractAlgebra: evaluate (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Factor.jl#L77) ; Hecke: evaluate (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/Map.jl#L550) ; GAP: Value (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/ratfun.gd#L1098) ; Macaulay2: sub (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/DiffAlg.m2#L1241)
formal: mathlib Polynomial.aeval, Polynomial.algHom_ext
needs: endomorphism-modules.equivalence-polynomial-modules 022.polynomial-ring
test: for f = diag(1,2), (x²−3x+2)(f) = 0. not: (pq)(f) = p(q(f)).
from: m:based:iterates m:based:act_on_polynomial

### endomorphism-modules.annihilator-ideal
kind: method
statement: Ann(M,f) = {p : p(f) = 0}, an ideal of R[x]. It contains a monic polynomial when M is finitely generated (Cayley–Hamilton). Ann(M⊕N) = Ann(M)∩Ann(N); isomorphic pairs have equal annihilators.
as-functor: Core → ideals of R[x]; decreasing under subobjects and quotients in the sense Ann(M) ⊆ Ann(N).
why: finitely generated: (R[x],x) has annihilator 0.
origin: derived 058.annihilator endomorphism-modules.equivalence-polynomial-modules
compute: kernel of 1,x,x²,… ↦ 1,f,f²,….
engines: Oscar: annihilator (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubquoModule.jl#L1517) ; Sage: null_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L5996)
formal: mathlib Module.AEval.annihilator_eq_ker_aeval, LinearMap.exists_monic_and_aeval_eq_zero, Module.annihilator_prod
needs: endomorphism-modules.polynomial-action 058.annihilator
test: Ann(k²,diag(1,2)) = (x²−3x+2). not: Ann(ℤ/4,2·) is principal in ℤ[x] (it is (4, x−2)).
from: m:based:annihilator

### endomorphism-modules.minimal-polynomial
kind: method
statement: k a field, dim M finite: μ_f is the monic generator of Ann(M,f). An eigenvalue is a root of μ_f; f is invertible iff μ_f(0) ≠ 0, and then f⁻¹ is a polynomial in f. μ is unchanged by extension of the field. For R an integrally closed domain and M finite free, μ over the fraction field lies in R[x] and generates Ann.
as-functor: Core → monic polynomials.
why: field or integrally closed domain: over ℤ/4, diag(0,2) is annihilated by 2x and x²−2x, and by no monic polynomial of degree 1, so Ann has no monic generator. Finite dimension: (k[x],x) has annihilator 0.
origin: derived endomorphism-modules.annihilator-ideal
compute: first linear dependence of 1, f, f², …; or lcm over a generating set of vectors.
engines: Sage: minpoly (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3059) ; AbstractAlgebra: minpoly (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L5217) ; Hecke: minpoly (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/Poly.jl#L1094) ; PARI/GP 2.15.4: minpoly (built-in help ?minpoly) ; GAP: MinimalPolynomial (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/ringpoly.gd#L452)
formal: mathlib minpoly, Module.End.hasEigenvalue_iff_isRoot
needs: endomorphism-modules.annihilator-ideal
test: μ of J_2(3) is (x−3)². not: μ_f = χ_f for f = id on k².
from: op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.Homsets.Endset.ElementMethods.minimal_polynomial m:based:minimal_polynomial m:based:minpoly

### endomorphism-modules.characteristic-polynomial
kind: method
statement: M finite free of rank n over commutative R: χ_f(x) = det(x−f | R[x]⊗M), monic of degree n. χ is multiplicative on short exact sequences of finite free modules with endomorphism; χ_{φ_*f} = φ(χ_f); χ_f(0) = (−1)^n det f; the coefficient of x^{n−1} is −tr f.
as-functor: Core of the category of finite free M → monic polynomials; natural in R.
why: finite free (or finite projective of constant rank): over k[x] itself it is undefined.
origin: derived 059.determinant 059.base-change matrices-r.characteristic-polynomial
compute: as matrices-r.characteristic-polynomial in any basis; the factorization needs a factoring algorithm in R[x].
engines: Sage: charpoly (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3135) ; AbstractAlgebra: charpoly (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L5136) ; Hecke: charpoly (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/AlgAss/Elem.jl#L1070) ; Sage: fcp (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3486) ; PARI/GP 2.15.4: charpoly (built-in help ?charpoly)
formal: mathlib LinearMap.charpoly [Mathlib/LinearAlgebra/Charpoly/Basic.lean:44]
needs: 059.determinant 059.base-change matrices-r.characteristic-polynomial endomorphism-modules.from-endomorphism
test: χ of the swap on ℤ² is x²−1. not: χ_{f+g} = χ_f+χ_g.
from: op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.Homsets.Endset.ElementMethods.characteristic_polynomial op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.Homsets.Endset.ElementMethods.fcp m:based:characteristic_polynomial m:based:charpoly m:based:fcp

### endomorphism-modules.cayley-hamilton
kind: theorem
statement: χ_f(f) = 0 for M finite free over commutative R. More generally, M generated by n elements and f(M) ⊆ IM for an ideal I: there is a monic p = x^n+a_1x^{n−1}+…+a_n with a_i ∈ I^i and p(f) = 0. For k a field μ_f | χ_f | μ_f^n.
as-functor: Ann(M,f) ∋ χ_f, natural in (M,f).
why: finitely generated: for multiplication by x on R[x] no monic polynomial annihilates.
origin: native
compute: none.
engines: none
formal: mathlib LinearMap.aeval_self_charpoly, LinearMap.exists_monic_and_natDegree_eq_and_coeff_mem_pow_and_aeval_eq_zero, LinearMap.minpoly_dvd_charpoly
needs: endomorphism-modules.characteristic-polynomial endomorphism-modules.annihilator-ideal
test: for A = [[1,2],[3,4]]: A²−5A−2 = 0. not: every polynomial vanishing at f is a multiple of χ_f.
from: none ; survey 5.2

### endomorphism-modules.characteristic-presentation
kind: theorem
statement: M an R-module, M[x] = R[x]⊗_R M: the sequence 0 → M[x] → M[x] → (M,f) → 0 with first map x⊗1−1⊗f and second x^i⊗m ↦ f^i(m) is exact, natural in (M,f). For M = R^n with matrix A, x1_n−A is a presentation matrix of (R^n,A) over R[x].
as-functor: functorial two-term resolution of (M,f) by extended modules.
why: none
origin: native
compute: writing down x−A.
engines: CAP: AsLeftPresentation (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/ModulePresentationsForCAP/gap/ModulePresentationObject.gd#L47)
formal: mathlib LinearMap.charpoly (determinant only) ; new exact sequence
needs: endomorphism-modules.equivalence-polynomial-modules presentations-r.presentation
test: (k,λ) ≅ k[x]/(x−λ). not: x1−A presents (k^n,A) over k.
from: none ; survey 5.4

### endomorphism-modules.determinant-trace
kind: comparison
statement: M finite free of rank n: det f = (−1)^nχ_f(0), tr f = sum and det f = product of the roots of χ_f in a splitting extension with multiplicity, tr(f^k) = Σλ_i^k. For a ℚ-algebra R the traces tr(f^k), k ≤ n, determine χ_f (Newton).
as-functor: identity between natural transformations on Core.
why: ℚ-algebra: over 𝔽_p, tr(f^k) of 1_p and 0_p agree.
origin: derived endomorphism-modules.characteristic-polynomial 059.determinant 059.trace
compute: Faddeev–LeVerrier over ℚ-algebras.
engines: Sage: trace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3638) ; AbstractAlgebra: tr (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1927) ; AbstractAlgebra: det (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2844)
formal: mathlib LinearMap.det_eq_sign_charpoly_coeff, Matrix.trace_eq_sum_roots_charpoly_of_splits, Matrix.det_eq_prod_roots_charpoly_of_splits
needs: endomorphism-modules.characteristic-polynomial 059.determinant 059.trace
test: for [[1,2],[3,4]], tr(f²) = 29 = 5²+2·2. not: det f = −χ_f(0) for n = 2.
from: m:based:trace m:based:determinant

### endomorphism-modules.eigenvalues
kind: method
statement: λ ∈ R is an eigenvalue if f−λ is not injective, that is f(m) = λm for some m ≠ 0. For M finite free over R commutative this holds iff χ_f(λ) is a zero divisor (0 included); over a domain iff χ_f(λ) = 0. Over a field the eigenvalues in an extension K are those of f_K, the roots of χ_f in K.
as-functor: (M,f) ↦ {λ}, a subset of U(R), invariant on Core; increasing for subobjects.
why: finite rank: the shift e_i ↦ e_{i+1} on k^(ℕ) has no eigenvalue and f−λ is not surjective. R with zero divisors: over ℤ/6, multiplication by 2 on ℤ/6 has 5 as an eigenvalue since 5−2 = 3 is a zero divisor.
origin: derived endomorphism-modules.characteristic-polynomial 025.kernel
compute: roots of χ_f in a computable field; exact algebraic numbers over ℚ; floating point values are approximations and move by ε^{1/m} at an m-fold root.
engines: Sage: eigenvalues (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6988) ; GAP: Eigenvalues (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L768) ; SymPy: eigenvals (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3714) ; Macaulay2: eigenvalues (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/eigenvalues-doc.m2#L6) ; PARI/GP 2.15.4: mateigen (built-in help ?mateigen)
formal: mathlib Module.End.HasEigenvalue, Module.End.hasEigenvalue_iff_isRoot_charpoly (over a domain)
needs: endomorphism-modules.characteristic-polynomial 025.kernel
test: [[2,1],[1,2]] has eigenvalues 1, 3. not: [[0,−1],[1,0]] has an eigenvalue in ℝ.
from: m:based:eigenvalues m:based:eigenvalue_multiplicity

### endomorphism-modules.eigenspaces
kind: method
statement: E_λ = ker(f−λ), an f-stable submodule. Over a domain with M torsion-free the sum of E_λ over distinct λ is direct; for k a field Σ dim E_λ ≤ dim M. For f given by a matrix acting on columns these are the right eigenvectors; left eigenvectors are eigenvectors of the dual f^* (matrix Aᵀ).
as-functor: Hom((R,λ),−), a left exact functor to Mod_R; for K/k, E_λ over K is the eigenspace of f_K.
why: domain for directness: over ℤ/6 the eigenspaces of 0 on (ℤ/6)¹ for λ = 2 and λ = 4 are both {0,3}.
origin: derived 025.kernel endomorphism-modules.polynomial-action
compute: kernels over the field k(λ); one computation for each irreducible factor of χ_f.
engines: Sage: eigenspaces_right (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6780) ; Sage: eigenspaces_left (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6409) ; GAP: Eigenspaces (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L784) ; SymPy: eigenvects (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3719) ; Sage: eigenmatrix_right (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L7893)
formal: mathlib Module.End.eigenspace, Module.End.eigenspaces_iSupIndep
needs: 025.kernel endomorphism-modules.polynomial-action
test: for the swap of k², char k ≠ 2: E_1 = k(1,1), E_{−1} = k(1,−1). not: left and right eigenvectors of a matrix coincide.
from: m:based:eigenspaces m:based:eigenspaces_left m:based:eigenspaces_right m:based:eigenvectors m:based:eigenvectors_left m:based:eigenvectors_right m:based:eigenmatrix_left m:based:eigenmatrix_right m:based:decomposition

### endomorphism-modules.generalized-eigenspaces
kind: method
statement: M^λ = ∪_j ker(f−λ)^j. k a field, dim M = n: M^λ = ker(f−λ)^n, dim M^λ = multiplicity of λ in χ_f (algebraic multiplicity) ≥ dim E_λ (geometric), and dim E_λ ≥ 1 iff λ is an eigenvalue. The least j with M^λ = ker(f−λ)^j is the multiplicity in μ_f. M = ⊕M^λ iff χ_f splits in k.
as-functor: exact functor on finite-dimensional objects: localisation of the k[x]-module at (x−λ).
why: finite dimension: on k[x,x⁻¹]/xk[x] with f = x and λ = 0 the chain ker f^j never becomes constant. Splitting for the full decomposition.
origin: derived endomorphism-modules.eigenspaces endomorphism-modules.primary-decomposition
compute: kernels of powers.
engines: GAP: GeneralisedEigenspaces (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L750) ; SymPy: jordan_form (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3766) ; Hecke: jordan_decomposition (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L487)
formal: mathlib Module.End.maxGenEigenspace, LinearMap.finrank_maxGenEigenspace_eq, LinearMap.finrank_eigenspace_le
needs: endomorphism-modules.eigenspaces endomorphism-modules.characteristic-polynomial
test: for J_2(3): E_3 is 1-dimensional and M^3 = k². not: algebraic and geometric multiplicities agree for every matrix over ℂ.
from: m:based:eigenvalue_multiplicity

### endomorphism-modules.primary-decomposition
kind: comparison
statement: k a field, dim M finite, μ_f = ∏p_i^{e_i}: M = ⊕ ker p_i(f)^{e_i}, natural in (M,f); the projections are polynomials in f. For general R: if μ = gh with (g,h) = R[x] and μ(f) = 0 then M = ker g(f)⊕ker h(f).
as-functor: 058.primary-decomposition over the PID k[x]; an equivalence with families of p-primary modules.
why: comaximal factors: over ℤ, x²−1 = (x−1)(x+1) is not comaximal and the swap on ℤ² is not the sum of its eigenspaces.
origin: derived 058.primary-decomposition endomorphism-modules.equivalence-polynomial-modules
compute: factor μ_f; projections from Bezout coefficients.
engines: Sage: decomposition (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L5755) ; Sage: decomposition_of_subspace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L5988) ; Singular 4.3.2: jordan (linalg.lib)
formal: mathlib Submodule.isInternal_prime_power_torsion_of_pid [Mathlib/Algebra/Module/PID.lean:78]
needs: 058.primary-decomposition endomorphism-modules.minimal-polynomial
test: the rotation by 90° plus id on ℚ³: ker(f²+1)⊕ker(f−1). not: E_1⊕E_{−1} = ℤ² for the swap over ℤ.
from: m:based:decomposition m:based:decomposition_of_subspace

### endomorphism-modules.rational-canonical-form
kind: comparison
statement: k a field, dim M finite: (M,f) ≅ ⊕k[x]/(f_i) with monic non-constant f_1 | … | f_s, unique; ∏f_i = χ_f, f_s = μ_f. In a basis adapted to one such isomorphism the matrix of f is ⊕C(f_i). The f_i are a complete invariant; the isomorphism is a choice, a torsor under Aut(M,f).
as-functor: 058.structure-theorem for k[x]; Core → divisor chains of monic polynomials, bijective on isomorphism classes.
why: field: k[x] is a PID iff k is a field. Finite dimension means finitely generated torsion.
origin: derived 058.structure-theorem endomorphism-modules.equivalence-polynomial-modules
compute: Smith form of x−A, or cyclic vector methods, without factorization.
engines: Sage: rational_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L17816) ; Hecke: rational_canonical_form (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L387) ; PARI/GP 2.15.4: matfrobenius (built-in help ?matfrobenius) ; GAP: RationalCanonicalFormTransform (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L2519)
formal: lean-categories LeanCategories.Algebra.InvariantFactorData
needs: 058.structure-theorem endomorphism-modules.equivalence-polynomial-modules endomorphism-modules.minimal-polynomial
test: diag(1,1,2): f_1 = x−1, f_2 = (x−1)(x−2). not: s = 1 for diag(1,1,2).
from: m:based:rational_form m:based:frobenius_form m:based:invariants

### endomorphism-modules.primary-canonical-form
kind: comparison
statement: k a field: (M,f) ≅ ⊕k[x]/(p_j^{e_j}) with p_j monic irreducible; the multiset {(p_j,e_j)} is unique and equivalent to the f_i by 058.divisors-conversion. The number of j with p_j = p, e_j ≥ i is dim_k(ker p(f)^i/ker p(f)^{i−1})/deg p. k[x]/(p^e) is represented by e blocks C(p) linked by a single corner entry 1 (hypercompanion matrix); linking by identity blocks represents it iff p is separable.
as-functor: Core → finite multisets.
why: separable for the block form with semisimple diagonal: for p = x^p−t over 𝔽_p(t) the semisimple and nilpotent parts do not split.
origin: derived endomorphism-modules.rational-canonical-form 058.divisors-conversion
compute: factorization in k[x].
engines: Hecke: jordan_normal_form (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L447) ; Hecke: elementary_divisors (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L2115) ; GAP: JordanDecomposition (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L2205)
formal: mathlib Module.equiv_directSum_of_isTorsion [Mathlib/Algebra/Module/PID.lean:233]
needs: endomorphism-modules.rational-canonical-form 058.divisors-conversion
test: diag(1,1,2) has {(x−1,1),(x−1,1),(x−2,1)}. not: k[x]/((x−1)²) ≅ k[x]/(x−1)⊕k[x]/(x−1).
from: m:based:elementary_divisors

### endomorphism-modules.jordan-canonical-form
kind: comparison
statement: k a field, dim M finite, χ_f split over k: (M,f) ≅ ⊕(k^{n_j},J_{n_j}(λ_j)), the multiset {(λ_j,n_j)} unique. The number of blocks for λ of size ≥ i is dim ker(f−λ)^i − dim ker(f−λ)^{i−1}. Jordan bases are a choice.
as-functor: Core of split objects → finite multisets on k×ℕ_{≥1}, a complete invariant.
why: split: over ℝ the rotation by 90° has no Jordan form; over a splitting field it always exists.
origin: derived endomorphism-modules.primary-canonical-form
compute: exact arithmetic in a splitting field; not computable from approximations of f.
engines: Sage: jordan_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L11734) ; Hecke: jordan_normal_form (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L447) ; SymPy: jordan_form (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3766) ; Singular 4.3.2: jordannf (linalg.lib)
formal: lean-categories LeanCategories.Algebra.HasJordanCanonicalForm
needs: endomorphism-modules.primary-canonical-form endomorphism-modules.generalized-eigenspaces matrices-r.jordan-block
test: x on k[x]/((x−1)²) is J_2(1). not: J_2(1) and 1_2 have different characteristic polynomials.
from: m:based:jordan_form m:based:jordan_block

### endomorphism-modules.jordan-chevalley
kind: theorem
statement: k a perfect field, dim M finite: f = s+n uniquely with s semisimple, n nilpotent, sn = ns; s and n are polynomials in f without constant term when chosen suitably. For f invertible f = su with u unipotent. Morphisms commute with both parts: g f = f'g ⟹ g s = s'g, g n = n'g.
as-functor: natural in (M,f): a functor (M,f) ↦ (M,s,n).
why: perfect: over 𝔽_p(t) multiplication by x on k[x]/((x^p−t)²) has no such decomposition, since s = x+(x^p−t)h would satisfy s^p−t = x^p−t ≠ 0.
origin: native
compute: Newton iteration with the squarefree part of μ_f; no factorization.
engines: Hecke: jordan_chevalley_decomposition (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/AlgAss/Elem.jl#L1520) ; GAP: JordanDecomposition (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L2205) ; Sage: jordan_decomposition (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L12231)
formal: mathlib Module.End.exists_isNilpotent_isSemisimple [Mathlib/LinearAlgebra/JordanChevalley.lean:79]
needs: endomorphism-modules.polynomial-action endomorphism-modules.minimal-polynomial endomorphism-modules.semisimple
test: J_2(3) = 3·1_2+J_2(0). not: [[1,1],[0,2]] = diag(1,2)+E_12 is this decomposition.
from: m:based:jordan_decomposition

### endomorphism-modules.semisimple
kind: decision
statement: k a field, dim M finite: (M,f) is semisimple as k[x]-module iff every f-stable subspace has an f-stable complement iff μ_f is squarefree. For k perfect it is equivalent to f being diagonalizable over an algebraic closure.
as-functor: full subcategory closed under sub, quotient and direct sum, not under extensions.
why: field, finite dimension as stated; perfect for the last equivalence.
origin: derived endomorphism-modules.minimal-polynomial
compute: gcd(μ_f,μ_f') = 1 for k perfect; squarefree test in general.
engines: Sage: is_semisimple (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10545) ; Hecke: is_semisimple (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/AlgAss/AbsAlgAss.jl#L1024)
formal: mathlib Module.End.IsSemisimple, Module.End.isSemisimple_iff, Module.End.IsSemisimple.minpoly_squarefree
needs: endomorphism-modules.minimal-polynomial
test: rotation by 90° over ℝ is semisimple. not: J_2(0) is semisimple.
from: m:based:is_semisimple

### endomorphism-modules.diagonalizable
kind: decision
statement: k a field, M any vector space: f is diagonalizable iff M = ⊕_λ E_λ iff M has a basis of eigenvectors; for dim M finite iff μ_f is a product of distinct x−λ, λ ∈ k. Diagonalizable objects ≃ vector spaces graded by the set k.
as-functor: functor from vector spaces graded by the set k: (V_λ) ↦ (⊕V_λ,λ on V_λ), fully faithful with image the diagonalizable objects.
why: field: over ℤ the swap on ℤ² has distinct integer eigenvalues 1, −1 and no basis of eigenvectors.
origin: derived endomorphism-modules.eigenspaces endomorphism-modules.minimal-polynomial
compute: μ_f splits with distinct roots.
engines: Sage: is_diagonalizable (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L12440) ; SymPy: is_diagonalizable (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3726)
formal: new the property ⨆ λ, E_λ = ⊤ and its criterion by the minimal polynomial (mathlib Module.End.eigenspaces_iSupIndep gives only that the sum of the eigenspaces is direct)
needs: endomorphism-modules.eigenspaces endomorphism-modules.minimal-polynomial
test: x ↦ (x_1,2x_2) is diagonalizable. not: an f with f² = 0, f ≠ 0 is diagonalizable.
from: m:based:is_diagonalizable

### endomorphism-modules.triangularizable
kind: theorem
statement: k a field, dim M = n: there is a flag 0 ⊂ M_1 ⊂ … ⊂ M_n = M of f-stable subspaces with dim M_i = i iff χ_f splits over k. In an adapted basis f is upper triangular with the eigenvalues on the diagonal. Commuting families over an algebraically closed field have a common flag.
as-functor: composition series of the k[x]-module with one-dimensional factors.
why: splitting: rotation over ℝ.
origin: native
compute: successive eigenvectors in quotients.
engines: SymPy: jordan_form (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3766) ; Hecke: jordan_normal_form (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L447)
formal: mathlib Module.End.iSup_maxGenEigenspace_eq_top (k algebraically closed: M is the sum of generalized eigenspaces); new the flag, the criterion that χ_f splits, and commuting families
needs: endomorphism-modules.eigenspaces endomorphism-modules.characteristic-polynomial
test: J_n(λ) has the flag of coordinate subspaces. not: every real matrix is triangularizable over ℝ.
from: m:based:is_triangular

### endomorphism-modules.nilpotent
kind: decision
statement: f is nilpotent if f^m = 0 for some m. M finite free of rank n over R reduced (R a domain or a field): iff χ_f = x^n iff f^n = 0. For general commutative R: iff all lower coefficients of χ_f are nilpotent. Over a field, nilpotent f correspond to partitions of n by the sizes of Jordan blocks.
as-functor: objects killed by a power of x.
why: reduced: over ℤ/4, [2] is nilpotent with χ = x−2 ≠ x and 2¹ ≠ 0.
origin: derived endomorphism-modules.characteristic-polynomial
compute: χ_f or repeated squaring.
engines: Sage: is_nilpotent (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10502) ; AbstractAlgebra: is_nilpotent (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L4713) ; SymPy: is_nilpotent (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5135)
formal: mathlib LinearMap.charpoly_eq_X_pow_iff [Mathlib/LinearAlgebra/Eigenspace/Zero.lean:85]
needs: endomorphism-modules.characteristic-polynomial
test: E_12 is nilpotent. not: tr f = 0 implies f nilpotent for 2×2 matrices over ℚ.
from: m:based:is_nilpotent

### endomorphism-modules.fitting-decomposition
kind: comparison
statement: If M is both Noetherian and Artinian (for example finite-dimensional): M = ker f^m⊕im f^m for m large, f nilpotent on the first and invertible on the second summand; natural in (M,f). An indecomposable (M,f) has f nilpotent or invertible.
as-functor: splitting of the R[x]-module M into its x-power torsion part and the part on which x acts invertibly.
why: finite length: for 2 on ℤ, ker = 0 and im 2^m ≠ ℤ.
origin: derived 025.kernel 025.image
compute: ranks of powers until they are constant.
engines: Sage: kernel (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_morphism.py#L298) ; AbstractAlgebra: kernel (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Solve.jl#L716)
formal: mathlib LinearMap.eventually_isCompl_ker_pow_range_pow [Mathlib/RingTheory/Artinian/Module.lean:309]
needs: 025.kernel 025.image endomorphism-modules.polynomial-action
test: diag(J_2(0),[3]) splits as k²⊕k. not: the decomposition exists for 2 on ℤ.
from: m:based:decomposition

### endomorphism-modules.invariant-submodules
kind: method
statement: f-stable submodules N ⊆ M are the R[x]-submodules; f induces f|_N and f̄ on M/N, and in a basis adapted to a free N with free quotient f is block upper triangular, χ_f = χ_{f|N}χ_{f̄}. They form a modular lattice; for cyclic (M,f) over a field it is the lattice of monic divisors of μ_f.
as-functor: subobjects in the category; Sub(M,f) ⊆ Sub(M).
why: field and cyclic for finiteness: for id on k², k infinite, there are infinitely many stable lines.
origin: derived 028.submodule endomorphism-modules.equivalence-polynomial-modules
compute: stability test on generators.
engines: Sage: restrict (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6098)
formal: mathlib Module.End.invtSubmodule, Module.AEval.mapSubmodule
needs: 028.submodule endomorphism-modules.equivalence-polynomial-modules
test: for J_2(0) the stable subspaces are 0, ke_1, k². not: every subspace stable under f² is stable under f.
from: m:based:restrict m:based:is_irreducible

### endomorphism-modules.cyclic-submodule
kind: constructor
statement: For m ∈ M, R[f]m = Σ_i R f^i(m) is the smallest f-stable submodule containing m, ≅ R[x]/Ann(m). Several vectors generate the sum. Over a field with μ_{f,m} the monic generator of Ann(m), a basis is m, f(m), …, f^{d−1}(m), d = deg μ_{f,m}, and μ_f = lcm of μ_{f,m} over generators m.
as-functor: 085.cyclic-submodule over R[x].
why: field for the basis statement.
origin: derived 085.cyclic-submodule endomorphism-modules.equivalence-polynomial-modules
compute: Krylov iteration with elimination.
engines: Sage: cyclic_subspace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L13176) ; Sage: krylov_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L19504) ; Sage: maxspin (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6241) ; GAP: MutableBasis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basismut.gd#L118)
formal: mathlib Submodule.span_singleton_le_iff_mem [Mathlib/LinearAlgebra/Span/Defs.lean:547]
needs: 085.cyclic-submodule endomorphism-modules.equivalence-polynomial-modules
test: for J_2(0): e_2 generates k², e_1 generates ke_1. not: the vectors f^i(m), i < dim M, are always independent.
from: m:based:cyclic_subspace

### endomorphism-modules.cyclic-vector
kind: decision
statement: k a field, dim M = n: M = k[f]m for some m iff μ_f = χ_f iff s = 1 in endomorphism-modules.rational-canonical-form iff the commutant of f is k[f]. Then the cyclic vectors are those m = p·m_0 with p coprime to μ_f; for infinite k they form a dense open set.
as-functor: (M,f) lies in 085 over k[x].
why: field, for the PID k[x]. No size condition on k: a vector with μ_{f,m} = μ_f exists over finite fields as well.
origin: derived 085.decision endomorphism-modules.rational-canonical-form
compute: combine vectors whose minimal polynomials have coprime parts.
engines: Sage: krylov_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L19004)
formal: mathlib Module.IsPrincipal (over k[x], the property that a cyclic vector exists); new the equivalence with μ_f = χ_f and with the commutant
needs: 085.decision endomorphism-modules.rational-canonical-form
test: diag(1,2) has the cyclic vector (1,1). not: id on k² has a cyclic vector.
from: m:based:cyclic_subspace

### endomorphism-modules.commutant
kind: method
statement: C(f) = End(M,f) = {g : gf = fg}. k a field with invariant factors f_1|…|f_s of degrees n_i: C(f) ≅ ⊕_{i,j} k[x]/gcd(f_i,f_j) as vector space, dim C(f) = Σ_i (2(s−i)+1)n_i. The double commutant is k[f]. Hom((M,f),(N,f')) = {g : gf = f'g} is the kernel of g ↦ gf−f'g.
as-functor: hom sets of the category; for matrices the kernel of X ↦ XA−A'X.
why: field and finite dimension for the formula.
origin: derived 058.homomorphism-group endomorphism-modules.equivalence-polynomial-modules
compute: linear system of size nm, or gcds with a canonical form.
engines: Hecke: hom (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/ChainComplex.jl#L672) ; Singular 4.3.2: syz (kernel command)
formal: mathlib Subalgebra.centralizer (of {f} in End M); new the dimension formula and the double commutant
needs: 058.homomorphism-group endomorphism-modules.rational-canonical-form
test: dim C(id on k²) = 4 = 3·1+1·1. not: dim C(f) = dim M for every f.
from: m:based:hom m:based:FreeModuleHomspace

### endomorphism-modules.similarity
kind: decision
statement: (M,f) ≅ (N,f') iff some isomorphism g : M → N has gf = f'g. k a field, finite dimension: iff the f_i of endomorphism-modules.rational-canonical-form agree, iff dim ker p(f)^i = dim ker p(f')^i for all irreducible p and i. For K/k, (M_K,f_K) ≅ (N_K,f'_K) ⟹ (M,f) ≅ (N,f').
as-functor: isomorphism in the category; extension of fields reflects isomorphism of finite-dimensional objects.
why: field: over ℤ the invariants over ℚ are not complete (matrices-r.similarity-decision).
origin: derived 058.isomorphism-decision endomorphism-modules.rational-canonical-form
compute: canonical forms; over ℤ through ideal and order computations.
engines: Hecke: is_similar (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L174) ; Sage: is_similar (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L12632)
formal: lean-categories LeanCategories.Algebra.SimilarMatrices (the relation) ; new for the criteria
needs: 058.isomorphism-decision endomorphism-modules.rational-canonical-form
test: x on k[x]/(x²−1), char k ≠ 2, ≅ diag(1,−1). not: J_2(0)⊕J_2(0) ≅ J_3(0)⊕J_1(0).
from: m:based:is_similar

### endomorphism-modules.extension-field-eigenvalues
kind: comparison
statement: k a field, p an irreducible factor of χ_f, K = k[x]/(p), λ = x̄: E_λ(f_K) = ker(f_K−λ) is a K-space of dimension dim_k ker p(f)/deg p; the k-automorphisms and embeddings of K carry it to the eigenspaces of the conjugate roots. So exact eigenvalue data over an algebraic closure are one record per irreducible factor.
as-functor: K⊗_{k[x]}-Hom: Hom_{k[x]}(K,M) with its K-structure.
why: p irreducible so that K is a field.
origin: derived endomorphism-modules.eigenspaces 025.extension-of-scalars
compute: linear algebra over k[x]/(p), no root approximation.
engines: Sage: eigenspaces_right (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6780) ; Sage: eigenvectors_right (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L7614) ; GAP: Eigenvectors (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L800)
formal: mathlib Module.End.mem_spectrum_iff_isRoot_charpoly [Mathlib/LinearAlgebra/Eigenspace/Charpoly.lean:49]
needs: endomorphism-modules.eigenspaces endomorphism-modules.characteristic-polynomial 025.extension-of-scalars
test: rotation by 90° over ℚ: K = ℚ(i), eigenvector (i,1) or (1,−i) for λ = i. not: each irreducible factor contributes a one-dimensional eigenspace.
from: m:based:eigenvalues m:based:eigenspaces

### endomorphism-modules.sums-tensors
kind: constructor
statement: (M,f)⊕(N,g) = (M⊕N,f⊕g) is the biproduct. There are two tensor products: f⊗g and f⊗1+1⊗g on M⊗_R N, from the two bialgebra structures x ↦ x⊗x, x ↦ x⊗1+1⊗x of R[x]. For split f, g with eigenvalues λ_i, μ_j the eigenvalues are λ_iμ_j and λ_i+μ_j; χ_{f⊕g} = χ_fχ_g.
as-functor: biproduct; two symmetric monoidal structures over 025.tensor, neither equal to ⊗_{R[x]}.
why: commutative R.
origin: derived 025.direct-sum 025.tensor
compute: Kronecker products or resultants for the characteristic polynomials.
engines: AbstractAlgebra: kronecker_product (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1832) ; Sage: block_sum (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L2792) ; Hecke: tensor_product (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/ChainComplex.jl#L802)
formal: mathlib LinearMap.prodMap, LinearMap.charpoly_prodMap, TensorProduct.map (gives f⊗g and f⊗1+1⊗g)
needs: 025.direct-sum 025.tensor endomorphism-modules.characteristic-polynomial
test: (k,2)⊗(k,3) = (k,6) and (k,5) for the two products. not: M⊗_{R[x]}N = M⊗_R N.
from: m:based:tensor_product m:based:direct_sum

### endomorphism-modules.dual
kind: functor
statement: (M,f) ↦ (M^*,f^*), contravariant; for M finite free (M^{**},f^{**}) ≅ (M,f), χ_{f^*} = χ_f, and over a field μ_{f^*} = μ_f and (M^*,f^*) ≅ (M,f) non-naturally. In dual bases the matrix is transposed.
as-functor: contravariant functor over 025.dual.
why: finite free for reflexivity: (k[x],x) has dual k^ℕ with the shift, not isomorphic to it.
origin: derived 025.dual 059.dual
compute: transposition.
engines: Sage: transpose (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L5745) ; AbstractAlgebra: transpose (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1789)
formal: mathlib Module.Dual.transpose, Matrix.charpoly_transpose
needs: 025.dual 059.dual endomorphism-modules.characteristic-polynomial
test: J_2(0)ᵀ ≅ J_2(0) by the swap. not: the isomorphism (M,f) ≅ (M^*,f^*) is natural in (M,f).
from: m:based:dual m:based:transpose

### endomorphism-modules.invariants-coinvariants
kind: functor
statement: M^f = ker(f−1) and M_f = coker(f−1) are right and left adjoint to N ↦ (N,id). There is an exact sequence 0 → M^f → M → M → M_f → 0. For f of finite order d the module is one over R[ℤ/d], and Σf^i : M → M^f.
as-functor: two functors to Mod_R; derived functors Ext^i_{R[x]}((R,1),M), i = 0, 1.
why: none
origin: derived 025.kernel 025.cokernel
compute: one kernel, one cokernel.
engines: Sage: kernel (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_morphism.py#L298) ; Macaulay2: kernel (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_modules.m2#L756)
formal: mathlib LinearMap.eqLocus [Mathlib/Algebra/Module/Submodule/EqLocus.lean:47] ; new for the coinvariants and the two adjunctions
needs: 025.kernel 025.cokernel endomorphism-modules.from-endomorphism
test: for the swap on ℤ²: M^f = ℤ(1,1), M_f ≅ ℤ. not: M^f → M_f is an isomorphism for the swap on ℤ² (its image has index 2).
from: none ; invariant modules of groups belong to 084-group-modules

### endomorphism-modules.pseudolinear
kind: constructor
statement: Generalisation: R any ring, θ an endomorphism, δ a θ-derivation of R, f : M → M additive with f(rm) = θ(r)f(m)+δ(r)m. Such pairs are the left modules over the Ore extension R[X;θ,δ], where Xr = θ(r)X+δ(r). For θ = id, δ = 0, R commutative this is the present category; δ ≠ 0, θ = id gives differential modules, δ = 0 semilinear maps.
as-functor: isomorphism of categories {(M,f) pseudolinear} ≅ Mod_{R[X;θ,δ]}.
why: δ(rs) = θ(r)δ(s)+δ(r)s is needed for (rs)m = r(sm).
origin: native
compute: arithmetic of θ and δ; matrices by matrices-r.pseudolinear-matrix; kernels are modules over the ring of constants only.
engines: Sage: FreeModulePseudoMorphism (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_pseudomorphism.py#L29) ; Sage: ore_module (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_pseudomorphism.py#L586)
formal: mathlib SkewPolynomial (δ = 0), LinearMap (θ-semilinear maps, δ = 0); new Ore extensions with a derivation and their modules
needs: endomorphism-modules.equivalence-polynomial-modules 025.from-action
test: d/dt on ℚ(t) with θ = id: X·(r·1) = r'. not: the kernel of d/dt is a ℚ(t)-subspace.
from: m:based:FreeModulePseudoMorphism m:based:FreeModulePseudoHomspace m:based:pseudoHom m:based:pseudohom m:based:ore_module m:based:ore_ring m:based:twisting_derivation m:based:twisting_morphism m:based:side m:based:side_switch

