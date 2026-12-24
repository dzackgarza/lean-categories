# power-series-rings: Power series rings with chosen variables
objects: (R,S): R a commutative ring, S a finite set; R[[S]]=functions ℕ^S→U(R), written Σa_αx^α, with the (S)-adic topology
morphisms: (φ:R→R', substitution S→(topologically nilpotent elements of R'[[S']])); continuous ring morphisms R[[S]]→R'[[S']]
kind: chosen
paired-with: 022-commutative-rings, by forgetting S and the topology; complete-discretely-valued-fields for R a field, |S|=1
equality: equality of all coefficients: only semi-decidable to refute, so equality of lazy series is undecidable; equality modulo (S)^n is decidable when R has decidable equality
forgets-to: power-series-rings.power-series-ring
parallel-routes: R[[x,y]] directly, as R[[x]][[y]] and as completion of R[x,y]: canonical isomorphisms, cell power-series-rings.comparison-with-completion.

### power-series-rings.power-series-ring
kind: constructor
statement: R[[S]] with coefficientwise sum and Cauchy product (ab)_γ=Σ_{α+β=γ}a_αb_β; constants R→R[[S]], variables S→R[[S]]. R[S]⊂R[[S]] consists of the finitely supported series.
as-functor: Functor CommRings×FinSet→CommRings; restricted along φ to coefficients: PowerSeries.map(φ).
why: S finite: for infinite S two different rings exist (all functions, or completion at (S)); the Cauchy sum is finite because ℕ^S has finitely many pairs α+β=γ
origin: native
compute: a rule α↦a_α; sums and products need finitely many coefficients of the inputs for each output coefficient
engines: Sage: PowerSeriesRing (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_ring.py), LazyPowerSeriesRing (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/lazy_series_ring.py) ; AbstractAlgebra: power_series_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsMSeries.jl) ; PARI: Ser (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: rs_mul (https://github.com/sympy/sympy/blob/master/sympy/polys/ring_series.py)
formal: mathlib PowerSeries ; MvPowerSeries ; PowerSeries.map
needs: 022.to-rings 001.map
test: (1−x)·Σx^n=1; not: every power series with rational coefficients is a rational function.
from: api:001-A75 api:001-A78 leaf:001-r75 leaf:001-r78 api:020-A15 leaf:020-r15 api:020-A16 leaf:020-r16 cap:power-series.formal-and-lazy m:rings:generic_power_trunc

### power-series-rings.comparison-with-completion
kind: cell
statement: R[[S]]≅lim_n R[S]/(S)^n≅completion of R[S] at (S), by a↦(a mod (S)^n)_n. For disjoint S,T: R[[S⊔T]]≅R[[S]][[T]].
as-functor: Natural isomorphism of functors in R; identity on R[S].
why: S finite
origin: native
compute: truncations
engines: none
formal: mathlib PowerSeries.trunc ; new (isomorphism with AdicCompletion)
needs: power-series-rings.power-series-ring 022.completion 022.polynomial-ring
test: Σx^n ↔(1,1+x,1+x+x²,…); not: R[S]→R[[S]] is surjective.
from: api:020-A16 leaf:020-r16 ; Mathlib RingTheory/PowerSeries/Trunc

### power-series-rings.coefficient-and-order
kind: map
statement: c_α:R[[S]]→U(R), R-linear; ord(a)=min{|α|: a_α≠0}, ord(0)=∞; ord(ab)≥ord a+ord b, equality over a domain; ord(a+b)≥min.
as-functor: The c_α jointly detect equality. ord is a map to ℕ∪{∞}, computable from below only.
why: domain: (2x)(2x)=0 over ℤ/4. For a lazy series no algorithm decides a=0, so ord may fail to terminate
origin: native
compute: compute coefficients until a nonzero one appears; explicit bound needed for a total function
engines: Sage: valuation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_ring_element.pyx) ; AbstractAlgebra: coeff (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/AbsSeries.jl), valuation (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl) ; PARI: polcoef, serprec (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib MvPowerSeries.coeff, MvPowerSeries.order, MvPowerSeries.le_order_mul, MvPowerSeries.order_mul, MvPowerSeries.min_order_le_add
needs: power-series-rings.power-series-ring
test: ord(x²+x³)=2; not: ord of a series given by a rule is computable.
from: api:020-A17 leaf:020-r17 m:rings:valuation

### power-series-rings.truncation
kind: functor
statement: π_n:R[[S]]→R[S]/(S)^n=R[[S]]/(S)^n, a ring morphism. Elements known to O(x^n) are elements of the quotient; a series with precision n is a coset a+(S)^n.
as-functor: Natural in R; inverse system R[S]/(S)^{n+1}→R[S]/(S)^n. For cosets of different precision, sum has min(n,m), product min(n+ord b,m+ord a).
why: the truncation polynomial Σ_{|α|<n}a_αx^α is an additive section, not multiplicative
origin: derived 022.quotient
compute: arithmetic modulo x^n by truncated multiplication: O(M(n))
engines: Sage: truncate (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_poly.pyx), add_bigoh, prec, padded_list, multiplication_trunc, power_trunc (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: truncate (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl), mullow (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl) ; PARI: truncate, serprec (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib PowerSeries.trunc ; PowerSeries.X_pow_dvd_iff
needs: power-series-rings.power-series-ring 022.quotient
test: (1+x+O(x²))(1−x+O(x²))=1+O(x²); not: trunc_2(x)·trunc_2(x)=trunc_2(x²).
from: api:001-A77 leaf:001-r77 api:020-A16 leaf:020-r16 api:020-A17 leaf:020-r17 m:rings:add_bigoh m:rings:prec m:rings:prec_degree m:rings:truncate m:rings:padded_list m:rings:multiplication_trunc m:rings:power_trunc cap:power-series.specialized

### power-series-rings.cardinality
kind: theorem
statement: For a commutative ring R and a set S, |R[[S]]|=|R|^{|ℕ^{(S)}|}, where ℕ^{(S)} is the set of exponents of finite support; |ℕ^{(S)}|=1 for S=∅ and max(|S|,ℵ₀) otherwise. So for S nonempty and countable and 2≤|R|≤2^{ℵ₀} the cardinality is 2^{ℵ₀}.
as-functor: invariant under isomorphisms of R and bijections of S.
why: S countable and 2≤|R|≤2^ℵ₀ only for the value 2^ℵ₀: for larger S or R the power is larger, and for R=0 it is 1.
origin: derived power-series-rings.power-series-ring 003.power
compute: cardinal arithmetic with the symbols of 003
engines: none
formal: new MvPowerSeries, Cardinal.mk_finsupp_nat
needs: power-series-rings.power-series-ring 003.power 003.beth
test: |𝔽_2[[x]]|=|ℝ[[x,y]]|=2^ℵ₀. not: 𝔽_2[[x]] is countable.
from: ; lean-categories #262

### power-series-rings.inverse-of-series
kind: map
statement: a∈R[[S]] is a unit iff a_0∈R^×; b_0=a_0^{-1}, b_γ=−a_0^{-1}Σ_{α≠0}a_αb_{γ−α}. So (S) lies in the Jacobson radical, and R local ⇒ R[[S]] local.
as-functor: Unit group R[[S]]^×≅R^××(1+(S)).
why: x is no unit; over ℤ, 2+x is not
origin: native
compute: recursion or Newton iteration b←b(2−ab)
engines: Sage: inverse_series_trunc (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: inv (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl) ; PARI: Ser (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: rs_series_inversion (https://github.com/sympy/sympy/blob/master/sympy/polys/ring_series.py)
formal: mathlib MvPowerSeries.isUnit_iff_constantCoeff, PowerSeries.isUnit_iff_constantCoeff, PowerSeries.invOfUnit, MvPowerSeries.instIsLocalRing
needs: power-series-rings.power-series-ring 020.units
test: (1−x)^{-1}=Σx^n; not: (1+x)^{-1} is a polynomial.
from: api:020-A17 leaf:020-r17 m:rings:inverse_series_trunc

### power-series-rings.composition
kind: map
statement: f∘g=Σf_ng^n for f∈R[[y]], g∈R[[x]] with g_0 nilpotent, e.g. g∈xR[[x]]; f↦f∘g is the unique continuous R-algebra morphism R[[y]]→R[[x]] with y↦g. (f∘g)∘h=f∘(g∘h).
as-functor: For fixed R, finite sets with morphisms S→(T)R[[T]] form a category; opposite to formal affine spaces.
why: g_0=0: Σx^n at g=1 is no element of ℤ
origin: native
compute: Horner modulo x^n; Brent–Kung
engines: Sage: compose_trunc (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: compose (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl) ; PARI: subst (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: rs_subs (https://github.com/sympy/sympy/blob/master/sympy/polys/ring_series.py)
formal: mathlib PowerSeries.subst, PowerSeries.HasSubst, PowerSeries.substAlgHom, PowerSeries.subst_comp_subst
needs: power-series-rings.power-series-ring power-series-rings.coefficient-and-order
test: 1/(1−y)∘x²=Σx^{2n}; not: exp(1+x) has rational coefficients.
from: m:rings:compose_trunc ; Mathlib RingTheory/PowerSeries/Substitution

### power-series-rings.reversion
kind: constructor
statement: g∈xR[[x]] with g_1∈R^× has a unique h with g∘h=h∘g=x. Lagrange: n·[x^n]h=[x^{n−1}](x/g)^n, which determines h when ℤ acts on R without torsion.
as-functor: {g: g_1∈R^×} is a group under ∘, functorial in R: anti-isomorphic to the automorphisms of the R-algebra R[[x]] that preserve the ideal (x).
why: g_1 unit: x² has no inverse
origin: native
compute: Newton iteration or Lagrange inversion
engines: Sage: revert_series (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; PARI: serreverse (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: rs_series_reversion (https://github.com/sympy/sympy/blob/master/sympy/polys/ring_series.py)
formal: mathlib PowerSeries.substInv, PowerSeries.subst_substInv_right, PowerSeries.subst_substInv_left ; new (the coefficient formula of Lagrange)
needs: power-series-rings.composition
test: x−x² ↦Σ C_{n−1}x^n with Catalan numbers C_n; not: reversion is additive.
from: m:rings:revert_series ; PARI serreverse

### power-series-rings.derivative-and-integral
kind: map
statement: (Σa_nx^n)'=Σna_nx^{n−1}, continuous R-derivation; kernel R if ℤ acts without torsion. ∫=Σa_nx^{n+1}/(n+1) for ℚ⊆R; f(0)+∫f'=f.
as-functor: R[[x]]→R[[x]] in Der_R; ∫ is a section of d/dx onto xR[[x]].
why: ℚ⊆R: x has no antiderivative over F2
origin: native
compute: coefficientwise
engines: Sage: integral (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_poly.pyx), derivative (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_ring_element.pyx) ; AbstractAlgebra: derivative, integral (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl) ; PARI: intformal, deriv (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib PowerSeries.derivative (the derivation) ; new (the integral)
needs: power-series-rings.power-series-ring 022.derivation-module
test: ∫1/(1−x)=Σx^n/n; not: f'=0 implies f constant over F_p.
from: m:rings:integral ; Mathlib RingTheory/PowerSeries/Derivative

### power-series-rings.exponential-and-logarithm
kind: comparison
statement: For ℚ⊆R: exp:(xR[[x]],+)→(1+xR[[x]],·), exp(f)=Σf^n/n!, with inverse log(1+f)=Σ(−1)^{n+1}f^n/n. Powers (1+f)^r=exp(r log(1+f)) for r∈R. sin, cos, and hypergeometric series are defined by coefficients.
as-functor: Natural isomorphism of functors ℚ-algebras→abelian groups; it does not extend to CommRings.
why: ℚ⊆R; constant term 0: exp(1) is not in ℚ
origin: native
compute: Newton iteration, O(M(n))
engines: Sage: exp, log (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_ring_element.pyx) ; AbstractAlgebra: exp (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl), log (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/RelSeries.jl) ; PARI: exp, log (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: rs_exp, rs_log (https://github.com/sympy/sympy/blob/master/sympy/polys/ring_series.py)
formal: mathlib PowerSeries.exp, PowerSeries.exp_mul_exp_eq_exp_add, PowerSeries.log, PowerSeries.subst_exp_log, PowerSeries.subst_log_exp_sub_one, PowerSeries.binomialSeries ; new (the group isomorphism for all series without constant term)
needs: power-series-rings.composition power-series-rings.derivative-and-integral
test: exp(x)exp(−x)=1; not: exp(x)∈ℤ[[x]].
from: cap:power-series.formal-and-lazy ; Mathlib RingTheory/PowerSeries/Exp

### power-series-rings.roots-of-series
kind: map
statement: For n∈R^× and a_0=c^n with c∈R^×, a has a unique n-th root with constant term c. In general the root exists iff the equations for coefficients are solvable: Hensel for y^n−a at c.
as-functor: Section over {(a,c): c^n=a_0}.
why: n invertible: 1+x has no square root in F2[[x]], nor in ℤ[[x]] (coefficient 1/2)
origin: native
compute: Newton iteration
engines: Sage: sqrt (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_ring_element.pyx), nth_root (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_ring_element.pyx) ; AbstractAlgebra: sqrt (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl) ; PARI: sqrt, sqrtn (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: rs_nth_root (https://github.com/sympy/sympy/blob/master/sympy/polys/ring_series.py)
formal: new
needs: power-series-rings.inverse-of-series local-rings.henselian
test: √(1+x)=1+x/2−x²/8+… in ℚ[[x]]; not: √(1+4x) has non-integral coefficients.
from: Sage power series nth_root

### power-series-rings.differential-equations
kind: constructor
statement: For ℚ⊆R, a,b∈R[[x]], c∈R: exactly one f with f'=af+b, f(0)=c. In general f'=F(x,f), F∈R[[x,y]], f(0)=0 has exactly one solution.
as-functor: Section of f↦(f'−af,f(0)), an R-linear bijection R[[x]]→R[[x]]×R.
why: ℚ⊆R: f'=f, f(0)=1 has no solution over F_p
origin: native
compute: f=e^A(c+∫be^{−A}), A=∫a
engines: Sage: solve_linear_de (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_ring_element.pyx) ; PARI: serial iteration with intformal
formal: mathlib PowerSeries.exp_unique_of_derivative_eq_self (the equation of the exponential) ; new (linear and general first order equations)
needs: power-series-rings.derivative-and-integral power-series-rings.exponential-and-logarithm
test: f'=f,f(0)=1 gives exp; not: 2 initial values may be prescribed.
from: cap:power-series.formal-and-lazy ; Sage solve_linear_de

### power-series-rings.rational-and-algebraic-series
kind: comparison
statement: For a field k: k[x]_{(x)}→k[[x]] injective; a series is rational iff its Hankel determinants det(a_{i+j})_{0≤i,j≤n} vanish for all large n iff coefficients satisfy a linear recurrence. Padé: for each (m,n) p/q with deg p≤m, deg q≤n, qf≡p mod x^{m+n+1}, p/q unique. Series algebraic over k(x) form the Henselisation of k[x]_{(x)}.
as-functor: Inclusions k[x]_{(x)}⊂k[x]^h⊂k[[x]] of local rings.
why: q≠0; q(0)=0 is possible in a Padé pair
origin: native
compute: Berlekamp–Massey or Euclid on (x^{m+n+1},f)
engines: Sage: rational_reconstruction (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx), berlekamp_massey (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/berlekamp_massey.py) ; Hecke: rational_reconstruction (https://github.com/thofma/Hecke.jl/blob/master/src/LinearAlgebra/Solve.jl) ; PARI: bestapprPade, seralgdep (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new (the ring PowerSeries and RatFunc exist)
needs: power-series-rings.truncation euclidean-domains-with-function.rational-reconstruction local-rings.henselian
test: Fibonacci series x/(1−x−x²); not: exp is rational.
from: m:rings:rational_reconstruction ; PARI bestapprPade

### power-series-rings.weierstrass-preparation
kind: theorem
statement: (R,m) complete local Noetherian, f∈R[[x]] with a_n∈R^×, a_i∈m for i<n: f=u·P uniquely with u a unit and P monic of degree n, lower coefficients in m; division g=qf+r, deg r<n. For k[[x_1..x_d]] apply after a change of variables making f regular in x_d.
as-functor: Reduces quotients R[[x]]/(f) to R[x]/(P), free of rank n.
why: some coefficient a unit: p∈ℤ_p[[x]] has none; completeness for the division
origin: native
compute: to finite precision by iteration
engines: none (Singular and Oscar local orderings give the polynomial case by standard bases)
formal: mathlib PowerSeries.exists_isWeierstrassFactorization, PowerSeries.IsWeierstrassFactorization.unique, PowerSeries.exists_isWeierstrassDivision, Polynomial.IsDistinguishedAt ; new (the change of variables in several variables)
needs: power-series-rings.power-series-ring local-rings.is-local
test: p+x+x² in ℤ_p[[x]] has n=1; not: every f∈ℤ_p[[x]] has finite Weierstrass degree.
from: Mathlib RingTheory/PowerSeries/WeierstrassPreparation

### power-series-rings.laurent-and-puiseux
kind: constructor
statement: R((x))=R[[x]][1/x]: series Σ_{n≥n_0}a_nx^n. Puiseux: ∪_e R((x^{1/e})). For k algebraically closed of characteristic 0 the Puiseux series form an algebraic closure of k((x)). Residue: a_{−1}.
as-functor: Localisation of R[[x]]; filtered colimit over divisibility of e.
why: characteristic 0: y^p−y=1/x over F̄_p((x)) has no Puiseux solution
origin: native
compute: Newton–Puiseux algorithm with field extensions of k
engines: Sage: LaurentSeriesRing (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/laurent_series_ring.py), PuiseuxSeriesRing (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/puiseux_series_ring.py), LazyLaurentSeriesRing (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/lazy_series_ring.py) ; AbstractAlgebra: laurent_series_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/LaurentSeries.jl), puiseux_series_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/PuiseuxSeries.jl) ; SymPy: rs_puiseux (https://github.com/sympy/sympy/blob/master/sympy/polys/ring_series.py)
formal: mathlib LaurentSeries, HahnSeries ; new for Puiseux series and the algebraic closure
needs: power-series-rings.power-series-ring 022.principal-localization valued-fields.newton-polygon
test: y²=x³ has y=±x^{3/2}; not: Σ_{n≥0}x^{−n} is a Laurent series.
from: cap:power-series.formal-and-lazy ; Mathlib RingTheory/LaurentSeries

### power-series-rings.hahn-and-restricted-series
kind: constructor
statement: Hahn: k((Γ))={functions Γ→k with well-ordered support}, Γ an ordered abelian group: a field. Restricted (Tate) series over a complete non-archimedean K: K⟨x_1..x_n⟩={Σa_αx^α: a_α→0}, Noetherian, with Weierstrass division and Gröbner bases.
as-functor: k((ℤ))=k((x)); K⟨x⟩ = functions on the closed unit polydisc; functor in continuous maps.
why: well-ordered support so that products are finite sums; a_α→0 for evaluation at |x|≤1
origin: native
compute: finite precision in K
engines: Sage: TateAlgebra_generic (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/tate_algebra.py)
formal: mathlib HahnSeries, HahnSeries.instField, MvPowerSeries.IsRestricted, MvPowerSeries.Restricted ; new (Noetherian property, division and Gröbner bases of the restricted series)
needs: power-series-rings.laurent-and-puiseux complete-discretely-valued-fields.is-complete
test: Σp^nx^n∈ℚ_p⟨x⟩; not: Σx^n∈ℚ_p⟨x⟩.
from: cap:power-series.formal-and-lazy ; Mathlib RingTheory/HahnSeries

### power-series-rings.dirichlet-and-exponential-generating
kind: comparison
statement: Generating functions of a sequence (a_n): ordinary Σa_nx^n, exponential Σa_nx^n/n! (ℚ⊆R), Dirichlet Σ_{n≥1}a_nn^{−s} with convolution over divisors. Ordinary↔exponential is an additive bijection, not a ring morphism.
as-functor: Three ring structures on sequences: Cauchy, binomial, Dirichlet convolution.
why: ℚ⊆R for the exponential one
origin: native
compute: coefficientwise scaling by n!
engines: Sage: egf_to_ogf, ogf_to_egf (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/power_series_ring_element.pyx), LazyDirichletSeriesRing (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/lazy_series_ring.py) ; PARI: direuler, dirmul, serlaplace (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib PowerSeries, ArithmeticFunction, ArithmeticFunction.LSeries_mul ; new (the exponential generating function)
needs: power-series-rings.power-series-ring
test: ζ(s)²=Σd(n)n^{−s}; not: egf(ab)=egf(a)egf(b) for pointwise products.
from: cap:power-series.formal-and-lazy ; PARI dirmul

### power-series-rings.tate-groebner-basis
kind: method
statement: K a field complete for a discrete valuation v with ring O and uniformizer π, ρ ∈ ℚ^n: K{X;ρ} = {Σa_αX^α : v(a_α)−ρ·α → ∞}. Terms aX^α are compared by v(a)−ρ·α, smaller valuation being the larger term, and by a monomial order for equal valuation; each f ≠ 0 has a leading term. Every ideal I has a finite Gröbner basis G: every leading term of I is divisible by one of G; f ∈ I iff the (convergent) reduction of f by G is 0. The same holds for the subring O{X;ρ} of elements with all v(a_α)−ρ·α ≥ 0, where terms divide with coefficients in that ring. Saturation: (I : π^∞) = {f ∈ O{X;ρ} : π^n f ∈ I for some n} = I[1/π] ∩ O{X;ρ}; I is saturated iff O{X;ρ}/I is π-torsion-free.
as-functor: Section of ideals to generating families for each term order; saturation is a closure operator on ideals, monotone and idempotent.
why: complete K: reductions are infinite sums, over ℚ with the p-adic valuation they do not converge; discrete v: with dense value group O{X} is not Noetherian
origin: native
compute: coefficients to a stated precision: Buchberger, or signature-based algorithms; the answer is an ideal modulo π^N O{X;ρ}
engines: Sage: TateAlgebraIdeal.{groebner_basis, saturate, is_saturated} (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/tate_algebra_ideal.pyx)
formal: new from Mathlib MvPowerSeries.IsRestricted
needs: power-series-rings.hahn-and-restricted-series groebner-ideals.groebner-basis complete-discretely-valued-fields.precision-models
test: in ℤ_p{x} the saturation of (px) is (x), and 1+px is a unit. not: (px) = (x) in ℤ_p{x}, though both generate the same ideal of ℚ_p{x}.
from: m:rings:tate_algebra_ideals
