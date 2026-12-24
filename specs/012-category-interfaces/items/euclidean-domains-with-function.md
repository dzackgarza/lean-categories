# euclidean-domains-with-function: Euclidean domains with chosen function and division
objects: (R,δ,quo,rem): R a domain, δ:R∖0→W with W a well-ordered set (ℕ in all examples below), and maps quo,rem:R×(R∖0)→R with a=quo(a,b)b+rem(a,b), rem=0 or δ(rem)<δ(b)
morphisms: ring morphisms compatible with quo and rem on pairs whose divisor stays nonzero; ring morphisms not preserving division belong to euclidean-domains
kind: chosen
paired-with: euclidean-domains; functor euclidean-domains-with-function.forget-function
equality: same ring, δ and division; two divisions on ℤ (floor and nearest) are different objects
forgets-to: euclidean-domains-with-function.forget-function
parallel-routes: gcd by this division and gcd as generator: equal in R/R^× (identity after passing to associates).

### euclidean-domains-with-function.forget-function
kind: functor
statement: (R,δ,quo,rem)↦R. Surjective on objects by definition with the axiom of choice for the maps; faithful, not full.
as-functor: Fibre: all division functions; no natural section.
why: not full: ℤ[i] conjugation does not commute with a rounding rule on half-integers
origin: native
compute: nothing to compute
engines: none
formal: mathlib EuclideanDomain (quotient, remainder and a well-founded relation as data) ; new for the category with a function δ and the functor
needs: euclidean-domains.is-euclidean
test: ℤ with floor division and ℤ with nearest-integer division map to the same ring; not: δ is determined by R.
from: Mathlib Algebra/EuclideanDomain/Defs

### euclidean-domains-with-function.function
kind: map
statement: δ: |a| on ℤ, deg on K[x], N on ℤ[i] and ℤ[ω], 0 on K^× for a field, v on a discrete valuation ring. Submultiplicative version: δ(a)≤δ(ab) for b≠0; then δ(a)=δ(ab) iff b is a unit.
as-functor: A map R∖0→ℕ, invariant under units when submultiplicative; not a monoid morphism in general (deg is additive).
why: a≠0: δ(0) undefined
origin: native
compute: absolute value, degree, norm, valuation
engines: Sage: euclidean_degree (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; GAP: EuclideanDegree (https://docs.gap-system.org/doc/ref/chap0.html) ; AbstractAlgebra: degree (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Poly.jl)
formal: mathlib Int.euclideanDomain, Polynomial.instEuclideanDomain, GaussianInt.instEuclideanDomain, Field.toEuclideanDomain, IsDiscreteValuationRing.toEuclideanDomain, EuclideanDomain.mul_left_not_lt (submultiplicativity, for the relation) ; new for δ as a function, ℤ[ω] and the unit criterion
needs: euclidean-domains.is-euclidean
test: δ(3+4i)=25; not: deg is a Euclidean function on ℤ[x].
from: op:euclidean_domains:EuclideanDomains.ElementMethods.euclidean_degree m:rings:euclidean_degree

### euclidean-domains-with-function.division
kind: map
statement: (a,b)↦(q,r), b≠0. ℤ: floor (r has the sign of b or is 0, |r|<|b|), truncated, or nearest; K[x]: unique with deg r<deg b; ℤ[i]: round a/b.
as-functor: Section of R×R→R over b: chooses a representative of each class in R/(b).
why: b≠0. Uniqueness of (q,r) holds only for fields and K[x] with deg: 7=2·3+1=3·3−2
origin: native
compute: exact division with remainder
engines: Sage: quo_rem, mod (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: divrem, mod (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; PARI: divrem (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: QuotientRemainder, EuclideanQuotient (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: div (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib EuclideanDomain.div_add_mod, EuclideanDomain.mod_lt, Int.fdiv, Int.tdiv, GaussianInt.div_def (rounding) ; new for the comparison of conventions
needs: euclidean-domains-with-function.function
test: x³ by x²+1: q=x, r=−x; −7 by 2: floor (−4,1), truncated (−3,−1); not: rem(a+a',b)=rem(a,b)+rem(a',b).
from: api:022-A09 leaf:022-r09 m:rings:quo_rem m:rings:mod op:euclidean_domains:EuclideanDomains.ElementMethods.quo_rem op:discrete_valuation:DiscreteValuationRings.ElementMethods.quo_rem

### euclidean-domains-with-function.from-fields
kind: functor
statement: K ↦ (K, δ=0 on K∖0, quo(a,b)=a/b, rem(a,b)=0). Every homomorphism of fields commutes with this division, so the assignment is a functor from fields to Euclidean domains with chosen division. Followed by the functor that forgets δ and the division it is the inclusion of fields in Euclidean domains.
as-functor: Fields → euclidean-domains-with-function, full and faithful.
why: none
origin: native
compute: division in K
engines: none
formal: mathlib Field.toEuclideanDomain (on objects) ; new for the functor
needs: euclidean-domains-with-function.function euclidean-domains-with-function.division euclidean-domains-with-function.forget-function 023.to-commutative-rings 023.units-and-inverse
test: in ℚ: quo(7,3)=7/3 and rem(7,3)=0. not: ℤ→ℚ is compatible with floor division on ℤ and this division on ℚ (2≠7/3).
from: ; lean-categories #262

### euclidean-domains-with-function.euclidean-algorithm
kind: constructor
statement: r_0=a, r_1=b, r_{i+1}=rem(r_{i−1},r_i) until r_{n+1}=0; r_n=gcd(a,b), with u_ia+v_ib=r_i for all i. Quotients q_i give a/b=[q_1;q_2,…,q_n].
as-functor: The sequence depends on the chosen division; its last term is well defined up to units.
why: δ well-ordered gives termination
origin: derived euclidean-domains-with-function.division
compute: O(n²) schoolbook, O(M(n)log n) half-gcd for ℤ and K[x]
engines: Sage: gcd (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), xgcd (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: gcdx (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; PARI: bezout (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Gcdex, GcdRepresentation (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: gcdex, half_gcdex (https://github.com/sympy/sympy/blob/master/sympy/polys/domains/domain.py)
formal: mathlib EuclideanDomain.gcd ; EuclideanDomain.gcd_eq_gcd_ab
needs: euclidean-domains-with-function.division bezout-domains.bezout-identity
test: 42,12: remainders 6,0, gcd 6=1·42−3·12; not: the number of steps is independent of the division rule.
from: cap:euclidean.gcd cap:euclidean.xgcd op:euclidean_domains:EuclideanDomains.ElementMethods.gcd m:rings:xgcd

### euclidean-domains-with-function.modular-inverse
kind: map
statement: For gcd(a,m)~1: b with ab≡1 mod m, unique in R/(m); as an element of R it is rem(u,m) with ua+vm=1. Undefined otherwise.
as-functor: The inverse map of (R/(m))^×, lifted along rem.
why: coprime: 2 has no inverse mod 4; m≠0 for a reduced representative
origin: derived euclidean-domains-with-function.euclidean-algorithm 022.residue-ring
compute: half-extended Euclid
engines: Sage: inverse_mod (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Hecke: invmod (https://github.com/thofma/Hecke.jl/blob/master/src/AssociativeAlgebraOrders/Ideals.jl) ; PARI: Mod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: invert (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py) ; GAP: QuotientMod (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib EuclideanDomain.gcdA, EuclideanDomain.gcd_eq_gcd_ab (Bézout in any Euclidean domain), ZMod.inv, ZMod.mul_inv_of_unit (over ℤ) ; new for the inverse in R/(m) as a remainder
needs: euclidean-domains-with-function.euclidean-algorithm 022.residue-ring
test: 3^{-1} mod 7=5; x^{-1} mod x²+1=−x; not: 6 is invertible mod 9.
from: cap:integers.modular-inverse m:rings:inverse_mod

### euclidean-domains-with-function.modular-power
kind: map
statement: a^n mod m for n≥0; for n<0 with gcd(a,m)~1, (a^{-1})^{|n|} mod m.
as-functor: Composite of ℤ or ℕ→End with R→R/(m); (a^n)^k=a^{nk}.
why: n<0 requires a unit
origin: derived 022.residue-ring euclidean-domains-with-function.modular-inverse
compute: square and multiply, Montgomery reduction, O(log n) multiplications
engines: Sage: power_mod (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Hecke: powermod (https://github.com/thofma/Hecke.jl/blob/master/src/AssociativeAlgebraOrders/Ideals.jl) ; PARI: Mod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: PowerModInt, PowerMod (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib npowBinRec (repeated squaring in any monoid, so in R/(m)), ZMod.unitOfCoprime (for negative exponents over ℤ) ; new for the result as a remainder in R
needs: euclidean-domains-with-function.modular-inverse
test: 2^{10} mod 1000=24; 2^{−1} mod 7=4; not: a^n mod m depends only on n mod m.
from: cap:integers.modular-power

### euclidean-domains-with-function.rational-reconstruction
kind: map
statement: Given a,m and bounds N,D with 2ND<|m|: at most one n/d with n≡ad mod m, gcd(d,m)=1, |n|≤N, 0<d≤D. For K[x]: deg n+deg d<deg m. It is a row (r_i,v_i) of the Euclidean algorithm on (m,a).
as-functor: Partial inverse of the reduction {n/d}→R/(m).
why: 2ND<|m| for uniqueness: mod 7 with N=D=3, 2/1 and −3/2 are both in the class of 2, since 2·2≡4≡−3
origin: native
compute: stop the Euclidean algorithm at |r_i|≤N; maximal-quotient variant; for vectors a common denominator
engines: Sage: rational_reconstruction (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; Hecke: rational_reconstruction (https://github.com/thofma/Hecke.jl/blob/master/src/LinearAlgebra/Solve.jl) ; Nemo: reconstruct (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpq.jl) ; PARI: bestappr, bestapprPade (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new
needs: euclidean-domains-with-function.euclidean-algorithm euclidean-domains-with-function.modular-inverse
test: 34 mod 101 is 1/3 (3·34=102); not: every class mod 101 has a fraction with |n|≤7 and 0<d≤7 (there are only 71 such fractions).
from: cap:modular.rational-reconstruction m:rings:rational_reconstruction

### euclidean-domains-with-function.continued-fraction
kind: constructor
statement: For x=a/b: [q_1;q_2,…,q_n] from the quotients; convergents p_i/q_i with p_iq_{i−1}−p_{i−1}q_i=±1. For ℚ with floor division: a_i≥1 for i≥1 and a_n≥2 (n≥1) gives uniqueness; nearest-integer division gives another form. For infinite expansions x∈K((1/t)) or ℝ.
as-functor: Bijection ℚ≅{finite admissible sequences}; not a morphism for +.
why: a_n≥2: [2;1,1]=[2;2]
origin: derived euclidean-domains-with-function.euclidean-algorithm
compute: Euclidean algorithm; for reals known to finite precision only a prefix is certain
engines: Sage: continued_fraction (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/continued_fraction.py) ; Nemo: continued_fraction (https://github.com/Nemocas/Nemo.jl/blob/master/src/gaussiannumbers/continued_fraction.jl) ; PARI: contfrac, contfracpnqn (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: ContinuedFractionExpansionOfRoot (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: continued_fraction (https://github.com/sympy/sympy/blob/master/sympy/ntheory/continued_fraction.py)
formal: mathlib GenContFract.of, GenContFract.terminates_iff_rat, SimpContFract.determinant (p_iq_{i−1}−p_{i−1}q_i = ±1) ; new for uniqueness, nearest-integer division and K((1/t))
needs: euclidean-domains-with-function.euclidean-algorithm 022.continuant
test: 355/113=[3;7,16]; √2=[1;2,2,…]; not: the expansion of x+y is computed termwise.
from: cap:continued-fractions.expansion-of-rational
