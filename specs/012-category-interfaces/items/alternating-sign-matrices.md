# alternating-sign-matrices: Alternating sign matrices, plane partitions and triangular arrays
objects: Alternating sign matrices of size n; plane partitions (finite order ideals of N³); Gelfand-Tsetlin patterns; each a finite set with lattice structure for bounded size.
morphisms: Order relations of the lattices listed; symmetry group actions.
kind: existence
paired-with: none
equality: Equality of arrays.
forgets-to: matrices-r.matrix 008.poset
parallel-routes: none

### alternating-sign-matrices.asm
kind: constructor
statement: n×n matrices with entries 0,±1, line sums 1, alternating signs; count Π_{k<n}(3k+1)!/(n+k)!; from height function, corner sums, monotone triangle, contre-tableau.
as-functor: Contains permutation matrices; MacNeille completion of Bruhat order on S_n.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.alternating_sign_matrix {AlternatingSignMatrix, AlternatingSignMatrices} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/alternating_sign_matrix.html), sage.combinat.alternating_sign_matrix AlternatingSignMatrix.{height_function, corner_sum_matrix, to_monotone_triangle, number_of_inversions, is_permutation, left_key}, sage.combinat.alternating_sign_matrix AlternatingSignMatrices.{lattice, from_height_function}; Macaulay2: isPartialASM (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/MatrixSchubert.m2)
formal: new
needs: matrices-r.matrix permutations.bruhat-and-weak
test: 7 for n = 3; not: every ASM is invertible over Z.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.alternating_sign_matrix *

### alternating-sign-matrices.six-vertex-and-loops
kind: comparison
statement: ASM(n) ≅ six-vertex configurations with domain wall boundary ≅ fully packed loops; link patterns; gyration and its orbits; general rectangular ice with boundary conditions, energy and partition function.
as-functor: Bijections; gyration rotates link patterns (Wieland).
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.six_vertex_model {SixVertexModel, SixVertexConfiguration} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/six_vertex_model.html), sage.combinat.fully_packed_loop {FullyPackedLoop, FullyPackedLoops} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/fully_packed_loop.html), sage.combinat.fully_packed_loop FullyPackedLoop.{gyration, link_pattern}, sage.combinat.alternating_sign_matrix AlternatingSignMatrix.{gyration, link_pattern} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/alternating_sign_matrix.html)
formal: new
needs: alternating-sign-matrices.asm set-partitions.perfect-matchings
test: link patterns are noncrossing matchings of 2n; not: gyration has order 2 always.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.six_vertex_model * combinat.fully_packed_loop *

### alternating-sign-matrices.plane-partitions
kind: constructor
statement: In a box a×b×c: Π(i+j+k-1)/(i+j+k-2); generating function Π(1-q^n)^{-n} without box; ten symmetry classes (symmetric, cyclic, complementary, transpose-complementary and combinations) with counts; tableaux of three directions; lozenge tilings.
as-functor: Distributive lattice J([a]×[b]×[c]); S_3 permutes the boxes a×b×c with their lattices, so the permutations fixing (a,b,c) and the order-reversing complement act on one box.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.plane_partition {PlanePartition, PlanePartitions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/plane_partition.html), sage.combinat.plane_partition PlanePartition.{complement, transpose, cyclically_rotate, is_TSSCPP, is_TSPP, to_order_ideal}, sage.combinat.plane_partition PlanePartitions_box.generating_series
formal: new
needs: 008.poset
test: 20 in a 2×2×2 box; not: TSSCPP exist in odd boxes.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.plane_partition *

### alternating-sign-matrices.gelfand-tsetlin
kind: constructor
statement: Triangular arrays x_{i,j} with interlacing; top row λ ↔ SSYT(λ) with entries ≤ n; strict ones ↔ monotone triangles; boxed, circled, special entries; Tokuyama's formula; Bender-Knuth.
as-functor: Lattice points of a polytope; functor of restriction GL_n ↓ GL_{n-1}.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.gelfand_tsetlin_patterns {GelfandTsetlinPattern, GelfandTsetlinPatterns} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/gelfand_tsetlin_patterns.html), sage.combinat.gelfand_tsetlin_patterns GelfandTsetlinPattern.{to_tableau, weight, Tokuyama_coefficient, is_strict, bender_knuth_involution}
formal: new
needs: young-tableaux.semistandard
test: top row (2,1,0): 8; not: strict with top row (2,1,0): 8 (there are 7).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.gelfand_tsetlin_patterns *

### alternating-sign-matrices.asm-varieties
kind: constructor
statement: Matrix Schubert and ASM varieties: ideals of rank conditions from corner sums (Fulton generators, essential set); antidiagonal initial ideal; codimension; regularity.
as-functor: Order-preserving from the ASM lattice (Bruhat order on permutations, identity least) to ideals; sums of ideals ↔ joins.
why: none
origin: native
compute: Gröbner bases
engines: Macaulay2: schubertDeterminantalIdeal (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/MatrixSchubert.m2), antiDiagInit, schubertRegularity
formal: new
needs: alternating-sign-matrices.asm 047.ideal schubert-polynomials.schubert
test: w = 132 gives the ideal (x_11x_22-x_12x_21); not: ASM ideals are prime for all ASM.
from: none

### alternating-sign-matrices.y-systems
kind: method
statement: Sine-Gordon and reduced Sine-Gordon Y-systems from continued fraction data (Nakanishi-Stella): intervals, triangulation of a polygon, periodicity.
as-functor: Object in the finite sequence n_1..n_F.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.sine_gordon SineGordonYsystem (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sine_gordon.html)
formal: new
needs: cluster-algebras.from-geometry
test: the solutions of Y(u+1)·Y(u−1)=1 have period 4; not: the solutions of Y(u+1)·Y(u−1)=(1+Y(u))² are periodic (from 1,1 they grow: 4, 25).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sine_gordon *
