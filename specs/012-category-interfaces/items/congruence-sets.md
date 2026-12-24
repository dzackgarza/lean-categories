# congruence-sets: Eventually periodic sets of integers
objects: a subset S⊆ℤ for which N≥1 and B exist with (x∈S⇔x+N∈S) for all x≥B and for all x≤−B. These are the finite Boolean combinations of residue classes, half-lines and points, equivalently the sets definable by linear inequalities and congruences with quantifiers. Subsets of ℕ are the case S⊆ℕ.
morphisms: inclusions; affine maps x↦ax+b act by congruence-sets.affine-image and congruence-sets.affine-preimage.
kind: existence (N and B exist; the least ones are computed in congruence-sets.normal-form)
paired-with: none
equality: equality of subsets, decidable through normal forms. Equality up to a finite set: congruence-sets.almost-equal. Bijectivity is only finite against countable.
forgets-to: congruence-sets.to-subobjects, congruence-sets.enumerate (chosen enumeration)
parallel-routes: congruence-sets→046→Sets and congruence-sets→006→Sets (domain): `cell congruence-sets.enumerate` (the enumeration is a bijection onto the same set)

### congruence-sets.progression
kind: constructor
statement: {a+jd : 0≤j<n} for d≠0, n∈ℕ∪{∞}; the two-sided a+dℤ (residue class of a mod |d|); half-lines [a,∞), (−∞,a]. In terms of bounds: {a+jd : j≥0, a+jd<b} for d>0, with n=⌈(b−a)/d⌉ if b>a and 0 otherwise.
as-functor: image of [n], ℕ or ℤ under j↦a+jd.
why: d≠0: for d=0 the map j↦a is not injective and the image is {a} or ∅.
origin: native
compute: membership: d|(x−a) and bounds; cardinality n; listing in order of j.
engines: Sage: IntegerRange IntegerRangeFinite IntegerRangeInfinite IntegerRangeFromMiddle (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/integer_range.py) ; SymPy: Range (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/fancysets.py)
formal: mathlib Int.ModEq, Set.range, Finset.range
needs: 001.image 001.number-sets
test: a=1,b=10,d=3 gives {1,4,7}. not: it contains 10.
from: cap:sets.integer-progressions m:sets:IntegerRange m:sets:IntegerRangeEmpty m:sets:IntegerRangeFinite m:sets:IntegerRangeFromMiddle m:sets:IntegerRangeInfinite ; survey 1.10

### congruence-sets.normal-form
kind: method
statement: S is given uniquely by the least N, the periodic sets P_+,P_-⊆ℤ/N with S=P_+ for x≫0 and S=P_- for x≪0, and the finite set of exceptions E=S Δ ((P_+∩[0,∞))∪(P_-∩(−∞,0))), N least with both P_± unions of classes mod N.
as-functor: a bijection between objects and such data (N,P_+,P_-,E).
why: finite exceptions: {n!} differs from every periodic set by an infinite set.
origin: native
compute: from any presentation: common multiple of the moduli, then the least divisor N for which both P_± are invariant.
engines: none
formal: new ; mathlib Nat.isSemilinearSet_iff_ultimately_periodic, FirstOrder.Language.presburger.definable₁_iff_ultimately_periodic (the objects for S⊆ℕ: semilinear, ultimately periodic, Presburger definable agree)
needs: congruence-sets.progression
test: {x≡0 or 2 mod 4} has N=2. not: the presentation by a union of residue classes is unique.
from: none ; survey 1.10

### congruence-sets.boolean-operations
kind: universal
statement: Unions, intersections, complements and differences of objects are objects. For classes: (a+mℤ)∩(b+nℤ) is empty if gcd(m,n)∤a−b, and one class mod lcm(m,n) otherwise.
as-functor: Boolean subalgebra of P(ℤ); restriction of the operations of 006.
why: finite operations: {n! : n∈ℕ} is a countable union of points and not eventually periodic.
origin: native
compute: bring to a common N and combine tables; the intersection of two classes by the extended Euclidean algorithm.
engines: none
formal: mathlib IsSemilinearSet.union, IsSemilinearSet.inter, IsSemilinearSet.compl, Int.modEq_and_modEq_iff_modEq_lcm, Nat.chineseRemainder'
needs: congruence-sets.normal-form 006.to-boolean-algebras
test: (1+4ℤ)∩(2+3ℤ)=5+12ℤ. not: (1+4ℤ)∩(2+6ℤ) is a residue class (it is empty).
from: none ; survey 1.10

### congruence-sets.to-subobjects
kind: functor
statement: S↦(S⊆ℤ), and S⊆ℕ↦(S⊆ℕ); x∈S, S=∅, S finite, S⊆S', S cofinite are decided from normal forms.
as-functor: injective, order preserving and reflecting, compatible with finite Boolean operations.
why: the decisions use the normal form: membership in an arbitrary subset of ℤ is undecidable (computability).
origin: native
compute: x∈S by reduction mod N, comparison with 0 and lookup in E.
engines: Sage: IntegerRange (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/integer_range.py)
formal: mathlib IsSemilinearSet (predicate on Set ℤ and Set ℕ) ; new for the decisions from normal forms
needs: congruence-sets.normal-form 006.contains
test: 10^{100}∈1+3ℕ. not: the set of squares is an object.
from: none ; survey 1.10

### congruence-sets.enumerate
kind: method
statement: S∩ℕ (or S bounded below) has the increasing enumeration k↦ the k-th element; S bounded above and not below has the decreasing one; S unbounded on both sides uses the order of 046.integers-traversal. |S| is finite iff P_+=P_-=∅.
as-functor: a section of the forgetful map on enumerated sets for each S; an inclusion S⊆S' does not preserve positions.
why: infinite sets have no last element, so the traversal starts at the bounded side or at 0.
origin: native
compute: closed formula from counts per period: rank and k-th element in O(N+|E|) operations.
engines: Sage: rank __getitem__ cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/integer_range.py) ; SymPy: Range (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/fancysets.py)
formal: mathlib Nat.nth, Nat.count, Nat.nth_eq_orderIsoOfNat (S∩ℕ) ; new for S bounded above or unbounded on both sides
needs: congruence-sets.normal-form 046.enumeration 046.integers-traversal
test: position 5 (from 0) of 2+3ℕ is 17. not: S⊆S' preserves positions (4ℕ⊂2ℕ: 4 has positions 1 and 2).
from: none ; survey 1.10

### congruence-sets.affine-image
kind: functor
statement: For f(x)=ax+b: f(S)={ax+b : x∈S} is an object; f(ℤ)=b+aℤ for a≠0 and {b} for a=0. f(r+Nℤ)=(ar+b)+aNℤ for a≠0. Affine maps compose by (a',b')(a,b)=(a'a,a'b+b') and are equal iff (a,b)=(a',b').
as-functor: from the monoid of affine maps to monotone maps of the object poset; f(S∪T)=f(S)∪f(T), and f(S∩T)=f(S)∩f(T) for a≠0.
why: a≠0 for intersections: a=0 sends disjoint nonempty sets to the same point.
origin: native
compute: total on normal forms, new modulus |a|N.
engines: none
formal: mathlib IsSemilinearSet.image, IsSemilinearSet.vadd (image under x↦ax and translation) ; new for the formula on classes
needs: congruence-sets.normal-form 006.direct-image
test: 3x+2 sends 1+2ℤ to 5+6ℤ. not: 3x+2 sends ℤ onto ℤ.
from: api:001-A63 leaf:001-r63 ; survey 1.10

### congruence-sets.affine-preimage
kind: functor
statement: f^{-1}(S)={x : ax+b∈S} is an object; for a class: {x : ax≡r−b mod n} is empty unless g=gcd(a,n)|r−b, and then one class mod n/g. For a=0 it is ℤ or ∅.
as-functor: contravariant, Boolean homomorphism; f_! ⊣ f^*.
why: none
origin: native
compute: extended Euclidean algorithm.
engines: none
formal: mathlib IsSemilinearSet.preimage (preimage under x↦ax), Int.ModEq.cancel_left_div_gcd (uniqueness mod n/g) ; new for solvability iff g divides r−b
needs: congruence-sets.affine-image 006.preimage
test: {x : 4x≡2 mod 6}=2+3ℤ. not: {x : 4x≡1 mod 6} is nonempty.
from: none ; survey 1.10

### congruence-sets.almost-equal
kind: comparison
statement: S≈S' iff SΔS' is finite iff (P_+,P_-)=(P'_+,P'_-). It is a congruence for the Boolean operations; classes are the pairs of periodic sets.
as-functor: quotient of the Boolean algebra by the ideal of finite sets.
why: finite differences: with countable differences any two objects would be equivalent.
origin: native
compute: compare normal forms.
engines: none
formal: new ; mathlib Filter.cofinite (S and S' equal eventually along it iff SΔS' is finite)
needs: congruence-sets.normal-form congruence-sets.boolean-operations
test: 2ℤ∪{1}≈2ℤ. not: 2ℕ≈2ℤ.
from: none ; survey 1.10

### congruence-sets.natural-density
kind: method
statement: d(S)=lim_{n→∞}|S∩[0,n)|/n=|P_+|/N; additive on disjoint sets, invariant under ≈ and translation.
as-functor: finitely additive measure on the Boolean algebra S⊆ℕ with values in ℚ∩[0,1].
why: none
origin: native
compute: count of residues.
engines: none
formal: new from Finset.card and Filter.Tendsto
needs: congruence-sets.normal-form
test: d(a+mℤ)=1/m. not: d is countably additive (points have density 0, ℕ has 1).
from: none ; survey 1.10

### congruence-sets.prime-subset
kind: constructor
statement: For an eventually periodic S and finite F: the set of primes (ℙ∩S)ΔF with F⊆ℙ. Presentation: modulus m, residues R⊆(ℤ/m)^×, finite exceptions; a class not prime to m contains at most one prime.
as-functor: S↦ℙ∩S is a Boolean homomorphism P(ℤ)→P(ℙ).
why: finite F: with F arbitrary every set of primes would occur, and membership would not be computable.
origin: native
compute: membership by a primality test and a residue; listing by a sieve; the k-th element by search.
engines: Sage: Primes congruence_classes included excluded include exclude (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/primes.py)
formal: mathlib Nat.Primes, Nat.Prime, Nat.nth
needs: congruence-sets.boolean-operations 006.from-predicate
test: the primes ≡1 mod 4 begin 5,13,17,29. not: the primes ≡2 mod 4 are infinitely many.
from: cap:sets.prime-subsets m:sets:Primes m:sets:congruence_classes m:sets:include m:sets:included m:sets:exclude m:sets:excluded ; survey 1.10, Mathlib.Data.Nat.Prime.Defs

### congruence-sets.prime-subset-operations
kind: universal
statement: Complement in ℙ, union, intersection of such sets are such sets, with common modulus lcm. (ℙ∩S)ΔF is finite iff R=∅, cofinite in ℙ iff R=(ℤ/m)^×; two are almost equal iff their R agree modulo the common modulus.
as-functor: Boolean subalgebra of P(ℙ).
why: the direction from almost equal to equal R uses that every class prime to m contains infinitely many primes (Dirichlet; truth).
origin: native
compute: tables mod lcm; exceptions by primality tests of the finitely many candidates.
engines: Sage: complement_in_primes union intersection is_empty is_finite is_cofinite is_almost_equal is_subset is_disjoint (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/primes.py)
formal: mathlib Nat.infinite_setOfPred_prime_and_eq_mod
needs: congruence-sets.prime-subset
test: complement of {p≡1 mod 4} is {2}∪{p≡3 mod 4}. not: {p≡1 mod 4} and {p≡1 mod 8} are almost equal.
from: m:sets:complement_in_primes m:sets:is_cofinite m:sets:is_almost_equal ; survey 1.10

### congruence-sets.prime-density
kind: method
statement: The density of (ℙ∩S)ΔF in ℙ is |R|/φ(m), for lim_{x→∞} of the proportion among primes ≤x, and also for the Dirichlet density.
as-functor: finitely additive, invariant under finite changes, values in ℚ∩[0,1].
why: existence of the limit uses the prime number theorem in progressions (truth).
origin: native
compute: φ(m) from the factorization of m.
engines: Sage: density (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/primes.py)
formal: mathlib Nat.isEquivalent_card_prime_modEq (number of primes ≤x in one class prime to q) ; new for finite unions, proportions and the Dirichlet density
needs: congruence-sets.prime-subset-operations
test: density of {p≡1 mod 4} is 1/2. not: density 0 implies empty ({2}).
from: m:sets:density ; survey 1.10

### congruence-sets.prime-factor-support
kind: method
statement: primeFactors:ℕ_{>0}→P_fin(ℙ), n↦{p : p|n}, and v:ℕ_{>0}×ℙ→ℕ, v_p(n)=max{k : p^k|n}; n=∏p^{v_p(n)}. As a map to finitely supported functions it is a bijection ℕ_{>0}≅ℕ^{(ℙ)} taking product to sum. For ℤ∖0: (sign, v). These are the sets underlying the factorization of the ring ℤ.
as-functor: supp(mn)=supp(m)∪supp(n); divisibility corresponds to the pointwise order.
why: n>0: every p divides 0, so the support of 0 is infinite.
origin: derived unique-factorization-domains.prime-divisor-support unique-factorization-domains.multiplicity
compute: integer factorization, no polynomial-time algorithm known.
engines: Sage: factor prime_divisors valuation is_prime (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py)
formal: mathlib Nat.primeFactors, Nat.factorizationEquiv, Nat.factorization_mul, Nat.primeFactors_mul, Nat.factorization_le_iff_dvd ; new for ℤ∖0 with the sign
needs: 001.finitely-supported-functions 001.finite-subsets congruence-sets.prime-subset
test: 360 has support {2,3,5} and exponents 3,2,1. not: v_p(m+n)=v_p(m)+v_p(n).
from: api:001-A38 leaf:001-r38 api:001-A39 leaf:001-r39 ; survey 1.10
