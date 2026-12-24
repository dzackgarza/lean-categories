# floating-point-numbers: Floating-point formats and rounded arithmetic
objects: Formats: a finite or locally finite set F(p,e_min,e_max) of dyadic numbers m·2^e with |m| < 2^p, with signed zeros, ±∞ and NaN, together with a rounding mode.
morphisms: Value-preserving inclusions of formats (p ≤ p', wider exponent range); rounding maps are monotone retractions, not morphisms of rings.
kind: chosen
paired-with: the ordered field R and its enclosures; the format is a choice of finite approximation
equality: Equality of data (sign, mantissa, exponent); numerical equality identifies +0 and −0 and NaN is not equal to itself.
forgets-to: 009.linear-order
parallel-routes: none (rounding twice through a wider format is a different map, floating-point-numbers.rounding)

### floating-point-numbers.format
kind: constructor
statement: Format of precision p with exponent range and rounding mode (nearest-even, up, down, toward zero, away), machine double as p = 53, and complex numbers as pairs with one mode for each part.
as-functor: Object; the finite values form a chain and the format inclusion is an order embedding.
why: finite exponent range makes the set of values finite; p is a finite number of bits
origin: native
compute: bit fields
engines: Sage: sage.rings.real_mpfr RealField (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_mpfr RealField_class.rounding_mode, sage.rings.real_double RealDoubleField, sage.rings.complex_mpfr ComplexField, sage.rings.complex_double ComplexDoubleField, sage.rings.complex_mpc MPComplexField, sage.rings.complex_mpc MPComplexField_class.{rounding_mode_real, rounding_mode_imag}
formal: mathlib Float (double precision) | new formats with rounding modes
needs: 009.linear-order
test: 1/10 is not a binary floating-point number; not: the values of a format are closed under addition.
from: cap:floating.runtime-precision-real-arithmetic cap:rings-numerical.complex-numbers cap:rings-numerical.real-numbers; Sage names of the same operation: rings.real_mpfr * rings.real_double * rings.complex_mpfr * rings.complex_double * rings.complex_mpc *

### floating-point-numbers.rounding
kind: map
statement: The monotone retraction R → F for each mode, for precision p; |x − rnd(x)| ≤ u|x| with u = 2^{−p} for nearest in the normal range; directed modes are the adjoints of the inclusion F ⊂ R ∪ {±∞}.
as-functor: Rounding down is the right adjoint and rounding up the left adjoint of the inclusion of posets.
why: for a number given by approximations the correctly rounded value may need unbounded precision near a midpoint (table maker's dilemma)
origin: native
compute: exact operation on integers, then shift
engines: Sage: sage.rings.real_mpfr RealNumber.round (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_mpfr {QQtoRR, RRtoRR, ZZtoRR}, sage.rings.complex_mpfr RRtoCC
formal: new rounding as adjoints
needs: floating-point-numbers.format ordered-fields.rounding ordered-fields.archimedean-and-complete
test: rounding down is idempotent; not: rounding to p+1 bits and then to p bits equals rounding to p bits for nearest-even.
from: cap:rings-numerical.complex-numbers cap:rings-numerical.real-numbers

### floating-point-numbers.rounded-operations
kind: method
statement: x ⊕ y = rnd(x+y) and likewise −, ×, ÷, √ correctly rounded; ⊕ and ⊗ commutative, all monotone in each argument where the exact operation is, but neither associative nor distributive; fused and accurate small-argument forms exp(x)−1, log(1+x).
as-functor: Composite of the field operation with the rounding retraction; no ring structure results.
why: exact results are dyadic or have decidable rounding, so the correctly rounded value is computable
origin: native
compute: integer arithmetic with guard and sticky bits
engines: Sage: sage.rings.real_mpfr RealNumber.{sqrt, cube_root, expm1, log1p} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_double RealDoubleElement.{sqrt, cube_root}
formal: new
needs: floating-point-numbers.rounding
test: in doubles (10^16 ⊕ 1) ⊖ 10^16 = 0; not: ⊕ is associative on doubles.
from: cap:rings-numerical.real-numbers

### floating-point-numbers.neighbours
kind: method
statement: Successor, predecessor, next number toward y, unit in the last place, rank of a number and rank difference in the chain of values, machine epsilon.
as-functor: The rank is an order isomorphism of the finite chain of values with an interval of integers.
why: the chain is discrete because precision is bounded and the exponent range is finite
origin: native
compute: bit pattern arithmetic
engines: Sage: sage.rings.real_mpfr RealNumber.{nextabove, nextbelow, nexttoward, ulp, epsilon, fp_rank, fp_rank_delta} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_double RealDoubleElement.ulp, sage.rings.real_mpfi RealIntervalFieldElement.fp_rank_diameter
formal: new
needs: floating-point-numbers.format
test: the double after 1 is 1+2^{−52}; not: the gap between neighbours is constant over the format.
from: cap:rings-numerical.real-balls-and-intervals cap:rings-numerical.real-numbers

### floating-point-numbers.decomposition
kind: method
statement: Sign, mantissa, exponent with x = s·m·2^e; integer and fractional part, floor, ceiling, truncation, nearest integer; exact conversion to a rational.
as-functor: Bijection of nonzero finite values with triples in normal form; the rational conversion is the embedding F → Q.
why: none
origin: native
compute: read the bit fields
engines: Sage: sage.rings.real_mpfr RealNumber.{sign, sign_mantissa_exponent, frac, integer_part, floor, ceil, trunc, exact_rational} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_double RealDoubleElement.{sign, sign_mantissa_exponent, frac, floor, ceil, trunc, integer_part}, sage.functions.other {Function_floor, Function_ceil, Function_frac} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: mathlib Int.floor | mathlib Int.fract
needs: floating-point-numbers.format
test: 0.5 = 1·2^{−1}; not: the exact rational value of the double nearest to 0.1 is 1/10.
from: cap:functions.symbolic-and-special cap:rings-numerical.real-numbers

### floating-point-numbers.exceptional-values
kind: decision
statement: Predicates NaN, ±∞, signed zero, finite, integer, square; rules 1/(+0) = +∞, ∞−∞ = NaN; exceptional values are data of the format and are not elements of R.
as-functor: Subsets of the format defined by decidable predicates; the embedding into R is defined on finite values only.
why: decidable by inspection of the finite data
origin: native
compute: bit test
engines: Sage: sage.rings.real_mpfr RealNumber.{is_NaN, is_infinity, is_positive_infinity, is_negative_infinity, is_integer, is_square} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_double RealDoubleElement.{NaN, is_NaN, is_infinity}
formal: elsewhere Lean core Float.isNaN, Float.isInf, Float.isFinite ; mathlib EReal
needs: floating-point-numbers.format
test: NaN is unordered with 1; not: the extended format with ∞ is a field.
from: cap:rings-numerical.real-numbers

### floating-point-numbers.error-analysis
kind: theorem
statement: Forward and backward error of an algorithm: computed result = exact result for perturbed data with relative size n·u/(1−n·u); condition number transfers backward to forward error; this proves a priori bounds which an enclosure proves a posteriori.
as-functor: Comparison cell between the rounded algorithm and the exact function with a bound as datum.
why: bound is valid while n·u < 1 and no overflow occurs
origin: native
compute: symbolic bound propagation
engines: none
formal: new
needs: floating-point-numbers.rounded-operations real-enclosures.extension
test: recursive summation of n numbers has backward error at most (n−1)u to first order; not: a small residual implies a small error for every linear system.
from: none
