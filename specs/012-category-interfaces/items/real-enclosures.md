# real-enclosures: Enclosures: intervals and balls containing a real or complex number
objects: Nonempty closed sets K in R or C from a chosen shape family with dyadic data: intervals [a,b], balls {|x−m| ≤ r}, rectangles; ±∞ endpoints and the whole line are allowed.
morphisms: Reverse inclusion: K → L when L ⊆ K, so that a morphism is a gain of information; this is a thin category.
kind: chosen
paired-with: the numbers enclosed; a number is a limit of a shrinking chain of enclosures
equality: Equality of sets (identical endpoints or centre and radius); overlap is a tolerance relation and is not transitive.
forgets-to: 008.poset
parallel-routes: interval form and ball form of one bounded real interval: cell real-enclosures.enclosure (same set); evaluate then enlarge and enlarge then evaluate: comparable, not equal, real-enclosures.extension

### real-enclosures.enclosure
kind: constructor
statement: Intervals from endpoints, balls from midpoint and radius, complex rectangles from two real enclosures, enclosure of an exact number at precision p, absolute-precision intervals [k·2^{−p}, (k+1+d)·2^{−p}].
as-functor: Object of the poset category of closed sets under reverse inclusion.
why: the shape family keeps the data finite: endpoints or midpoint and radius are dyadic
origin: native
compute: outward rounding
engines: Sage: sage.rings.real_mpfi {RealIntervalField, RealInterval} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_arb {RealBall, RealBallField}, sage.rings.complex_arb {ComplexBall, ComplexBallField}, sage.rings.complex_interval_field ComplexIntervalField, sage.rings.real_interval_absolute Factory
formal: mathlib NonemptyInterval, Metric.closedBall, Inclusion.Interval, Inclusion.IntervalDyadicReal.ratBall_mem, Inclusion.IntervalDyadicReal.roundOut (intervals, balls, dyadic interval around a rational, outward rounding) ; new for complex rectangles
needs: ordered-fields.archimedean-and-complete 083.metric-space
test: the 53-bit ball around 1/3 has positive radius; not: every ball of the complex plane is a rectangle.
from: cap:interval.real-enclosure-arithmetic cap:rings-numerical.real-balls-and-intervals cap:rings-numerical.complex-balls-and-intervals cap:rings-numerical.real-numbers; Sage names of the same operation: rings.real_mpfi * rings.real_arb * rings.complex_arb * rings.complex_interval * rings.complex_interval_field * rings.real_interval_absolute *

### real-enclosures.extension
kind: functor
statement: Inclusion extension of a partial function f: an operation F on enclosures with f(K∩dom f) ⊆ F(K) and F monotone; F is sharp when F(K) is the least enclosure of f(K∩dom f), where one exists; extensions compose.
as-functor: Monotone functor between enclosure posets with a lax comparison to the direct image; composition of extensions is again an extension.
why: least enclosure: for f continuous and computable on a compact interval the ends of the range are computable reals, but in general not dyadic, so the sharp value can lie outside the shape family; every f has the trivial extension with value the whole line
origin: native
compute: centred forms, Taylor models, subdivision
engines: none
formal: new from real-enclosures.enclosure and 001.map
needs: real-enclosures.enclosure 001.map
test: [0,1]−[0,1] = [−1,1] encloses {x−x} = {0}; not: natural interval extension is sharp for every expression.
from: none

### real-enclosures.arithmetic
kind: method
statement: Sum, difference, product, quotient, integer powers, square root of enclosures with outward rounding; dividing by an enclosure that contains 0 gives the whole line (the whole plane for complex enclosures); associativity holds for exact (unrounded) sums and products, distributivity only as inclusion K(L+M) ⊆ KL+KM.
as-functor: Inclusion extensions of the field operations; not a ring structure on the set of enclosures.
why: none
origin: native
compute: endpoint formulas; for balls midpoint operation plus radius bound
engines: Sage: sage.rings.real_mpfi RealIntervalFieldElement.{sqrt, square, square_root} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_arb RealBall.{sqrt, rsqrt, sqrtpos, add_error}, sage.rings.complex_arb ComplexBall.{cube, pow, rsqrt, add_error}
formal: mathlib NonemptyInterval.map₂, Inclusion.Interval.add_mem, Inclusion.Interval.sub_mem, Inclusion.Interval.neg_mem, Inclusion.Interval.mul_mem, Inclusion.Interval.pow_mem, Inclusion.IntervalDyadicReal.div_mem, Inclusion.IntervalDyadicReal.inv_mem, Inclusion.IntervalDyadicReal.sqrt_mem (real intervals, the dyadic ones with outward rounding) ; new for complex enclosures and for the inclusion K(L+M) ⊆ KL+KM
needs: real-enclosures.extension
test: [1,2]·[−1,1] = [−2,2]; not: K−K = {0} for every enclosure K.
from: cap:interval.real-enclosure-arithmetic cap:rings-numerical.complex-balls-and-intervals cap:rings-numerical.real-balls-and-intervals

### real-enclosures.set-operations
kind: method
statement: For intervals and rectangles: hull of the union, intersection (absent when disjoint). For balls: an enclosing ball of the union, not unique as a least one in the plane, and no ball for the intersection in general. For all shapes: containment, overlap test, disjointness certificate, containing zero, an integer or an exact number, bisection.
as-functor: For intervals and rectangles the hull is the meet for reverse inclusion (least information common to both) and the intersection is the join when nonempty.
why: intersection may be empty, so the join is partial; complex balls: among the discs containing two given discs there is none contained in all the others
origin: native
compute: compare endpoints
engines: Sage: sage.rings.real_mpfi RealIntervalFieldElement.{union, intersection, overlaps, contains_zero, bisection} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_arb RealBall.{union, overlaps, contains_exact, contains_integer, identical}, sage.rings.complex_interval ComplexIntervalFieldElement.{union, intersection, overlaps, bisection}
formal: mathlib NonemptyInterval, Interval, Inclusion.Interval.hull, Inclusion.Interval.inter, Inclusion.Interval.inter_mem, Inclusion.IntervalDyadicReal.binarySplit (hull, intersection and bisection of intervals) ; new for balls and complex rectangles
needs: real-enclosures.enclosure
test: [0,2] and [1,3] meet in [1,2]; not: overlapping is transitive.
from: cap:interval.real-enclosure-arithmetic cap:rings-numerical.complex-balls-and-intervals cap:rings-numerical.real-balls-and-intervals

### real-enclosures.measures
kind: method
statement: Lower and upper end, midpoint, radius, absolute and relative diameter, magnitude max|x|, mignitude min|x|, accuracy in bits, squash (enlarge radius to drop precision), trim.
as-functor: Diameter is antitone: a morphism (shrinking) lowers it.
why: diameter/|midpoint| needs midpoint ≠ 0; it is bounded by the accuracy only for enclosures away from 0
origin: native
compute: endpoint arithmetic
engines: Sage: sage.rings.real_mpfi RealIntervalFieldElement.{lower, upper, center, diameter, absolute_diameter, relative_diameter, magnitude, mignitude, endpoints, edges} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_arb RealBall.{mid, rad, accuracy, trim, squash, above_abs, below_abs, rad_as_ball}
formal: mathlib Metric.diam
needs: real-enclosures.enclosure
test: [−1,3] has magnitude 3 and mignitude 0; not: the diameter of K−K equals the diameter of K.
from: cap:interval.real-enclosure-arithmetic cap:rings-numerical.real-balls-and-intervals

### real-enclosures.decided-values
kind: decision
statement: Discrete invariants read from an enclosure when they are constant on it: sign, floor, ceiling, rounding, truncation, unique integer contained; otherwise the answer is `undetermined`.
as-functor: Kan-type rule: a locally constant function on R extends to those enclosures on which it is constant.
why: a discontinuous function has no total continuous extension; the test for constancy is on a compact interval
origin: native
compute: evaluate at both ends
engines: Sage: sage.rings.real_mpfi RealIntervalFieldElement.{unique_sign, unique_floor, unique_ceil, unique_round, unique_trunc, unique_integer, is_int} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib Inclusion.IntervalBool, Inclusion.Interval.lt_mem, Inclusion.Interval.le_mem (comparison of enclosed numbers with a possibly undetermined answer) ; new for floor, ceiling, rounding, truncation and the unique integer
needs: real-enclosures.enclosure
test: floor is determined on [1.2,1.9]; not: floor is determined on every interval of length below 10^{−100}.
from: cap:rings-numerical.real-balls-and-intervals

### real-enclosures.elementary-functions
kind: method
statement: Enclosures of exp, log, trigonometric, hyperbolic functions and inverses with rigorous error bounds; for complex arguments a branch-cut crossing is reported.
as-functor: Inclusion extensions (real-enclosures.extension) of the functions; addition formulas hold as overlaps of enclosures, not as equalities.
why: the bound comes from a Taylor remainder on the given compact set
origin: native
compute: argument reduction and Taylor or bit-burst evaluation
engines: Sage: sage.rings.real_mpfi RealIntervalFieldElement.{exp, log, sin, cos, tan, arctan} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_arb RealBall.{exp, log, sin, cos, expm1, log1p}, sage.rings.complex_interval ComplexIntervalFieldElement.{exp, log, arg, crosses_log_branch_cut}, sage.rings.complex_arb ComplexBall.{exp, log, exppii, sqrt}
formal: mathlib Inclusion.IntervalDyadicReal.exp_mem, Inclusion.IntervalDyadicReal.log_mem, Inclusion.IntervalDyadicReal.sin_mem, Inclusion.IntervalDyadicReal.cos_mem, Inclusion.IntervalDyadicReal.pi_mem (real arguments) ; new for tan, the hyperbolic and inverse functions and for complex arguments
needs: real-enclosures.extension smooth-maps.exponential-and-trigonometric
test: exp([0,1]) ⊆ [1,2.7183]; not: sin of an interval has the values at the end points as its range.
from: cap:interval.real-enclosure-arithmetic cap:rings-numerical.complex-balls-and-intervals cap:rings-numerical.real-balls-and-intervals

### real-enclosures.special-values
kind: method
statement: Enclosures of gamma, zeta, polylogarithms, Bessel, Airy, hypergeometric, theta, modular and elliptic functions and orthogonal polynomials, each an inclusion extension of the function defined in the special function category.
as-functor: Whiskering of the special function with the enclosure functor.
why: rigorous tail bounds need the parameters inside the region where the series or asymptotic expansion applies
origin: native
compute: series with tail bounds; functional equations; numerical ODE continuation
engines: Sage: sage.rings.real_arb RealBall.{gamma, zeta, polylog, psi, Ei, li, lambert_w} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.complex_arb ComplexBall.{gamma, barnes_g, polylog, airy, bessel_J, hypergeometric, jacobi_theta, modular_j, modular_eta, elliptic_p, elliptic_k}, sage.rings.complex_arb ComplexBallField.zeta_zeros
formal: new from real-enclosures.extension and special-functions.gamma-function
needs: real-enclosures.extension special-functions.gamma-function
test: the ball for ζ(2) contains π²/6; not: an enclosure of a function value containing 0 proves that the value is 0.
from: cap:rings-numerical.complex-balls-and-intervals cap:rings-numerical.real-balls-and-intervals

### real-enclosures.verified-root
kind: theorem
statement: Interval Newton operator N(K) = m − f(m)/f'(K) for C¹ f on a compact interval K, m ∈ K, f'(K) replaced by an interval enclosure not containing 0: if N(K) ⊆ K then K has exactly one root of f, if N(K) ∩ K = ∅ it has none; otherwise bisect. This localizes real roots and isolates roots of polynomials.
as-functor: Self-map K ↦ N(K) ∩ K of the poset of compact intervals containing the root; the unique root is the intersection of the iterates.
why: multiple roots defeat the test; for polynomials square-free reduction restores termination
origin: native
compute: Newton with bisection fallback
engines: Sage: sage.rings.polynomial.complex_roots {complex_roots, interval_roots} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/polynomial), sage.rings.polynomial.real_roots real_roots (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/polynomial) ; Sage, numerical and not certified: sage.numerical.optimize find_root (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical)
formal: mathlib exists_deriv_eq_slope (mean value theorem) ; new for the interval Newton theorem
needs: real-enclosures.extension smooth-maps.derivative ordered-fields.real-root-isolation
test: x²−2 on [1,2] has one certified root; not: a sign change shows that a continuous function has exactly one root in the interval.
from: cap:numerical.real-root-localization cap:calculus.documented-operations cap:numerical.analysis

### real-enclosures.verified-integral
kind: method
statement: Enclosure of ∫_a^b f along the segment (or a polygonal path) for f holomorphic on a neighbourhood of the path, from an enclosure function of f that also reports holomorphy on a set; adaptive subdivision with Gauss–Legendre bounds.
as-functor: Integral as a linear functional; the enclosure is monotone in the enclosure of f.
why: holomorphy on a compact ellipse gives the explicit error bound
origin: native
compute: adaptive Gauss–Legendre with bounds on complex ellipses
engines: Sage: sage.rings.complex_arb ComplexBallField.integral (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib intervalIntegral, circleIntegral (the integrals) ; new for the enclosure from an enclosure function and the Gauss–Legendre bounds
needs: real-enclosures.extension smooth-maps.integral
test: the enclosure of ∫_0^1 exp contains e−1; not: a point-sampling rule without derivative bounds gives an enclosure.
from: cap:rings-numerical.complex-balls-and-intervals; Sage names of the same operation: rings.complex_arb IntegrationContext

### real-enclosures.limit-of-enclosures
kind: universal
statement: A chain K_0 ⊇ K_1 ⊇ … of compact enclosures with diameters tending to 0 determines one number, its intersection; conversely a number with approximation procedure gives such a chain.
as-functor: Directed join (colimit) in the poset of compact sets under reverse inclusion; the map to R is the comparison between chains and names.
why: nonempty by compactness, single by the diameter condition; completeness of R is used
origin: native
compute: precision doubling until the target accuracy
engines: Sage: sage.rings.real_lazy RealLazyField_class.interval_field (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_lazy ComplexLazyField_class.interval_field
formal: mathlib IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed | mathlib cauchySeq_tendsto_of_complete
needs: real-enclosures.enclosure effective-reals.name
test: [1,2],[1.4,1.5],[1.41,1.42],… gives √2; not: a chain of nonempty closed unbounded sets always has nonempty intersection.
from: cap:rings-numerical.real-numbers
