# continued-fractions: Continued fractions
objects: Real numbers x with their sequence of partial quotients: a_0 ∈ Z, a_i ≥ 1 integers, finite with last quotient > 1 (or the other form) or infinite; generalized fractions b_0 + a_1/(b_1+…) over a division ring.
morphisms: Action of GL_2(Z) on P^1(R); tails.
kind: existence
paired-with: the expansion algorithm (regular, nearest integer, Hirzebruch–Jung) is chosen data
equality: Equality of the real numbers; for rationals two expansions represent the same number.
forgets-to: 009.linear-order
parallel-routes: none (paths in the Farey graph and words in L, R are other presentations of one expansion)

### continued-fractions.expansion
kind: method
statement: x ↦ (a_0;a_1,…) by a = ⌊x⌋, x ↦ 1/(x−a); quotients, finite exactly for rationals, eventually periodic exactly for quadratic irrationals (Lagrange), preperiod and period, value of a quotient sequence, comparison and arithmetic of values.
as-functor: Bijection between irrational reals and infinite sequences with a_i ≥ 1.
why: Euclidean algorithm terminates for rationals; irrational input needs exact comparison
origin: native
compute: Euclid; interval arithmetic for computable reals
engines: Sage: sage.rings.continued_fraction {continued_fraction, ContinuedFraction_periodic, ContinuedFraction_real, ContinuedFraction_infinite} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.continued_fraction ContinuedFraction_base.{quotients}, sage.rings.continued_fraction ContinuedFraction_periodic.{period, preperiod}; GAP: ContinuedFractionExpansionOfRoot (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/contfrac.gd); Oscar: continued_fraction_hirzebruch_jung (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/ToricVarieties/CyclicQuotientSingularities/CyclicQuotientSingularities.jl)
formal: mathlib GenContFract.of, GenContFract.terminates_iff_rat, GenContFract.of_convergence, ContFract ; new for periodicity (Lagrange), comparison and arithmetic, and the bijection with infinite sequences
needs: 009.linear-order
test: √2 = [1;2,2,2,…]; not: the cube root of 2 has a periodic expansion.
from: cap:diophantine.approximation; Sage names of the same operation: rings.continued_fraction *

### continued-fractions.convergents
kind: method
statement: p_n = a_np_{n−1}+p_{n−2}, q_n likewise; p_nq_{n−1} − p_{n−1}q_n = (−1)^{n−1}; |x − p_n/q_n| ≤ 1/(q_nq_{n+1}) while a_{n+1} exists, equality iff x = p_{n+1}/q_{n+1}; best approximations; Legendre's criterion |x − p/q| < 1/(2q²).
as-functor: Partial products of matrices [a,1;1,0] in GL_2(Z).
why: finite prefix of the quotients suffices for each convergent
origin: native
compute: matrix products
engines: Sage: sage.rings.continued_fraction ContinuedFraction_base.{convergents, convergent, numerator, denominator} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.continued_fraction convergents; GAP: ContinuedFractionApproximationOfRoot (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/contfrac.gd)
formal: mathlib GenContFract.convs, Real.convergent ; new for best approximation
needs: continued-fractions.expansion
test: 22/7 and 355/113 are convergents of π; not: every fraction with |x−p/q| < 1/q² is a convergent.
from: cap:diophantine.approximation

### continued-fractions.homography
kind: method
statement: Expansion of (ax+b)/(cx+d) and of sums and products from the quotient streams (Gosper), equivalence under GL_2(Z) as equality of tails (Serret).
as-functor: Transport of the GL_2(Q) action to streams.
why: output may stall when the result is rational: equality with a rational is only semi-decidable for general streams
origin: native
compute: matrix state machine
engines: Sage: sage.rings.continued_fraction ContinuedFraction_base.apply_homography (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: new
needs: continued-fractions.expansion
test: 2·[1;2,2,…] = [2;1,4,1,4,…]; not: tail equivalence holds for x and 2x for all irrational x.
from: cap:diophantine.approximation

### continued-fractions.pell
kind: method
statement: Fundamental solution of x² − dy² = ±1 from the period of √d, units of Z[√d]; reduced quadratic irrationals and cycles.
as-functor: Units group of the order; isomorphism with solutions.
why: d > 0 non-square; period is finite by Lagrange
origin: native
compute: convergent at the end of the period
engines: Sage: sage.rings.continued_fraction ContinuedFraction_periodic.period_length (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib Pell.Solution₁, Pell.existsUnique_pos_generator, Pell.IsFundamental.eq_zpow_or_neg_zpow (x²−dy²=1) ; new for the period of √d, norm −1 and reduced irrationals
needs: continued-fractions.convergents binary-quadratic-forms.automorphs
test: for d = 2 the least solution of x²−2y² = 1 is (3,2); not: x²−3y² = −1 has an integer solution.
from: cap:diophantine.approximation
