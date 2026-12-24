# polynomial-rings: Polynomial rings with chosen variables
objects: (R,S): R a commutative ring, S a set of variables (any size); the ring R[S] with C:R→R[S], x:S→R[S]
morphisms: (φ:R→R', b:S→R'[S']): the ring morphism R[S]→R'[S'] with C(r)↦C(φ(r)), x_s↦b_s
kind: chosen
paired-with: 022-commutative-rings; functor polynomial-rings.forget-variables. Isomorphisms need not send variables to variables
equality: same R and S (names and order are labels); equality of elements is equality of coefficient functions
forgets-to: polynomial-rings.forget-variables polynomial-rings.coefficients
parallel-routes: R[S⊔T], R[S][T], R[T][S]: canonical isomorphisms, cell polynomial-rings.flattening. Degree in all variables and degree in one: different maps, no identification.

### polynomial-rings.forget-variables
kind: functor
statement: (R,S)↦R[S] as a commutative ring; full on R-morphisms by the universal property, not injective on objects or surjective.
as-functor: Kleisli category of the monad S↦U(R[S]) for fixed R; composition is substitution.
why: automorphisms: x↦x, y↦y+x² do not preserve the set of variables
origin: native
compute: substitution
engines: none
formal: mathlib MvPolynomial.aeval, MvPolynomial.comp_aeval
needs: 022.polynomial-ring
test: k[x] with variable x and with x+1 are isomorphic objects with different variables; not: the ring R[S] determines |S| (R=k[x_1,x_2,…]: R[y]≅R).
from: m:rings:Polynomial m:rings:MPolynomial m:rings:change_variable_name m:rings:variable_name m:rings:gens m:rings:ngens m:rings:gen m:rings:is_gen m:rings:polynomial_is_variable m:rings:gens_dict

### polynomial-rings.coefficients
kind: map
statement: f=Σ_αa_αx^α, α∈ℕ^(S), finite support supp(f); c_α:R[S]→R is R-linear; c_0 is the constant coefficient, a ring morphism with C section. f constant iff supp⊆{0}. Monomial: x^α; term: ax^α. Listing supp in a chosen order gives the coefficient list, exponents and number of terms.
as-functor: Isomorphism of R-modules R[S]≅R^(ℕ^(S)); it is a map to based modules.
why: none
origin: native
compute: dense for |S|=1, sparse dictionaries otherwise
engines: Sage: coefficients (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx), monomials, exponents, constant_coefficient, monomial_coefficient, list (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: coeff, monomials, exponent_vectors (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/MPoly.jl) ; Macaulay2: coefficients, monomials (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; PARI: Vec, polcoef (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Singular: coef (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: coeffs (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py), monoms (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py)
formal: mathlib AddMonoidAlgebra.coeff (Polynomial and MvPolynomial are monoid algebras) ; MvPolynomial.support ; MvPolynomial.constantCoeff
needs: 022.polynomial-ring 054.basis 001.finitely-supported-functions
test: 3x²y−5: over ℤ support {(2,1),(0,0)}, 2 terms, constant coefficient −5; not: c_α(fg)=c_α(f)c_α(g).
from: m:rings:coefficients m:rings:constant_coefficient m:rings:ConstantPolynomialSection m:rings:exponents m:rings:list m:rings:monomial m:rings:monomials m:rings:monomial_coefficient m:rings:monomial_coefficients m:rings:iterator_exp_coeff m:rings:number_of_terms m:rings:is_constant m:rings:is_monomial m:rings:is_term m:rings:Polynomial_generic_dense m:rings:base_ring cap:rings.core m:rings:variables

### polynomial-rings.degree
kind: map
statement: deg f=max|α| over supp(f), deg 0=−∞; deg_s f in one variable; weighted degree Σw_sα_s. deg(fg)≤deg f+deg g, equality over a domain; deg(f+g)≤max.
as-functor: To (ℕ∪{−∞},+); filtration R[S]_{≤d}, exhaustive, with R[S]_{≤d}·R[S]_{≤e}⊆R[S]_{≤d+e}.
why: domain (or regular leading coefficient): (2x+1)²=1 over ℤ/4
origin: native
compute: over a ring with undecidable equality the degree is not computable; for floating coefficients the leading term may be spurious
engines: Sage: degree (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx), weighted_degree (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; AbstractAlgebra: degree (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl), total_degree (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/MPoly.jl) ; Macaulay2: degree (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; PARI: poldegree (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Singular: deg (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: degree (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py), total_degree (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py) ; GAP: DegreeOfLaurentPolynomial (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Polynomial.degree, Polynomial.degree_mul, Polynomial.degree_mul_le, MvPolynomial.totalDegree, MvPolynomial.totalDegree_mul, MvPolynomial.totalDegree_mul_of_isDomain, MvPolynomial.degreeOf, MvPolynomial.weightedTotalDegree
needs: polynomial-rings.coefficients
test: deg(x²y+x)=3, deg_x=2; not: deg(x+(−x+1))=1.
from: m:rings:degree m:rings:weighted_degree m:rings:Polynomial_generic_dense_inexact

### polynomial-rings.leading-coefficient
kind: map
statement: One variable, f≠0: lc(f)=coefficient of x^{deg f}; f monic if lc=1; f/lc(f) for R a field. Trailing term: least exponent in the support. In several variables these depend on a monomial order (groebner-ideals.leading-term).
as-functor: lc(fg)=lc(f)lc(g) over a domain; monic polynomials form a monoid.
why: f≠0; field to normalise: 2x+1 over ℤ has no monic associate
origin: native
compute: read off
engines: Sage: leading_coefficient, is_monic, monic (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx), leading_support, trailing_support (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; AbstractAlgebra: leading_coefficient, trailing_coefficient (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/MPoly.jl), is_monic (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; Macaulay2: leadCoefficient (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; PARI: pollead (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: LC, monic (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py)
formal: mathlib Polynomial.leadingCoeff ; Polynomial.Monic ; Polynomial.trailingCoeff
needs: polynomial-rings.degree
test: lc(3x²+1)=3; not: lc(f+g)=lc(f)+lc(g) for deg f=deg g with cancellation.
from: m:rings:leading_coefficient m:rings:is_monic m:rings:monic m:rings:leading_support m:rings:trailing_support

### polynomial-rings.monic-of-degree
kind: functor
statement: For n∈ℕ and a commutative ring R let M_n(R)={p∈R[x] : coeff_n(p)=1 and coeff_k(p)=0 for k>n}. The map p↦(coeff_0 p,…,coeff_{n−1} p) is a bijection M_n(R)≅R^n, natural in R. So M_n is represented by ℤ[a_0,…,a_{n−1}] with universal element x^n+a_{n−1}x^{n−1}+…+a_0. Multiplication gives M_m×M_n→M_{m+n}, and the characteristic polynomial is a natural map Mat_{n×n}(R)→M_n(R).
as-functor: CommRing→Sets, corepresentable; both maps are natural transformations.
why: none
origin: derived 022.polynomial-ring polynomial-rings.coefficients
compute: the coefficient vector of length n
engines: Sage: monics (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_ring.py)
formal: mathlib Polynomial.monicEquivDegreeLT, Matrix.charpoly_map
needs: polynomial-rings.coefficients 022.polynomial-ring matrices-r.characteristic-polynomial
test: M_3(𝔽_2) has 8 elements, and M_n(0) has one element for the zero ring. not: M_n(R) is the set of monic polynomials of degree n for every ring R (over the zero ring the only polynomial has no degree n).
from: ; lean-categories #262 lean-categories #239

### polynomial-rings.cardinality
kind: theorem
statement: For a commutative ring R≠0 and a nonempty set S, |R[x_s : s∈S]|=max(|R|,|S|,ℵ₀). For S=∅ the cardinality is |R|, and for R=0 it is 1.
as-functor: invariant under isomorphisms of R and bijections of S.
why: R≠0 and S≠∅: the two excluded cases give |R[x_S]| = 1 and |R|.
origin: derived 022.polynomial-ring 003.product
compute: cardinal arithmetic with the symbols of 003
engines: none
formal: mathlib MvPolynomial.cardinalMk_eq_max, Polynomial.cardinalMk_eq_max
needs: 022.polynomial-ring 003.sum 003.product
test: |ℤ[x_1,…,x_5]|=|𝔽_2[x]|=ℵ₀. not: ℂ[x] is countable.
from: ; lean-categories #262

### polynomial-rings.homogeneous-components
kind: constructor
statement: R[S]=⊕_dR[S]_d; R[S]_d free with basis the monomials of degree d, C(n+d−1,d) of them for |S|=n. f homogeneous iff f∈R[S]_d for some d. Homogenisation, f≠0: f^h=t^{deg f}f(x/t)∈R[S⊔{t}], dehomogenisation t=1. Weighted gradings likewise.
as-functor: Grading; f↦f^h is multiplicative over a domain, not additive.
why: S finite for finite rank
origin: native
compute: group terms by degree; enumerate compositions of d
engines: Sage: homogeneous_components, is_homogeneous, homogenize (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx), monomials_of_degree (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ring_base.pyx) ; Oscar: homogeneous_component, is_homogeneous (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-graded.jl) ; Macaulay2: homogenize, isHomogeneous, basis (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: homog (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: homogenize (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py)
formal: mathlib MvPolynomial.homogeneousComponent, MvPolynomial.IsHomogeneous, MvPolynomial.homogeneousSubmodule, MvPolynomial.gradedAlgebra, Polynomial.homogenize (the grading, and homogenisation of a polynomial in one variable) ; new (the count of monomials as a rank and homogenisation in several variables)
needs: polynomial-rings.degree 046.product-traversal
test: (x²+y)^h=x²+yt; k[x,y]_3 has dimension 4; not: x²+y is homogeneous for the standard grading.
from: m:rings:homogeneous_components m:rings:is_homogeneous m:rings:homogenize m:rings:monomials_of_degree m:rings:polynomials m:rings:monics

### polynomial-rings.flattening
kind: cell
statement: R[S][T]≅R[S⊔T]≅R[T][S]; R[S]≅R[S_0][S∖S_0] for S_0⊆S: f viewed as a polynomial in x_s with coefficients in the others. For |S| infinite R[S]=∪R[S_0], S_0 finite.
as-functor: Natural isomorphism of functors in R, coherent (pentagon-type identities from ⊔).
why: none
origin: native
compute: regroup exponents
engines: Sage: flattening_morphism, univariate_ring (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ring_base.pyx), polynomial (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; AbstractAlgebra: to_univariate (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/MPoly.jl) ; Macaulay2: flattenRing (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; SymPy: Poly (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib MvPolynomial.sumAlgEquiv ; MvPolynomial.finSuccEquiv ; MvPolynomial.optionEquivLeft
needs: polynomial-rings.coefficients 001.coproduct
test: xy²+x=(y²+1)x in R[y][x]; not: deg_x is preserved under identifying R[x][y] with polynomials in y alone.
from: m:rings:flattening_morphism m:rings:polynomial m:rings:univariate_ring m:rings:variable_names_recursive

### polynomial-rings.partial-derivative
kind: map
statement: ∂_s:R[S]→R[S], the R-derivation with ∂_sx_t=δ_{st}; commuting; Der_R(R[S])=Π_sR[S]∂_s. Gradient (∂_sf)_s; Euler: Σx_s∂_sf=df for f homogeneous of degree d; Hasse derivatives with x^n↦C(n,i)x^{n−i}.
as-functor: Object of Der; chain rule for substitution.
why: char p: ∂(x^p)=0, so f'=0 does not imply constant
origin: derived 022.derivation-module
compute: termwise
engines: Sage: derivative, gradient (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; AbstractAlgebra: derivative (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; Macaulay2: diff, jacobian (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; PARI: deriv (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Singular: diff (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: diff (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py) ; GAP: Derivative (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib MvPolynomial.pderiv, MvPolynomial.mkDerivation, MvPolynomial.IsHomogeneous.sum_X_mul_pderiv, Polynomial.derivative, Polynomial.hasseDeriv
needs: 022.derivation-module 022.polynomial-ring
test: ∂_x(x²y)=2xy; not: ∂(fg)=∂f·∂g.
from: api:001-A73 leaf:001-r73 m:rings:derivative m:rings:gradient

### polynomial-rings.division-by-monic
kind: map
statement: g∈R[x] with lc(g)∈R^×: unique q,r with f=qg+r, deg r<deg g. For any g≠0: pseudo-division lc(g)^δf=qg+r, δ=max(deg f−deg g+1,0). f(a)=remainder by x−a.
as-functor: R[x]/(g) free with basis 1,…,x^{deg g−1}.
why: lc unit: x by 2x over ℤ has no such q,r; for K a field K[x] is Euclidean
origin: native
compute: long division; Newton inversion of the reversed divisor
engines: Sage: quo_rem, pseudo_quo_rem (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: divrem (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl), pseudodivrem (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; PARI: divrem (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: div (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py), pdiv (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py) ; Macaulay2: quotientRemainder (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Polynomial.divByMonic, Polynomial.modByMonic, Polynomial.div_modByMonic_unique, Polynomial.modByMonic_add_div ; new for pseudo-division
needs: polynomial-rings.leading-coefficient 022.adjoin-root
test: x³=(x)(x²+1)+(−x); pseudo: 2²x²=(2x−1)(2x+1)+1; not: quotient and remainder exist for g=2x over ℤ.
from: api:022-A09 leaf:022-r09 m:rings:quo_rem m:rings:pseudo_quo_rem m:rings:PolynomialRing_field

### polynomial-rings.gcd-over-field
kind: functor
statement: K a field: K[x] is Euclidean with δ=deg; gcd monic, xgcd g=ua+vb, for a,b≠0 not associate unique with deg u<deg b/g, deg v<deg a/g. gcd does not change under K⊆L.
as-functor: Object of euclidean-domains-with-function.division and normalized GCD domains; K↦(K[x],deg) functor on Fields.
why: field: over ℤ/4 no gcd theory; over a UFD use gcd-domains.gcd-of-polynomials
origin: derived euclidean-domains-with-function.euclidean-algorithm normalized-gcd-domains.gcd-map
compute: Euclid, half-gcd, modular
engines: Sage: gcd (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx), xgcd (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: gcdx (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; PARI: gcd, bezout (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: gcdex (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py) ; Macaulay2: gcd (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Polynomial.instEuclideanDomain ; Polynomial.gcd_map
needs: euclidean-domains-with-function.euclidean-algorithm normalized-gcd-domains.gcd-map polynomial-rings.division-by-monic
test: gcd(x²−1,x³−1)=x−1; not: gcd over ℚ of integer polynomials is always integral and primitive without normalising.
from: cap:polynomials.extended-gcd m:rings:gcd m:rings:xgcd m:rings:PolynomialRing_field

### polynomial-rings.sylvester-matrix
kind: constructor
statement: f,g of formal degrees m,n≥0: Syl_{m,n}(f,g) of size m+n, matrix of (u,v)↦uf+vg on R[x]_{<n}×R[x]_{<m}→R[x]_{<m+n}.
as-functor: Functor in R for fixed (m,n).
why: formal degrees are part of the data: under reduction the true degree can drop
origin: native
compute: write down
engines: Sage: sylvester_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; AbstractAlgebra: sylvester_matrix (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; PARI: polsylvestermatrix (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: sylvester (https://github.com/sympy/sympy/blob/master/sympy/polys/subresultants_qq_zz.py)
formal: mathlib Polynomial.sylvester, Polynomial.sylvesterMap
needs: polynomial-rings.coefficients matrices-r.matrix
test: x²+bx+c, 2x+b: 3×3 with det 4c−b²; not: its size is deg f·deg g.
from: m:rings:sylvester_matrix

### polynomial-rings.resultant
kind: map
statement: m+n≥1: Res_{m,n}(f,g)=det Syl_{m,n}∈(f,g)∩R; =lc(f)^nΠg(α_i) when deg f=m and f=lc(f)Π(x−α_i). Res=0 iff a common root in K̄ or both formal leading coefficients vanish (domain R). Res(f,g_1g_2)=Res(f,g_1)Res(f,g_2); Res(g,f)=(−1)^{mn}Res(f,g).
as-functor: Commutes with φ:R→R' for fixed (m,n).
why: formal degrees fixed for naturality: x+1,2x+1 mod 2
origin: native
compute: subresultant sequence, modular methods, evaluation–interpolation
engines: Sage: resultant (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: resultant (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; PARI: polresultant (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Macaulay2: resultant (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: resultant (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: resultant (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py) ; GAP: Resultant (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Polynomial.resultant, Polynomial.resultant_comm, Polynomial.resultant_mul_right, Polynomial.resultant_eq_prod_eval, Polynomial.resultant_eq_zero_iff
needs: polynomial-rings.sylvester-matrix
test: Res(x²−2,x−1)=−1; not: Res(f,g)=0 implies a common root in R.
from: m:rings:resultant

### polynomial-rings.discriminant
kind: map
statement: f of degree n≥1, a=lc f: disc(f)=(−1)^{n(n−1)/2}Res(f,f')/a=a^{2n−2}Π_{i<j}(α_i−α_j)², an integer polynomial in the coefficients; disc(fg)=disc f·disc g·Res(f,g)². For generic coefficients: the universal discriminant.
as-functor: Commutes with base change for fixed n; for monic f, disc=0 in a field iff f has a multiple root in an algebraic closure.
why: n fixed: as a polynomial of formal degree 2, 0x²+bx+c has disc b²
origin: native
compute: from the resultant, exact division by a done universally
engines: Sage: discriminant (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx), universal_discriminant (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: discriminant (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; PARI: poldisc (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Macaulay2: discriminant (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; SymPy: discriminant (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py) ; GAP: Discriminant (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Polynomial.discr, Polynomial.resultant_deriv (definition and the relation with the resultant), Cubic.discr_eq_prod_three_roots (degree three) ; new (the product over root differences in every degree and the product rule)
needs: polynomial-rings.resultant polynomial-rings.partial-derivative
test: x²+bx+c: b²−4c; x³+px+q: −4p³−27q²; not: disc(f)≠0 implies f irreducible.
from: m:rings:discriminant m:rings:universal_discriminant

### polynomial-rings.subresultants
kind: constructor
statement: S_j(f,g), 0≤j<min(m,n): determinant polynomials of submatrices of Syl, deg S_j≤j. S_0=Res up to sign. Over a domain, with one of the formal degrees attained: the degree of gcd(f,g) is the least j with coefficient of x^j in S_j nonzero, the gcd is then S_j up to Frac(R)^×; if there is none, the gcd is the one of f, g of smaller degree. S_j=u_jf+v_jg.
as-functor: Commutes with base change for fixed degrees; refines the remainder sequence over Frac(R).
why: domain for the gcd statement
origin: native
compute: fraction-free remainder sequence
engines: Sage: subresultants (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; SymPy: subresultants (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py) ; PARI: polresultantext (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; AbstractAlgebra: pseudorem (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl)
formal: new
needs: polynomial-rings.sylvester-matrix polynomial-rings.gcd-over-field
test: f=(x−1)(x−2),g=(x−1)(x−3): S_0=0,S_1~x−1; not: S_1 is the gcd whenever S_0≠0.
from: m:rings:subresultants

### polynomial-rings.multivariate-resultant
kind: constructor
statement: n forms f_i of degrees d_i in n variables: Res∈ℤ[coefficients], irreducible, zero at a point of a field k iff the f_i have a common nonzero zero in k̄; Res(x_i^{d_i})=1. Macaulay: Res=det M/det M', M in degree Σ(d_i−1)+1.
as-functor: Commutes with base change; n=2 is polynomial-rings.resultant homogenised; linear forms give det.
why: homogeneous, number of forms=number of variables
origin: native
compute: Macaulay matrices; perturb when det M'=0; Dixon and sparse variants
engines: Sage: macaulay_resultant (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; SymPy: MacaulayResultant (https://github.com/sympy/sympy/blob/master/sympy/polys/multivariate_resultants.py)
formal: new
needs: polynomial-rings.homogeneous-components matrices-r.matrix polynomial-rings.resultant
test: Three linear forms: 3×3 determinant; not: Res detects common zeros where all variables are 0.
from: m:rings:macaulay_resultant

### polynomial-rings.roots-with-multiplicity
kind: constructor
statement: L⊇R domain, f∈R[x]∖0: {(a,m): f=(x−a)^mg, g(a)≠0, a∈L}, Σm≤deg f, equality iff f splits in L. Numerical variant: discs around complex roots with multiplicity.
as-functor: Covariant in L for injective maps; m(a)>1 iff f'(a)=0 also.
why: L a domain: x²−1 has four roots in ℤ/8, so Σm≤deg f fails; f≠0: every element is a root of 0
origin: native
compute: linear factors over L; complex approximations by Aberth or companion eigenvalues, certified by discs; one root suffices for splitting-field steps
engines: Sage: roots, any_root, complex_roots (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: roots (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/Misc/Poly.jl) ; Hecke: roots (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Poly.jl) ; PARI: polroots, nfroots, polrootsmod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Macaulay2: roots (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: laguerre (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: roots (https://github.com/sympy/sympy/blob/master/sympy/polys/polyroots.py), nroots (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py) ; GAP: RootsOfPolynomial (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Polynomial.roots, Polynomial.rootMultiplicity, Polynomial.card_roots', Polynomial.splits_iff_card_roots
needs: 022.evaluation unique-factorization-domains.polynomial-factorisation
test: x³−x²−x+1: roots 1 (2), −1 (1); not: every cubic over ℚ has a rational root.
from: api:001-A44 leaf:001-r44 api:022-A09 leaf:022-r09 m:rings:roots m:rings:any_root m:rings:complex_roots cap:polynomials.univariate-factorization

### polynomial-rings.newton-iteration
kind: map
statement: x_{k+1}=x_k−f(x_k)/f'(x_k); f(x_{k+1})∈(f(x_k)²) in any ring where f'(x_k) is a unit. Converges quadratically in complete valued fields near simple roots.
as-functor: Rational self-map N_f of the projective line over a field of characteristic 0, deg f≥2: fixed points are the zeros of f (superattracting iff simple, multiplier 1−1/m at a zero of multiplicity m) and ∞.
why: f'(x_k) unit; over ℝ convergence is local: x³−2x+2 from 0 cycles 0,1
origin: native
compute: exact in ℚ (heights double), or with increasing precision
engines: Sage: newton_raphson (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; PARI: polrootsreal (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: nsolve (https://github.com/sympy/sympy/blob/master/sympy/solvers/solvers.py)
formal: mathlib Polynomial.newtonMap, Polynomial.aeval_pow_two_pow_dvd_aeval_iterate_newtonMap (quadratic growth of divisibility), Polynomial.existsUnique_nilpotent_sub_and_aeval_eq_zero (nilpotent value), hensels_lemma (p-adic integers) ; new (convergence in complete valued fields)
needs: polynomial-rings.partial-derivative 022.evaluation
test: x²−2 from 1: 3/2,17/12; not: the iteration converges from every start.
from: m:rings:newton_raphson

### polynomial-rings.composition-and-decomposition
kind: map
statement: f∘g=f(g(x)); (R[x],∘,x) is a monoid, right distributive over + and ·; deg(f∘g)=deg f·deg g over a domain for g nonconstant, f≠0. Decomposition f=g∘h with deg g,h>1 exists or not; over char 0 the h monic with h(0)=0 is found by linear algebra. f(x^k), shift f(x+c), reversal x^nf(1/x).
as-functor: End of R[x] as R-algebra, contravariant identification f↦(x↦f).
why: char∤deg g for Ritt-type algorithms
origin: native
compute: Horner; Brent–Kung
engines: Sage: compose_power, reverse, shift, reciprocal_transform (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: compose, shift_left (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl), reverse (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; PARI: subst, polrecip (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: decompose (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py), compose (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib Polynomial.comp, Polynomial.comp_assoc, Polynomial.natDegree_comp, Polynomial.reverse, Polynomial.taylor ; new (functional decomposition)
needs: 022.evaluation polynomial-rings.degree
test: x⁴+2x²+2=(y²+1)∘(x²+1); not: f∘(g+h)=f∘g+f∘h.
from: m:rings:compose_power m:rings:reverse m:rings:shift m:rings:reciprocal_transform

### polynomial-rings.operations-on-roots
kind: map
statement: For monic f=Π(x−α_i), g=Π(x−β_j): f⊗g=Π(x−α_iβ_j), f⊕g=Π(x−(α_i+β_j)), quotient and difference (β_j≠0); Adams ψ^kf=Π(x−α_i^k); symmetric power Π_{|I|=k}(x−Πα_{i∈I}) and exterior. Coefficients are integer polynomials in those of f,g.
as-functor: Λ-ring structure on classes of monic polynomials with ⊗ as product and multiplication of polynomials as sum (Grothendieck ring of endomorphisms).
why: monic; g(0)≠0 for quotients
origin: native
compute: resultants Res_y(f(y),y^ng(x/y)); power sums over ℚ
engines: Sage: composed_op, adams_operator_on_roots, symmetric_power (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: resultant (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; PARI: polresultant (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new
needs: polynomial-rings.resultant polynomial-rings.symmetric-and-newton
test: (x²−2)⊕(x²−3)=x⁴−10x²+1; not: (x²−2)⊗(x²−3) is irreducible (it is (x²−6)²).
from: m:rings:composed_op m:rings:adams_operator_on_roots m:rings:symmetric_power

### polynomial-rings.symmetric-and-newton
kind: theorem
statement: S_n acts on R[x_1..x_n]; the invariants are R[e_1..e_n]. Newton, for all k≥1 with e_k=0 for k>n: ke_k=Σ_{i=1}^k(−1)^{i−1}e_{k−i}p_i; so over ℚ-algebras power sums p_1..p_n generate too. Alternating polynomials: Vandermonde·symmetric.
as-functor: Fixed points of the S_n-action functor; stable maps n+1→n by x_{n+1}=0.
why: ℚ⊆R for power sums: e_2=(p_1²−p_2)/2
origin: native
compute: leading monomial rewriting
engines: Sage: is_symmetric (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; AbstractAlgebra: polynomial_to_power_sums, power_sums_to_polynomial (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; SymPy: symmetrize (https://github.com/sympy/sympy/blob/master/sympy/polys/polyfuncs.py) ; PARI: polsym (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib MvPolynomial.esymmAlgEquiv ; MvPolynomial.IsSymmetric ; MvPolynomial.mul_esymm_eq_sum
needs: 022.polynomial-ring 074.orbits
test: x²+y²=e_1²−2e_2; not: x²y+y²z+z²x is symmetric.
from: m:rings:is_symmetric ; Mathlib RingTheory/MvPolynomial/Symmetric

### polynomial-rings.interpolation
kind: constructor
statement: Pairwise distinct a_0..a_n∈K, b_i∈K: a unique f, deg f≤n, f(a_i)=b_i. Lagrange: f=Σb_iΠ_{j≠i}(x−a_j)/(a_i−a_j); Newton form with divided differences [a_0..a_k]. In several variables unisolvence is a condition on the points for the chosen monomials.
as-functor: Isomorphism K[x]_{≤n}≅K^{n+1}, the Chinese remainder isomorphism for (x−a_i).
why: a_i−a_j units: over ℤ, f(0)=0,f(2)=1 has no solution with integer coefficients
origin: native
compute: O(n²), or O(M(n)log n) by product trees
engines: Sage: lagrange_polynomial, divided_difference (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_ring.py), interpolation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ring_base.pyx) ; AbstractAlgebra: interpolate (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; PARI: polinterpolate (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: interpolate (https://github.com/sympy/sympy/blob/master/sympy/polys/polyfuncs.py) ; GAP: InterpolatedPolynomial (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Lagrange.interpolate, Lagrange.basis ; new for the Newton form and several variables
needs: 022.evaluation principal-ideal-domains.chinese-remainder 023.is-field
test: (0,1),(1,2),(2,5): x²+1; not: f of degree ≤n+1 is unique.
from: m:rings:lagrange_polynomial m:rings:divided_difference m:rings:interpolation

### polynomial-rings.dispersion
kind: map
statement: disp(f,g)={k∈ℕ: gcd(f(x),g(x+k))≠1}, k with a nonconstant common factor; finite for f,g≠0 over a field of characteristic 0; its maximum is the dispersion, −∞ if empty.
as-functor: Invariant under common shifts and scalar multiples; depends only on squarefree parts.
why: char 0: over F_p, x and x+p coincide, so the set is infinite; nonzero f,g
origin: native
compute: integer roots of Res_x(f(x),g(x+k)), or factorisation and comparison of factors
engines: Sage: dispersion, dispersion_set (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; SymPy: dispersion, dispersionset (https://github.com/sympy/sympy/blob/master/sympy/polys/dispersion.py)
formal: new
needs: polynomial-rings.resultant polynomial-rings.gcd-over-field
test: f=x(x+3): dispersion set {0,3}; not: dispersion of x²+1 over ℚ is empty (0 is in it).
from: m:rings:dispersion m:rings:dispersion_set

### polynomial-rings.newton-polytope
kind: constructor
statement: New(f)=convex hull of supp(f)⊂ℝ^S, a lattice polytope. New(fg)=New(f)+New(g) over a domain; New(f+g)⊆conv(New f∪New g). Over a field, f is irreducible if New(f) is Minkowski-indecomposable as a lattice polytope, not a point, and no variable divides f.
as-functor: Monoid morphism R[S]∖0→lattice polytopes; volume bounds zeros in the torus (Bernstein–Kushnirenko).
why: domain, f≠0; S finite
origin: native
compute: convex hull
engines: Sage: newton_polytope (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; Oscar: newton_polytope (https://github.com/oscar-system/Oscar.jl/blob/master/src/PolyhedralGeometry/Polyhedron/standard_constructions.jl) ; PARI: newtonpoly (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new (the convex hull of MvPolynomial.support; for one variable the lower boundary is in lean-categories LeanCategories/Algebra/NewtonPolygonData.lean)
needs: polynomial-rings.coefficients
test: 1+x+y+xy is a square; not: New(f)=New(g) implies f=cg.
from: m:rings:newton_polytope

### polynomial-rings.cyclotomic
kind: constructor
statement: Φ_n=Π_{(k,n)=1}(x−ζ_n^k)∈ℤ[x], degree φ(n); x^n−1=Π_{d|n}Φ_d; irreducible over ℚ. Kronecker: monic f∈ℤ[x], f(0)≠0, all roots in |z|≤1 ⇒ f is a product of Φ_d's. Cyclotomic part of f: product of its cyclotomic factors.
as-functor: n↦Φ_n; for p|n: Φ_{pn}(x)=Φ_n(x^p); for p∤n: Φ_n(x)Φ_{pn}(x)=Φ_n(x^p).
why: irreducible over ℚ, not over F_p in general: for p∤n all irreducible factors have degree ord_n(p)
origin: native
compute: exact division or Möbius product; Graeffe test
engines: Sage: cyclotomic_polynomial (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_ring.py), is_cyclotomic, is_cyclotomic_product, has_cyclotomic_factor, cyclotomic_part (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; Nemo: cyclotomic (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz_poly.jl) ; PARI: polcyclo, poliscyclo, poliscycloprod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: CyclotomicPolynomial (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: cyclotomic_poly (https://github.com/sympy/sympy/blob/master/sympy/polys/specialpolys.py)
formal: mathlib Polynomial.cyclotomic, Polynomial.prod_cyclotomic_eq_X_pow_sub_one, Polynomial.cyclotomic.irreducible_rat, NumberField.Embeddings.pow_eq_one_of_norm_le_one, Polynomial.cyclotomic_dvd_of_mahlerMeasure_eq_one
needs: unique-factorization-domains.factorisation 022.roots-of-unity
test: Φ_12=x⁴−x²+1; not: all coefficients of Φ_n are 0,±1 (Φ_105).
from: m:rings:cyclotomic_polynomial m:rings:is_cyclotomic m:rings:is_cyclotomic_product m:rings:has_cyclotomic_factor m:rings:cyclotomic_part

### polynomial-rings.weil-polynomials
kind: constructor
statement: q-Weil polynomial: f∈ℤ[x] monic with all complex roots of absolute value √q. For given degree and q finitely many. Trace polynomial: after removing real roots f(x)=x^gT(x+q/x), T∈ℤ[x] monic of degree g with all roots real in [−2√q,2√q].
as-functor: Invariant of finite-field objects: characteristic polynomial of Frobenius.
why: monic for finiteness
origin: native
compute: enumerate T with Sturm tests on successive derivatives
engines: Sage: weil_polynomials (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_ring.py), is_weil_polynomial, trace_polynomial (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx)
formal: new
needs: ordered-fields.real-root-count polynomial-rings.composition-and-decomposition
test: x²−2x+5 is 5-Weil with T=x−2; not: x²−5x+5 is (real roots of different size).
from: m:rings:weil_polynomials m:rings:is_weil_polynomial m:rings:trace_polynomial cap:function-fields.function-field-jacobians

### polynomial-rings.integer-polynomial-heights
kind: map
statement: f=Σa_αx^α over a number field: global height Π_v max_α|a_α|_v; local height at v: log max|a_α|_v. For f∈ℤ[x]: Mahler measure M(f)=|lc f|Πmax(1,|α_i|), M(fg)=M(f)M(g); Gelfond: 2^{−d}H(f)H(g)≤H(fg)≤2^dH(f)H(g), d=deg(fg). Factor bound: |g|_∞≤2^{deg g}M(f).
as-functor: M is a monoid morphism ℤ[x]∖0→ℝ_{≥1}; H is only quasi-multiplicative.
why: f≠0
origin: native
compute: M(f) numerically with error bound; factor coefficients by Mignotte
engines: Sage: global_height, local_height (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; PARI: polrootsbound (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Polynomial.mahlerMeasure, Polynomial.mahlerMeasure_mul, Polynomial.mahlerMeasure_eq_leadingCoeff_mul_prod_roots, Polynomial.norm_coeff_le_choose_mul_mahlerMeasure, Polynomial.finite_mahlerMeasure_le, Polynomial.gaussNorm_mul ; new (global heights and the inequality of Gelfond)
needs: number-fields.heights polynomial-rings.coefficients
test: M(x²−x−1)=(1+√5)/2; not: H(fg)=H(f)H(g).
from: m:rings:global_height m:rings:local_height m:rings:local_height_arch ; Mathlib Analysis/Polynomial/MahlerMeasure

### polynomial-rings.invariants-of-forms
kind: constructor
statement: GL_n(R) acts on R[x_1..x_n]_d by substitution. Binary forms: invariants (discriminant), covariants; a form f over ℤ of degree ≥3 without multiple roots, or positive definite quadratic, is SL_2(ℤ)-equivalent to a reduced one, whose covariant point z(f)∈ℍ lies in the standard fundamental domain (Cremona–Stoll).
as-functor: Functor in R of GL_n-representations Sym^d.
why: for degree d≥3 no root of multiplicity ≥d/2, for z(f) to exist; an indefinite quadratic form has a geodesic in ℍ instead of a point
origin: native
compute: numerical covariant with continued-fraction steps; exact check of the result
engines: Sage: reduced_form (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; Oscar: invariant_ring (https://github.com/oscar-system/Oscar.jl/blob/master/src/InvariantTheory/invariant_rings.jl)
formal: new
needs: polynomial-rings.homogeneous-components 074.orbits polynomial-rings.discriminant
test: x²+2xy+2y² is SL_2(ℤ)-equivalent to x²+y²; not: equal discriminants imply equivalent forms.
from: m:rings:reduced_form

### polynomial-rings.primitive-fibre
kind: method
statement: For a commutative ring R and f∈R[x], D(f)={p∈R[x]: p'=f}. It is empty or a coset of ker(d/dx)={p: n·p_n=0 for n≥1}. If ℚ⊆R, D(f) is not empty, the kernel is R, and for a,c∈R exactly one p∈D(f) has p(a)=c.
as-functor: natural in R: φ:R→S maps D(f) into D(φf).
why: ℚ⊆R: over 𝔽_p the polynomial x^{p−1} has no primitive, and x^p has derivative 0 (truth).
origin: native
compute: solve n·p_n=f_{n−1} in R for each n; in a ring with decidable divisibility by integers.
engines: Sage: integral (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; Oscar: integral (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl)
formal: mathlib Polynomial.derivative ; lean-categories CasCatalogue.Algebra.Differentials.mem_primitives_fromCoordinate (the set of primitives of a differential, in coordinates) ; new (the coset structure and the normalised primitive)
needs: polynomial-rings.partial-derivative 022.polynomial-ring
test: over ℚ the p with p'=2x and p(0)=3 is x²+3. not: x has a primitive in 𝔽₂[x].
from: api:001-A73 leaf:001-r73

### polynomial-rings.line-differentials
kind: comparison
statement: For R commutative, a↦a·dx is an isomorphism R[x]≅Ω_{R[x]/R} of R[x]-modules. Under it the universal derivation d is the derivative: d(p)=p'·dx. d is R-linear and not R[x]-linear; d(1)=0.
as-functor: natural in R for all ring maps; for x↦q(x) the differential dx goes to q'(x)·dx.
why: none
origin: derived 022.kahler-differentials polynomial-rings.partial-derivative
compute: termwise.
engines: none
formal: mathlib KaehlerDifferential.polynomialEquiv, KaehlerDifferential.polynomialEquiv_D, KaehlerDifferential.polynomialEquiv_comp_D
needs: 022.kahler-differentials polynomial-rings.partial-derivative
test: d(x³)=3x²·dx. not: d(x·x)=x·dx.
from: api:001-A68 leaf:001-r68
