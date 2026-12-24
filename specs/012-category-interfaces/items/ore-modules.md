# ore-modules: skew (Ore) polynomial rings A[x;σ,δ] and their modules, iterated Ore and G-algebras
objects: a pair (A;σ,δ) of a ring A, σ∈End(A), δ a σ-derivation, and a left A[x;σ,δ]-module M; equivalently an A-module M with an additive map φ, φ(am)=σ(a)φ(m)+δ(a)m
morphisms: A-linear maps commuting with φ
kind: chosen (σ, δ and φ are data)
paired-with: none
equality: elements as in M; Ore polynomials by coefficients (written on the left); submodules by mutual membership
forgets-to: ore-modules.forget-to-modules
parallel-routes: none

### ore-modules.object
kind: constructor
statement: The data of the header: φ is a pseudo-linear map, M becomes a module over S=A[x;σ,δ] by x·m=φ(m). For M free with basis e and A commutative: φ(e_j)=Σ_ia_{ij}e_i, any matrix.
as-functor: Mod_S≅category of A-modules with pseudo-linear endomorphism.
why: none
origin: native
compute: finite free M over effective A: matrix of φ with σ, δ
engines: Sage: OreModule, pseudohom (https://github.com/sagemath/sage/blob/develop/src/sage/modules/ore_module.py) ; Sage: OreModules, ore_ring, twisting_morphism, twisting_derivation (https://github.com/sagemath/sage/blob/develop/src/sage/categories/ore_modules.py)
formal: mathlib SkewPolynomial (x·a = σ(a)x, the case δ=0) ; new for derivations δ and for the correspondence with pseudo-linear maps
needs: 020.skew-polynomial-ring 025.from-action
test: A=ℚ(t), δ=d/dt, φ(m)=m'+m/t ; not: φ is A-linear
from: cat:ore_modules:OreModules op:ore_modules:OreModules.twisting_morphism op:ore_modules:OreModules.twisting_derivation op:ore_modules:OreModules.ore_ring cap:oremodules.modules cap:recon-oremodules.documented-source-families

### ore-modules.forget-to-modules
kind: functor
statement: (M,φ)↦M, restriction along A→S; exact, conservative. Left adjoint N↦S⊗_AN, filtered by degree in x with graded pieces A_{σ^n}⊗_AN (A as right A-module through σ^n); for σ bijective S⊗_AN=⊕_n x^n⊗N.
as-functor: Mod_S→Mod_A.
why: σ bijective: truth, for A=k[t], σ(t)=0, δ=0 one has xt=0 and tx∉Σ_n x^nA
origin: derived ore-modules.object 025.restriction-of-scalars
compute: identity on data
engines: none
formal: mathlib ModuleCat.restrictScalars, SkewPolynomial.CRingHom (the map A→S for δ=0) ; new for the filtered left adjoint over a noncommutative ring
needs: ore-modules.object 025.restriction-of-scalars
test: S forgets to the free module on 1,x,x²,… ; not: φ is recovered from M
from: cap:oremodules.modules

### ore-modules.ore-polynomial-arithmetic
kind: method
statement: In S=A[x;σ,δ]: x^na=Σ_kc_{n,k}(a)x^k with c given by iterating σ, δ; degree, leading coefficient; if A is a domain and σ injective, S is a domain and degree is additive. Change of variable x'=ux+v (u unit) gives σ'=uσu^{-1}, δ'=uδ+vid−σ'(·)v.
as-functor: functor of (A,σ,δ) as in 020.skew-polynomial-ring.
why: A a domain and σ injective for additivity of degree: σ=ev_0 on k[t] has x·t=0
origin: native
compute: coefficient ring with σ,δ computable
engines: Sage: OrePolynomialRing, SkewPolynomialRing (https://github.com/sagemath/sage/blob/develop/src/sage/rings/polynomial/ore_polynomial_ring.py) ; Macaulay2: skewPolynomialRing, oreExtension (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/AssociativeAlgebras.m2)
formal: mathlib SkewPolynomial (δ=0)
needs: 020.skew-polynomial-ring
test: xi=−ix in ℂ[x;conj] ; not: evaluation at a∈A is a ring homomorphism
from: cap:noncommutative-polynomials.ore-and-skew

### ore-modules.division-gcd
kind: method
statement: Right division f=qg+r, deg r<deg g, if the leading coefficient of g is a unit; left division f=gq+r if moreover σ is bijective. Over a division ring A: S is left principal (Sf+Sg=S·gcrd(f,g)) and, for σ bijective, right principal; lclm(f,g) generates Sf∩Sg, deg lclm+deg gcrd=deg f+deg g.
as-functor: lattice of left ideals.
why: division ring: A=ℤ has (2,x); σ bijective for the left versions: k(t)[x;t↦t²] is not right Ore
origin: native
compute: Euclid's algorithm
engines: Sage: right_quo_rem, left_quo_rem, right_gcd, left_lcm, left_xgcd (https://github.com/sagemath/sage/blob/develop/src/sage/rings/polynomial/ore_polynomial_element.pyx)
formal: mathlib SkewPolynomial (the ring for δ=0) ; new for degree, division, gcrd and lclm
needs: ore-modules.ore-polynomial-arithmetic
test: in ℚ(t)[∂]: gcrd(∂²,∂)=∂ ; not: left and right gcd agree
from: cap:noncommutative-polynomials.ore-and-skew

### ore-modules.operator-action-and-evaluation
kind: method
statement: S acts on (A,φ) for a choice φ(1)=c: evaluation f(c)=f·1, equal to the remainder of f by x−c on the right. For δ=0, c=1: Σa_nx^n acts as Σa_nσ^n; product formula (fg)(c)=f(c^{g(c)})g(c) for g(c)≠0, c^u=σ(u)cu^{-1}+δ(u)u^{-1}, A a division ring.
as-functor: A as ore-module; S→End_ℤ(A).
why: A a division ring and g(c)≠0 for the conjugate c^u
origin: native
compute: iterate φ
engines: Sage: multi_point_evaluation, minimal_vanishing_polynomial, lagrange_polynomial (https://github.com/sagemath/sage/blob/develop/src/sage/rings/polynomial/skew_polynomial_ring.py)
formal: new from ore-modules.object
needs: ore-modules.object ore-modules.division-gcd
test: over 𝔽_{q^n}, σ=Frobenius: linearized polynomials ; not: a polynomial of degree d has at most d roots (its zero set has dimension ≤d over the fixed field for δ=0)
from: cap:noncommutative-polynomials.ore-and-skew

### ore-modules.center-and-reduced-norm
kind: method
statement: If A=k is a field, σ of order r with fixed field F and δ=0, then Z(S)=F[x^r] and S⊗Frac(Z) is a central simple algebra of degree r; Nrd,Trd,reduced characteristic polynomial from the matrix of right multiplication over k[x^r].
as-functor: Nrd:S→F[x^r] multiplicative, deg Nrd(f)=deg f in terms of x^r.
why: σ of finite order: otherwise Z(S)=F only
origin: native
compute: determinants over k[x^r]
engines: Sage: center, reduced_norm, reduced_trace, reduced_charpoly (https://github.com/sagemath/sage/blob/develop/src/sage/rings/polynomial/skew_polynomial_finite_order.pyx)
formal: mathlib Subalgebra.center, Algebra.IsCentral, IsSimpleRing (the notions) ; new for the centre of S, for the localisation and for the reduced norm
needs: ore-modules.ore-polynomial-arithmetic semisimple-algebras.reduced-norm-trace
test: ℂ[x;conj]: Z=ℝ[x²], Nrd(x−a)=±(x²−|a|²) ; not: Z(ℚ(t)[∂])∋∂
from: cap:noncommutative-polynomials.ore-and-skew

### ore-modules.factorization
kind: method
statement: Over a division ring S is a (non-commutative) factorial ring: irreducible factorizations exist, and two of them have the same length with factors similar up to permutation (f~g iff S/Sf≅S/Sg). Not unique as products. Over finite fields polynomial time algorithms.
as-functor: composition series of S/Sf.
why: division ring: gives finite length of S/Sf
origin: native
compute: via reduced norm over finite fields; via hyperexponential solutions for ℚ(t)[∂]
engines: Sage: factor, factorizations, is_irreducible (https://github.com/sagemath/sage/blob/develop/src/sage/rings/polynomial/skew_polynomial_finite_field.pyx) ; Singular: facWeyl (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/ncfactor.lib)
formal: mathlib Module.length, CompositionSeries.jordan_holder (applied to S/Sf) ; new for factorizations in S and for similarity
needs: ore-modules.division-gcd ore-modules.center-and-reduced-norm 025.composition-series
test: in ℂ[x;conj], x²−1=(x−u)(x+ū) for every |u|=1 ; not: factorization is unique up to units
from: cap:noncommutative-polynomials.ore-and-skew

### ore-modules.ore-function-field
kind: universal
statement: For A a division ring, S=A[x;σ,δ] satisfies the left Ore condition; its left fractions f^{-1}g form a division ring, for σ bijective also right fractions. Morphisms extend from (A,σ,δ).
as-functor: 020.ore-localization at nonzero elements.
why: division ring A (or left Ore domain with σ injective): left Ore condition from lclm
origin: derived ore-modules.division-gcd 020.ore-localization
compute: lclm normalizes fractions
engines: Sage: OreFunctionField (https://github.com/sagemath/sage/blob/develop/src/sage/rings/polynomial/ore_function_field.py)
formal: mathlib OreLocalization, OreLocalization.nonempty_oreSet_iff_of_noZeroDivisors, OreLocalization.instDivisionRingNonZeroDivisors ; new for the Ore condition of S and for extension of morphisms
needs: ore-modules.division-gcd 020.ore-localization
test: ∂^{-1}∈ℚ(t)(∂) ; not: right fractions exist for σ not surjective
from: cap:noncommutative-polynomials.ore-and-skew

### ore-modules.hom
kind: map
statement: Hom_S(M,N)={f∈Hom_A(M,N):fφ_M=φ_Nf}, an abelian group, module over the center-type subring A^{σ,δ}={a central:σa=a,δa=0}. Kernels, images, cokernels, coimages, sums, intersections, preimages; M→im→N; sections and retractions as solutions of additive equations.
as-functor: Mod_S is abelian.
why: A central fixed elements for linearity: a·f commutes with φ only then
origin: native
compute: over a field k with finite dimensional M: linear over the fixed field; torsion of cokernels over a PID
engines: Sage: hom, kernel, image, cokernel, coimage (https://github.com/sagemath/sage/blob/develop/src/sage/modules/ore_module_morphism.py) ; Sage: OreModule_homspace (https://github.com/sagemath/sage/blob/develop/src/sage/modules/ore_module_homspace.py)
formal: mathlib LinearMap (over S, and over A), Submodule.map, Submodule.comap, LinearMap.ker, LinearMap.range ; new for the description by φ and for the module structure over the constants
needs: ore-modules.object 025.hom-group 025.kernel 025.cokernel
test: Hom_S(S/S(∂−a),S/S(∂−b))={u:u'=(a−b)u} ; not: Hom_S is an A-module
from: cap:oremodules.modules cap:recon-oremodules.documented-source-families

### ore-modules.submodules-and-saturation
kind: method
statement: S-submodule generated by m's: A-span of φ^n(m_i). For A a PID and M free of finite rank, the saturation N^{sat}=N_{Frac}∩M of a φ-stable N is φ-stable when σ is injective; quotients M/N^{sat} are free.
as-functor: closure operator on Sub_S(M).
why: PID and finite rank: freeness of torsion free quotients; σ injective: am∈N⇒σ(a)φ(m)+δ(a)m∈N needs σ(a)≠0
origin: native
compute: Hermite and Smith forms
engines: Sage: span, quotient, saturate, fitting_index (https://github.com/sagemath/sage/blob/develop/src/sage/modules/ore_module.py)
formal: mathlib Submodule.span ; new for the span by powers of φ and for saturation
needs: ore-modules.hom 028.saturation
test: φ=t·d/dt on ℚ[t]: tℚ[t] is stable with saturation ℚ[t] ; not: every φ-stable submodule is saturated
from: cap:oremodules.modules

### ore-modules.companion-module
kind: constructor
statement: S/Sf for f monic of degree n: free over A on 1,x,…,x^{n−1}, φ the companion pseudo-linear map; Hom_S(S/Sf,M)={m:f·m=0}, the solutions of f in M. If A is a field of characteristic 0, σ=id and δ≠0, every finite dimensional M is cyclic.
as-functor: corepresents solutions.
why: δ≠0: for σ=id, δ=0 the module k² with φ=0 is not cyclic
origin: native
compute: division by f
engines: Sage: quotient_module (https://github.com/sagemath/sage/blob/develop/src/sage/rings/polynomial/ore_polynomial_ring.py) ; Sage: OreModule (https://github.com/sagemath/sage/blob/develop/src/sage/modules/ore_module.py)
formal: mathlib SkewPolynomial (the ring for δ=0) ; new for S/Sf, its basis, the companion map and cyclic vectors ; lean-categories CasCatalogue.Algebra.LinearAlgebra.companion (companion matrix over a commutative ring, σ=id, δ=0)
needs: ore-modules.division-gcd ore-modules.object
test: S/S(∂²−1): basis 1,∂ ; not: S/Sf=S/Sg implies f=g (similar polynomials)
from: cap:oremodules.modules cap:recon-oremodules.documented-source-families

### ore-modules.tensor-and-dual
kind: functor
statement: A commutative. δ=0: M⊗_AN with φ⊗φ; σ=id: φ⊗1+1⊗φ. Internal Hom_A(M,N): for σ=id φf=φ∘f−f∘φ; for δ=0 when the linearization φ^{lin}:σ^*M→M is bijective: φf=φ^{lin}_N∘σ^*f∘(φ^{lin}_M)^{-1}. Exterior and symmetric powers; determinant for M projective of constant rank.
as-functor: symmetric monoidal structures in the two cases.
why: φ^{lin} bijective (étale): truth, for M=N=A, φ_M=0, φ_N=σ no φ on Hom_A(M,N) makes the evaluation M⊗Hom_A(M,N)→N equivariant
origin: native
compute: Kronecker products
engines: none
formal: mathlib TensorProduct, TensorProduct.map, LinearMap (the underlying modules) ; new for all pseudo-linear structures
needs: ore-modules.object 025.tensor
test: det of a differential module: trace of the matrix ; not: a single formula φ⊗φ works for derivations
from: cap:oremodules.modules

### ore-modules.iterated-and-g-algebra
kind: constructor
statement: k a field: k⟨x₁..x_n⟩/(x_jx_i=c_{ij}x_ix_j+d_{ij}, i<j), c_{ij}∈k^×, lm(d_{ij})<x_ix_j for a monomial well-order. Nondegeneracy conditions ⇔ the ordered monomials x₁^{a₁}⋯x_n^{a_n} form a basis (G-algebra). Then left and right noetherian domain. Iterated Ore extensions with such relations are examples.
as-functor: presentation functor on data (c,d); gr is a skew polynomial ring.
why: the overlap conditions: without them k⟨x,y,z⟩ relations may collapse the algebra; well-order: Gröbner bases terminate
origin: native
compute: left, right, two-sided Gröbner bases
engines: Sage: NCPolynomialRing_plural, g_algebra (https://github.com/sagemath/sage/blob/develop/src/sage/rings/polynomial/plural.pyx) ; Oscar: pbw_algebra (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/PBWAlgebra.jl) ; Singular: ndcond, twostd (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/nctools.lib)
formal: new from FreeAlgebra and RingQuot
needs: 075.groebner-basis filtered-algebras.associated-graded-algebra ore-modules.ore-polynomial-arithmetic
test: U(sl₂), quantum plane yx=qxy ; not: any c,d give a PBW basis
from: cap:noncommutative-polynomials.plural

### ore-modules.weyl-algebra
kind: functor
statement: D_n(R)=R⟨x_i,∂_i⟩/([∂_i,x_j]=δ_{ij}, other commutators 0), basis x^a∂^b; coordinate free: for a module V with alternating form ω: T(V)/(v⊗w−w⊗v−ω(v,w)). Over a field of characteristic 0: simple, center k, gl.dim n; characteristic p: center k[x^p,∂^p]. Any finite or infinite index set.
as-functor: from modules with alternating form to associative algebras.
why: characteristic 0 for simplicity: x^p central in characteristic p
origin: native
compute: normal ordering
engines: Sage: DifferentialWeylAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/weyl_algebra.py) ; Oscar: weyl_algebra (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/PBWAlgebra.jl) ; Singular: annfs (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/dmod.lib)
formal: new from RingQuot
needs: ore-modules.iterated-and-g-algebra 075.presentation
test: ∂x=x∂+1 ; not: D_1 has nonzero finite dimensional modules in characteristic 0 (trace of 1)
from: m:rings:weyl_algebra cap:noncommutative-polynomials.plural

### ore-modules.q-commuting
kind: constructor
statement: For a matrix q_{ij}∈R^×, q_{ji}=q_{ij}^{-1}, q_{ii}=1: x_jx_i=q_{ij}x_ix_j for i<j, basis the ordered monomials; localization at the x_i: quantum torus, a twisted group algebra R_c[ℤ^{(I)}] with 2-cocycle c.
as-functor: functor from alternating bicharacters on ℤ^{(I)}.
why: none
origin: native
compute: exponent vectors with a scalar
engines: Sage: qCommutingPolynomials, qCommutingLaurentPolynomials (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/q_commuting_polynomials.py)
formal: mathlib SkewMonoidAlgebra (twist by an action, no cocycle) ; new for the relations, the monomial basis and twisting by a cocycle
needs: ore-modules.iterated-and-g-algebra 076.group-algebra
test: yx=qxy, y²x=q²xy² ; not: the ordered monomials are independent when q_{ij}q_{ji}≠1
from: cap:noncommutative-polynomials.plural

### ore-modules.frobenius-modules
kind: functor
statement: A of characteristic p, σ=Frobenius, δ=0: (M,φ) with linearization σ^*M→M. If A=k is a separably closed field and the linearization is bijective, dim M<∞, then M=k⊗_{𝔽_p}M^{φ=1}; for general fields étale φ-modules ≅ finite dimensional 𝔽_p-representations of Gal(k^{sep}/k).
as-functor: equivalence M↦(k^{sep}⊗M)^{φ=1} (Katz).
why: bijective linearization: φ=0 has no fixed points; finite dimension: continuity of the Galois action
origin: native
compute: kernel of φ−1, an additive equation
engines: Sage: OreModule (https://github.com/sagemath/sage/blob/develop/src/sage/modules/ore_module.py)
formal: mathlib WittVector.Isocrystal (Frobenius-semilinear automorphisms over Witt vectors, the analogue in characteristic zero), LinearMap.frobenius ; new for étale φ-modules over fields of characteristic p
needs: ore-modules.object ore-modules.tensor-and-dual 084.object
test: A=𝔽_p: M with φ∈GL ; not: every φ-module has a basis of fixed vectors over 𝔽_p
from: cap:recon-oremodules.documented-source-families
