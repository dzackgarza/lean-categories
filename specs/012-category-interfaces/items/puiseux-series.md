# puiseux-series: Puiseux series
objects: The rings R{{x}} = ∪_{e≥1} R((x^{1/e})) for R a commutative ring; elements are Laurent series in x^{1/e} with one common denominator e.
morphisms: Maps induced by ring maps R → S, by the automorphisms x^{1/e} ↦ ζ_{e}x^{1/e} for compatible roots of unity, and substitutions x ↦ x^{r} with r > 0 rational.
kind: existence
paired-with: the compatible system of roots x^{1/e} is chosen data
equality: Equality of coefficients in a common ramification; with finite precision equality is only known to that precision.
forgets-to: 035.forget-to-commutative-rings
parallel-routes: none (inside the Hahn series with exponents in ℚ these are the series with exponents in (1/e)ℤ for some e)

### puiseux-series.ring
kind: constructor
statement: Filtered colimit of Laurent series rings over e ordered by divisibility; elements as pairs (Laurent series f, e) with x^{1/e} substituted; field when R is a field; conversion to Laurent or power series when exponents allow, base extension.
as-functor: Colimit functor from commutative rings to commutative rings.
why: the common denominator distinguishes it from Hahn series, where supports are arbitrary well-ordered sets
origin: native
compute: Laurent arithmetic after passing to the lcm of ramification indices
engines: Sage: sage.rings.puiseux_series_ring PuiseuxSeriesRing (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.puiseux_series_ring_element PuiseuxSeries, sage.rings.puiseux_series_ring PuiseuxSeriesRing.{laurent_series_ring, fraction_field, base_extend, residue_field}, sage.rings.puiseux_series_ring_element PuiseuxSeries.{laurent_part, laurent_series, power_series}
formal: mathlib HahnSeries (series with exponents in ℚ, a larger ring), HahnSeries.embDomain (change of exponents) ; new union over e of Laurent series in x^{1/e}
needs: power-series-rings.laurent-and-puiseux
test: x^{1/2}·x^{1/3} = x^{5/6}; not: Σ_{n≥1} x^{1−1/n} is a Puiseux series.
from: cap:power-series.formal-and-lazy; Sage names of the same operation: rings.puiseux_series_ring * rings.puiseux_series_ring_element *

### puiseux-series.coefficients-and-ramification
kind: method
statement: Coefficient of x^{q} for rational q, exponents, ramification index as least common e, truncation and precision O(x^q), valuation v: K{{x}}^× → Q, leading term, degree.
as-functor: Valuation is a homomorphism for R a field K (or a domain, on nonzero elements); coefficient maps are R-linear.
why: valuation as a homomorphism needs R a domain
origin: native
compute: read from the Laurent part
engines: Sage: sage.rings.puiseux_series_ring_element PuiseuxSeries.{valuation, ramification_index, exponents, coefficients, truncate, add_bigoh, degree, list, precision_relative, common_prec} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib HahnSeries.coeff, HahnSeries.order, HahnSeries.leadingCoeff, HahnSeries.truncLT, HahnSeries.addVal (all for Hahn series) ; new the ramification index
needs: puiseux-series.ring
test: v(x^{1/2}+x) = 1/2; not: the field with this valuation is complete.
from: cap:power-series.formal-and-lazy

### puiseux-series.inverse-and-powers
kind: method
statement: Multiplicative inverse when the leading coefficient is a unit, rational powers for leading coefficient having a root and n invertible, shift by x^q.
as-functor: Units map to the value group.
why: n invertible: over 𝔽_2, 1+x has no square root; leading coefficient a unit: 2+x over ℤ
origin: native
compute: Newton iteration on the Laurent part
engines: Sage: sage.rings.puiseux_series_ring_element PuiseuxSeries.{inverse, shift, is_unit} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib HahnSeries.instField
needs: puiseux-series.ring power-series-rings.inverse-of-series
test: (1+x)^{1/2} exists over Q; not: every element with a unit coefficient is invertible over a general ring.
from: cap:power-series.formal-and-lazy

### puiseux-series.algebraic-closure
kind: theorem
statement: For K algebraically closed of characteristic 0 the field K{{x}} is an algebraic closure of K((x)) with absolute Galois group Ẑ acting by roots of unity; in characteristic p it is not algebraically closed.
as-functor: Natural in K for embeddings of such fields.
why: characteristic 0: y^p − y = x^{−1} has no Puiseux root in characteristic p
origin: native
compute: none beyond Newton's algorithm for each polynomial
engines: none
formal: new
needs: puiseux-series.ring 023.fraction-field
test: y² = x³ has roots ±x^{3/2}; not: K{{x}} is algebraically closed for K = R.
from: none

### puiseux-series.newton-puiseux
kind: method
statement: All roots in K̄{{x}} of a nonzero polynomial f ∈ K((x))[y], char K = 0: Newton polygon slopes give valuations, edge polynomials give leading coefficients, recursion; branches of a plane curve with conjugate classes; rational Puiseux expansions (Duval).
as-functor: Natural for K-embeddings; multiset of roots.
why: characteristic 0: y^p − y = x^{−1}; for f squarefree finitely many steps separate the roots, after which the expansion is regular; else pass to the squarefree part
origin: native
compute: Newton polygon with field extension
engines: Oscar: puiseux_expansion (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Rings/puiseux_wrapper.jl)
formal: lean-categories LeanCategories/Algebra/NewtonPolygonData.lean (Newton polygon of a polynomial as a lower convex envelope) ; new the slopes and the expansion of the roots
needs: puiseux-series.algebraic-closure
test: y² − x²(1+x) has two unramified branches at 0; not: each edge of length ℓ gives ramification index ℓ.
from: none
