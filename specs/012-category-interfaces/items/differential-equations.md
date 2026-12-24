# differential-equations: Ordinary differential equations and flows
objects: Vector fields f : I×U → R^n, I an interval and U open in R^n, with regularity stated (continuous, locally Lipschitz, analytic); linear systems y' = A(t)y+b(t); higher-order equations by companion reduction.
morphisms: Maps φ : U → V that carry solutions to solutions (Dφ·f = g∘φ), time reparametrizations.
kind: existence
paired-with: equation with chosen initial or boundary data; a chosen numerical method
equality: Equality of vector fields; solutions are equal when they agree on the common interval.
forgets-to: smooth-maps.map
parallel-routes: none (naturality of the flow under conjugation of vector fields is part of differential-equations.flow)

### differential-equations.initial-value-problem
kind: universal
statement: Existence and uniqueness of the maximal solution with y(t_0) = y_0 for f continuous and locally Lipschitz in y (Picard–Lindelöf); existence alone for continuous f (Peano); continuous dependence by Gronwall.
as-functor: Maximal solution is the terminal object of the poset of local solutions through (t_0,y_0) ordered by extension.
why: local Lipschitz condition for uniqueness; completeness of R^n for the fixed point
origin: native
compute: Picard iteration on a compact interval
engines: none
formal: mathlib IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt, ODE_solution_unique_of_mem_Ioo, dist_le_of_trajectories_ODE ; new for the maximal solution and Peano's theorem
needs: smooth-maps.derivative complete-metric-spaces.contraction-fixed-point
test: y' = y², y(0) = 1 blows up at t = 1; not: y' = |y|^{1/2}, y(0) = 0 has a unique solution.
from: none

### differential-equations.flow
kind: functor
statement: Flow Φ_t of an autonomous field, defined on an open subset of R×U: Φ_{s+t} = Φ_s∘Φ_t where defined; complete fields give an action of (R,+); if Dφ·f = g∘φ then φ∘Φ_t^f = Φ_t^g∘φ.
as-functor: Natural in vector fields and maps carrying f to g; functor from the one-object category (R,+) to manifolds for complete fields, a local action otherwise.
why: completeness holds for compactly supported or globally Lipschitz fields
origin: native
compute: numerical integration with error bound
engines: none
formal: mathlib Flow, Flow.IsSemiconjugacy, ContDiffAt.exists_eventually_eq_hasDerivAt (local flow of a C¹ field) ; new for the maximal flow domain and naturality in the field
needs: differential-equations.initial-value-problem
test: Φ_t(x) = e^t x for f(x) = x; not: f(x) = x² on R is complete.
from: none

### differential-equations.linear-systems
kind: method
statement: Solutions of y' = A(t)y form an n-dimensional space with fundamental matrix and Wronskian det W' = tr A·det W; constant coefficients through exp(tA); variation of constants for the inhomogeneous equation; Laplace transform method.
as-functor: Local system on I: the functor from paths to linear isomorphisms (propagator) satisfies U(t,s)U(s,r) = U(t,r).
why: finite dimension n of the state space; continuity of A gives global solutions on I
origin: native
compute: Jordan form or eigenvalues for exp(tA)
engines: Sage: sage.calculus.desolvers {desolve_system, desolve_laplace} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus)
formal: mathlib NormedSpace.exp | new Liouville formula
needs: differential-equations.initial-value-problem integral-transforms.laplace
test: y'' = −y has the basis cos t, sin t; not: y' = A(t)y has fundamental matrix exp(∫A) for every continuous A.
from: cap:calculus.documented-operations

### differential-equations.closed-form-solution
kind: method
statement: Classification of scalar equations by type (separable, linear, exact, Bernoulli, homogeneous, Euler, Riccati, linear with constant coefficients) and solution in closed form with constants fixed by initial or boundary conditions; Lie symmetry reduction; Liouvillian solutions of second-order linear equations (Kovacic).
as-functor: Reduction by a one-parameter symmetry group lowers the order: quotient of the solution set by the group.
why: Kovacic decides existence of Liouvillian solutions over C(x) for order 2; no complete method for nonlinear equations
origin: native
compute: pattern classification, integration, differential Galois theory
engines: Sage: sage.calculus.desolvers {desolve, fricas_desolve, fricas_desolve_system} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus)
formal: new
needs: differential-equations.initial-value-problem symbolic-expressions.antiderivative
test: y' = 2xy has solutions Ce^{x²}; not: y'' = xy has a nonzero Liouvillian solution.
from: cap:calculus.documented-operations; Sage names of the same operation: calculus.desolvers *

### differential-equations.numerical-flow
kind: method
statement: One-step methods with step control: Euler, Runge–Kutta 4 and embedded pairs, Taylor series methods at arbitrary precision, stiff and multistep methods; order of consistency, convergence order p, stability region.
as-functor: Discrete dynamical system approximating the flow: a functor from (N,+) with local defect O(h^{p+1}).
why: Lipschitz bound on a compact set turns local defect into global error O(h^p)
origin: native
compute: Butcher tableaux; interpolation between nodes for dense output
engines: Sage: sage.calculus.desolvers {eulers_method, eulers_method_2x2, desolve_rk4, desolve_system_rk4, desolve_odeint, desolve_mintides, desolve_tides_mpfr} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus), sage.calculus.ode {ode_solver, ode_system}, sage.calculus.ode ode_solver.{ode_solve, interpolate_solution}
formal: new
needs: differential-equations.flow quadrature-and-approximation.interpolation
test: Euler's method on y' = y with step 1/n gives (1+1/n)^n; not: Euler's method is stable for y' = −λy for every step h > 0, λ > 0.
from: cap:calculus.documented-operations; Sage names of the same operation: calculus.ode *

### differential-equations.verified-flow
kind: method
statement: Enclosure of the solution at a later time: an a priori box K with y_0+[0,h]f(K) ⊆ K proves existence on [0,h]; a Taylor step with remainder on K gives the enclosure; D-finite equations have majorant bounds.
as-functor: Lift of the flow to enclosures: monotone, containing the exact flow.
why: compact box and continuous f for existence; Lipschitz for uniqueness
origin: native
compute: Lohner-type method against wrapping
engines: none
formal: new
needs: differential-equations.initial-value-problem real-enclosures.extension
test: the box test on y' = y, y_0 = 1, h = 1/4 succeeds with K = [1/2,2]; not: failure of the box test proves blow-up.
from: none

### differential-equations.power-series-solutions
kind: method
statement: Solutions at an ordinary point as power series; at a regular singular point indicial equation and Frobenius solutions with logarithms; at an irregular point formal solutions with exponential parts; monodromy around singular points.
as-functor: Solutions functor on modules over the Weyl algebra: Hom_D(M, O) ; analytic continuation gives the local system.
why: finite number of singular points for polynomial coefficients; Fuchs's criterion for regularity
origin: native
compute: recurrence on coefficients
engines: Sage: sage.calculus.desolvers desolve_tides_mpfr (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus)
formal: new
needs: ore-modules.weyl-algebra power-series-rings.differential-equations
test: Bessel's equation has indicial roots ±ν at 0; not: Frobenius's method at a regular singular point never needs logarithms.
from: cap:calculus.documented-operations
