# optimization-problems: Continuous optimization problems
objects: Pairs (X,f) with X a subset of R^n described by equations and inequalities and f : X → R continuous or differentiable; minimization is the convention.
morphisms: Maps φ : X → Y with g∘φ = f, or g∘φ ≤ f for relaxations.
kind: existence
paired-with: problem with starting point and method as chosen data
equality: Equality of f and X; minimizers form a subset, not one point.
forgets-to: smooth-maps.map
parallel-routes: none

### optimization-problems.minimum
kind: universal
statement: Infimum, minimizers, local minimizers; attained on compact nonempty X for continuous f; strict and isolated minima.
as-functor: inf : (problems, relaxations) → R ∪ {±∞} is a monotone functor; a relaxation gives a lower bound.
why: compactness or coercivity for attainment
origin: native
compute: branch and bound with enclosures for a certified value
engines: none
formal: mathlib IsMinOn | mathlib IsCompact.exists_isMinOn | mathlib IsLocalMin
needs: smooth-maps.extrema real-enclosures.extension
test: x² on [−1,2] has minimum 0; not: e^x attains its infimum on R.
from: none

### optimization-problems.one-variable
kind: method
statement: Local minimum of f on an interval by golden-section and parabolic steps (Brent), from function values only; result is a point with small bracket and a value, not a global minimum.
as-functor: Restriction to an interval; unimodal functions are preserved by monotone changes of variable.
why: unimodality on the bracket gives the unique minimizer
origin: native
compute: Brent's method
engines: Sage: sage.numerical.optimize {find_local_minimum, find_local_maximum} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.symbolic.expression Expression.{find_local_minimum, find_local_maximum} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic)
formal: new
needs: optimization-problems.minimum
test: (x−1)² on [0,3] gives 1; not: the returned point is a global minimum for every continuous function on the interval.
from: cap:calculus.documented-operations cap:numerical.analysis cap:numerical.real-root-localization; Sage names of the same operation: numerical.optimize *

### optimization-problems.unconstrained
kind: method
statement: Descent from a starting point: gradient, conjugate gradient, quasi-Newton (BFGS), Newton, simplex search without derivatives; first-order condition ∇f = 0, second-order test by the Hessian.
as-functor: Discretized gradient flow; depends on a chosen inner product.
why: convergence to a critical point needs Lipschitz gradient and step rules; to a global minimum needs convexity
origin: native
compute: line search or trust region
engines: Sage: sage.numerical.optimize minimize (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical)
formal: mathlib IsLocalMin.fderiv_eq_zero, isLocalMin_of_deriv_deriv_pos (one variable) ; new for the methods and for the test by the Hessian
needs: optimization-problems.minimum smooth-maps.derivative
test: for x²+10y² Newton's method converges in one step; not: a point with vanishing gradient is a local minimum.
from: cap:numerical.analysis

### optimization-problems.constrained
kind: method
statement: Minimization with equality and inequality constraints: Lagrange multipliers, Karush–Kuhn–Tucker conditions under a constraint qualification, penalty and sequential quadratic methods, box bounds.
as-functor: Critical points of the Lagrangian on X×Λ; the dual problem is linear in the multipliers.
why: a constraint qualification (such as independent active gradients) for necessity
origin: native
compute: sequential quadratic programming
engines: Sage: sage.numerical.optimize minimize_constrained (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical)
formal: mathlib IsLocalExtrOn.exists_multipliers_of_hasStrictFDerivAt_1d | new Karush–Kuhn–Tucker theorem
needs: optimization-problems.unconstrained linear-programs.duality
test: the maximum of xy on x+y = 1 is 1/4; not: at every constrained minimum multipliers exist without a constraint qualification.
from: cap:numerical.analysis

### optimization-problems.convex
kind: theorem
statement: For convex X and f a local minimum is global, the set of minimizers is convex, unique for strictly convex f; Fenchel conjugate f^*(y) = sup(⟨x,y⟩−f(x)), f^{**} = f for closed convex proper f.
as-functor: Conjugation is a contravariant involution on closed proper convex functions.
why: convexity; closedness for the biconjugate theorem
origin: native
compute: proximal and interior point methods
engines: none
formal: mathlib ConvexOn, IsMinOn.of_isLocalMinOn_of_convexOn, IsMinOn.of_isLocalMin_of_convex_univ, StrictConvexOn.eq_of_isMinOn, ConvexOn.convex_le ; new for the Fenchel conjugate
needs: optimization-problems.minimum
test: the conjugate of x²/2 is y²/2; not: a convex function on R has a minimizer.
from: none
