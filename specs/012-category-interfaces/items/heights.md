# heights: Heights
objects: Fields K with a proper adelic structure (number fields, function fields) and points of P^n(K), or elements of K as points of P^1; h: P^n(K̄) → R.
morphisms: Field extensions K → L of finite degree (absolute height invariant), morphisms of projective varieties change heights by functorial formulas.
kind: existence
paired-with: the choice of a metric or coordinates changes h by a bounded function
equality: Equality of real numbers; heights up to O(1) are weaker.
forgets-to: none
parallel-routes: canonical heights of dynamical systems and elliptic curves

### heights.weil-height
kind: method
statement: For x ∈ P^n(K), K a number field, n_v = [K_v:Q_v]: multiplicative H(x) = Π_v max|x_i|_v^{n_v/[K:Q]}, logarithmic h = log H; for a rational p/q in lowest terms H = max(|p|,|q|); global height of vectors, local contributions, non-archimedean and archimedean parts.
as-functor: Invariant under finite extensions, PGL_{n+1}-invariant up to O(1), h(φ(P)) = d·h(P) + O(1) for degree d morphisms.
why: the product formula makes H well defined; finitely many places contribute
origin: native
compute: factor denominators; interval logs
engines: Sage: sage.rings.rational Rational.{global_height, global_height_arch, global_height_non_arch, local_height, local_height_arch, height} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib NumberField.absMulHeight₁, NumberField.absLogHeight₁ (the absolute heights of an algebraic number, normalization of the item), Projectivization.mulHeight, Projectivization.logHeight, Height.mulHeight (relative heights over K, equal to H^{[K:ℚ]}), Rat.mulHeight₁_eq_max ; new for the absolute height on P^n and h(φ(P)) = d·h(P)+O(1) as one statement
needs: 023.fraction-field
test: H(3/4) = 4; not: h(x+y) ≤ h(x)+h(y) without a constant log 2.
from: cap:heights.rational-heights

### heights.northcott
kind: theorem
statement: For fixed B and d there are finitely many points of P^n(Q̄) with height at most B and degree at most d; enumeration of rational points of bounded height.
as-functor: Statement about subsets; stable under finite maps.
why: bounded degree is required: roots of unity have height 0 in unbounded degree
origin: native
compute: enumerate coordinates in a box with gcd 1
engines: Sage: sage.schemes.projective.projective_rational_point enum_projective_rational_field (https://github.com/sagemath/sage/tree/10.9/src/sage/schemes/projective)
formal: mathlib Northcott, NumberField.finite_setOfPred_mulHeight₁_le (elements of one number field), Polynomial.finite_mahlerMeasure_le (integer polynomials of bounded degree and Mahler measure) ; new for bounded degree over ℚ̄ and for P^n
needs: heights.weil-height
test: exactly 4 points of P^1(Q) have H = 1; not: finitely many algebraic numbers have height at most 1.
from: cap:schemes.projective-schemes
