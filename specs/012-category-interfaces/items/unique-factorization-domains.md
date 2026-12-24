# unique-factorization-domains: Unique factorisation domains
objects: integral domains in which every nonzero non-unit is a product of irreducibles, uniquely up to order and units
morphisms: all morphisms of commutative rings
kind: existence
paired-with: a choice of one prime from each associate class is a normal form (normalized-gcd-domains)
equality: isomorphism of rings; a factorisation is an element of the free commutative monoid on prime classes
forgets-to: unique-factorization-domains.to-gcd-domains
parallel-routes: (R∖0)/R^× and the free commutative monoid on prime classes: isomorphism unique-factorization-domains.factorisation, natural for ring isomorphisms.

### unique-factorization-domains.is-ufd
kind: decision
statement: Equivalent: every nonzero non-unit is a product of prime elements; irreducibles are prime and principal ideals satisfy the ascending chain condition; every nonzero prime ideal contains a prime element (Kaplansky). Noetherian: iff height-one primes are principal, iff integrally closed with divisor class group 0.
as-functor: Closed under localisation, R↦R[S] for any set S; not under R↦R[[x]], quotients or subrings.
why: ℤ[√−5]: 6=2·3=(1+√−5)(1−√−5); the ring of algebraic integers has no irreducibles
origin: native
compute: no algorithm from a presentation in general; rings of integers through class groups
engines: Sage: is_unique_factorization_domain (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_ring.py) ; GAP: IsUniqueFactorizationRing (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib UniqueFactorizationMonoid.iff_exists_prime_factors, UniqueFactorizationMonoid.iff_exists_prime_mem_of_isPrime (Kaplansky), UniqueFactorizationMonoid.iff_forall_isPrincipal_of_height_eq_one (Noetherian), UniqueFactorizationMonoid.of_isLocalization, MvPolynomial.uniqueFactorizationMonoid ; new for the class group
needs: integral-domains.irreducible-element 022.prime-element
test: ℤ[x_1,x_2,…] is a non-Noetherian UFD; not: ℤ[√−5] is one.
from: cat:unique_factorization_domains:UniqueFactorizationDomains op:unique_factorization_domains:UniqueFactorizationDomains.ParentMethods.is_unique_factorization_domain m:rings:is_unique_factorization_domain

### unique-factorization-domains.to-gcd-domains
kind: functor
statement: Full inclusion: gcd=Πp^{min}, lcm=Πp^{max}. A GCD domain is a UFD iff principal ideals satisfy the ascending chain condition.
as-functor: Inclusion of full subcategories; gcd is the image of the minimum of finitely supported functions.
why: chain condition: ℤ+xℚ[x]
origin: native
compute: gcd from factorisations; in practice gcd is computed without factoring
engines: none
formal: mathlib UniqueFactorizationMonoid.toGCDMonoid, ufm_of_decomposition_of_wfDvdMonoid (converse from the chain condition)
needs: unique-factorization-domains.is-ufd gcd-domains.gcd
test: gcd(2²3,2·3²)=2·3; not: ℤ+xℚ[x] is a UFD.
from: op:unique_factorization_domains:UniqueFactorizationDomains.super_categories op:unique_factorization_domains:UniqueFactorizationDomains.additional_structure

### unique-factorization-domains.factorisation
kind: comparison
statement: (R∖0)/R^×≅ℕ^(P), P the set of prime classes, a↦(v_p(a))_p. With chosen representatives: a=u·Πp^{v_p(a)}, unique u∈R^×. On Frac(R)^×: ℤ^(P)×R^×.
as-functor: Isomorphism of commutative monoids natural for isomorphisms; for φ injective a prime may factor further, p↦uΠq^{e}, or become a unit (ℤ→ℤ[1/2]).
why: a≠0: 0 has no factorisation. Finite support is part of ℕ^(P)
origin: native
compute: ℤ: trial division, ρ, ECM, NFS; k[S]: unique-factorization-domains.polynomial-factorisation; no algorithm for general computable UFDs
engines: Sage: factor (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/localization.py), factor (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/quotient_fields.py) ; AbstractAlgebra: factor, factor (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; GAP: Factors (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: factor (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Macaulay2: factor (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: factorize (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: factorint (https://github.com/sympy/sympy/blob/master/sympy/ntheory/factor_.py), factor_list (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py)
formal: mathlib UniqueFactorizationMonoid.normalizedFactors ; factorization
needs: unique-factorization-domains.is-ufd 021.free-commutative-monoid integral-domains.nonzero-monoid
test: −12=(−1)·2²·3; 2/3 has exponents (1,−1); not: 0 has an empty factorisation.
from: cap:integers.factorization m:rings:factor op:quotient_fields:QuotientFields.ElementMethods.factor

### unique-factorization-domains.multiplicity
kind: map
statement: v_p(a)=max{e: p^e|a}∈ℕ∪{∞}, v_p(0)=∞, for p prime; v_p(ab)=v_p(a)+v_p(b); v_p(a+b)≥min; extends to Frac(R)→ℤ∪{∞}. For non-prime p the function is defined but not additive.
as-functor: Monoid morphism (R,·)→(ℕ∪{∞},+); a discrete valuation, with valued-fields.valuation as target.
why: prime: v_4(2·2)=1≠0+0
origin: native
compute: repeated exact division; binary splitting
engines: Sage: valuation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx), ord (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: valuation (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/AbsSeries.jl), remove (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl) ; PARI: valuation (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: PValuation (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: multiplicity (https://github.com/sympy/sympy/blob/master/sympy/ntheory/factor_.py)
formal: mathlib emultiplicity, emultiplicity_mul, min_le_emultiplicity_add, multiplicity_addValuation (additive valuation of a prime) ; padicValRat (only ℚ) ; new for Frac(R)
needs: unique-factorization-domains.is-ufd
test: v_2(12)=2, v_2(3/8)=−3, cofactor of 12 is 3; not: v_2(2+2)=min(1,1).
from: cap:integers.valuation m:rings:valuation m:rings:ord

### unique-factorization-domains.squarefree
kind: decision
statement: a≠0 is squarefree if p²∤a for all primes p, iff all v_p(a)≤1; iff R/(a) is reduced. The product of coprime squarefree elements is squarefree.
as-functor: Invariant under associates, not under morphisms (2 ramifies in ℤ[i]).
why: over a perfect field f∈K[x] is squarefree iff gcd(f,f')=1; over F_p(t), x^p−t is squarefree with f'=0
origin: native
compute: gcd(f,f') for polynomials in char 0; ℤ: no method known without factoring
engines: Sage: is_squarefree (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: is_squarefree (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; Hecke: is_squarefree (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/NfAbs/MPolyAbsFact.jl) ; PARI: issquarefree (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: is_sqf (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py)
formal: mathlib Squarefree, UniqueFactorizationMonoid.squarefree_iff_nodup_normalizedFactors, isRadical_iff_squarefree_or_zero ; new for R/(a) reduced as a combined statement
needs: unique-factorization-domains.factorisation
test: 30 is squarefree, 12 is not; not: 0 is squarefree.
from: cap:integers.squarefree m:rings:is_squarefree

### unique-factorization-domains.squarefree-decomposition
kind: constructor
statement: a=u·Πa_i^i with a_i squarefree and pairwise coprime, unique up to units; a=s·t² with s=Πa_{2j+1} the squarefree part (up to units; for ℤ with the sign of a); rad(a)=Πa_i.
as-functor: Coarsening of the factorisation: a_i=Π_{v_p(a)=i}p.
why: a≠0; char p polynomials need p-th roots of coefficients: K perfect or p-th powers decidable
origin: derived unique-factorization-domains.factorisation
compute: Yun's algorithm for polynomials; ℤ through factorisation
engines: Sage: squarefree_decomposition (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx), squarefree_part (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer.pyx), radical (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; AbstractAlgebra: factor_squarefree (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; Hecke: squarefree_part (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Integer.jl) ; PARI: core (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: sqf_list (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py) ; Singular: sqrfree (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib UniqueFactorizationMonoid.radical, UniqueFactorizationMonoid.squarefree_radical, IsFractionRing.exists_sq_mul_squarefree (a = s·t² in the fraction field) ; new for the decomposition Πa_i^i and uniqueness
needs: unique-factorization-domains.squarefree unique-factorization-domains.factorisation
test: 360=2³3²5: a_1=5,a_2=3,a_3=2, squarefree part 10, radical 30; not: the squarefree part equals the radical.
from: cap:integers.squarefree m:rings:squarefree_decomposition op:unique_factorization_domains:UniqueFactorizationDomains.ElementMethods.radical op:unique_factorization_domains:UniqueFactorizationDomains.ElementMethods.squarefree_part

### unique-factorization-domains.divisors
kind: constructor
statement: Up to units the divisors of a=Πp_i^{e_i} are Πp_i^{f_i}, 0≤f_i≤e_i: a finite distributive lattice, product of chains, with Π(e_i+1) elements; the squarefree ones form a Boolean lattice with 2^r elements.
as-functor: Interval [1,a] in (R/R^×,|); a|b gives an inclusion of intervals.
why: a≠0: every element divides 0
origin: derived unique-factorization-domains.factorisation
compute: product traversal over the exponents
engines: Sage: divisors (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Hecke: divisors (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Matrix.jl) ; GAP: DivisorsInt (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: divisors (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: divisors (https://github.com/sympy/sympy/blob/master/sympy/ntheory/factor_.py)
formal: mathlib Associates.factors_le, UniqueFactorizationMonoid.dvd_iff_normalizedFactors_le_normalizedFactors, UniqueFactorizationMonoid.fintypeSubtypeDvd (finite if R^× is), Nat.divisors, Nat.card_divisors (ℕ) ; new for the count and the Boolean lattice over R
needs: unique-factorization-domains.factorisation 046.product-traversal 008.poset
test: 12 has divisors 1,2,3,4,6,12; not: 0 has finitely many divisors.
from: cap:integers.divisors

### unique-factorization-domains.coprime-parts
kind: map
statement: For a≠0 and m: a=a_m·a_{m'} with a_m having only primes dividing m and gcd(a_{m'},m)=1; unique up to units. For a set S of primes the S-part. For m,n: m_1|m, n_1|n coprime with m_1n_1=lcm(m,n).
as-functor: Projections of ℕ^(P) onto ℕ^(S) and ℕ^(P∖S).
why: a≠0: for a=0 there is no such decomposition when m is a nonunit, m≠0
origin: native
compute: repeated gcds with m, no factorisation, when m is an element
engines: AbstractAlgebra: ppio (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/julia/Integer.jl) ; Hecke: ppio (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/OrdLocalization.jl) ; PARI: gcd (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Nat.factoredNumbers, Nat.factorizationLCMLeft (over ℕ) ; new for a general domain
needs: unique-factorization-domains.factorisation gcd-domains.gcd
test: 360 at m=6: 72·5; lcm(12,18)=36=4·9; not: the 6-part of 360 is 36.
from: cap:integers.coprime-splitting

### unique-factorization-domains.polynomial-factorisation
kind: theorem
statement: R UFD ⇒ R[S] UFD for every set S (Gauss). The primes of R[x] are the primes of R and the primitive polynomials irreducible over Frac(R).
as-functor: Endofunctor R↦R[S] of UFDs; factorisation of f in R[x]=content×primitive factors.
why: R[[x]] can fail to be a UFD for a UFD R
origin: native
compute: F_q: Berlekamp, Cantor–Zassenhaus; ℚ: Zassenhaus with van Hoeij lattice reduction; number fields: Trager; several variables: Wang, Hensel lifting; irreducibility criteria of Eisenstein and reduction mod p
engines: Sage: factor (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/localization.py) ; AbstractAlgebra: factor, factor (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; Hecke: factor (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Ideal.jl) ; PARI: factor, polisirreducible, factormod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Macaulay2: factor (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: factorize (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: factor_list (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py) ; GAP: Factors (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Polynomial.uniqueFactorizationMonoid, MvPolynomial.uniqueFactorizationMonoid ; new for the list of primes
needs: gcd-domains.gcd-of-polynomials unique-factorization-domains.factorisation
test: x⁴+1 is irreducible over ℚ and reducible modulo every prime; not: 2x+2 is irreducible in ℤ[x].
from: api:001-A42 api:001-A43 leaf:001-r42 leaf:001-r43 cap:polynomials.univariate-factorization api:022-A09 leaf:022-r09 m:rings:factor m:rings:any_irreducible_factor

### unique-factorization-domains.prime-divisor-support
kind: constructor
statement: supp(a)={p: v_p(a)>0}, finite for a≠0; for x∈Frac(R)^×: {p: v_p(x)≠0}. x is S-integral if v_p(x)≥0 for p∉S, an S-unit if v_p(x)=0 for p∉S; the S-integers form a ring, the localisation at the primes of S, with unit group R^××ℤ^(S).
as-functor: S↦R_S is a functor from subsets of P to subrings of Frac(R).
why: a≠0
origin: derived unique-factorization-domains.factorisation 022.localization
compute: factor, or test by stripping the primes of S
engines: Sage: is_S_integral, is_S_unit (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field_ideal.py) ; Hecke: support (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl) ; SymPy: primefactors (https://github.com/sympy/sympy/blob/master/sympy/ntheory/factor_.py) ; PARI: omega (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Set.integer ; Set.unit ; Nat.primeFactors
needs: unique-factorization-domains.factorisation integral-domains.localised-units-normal-form
test: 9/8 is {2}-integral and a {2,3}-unit; not: 1/6 is {2}-integral.
from: cap:rationals.s-integrality cap:integers.factorization

### unique-factorization-domains.element-category
kind: constructor
statement: Objects (R,r) with R a unique factorization domain and r∈R; a morphism (R,r)→(S,s) is a ring map φ with φ(r)=s. It is the category of elements of the underlying-set functor. (ℤ[x],x) is initial: a map from it to (S,s) is evaluation at s.
as-functor: projection (R,r)↦R to unique factorization domains and all ring maps, a discrete opfibration with fibre U(R) over R.
why: none
origin: native
compute: φ(r)=s is one equality test in S.
engines: none
formal: mathlib CategoryTheory.Functor.Elements
needs: unique-factorization-domains.is-ufd 020.hom
test: (ℤ[x],x)→(ℤ,2) is evaluation at 2, the only morphism between them. not: there is a morphism (ℤ,2)→(𝔽₂,1).
from: ; mathematics

### unique-factorization-domains.factorisation-presentation
kind: method
statement: For a commutative ring R let F(R)=R^××Mult(R) and π(u,m)=u·Πm. For a unique factorization domain with a choice of normal forms, each a≠0 has exactly one (u,m)∈F(R) with π(u,m)=a and all members of m irreducible and in normal form; the support of a is the set of members of m. For φ:R→S, F(φ)(u,m)=(φ(u),φ(m)) and πF(φ)=φπ.
as-functor: F:CommRings→Sets and π:F⇒U are natural for all ring maps. The normalized section R∖0→F(R) is natural only for isomorphisms that preserve normal forms.
why: a≠0: 0 is no product of irreducible elements and a unit (truth). Unique factorization: in ℤ[√−5], 6=2·3=(1+√−5)(1−√−5).
origin: native
compute: as unique-factorization-domains.factorisation; π and F(φ) for every ring with computable maps.
engines: Sage: Factorization, factor (https://github.com/sagemath/sage/blob/10.9/src/sage/structure/factorization.py) ; PARI: factor (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib UniqueFactorizationMonoid.normalizedFactors
needs: unique-factorization-domains.factorisation 001.multisets normalized-gcd-domains.normal-form
test: 6x²−6 in ℤ[x] is (1,{2,3,x−1,x+1}), and its image under ℤ→𝔽₅ has the product x²−1. not: that image is the normalized factorization in 𝔽₅[x] (2 and 3 are units there).
from: api:001-A42 leaf:001-r42 api:001-A43 leaf:001-r43
