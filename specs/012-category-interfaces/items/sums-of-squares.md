# sums-of-squares: Sums of squares
objects: Pairs (n,k) with n a natural number and k ≥ 1; the set R_k(n) of x ∈ Z^k with Σx_i² = n.
morphisms: The signed permutation group B_k acts; multiplication by a square; for k = 1, 2, 4, 8 composition identities multiply.
kind: existence
paired-with: a chosen solution, for example sorted non-negative
equality: Equality of vectors; orbits under B_k weaker.
forgets-to: 001.map
parallel-routes: none

### sums-of-squares.decision
kind: decision
statement: n > 0 is a sum of two squares iff primes ≡ 3 mod 4 occur to even power; three squares iff n ≠ 4^a(8b+7) (Legendre–Gauss); k ≥ 4 squares always (Lagrange); one square iff perfect square; over fields see quadratic spaces.
as-functor: Predicate stable under multiplication for k = 1, 2, 4, 8.
why: n > 0: 0 = 0²+0² has no prime factorisation; factorization is needed for two squares
origin: native
compute: factor n; power of 4 test
engines: Sage: sage.rings.sum_of_squares is_sum_of_two_squares_pyx (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.arith.misc sum_of_k_squares (https://github.com/sagemath/sage/tree/10.9/src/sage/arith)
formal: mathlib Nat.sum_four_squares | mathlib Nat.eq_sq_add_sq_iff
needs: quadratic-modules.diagonal
test: 7 is not a sum of three squares; not: the product of two sums of three squares is one (3·5 = 15).
from: cap:diophantine.sums-of-squares

### sums-of-squares.solution
kind: method
statement: When R_k(n) is nonempty, an explicit element with entries sorted: k = 1 by integer square root, k = 2 from Cornacchia's algorithm or gcd in Gaussian integers, k = 3 by subtracting a square until a sum of two squares is left, k = 4 by the same or Hurwitz quaternions, k ≥ 5 by padding a four-square solution with zeros.
as-functor: Partial section of the norm map.
why: finite search bounded by √n
origin: native
compute: Cornacchia; random reduction to primes for k = 3, 4
engines: Sage: sage.rings.sum_of_squares {two_squares_pyx, three_squares_pyx, four_squares_pyx} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.arith.misc {two_squares, three_squares, four_squares, sum_of_k_squares} (https://github.com/sagemath/sage/tree/10.9/src/sage/arith)
formal: mathlib Nat.sum_four_squares (existence for k = 4), Nat.eq_sq_add_sq_iff (criterion for k = 2) ; new the explicit solutions for each k
needs: sums-of-squares.decision
test: 106 = 5² + 9²; not: representations by two squares are unique up to order (65 = 1+64 = 16+49).
from: cap:diophantine.sums-of-squares; Sage names of the same operation: rings.sum_of_squares *

### sums-of-squares.count
kind: method
statement: r_k(n) = |R_k(n)|: for n ≥ 1 r_2(n) = 4Σ_{d|n}χ_{−4}(d), r_4(n) = 8Σ_{d|n,4∤d} d, and r_k(0) = 1; generating function θ^k, a modular form of weight k/2 on Γ_1(4).
as-functor: Coefficients of the theta series of the lattice Z^k.
why: finite since the form is positive definite
origin: native
compute: divisor sums or lattice enumeration
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.representationNumber, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.coeff_thetaSeries (theta series of an integral lattice) ; mathlib jacobiTheta ; new the formulas for r_2 and r_4 and modularity on Γ_1(4)
needs: sums-of-squares.decision modular-forms.special-forms
test: r_2(5) = 8; not: r_3(n) is a divisor sum multiplicative up to a constant.
from: none
