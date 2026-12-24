# l-functions: L-functions
objects: Data (a_n), conductor N, gamma factor shifts (λ_j), motivic weight k, root number ε, poles with residues, such that Λ(s) = N^{s/2} Π Γ_R(s+λ_j) L(s) continues meromorphically and satisfies Λ(s) = ε conj Λ(k−conj s).
morphisms: Equality of data; products L_1L_2, twists by characters, shifts in s.
kind: existence
paired-with: the functional equation parameters are determined by L, but supplied as input
equality: Equality of Dirichlet coefficients; numerical agreement is weaker.
forgets-to: none
parallel-routes: Dirichlet series with Euler product

### l-functions.dirichlet
kind: constructor
statement: Riemann and Hurwitz zeta, Dirichlet L-functions, Dedekind zeta of a number field, zeta of a quadratic form; poles, residues and values at non-positive integers by Bernoulli numbers.
as-functor: Multiplicative under induction of characters.
why: absolute convergence only for Re s > 1; elsewhere by continuation
origin: native
compute: Euler–Maclaurin, theta functions
engines: Sage: sage.lfunctions.pari {lfun_character, lfun_number_field, lfun_quadratic_form} (https://github.com/sagemath/sage/tree/10.9/src/sage/lfunctions), sage.modular.dirichlet DirichletCharacter.lfunction (https://github.com/sagemath/sage/tree/10.9/src/sage/modular)
formal: mathlib riemannZeta, riemannZeta_residue_one, riemannZeta_neg_nat_eq_bernoulli, HurwitzZeta.hurwitzZeta, HurwitzZeta.hurwitzZeta_residue_one, DirichletCharacter.LFunction, NumberField.dedekindZeta (only the Dirichlet series), NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT (class number formula) ; new for the continuation of the Dedekind zeta and for the zeta of a quadratic form
needs: dirichlet-characters.character
test: ζ(−1) = −1/12; not: L(s,χ) has a pole at 1 for non-principal χ.
from: cap:modfrm.dirichlet-characters cap:recon-lfunctions.documented-source-families

### l-functions.motivic
kind: constructor
statement: L-functions of modular forms, elliptic curves, genus 2 curves, eta quotients, Δ, Eisenstein series, hypergeometric motives, symmetric powers of elliptic curves, with completed function and sign.
as-functor: Additive to multiplicative: direct sums of Galois representations to products.
why: local factors at finitely many bad primes must be supplied
origin: native
compute: coefficients from the arithmetic object
engines: Sage: sage.lfunctions.pari {lfun_elliptic_curve, lfun_modular_form, lfun_delta, lfun_eta_quotient, lfun_genus2, lfun_hgm, lfun_eisenstein, lfun_generic} (https://github.com/sagemath/sage/tree/10.9/src/sage/lfunctions), sage.lfunctions.sympow Sympow
formal: mathlib LSeries | mathlib WeierstrassCurve.LSeries
needs: l-functions.dirichlet elliptic-curves.l-series modular-forms.newforms
test: L(E,s) for rational E has functional equation s ↔ 2−s; not: every Dirichlet series has analytic continuation.
from: cap:recon-lfunctions.documented-source-families; Sage names of the same operation: lfunctions.sympow *

### l-functions.values
kind: method
statement: Numerical values, derivatives, Taylor series, completed values and the Hardy function at complex points with stated precision; cost (number of coefficients), check of the functional equation.
as-functor: Evaluation, ring maps from products.
why: precision requires about √N coefficients times a factor for the height
origin: native
compute: inverse Mellin transforms (Dokchitser), theta series
engines: Sage: sage.lfunctions.pari LFunction (https://github.com/sagemath/sage/tree/10.9/src/sage/lfunctions), sage.lfunctions.pari LFunction.{derivative, taylor_series, Lambda, hardy, check_functional_equation, cost, sign, conductor}, sage.lfunctions.dokchitser Dokchitser, sage.lfunctions.lcalc LCalc.values_along_line
formal: mathlib completedRiemannZeta, DirichletCharacter.completedLFunction, hardyZ (the functions) ; new for numerical values with stated precision, derivatives and number of coefficients
needs: l-functions.motivic special-functions.gamma-function
test: L(χ_{−4},1) = π/4; not: a check that residual of the functional equation is small proves it.
from: cap:recon-lfunctions.documented-source-families; Sage names of the same operation: lfunctions.pari * lfunctions.dokchitser *

### l-functions.zeros
kind: method
statement: Zeros on the critical line in an interval or the first ones, order of vanishing at the centre, analytic rank upper bounds, conditional on GRH, by explicit formula sums over zeros (Bober), logarithmic derivative sums.
as-functor: Divisor of the completed function.
why: finitely many zeros below a height; order of vanishing above 1 cannot be proved by numerics alone
origin: native
compute: sign changes of Hardy's function; sums over prime powers
engines: Sage: sage.lfunctions.pari LFunction.{zeros, hardy} (https://github.com/sagemath/sage/tree/10.9/src/sage/lfunctions), sage.lfunctions.lcalc LCalc.{zeros, zeros_in_interval, twist_zeros, twist_values, analytic_rank}, sage.lfunctions.zero_sums LFunctionZeroSum, sage.lfunctions.zero_sums LFunctionZeroSum_EllipticCurve.analytic_rank_upper_bound
formal: mathlib hardyZ_eq_zero_iff (zeros on the critical line as real zeros of the Hardy function), riemannZeta_ne_zero_of_one_le_re, DirichletCharacter.LFunction_ne_zero_of_one_le_re (no zeros for re s ≥ 1 only), RiemannHypothesis (statement) ; new for location of zeros, explicit formula sums and rank bounds
needs: l-functions.values
test: the first zero of ζ is at height 14.1347…; not: a numerically small L(E,1) equals zero.
from: cap:recon-lfunctions.documented-source-families; Sage names of the same operation: lfunctions.zero_sums * lfunctions.lcalc *
