# linear-recurring-sequences: Linear recurring sequences
objects: Sequences s: ℕ → M in an R-module with s_{n+d} = Σc_is_{n+i} for a monic polynomial f of degree d; shift registers with feedback polynomial and initial state.
morphisms: R[x]-module maps where x acts by the shift.
kind: existence
paired-with: the initial state of length d
equality: Equality of sequences.
forgets-to: 025.forget-to-abelian-groups
parallel-routes: none

### linear-recurring-sequences.sequence
kind: constructor
statement: From (f, initial state), generation of terms by recursion or by x^n mod f, closed form over a splitting field, solution module ≅ M^d by the initial state (free of rank d for M = R), sums, and for M an R-algebra also Hadamard products, again recurrent.
as-functor: Hom_R(R[x]/(f),M), contravariant in f under divisibility.
why: any commutative ring R with monic f; closed form Σp_i(n)α_i^n needs a field with enough roots
origin: native
compute: fast exponentiation in R[x]/(f)
engines: Sage: sage.crypto.lfsr lfsr_sequence (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.stream_cipher LFSRCipher.{connection_polynomial, initial_state}, sage.crypto.stream LFSRCryptosystem
formal: mathlib LinearRecurrence
needs: 022.quotient 025.hom-module
test: Fibonacci numbers for x²−x−1; not: n! satisfies a linear recurrence with constant coefficients.
from: cap:sequences.finite-differences cap:cryptography.classical-and-stream-ciphers; Sage names of the same operation: crypto.lfsr * crypto.stream_cipher LFSRCipher crypto.stream LFSRCryptosystem.* arith.misc differences

### linear-recurring-sequences.minimal-polynomial
kind: method
statement: Generator of the annihilator ideal, from 2d terms by Berlekamp–Massey, linear complexity, linear complexity profile; generating function numerator and denominator.
as-functor: Annihilator ideal natural for module maps.
why: a field, or PID quotient conditions, so that the annihilator is principal
origin: native
compute: Berlekamp–Massey
engines: Sage: sage.crypto.lfsr lfsr_connection_polynomial (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.matrix.berlekamp_massey berlekamp_massey (https://github.com/sagemath/sage/tree/10.9/src/sage/matrix)
formal: new Berlekamp–Massey
needs: linear-recurring-sequences.sequence
test: the minimal polynomial divides f; not: d terms suffice to determine a recurrence of order d.
from: cap:cryptography.classical-and-stream-ciphers cap:matrices.core-and-backends

### linear-recurring-sequences.period
kind: method
statement: With f the minimal polynomial of s over a finite field and f(0) ≠ 0 the least period equals the order of x in (R[x]/f)^×; over a finite ring with f(0) a unit that order is a period; maximal period q^d − 1 for primitive f; autocorrelation of m-sequences; decimation, shrinking generator as subsequence.
as-functor: Order invariant under conjugation.
why: finite ring gives eventual periodicity
origin: native
compute: factor q^d − 1
engines: Sage: sage.crypto.lfsr lfsr_autocorrelation (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.stream_cipher ShrinkingGeneratorCipher
formal: mathlib orderOf (order of an element of a monoid) ; new period of a recurring sequence and its equality with the order of x
needs: linear-recurring-sequences.minimal-polynomial
test: x³+x+1 over F_2 gives period 7; not: every irreducible polynomial over F_2 is primitive.
from: cap:cryptography.classical-and-stream-ciphers; Sage names of the same operation: crypto.stream_cipher * crypto.stream *

### linear-recurring-sequences.finite-differences
kind: method
statement: Δs(n) = s(n+1) − s(n), iterated difference table, Newton forward formula s(n) = ΣC(n,k)Δ^ks(0), polynomial sequences as kernel of Δ^{d+1}, summation as right inverse.
as-functor: R[x]-linear operator x − 1.
why: none for the operator; binomials are integers so no denominators occur
origin: derived 025.forget-to-abelian-groups combinatorial-numbers.finite-difference
compute: subtract successive terms
engines: Sage: sage.arith.misc differences (https://github.com/sagemath/sage/tree/10.9/src/sage/arith)
formal: mathlib fwdDiff, shift_eq_sum_fwdDiff_iter, sum_range_shift_eq_sum_fwdDiff_iter, Polynomial.fwdDiff_iter_eq_zero_of_degree_lt
needs: linear-recurring-sequences.sequence combinatorial-numbers.finite-difference 025.forget-to-abelian-groups
test: Δ² of n² is 2; not: Δ kills every bounded sequence.
from: cap:sequences.finite-differences
