# gcd-domains: GCD domains
objects: integral domains in which any two elements have a greatest common divisor (existence, up to units)
morphisms: all morphisms of commutative rings; those preserving gcds are named in gcd-domains.gcd-preserving
kind: existence
paired-with: normalized-gcd-domains; functor normalized-gcd-domains.forget-choice
equality: isomorphism of rings; a gcd is an element of R/R^×
forgets-to: gcd-domains.to-integral-domains
parallel-routes: gcd as an element of R/R^× and as a smallest principal ideal containing (a,b): identity through R/R^×≅principal ideals.

### gcd-domains.gcd
kind: universal
statement: g=gcd(a,b): g|a, g|b and every common divisor divides g; the meet in (R/R^×,|). Unique up to units; gcd(0,0)=0; gcd(a,0)~a.
as-functor: Meet R/R^××R/R^×→R/R^×; for a family of any finite size by iteration.
why: ℤ[√−3]: 4 and 2(1+√−3) have no gcd. Finite families; infinite ones when principal ideals satisfy the ascending condition
origin: native
compute: ℤ Euclid, Lehmer, half-gcd; k[x] Euclid; multivariate: subresultants, modular (Brown), Zippel, EZ-GCD
engines: Sage: gcd (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; AbstractAlgebra: gcd (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl) ; GAP: Gcd (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: gcd (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: gcd (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; PARI: gcd (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: gcd (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib GCDMonoid, GCDMonoid.gcd_dvd_left, GCDMonoid.gcd_dvd_right, GCDMonoid.dvd_gcd, gcd_zero_right'
needs: integral-domains.associates-and-divisibility-order
test: gcd(x²−1,x²−3x+2)=x−1 in ℚ[x]; not: gcd(a,b) always equals ra+sb (gcd(x,y)=1 in ℚ[x,y]).
from: cat:gcd_domains:GcdDomains m:rings:gcd op:principal_ideal_domains:PrincipalIdealDomains.ParentMethods.gcd

### gcd-domains.lcm
kind: universal
statement: lcm(a,b)=ab/gcd(a,b) for nonzero a,b, the join in (R/R^×,|); (lcm(a,b))=(a)∩(b). lcm exists for all pairs iff gcd does.
as-functor: Join; gcd and lcm distribute over each other: R/R^×∖{0} is the positive cone of a lattice-ordered group.
why: gcd(ac,bc)=c·gcd(a,b) needs the GCD hypothesis for all pairs
origin: derived gcd-domains.gcd
compute: one gcd, one exact division
engines: Sage: lcm (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: lcm (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; GAP: Lcm (https://docs.gap-system.org/doc/ref/chap0.html) ; Macaulay2: lcm (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; PARI: lcm (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: lcm (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib lcm_dvd, dvd_lcm_left, dvd_lcm_right, GCDMonoid.gcd_mul_lcm ; new for the ideal form (a)∩(b) and for existence of gcds from lcms
needs: gcd-domains.gcd 047.intersection
test: lcm(4,6)=12; not: gcd(a,b,c)·lcm(a,b,c)~abc for three elements (2,2,2).
from: cat:gcd_domains:GcdDomains m:rings:lcm

### gcd-domains.to-integral-domains
kind: functor
statement: Full inclusion; every GCD domain is integrally closed, irreducible=prime, and the intersection of two principal ideals is principal.
as-functor: Closed under localisation and R↦R[S]; not under quotients or subrings.
why: integrally closed is necessary, not sufficient: ℤ[√−5]
origin: native
compute: nothing to compute
engines: none
formal: mathlib GCDMonoid.toIsIntegrallyClosed
needs: gcd-domains.gcd integral-domains.is-integrally-closed integral-domains.irreducible-element
test: The ring of all algebraic integers is a GCD domain without irreducibles; not: every GCD domain is a UFD.
from: op:gcd_domains:GcdDomains.super_categories op:gcd_domains:GcdDomains.additional_structure

### gcd-domains.coprimality
kind: decision
statement: a,b are relatively prime if gcd(a,b)~1, comaximal if (a,b)=R. Comaximal ⇒ relatively prime. If a|bc and gcd(a,b)~1 then a|c.
as-functor: The two relations agree on Bézout domains.
why: x,y∈k[x,y] are relatively prime, not comaximal
origin: native
compute: gcd
engines: Hecke: is_coprime (https://github.com/thofma/Hecke.jl/blob/master/src/AssociativeAlgebraOrders/Ideals.jl) ; PARI: gcd (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib IsRelPrime ; IsCoprime
needs: gcd-domains.gcd 047.coprime-and-crt
test: 2,x∈ℤ[x] are relatively prime; not: (2,x)=ℤ[x].
from: Mathlib Algebra/GroupWithZero/Associated ; survey 4.2

### gcd-domains.content
kind: map
statement: For f=Σa_αx^α∈R[S], cont(f)=gcd(a_α)∈R/R^×; f=cont(f)·pp(f) with pp(f) primitive. Gauss: cont(fg)=cont(f)cont(g).
as-functor: Monoid morphism (R[S]∖0)→(R/R^×)∖0; its extension to Frac(R)[S] takes values in Frac(R)^×/R^×.
why: GCD: for R=ℤ[√−3] multiplicativity fails for content ideals
origin: native
compute: gcds of coefficients
engines: Sage: content (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx), is_primitive (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: content (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/MPoly.jl), primitive_part (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/MPolyFactor.jl) ; Singular: content (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; PARI: content (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: primitive (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib Polynomial.content ; Polynomial.content_mul ; Polynomial.IsPrimitive
needs: gcd-domains.gcd 022.polynomial-ring
test: cont(6x²+9)=3; over ℚ, cont(x/2+1/3)=1/6; not: cont(f+g)=cont(f)+cont(g).
from: m:rings:content m:rings:content_ideal m:rings:is_primitive op:principal_ideal_domains:PrincipalIdealDomains.ParentMethods.content

### gcd-domains.gcd-of-polynomials
kind: theorem
statement: R GCD domain ⇒ R[S] GCD domain for any S. For primitive f,g∈R[x], gcd in R[x] is the primitive part of the gcd in Frac(R)[x]; f irreducible of positive degree in R[x] iff primitive and irreducible in Frac(R)[x].
as-functor: Endofunctor R↦R[S] of GCD domains.
why: GCD hypothesis; each element uses finitely many variables, so S may be infinite
origin: native
compute: pseudo-remainder sequences over R
engines: AbstractAlgebra: gcd (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl) ; Sage: gcd (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; SymPy: gcd (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib Polynomial.IsPrimitive.Int.irreducible_iff_irreducible_map_cast
needs: gcd-domains.content 023.fraction-field
test: gcd(2x+2,x²−1)=x+1 in ℤ[x]; not: gcd(2x,2)=1 in ℤ[x] as it is in ℚ[x].
from: api:001-A56 leaf:001-r56 cat:gcd_domains:GcdDomains cap:polynomials.extended-gcd

### gcd-domains.gcd-preserving
kind: decision
statement: φ:R→S preserves gcds if φ(gcd(a,b))~gcd(φa,φb) for all a,b. True for localisations, R→R[S], flat morphisms.
as-functor: A wide subcategory of GCD domains.
why: k[x,y]→k[t], x,y↦t: gcd(x,y)=1, images have gcd t
origin: native
compute: checked on given pairs only
engines: none
formal: new
needs: gcd-domains.gcd 022.localization
test: ℤ→ℤ[i] preserves gcds; not: every quotient map does.
from: Bourbaki, Algebra VII §1

### gcd-domains.fraction-normal-form
kind: constructor
statement: Each x∈Frac(R) is a/b with a,b relatively prime; (a,b) is unique up to a common unit. gcd and lcm extend to Frac(R)^× by gcd(a/b,c/d)=gcd(ad,bc)/(bd).
as-functor: Frac(R)^×/R^× is a lattice-ordered group with positive cone (R∖0)/R^×.
why: GCD: in ℤ[√−3], 2/(1+√−3)=(1−√−3)/2 has two inequivalent irredundant forms
origin: derived 023.fraction-field gcd-domains.gcd
compute: one gcd per operation
engines: Sage: numerator, denominator (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/localization.py), gcd, lcm, xgcd (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/quotient_fields.py) ; AbstractAlgebra: numerator (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/FunctionField.jl), denominator (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl) ; PARI: numerator, denominator (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: fraction (https://github.com/sympy/sympy/blob/master/sympy/simplify/radsimp.py) ; GAP: NumeratorRat, DenominatorRat (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsFractionRing.num ; IsFractionRing.den
needs: 023.fraction-field gcd-domains.gcd gcd-domains.coprimality
test: 6/4=3/2 and gcd(1/2,1/3)=1/6; not: numerator(x+y)=numerator(x)+numerator(y).
from: op:quotient_fields:QuotientFields.ElementMethods.numerator op:quotient_fields:QuotientFields.ElementMethods.denominator op:quotient_fields:QuotientFields.ElementMethods.gcd op:quotient_fields:QuotientFields.ElementMethods.lcm op:quotient_fields:QuotientFields.ElementMethods.xgcd m:rings:numerator m:rings:denominator cap:rationals.arithmetic
