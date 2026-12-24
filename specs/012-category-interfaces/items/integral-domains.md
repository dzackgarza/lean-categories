# integral-domains: Integral domains
objects: commutative rings R≠0 with ab=0 ⇒ a=0 or b=0
morphisms: all morphisms of commutative rings for the full subcategory; the wide subcategory with injective morphisms is used for 023.fraction-field
kind: existence
paired-with: both-none
equality: isomorphism of commutative rings
forgets-to: integral-domains.to-commutative-rings
parallel-routes: (R∖0,·) to cancellative commutative monoids and (R,+) to abelian groups: two functors, no 2-cell.

### integral-domains.is-integral-domain
kind: decision
statement: R≠0 commutative without zero-divisors; iff (0) is prime; iff R embeds in a field. For R=A/I: iff I is prime.
as-functor: Closed under subrings, filtered colimits, R↦R[S] and R↦R[[S]]; not under products, quotients or tensor products.
why: tensor: ℂ⊗_ℝℂ≅ℂ×ℂ
origin: native
compute: primality of ideals in polynomial rings; finite rings: search
engines: Sage: is_integral_domain (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ring_base.pyx) ; AbstractAlgebra: is_domain_type (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Rings.jl) ; GAP: IsIntegralRing (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsDomain, Ideal.isPrime_bot, IsDomain.of_bot_isPrime, Ideal.Quotient.isDomain_iff_prime (for A/I)
needs: 020.is-domain 022.to-rings 047.is-prime
test: ℤ[x]/(x²+1) is a domain; not: ℤ[x]/(x²−1) is.
from: cat:integral_domains:IntegralDomains m:rings:IntegralDomain m:rings:is_integral_domain op:rings:Rings.ParentMethods.is_integral_domain op:integral_domains:IntegralDomains.ParentMethods.is_integral_domain m:rings:PolynomialRing_integral_domain m:rings:PolynomialQuotientRing_domain

### integral-domains.to-commutative-rings
kind: functor
statement: Full inclusion into CommRings, not reflective: a reflection of ℤ/6 would need a domain with maps from it onto F2 and F3.
as-functor: Preserves filtered colimits, equalizers; not products.
why: char: a ring map from a domain-valued reflection forces 2=0 or 3=0
origin: native
compute: nothing to compute
engines: none
formal: lean-categories LeanCategories.Algebra.DomainCat (full subcategory of commutative rings, with its inclusion) ; new for the proof that it is not reflective
needs: integral-domains.is-integral-domain
test: ℤ→ℤ/2 is a morphism between domains and not injective; not: ℤ×ℤ is the product in domains.
from: op:integral_domains:IntegralDomains.ParentMethods.is_integral_domain ; survey 4.2

### integral-domains.nonzero-monoid
kind: functor
statement: R∖{0} is a cancellative commutative monoid; ab=ac, a≠0 ⇒ b=c. Its quotient by R^× is the reduced divisibility monoid; its group of fractions is Frac(R)^×.
as-functor: Functor on injective morphisms to cancellative commutative monoids.
why: injective morphisms: ℤ→F_p sends p to 0
origin: derived 022.multiplicative-commutative-monoid
compute: exact division a/b when b|a
engines: AbstractAlgebra: divexact (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Matrix.jl) ; Sage: divides (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py)
formal: mathlib nonZeroDivisors ; Associated
needs: integral-domains.is-integral-domain 022.divides
test: 6x=6y⇒x=y in ℤ; not: 2x=2y⇒x=y in ℤ/4.
from: Mathlib Algebra/GroupWithZero/Associated

### integral-domains.associates-and-divisibility-order
kind: constructor
statement: a~b iff (a)=(b) iff a=ub, u∈R^×. Associates R/R^× with | form a partially ordered commutative monoid, anti-isomorphic to the set of principal ideals.
as-functor: Functor on all morphisms of integral domains (all morphisms of commutative rings when | is only a preorder) to preordered commutative monoids; ordered on domains.
why: domain: in general commutative rings (a)=(b) does not imply a=ub, e.g. in k[x,y,z]/(x(1−yz)): x and xy
origin: native
compute: exact division both ways
engines: AbstractAlgebra: is_associated (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Rings.jl) ; GAP: IsAssociated, StandardAssociate (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Associates, Associated, Ideal.span_singleton_eq_span_singleton, Ideal.associatesMulEquivIsPrincipal (the isomorphism of monoids with the principal ideals)
needs: integral-domains.nonzero-monoid 022.divides 008.poset
test: In ℤ[i], 1+i~1−i; not: 2~3 in ℤ.
from: Mathlib Algebra/GroupWithZero/Associated ; GAP StandardAssociate

### integral-domains.irreducible-element
kind: decision
statement: a≠0, not a unit, and a=bc ⇒ b or c is a unit. Primes are irreducible; the converse holds in GCD domains.
as-functor: Invariant under associates; not preserved by injective morphisms.
why: ℤ[√−5]: 3 is irreducible, 3|(2+√−5)(2−√−5)=9, and 3 is not prime
origin: native
compute: ℤ, k[S] by factorisation; orders by norm equations
engines: Sage: is_irreducible (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx), irreducible_element (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_ring.py) ; AbstractAlgebra: is_irreducible (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; GAP: IsIrreducibleRingElement (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: polisirreducible (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: is_irreducible (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py)
formal: mathlib Irreducible, Prime.irreducible, Irreducible.prime (converse, for decomposition monoids, so for GCD domains)
needs: integral-domains.nonzero-monoid 022.prime-element
test: x²+1 is irreducible in ℝ[x]; not: 2 is irreducible in ℤ[i].
from: api:001-A55 leaf:001-r55 Mathlib Algebra/Group/Irreducible/Defs

### integral-domains.is-integrally-closed
kind: decision
statement: R is integrally closed (normal) if every x∈Frac(R) that is a root of a monic polynomial over R lies in R. Local property: iff R_m is for all maximal m. Closed under intersections in a field and under R↦R[S].
as-functor: The integral closure R̄ in Frac(R) is a functor on injective morphisms of domains; R→R̄.
why: injective morphisms: for R→R/p the integral closure of R has in general several primes over p and no induced map to the integral closure of R/p
origin: derived 022.integral-closure-in 023.fraction-field
compute: compare R with its integral closure, by Grauert–Remmert or Round 2/4
engines: Sage: is_integrally_closed (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/order.py) ; Oscar: is_normal, normalization (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Methods.jl) ; Macaulay2: isNormal, integralClosure (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: normal (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib IsIntegrallyClosed, isIntegrallyClosed_iff, IsIntegrallyClosed.of_localization_maximal, isIntegrallyClosed_of_isLocalization (the converse), IsIntegrallyClosed.iInf (intersections), instIsIntegrallyClosedPolynomialOfIsDomain (one variable) ; new for several variables
needs: 023.fraction-field 022.integral-closure-in
test: ℤ[√−5] is integrally closed; ℤ[√5] is not, (1+√5)/2 is a root of x²−x−1; not: k[t²,t³] is integrally closed.
from: op:rings:Rings.ParentMethods.is_integrally_closed ; Mathlib RingTheory/IntegralClosure/IntegrallyClosed

### integral-domains.localised-units-normal-form
kind: constructor
statement: For a domain R and nonzero f_1..f_k, R[1/f_1,…,1/f_k]⊆Frac(R) is unchanged when a list is replaced by the non-unit prime (or pairwise coprime) factors of its members; its elements are a/Πf_i^{e_i}.
as-functor: Localisation at the saturated monoid generated by the f_i; the monoid determines the subring of Frac(R).
why: domain, so that elements are fractions; factorisation for the prime list, gcds for the coprime list
origin: derived 022.localization
compute: remove units and repeated factors from the list
engines: Sage: normalize_extra_units, LocalizationElement (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/localization.py)
formal: mathlib IsLocalization.Away
needs: 022.localization 023.fraction-field
test: ℤ[1/12]=ℤ[1/2,1/3]; not: ℤ[1/4]≠ℤ[1/2].
from: m:rings:normalize_extra_units m:rings:LocalizationElement

### integral-domains.polynomial-domain-units
kind: theorem
statement: For a domain R: deg(fg)=deg f+deg g, R[S] is a domain, R[S]^×=R^×.
as-functor: R↦R[S] is an endofunctor of domains and preserves unit groups.
why: domain: (1+2x)²=1 in (ℤ/4)[x]
origin: native
compute: nothing to compute
engines: none
formal: mathlib Polynomial.natDegree_mul, Polynomial.isUnit_iff (one variable), MvPolynomial.totalDegree_mul_of_isDomain, MvPolynomial.instIsDomainOfIsCancelAdd, MvPolynomial.isUnit_iff_eq_C_of_isReduced (any set S)
needs: integral-domains.is-integral-domain 022.polynomial-ring 020.units
test: Units of ℤ[x] are ±1; not: 1+2x is a unit in ℤ[x].
from: m:rings:PolynomialRing_integral_domain

### integral-domains.fractional-ideal
kind: constructor
statement: For an integral domain R with fraction field K: R-submodules J⊆K with dJ⊆R for some d≠0. Sum, intersection, product JJ' and quotient (J:J')={x∈K: xJ'⊆J} for J'≠0 are fractional. J is invertible iff J·(R:J)=R; invertible ones are finitely generated and form an abelian group.
as-functor: on injective ring maps R→S: J↦JS, compatible with sums and products.
why: common denominator d: K itself is a submodule and K·K=K has no inverse unless R=K (truth). J'≠0: (J:0)=K (truth).
origin: native
compute: finitely generated J over a domain with computable ideals: d·J is an ideal, and all operations reduce to 047.product, 047.intersection and 047.colon.
engines: Sage: fractional_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ring.pyx) ; Oscar: fractional_ideal (https://github.com/oscar-system/Oscar.jl)
formal: mathlib FractionalIdeal, FractionalIdeal.fg_of_isUnit (the invertible ones are the units of this monoid)
needs: 023.fraction-field 047.product 047.colon 028.submodule
test: ½ℤ·2ℤ=ℤ. not: (2,1+√−3) in ℤ[√−3] is invertible.
from: ; Mathlib RingTheory/FractionalIdeal

### integral-domains.invertible-ideal-projective
kind: theorem
statement: For a nonzero fractional ideal J of an integral domain R: J is invertible iff J is projective as an R-module; then J is finitely generated of constant rank 1. J↦[J] is a surjective homomorphism from the group of invertible fractional ideals to Pic(R), and its kernel is the group of principal fractional ideals.
as-functor: natural for injective homomorphisms R→R' of integral domains by J↦JR'.
why: integral domain: J lies in the fraction field; for a general ring the total ring of fractions is used and a projective ideal need not have rank 1.
origin: derived integral-domains.fractional-ideal 022.picard-group 025.is-projective
compute: decide J(R:J)=R by ideal arithmetic
engines: none
formal: mathlib Submodule.projective_of_isUnit (invertible implies projective) ; new for the converse and the class map
needs: integral-domains.fractional-ideal 022.picard-group 025.is-projective
test: (2,1+√−5) in ℤ[√−5] is projective and not free. not: (x,y) in ℚ[x,y] is projective.
from: ; lean-categories #102
