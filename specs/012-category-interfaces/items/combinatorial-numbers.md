# combinatorial-numbers: Combinatorial numbers, polynomials and integer sequences
objects: Named functions N^r → Z (or into Z[q], Q[x]) and sequences a: N → R over a commutative ring R; each defined by a recursion, a generating function and a counted family.
morphisms: Sequences form the R-module R^N with shift; generating functions give ring isomorphisms onto power series.
kind: existence
paired-with: none
equality: Values; equality of sequences given by recurrences of finite order is decided on finitely many terms.
forgets-to: 025.forget-to-sets
parallel-routes: none

### combinatorial-numbers.factorial
kind: method
statement: n!, rising and falling factorials in a commutative ring, multifactorial n(n-k)(n-2k)…, subfactorial D_n = n!Σ(-1)^k/k!.
as-functor: n! = |Aut([n])|; falling factorial = |Inj(k,n)|.
why: none
origin: native
compute: exact
engines: Sage: sage.functions.other Function_factorial (https://github.com/sagemath/sage/tree/10.9/src/sage/functions), sage.arith.misc {factorial, rising_factorial, falling_factorial, subfactorial} (https://github.com/sagemath/sage/tree/10.9/src/sage/arith); GAP: Factorial (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd), NrDerangements
formal: mathlib Nat.factorial, Nat.descFactorial, Nat.ascFactorial, ascPochhammer, descPochhammer (commutative rings), numDerangements, numDerangements_sum, Nat.doubleFactorial ; new for the multifactorial with step k≥3
needs: 022.polynomial-ring
test: 0! = 1, D_4 = 9; not: n!!·(n-1)!! = (2n)!.
from: cap:combinatorics.factorial cap:functions.symbolic-and-special

### combinatorial-numbers.binomial
kind: method
statement: binom(x,m) = x(x-1)…(x-m+1)/m! for x in a binomial ring (torsion-free ring closed under it, such as Z, Z_p, Q-algebras), multinomials, Pascal recursion, p-adic valuation by Kummer.
as-functor: Polynomial functions Z → Z: free basis of integer-valued polynomials.
why: binomial ring: division by m! must be possible and unique
origin: native
compute: exact
engines: Sage: sage.arith.misc {binomial, multinomial} (https://github.com/sagemath/sage/tree/10.9/src/sage/arith), sage.functions.other Function_binomial (https://github.com/sagemath/sage/tree/10.9/src/sage/functions); GAP: Binomial (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: mathlib Nat.choose, BinomialRing, Ring.choose, Ring.choose_succ_succ, Nat.multinomial, multiplicity_choose, sub_one_mul_multiplicity_choose_eq_sub_sum_digits (Kummer)
needs: combinatorial-numbers.factorial
test: binom(-1,3) = -1; not: binom(x,2) makes sense in every commutative ring.
from: cap:combinatorics.binomial cap:functions.symbolic-and-special

### combinatorial-numbers.counting-numbers
kind: method
statement: Stirling numbers of both kinds, Lah, Bell, Catalan, Narayana, Eulerian numbers and polynomials, Euler numbers, Bernoulli numbers and polynomials, polygonal, Fibonacci and Lucas sequences U_n(P,Q), V_n(P,Q).
as-functor: Change-of-basis matrices between x^n, falling and rising factorials for Stirling and Lah.
why: none
origin: native
compute: exact recursions
engines: Sage: sage.combinat.combinat {stirling_number1, stirling_number2, lah_number, catalan_number, narayana_number, eulerian_number, eulerian_polynomial, euler_number, bernoulli_polynomial, polygonal_number, fibonacci, lucas_number1, lucas_number2} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/combinat.html); GAP: Stirling1 (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd), Stirling2, Fibonacci, Lucas, Bernoulli, Bell
formal: mathlib Nat.stirlingFirst, Nat.stirlingSecond, Nat.bell, catalan, bernoulli, Polynomial.bernoulli, Nat.fib ; new for Lah, Narayana, Eulerian, Euler and polygonal numbers and the Lucas sequences U_n, V_n
needs: combinatorial-numbers.binomial
test: Σ_kc(n,k) = n!; not: signed and unsigned first kind agree.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.combinat * combinat.combinat_cython *

### combinatorial-numbers.q-analogues
kind: method
statement: [n]_q, [n]_q!, Gaussian binomial, q-multinomial, q-Pochhammer, q-Catalan, (q,t)-Catalan, q-Stirling, q-Jordan, q-Bernoulli (Carlitz), subgroups of abelian p-groups; values at prime powers count flags over F_q.
as-functor: Specialization Z[q] → R; q = 1 recovers combinatorial-numbers.binomial.
why: none
origin: native
compute: exact polynomials
engines: Sage: sage.combinat.q_analogues {q_int, q_factorial, q_binomial, gaussian_binomial, q_multinomial, q_pochhammer, q_catalan_number, qt_catalan_number, q_stirling_number1, q_stirling_number2, q_jordan, q_subgroups_of_abelian_group, number_of_irreducible_polynomials} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/q_analogues.html), sage.combinat.q_bernoulli {q_bernoulli, q_bernoulli_polynomial} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/q_bernoulli.html)
formal: new
needs: 022.polynomial-ring
test: binom[4,2]_q = 1+q+2q²+q³+q⁴; not: q-binomials are symmetric under q ↦ -q.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.q_analogues * combinat.q_bernoulli *

### combinatorial-numbers.c-finite-sequences
kind: constructor
statement: The union over all monic f of linear-recurring-sequences.sequence for M = R: sequences with a_{n+d} = Σc_ia_{n+i} over a commutative ring: submodule stable under shift; ring under termwise and Cauchy product; generating function rational; closed form; order; periodicity mod m of binary recurrences; perfect powers in them.
as-functor: Linear recurrences with characteristic polynomial f ≅ Hom_R(R[x]/f,R); functor in f.
why: none
origin: native
compute: matrix powers
engines: Sage: sage.combinat.binary_recurrence_sequences BinaryRecurrenceSequence (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/binary_recurrence_sequences.html), sage.combinat.binary_recurrence_sequences BinaryRecurrenceSequence.{period, is_degenerate, is_geometric, is_arithmetic, is_quasigeometric, pthpowers}, sage.rings.cfinite_sequence {CFiniteSequence, CFiniteSequences} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib LinearRecurrence, LinearRecurrence.solSpace, LinearRecurrence.basis, LinearRecurrence.geom_sol_iff_root_charPoly (one fixed recurrence) ; new for the union over all recurrences, its two ring structures, rational generating functions and periodicity
needs: 022.polynomial-ring matrices-r.matrix linear-recurring-sequences.sequence
test: Fibonacci mod 10 has period 60; not: every sequence is C-finite.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.binary_recurrence_sequences * rings.cfinite_sequence *

### combinatorial-numbers.finite-difference
kind: method
statement: Δa_n = a_{n+1}-a_n on sequences in an abelian group, iterates Δ^k = Σ(-1)^{k-i}binom(k,i)shift^i; Newton expansion a_n = ΣΔ^ka_0binom(n,k); binomial transform.
as-functor: Endomorphism of the functor A ↦ A^N, natural in the abelian group A.
why: none
origin: native
compute: direct; finite sequences lose k terms
engines: Sage: sage.arith.misc differences (https://github.com/sagemath/sage/tree/10.9/src/sage/arith)
formal: mathlib fwdDiff, fwdDiff_iter_eq_sum_shift, shift_eq_sum_fwdDiff_iter (Newton expansion), fwdDiff_choose ; new for the binomial transform as an involution
needs: combinatorial-numbers.binomial 025.forget-to-abelian-groups
test: Δ² of n² is constant 2; not: Δ is injective.
from: cap:sequences.finite-differences

### combinatorial-numbers.sloane-sequences
kind: method
statement: Named integer sequences as functions with offset and domain (divisor functions, primes, lucky numbers, partitions, Recamán, matrix counts), each reducible to operations of other categories; lookup is an application.
as-functor: Functions N → Z.
why: none
origin: native
compute: each its own recursion
engines: Sage: sage.combinat.sloane_functions {SloaneSequence, RecurrenceSequence, RecurrenceSequence2, ExtremesOfPermanentsSequence, perm_mh} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sloane_functions.html)
formal: new
needs: combinatorial-numbers.counting-numbers
test: A000045 is Fibonacci; not: a finite prefix determines the sequence.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sloane_functions *

### combinatorial-numbers.generating-functions
kind: functor
statement: Ordinary: R^N ≅ R[[x]]; exponential for Q ⊆ R; Dirichlet; operations (sum, Cauchy product, Hadamard, composition) correspond to combinatorial constructions.
as-functor: Ring isomorphisms natural in R.
why: Q ⊆ R for the exponential one to be a ring isomorphism onto R[[x]]
origin: native
compute: truncated
engines: Sage: sage.rings.power_series_ring PowerSeriesRing (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib PowerSeries.mk (ordinary), ArithmeticFunction, LSeries_convolution' (Dirichlet) ; new for the exponential generating function as an isomorphism and for the Hadamard product
needs: 025.product
test: ogf of Catalan satisfies C = 1+xC²; not: the exponential series of a product of sequences is the product.
from: cap:power-series.formal-and-lazy

### combinatorial-numbers.special-sets
kind: decision
statement: Sidon sets (all sums distinct), sum-free, difference sets, T-sequences and base sequences, degree sequences (Erdős-Gallai) of graphs; enumeration for small parameters.
as-functor: Predicates on finite subsets, monotone for Sidon.
why: none
origin: native
compute: search
engines: Sage: sage.combinat.sidon_sets sidon_sets (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sidon_sets.html), sage.combinat.t_sequences {T_sequences_smallcases, is_T_sequences_set, base_sequences_construction} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/t_sequences.html), sage.combinat.degree_sequences DegreeSequences (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/degree_sequences.html)
formal: new
needs: graphs.graph
test: {1,2,5,7} is Sidon; not: {1,2,3} is Sidon.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sidon_sets * combinat.t_sequences * combinat.degree_sequences *
