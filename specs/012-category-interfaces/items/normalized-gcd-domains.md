# normalized-gcd-domains: GCD domains with a chosen unit-normal form
objects: (R,ν): R a GCD domain with ν:R→R, ν(a)=u(a)a, u(a)∈R^×, ν constant on associate classes, ν(ab)=ν(a)ν(b), ν(1)=1, ν(0)=0
morphisms: ring morphisms φ with φ∘ν=ν∘φ on nonzero elements with nonzero image
kind: chosen
paired-with: gcd-domains; functor normalized-gcd-domains.forget-choice
equality: same ring and same ν; ν is a monoid section of R∖0→(R∖0)/R^×
forgets-to: normalized-gcd-domains.forget-choice
parallel-routes: ν-normal gcd to R/R^× agrees with gcd-domains.gcd: identity cell.

### normalized-gcd-domains.normal-form
kind: constructor
statement: ν picks one element of each associate class: |n| for ℤ, the monic multiple for K[x], 1 on K^×, the multiple with leading coefficient 1 for K[S] with a monomial order.
as-functor: Multiplicative section of R∖0→(R∖0)/R^×; exists for UFDs by choosing one prime from each class.
why: multiplicative: choosing representatives arbitrarily breaks ν(ab)=ν(a)ν(b); no natural choice on all UFDs since ring automorphisms move it (ℤ[i])
origin: native
compute: a unit u(a) for each a
engines: Sage: canonical_associate (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx), monic (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: canonical_unit (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Rings.jl) ; GAP: StandardAssociate (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib NormalizationMonoid, normalize, Int.strongNormalizationMonoid, Polynomial.instNormalizationMonoid ; new for normal forms by a monomial order
needs: integral-domains.associates-and-divisibility-order
test: ν(−6)=6 and ν(2x+4)=x+2 in ℚ[x]; not: conjugation of ℤ[i] preserves a chosen ν.
from: m:rings:canonical_associate m:rings:monic

### normalized-gcd-domains.forget-choice
kind: functor
statement: (R,ν)↦R; every UFD is in the image; not full.
as-functor: Faithful functor; fibre over R: the multiplicative sections ν, a torsor under Hom((R∖0)/R^×,R^×).
why: not full: complex conjugation of ℤ[i]
origin: native
compute: nothing to compute
engines: none
formal: mathlib NormalizedGCDMonoid, GCDMonoid, UniqueFactorizationMonoid.toNormalizedGCDMonoid (every unique factorization domain, from a normalization) ; new for the functor and for the failure of fullness
needs: normalized-gcd-domains.normal-form gcd-domains.gcd
test: ℤ has the sections n↦|n| and those with signs (±) chosen on each prime; not: the fibre over ℤ is a point.
from: Mathlib Algebra/GCDMonoid/Basic

### normalized-gcd-domains.gcd-map
kind: map
statement: gcd_ν(a,b)=ν(g)∈R, a function on elements: commutative, associative, idempotent on normal elements, with neutral element 0; gcd(ca,cb)=ν(c)gcd(a,b). The same for finite multisets.
as-functor: Commutative idempotent monoid on ν(R).
why: none
origin: derived normalized-gcd-domains.normal-form gcd-domains.gcd
compute: gcd followed by ν
engines: Sage: gcd (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; AbstractAlgebra: gcd (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl) ; SymPy: gcd_list (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py) ; GAP: Gcd (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib NormalizedGCDMonoid, normalize_gcd, gcd_comm, gcd_assoc, gcd_same, gcd_zero_left, gcd_mul_left, Finset.gcd, Multiset.gcd
needs: normalized-gcd-domains.normal-form gcd-domains.gcd gcd-domains.lcm
test: gcd(−4,6)=2; not: gcd(a,b)=gcd(b,a) for the unnormalised output of a remainder sequence.
from: api:001-A37 leaf:001-r37 cap:euclidean.gcd m:rings:gcd m:rings:lcm

### normalized-gcd-domains.gcd-free-basis
kind: constructor
statement: R with ascending chain condition on principal ideals (then a UFD), or ACC on the divisors of Πa_i; for nonzero a_1..a_n: pairwise relatively prime non-units b_1..b_k (normalised) such that each a_i is a unit times a product of powers of the b_j, and the b_j lie in the monoid generated from the a_i by gcd and exact division. The coarsest such set is unique.
as-functor: Refinement of factorisation: any prime factorisation refines it.
why: ACC: in a valuation ring with value group ℝ the elements of values 1 and √2 have no gcd-free basis (gcd and division never stop); a_i nonzero
origin: native
compute: repeated gcds, no factorisation
engines: Sage: gcd_free_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/euclidean_domains.py) ; AbstractAlgebra: coprime_base (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/coprime_base.jl)
formal: new
needs: normalized-gcd-domains.gcd-map
test: {12,18} gives {2,3} and {4,8} gives {2}; not: a gcd-free basis consists of prime elements ({6} is the basis for the list 6).
from: op:euclidean_domains:EuclideanDomains.ParentMethods.gcd_free_basis m:rings:canonical_associate

### normalized-gcd-domains.fraction-canonical-form
kind: constructor
statement: Each x∈Frac(R) is a/b uniquely with gcd(a,b)=1 and ν(b)=b; 0=0/1. Equality of fractions is equality of pairs.
as-functor: Section Frac(R)→R×R of (a,b)↦a/b.
why: ν for uniqueness: 1/2=(−1)/(−2)
origin: derived gcd-domains.fraction-normal-form
compute: gcd and one unit
engines: Sage: numerator, denominator (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/localization.py) ; AbstractAlgebra: numerator (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/FunctionField.jl) ; PARI: numerator (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Rat ; IsFractionRing.num ; new (normal form with ν)
needs: gcd-domains.fraction-normal-form normalized-gcd-domains.normal-form
test: 6/(−4)=−3/2 with denominator 2; not: denominator(xy)=denominator(x)denominator(y).
from: cap:rationals.arithmetic op:quotient_fields:QuotientFields.ElementMethods.numerator op:quotient_fields:QuotientFields.ElementMethods.denominator m:rings:RationalField
