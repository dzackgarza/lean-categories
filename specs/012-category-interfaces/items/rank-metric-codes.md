# rank-metric-codes: Rank metric codes
objects: F_{q^m}-linear subspaces C of F_{q^m}^n with weight the F_q-rank of the entries; more generally F_q-subspaces of m×n matrices with distance rank(A−B).
morphisms: Isometries: right multiplication by GL_n(F_q) and scalars, with field automorphisms; transposition for matrix codes when m = n.
kind: existence
paired-with: a basis of F_{q^m} over F_q identifies vectors with matrices
equality: Equality of subspaces.
forgets-to: linear-codes.linear-code
parallel-routes: q-analogues of codes; q-matroids

### rank-metric-codes.rank-metric
kind: method
statement: Rank weight and support of a vector, matrix representation and its inverse, distance, minimum rank distance, Singleton type bound k ≤ n − d + 1 for n ≤ m, nearest neighbour decoding.
as-functor: Isometry invariants.
why: finite extension degree m gives finite matrices
origin: native
compute: rank computation over F_q
engines: Sage: sage.coding.linear_rank_metric {LinearRankMetricCode, rank_weight, rank_distance, to_matrix_representation, from_matrix_representation} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/linear_rank_metric.html), sage.coding.linear_rank_metric AbstractLinearRankMetricCode.{minimum_distance, rank_support_of_vector}
formal: mathlib Matrix.rank (the weight) ; new for the metric, minimum distance and the bound
needs: linear-codes.linear-code matrices-r.matrix
test: rank weight ≤ Hamming weight; not: monomial scalings by F_{q^m} per coordinate preserve rank weight.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.linear_rank_metric *

### rank-metric-codes.gabidulin
kind: constructor
statement: Evaluation of q-polynomials of q-degree less than k at F_q-independent points; maximum rank distance n − k + 1; dual code again of this type; decoding by the Gao type algorithm with Ore polynomials.
as-functor: Functor on independent families in F_{q^m} with F_q-linear changes.
why: n ≤ m for independence; a generator of the Galois group
origin: native
compute: skew Euclidean algorithm
engines: Sage: sage.coding.gabidulin_code {GabidulinCode, GabidulinGaoDecoder, GabidulinPolynomialEvaluationEncoder} (https://doc.sagemath.org/html/en/reference/coding/sage/coding/gabidulin_code.html), sage.coding.gabidulin_code GabidulinCode.{dual_code, evaluation_points, twisting_homomorphism}
formal: new
needs: rank-metric-codes.rank-metric ore-modules.object
test: the minimum rank distance is n−k+1; not: evaluation points may be F_q-dependent.
from: cap:recon-coding.documented-source-families; Sage names of the same operation: coding.gabidulin_code *
