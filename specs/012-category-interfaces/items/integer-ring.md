# integer-ring: The integers and their residue rings
objects: one object, ℤ, with its order, and the family ℤ/n (n≥0) of its quotients indexed by ideals
morphisms: End(ℤ)=1; ℤ/m→ℤ/n exists, and is unique, iff n|m. So this is the poset of n≥0 under reverse divisibility, with ℤ=ℤ/0 initial
kind: both-none
paired-with: none
equality: ℤ/m=ℤ/n iff m=n≥0; elements have decidable equality
forgets-to: integer-ring.to-euclidean integer-ring.integers
parallel-routes: ℤ is a unique factorisation domain, Euclidean domain, ordered ring and Dedekind domain at once: identity cells on the ring. The structures (order, floor division) are chosen data on it.

### integer-ring.integers
kind: constructor
statement: ℤ as ordered commutative ring: initial in Rings, |n|, sign, n=sign(n)|n|, units ±1; ℕ={n≥0}. Every ideal is dℤ with a unique d≥0.
as-functor: The point of the category; a point *→U(ℤ) is an integer.
why: none
origin: native
compute: arbitrary precision arithmetic
engines: Sage: IntegerRing_class (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx) ; SymPy: sign (https://github.com/sympy/sympy/blob/master/sympy/functions/elementary/complexes.py) ; PARI: sign (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: SignInt (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Int.instCommRing, Int.castRingHom, RingHom.Int.subsingleton_ringHom, Int.sign_mul_abs, Int.isUnit_iff, Int.span_natAbs
needs: 020.integers 022.to-rings
test: −7=(−1)·7; not: ℤ has a ring endomorphism other than the identity.
from: api:020-A13 leaf:020-r13 cap:rings.canonical-map-z-to-q ; Mathlib Data/Int/Basic

### integer-ring.to-euclidean
kind: functor
statement: ℤ with δ=|·| and floor division (0≤r<b for b>0); normal form |n|; gcd, lcm ≥0.
as-functor: Point of euclidean-domains-with-function.division and of normalized GCD domains; the canonical section Ideal(ℤ)→ℕ.
why: none
origin: native
compute: Lehmer and half-gcd
engines: Sage: gcd (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; PARI: gcd (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: igcd (https://github.com/sympy/sympy/blob/master/sympy/core/intfunc.py) ; GAP: GcdInt (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Int.euclideanDomain
needs: integer-ring.integers euclidean-domains-with-function.division normalized-gcd-domains.normal-form
test: gcd(−4,6)=2, −7=4·(−2)+1; not: floor and truncated division agree on −7 by 4.
from: cap:euclidean.gcd api:047-A07 m:rings:parameter

### integer-ring.is-prime
kind: decision
statement: n is prime iff n≥2 and its only positive divisors are 1,n, iff ℤ/n is a field. A certificate: a primitive root with factorisation of n−1 (Pratt), or an elliptic curve chain (ECPP). Prime elements of ℤ are ±p.
as-functor: Decidable subset of ℕ; Spec ℤ={0}∪primes.
why: n=1 is excluded: ℤ/1=0 is no field
origin: native
compute: AKS in polynomial time; ECPP, APRCL in practice
engines: Sage: is_prime (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), is_irreducible (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; Nemo: is_prime (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; PARI: isprime (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: IsPrimeInt (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: isprime (https://github.com/sympy/sympy/blob/master/sympy/ntheory/primetest.py) ; Macaulay2: isPrime (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Nat.Prime, Nat.prime_def, lucas_primality_iff ; new for elliptic curve certificates
needs: integer-ring.integers 022.prime-element 023.is-field
test: 2^{61}−1 is prime, 561=3·11·17 is not; not: 2^{560}≡1 mod 561 proves 561 prime.
from: cap:integers.probable-primality api:023-A01 leaf:023-r01

### integer-ring.probable-prime
kind: decision
statement: n−1=2^sd, d odd: n>2 odd is a strong probable prime to base a, gcd(a,n)=1, if a^d≡1 or a^{2^id}≡−1, some i<s. Output "composite" is a proof. For odd composite n at most 1/4 of the bases pass. Bases 2,3,5,…,37 are exact for n<2^{64}. BPSW adds a Lucas test.
as-functor: A superset of the primes for each base set; not equal to it (no finite set of bases suffices).
why: n odd >2, 1<a<n−1
origin: native
compute: O(log³n) per base
engines: Sage: is_pseudoprime (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Nemo: is_probable_prime (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; PARI: ispseudoprime (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: IsProbablyPrimeInt (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: is_strong_prp (https://github.com/sympy/sympy/blob/master/sympy/external/gmpy.py)
formal: new from Nat.ProbablePrime, Nat.FermatPsp (the weaker Fermat test) and ZMod
needs: integer-ring.is-prime euclidean-domains-with-function.modular-power
test: 2047=23·89 is a strong pseudoprime to base 2; not: the answer "true" is a proof for n≥2^{64}.
from: cap:integers.probable-primality

### integer-ring.primes
kind: constructor
statement: The set of primes is infinite; p_1<p_2<… is the increasing enumeration, π(x)=#{p≤x}. Lists: primes in [a,b), first n primes, p_n, prime powers in an interval. π(x)~x/log x.
as-functor: Point of 046 for the subset of primes with the enumeration by size; p and π are inverse: π(p_n)=n.
why: infinite (Euclid) for p_n to be total
origin: native
compute: segmented sieve; π(x) by Meissel–Lehmer in O(x^{2/3})
engines: Sage: prime_range (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/fast_arith.pyx), primes_first_n, nth_prime, primes, prime_powers, prime_powers (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Nemo: PrimesSet (https://github.com/Nemocas/Nemo.jl/blob/master/src/Primes.jl) ; PARI: primes, prime, primepi, forprime (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: primerange (https://github.com/sympy/sympy/blob/master/sympy/ntheory/generate.py), prime (https://github.com/sympy/sympy/blob/master/sympy/ntheory/generate.py), primepi (https://github.com/sympy/sympy/blob/master/sympy/functions/combinatorial/numbers.py) ; GAP: Primes (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Nat.Primes ; Nat.nth ; Nat.primeCounting ; Nat.infinite_setOfPred_prime
needs: integer-ring.is-prime 046.enumeration 046.nth
test: p_10=29, π(100)=25; not: p_n is given by a polynomial in n.
from: cap:integers.prime-enumeration

### integer-ring.prime-search
kind: map
statement: next(n)=min{p>n}, prev(n)=max{p<n} for n≥3; the same for prime powers; with a probable-prime test the result is only probable. A prime p with a≤p≤b, uniform on the primes of [a,b], or none if the interval holds none.
as-functor: Successor and predecessor in the enumeration integer-ring.primes, extended to ℤ.
why: n≥3: no prime below 2. Existence: Bertrand gives p in (n,2n]
origin: native
compute: sieve and test; a uniform choice by rejection sampling, not by next(random)
engines: Sage: next_prime, previous_prime, next_prime_power, random_prime (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Nemo: next_prime (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; PARI: nextprime, precprime, randomprime (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: NextPrimeInt, PrevPrimeInt (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: nextprime, prevprime, randprime (https://github.com/sympy/sympy/blob/master/sympy/ntheory/generate.py)
formal: mathlib Nat.exists_prime_lt_and_le_two_mul ; Nat.exists_infinite_primes
needs: integer-ring.primes integer-ring.is-prime
test: next(7)=11, prev(7)=5; not: next(random n) is uniform on primes (gaps weight it).
from: cap:integers.prime-search cap:integers.random-prime

### integer-ring.prime-power-test
kind: decision
statement: n=p^k, k≥1, p prime: (p,k) is unique. Variant: probable prime p.
as-functor: n is a prime power iff ℤ/n is local and n≠0, iff there is a field with n elements.
why: k≥1 excludes 1
origin: native
compute: maximal perfect power root, then a primality test
engines: Sage: is_prime_power (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Nemo: is_prime_power (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; PARI: isprimepower (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: IsPrimePowerInt (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib IsPrimePow, isPrimePow_iff_card_primeFactors_eq_one, IsPrimePow.minFac_pow_factorization_eq, Nat.Prime.pow_inj (uniqueness of p and k)
needs: integer-ring.is-prime integer-ring.integer-roots
test: 81=3⁴; not: 1 or 36 is a prime power.
from: cap:integers.prime-power-test

### integer-ring.integer-roots
kind: map
statement: n≥0,k≥1: r=⌊n^{1/k}⌋, remainder n−r^k. n is a k-th power iff remainder 0; odd k also for n<0. For |n|≥2: maximal k with n=a^k. Test whether n is a power of b: n=b^e. For rationals through numerator and denominator.
as-functor: ⌊·^{1/k}⌋:ℕ→ℕ is right adjoint to x↦x^k as ordered sets.
why: |n|≥2: 0,1 are k-th powers for all k; even k needs n≥0
origin: native
compute: Newton iteration on integers
engines: Sage: isqrt, is_perfect_power, perfect_power, is_power_of (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer.pyx), nth_root, is_square (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx) ; AbstractAlgebra: iroot (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/julia/Integer.jl) ; Nemo: is_perfect_power, isqrt (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; PARI: sqrtnint, ispower, sqrtint (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: RootInt, SmallestRootInt (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: integer_nthroot (https://github.com/sympy/sympy/blob/master/sympy/core/intfunc.py), perfect_power (https://github.com/sympy/sympy/blob/master/sympy/ntheory/factor_.py)
formal: mathlib Nat.nthRoot, Nat.pow_nthRoot_le, Nat.lt_pow_nthRoot_add_one, Nat.exists_pow_eq_iff ; new for negative n, the maximal exponent k and rationals
needs: integer-ring.to-euclidean 023.square-classes
test: ⌊√10⌋=3 remainder 1; 64=2^6 maximal; −8=(−2)³; not: −4 is a square.
from: cap:integers.roots-and-perfect-powers

### integer-ring.integer-logarithm
kind: map
statement: b≥2,n≥1: e=max{e: b^e≤n}=⌊log_bn⌋; the number of base-b digits is e+1.
as-functor: Right adjoint of e↦b^e, ℕ→ℕ_{≥1}.
why: b≥2; n≥1
origin: native
compute: exact comparison of powers, not floating logarithms
engines: Sage: exact_log (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer.pyx) ; Nemo: flog, clog (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; PARI: logint (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: LogInt (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: integer_log (https://github.com/sympy/sympy/blob/master/sympy/core/intfunc.py)
formal: mathlib Nat.log ; Nat.clog ; Int.log
needs: integer-ring.to-euclidean
test: log_10(999)=2, log_10(1000)=3; not: log_b(mn)=log_b(m)+log_b(n).
from: cap:integers.integer-logarithm

### integer-ring.digits
kind: comparison
statement: b≥2: each n≥0 is uniquely Σd_ib^i, 0≤d_i<b, finitely many nonzero. Balanced, b≥3: −b/2<d_i≤b/2, for all n∈ℤ. Base 2: bit length, trailing zeros, single bits, number of ones. Strings in base ≤36; byte strings with stated endianness and length.
as-functor: Bijection ℕ≅finitely supported sequences in {0..b−1}; addition becomes addition with carries.
why: b≥2: for b=1 the only digit is 0; b≥3 for balanced digits, since for b=2 they are 0,1 and miss negative n
origin: native
compute: divide and conquer division by powers of b
engines: Sage: digits, balanced_digits, ndigits, trailing_zero_bits, popcount (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer.pyx), nbits (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer.pyx), to_bytes (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/element_base.pyx), from_bytes (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx) ; Nemo: digits (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl), nbits (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; PARI: digits, fromdigits, binary, hammingweight (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: CoefficientsQadic, HexStringInt (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: digits (https://github.com/sympy/sympy/blob/master/sympy/ntheory/digits.py)
formal: mathlib Nat.digits, Nat.ofDigits, Nat.ofDigits_digits, Nat.digits_ofDigits ; new for balanced digits and strings
needs: integer-ring.to-euclidean 046.finite-support-traversal
test: 10=(1010)_2, two ones, length 4; not: the digit sum is additive.
from: cap:integers.radix-representation m:rings:from_bytes

### integer-ring.factorisation-methods
kind: constructor
statement: n≠0: sign(n)Πp_i^{e_i}, p_1<…<p_r. With a bound B: n=s·m, s B-smooth and factored, m with no prime ≤B; smallest prime divisor ≤B or none. Partial results carry a cofactor of unknown status.
as-functor: Point ℤ of unique-factorization-domains.factorisation with the canonical choice of positive primes in increasing order.
why: n≠0
origin: native
compute: trial division, Pollard ρ and p−1, ECM, quadratic and number field sieve; no polynomial classical algorithm known
engines: Sage: factor, trial_division, smooth_part (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), factor_trial_division (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/factorint.pyx) ; AbstractAlgebra: factor (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; Nemo: factor_trial_range, ecm (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz_factor.jl) ; PARI: factor, factorint (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: FactorsInt, PrimeDivisors (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: factorint, pollard_rho (https://github.com/sympy/sympy/blob/master/sympy/ntheory/factor_.py), ecm (https://github.com/sympy/sympy/blob/master/sympy/ntheory/ecm.py), qs (https://github.com/sympy/sympy/blob/master/sympy/ntheory/qs.py) ; Macaulay2: factor (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Nat.primeFactorsList, Nat.factorization, Nat.factorization_prod_pow_eq_self, Nat.minFac, Nat.smoothNumbers ; new for the partial result with a bound B
needs: unique-factorization-domains.factorisation integer-ring.is-prime
test: −360=−2³3²5; B=3 on 91·12: 12 and cofactor 91; not: a cofactor without primes ≤B is prime.
from: cap:integers.factorization cap:integers.trial-division m:rings:factor

### integer-ring.special-form-factors
kind: constructor
statement: b^n−1=Π_{d|n}Φ_d(b), b^n+1=Π_{d|2n,d∤n}Φ_d(b). Aurifeuille: for squarefree b≠1 and n in a congruence class depending on b (n≡4 mod 8 for b=2), Φ_n(bt²)=L(t)M(t) in ℤ[t]. Primes p|Φ_n(b), p∤n satisfy p≡1 mod n.
as-functor: Evaluation at b of the factorisation of x^n−1 in ℤ[x].
why: Aurifeuillian factors need the congruence condition on n and b·square
origin: native
compute: evaluate cyclotomic polynomials; Lucas' identities; tables of Cunningham numbers
engines: Sage: factor_cunningham, aurifeuillian (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/factorint.pyx) ; PARI: polcyclofactors, factor (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Nemo: cyclotomic (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz_poly.jl)
formal: mathlib Polynomial.prod_cyclotomic_eq_X_pow_sub_one
needs: polynomial-rings.cyclotomic unique-factorization-domains.factorisation
test: 2^{14}+1=(2^7−2^4+1)(2^7+2^4+1)=113·145; not: Φ_n(b) is prime for prime n (2^{11}−1=23·89).
from: cap:integers.special-form-factorization

### integer-ring.multiplicative-functions
kind: map
statement: R a commutative ring, f:ℕ_{≥1}→R with f(mn)=f(m)f(n) for gcd(m,n)=1, f(1)=1; so f=Πf(p^e). σ_k(n)=Σ_{d|n}d^k; φ(p^e)=p^{e−1}(p−1); μ(n)=(−1)^r for squarefree n, else 0; ψ(n)=nΠ(1+1/p); rad; λ(n)=exponent of (ℤ/n)^× (not multiplicative, an lcm).
as-functor: Group under Dirichlet convolution: μ∗1=ε, φ∗1=id; μ inversion.
why: n≥1; coprime: σ(4)=7≠9
origin: native
compute: factorisation; intervals by a sieve
engines: Sage: sigma (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), euler_phi (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), moebius (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), carmichael_lambda, dedekind_psi (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), radical (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Nemo: divisor_sigma, euler_phi, moebius_mu (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; Hecke: carmichael_lambda (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Integer.jl) ; PARI: sigma, eulerphi, moebius, znstar (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Sigma, Phi, MoebiusMu, Lambda (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: divisor_sigma, totient, mobius, reduced_totient (https://github.com/sympy/sympy/blob/master/sympy/functions/combinatorial/numbers.py)
formal: mathlib ArithmeticFunction.IsMultiplicative, ArithmeticFunction.IsMultiplicative.multiplicative_factorization, ArithmeticFunction.sigma, ArithmeticFunction.moebius, Nat.totient, ArithmeticFunction.carmichael, UniqueFactorizationMonoid.radical ; new for ψ
needs: unique-factorization-domains.factorisation power-series-rings.dirichlet-and-exponential-generating
test: σ(12)=28, φ(12)=4, λ(8)=2, ψ(12)=24; not: φ(4)=φ(2)².
from: cap:integers.multiplicative-functions

### integer-ring.unit-group-mod-n
kind: constructor
statement: For n≥1 with n=Πp^e: (ℤ/n)^×≅Π(ℤ/p^e)^×, order φ(n); (ℤ/p^e)^× cyclic for p odd, (ℤ/2^e)^×=⟨−1⟩×⟨5⟩ for e≥2. For gcd(a,n)=1 the order of a is the least e≥1 with a^e≡1, dividing λ(n). For n=0 the group is ℤ^×={±1}.
as-functor: Functor in n for reductions, surjective (ℤ/m)^×→(ℤ/n)^× for n|m, m≠0.
why: gcd(a,n)=1 for an order; m≠0: ℤ^×→(ℤ/5)^× is not onto
origin: native
compute: factor n and λ(n), then divide out primes
engines: Sage: unit_group (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/integer_mod_ring.py), multiplicative_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/integer_mod.pyx) ; AbstractAlgebra: order (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Groups.jl) ; PARI: znstar, znorder (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: OrderMod, PrimeResidues (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: n_order (https://github.com/sympy/sympy/blob/master/sympy/ntheory/residue_ntheory.py)
formal: mathlib ZMod.unitsMap ; ZMod.card_units_eq_totient ; ZMod.isCyclic_units_iff
needs: 022.residue-ring 020.units integer-ring.multiplicative-functions
test: (ℤ/8)^×≅(ℤ/2)², ord_7(2)=3; not: (ℤ/8)^× is cyclic.
from: cap:modular.multiplicative-order

### integer-ring.primitive-root
kind: constructor
statement: For n≥1, (ℤ/n)^× is cyclic iff n=1,2,4,p^k,2p^k, p odd prime, k≥1; then the smallest positive generator g. There are φ(φ(n)) generators.
as-functor: A section over the set of such n: the least one; not compatible with reductions in general.
why: n of these forms: (ℤ/8)^×, (ℤ/15)^×
origin: native
compute: test g^{φ/ℓ}≠1 for primes ℓ|φ(n)
engines: Sage: primitive_root (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Hecke: primitive_root (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/UnitsModM.jl) ; PARI: znprimroot (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: PrimitiveRootMod (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: primitive_root (https://github.com/sympy/sympy/blob/master/sympy/ntheory/residue_ntheory.py)
formal: mathlib ZMod.isCyclic_units_iff ; IsPrimitiveRoot
needs: integer-ring.unit-group-mod-n
test: 3 for 7, 3 for 10, 2 for 9; not: 15 has a primitive root.
from: cap:modular.primitive-root

### integer-ring.residue-sets
kind: constructor
statement: Squares in ℤ/n: {x²}; its size is multiplicative in n, (p+1)/2 for odd p. Integers in [1,m] coprime to n: for m=n there are φ(n).
as-functor: n↦squares(ℤ/n), functorial for reductions.
why: none
origin: native
compute: list; test through CRT and integer-ring.legendre-symbol
engines: Sage: quadratic_residues (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), coprime_integers (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer.pyx) ; SymPy: quadratic_residues (https://github.com/sympy/sympy/blob/master/sympy/ntheory/residue_ntheory.py) ; GAP: PrimeResidues (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: issquare (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib ZMod.exists_sq_eq_two_iff ; Nat.totient
needs: 022.residue-ring 047.coprime-and-crt
test: mod 7: 0,1,2,4; coprime to 12: 1,5,7,11; not: (2/15)=1 makes 2 a square mod 15.
from: cap:modular.residue-sets

### integer-ring.roots-mod-n
kind: decision
statement: For n≥1, k≥1, a∈ℤ/n: the finite set S_n(a)={x∈ℤ/n : x^k=a}. For coprime m,n, S_{mn}(a)=S_m(a)×S_n(a). For a unit a, S_n(a) is empty or a torsor under {u∈(ℤ/n)^× : u^k=1}; modulo p^e, p odd, this group has gcd(k,φ(p^e)) elements, and a is a k-th power iff a^{φ(p^e)/gcd(k,φ(p^e))}=1.
as-functor: Reduction gives maps S_n(a)→S_m(a) for m|n; S(a) is a presheaf on (ℕ_{≥1},|), not a surjective one: 5 has square roots mod 4 and none mod 8.
why: p odd: (ℤ/2^e)^× is not cyclic for e≥3; unit a: x²=0 mod 9 has 3 solutions while u²=1 has 2
origin: native
compute: factor n, take roots mod p (Tonelli–Shanks, Adleman–Manders–Miller), lift by Hensel or by search on p^e when p|ka, recombine by the Chinese remainder theorem; for n odd with two prime factors an oracle for square roots factors n
engines: Sage: sqrt, nth_root (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/finite_rings/integer_mod.pyx) ; SymPy: sqrt_mod, nthroot_mod (https://github.com/sympy/sympy/blob/master/sympy/ntheory/residue_ntheory.py) ; PARI: sqrtn, issquare (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: RootMod, RootsMod (https://docs.gap-system.org/doc/ref/chap0.html)
formal: new from ZMod.chineseRemainder, ZMod.isCyclic_units_of_prime_pow and IsCyclic.card_powMonoidHom_range
needs: 022.square-root integer-ring.unit-group-mod-n 047.coprime-and-crt
test: x²=1 has the 4 solutions 1,3,5,7 mod 8, and x²=2 has the solutions 3,4 mod 7; not: x²=1 has at most 2 solutions mod n for every n.
from: SymPy sqrt_mod, nthroot_mod ; Sage IntegerMod nth_root ; GAP RootsMod

### integer-ring.legendre-symbol
kind: map
statement: p odd prime: (a/p)=1,−1,0 as a is a nonzero square, nonsquare or 0 mod p; ≡a^{(p−1)/2}. Reciprocity: (p/q)(q/p)=(−1)^{(p−1)(q−1)/4}; (−1/p)=(−1)^{(p−1)/2}; (2/p)=(−1)^{(p²−1)/8}. √a mod p when it exists.
as-functor: The quadratic character (ℤ/p)^×→{±1}, surjective.
why: p odd
origin: native
compute: through the Jacobi symbol; root by Tonelli–Shanks
engines: Sage: legendre_symbol (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Nemo: jacobi_symbol (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; GAP: Legendre, Jacobi (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: kronecker (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: legendre_symbol (https://github.com/sympy/sympy/blob/master/sympy/functions/combinatorial/numbers.py), sqrt_mod (https://github.com/sympy/sympy/blob/master/sympy/ntheory/residue_ntheory.py)
formal: mathlib legendreSym, legendreSym.eq_pow, legendreSym.quadratic_reciprocity, legendreSym.at_neg_one, legendreSym.at_two, legendreSym.eq_one_iff ; new for √a mod p as an algorithm
needs: finite-fields.squares-and-powers integer-ring.is-prime
test: (2/7)=1 (3²=2), (3/7)=−1; not: (a+b/p)=(a/p)+(b/p).
from: cap:number-theory.kronecker-symbol

### integer-ring.kronecker-symbol
kind: map
statement: (a/n)=(a/u)Π(a/p_i)^{e_i} for n=uΠp_i^{e_i}; (a/2)=0 for even a, 1 for a≡±1, −1 for ±3 mod 8; (a/−1)=sign (1 for a≥0); (a/0)=1 iff a=±1. Multiplicative in each argument on nonzero integers. For a fundamental discriminant d: (d/·) is the primitive character mod |d|, giving classes of p with (d/p)=±1.
as-functor: Bimultiplicative map away from 0; d↦character of ℚ(√d).
why: (a/n)=1 does not imply a is a square mod n for composite n
origin: native
compute: binary algorithm with reciprocity, no factorisation
engines: Sage: kronecker_symbol (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py), kronecker (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer.pyx) ; Nemo: kronecker_symbol (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpz.jl) ; PARI: kronecker (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Jacobi (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: kronecker_symbol, jacobi_symbol (https://github.com/sympy/sympy/blob/master/sympy/functions/combinatorial/numbers.py)
formal: mathlib jacobiSym, jacobiSym.mul_left, jacobiSym.mul_right, jacobiSym.quadratic_reciprocity (odd n>0 only) ; new for the values at 2, −1 and 0 and the characters of fundamental discriminants
needs: integer-ring.legendre-symbol
test: (2/15)=1 with 2 no square mod 15; (−4/p)=1 iff p≡1 mod 4; not: (a/n) is periodic in n with period |a| for all a.
from: cap:number-theory.kronecker-symbol

### integer-ring.garner-reconstruction
kind: constructor
statement: Pairwise coprime m_1..m_k (word-size primes): mixed radix x=x_1+x_2m_1+x_3m_1m_2+…, 0≤x_i<m_i, with precomputed inverses of partial products. Extending the list by one modulus keeps earlier digits. Choose |x|<M/2 for signed values.
as-functor: Inverse of ℤ/M→Πℤ/m_i, incremental in the list; entrywise on vectors.
why: 2·bound<M for correctness: the bound is an input to be proved
origin: derived principal-ideal-domains.chinese-remainder euclidean-domains-with-function.modular-inverse
compute: O(k²) word operations; product trees
engines: Sage: MultiModularBasis_base (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/multi_modular.pyx), CRT_basis, CRT_vectors (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; AbstractAlgebra: crt (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; PARI: chinese (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Nat.chineseRemainderOfList (the solution below the product) ; new for the mixed radix digits, their stability and signed values
needs: principal-ideal-domains.chinese-remainder euclidean-domains-with-function.modular-inverse integer-ring.primes
test: residues 2 mod 3, 3 mod 5: 8; signed −7; not: the result is right when |x|≥M/2.
from: cap:modular.multimodular-basis cap:modular.crt

### integer-ring.bernoulli-numbers
kind: constructor
statement: t/(e^t−1)=ΣB_nt^n/n!, B_1=−1/2, B_n=0 for odd n≥3; Σ_{k<m}k^n=(1/(n+1))ΣC(n+1,j)B_jm^{n+1−j}. von Staudt–Clausen: B_{2k}+Σ_{(p−1)|2k}1/p∈ℤ. B_n(x) polynomials.
as-functor: Sequence ℕ→ℚ, coefficient sequence in ℚ[[t]].
why: the sign of B_1 is a convention; the other one is +1/2
origin: native
compute: zeta values with the known denominator; power series
engines: Sage: bernoulli (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Nemo: bernoulli (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/Real.jl) ; PARI: bernfrac, bernpol (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Bernoulli (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: bernoulli (https://github.com/sympy/sympy/blob/master/sympy/functions/combinatorial/numbers.py)
formal: mathlib bernoulli ; bernoulli' ; bernoulliPowerSeries_mul_exp_sub_one
needs: power-series-rings.exponential-and-logarithm power-series-rings.inverse-of-series
test: B_2=1/6, B_12=−691/2730; not: B_n is an integer for even n.
from: cap:number-theory.bernoulli-numbers

### integer-ring.bernoulli-mod-p
kind: map
statement: p≥3 prime, 0≤k≤p−3 even: B_k∈ℤ_(p), reduced to F_p. p is regular iff none of B_2..B_{p−3} is 0 mod p, iff p∤h(ℚ(ζ_p)).
as-functor: Reduction ℤ_(p)→F_p on the points B_k.
why: k≤p−3: p divides the denominator of B_{p−1}
origin: native
compute: series inversion mod p, O(p log p) for all k; single k by a sum over a primitive root
engines: Sage: bernoulli_mod_p, bernoulli_mod_p_single (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/bernoulli_mod_p.pyx)
formal: new from bernoulli, Bernoulli.vonStaudt_clausen (denominators) and ZMod
needs: integer-ring.bernoulli-numbers local-rings.residue-field integer-ring.primitive-root
test: p=5: B_0=1,B_2=1/6≡1; 37 divides B_32; not: every prime is regular.
from: cap:number-theory.bernoulli-mod-p

### integer-ring.dedekind-sums
kind: map
statement: gcd(h,k)=1, k≠0: s(h,k)=Σ_{i=1}^{|k|}((i/k))((hi/k)), ((x))=x−⌊x⌋−1/2 for x∉ℤ, 0 otherwise. Depends on h mod k; s(−h,k)=−s(h,k); s(h,k)+s(k,h)=−1/4+(h/k+k/h+1/(hk))/12, h,k>0; 6k·s∈ℤ.
as-functor: Function on ℚ/ℤ: the class of h/k in lowest terms with k>0 ↦ s(h,k).
why: coprime: truth, reciprocity is stated for gcd(h,k)=1 (with d=gcd(h,k) the term 1/(hk) becomes d²/(hk)); k≠0 for the sum
origin: native
compute: Euclidean algorithm by reciprocity, O(log k) steps
engines: Sage: dedekind_sum (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; Nemo: dedekind_sum (https://github.com/Nemocas/Nemo.jl/blob/master/src/flint/fmpq.jl) ; PARI: sumdedekind (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: new from Int.fract and Finset.sum
needs: euclidean-domains-with-function.euclidean-algorithm ordered-fields.rounding
test: s(1,3)=1/18, s(1,2)=0; not: s(h,k)=s(k,h).
from: cap:number-theory.dedekind-sum

### integer-ring.expansion-period
kind: map
statement: q=a/d in lowest terms, base b≥2, d=d_0d_1 with d_0|b^∞, gcd(d_1,b)=1: the base-b expansion has preperiod min{s: d_0|b^s} and period length ord_{d_1}(b) (1 for d_1=1, digits 0).
as-functor: Function on ℚ/ℤ, depends only on the denominator.
why: gcd(d_1,b)=1 for the order to exist
origin: derived integer-ring.unit-group-mod-n unique-factorization-domains.coprime-parts
compute: multiplicative order
engines: Sage: period (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/continued_fraction.py) ; PARI: znorder (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: OrderMod (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib orderOf ; new (expansion)
needs: integer-ring.unit-group-mod-n unique-factorization-domains.coprime-parts integer-ring.digits
test: 1/7: period 6 in base 10; 1/12=0.08333…: preperiod 2, period 1; not: 1/11 has period 10.
from: cap:rationals.decimal-period

### integer-ring.random-integers
kind: map
statement: A sampler: (seed state, parameters)↦(value, new state), with a stated law on ℤ: uniform on [a,b), or P(n)∝1/max(1,|n|)²; rationals n/d from bounded n and d≥1. The law, not the algorithm, is the specification.
as-functor: A map from bit streams Ω→ℤ with prescribed push-forward measure; not a function of the parameters alone.
why: a<b; no uniform law on all of ℤ exists
origin: native
compute: rejection sampling for exact uniformity
engines: Sage: random_element (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx), random_element (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py) ; AbstractAlgebra: rand (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/julia/Integer.jl) ; PARI: random (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Random (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: randprime (https://github.com/sympy/sympy/blob/master/sympy/ntheory/generate.py)
formal: new from PMF (a sampler with prescribed push-forward law)
needs: integer-ring.integers
test: [0,3): each value with probability 1/3; not: (random 8-bit value) mod 3 is uniform.
from: cap:rings.random-sampling m:rings:random_element

### integer-ring.square-guards
kind: method
statement: The image of n↦n² on ℕ is a subset S⊂ℤ; k∈S iff k≥0 and ⌊√k⌋²=k, and then ⌊√k⌋ is the only root in ℕ. {z∈ℤ: z²≤B} is [−⌊√B⌋,⌊√B⌋] with 2⌊√B⌋+1 elements for B≥0 and empty for B<0; {z∈ℤ: z²≥B} is infinite. k is the square of a prime iff k∈S and this root is prime.
as-functor: subsets of ℤ; B≤B' gives an inclusion of the first family and the reverse inclusion of the second.
why: root in ℕ: in ℤ a square k>0 has two roots (truth).
origin: native
compute: integer square root by Newton iteration; primality of the root by integer-ring.is-prime.
engines: Sage: isqrt, is_square (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer.pyx) ; PARI: sqrtint, issquare (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Nat.sqrt, Int.sqrt, Nat.exists_mul_self, Int.exists_mul_self ; new for the interval {z : z²≤B} with its cardinality and squares of primes
needs: integer-ring.integer-roots integer-ring.is-prime 001.image
test: {z: z²≤10}={−3,…,3} has 7 elements, and 49 is the square of the prime 7. not: {z: z²≥10} is finite.
from: api:001-A66 leaf:001-r66
