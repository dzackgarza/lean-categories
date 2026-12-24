# boolean-functions: Boolean and vectorial Boolean functions
objects: Functions F: V → W between finite-dimensional F_2-vector spaces; case W = F_2 of Boolean functions f: F_2^n → F_2; S-boxes as F: F_2^m → F_2^n, also over fields of characteristic 2.
morphisms: Affine equivalence F' = A_2∘F∘A_1 with affine bijections, extended affine by adding an affine map, CCZ by affine maps of graphs.
kind: existence
paired-with: coordinates and lookup tables fix bases
equality: Equality of functions; the equivalences above are weaker.
forgets-to: 001.map
parallel-routes: none (algebraic normal form and univariate polynomial are two presentations in boolean-functions.function)

### boolean-functions.function
kind: constructor
statement: From a truth table, algebraic normal form, polynomial over F_{2^n} (interpolation), or component data; evaluation; bits to integers in a stated order; permutation, balancedness, fixed points, involution, inverse.
as-functor: Hom functor of finite sets with linear structure on both sides.
why: finite domain for tables
origin: native
compute: Möbius transform, Lagrange interpolation
engines: Sage: sage.crypto.boolean_function BooleanFunction (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.sbox SBox, sage.crypto.boolean_function BooleanFunction.{truth_table, algebraic_normal_form, is_balanced}, sage.crypto.sbox SBox.{interpolation_polynomial, is_permutation, inverse, fixed_points, is_involution, component_function, polynomials}
formal: mathlib MvPolynomial.R, MvPolynomial.evalᵢ, MvPolynomial.ker_evalₗ, MvPolynomial.range_evalᵢ (every function K^n→K is one reduced polynomial; K=ZMod 2 is the algebraic normal form), Lagrange.interpolate (over 𝔽_{2^n}) ; new for truth tables, bit order and component data
needs: 001.map 022.quotient
test: there are 2^{2^n} Boolean functions in n variables; not: every permutation of F_2^n is affine for n ≥ 3.
from: cap:cryptography.sboxes-and-boolean-functions; Sage names of the same operation: crypto.boolean_function * crypto.sbox *

### boolean-functions.algebraic-degree
kind: method
statement: Degree of the ANF, minimum and maximum degree over components, algebraic immunity as least degree of a non-zero annihilator of f or f+1, annihilators of given degree.
as-functor: Affine invariant.
why: finite n
origin: native
compute: linear algebra on monomials of bounded degree
engines: Sage: sage.crypto.boolean_function BooleanFunction.{algebraic_degree, algebraic_immunity, annihilator} (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.sbox SBox.{max_degree, min_degree}
formal: new, from MvPolynomial.totalDegree on MvPolynomial.R ; new for degrees of components and the algebraic immunity
needs: boolean-functions.function
test: a permutation of F_2^n has degree < n for n ≥ 2; not: immunity can exceed ⌈n/2⌉.
from: cap:cryptography.sboxes-and-boolean-functions

### boolean-functions.walsh-spectrum
kind: method
statement: W_f(a) = Σ(−1)^{f(x)+a·x}, Parseval ΣW² = 2^{2n}, nonlinearity 2^{n−1} − max|W|/2, bent (n even, flat spectrum), plateaued, correlation immunity and resiliency; linear approximation table and linearity of S-boxes, almost bent, linear branch number.
as-functor: Fourier transform, equivariant under GL_n by the dual action.
why: finite group F_2^n; bent functions only for even n
origin: native
compute: fast Walsh–Hadamard transform
engines: Sage: sage.crypto.boolean_function BooleanFunction.{walsh_hadamard_transform, nonlinearity, is_bent, is_plateaued, correlation_immunity, resiliency_order, absolute_walsh_spectrum} (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.sbox SBox.{linear_approximation_table, linearity, nonlinearity, is_almost_bent, linear_branch_number, is_bent}
formal: new, from AddChar.wInner_cWeight_eq_boole (orthogonality of the characters of a finite abelian group)
needs: boolean-functions.function
test: x_1x_2+x_3x_4 is bent; not: a bent function is balanced.
from: cap:cryptography.sboxes-and-boolean-functions

### boolean-functions.differential-properties
kind: method
statement: Derivative D_af(x) = f(x+a)+f(x), autocorrelation, absolute and sum of squares indicators, linear structures, difference distribution table, differential uniformity, APN, boomerang connectivity table, differential branch number.
as-functor: Extended affine invariants; uniformity invariant under CCZ.
why: finite domain
origin: native
compute: count solutions of F(x+a)+F(x) = b
engines: Sage: sage.crypto.boolean_function BooleanFunction.{derivative, autocorrelation, absolute_indicator, sum_of_square_indicator, linear_structures, is_linear_structure} (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.sbox SBox.{difference_distribution_table, maximal_difference_probability, is_apn, boomerang_connectivity_table, boomerang_uniformity, differential_branch_number, autocorrelation_table}
formal: new ; the derivative D_af is mathlib fwdDiff
needs: boolean-functions.function
test: x³ on F_{2^n} is APN; not: inversion on F_{2^n} is APN for n even.
from: cap:cryptography.sboxes-and-boolean-functions

### boolean-functions.power-and-named-functions
kind: constructor
statement: Monomial x^d with Gold, Kasami, Welch, Niho, inversion exponents, Bracken–Leander and other families, Feistel and Misty compositions of smaller boxes.
as-functor: Conjugation by Frobenius preserves properties.
why: F_{2^n} with finite n; conditions like gcd(i,n) = 1
origin: native
compute: table by field exponentiation
engines: Sage: sage.crypto.sboxes {monomial_function, gold, kasami, welch, niho, inversion, bracken_leander, carlet_tang_tang_liao, chi} (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto), sage.crypto.sbox {feistel_construction, misty_construction}
formal: new
needs: boolean-functions.differential-properties
test: x^d is a permutation iff gcd(d,2^n−1) = 1; not: Gold functions are permutations for n even.
from: cap:cryptography.sboxes-and-boolean-functions; Sage names of the same operation: crypto.sboxes *

### boolean-functions.implicit-equations
kind: method
statement: Polynomials vanishing on the graph {(x,F(x))} up to a degree, equations as CNF, polynomial systems of iterated round functions with variables per round.
as-functor: Graph ideal; composition by elimination or adding variables.
why: finite point sets have ideals generated by finitely many polynomials
origin: native
compute: linear algebra on evaluations; Gröbner bases for solutions
engines: Sage: sage.crypto.sbox SBox.{polynomials, cnf, solutions, ring} (https://github.com/sagemath/sage/tree/10.9/src/sage/crypto)
formal: new
needs: boolean-functions.function sat-problems.polynomial-encoding
test: the graph of x ↦ x^{-1} (with 0 ↦ 0) satisfies x²y = x; not: xy = 1 holds on the whole graph.
from: cap:cryptography.sboxes-and-boolean-functions
