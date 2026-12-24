# hypergeometric-functions: Generalized hypergeometric functions
objects: Data (α;β;c) with α = (α_1,…,α_p), β = (β_1,…,β_q) multisets in a field K of characteristic 0 and the series pFq(α;β;x) = Σ_k ∏(α_i)_k/∏(β_j)_k · x^k/k!, no β_j a nonpositive integer unless the series terminates earlier; over Q also reductions modulo p.
morphisms: Changes of variable x ↦ cx^m and algebraic multipliers carrying one series into another; permutation of parameters is the identity.
kind: chosen
paired-with: the differential equation (local system) attached to the parameters; the series is its normalized holomorphic solution at 0
equality: Equality of series; parameter lists that differ by a cancelling pair α_i = β_j give equal series, so symbolic equality is finer.
forgets-to: special-functions.function
parallel-routes: none

### hypergeometric-functions.series
kind: constructor
statement: The series pFq from its parameters: ratio of consecutive coefficients is a rational function of k; radius of convergence ∞ for p ≤ q, 1 for p = q+1, 0 for p > q+1 unless terminating; closed and shifted forms.
as-functor: Bijection of nonterminating series Σt_kx^k, t_0 = 1, all t_k ≠ 0 and t_{k+1}/t_k = r(k), with rational functions r ≠ 0 without zeros and poles on ℕ; r split over K gives parameters unique after cancellation.
why: p = q+1 for a Fuchsian equation; termination when some α_i is a nonpositive integer
origin: native
compute: coefficient recurrence
engines: Sage: sage.functions.hypergeometric {Hypergeometric, Hypergeometric_M, Hypergeometric_U} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.hypergeometric_algebraic {HypergeometricFunctions, HypergeometricAlgebraic}, sage.functions.hypergeometric_algebraic HypergeometricAlgebraic.{top, bottom, scalar, power_series, polynomial, is_polynomial}
formal: mathlib Complex.regularizedHGFunSeries, Complex.regularizedHGFun, Complex.regularizedHGFunCoeff_add_one_div_self, Complex.radius_regularizedHGFunSeries_eq_top, Complex.radius_regularizedHGFunSeries_eq_one, Complex.radius_regularizedHGFunSeries_eq_top_of_finite (pFq over ℂ divided by Π Γ(β_j)), ordinaryHypergeometric, ordinaryHypergeometricSeries (2F1) ; new for radius 0 when p>q+1, other coefficient fields and the unregularized pFq
needs: power-series-rings.power-series-ring special-functions.function
test: 2F1(1,1;2;x) = −log(1−x)/x; not: 2F0(1,1;;x) has positive radius of convergence.
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.hypergeometric * functions.hypergeometric_algebraic *

### hypergeometric-functions.parameters
kind: method
statement: Operations on parameter data: cancellation of common entries, integer shifts, sorting by Christol's order, interlacing of exp(2πiα) and exp(2πiβ), Dwork's map α ↦ α' with pα'−α ∈ [0,p−1], balancing and duplication.
as-functor: Set of multisets of rationals with the action of (Z/d)^× on classes mod Z, d the common denominator.
why: Dwork's map needs p prime to the denominators
origin: native
compute: multiset manipulation
engines: Sage: sage.functions.hypergeometric_parameters HypergeometricParameters.{reduce, christol_sorting, q_christol_sorting, interlacing_criterion, interlacing_number, dwork_image, shift, is_balanced, parenthesis_criterion, remove_positive_integer_differences} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.hypergeometric Hypergeometric.EvaluationMethods.{sorted_parameters, eliminate_parameters, deflated, is_terminating, is_absolutely_convergent}
formal: new
needs: hypergeometric-functions.series
test: (1/2,1/2;1,1) has no cancellation; not: α = (1/4,3/4) and β = (1/3,2/3) interlace on the unit circle.
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.hypergeometric_parameters *

### hypergeometric-functions.equation
kind: method
statement: Differential operator D(α;β) = θ∏(θ+β_j−1) − x∏(θ+α_i), θ = x·d/dx; contiguity relations, derivative, exponents at 0 and ∞, local solutions, Frobenius order.
as-functor: Module over the Weyl algebra; the series generates a quotient of it, functorial under isomorphisms of parameters mod Z when no α_i − β_j is an integer.
why: irreducible exactly when α_i − β_j ∉ Z for all i,j, with β_{p} = 1 included
origin: native
compute: Ore algebra arithmetic
engines: Sage: sage.functions.hypergeometric_algebraic HypergeometricAlgebraic.{differential_operator, derivative, shift} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.hypergeometric Hypergeometric_M.EvaluationMethods.generalized
formal: mathlib Complex.deriv_regularizedHGFun (derivative), Complex.regularizedHGFun_zero_singleton_eq_mul_add_mul (contiguity of 0F1) ; new for the operator D(α;β), exponents, local solutions and general contiguity
needs: hypergeometric-functions.series ore-modules.weyl-algebra
test: for 1F0(a;;x) the operator is θ − x(θ+a); not: the operator depends on the order of the α_i.
from: cap:functions.symbolic-and-special

### hypergeometric-functions.monodromy
kind: method
statement: Monodromy of the equation with p = q+1 on P¹∖{0,1,∞}, irreducible case: Levelt's companion matrices A = h_∞ with characteristic polynomial ∏(t−e^{2πiα_j}) and B = h_0^{−1} with ∏(t−e^{2πiβ_j}), relation h_∞h_1h_0 = 1, so that h_1 = A^{−1}B is a pseudo-reflection; h_0 is maximally unipotent iff all β_j ∈ ℤ.
as-functor: Representation of the free group π_1 on the solution space; functor from local systems to representations.
why: irreducibility (α_i−β_j ∉ Z) gives rigidity and Levelt uniqueness
origin: native
compute: companion matrices over a cyclotomic field
engines: Sage: sage.functions.hypergeometric_algebraic HypergeometricAlgebraic_QQ.{monodromy, is_maximum_unipotent_monodromy} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: new
needs: hypergeometric-functions.equation
test: (1/2,1/2;1,1) has unipotent monodromy of infinite order at 0; not: the local monodromy at 1 is trivial for every irreducible equation of order at least 2.
from: cap:functions.symbolic-and-special

### hypergeometric-functions.algebraicity
kind: decision
statement: Over Q with irreducible equation the series is algebraic over Q(x) exactly when e^{2πi kα} and e^{2πi kβ} interlace for all k prime to the common denominator (Beukers–Heckman); equivalently the monodromy group is finite.
as-functor: Factorization of monodromy through a finite group.
why: a finite number of k modulo the denominator is tested; reducible data needs a separate analysis
origin: native
compute: interlacing test
engines: Sage: sage.functions.hypergeometric_algebraic HypergeometricAlgebraic_QQ.{is_algebraic, is_globally_bounded} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: new
needs: hypergeometric-functions.parameters hypergeometric-functions.monodromy
test: 2F1(1/4,3/4;1/2;x) = ((1+√x)^{−1/2}+(1−√x)^{−1/2})/2 is algebraic; not: 2F1(1/2,1/2;1;x) is algebraic over Q(x).
from: cap:functions.symbolic-and-special

### hypergeometric-functions.reductions
kind: method
statement: Reduction modulo p: primes of good reduction (p-integral coefficients), p-adic valuation, p-curvature and its corank, sections, Dwork congruences and Lucas property; over F_p a series with good reduction is algebraic.
as-functor: Base change Z_(p)[[x]] → F_p[[x]] with the Cartier operators acting.
why: p-integrality holds for all or for all but finitely many primes in classes modulo the denominator
origin: native
compute: Christol's criterion; Dwork's relation
engines: Sage: sage.functions.hypergeometric_algebraic HypergeometricAlgebraic_QQ.{good_reduction_primes, has_good_reduction, p_curvature_coranks} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.hypergeometric_algebraic HypergeometricAlgebraic_GFp.{p_curvature, p_curvature_corank, dwork_relation, is_lucas, annihilating_ore_polynomial, section}, sage.functions.hypergeometric_algebraic HypergeometricAlgebraic_padic.{log_radius_of_convergence, newton_polygon, tate_series}
formal: new
needs: hypergeometric-functions.series ore-modules.frobenius-modules
test: Σ binom(2k,k)² x^k reduces mod p with the Lucas property; not: every rational hypergeometric series has p-integral coefficients for all primes p.
from: cap:functions.symbolic-and-special

### hypergeometric-functions.evaluation
kind: method
statement: Closed forms: Gauss's theorem 2F1(a,b;c;1) = Γ(c)Γ(c−a−b)/(Γ(c−a)Γ(c−b)) for Re(c−a−b) > 0, Kummer, Pfaff–Euler transformations, Saalschütz; Meijer G form; reduction of named special functions to pFq and back.
as-functor: Isomorphisms in the category of hypergeometric data with multipliers.
why: convergence at x = 1 needs Re(c−a−b) > 0 unless terminating
origin: native
compute: pattern table on reduced parameters
engines: Sage: sage.functions.hypergeometric closed_form (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.symbolic.expression Expression.simplify_hypergeometric (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic)
formal: mathlib binomialSeries_eq_ordinaryHypergeometricSeries (binomial series), Complex.regularizedHGFun_zero_zero (exponential) ; new for the theorems of Gauss, Kummer, Pfaff–Euler and Saalschütz and for the Meijer G function
needs: hypergeometric-functions.series special-functions.gamma-function
test: 2F1(1,1;3;1) = 2; not: 2F1(1,1;2;1) is finite.
from: cap:calculus.documented-operations cap:functions.symbolic-and-special

### hypergeometric-functions.hadamard-product
kind: method
statement: Coefficientwise product of two hypergeometric series: parameter lists are concatenated together with one extra β = 1 for the lost factorial; product of ratio functions.
as-functor: Symmetric monoidal structure on hypergeometric data with unit 1/(1−x) = 1F0(1;;x).
why: none
origin: native
compute: concatenate and cancel
engines: Sage: sage.functions.hypergeometric_algebraic HypergeometricAlgebraic.hadamard_product (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: new
needs: hypergeometric-functions.series
test: 1F0(1/2) ∗ 1F0(1/2) = 2F1(1/2,1/2;1); not: the Hadamard product of two hypergeometric series equals their Cauchy product.
from: cap:functions.symbolic-and-special
