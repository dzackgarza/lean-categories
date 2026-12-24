# hadamard-matrices: Hadamard, conference and weighing matrices
objects: Square matrices H of order n with entries ±1 and H Hᵀ = n·I; more generally weighing matrices W with entries 0, ±1 and W Wᵀ = k·I; row and column index sets are finite and ordered or unordered.
morphisms: Hadamard equivalences: pairs of signed permutations (P,Q) with P H Q^{-1} = H'.
kind: existence
paired-with: normalization is a chosen representative
equality: Matrix equality; Hadamard equivalence is weaker.
forgets-to: matrices-r.matrix
parallel-routes: symmetric designs 2-(4m−1,2m−1,m−1) after normalization

### hadamard-matrices.hadamard
kind: decision
statement: Test H Hᵀ = nI; determinant bound |det| = n^{n/2} attains Hadamard's inequality; order 1, 2 or divisible by 4; normalization of first row and column; tensor product of Hadamard matrices is Hadamard; equivalence test.
as-functor: Groupoid of signed permutation pairs; symmetric monoidal under Kronecker product.
why: order is finite because the identity involves finite row sums
origin: native
compute: multiply; equivalence through a graph on 4n vertices
engines: Sage: sage.combinat.matrices.hadamard_matrix {is_hadamard_matrix, normalise_hadamard} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/matrices/hadamard_matrix.html)
formal: mathlib Matrix.kroneckerMap | mathlib Matrix.det
needs: matrices-r.matrix
test: [[1,1],[1,−1]] is Hadamard; not: a Hadamard matrix of order 6 exists.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.matrices.hadamard_matrix * combinat.matrices.hadamard_matrix_test *

### hadamard-matrices.constructions
kind: constructor
statement: Sylvester, Paley I (q ≡ 3 mod 4, order q+1) and II (q ≡ 1 mod 4, order 2(q+1)), Williamson and Goethals–Seidel arrays, Turyn type, Miyamoto, Cooper–Wallis, Spence, difference-set constructions; whether every order 4m occurs is an open problem.
as-functor: Partial functions on orders; no uniform functor.
why: finite field input in Paley
origin: native
compute: choose a construction by order
engines: Sage: sage.combinat.matrices.hadamard_matrix {hadamard_matrix, hadamard_matrix_paleyI, hadamard_matrix_paleyII, williamson_type_quadruples_smallcases, hadamard_matrix_miyamoto_construction, hadamard_matrix_spence_construction, hadamard_matrix_turyn_type, hadamard_matrix_from_sds} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/matrices/hadamard_matrix.html); GAP GUAVA: HadamardMat (https://github.com/gap-packages/guava/blob/f2a40ef543dcf0af9973237ba3746376c15639a2/lib/matrices.gd)
formal: mathlib Matrix.IsHadamard, Matrix.IsHadamard.kronecker (Sylvester's product), Matrix.IsHadamard.four_dvd_card ; new for the other constructions
needs: hadamard-matrices.hadamard
test: Paley I with q = 11 gives order 12; not: every known construction of order n gives an equivalent matrix.
from: cap:combinatorics.enumeration-and-structures

### hadamard-matrices.skew-and-regular
kind: constructor
statement: Skew type H = S + I with Sᵀ = −S, symmetric with constant diagonal and constant row sum (order a square), amicable pairs H Kᵀ = K Hᵀ, good matrices.
as-functor: On isomorphisms only: skew type is preserved by simultaneous signed permutations H ↦ PHPᵀ, constant diagonal with constant row sum by simultaneous permutations, amicability by one pair (P,Q) applied to both matrices.
why: finite order
origin: native
compute: block constructions
engines: Sage: sage.combinat.matrices.hadamard_matrix {skew_hadamard_matrix, is_skew_hadamard_matrix, regular_symmetric_hadamard_matrix_with_constant_diagonal, amicable_hadamard_matrices, are_amicable_hadamard_matrices} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/matrices/hadamard_matrix.html)
formal: mathlib Matrix.IsHadamard.card_eq_mul_star_of_const_col_sum (constant column sum s gives order s²) ; new for skew type, amicable pairs and good matrices
needs: hadamard-matrices.hadamard
test: a regular Hadamard matrix has order a perfect square; not: skewness is preserved by arbitrary Hadamard equivalence.
from: cap:combinatorics.enumeration-and-structures

### hadamard-matrices.conference-matrices
kind: constructor
statement: C of order n ≥ 2 with zero diagonal, ±1 elsewhere and C Cᵀ = (n−1)I; symmetric ones have n ≡ 2 mod 4 and n−1 a sum of two squares; Paley construction from quadratic characters; relation to strongly regular graphs.
as-functor: Groupoid of pairs of signed permutations with the same underlying permutation (the zero diagonal is kept); symmetry is kept by simultaneous ones C ↦ PCPᵀ.
why: finite order
origin: native
compute: quadratic residue matrix bordered by ones
engines: Sage: sage.combinat.matrices.hadamard_matrix {symmetric_conference_matrix, symmetric_conference_matrix_paley, hadamard_matrix_from_symmetric_conference_matrix} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/matrices/hadamard_matrix.html)
formal: new
needs: hadamard-matrices.hadamard
test: order 6 from q = 5; not: a symmetric conference matrix of order 22 exists.
from: cap:combinatorics.enumeration-and-structures

### hadamard-matrices.designs
kind: comparison
statement: Deleting the first row and column of a normalized matrix of order 4m, m ≥ 2, and replacing −1 by 0 gives the incidence matrix of a 2-(4m−1,2m−1,m−1) design; the 4m columns as points with, for each row but the first, the set of its +1 columns and the complement as blocks give a 3-(4m,2m,m−1) design.
as-functor: Functor from normalized matrices with pairs of permutations fixing the first row and first column (no signs) to designs with isomorphisms.
why: finite counts
origin: native
compute: replace −1 by 0
engines: Sage: sage.combinat.designs.block_design {HadamardDesign, Hadamard3Design} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/block_design.html)
formal: new
needs: hadamard-matrices.hadamard incidence-structures.t-designs
test: order 8 gives the Fano plane; not: the design determines the matrix without choosing a normalization.
from: cap:combinatorics.enumeration-and-structures

### hadamard-matrices.weighing-matrices
kind: decision
statement: W(n,k): square W of order n with entries 0, ±1 and WWᵀ = kI, 1 ≤ k ≤ n; then WᵀW = kI. Necessary: for odd n, k is a square and (n−k)² − (n−k) ≥ n−1; for n ≡ 2 mod 4, k is a sum of two squares. k = n is Hadamard, k = n−1 with zero diagonal is a conference matrix.
as-functor: Groupoid under pairs of signed permutations (P,Q), W ↦ PWQ^-1; Kronecker product W(n,k) × W(m,l) → W(nm,kl) is monoidal.
why: finite order: matrix products; the parity conditions: truth, W(4,3) exists though 3 is not a square
origin: native
compute: multiply out
engines: none
formal: mathlib Matrix.IsHadamard, Matrix.IsHadamard.of_mul_conjTranspose (the case k=n) ; new for k<n and the necessary conditions
needs: hadamard-matrices.hadamard
test: W(4,3) exists; not: W(3,2) exists.
from: none
