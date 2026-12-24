# quadrature-and-approximation: Interpolation, splines, piecewise functions and quadrature rules
objects: Functions on a compact interval or box with finite data: nodes and values, breakpoints with local pieces, or nodes and weights representing a linear functional.
morphisms: Restriction to subintervals, affine change of the interval, refinement of the partition.
kind: chosen
paired-with: the function space C([a,b]); nodes and partitions are choices
equality: Equality of the represented functions; equality of breakpoints and pieces is finer; weights and nodes compared as sets.
forgets-to: smooth-maps.map
parallel-routes: none

### quadrature-and-approximation.piecewise-function
kind: constructor
statement: A function given by finitely many pieces f_i on disjoint sets D_i (points and intervals, unions allowed); evaluation, domains, expressions, restriction, extension by zero or by a function, common refinement for sums and products, critical points, removal of zero pieces.
as-functor: Section over a coproduct ∐D_i; gluing along a partition is the universal property of the disjoint union of sets.
why: finite partition; on overlaps the pieces would have to agree
origin: native
compute: sort breakpoints, refine
engines: Sage: sage.functions.piecewise PiecewiseFunction.EvaluationMethods.{pieces, domains, domain, expressions, expression_at, end_points, extension, restriction, piecewise_add, unextend_zero, critical_points, items} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.functions.piecewise PiecewiseFunction.simplify, sage.functions.other Function_cases
formal: mathlib Set.piecewise, Function.extend
needs: 001.coproduct interval-unions.normal-form
test: |x| is −x on (−∞,0) and x on [0,∞); not: a function with polynomial pieces is continuous at the breakpoints.
from: cap:functions.symbolic-and-special; Sage names of the same operation: functions.piecewise *

### quadrature-and-approximation.interpolation
kind: universal
statement: The unique polynomial of degree < n through n points with distinct nodes (Lagrange, Newton, barycentric forms), Hermite interpolation with derivatives, rational interpolation; for K = ℝ and f of class C^n the error is f^{(n)}(ξ)/n!·∏(x−x_i).
as-functor: Isomorphism K[x]/∏(x−x_i) ≅ K^n (Chinese remainder theorem), natural for affine substitutions.
why: distinct nodes; finite number n of conditions
origin: native
compute: divided differences
engines: Sage: sage.rings.polynomial.polynomial_ring PolynomialRing_field.lagrange_polynomial (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/polynomial)
formal: mathlib Lagrange.interpolate | mathlib Lagrange.basis
needs: 022.quotient
test: through (0,0),(1,1),(2,4) passes x²; not: interpolation at equidistant nodes converges for every analytic function on [−5,5].
from: cap:polynomial-rings.commutative-and-quotient

### quadrature-and-approximation.splines
kind: method
statement: Cubic splines through data: natural, clamped or periodic end conditions, derivative and integral of the spline; polygon and closed complex splines for boundary curves; B-spline basis on a knot vector.
as-functor: Natural and clamped cases: minimizer of ∫(s'')² among C² functions interpolating the data: orthogonal projection in a Hilbert space.
why: strictly increasing nodes; finite tridiagonal system with diagonal dominance has one solution
origin: native
compute: tridiagonal solve
engines: Sage: sage.calculus.interpolation Spline (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus), sage.calculus.interpolation Spline.{derivative, definite_integral}, sage.calculus.interpolators {polygon_spline, complex_cubic_spline}
formal: new
needs: quadrature-and-approximation.interpolation
test: the natural cubic spline of collinear points is the line; not: a cubic spline is three times continuously differentiable for all data.
from: cap:calculus.documented-operations; Sage names of the same operation: calculus.interpolation * calculus.interpolators *

### quadrature-and-approximation.quadrature-rule
kind: constructor
statement: A rule Q(f) = Σ w_i f(x_i) with degree of exactness d: midpoint, trapezoid, Simpson, Newton–Cotes, Gauss–Legendre, Gauss–Laguerre, Hermite, Jacobi, Lobatto, tanh-sinh; composite rules by subdivision.
as-functor: Linear functional approximating the integral; transport along affine maps scales weights.
why: n nodes are finite data; Gauss reaches the maximal degree 2n−1 with positive weights
origin: native
compute: zeros of orthogonal polynomials by Newton iteration
engines: Sage: sage.numerical.gauss_legendre {nodes, integrate_vector, integrate_vector_N} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical)
formal: mathlib trapezoidal_integral, trapezoidal_error_le (composite trapezoidal rule with error bound) ; new for the other rules and the degree of exactness
needs: quadrature-and-approximation.interpolation special-functions.orthogonal-polynomials
test: the two-point Gauss rule on [−1,1] uses ±1/√3 and is exact for cubics; not: an n-point rule is exact in degree 2n.
from: cap:numerical.analysis; Sage names of the same operation: numerical.gauss_legendre *

### quadrature-and-approximation.numerical-integration
kind: method
statement: Approximate ∫ f over an interval, half-line or box from samples with an error estimate: adaptive Gauss–Kronrod, tanh-sinh, Monte Carlo with standard error σ/√N; the estimate is heuristic and is not a proof.
as-functor: Approximation of the integral functional; result is a pair (value, estimate).
why: convergence needs Riemann integrability; Monte Carlo needs finite variance for the error rate
origin: native
compute: adaptive bisection on the largest estimated error
engines: Sage: sage.calculus.integration {numerical_integral, monte_carlo_integral} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus), sage.calculus.calculus nintegral, sage.symbolic.expression Expression.nintegral (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.functions.piecewise PiecewiseFunction.EvaluationMethods.{trapezoid, integral} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: mathlib intervalIntegral (the integral that is approximated), ProbabilityTheory.strong_law_ae (convergence of Monte Carlo means) ; new for the approximations and their estimates
needs: quadrature-and-approximation.quadrature-rule real-enclosures.verified-integral
test: a Monte Carlo estimate halves its standard error with four times as many samples; not: agreement of two quadrature orders bounds the true error.
from: cap:numerical.definite-integration cap:calculus.documented-operations cap:functions.symbolic-and-special; Sage names of the same operation: calculus.integration *

### quadrature-and-approximation.curve-fitting
kind: method
statement: Least-squares fit of a parametrized model to data: linear case by normal equations or QR, nonlinear case by Levenberg–Marquardt to a local minimum of the residual sum.
as-functor: Orthogonal projection onto the image of the design matrix in the linear case.
why: full column rank gives uniqueness in the linear case; nonlinear fits only have local guarantees
origin: native
compute: QR; damped Gauss–Newton
engines: Sage: sage.numerical.optimize find_fit (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical)
formal: new
needs: optimization-problems.unconstrained
test: a line fitted to collinear points has zero residual; not: nonlinear least squares has a unique minimizer.
from: cap:numerical.analysis

### quadrature-and-approximation.finite-differences
kind: method
statement: Difference table Δ^k of a sequence, Newton's forward form, finite-difference weights on arbitrary nodes for a derivative of given order, order of accuracy, Richardson extrapolation.
as-functor: Δ = S − 1 for the shift S; formally S = exp(hD).
why: exact for polynomials of degree below the number of nodes
origin: native
compute: Fornberg recursion
engines: none
formal: mathlib fwdDiff, fwdDiff_iter_eq_sum_shift, shift_eq_sum_fwdDiff_iter (differences and Newton's forward form) ; new for difference weights on arbitrary nodes, order of accuracy and Richardson extrapolation
needs: quadrature-and-approximation.interpolation
test: Δ^n of a degree n monic polynomial is n!; not: the weights for the second derivative are independent of the nodes.
from: none

### quadrature-and-approximation.minimax
kind: theorem
statement: Best uniform approximation of a continuous f on [a,b] by polynomials of degree ≤ n exists, is unique and is characterized by n+2 alternating extrema (Chebyshev); Weierstrass density; Remez exchange algorithm.
as-functor: Nearest-point map to a finite-dimensional subspace for the sup norm.
why: dimension n+1 of the subspace is finite; the Haar condition gives uniqueness
origin: native
compute: Remez exchange
engines: none
formal: mathlib exists_polynomial_near_of_continuousOn, ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints (density), Polynomial.Chebyshev.leadingCoeff_le_of_forall_abs_le_one (extremal property of Chebyshev polynomials) ; new for best approximation, the alternation theorem and the Remez algorithm
needs: special-functions.orthogonal-polynomials
test: the best constant for f = x on [0,1] is 1/2; not: best uniform approximation is a linear map in f.
from: none
