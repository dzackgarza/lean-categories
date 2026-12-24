# symbolic-expressions: Symbolic expressions: terms of a signature with interpretation in functions
objects: Pairs (Σ,V): a signature Σ of constants, function symbols with arities, and binders (sum, product, integral, limit), and a set V of variables; expressions are the terms over (Σ,V) up to renaming of bound variables, with a set of assumptions on the variables.
morphisms: Substitutions σ : V → Terms(W), composed by substitution; interpretations into partial functions on R or C are the models.
kind: chosen
paired-with: the function denoted by an expression; an expression is a chosen presentation of a partial function
equality: Three relations: identity of terms (decidable), provable equality from given rewriting rules, and equality of the denoted functions on the common domain (undecidable in general by Richardson's theorem).
forgets-to: 001.map
parallel-routes: none (substitution against evaluation is the homomorphism law of symbolic-expressions.interpretation)

### symbolic-expressions.terms
kind: constructor
statement: The free algebra of terms: variables, constants from a coefficient ring, applications of function symbols, relations, binders; head operator, operands, number of operands, tree traversal, free variables, structural equality and ordering of terms.
as-functor: Binder-free terms: free Σ-algebra functor from sets of variables, left adjoint to the forgetful functor from Σ-algebras; terms with substitution form its Kleisli category; with binders, α-classes of terms are the initial algebra in presheaves on finite sets of variables, substitution capture-avoiding.
why: terms are finite trees, so structural identity is decidable
origin: native
compute: hashed directed acyclic graphs
engines: Sage: sage.symbolic.ring {SymbolicRing, the_SymbolicRing, var} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.ring SymbolicRing.{var, symbol}, sage.symbolic.expression Expression.{operator, operands, number_of_operands, variables, arguments, free_variables, is_trivially_equal, op}, sage.symbolic.expression_conversions ExpressionTreeWalker; Hecke: expressify (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/AlgAss/AlgQuat.jl)
formal: mathlib FirstOrder.Language.Term | mathlib FreeAlgebra
needs: 001.map 012.free-monoid
test: x+y and y+x are different trees; not: structural identity of terms is implied by equality of the denoted functions.
from: cap:calculus.documented-operations; Sage names of the same operation: symbolic.expression_conversion_algebraic AlgebraicConverter.{arithmetic, composition, pyobject} symbolic.ring * symbolic.expression * symbolic.expression_conversions * symbolic.function * symbolic.function_factory * symbolic.symbols * symbolic.random_tests * symbolic.complexity_measures * symbolic.maxima_wrapper * symbolic.tests * symbolic.operators * symbolic.expression_conversion_sympy * calculus.var * calculus.expr * symbolic.expression_conversion_algebraic AlgebraicConverter calculus.calculus {symbolic_expression_from_maxima_string, symbolic_expression_from_string, mapped_opts, maxima_options, dummy_diff, dummy_integrate, dummy_laplace, dummy_inverse_laplace, dummy_pochhammer}

### symbolic-expressions.interpretation
kind: functor
statement: Value of an expression at an assignment of its free variables in a model (R, C, a ring, a function field, enclosures); the domain is the set where every subterm is defined; numerical evaluation to a given precision.
as-functor: Unique Σ-algebra homomorphism extending an assignment V → A; for partial operations a lax homomorphism to partial functions.
why: domains are part of the result: 1/x is undefined at 0
origin: native
compute: recursive evaluation, with enclosures for rigorous signs
engines: Sage: sage.symbolic.callable {CallableSymbolicExpressionRingFactory, CallableSymbolicExpressionRing_class} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.expression Expression.{function, is_numeric, is_constant, pyobject}, sage.symbolic.expression_conversions {fast_callable, FastCallableConverter}
formal: mathlib FirstOrder.Language.Term.realize (value in a structure with total functions) ; new for partial functions with their domain and for evaluation to a precision
needs: symbolic-expressions.terms real-enclosures.extension
test: x/x denotes 1 on R∖{0}; not: x/x and 1 have the same domain as partial functions on R.
from: cap:calculus.documented-operations; Sage names of the same operation: symbolic.callable *

### symbolic-expressions.substitution
kind: method
statement: Simultaneous substitution of terms for variables, replacement of a function symbol by another function, wildcards with pattern matching, renaming of bound variables to avoid capture.
as-functor: Composition in the Kleisli category; interpretation sends substitution to composition of functions.
why: none
origin: native
compute: tree rewriting; matching modulo associativity and commutativity
engines: Sage: sage.symbolic.expression Expression.{subs, substitute_function, find, has, match, has_wild} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.ring SymbolicRing.wild, sage.symbolic.expression_conversions SubstituteFunction, sage.symbolic.expression SubstitutionMap
formal: mathlib FirstOrder.Language.Term.subst, FirstOrder.Language.Term.realize_subst, FirstOrder.Language.Term.substFunc (function symbols), FirstOrder.Language.BoundedFormula.subst ; new for pattern matching with wildcards
needs: symbolic-expressions.terms
test: substituting x ↦ y, y ↦ x at once in x−y gives y−x; not: simultaneous substitution equals sequential substitution.
from: cap:calculus.documented-operations

### symbolic-expressions.assumptions
kind: constructor
statement: A context Γ of assumptions on variables (real, positive, integer, inequalities, relations); entailment of a relation from Γ, contradiction check, adding and dropping assumptions; every rewriting with a side condition is valid relative to Γ.
as-functor: Contexts form a poset under entailment; judgments are contravariant (weakening along Γ' ⊢ Γ).
why: entailment of polynomial inequalities over R is decidable; with sin it is undecidable
origin: native
compute: cylindrical decomposition for polynomials, heuristics otherwise
engines: Sage: sage.symbolic.assumptions {assume, assuming, assumptions, forget, GenericDeclaration} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.expression Expression.{assume, forget, contradicts}
formal: mathlib FirstOrder.Language.Theory.ModelsBoundedFormula (semantic entailment), FirstOrder.Language.Theory.IsSatisfiable (no contradiction) ; new for assumptions on variables and rewriting relative to them
needs: symbolic-expressions.terms
test: x > 0 ⊢ √(x²) = x; not: √(x²) = x holds in the empty context for real x.
from: cap:calculus.documented-operations; Sage names of the same operation: symbolic.assumptions *

### symbolic-expressions.polynomial-normal-form
kind: method
statement: Expansion, collection by powers of a chosen term, coefficients, factorization, numerator and denominator, common denominator, partial fractions, resultant, gcd, content, treating maximal non-arithmetic subterms as independent variables.
as-functor: Homomorphism from K(t_1,…,t_n), t_i the kernels of the expression, to terms; normal forms are transported along it.
why: zero testing is exact for rational functions in algebraically independent kernels; dependent kernels need a relation ideal
origin: native
compute: kernel extraction, then polynomial algorithms
engines: Sage: sage.symbolic.expression Expression.{expand, collect, collect_common_factors, combine, factor, factor_list, numerator, denominator, numerator_denominator, partial_fraction, partial_fraction_decomposition, resultant, gcd, lcm, content, primitive_part, leading_coefficient, trailing_coefficient, low_degree, horner, normalize, distribute, simplify_rational} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.calculus.functional expand (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus)
formal: mathlib Polynomial.resultant, Polynomial.content, Polynomial.div_prod_eq_quo_add_sum_rem_div (partial fractions), UniqueFactorizationMonoid.normalizedFactors (all of these on polynomials) ; new for expressions with subterms as variables
needs: symbolic-expressions.terms 022.polynomial-ring 023.fraction-field
test: (e^x)²−1 factors as (e^x−1)(e^x+1); not: treating sin x and cos x as independent detects sin²x+cos²x = 1.
from: cap:calculus.documented-operations

### symbolic-expressions.simplification
kind: cell
statement: A rewriting t ⇒ t' with a proof that both denote the same function under stated side conditions: trigonometric, logarithmic, radical, factorial and gamma identities, half-angle, exponential to trigonometric form and back, rectangular form.
as-functor: 2-cell between two presentations of one partial function on the common domain; composable, and natural for substitution respecting the conditions.
why: side conditions are proof obligations: log(xy) = log x+log y needs x,y > 0 or an argument condition
origin: native
compute: oriented rewriting systems
engines: Sage: sage.symbolic.expression Expression.{simplify, simplify_full, simplify_trig, simplify_log, simplify_factorial, simplify_real, simplify_rectform, canonicalize_radical, expand_log, expand_trig, reduce_trig, exponentialize, demoivre, half_angle, rectform, to_gamma, gamma_normalize, unhold} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.expression_conversions {Exponentialize, DeMoivre, HalfAngle, HoldRemover}, sage.calculus.functional simplify (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus)
formal: new certified rewriting steps
needs: symbolic-expressions.interpretation symbolic-expressions.assumptions
test: sin²x + cos²x ⇒ 1 is valid for all complex x; not: √(zw) ⇒ √z√w is valid on C.
from: cap:calculus.documented-operations

### symbolic-expressions.zero-test
kind: decision
statement: Is the denoted function zero? Decidable for polynomials, rational and algebraic functions, for D-finite functions with initial data; for expressions in x, log 2, π, sin, composition and |·| over R no algorithm exists (Richardson); then the answer includes `undetermined`.
as-functor: Decision on the subcategories named; partial predicate on all expressions.
why: decidable classes are effective fields or modules of finite rank over the Weyl algebra
origin: native
compute: normal form; numerical refutation by enclosures
engines: Sage: sage.symbolic.expression Expression.{is_trivial_zero, test_relation} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.relation check_relation_maxima, sage.symbolic.expression_conversion_algebraic algebraic
formal: new
needs: symbolic-expressions.interpretation effective-reals.comparison
test: √(3+2√2) − 1 − √2 is decided to be zero; not: numerical agreement to 50 digits decides equality of functions.
from: cap:calculus.documented-operations; Sage names of the same operation: symbolic.relation {check_relation_maxima_neq_as_not_eq, string_to_list_of_solutions}

### symbolic-expressions.relations
kind: constructor
statement: Equations and inequalities between expressions; both sides, adding a term or multiplying by a factor of known sign, negation, solution sets as subobjects of the domain.
as-functor: Subobject {x : f(x) = g(x)} is the equalizer; an operation on both sides is an implication, an equivalence when injective.
why: multiplying an inequality needs the sign of the factor
origin: native
compute: rewriting of pairs
engines: Sage: sage.symbolic.expression Expression.{left_hand_side, right_hand_side, is_relational, add_to_both_sides, subtract_from_both_sides, multiply_both_sides, divide_both_sides, negation} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic)
formal: new
needs: symbolic-expressions.terms 001.equalizer
test: x = y ⟺ x+1 = y+1; not: x = y ⟺ x² = y² on R.
from: cap:calculus.documented-operations

### symbolic-expressions.solving
kind: method
statement: Description of the solution set of equations and inequalities in chosen unknowns: explicit solutions with parameters and multiplicities, conditions, or an implicit remainder; systems, inequalities in one variable, Fourier elimination, equations modulo n, one-variable Diophantine data.
as-functor: Section-finding for the projection of the solution subobject; the output is a cover of the solution set by parametrized pieces, with a flag for completeness.
why: completeness is provable for polynomial systems with finitely many solutions and for linear inequalities; general transcendental equations have no complete method
origin: native
compute: resultants, inversion of the outer function, Gröbner bases
engines: Sage: sage.symbolic.relation {solve, solve_ineq, solve_ineq_univar, solve_ineq_fourier, solve_mod} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.expression {solve_diophantine}, sage.symbolic.expression Expression.{solve, roots, compositional_inverse}
formal: new
needs: symbolic-expressions.relations
test: sin x = 0 has solution set {kπ}; not: returned explicit solutions of a transcendental equation are always all solutions.
from: cap:calculus.documented-operations; Sage names of the same operation: symbolic.expression solve_diophantine symbolic.expression Expression.solve_diophantine

### symbolic-expressions.symbolic-calculus
kind: method
statement: Formal derivative of terms (all partial derivatives, unevaluated derivatives of unknown functions, implicit differentiation, gradient, Jacobian, Hessian, Wronskian), compatible with the interpretation where the function is differentiable.
as-functor: Derivation of the term algebra: the tangent functor T on terms, chain rule as functoriality; square with the analytic derivative commutes on the domain of differentiability.
why: |x|, floor and branch points need domain conditions
origin: native
compute: structural recursion
engines: Sage: sage.symbolic.expression Expression.{derivative, gradient, hessian, implicit_derivative} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.calculus.functional derivative (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus), sage.calculus.functions {jacobian, wronskian}, sage.symbolic.operators {DerivativeOperator, FDerivativeOperator}; SymPy: diff (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/algebras/quaternion.py)
formal: mathlib Polynomial.derivative (formal, polynomials only), deriv, fderiv, gradient (of functions) ; new for the formal derivative of terms and its compatibility with the interpretation
needs: symbolic-expressions.interpretation smooth-maps.derivative
test: d/dx sin(x²) = 2x cos(x²); not: vanishing of the Wronskian of smooth functions implies linear dependence.
from: cap:calculus.documented-operations; Sage names of the same operation: calculus.functions * calculus.functional *

### symbolic-expressions.antiderivative
kind: decision
statement: Elementary antiderivative of an elementary function: Liouville's theorem, Risch decision procedure for towers of logarithms and exponentials; output is a primitive on a stated interval or a proof that none is elementary; definite integrals by the fundamental theorem with a check of poles and branch jumps.
as-functor: Partial inverse to the derivation of a differential field, defined up to constants.
why: decision needs a constant field with decidable zero test
origin: native
compute: Hermite reduction, Rothstein–Trager logarithmic part, residues for definite integrals
engines: Sage: sage.symbolic.integration.integral {integrate, IndefiniteIntegral, DefiniteIntegral} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic/integration), sage.symbolic.integration.external {maxima_integrator, sympy_integrator, fricas_integrator, libgiac_integrator}, sage.symbolic.expression Expression.integral (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.rootsum RootSumFunction, sage.calculus.functional integral (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus); SymPy: integrate (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/algebras/quaternion.py)
formal: mathlib intervalIntegral.integral_eq_sub_of_hasDerivAt | new Liouville theorem
needs: symbolic-expressions.symbolic-calculus smooth-maps.fundamental-theorem
test: e^{−x²} has no elementary antiderivative; not: ∫_{−1}^{1} dx/x² = −2 by evaluating −1/x at the ends.
from: cap:calculus.documented-operations; Sage names of the same operation: symbolic.integration.integral * symbolic.integration.external * symbolic.rootsum *

### symbolic-expressions.limits-and-series
kind: method
statement: Limits, one-sided and at infinity, by comparison of growth (Gruntz); Taylor, Laurent and Puiseux expansions with explicit error order; leading term; residues.
as-functor: Limit is the unique extension by continuity; expansion is a map from germs to series respecting sums and products.
why: limit of exp-log functions is computable given an oracle for signs of constants
origin: native
compute: most rapidly varying subexpressions
engines: Sage: sage.calculus.calculus {limit, mma_free_limit} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus), sage.calculus.functional {limit, taylor}, sage.symbolic.expression Expression.{limit, series, taylor, power_series, laurent_polynomial, residue, truncate, Order} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.expression SymbolicSeries; SymPy: series (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/holonomic/holonomic.py)
formal: mathlib Filter.Tendsto | mathlib Filter.limUnder
needs: symbolic-expressions.interpretation smooth-maps.limit asymptotic-expansions.asymptotic-ring
test: lim_{x→0} sin x / x = 1; not: lim_{x→0} sin(1/x) exists.
from: cap:calculus.documented-operations; Sage names of the same operation: calculus.calculus at

### symbolic-expressions.symbolic-summation
kind: method
statement: Sums and products with symbolic bounds: Gosper's algorithm for hypergeometric terms, Zeilberger's creative telescoping and WZ certificates, sums over roots of a polynomial, evaluation of infinite sums.
as-functor: Partial inverse of the difference operator Δ on hypergeometric terms; a certificate R with F = Δ(RF) is verified by rational arithmetic.
why: Gosper decides whether a hypergeometric antidifference exists
origin: native
compute: Gosper–Petkovšek form, degree bound, linear system
engines: Sage: sage.calculus.calculus {symbolic_sum, symbolic_product} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus), sage.symbolic.expression Expression.{gosper_sum, gosper_term, WZ_certificate, sum, prod, expand_sum, is_terminating_series} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic); SymPy: product (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/polys/agca/ideals.py)
formal: new Gosper algorithm
needs: symbolic-expressions.terms
test: Σ_{k=0}^{n} k·k! = (n+1)!−1; not: Σ_{k=1}^{n} 1/k is a hypergeometric term plus a constant.
from: cap:calculus.documented-operations

### symbolic-expressions.algebraic-subrings
kind: method
statement: Subrings of expressions cut out by variables: constants, expressions in given variables, expressions avoiding given variables; conversion of an expression into a polynomial, Laurent polynomial, power series or algebraic number when it lies in the image.
as-functor: Full subcategories of terms by variable set, functorial for inclusion V ⊆ W; the conversions are partial inverses of the interpretation maps from those rings.
why: membership in the image is decidable syntactically after normal form; semantic membership inherits the zero test problem
origin: native
compute: structural recursion
engines: Sage: sage.symbolic.subring {SymbolicSubringFactory, SymbolicConstantsSubring, SymbolicSubringAcceptingVars, SymbolicSubringRejectingVars} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.expression_conversions {polynomial, laurent_polynomial, PolynomialConverter, RingConverter}, sage.symbolic.expression Expression.{polynomial, poly, is_polynomial, is_rational_expression, is_algebraic, minpoly}, sage.calculus.calculus minpoly (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus)
formal: mathlib MvPolynomial.aeval | mathlib minpoly
needs: symbolic-expressions.terms
test: √2+√3 converts to an algebraic number of degree 4; not: every constant expression denotes an algebraic number.
from: cap:calculus.documented-operations; Sage names of the same operation: symbolic.subring *

### symbolic-expressions.units
kind: constructor
statement: Quantities with units: the group of dimensions Z^7 (or Q^7), quantities as the graded one-dimensional spaces, units as chosen bases; conversion factors, base units; temperature scales are affine, not linear.
as-functor: Dimension is a grading by a free abelian group; change of units is a change of basis in each graded line.
why: seven base dimensions is a convention, finite by choice
origin: native
compute: exponent vectors and rational factors
engines: Sage: sage.symbolic.units {Units, UnitExpression, convert, base_units, convert_temperature} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.symbolic.expression Expression.{convert, unit}
formal: new
needs: symbolic-expressions.terms
test: 1 inch = 0.0254 m exactly; not: converting 20 degrees Celsius to kelvin is multiplication by a factor.
from: cap:calculus.documented-operations; Sage names of the same operation: symbolic.units *
