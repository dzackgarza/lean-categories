# special-functions: Special functions: meromorphic or multivalued functions with chosen normalization and branch
objects: Pairs (X,f): X a Riemann surface or a domain in C^n (parameters included) and f a holomorphic or meromorphic function on X; for multivalued functions the covering X → C or a cut plane with principal branch is part of the object.
morphisms: Holomorphic maps φ : X → Y with g∘φ = f; functional equations are such maps up to a multiplier.
kind: chosen
paired-with: the differential or difference equation solved by f; a solution is chosen by initial or asymptotic conditions
equality: Equality of functions on X (identity theorem on connected X); equality of values at a point is weaker.
forgets-to: smooth-maps.map
parallel-routes: none

### special-functions.function
kind: constructor
statement: A function is specified by a domain, a defining datum (series, integral, or differential/difference equation with initial conditions) and a branch convention; analytic continuation gives the maximal Riemann surface over C, and a principal branch is a section over a cut plane.
as-functor: Sheaf O of holomorphic functions on C; continuation is the étalé space of O, the monodromy is the action of π_1(X,x) on the germs.
why: a D-finite specification has finite order and polynomial coefficients
origin: native
compute: numerical continuation along a path
engines: Sage: sage.symbolic.function {BuiltinFunction, GinacFunction} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.functions.other {Function_crootof, Function_real_nth_root} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: mathlib AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (identity theorem), AnalyticAt ; new for the Riemann surface of a germ
needs: smooth-maps.map
test: √z on C∖(−∞,0] with √1 = 1 is a principal branch; not: a holomorphic square root of z exists on C∖{0}.
from: cap:functions.symbolic-and-special cap:calculus.documented-operations; Sage names of the same operation: functions.other * functions.min_max *

### special-functions.elementary
kind: constructor
statement: exp, log, powers, trigonometric and hyperbolic functions, their inverses with stated principal branches, two-argument arctangent, polar exponential, dilation by degrees or logarithm to a base b.
as-functor: exp : (C,+) → C^× is the universal covering homomorphism with kernel 2πiZ; the inverse functions are sections over cut planes.
why: none
origin: native
compute: argument reduction, Taylor series
engines: Sage: sage.functions.log {Function_exp, Function_log1, Function_log2, Function_exp_polar} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.trig {Function_sin, Function_cos, Function_tan, Function_arcsin, Function_arccos, Function_arctan, Function_arctan2}, sage.functions.hyperbolic {Function_sinh, Function_cosh, Function_tanh, Function_arcsinh, Function_arccosh, Function_arctanh}; SymPy: exp (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/algebras/quaternion.py), log
formal: mathlib Complex.exp, Complex.log, Complex.arg, Complex.isCoveringMap_exp, Real.logb, Real.arcsin, Real.arsinh
needs: special-functions.function smooth-maps.exponential-and-trigonometric
test: log(−1) = πi on the principal branch; not: log(zw) = log z + log w for all z,w ∉ (−∞,0].
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.trig * functions.hyperbolic * functions.log *

### special-functions.gamma-function
kind: constructor
statement: Γ(s) = ∫_0^∞ t^{s−1}e^{−t}dt for Re s > 0, continued by Γ(s+1) = sΓ(s) with simple poles at 0,−1,−2,…; log Γ, reciprocal 1/Γ entire, reflection Γ(s)Γ(1−s) = π/sin πs, duplication, beta function, rising factorial, Barnes G.
as-functor: Mellin transform of e^{−t}; Bohr–Mollerup: the unique log-convex solution on R_{>0} of the functional equation with Γ(1) = 1.
why: none
origin: native
compute: Stirling series with shift; binary splitting at rationals
engines: Sage: sage.functions.gamma {gamma, Function_gamma, Function_log_gamma, Function_beta} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.rings.complex_arb ComplexBall.{log_gamma, rgamma, barnes_g, rising_factorial} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib Complex.Gamma, Complex.betaIntegral, Complex.Gamma_mul_Gamma_one_sub, Complex.differentiable_one_div_Gamma, Real.eq_Gamma_of_log_convex, Complex.digamma ; new for log Γ on C and Barnes G
needs: special-functions.function
test: Γ(1/2) = √π; not: Γ(s+1) = sΓ(s) with Γ(1) = 1 determines Γ among all functions on R_{>0}.
from: cap:functions.symbolic-and-special cap:rings-numerical.complex-balls-and-intervals; Sage names of the same operation: functions.gamma *

### special-functions.incomplete-gamma-and-psi
kind: method
statement: Upper and lower incomplete gamma functions γ(s,x)+Γ(s,x) = Γ(s), digamma ψ = Γ'/Γ, polygamma ψ^{(n)}, harmonic numbers H_s = ψ(s+1)+γ and generalized harmonic numbers of order m.
as-functor: Derivatives and partial integrals of the Mellin kernel.
why: Γ(s,x) is multivalued in x unless s is a positive integer
origin: native
compute: continued fraction and series
engines: Sage: sage.functions.gamma {Function_gamma_inc, Function_gamma_inc_lower, Function_psi1, Function_psi2, psi} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.log {Function_harmonic_number, Function_harmonic_number_generalized}
formal: mathlib Complex.digamma | mathlib harmonic
needs: special-functions.gamma-function
test: ψ(1) = −γ; not: ψ has a pole at 1.
from: cap:functions.symbolic-and-special

### special-functions.error-and-exponential-integrals
kind: constructor
statement: erf, erfc, erfi, inverse erf, Fresnel S and C; E_1, E_n, Ei, li, offset Li, sine, cosine, hyperbolic sine and cosine integrals; all are incomplete gamma functions of special parameter up to elementary terms.
as-functor: Primitives of e^{−t²}, e^{−t}/t, sin t/t; normalized by a value at 0 or ∞.
why: not elementary functions (Liouville), so they are added as new primitives
origin: native
compute: series near 0, continued fraction or asymptotic expansion far away
engines: Sage: sage.functions.error {Function_erf, Function_erfc, Function_erfi, Function_erfinv, Function_Fresnel_sin, Function_Fresnel_cos} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.exp_integral {Function_exp_integral_e, Function_exp_integral_e1, Function_exp_integral, Function_log_integral, Function_log_integral_offset, Function_sin_integral, Function_cos_integral, Function_sinh_integral, Function_cosh_integral}
formal: new ; mathlib integral_gaussian (the value over the whole line)
needs: special-functions.incomplete-gamma-and-psi
test: erf(x) → 1 for x → +∞; not: li(x) and Li(x) = li(x) − li(2) agree at x = 3.
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.error * functions.exp_integral *

### special-functions.bessel
kind: constructor
statement: Solutions of z²w''+zw'+(z²−ν²)w = 0: J_ν, Y_ν, H^{(1)}_ν, H^{(2)}_ν; modified I_ν, K_ν; spherical versions of half-integral order; Airy Ai, Bi with derivatives (order 1/3); Struve H_ν, L_ν for the inhomogeneous equation.
as-functor: Basis of the two-dimensional local system on C^× defined by the equation; connection matrices between bases at 0 and ∞.
why: the solution space has dimension 2; J_ν and J_{−ν} form a basis exactly for ν ∉ Z
origin: native
compute: series, asymptotic expansion, recurrence in ν
engines: Sage: sage.functions.bessel {Function_Bessel_J, Function_Bessel_Y, Function_Bessel_I, Function_Bessel_K, Function_Hankel1, Function_Hankel2, Function_Struve_H, Function_Struve_L, SphericalBesselJ, SphericalBesselY, Bessel} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.airy {airy_ai, airy_bi}
formal: mathlib Complex.besselJ, Complex.besselJ_int_neg, Complex.analyticAt_besselJ_int ; new for the differential equation, Y, H, I, K, Airy and Struve functions
needs: special-functions.function
test: J_{1/2}(x) = √(2/(πx)) sin x for x > 0; not: J_n and J_{−n} are linearly independent for integral n.
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.bessel * functions.airy *

### special-functions.orthogonal-polynomials
kind: constructor
statement: Orthogonal polynomials for a positive measure with all moments: Chebyshev T and U, Legendre P and second-kind Q, associated Legendre, Hermite, Laguerre, Gegenbauer, Jacobi, and discrete Krawtchouk, Meixner, Hahn; three-term recurrence, generating function, Rodrigues formula, zeros.
as-functor: Gram–Schmidt of the flag 1,x,x²,… in L²(μ); Favard: a recurrence with positive coefficients comes from a positive measure.
why: measure with infinite support for a sequence of every degree; finite support N gives degrees below N
origin: native
compute: three-term recurrence; hypergeometric closed form
engines: Sage: sage.functions.orthogonal_polys {Func_chebyshev_T, Func_chebyshev_U, Func_legendre_P, Func_legendre_Q, Func_assoc_legendre_P, Func_hermite, Func_laguerre, Func_gen_laguerre, Func_ultraspherical, Func_jacobi_P, Func_krawtchouk, Func_meixner, Func_hahn} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: mathlib Polynomial.Chebyshev.T | mathlib Polynomial.hermite | new Favard theorem
needs: 022.polynomial-ring
test: T_n(cos θ) = cos nθ; not: the Hermite polynomials are orthogonal for Lebesgue measure on R.
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.orthogonal_polys *

### special-functions.zeta-family
kind: constructor
statement: Riemann ζ, its derivatives, Hurwitz ζ(s,a), completed symmetric ξ, Stieltjes constants, polylogarithm Li_s(z), dilogarithm, Lerch transcendent; analytic continuation, functional equation, zeros on the critical line to a given height.
as-functor: Hurwitz zeta values are the basic pieces: L(s,χ) = q^{−s} Σ_a χ(a) ζ(s,a/q).
why: series converge for Re s > 1 or |z| < 1 only
origin: native
compute: Euler–Maclaurin; Riemann–Siegel; inversion formulas
engines: Sage: sage.functions.transcendental {Function_zeta, Function_HurwitzZeta, hurwitz_zeta, Function_zetaderiv, Function_stieltjes, zeta_symmetric} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.log {Function_polylog, Function_dilog}, sage.rings.complex_double ComplexDoubleElement.dilog (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib riemannZeta, HurwitzZeta.hurwitzZeta, completedRiemannZeta, riemannZetaZeros, hardyZ ; new for Stieltjes constants, polylogarithm, dilogarithm and Lerch transcendent
needs: special-functions.gamma-function l-functions.dirichlet
test: ζ(−1) = −1/12; not: ζ(s,a) is periodic in a with period 1.
from: cap:functions.symbolic-and-special cap:rings-numerical.complex-numbers; Sage names of the same operation: functions.transcendental {Function_zeta, Function_HurwitzZeta, hurwitz_zeta}

### special-functions.prime-counting-functions
kind: method
statement: π(x) by combinatorial sieving, Legendre's φ(x,a), Dickman's ρ defined by uρ'(u) = −ρ(u−1), ρ = 1 on [0,1], giving the density of smooth numbers.
as-functor: π is the counting functor of the sieve; ρ is the solution of a delay differential equation by steps.
why: π(x) is a finite count for every real x
origin: native
compute: Meissel–Lehmer; piecewise power series for ρ
engines: Sage: sage.functions.prime_pi {PrimePi, legendre_phi} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.transcendental DickmanRho.{approximate, power_series}
formal: mathlib Nat.primeCounting, Nat.smoothNumbers (the sets) ; new for φ(x,a) and the Dickman function
needs: special-functions.function
test: ρ(2) = 1 − log 2; not: ρ is constant on [1,2].
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.prime_pi * functions.transcendental DickmanRho

### special-functions.elliptic-integrals
kind: constructor
statement: Legendre forms F(φ|m), E(φ|m), Π(n;φ|m), complete K, E, Π, Carlson symmetric R_F, R_G, R_J; parameter convention m = k² stated; Legendre relation between complete integrals.
as-functor: Periods and partial integrals of differentials on the curve y² = (1−x²)(1−mx²).
why: m ≠ 0,1 for a smooth curve of genus 1; other parameters by path choice
origin: native
compute: AGM and Carlson duplication
engines: Sage: sage.functions.special {EllipticE, EllipticEC, EllipticF, EllipticKC, EllipticPi, EllipticEU} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.rings.complex_arb ComplexBall.{elliptic_f, elliptic_rf, elliptic_rg, elliptic_rj, elliptic_pi_inc} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: new
needs: effective-reals.agm
test: K(0) = π/2; not: K(m) is finite at m = 1.
from: cap:functions.symbolic-and-special cap:rings-numerical.complex-balls-and-intervals; Sage names of the same operation: functions.special *

### special-functions.elliptic-functions
kind: constructor
statement: Jacobi's sn, cn, dn and the nine quotients, amplitude, inverses; Weierstrass ℘, ζ, σ for a lattice Λ; theta functions; invariants g_2,g_3, roots e_i; conversion between the families.
as-functor: Meromorphic functions on C/Λ: the field C(℘,℘') ; ζ and σ are quasi-periodic, sections of line bundles.
why: Λ of rank two; degenerate m = 0,1 gives trigonometric and hyperbolic functions
origin: native
compute: theta series with nome |q| ≤ e^{−π√3/2} (q = e^{πiτ}) after reduction
engines: Sage: sage.functions.jacobi {Jacobi, InverseJacobi, JacobiAmplitude, jacobi, inverse_jacobi} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.rings.complex_arb ComplexBall.{elliptic_p, elliptic_zeta, elliptic_sigma, elliptic_invariants, elliptic_roots, jacobi_theta} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.functions.special elliptic_j
formal: mathlib jacobiTheta, jacobiTheta₂, PeriodPair.weierstrassP, PeriodPair.derivWeierstrassP_sq, PeriodPair.g₂, PeriodPair.g₃ ; new for sn, cn, dn, Weierstrass ζ and σ and the conversions
needs: special-functions.elliptic-integrals
test: sn²+cn² = 1 and dn²+m·sn² = 1; not: the Weierstrass ζ-function is doubly periodic.
from: cap:functions.symbolic-and-special cap:rings-numerical.complex-balls-and-intervals; Sage names of the same operation: functions.jacobi *

### special-functions.lambert-w
kind: method
statement: Branches W_k of the inverse of w ↦ we^w; principal branch real on [−1/e,∞), W_{−1} real on [−1/e,0); solution of equations x = a^x type and tree generating function T(z) = −W_0(−z).
as-functor: Sections of the covering defined by we^w = z away from z = −1/e and 0.
why: W_0 real only for z ≥ −1/e
origin: native
compute: Halley iteration from an asymptotic start
engines: Sage: sage.functions.log Function_lambert_w (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.rings.real_arb RealBall.lambert_w (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.complex_arb ComplexBall.lambert_w
formal: new branches of Lambert W
needs: special-functions.function
test: W_0(e) = 1; not: we^w = −1 has a real solution.
from: cap:functions.symbolic-and-special cap:rings-numerical.complex-balls-and-intervals cap:rings-numerical.real-balls-and-intervals

### special-functions.generalized-functions
kind: constructor
statement: Distributions on R: Dirac δ and derivatives, Heaviside step θ with θ' = δ, sign, unit step, Kronecker δ on Z, spike trains; pairing with test functions, derivative by duality, multiplication by smooth functions.
as-functor: D'(U) is the continuous dual of compactly supported smooth functions, a sheaf of modules over C^∞.
why: products of two distributions are not defined in general; values at a point are not defined
origin: native
compute: symbolic rules under the integral sign
engines: Sage: sage.functions.generalized {FunctionDiracDelta, FunctionHeaviside, FunctionSignum, FunctionUnitStep, FunctionKroneckerDelta} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.spike_function SpikeFunction
formal: mathlib Distribution, Distribution.lineDerivCLM, Distribution.smulLeftCLM, Distribution.delta, TestFunction, TemperedDistribution, SchwartzMap ; new for θ'=δ, spike trains and the sheaf property
needs: smooth-maps.integral
test: xδ(x) = 0; not: δ² is a well-defined distribution.
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.generalized * functions.spike_function *

### special-functions.spherical-harmonics
kind: constructor
statement: Y_ℓ^m on S² with Condon–Shortley phase, an orthonormal basis of the degree ℓ harmonics; Laplace eigenvalue −ℓ(ℓ+1); addition theorem.
as-functor: The isotypic decomposition of L²(S²) under SO(3): the irreducible V_ℓ of dimension 2ℓ+1 occurs once.
why: completeness by Peter–Weyl; each degree has finite dimension 2ℓ+1
origin: native
compute: associated Legendre function times e^{imφ}
engines: Sage: sage.functions.special SphericalHarmonic (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: new
needs: special-functions.orthogonal-polynomials
test: Y_0^0 = 1/(2√π); not: Y_ℓ^m is real-valued for m ≠ 0.
from: cap:functions.symbolic-and-special

### special-functions.coupling-coefficients
kind: method
statement: Clebsch–Gordan coefficients, Wigner 3j, 6j, 9j symbols, Racah W, Gaunt integrals for SU(2), exact as signed square roots of rationals (Gaunt: of rationals divided by π); orthogonality, triangle conditions, Biedenharn–Elliott pentagon identity.
as-functor: Matrix of the isomorphism V_a ⊗ V_b ≅ ⊕ V_c in weight bases; 6j symbols are the associator of the fusion category of SU(2) representations.
why: |a−b| ≤ c ≤ a+b and a+b+c integral; otherwise the value is zero
origin: native
compute: Racah's finite sum
engines: Sage: sage.functions.wigner {clebsch_gordan, wigner_3j, wigner_6j, wigner_9j, racah, gaunt} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: new
needs: highest-weight-crystals.tensor-multiplicity
test: the coefficient for 1/2 ⊗ 1/2 → 0 is ±1/√2; not: 6j symbols depend on the choice of a weight basis vector in each V.
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.wigner *
