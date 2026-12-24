# asymptotic-expansions: Asymptotic expansions over growth scales
objects: Triples (G,≤,A): a commutative group G of growth elements (monomials n^r, log(n)^s, b^n and their products) partially ordered on growth factors by g ≤ h ⟺ g = O(h) as the variables tend to infinity (factors of absolute value 1 are compared only by equality), and a coefficient ring A; the realization sends g to the germ of a function.
morphisms: Order-preserving group homomorphisms with ring maps on coefficients, compatible with the realization, such as inclusion of scales and substitution n ↦ n^k.
kind: chosen
paired-with: the ring of germs of functions at infinity; a scale is chosen in it
equality: Two expansions are equal as formal objects when exact terms and error terms agree after absorption; they denote sets of germs, and equality of denoted sets is implied.
forgets-to: ordered-monoids.forget-to-monoids
parallel-routes: none (expansion is only laxly multiplicative; that comparison is part of asymptotic-expansions.asymptotic-ring)

### asymptotic-expansions.growth-group
kind: constructor
statement: Growth groups by generators: x^A for an ordered additive group A of exponents, A_{>0}^x exponential growth, logarithmic and iterated logarithmic factors, lexicographic and coordinatewise products for several variables, non-growth factors (roots of unity, oscillation x^{iR}).
as-functor: Group object in posets; the realization is a homomorphism to units of the germ ring, with g ≤ h ⟺ g = O(h) for elements having the same non-growth factor.
why: totally ordered in one variable, only partially ordered for several independent variables
origin: native
compute: exponent arithmetic
engines: Sage: sage.rings.asymptotic.growth_group {GrowthGroupFactory, MonomialGrowthGroup, ExponentialGrowthGroup, GenericGrowthGroup, ExponentialNonGrowthGroup, MonomialNonGrowthGroup} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic), sage.rings.asymptotic.growth_group_cartesian {CartesianProductFactory, UnivariateProduct, MultivariateProduct}
formal: new growth groups ; mathlib IsOrderedMonoid (the axioms), Tactic.ComputeAsymptotics.MultiseriesExpansion (monomials with real exponents in a well-ordered basis, one variable, tactic library)
needs: 010.product 008.poset
test: log(n)^5 < n^{1/100} < 2^n; not: x and y are comparable when both tend to infinity independently.
from: cap:asymptotic.growth; Sage names of the same operation: rings.asymptotic.growth_group * rings.asymptotic.growth_group_cartesian * rings.asymptotic.misc *

### asymptotic-expansions.growth-operations
kind: method
statement: Product, inverse, real powers, exponential and logarithm of growth elements where the result lies in a larger group, factors, substitution, comparison, test for tending to 0.
as-functor: Partial maps between growth groups; log : multiplicative scale → additive span of logarithms.
why: the logarithm leaves the group: log(2^n n^3) = n log 2 + 3 log n is a sum and lives in the asymptotic ring
origin: native
compute: factorwise rules
engines: Sage: sage.rings.asymptotic.growth_group GenericGrowthElement.factors (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic), sage.rings.asymptotic.growth_group MonomialGrowthElement.exponent, sage.rings.asymptotic.growth_group GenericGrowthGroup.{gens_monomial, is_compatible, le}
formal: new
needs: asymptotic-expansions.growth-group
test: (n^2)^{1/2} = n for n → +∞; not: the exponential of every growth element lies in the same growth group.
from: cap:asymptotic.growth

### asymptotic-expansions.comparison-relations
kind: method
statement: Landau relations between germs: f = O(g), f = o(g), f = Θ(g), f ~ g along a filter; transitivity, products, sums; O and Θ are a preorder and its equivalence.
as-functor: Preorder on germs; the quotient by Θ is a poset receiving the growth group.
why: quantifiers over a neighbourhood in the filter; a constant is a witness
origin: native
compute: limits of quotients when they exist
engines: Sage: sage.functions.other Function_Order (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.symbolic.expression Expression.Order (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic)
formal: mathlib Asymptotics.IsBigO, Asymptotics.IsLittleO, Asymptotics.IsTheta, Asymptotics.IsEquivalent ; new for the quotient poset of germs by Θ
needs: smooth-maps.limit
test: sin n = O(1); not: f = O(g) and g = O(f) imply f ~ g.
from: cap:calculus.documented-operations cap:functions.symbolic-and-special

### asymptotic-expansions.term
kind: constructor
statement: Terms: exact c·g with c ≠ 0, error O(g), and explicit bounds B(c·g, n ≥ n_0) meaning |f| ≤ |c g(n)| for n ≥ n_0; absorption: O(g) absorbs c·h and O(h) for h ≤ g; products of terms.
as-functor: Terms form an ordered monoid acting on germs; absorption is a closure rule for sums of terms.
why: coefficient zero is excluded so that growth is determined
origin: native
compute: compare growth elements
engines: Sage: sage.rings.asymptotic.term_monoid {ExactTermMonoid, OTermMonoid, BTermMonoid, ExactTerm, OTerm, BTerm, absorption, can_absorb} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic), sage.rings.asymptotic.term_monoid GenericTerm.{absorb, can_absorb, log_term, rpow, is_little_o_of_one, is_constant}
formal: new
needs: asymptotic-expansions.growth-group asymptotic-expansions.comparison-relations
test: O(n²)+5n = O(n²); not: O(n²) absorbs 7n³.
from: cap:asymptotic.growth; Sage names of the same operation: rings.asymptotic.term_monoid *

### asymptotic-expansions.asymptotic-ring
kind: constructor
statement: Finite sums Σ exact terms + error terms, pairwise not absorbing; exact part, error part, summands, coefficient of a growth element, truncation; sum and product with absorption; change of coefficients or growth group.
as-functor: Set-valued functor to subsets of germs with f+g and fg of members in the sum and product (lax ring homomorphism); not a ring when errors occur since a−a = O(·).
why: finitely many summands; the exact elements form the group ring A[G]
origin: native
compute: merge in the poset of growth elements
engines: Sage: sage.rings.asymptotic.asymptotic_ring {AsymptoticRing, AsymptoticExpansion} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic), sage.rings.asymptotic.asymptotic_ring AsymptoticExpansion.{O, B, exact_part, error_part, summands, monomial_coefficient, truncate, map_coefficients, has_same_summands, is_little_o_of_one, subs, limit}, sage.rings.asymptotic.asymptotic_ring AsymptoticRing.{B, change_parameter, create_summand}
formal: new ; mathlib Tactic.ComputeAsymptotics.MultiseriesExpansion.Approximates (a multiseries approximating a real function, one variable, no O-terms)
needs: asymptotic-expansions.term
test: (1+O(1/n))(n+O(1)) = n+O(1); not: X − X = 0 for X = n+O(1).
from: cap:asymptotic.growth; Sage names of the same operation: rings.asymptotic.asymptotic_ring *

### asymptotic-expansions.functions-of-expansions
kind: method
statement: Inverse, real powers, exponential, logarithm, factorial and composition of expansions with one dominant exact term: factor out the dominant term and substitute the o(1) remainder into a power series.
as-functor: Action of analytic germs at 0 on the subset of expansions that are o(1).
why: a unique maximal exact term is needed; the default precision cuts infinite series, with the error term recorded
origin: native
compute: power series with truncation
engines: Sage: sage.rings.asymptotic.asymptotic_ring AsymptoticExpansion.{exp, log, rpow, sqrt, factorial} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic)
formal: new
needs: asymptotic-expansions.asymptotic-ring power-series-rings.composition
test: (1+1/n)^n = e(1 − 1/(2n) + O(1/n²)); not: exp(n+O(1)) = e^n(1+O(1/n)).
from: cap:asymptotic.growth

### asymptotic-expansions.standard-expansions
kind: method
statement: Known expansions: Stirling for n! and log n!, harmonic numbers, binomial(kn,n), with as many terms as requested and explicit bounds where available.
as-functor: Points of the asymptotic ring; evaluation gives comparison with exact values.
why: expansions are divergent in general: for fixed n more terms do not improve without limit
origin: native
compute: Euler–Maclaurin summation with Bernoulli numbers
engines: Sage: sage.rings.asymptotic.asymptotic_expansion_generators AsymptoticExpansionGenerators.{Stirling, log_Stirling, HarmonicNumber, Binomial_kn_over_n} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic), sage.rings.asymptotic.asymptotic_ring AsymptoticExpansion.{compare_with_values, plot_comparison}
formal: mathlib Stirling.factorial_isEquivalent_stirling, Stirling.le_factorial_stirling, Real.tendsto_harmonic_sub_log (leading terms) ; new for further terms and binomial(kn,n)
needs: asymptotic-expansions.asymptotic-ring combinatorial-numbers.counting-numbers
test: H_n = log n + γ + 1/(2n) + O(1/n²); not: Stirling's series converges for n = 10.
from: cap:asymptotic.growth

### asymptotic-expansions.singularity-analysis
kind: theorem
statement: Transfer from the expansion of a generating function f at its dominant singularities to the growth of [z^n]f: for f analytic in a Δ-domain at ζ, f ~ C(1−z/ζ)^{−α}(log)^β gives [z^n]f ~ C ζ^{−n} n^{α−1}/Γ(α)·(log n)^β for α ∉ {0,−1,…}; sums over several singularities; O-terms transfer.
as-functor: Linear map from singular expansions to asymptotic expansions of coefficients, compatible with error orders.
why: Δ-analyticity at each of finitely many dominant singularities
origin: native
compute: coefficient formula for (1−z)^{−α}log^β
engines: Sage: sage.rings.asymptotic.asymptotic_expansion_generators AsymptoticExpansionGenerators.SingularityAnalysis (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic), sage.rings.asymptotic.asymptotic_ring AsymptoticRing.coefficients_of_generating_function
formal: new
needs: asymptotic-expansions.asymptotic-ring special-functions.gamma-function
test: the Catalan numbers are ~ 4^n/(√π n^{3/2}); not: the transfer theorem holds for every function analytic only inside its disc of convergence.
from: cap:asymptotic.growth

### asymptotic-expansions.implicit-functions
kind: method
statement: Expansion of y(z) defined by y = zφ(y) near its square-root singularity ρ = τ/φ(τ), φ(τ) = τφ'(τ); periodic case with d singularities; saddle point expansion for coefficients of entire functions as companion method.
as-functor: Lagrange inversion on germs; the period d is the gcd of the support differences of φ.
why: φ with nonnegative coefficients, φ(0) ≠ 0, not affine, with a positive solution τ inside its disc of convergence
origin: native
compute: Newton iteration on Puiseux expansion
engines: Sage: sage.rings.asymptotic.asymptotic_expansion_generators AsymptoticExpansionGenerators.{ImplicitExpansion, ImplicitExpansionPeriodicPart, InverseFunctionAnalysis} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/asymptotic)
formal: new
needs: asymptotic-expansions.singularity-analysis puiseux-series.newton-puiseux
test: φ(u) = 1+u² has period 2 and τ = 1, ρ = 1/2; not: y = z(1+y) has a square-root singularity.
from: cap:asymptotic.growth; Sage names of the same operation: rings.asymptotic.asymptotic_expansion_generators *

### asymptotic-expansions.integral-asymptotics
kind: method
statement: Watson's lemma, Laplace's method ∫e^{−nφ} ~ e^{−nφ(x_0)}√(2π/(nφ''(x_0))), stationary phase, steepest descent, Mellin analysis of harmonic sums.
as-functor: Local contribution of critical points; additive over a partition of unity.
why: unique nondegenerate interior minimum for the displayed formula; other cases have other exponents
origin: native
compute: expansion of the integrand at the critical point
engines: none
formal: new
needs: asymptotic-expansions.asymptotic-ring integral-transforms.mellin
test: Laplace's method applied to n! = ∫ t^n e^{−t}dt gives Stirling's formula; not: the displayed formula holds for a minimum at an end point.
from: none
