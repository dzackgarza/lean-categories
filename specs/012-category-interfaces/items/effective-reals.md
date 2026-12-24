# effective-reals: Real and complex numbers given by approximation procedures
objects: Pairs (x,a) with x in R or C and a : N → Q (or Q(i)) a computable sequence with |x − a(n)| ≤ 2^{−n}; the underlying numbers form the countable subfields R_c, C_c of computable numbers.
morphisms: Computable maps on names that respect equality of the represented numbers; field operations and elementary functions on their domains.
kind: chosen
paired-with: the plain fields R and C, where a number carries no approximation procedure
equality: Equality of the represented numbers; it is only refutable: x ≠ y is semi-decidable, x = y is not decidable from names.
forgets-to: effective-reals.name
parallel-routes: evaluate then forget the name, forget the name then evaluate: cell effective-reals.arithmetic (identity components)

### effective-reals.name
kind: constructor
statement: A number is given by an approximation procedure: rationals, limits of sequences with explicit modulus, roots of polynomials isolated by a rational interval, named constants, and closed expressions in these; change of modulus gives an isomorphic name.
as-functor: Forgetful functor from the discrete category of names to the discrete category R_c; its fibres are the names of one number, and it has no computable section.
why: the represented number is defined for every convergent sequence; an algorithm needs the modulus of convergence
origin: native
compute: evaluation of an expression tree at increasing working precision
engines: Sage: sage.rings.real_lazy {RealLazyField, ComplexLazyField, LazyAlgebraic, LazyConstant, LazyBinop, LazyUnop, LazyNamedUnop, LazyWrapper} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_lazy LazyFieldElement.{approx, eval, depth}
formal: mathlib CauSeq.Completion.Cauchy | mathlib Real | new names with explicit modulus
needs: ordered-fields.archimedean-and-complete
test: √2 given by bisection is a name; not: a bounded increasing computable rational sequence always has a computable limit.
from: cap:rings-numerical.real-numbers cap:rings-numerical.complex-numbers; Sage names of the same operation: rings.real_lazy *

### effective-reals.arithmetic
kind: method
statement: Sum, product, negation, inverse of a nonzero number and nth roots of nonnegative reals on names; inverse needs a witness k with |x| ≥ 2^{−k}, which exists when x ≠ 0 but cannot be read off without a search.
as-functor: Field structure on R_c and C_c transported to names up to equality of values.
why: inverse searches for a lower bound and does not terminate at zero
origin: native
compute: propagate precision through the operation
engines: Sage: sage.rings.real_mpfr RealNumber.{sqrt, cube_root, nth_root} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.complex_mpfr ComplexNumber.{sqrt, nth_root}
formal: mathlib Inclusion.Interval.add_mem, Inclusion.Interval.mul_mem, Inclusion.IntervalDyadicReal.inv_mem, Inclusion.IntervalDyadicReal.sqrt_mem (one enclosure at a given precision) ; new for the operations on names, the witness for the inverse and nth roots
needs: effective-reals.name
test: the name of 1/3 is the inverse of the name of 3; not: there is an algorithm that decides whether a given name represents zero.
from: cap:rings-numerical.complex-numbers cap:rings-numerical.real-numbers

### effective-reals.comparison
kind: decision
statement: Order of names: x < y is semi-decidable by refinement; for algebraic numbers and for numbers with a separation bound the comparison is decided; otherwise the answer is `less`, `greater` or `not separated at this precision`.
as-functor: Partial functor to the poset {<,=,>}; it is total on the subcategory of real algebraic numbers.
why: equality of general names is undecidable; with a root separation bound it is decidable
origin: native
compute: refine until intervals separate or the separation bound is passed
engines: Sage: sage.rings.complex_mpfr cmp_abs (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib Inclusion.Interval.lt, Inclusion.Interval.lt_mem (comparison of two enclosures, with an undetermined answer) ; new for refinement and separation bounds
needs: effective-reals.name ordered-fields.real-root-isolation
test: √2+√3 > 3.146 is decided; not: refinement alone ever proves √2·√3 = √6.
from: cap:rings-numerical.complex-numbers

### effective-reals.complex-parts
kind: method
statement: Real part, imaginary part, conjugate, norm z·z̄, absolute value, argument in (−π,π], polar form and the principal nth roots; C = R[i].
as-functor: Conjugation is the generator of Gal(C/R); |·| : C^× → R_{>0} is a group homomorphism with kernel the unit circle.
why: none
origin: native
compute: componentwise; argument by atan2, computable from names on C minus the cut (−∞,0]; not computable at points of the cut without a decision Im z = 0
engines: Sage: sage.rings.complex_mpfr ComplexNumber.{real, imag, conjugate, norm, arg, argument, is_real, is_imaginary} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.complex_double ComplexDoubleElement.{abs, abs2, arg, logabs, conj}, sage.functions.other {Function_abs, Function_arg, Function_conjugate, Function_real_part, Function_imag_part} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: mathlib Complex.arg | mathlib Complex.normSq | mathlib starRingEnd
needs: effective-reals.name
test: arg(−1) = π; not: arg(zw) = arg(z)+arg(w) for all nonzero z,w.
from: cap:functions.symbolic-and-special cap:rings-numerical.complex-numbers

### effective-reals.constants
kind: constructor
statement: Named numbers π, e, log 2, Euler's γ, Catalan's G, Khinchin, Glaisher–Kinkelin, Mertens, twin prime constant, golden ratio, each with its defining series, product or integral and an algorithm to any precision.
as-functor: Points of R_c; a constant is a morphism from the terminal object.
why: none
origin: native
compute: hypergeometric series with binary splitting; Brent–McMillan for γ
engines: Sage: sage.symbolic.constants {Pi, EulerGamma, Catalan, Khinchin, Glaisher, Mertens, TwinPrime, GoldenRatio, Log2} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.constants Constant.{expression, domain}, sage.rings.real_mpfr RealField_class.{pi, euler_constant, catalan_constant, log2} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings)
formal: mathlib Real.pi, Real.eulerMascheroniConstant, Real.goldenRatio, Inclusion.IntervalDyadicReal.pi, Inclusion.IntervalDyadicReal.pi_mem, Inclusion.IntervalDyadicReal.logTwo_spec (enclosures at any precision) ; new for the constants of Catalan, Khinchin, Glaisher–Kinkelin, Mertens and the twin primes and for enclosures of γ
needs: effective-reals.name
test: the golden ratio satisfies φ² = φ+1; not: it is known that γ is irrational.
from: cap:calculus.documented-operations cap:rings-numerical.real-numbers; Sage names of the same operation: symbolic.constants * symbolic.expression E

### effective-reals.agm
kind: method
statement: Arithmetic–geometric mean of positive reals (common limit of a' = (a+b)/2, b' = √(ab)); for complex pairs the limit depends on the choice of square roots, and the optimal choice (|a'−b'| ≤ |a'+b'|) gives the principal value.
as-functor: Homogeneous of degree one: M(λa,λb) = λM(a,b), hence equivariant for scaling.
why: quadratic convergence gives an effective modulus
origin: native
compute: iterate; error roughly squares at each step
engines: Sage: sage.rings.real_mpfr RealNumber.agm (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_double RealDoubleElement.agm, sage.rings.complex_mpfr ComplexNumber.agm, sage.rings.complex_double ComplexDoubleElement.agm
formal: mathlib NNReal.agm | new complex case with optimal choices
needs: effective-reals.arithmetic
test: π/(2·agm(1,√(1−k²))) = K(k) for 0 ≤ k < 1; not: agm(a,b) = √(ab) for all positive a,b.
from: cap:rings-numerical.complex-numbers cap:rings-numerical.real-numbers

### effective-reals.integer-relation
kind: method
statement: Search for a nonzero integer vector m with Σ m_i x_i = 0 (or a polynomial of bounded degree with x as root) from approximations; the output is a candidate relation with its residual, and it is a theorem only after exact verification.
as-functor: The relation lattice of (x_i) is the kernel of Z^n → R, functorial in linear maps of coordinates; the search is a partial section with certificate.
why: the kernel is not computable from approximations; candidates come from lattice reduction at finite precision
origin: native
compute: LLL on the scaled lattice; PSLQ
engines: Sage: sage.rings.real_mpfr RealNumber.algebraic_dependency (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.complex_mpfr ComplexNumber.algebraic_dependency, sage.rings.real_double RealDoubleElement.algebraic_dependency, sage.rings.complex_double ComplexDoubleElement.algebraic_dependency
formal: new
needs: effective-reals.name based-lattices.lll
test: x = √2+√3 gives x⁴−10x²+1; not: a small residual at 100 digits proves the relation.
from: cap:rings-numerical.complex-numbers cap:rings-numerical.real-numbers

### effective-reals.rational-approximation
kind: method
statement: Best rational approximations: the rational of least denominator in a closed interval, among integers the one of least absolute value, nearest rational with bounded denominator or bounded error, exact value of a dyadic number as a fraction.
as-functor: The simplest rational is the unique element of the interval highest in the Stern–Brocot tree (extended to ℚ by sign, with 0 on top); natural for x ↦ −x, and for x ↦ x+1 on intervals with at most one integer.
why: existence in every interval of positive length; for a point interval the point has to be rational
origin: native
compute: common prefix of the continued fractions of the endpoints
engines: Sage: sage.rings.real_mpfr RealNumber.{nearby_rational, simplest_rational, exact_rational, as_integer_ratio} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.real_mpfi RealIntervalFieldElement.simplest_rational, sage.rings.real_double RealDoubleElement.as_integer_ratio
formal: mathlib Real.exists_rat_abs_sub_le_and_den_le (Dirichlet), Real.convergent, Real.exists_rat_eq_convergent (Legendre) ; new for the simplest rational in an interval and nearest rationals with bounded denominator
needs: continued-fractions.convergents
test: the simplest rational in [3.14,3.15] is 22/7, in [−3/2,3/2] and in [−1/2,5/2] it is 0; not: the nearest fraction to x with denominator at most Q is always a convergent of x.
from: cap:rings-numerical.real-balls-and-intervals cap:rings-numerical.real-numbers

### effective-reals.roots-of-unity-and-order
kind: decision
statement: Multiplicative order of a complex number, additive order, primitive nth roots exp(2πi k/n) with their chosen labelling; the order is decidable for exact (algebraic) numbers only.
as-functor: Torsion subgroup μ_∞ ⊂ C^× is Q/Z through t ↦ exp(2πi t); the isomorphism depends on the choice of i.
why: from approximations one can only refute that z^n = 1; with a bound on the degree of z over Q the order is decided
origin: native
compute: cyclotomic polynomial test
engines: Sage: sage.rings.complex_mpfr ComplexField_class.zeta (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.complex_mpfr ComplexNumber.{multiplicative_order, additive_order}, sage.rings.real_mpfr RealField_class.zeta, sage.rings.complex_double ComplexDoubleField_class.zeta
formal: mathlib IsPrimitiveRoot | mathlib orderOf
needs: effective-reals.complex-parts
test: (1+i)/√2 has order 8; not: every complex number of absolute value 1 has finite order.
from: cap:rings-numerical.complex-numbers cap:rings-numerical.real-numbers

### effective-reals.algebraic-closure
kind: functor
statement: C is an algebraic closure of R of degree two (fundamental theorem of algebra); the algebraic elements of C form the closure of Q used for exact work, with chosen embeddings of number fields.
as-functor: Universal property: every algebraic extension of R embeds in C, unique up to conjugation.
why: none
origin: native
compute: certified complex root isolation
engines: Sage: sage.rings.real_mpfr RealField_class.{algebraic_closure, complex_field} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings), sage.rings.complex_mpfr ComplexField_class.algebraic_closure
formal: mathlib Complex.isAlgClosed | mathlib IsAlgClosed.lift
needs: effective-reals.complex-parts
test: [C:R] = 2; not: the embedding of an algebraic closure of R in C over R is unique.
from: cap:rings-numerical.complex-numbers cap:rings-numerical.real-numbers
