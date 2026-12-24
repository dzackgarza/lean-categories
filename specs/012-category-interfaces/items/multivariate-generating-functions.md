# multivariate-generating-functions: Coefficient asymptotics of rational functions in several variables
objects: Pairs (F, r): F = P/∏H_i^{a_i} with P,H_i ∈ K[x_1,…,x_d], H_i(0) ≠ 0, the denominator with chosen factorization, and a direction r ∈ N^d ∖ 0; the object studied is n ↦ [x^{nr}]F.
morphisms: Permutations and monomial changes of variables; addition of functions with the same direction.
kind: chosen
paired-with: the meromorphic function on the complement of the divisor V(H); the factorization is chosen data
equality: Equality of rational functions; equality of coefficient sequences in direction r is weaker.
forgets-to: 023.fraction-field
parallel-routes: none

### multivariate-generating-functions.factored-fraction
kind: constructor
statement: Fractions with factored denominators, numerator, factors with multiplicities, sums of such fractions, whole part and proper parts, series coefficients near 0.
as-functor: Localization K[x] → K[x]_{H}; the power series expansion is a ring homomorphism into K[[x]].
why: H_i(0) ≠ 0 for the expansion at the origin
origin: native
compute: polynomial arithmetic
engines: Sage: sage.rings.asymptotic.asymptotics_multivariate_generating_functions {FractionWithFactoredDenominatorRing, FractionWithFactoredDenominator, FractionWithFactoredDenominatorSum} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic), sage.rings.asymptotic.asymptotics_multivariate_generating_functions FractionWithFactoredDenominator.{maclaurin_coefficients, denominator_factored, numerator, quotient}
formal: mathlib MvPowerSeries | mathlib IsLocalization
needs: 023.fraction-field power-series-rings.power-series-ring
test: 1/(1−x−y) has coefficient binom(i+j,i) at x^iy^j; not: 1/(x−y) expands as a power series at 0.
from: cap:asymptotic.growth; Sage names of the same operation: rings.asymptotic.asymptotics_multivariate_generating_functions *

### multivariate-generating-functions.leinartas-decomposition
kind: method
statement: Every fraction is a sum of fractions whose denominators have factors with a common zero over the algebraic closure and algebraically independent: Nullstellensatz certificate step, then algebraic dependence step; in one variable the usual partial fractions.
as-functor: Section of the surjection from sums of fractions to rational functions; not canonical in more than one variable.
why: field K; finite number of factors ends the recursion
origin: native
compute: Gröbner bases for certificates
engines: Sage: sage.rings.asymptotic.asymptotics_multivariate_generating_functions FractionWithFactoredDenominator.{leinartas_decomposition, nullstellensatz_certificate, nullstellensatz_decomposition, algebraic_dependence_certificate, algebraic_dependence_decomposition, univariate_decomposition} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic)
formal: new (for one variable Mathlib has Polynomial.div_prod_eq_quo_add_sum_rem_div, the partial fraction decomposition)
needs: multivariate-generating-functions.factored-fraction groebner-ideals.normal-form
test: 1/((1−x)(1−2x)) = 2/(1−2x) − 1/(1−x); not: the decomposition is unique for d ≥ 2.
from: cap:asymptotic.growth

### multivariate-generating-functions.cohomology-decomposition
kind: method
statement: Reduce pole orders: F·dx is cohomologous, on the complement of the divisor, to a form with poles of order one along each factor plus terms with fewer factors; for coefficient asymptotics the exact part contributes nothing after the parameter dependence is recorded.
as-functor: Quotient map to top de Rham cohomology of the complement.
why: transversal smooth intersection of the factors
origin: native
compute: Jacobian ideal certificates
engines: Sage: sage.rings.asymptotic.asymptotics_multivariate_generating_functions FractionWithFactoredDenominator.{cohomology_decomposition, asymptotic_decomposition} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic)
formal: new
needs: multivariate-generating-functions.leinartas-decomposition
test: dx/(1−x)² is exact on C∖{1}; not: dx/(1−x) is exact on C∖{1}.
from: cap:asymptotic.growth

### multivariate-generating-functions.critical-points
kind: method
statement: Singular ideal of V(H), smooth critical points for r: H = 0 and r_d x_i∂_iH = r_i x_d∂_dH for all i; minimal points (on the boundary of the domain of convergence); multiple points, critical cone of logarithmic gradients.
as-functor: Critical points of the height function −r·log|x| on the strata of V(H).
why: finitely many critical points for generic r; minimality is a condition of real algebraic geometry
origin: native
compute: Gröbner basis or homotopy
engines: Sage: sage.rings.asymptotic.asymptotics_multivariate_generating_functions FractionWithFactoredDenominator.{singular_ideal, smooth_critical_ideal, critical_cone, is_convenient_multiple_point, grads, log_grads} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic), sage.rings.asymptotic.asymptotics_multivariate_generating_functions direction
formal: new
needs: multivariate-generating-functions.factored-fraction groebner-ideals.solution-set
test: for 1−x−y and r = (1,1) the critical point is (1/2,1/2); not: every critical point contributes to the asymptotics.
from: cap:asymptotic.growth

### multivariate-generating-functions.asymptotic-formula
kind: theorem
statement: At a strictly minimal smooth critical point c with nondegenerate phase, [x^{nr}]F ~ c^{−nr}·n^{a−1+(1−d)/2}·(C_0+C_1/n+…), a the exponent of the factor of the denominator vanishing at c; complete intersections of d factors give exponentially accurate constants inside the critical cone; numerical comparison by relative error.
as-functor: Local residue along V(H) followed by Laplace's method; additive over contributing points.
why: strict minimality (or finitely many points on the torus), nonvanishing P(c) for C_0 ≠ 0, nondegenerate Hessian
origin: native
compute: differential operator applied to the phase and amplitude
engines: Sage: sage.rings.asymptotic.asymptotics_multivariate_generating_functions FractionWithFactoredDenominator.{asymptotics, asymptotics_smooth, asymptotics_multiple, relative_error} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic)
formal: new
needs: multivariate-generating-functions.critical-points asymptotic-expansions.integral-asymptotics
test: binom(2n,n) ~ 4^n/√(πn) from 1/(1−x−y); not: the diagonal of every rational function in two variables is a rational function.
from: cap:asymptotic.growth
