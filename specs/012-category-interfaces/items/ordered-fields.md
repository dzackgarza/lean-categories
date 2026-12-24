# ordered-fields: Ordered fields
objects: (K,≤): a field with a linear order satisfying x≤y⇒x+z≤y+z and 0≤x,0≤y⇒0≤xy; equivalently a positive cone P, P+P⊆P, P·P⊆P, P∪−P=K, P∩−P=0
morphisms: order-preserving field morphisms
kind: chosen
paired-with: 023-fields; functor ordered-fields.forget-order
equality: same field and same cone; ℚ(√2) has two orders, exchanged by an automorphism
forgets-to: ordered-fields.forget-order ordered-fields.to-linear-orders
parallel-routes: (K,+,≤) and (K_{>0},·,≤): two functors to ordered abelian groups; exp gives an isomorphism for ℝ only, no 2-cell.

### ordered-fields.ordering
kind: constructor
statement: A positive cone P on K. K has one iff −1 is not a sum of squares (Artin–Schreier); a∈K is a sum of squares iff a is positive for all orders. Then char K=0.
as-functor: Set X(K) of orders, contravariant in K; closed in {±1}^{K^×}.
why: formally real: ℂ and F_p have none; existence uses Zorn's lemma for general K
origin: native
compute: number fields: orders ↔ real embeddings; ℚ(x): cuts
engines: Hecke: real_embeddings (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/ComplexEmbeddings/Generic.jl) ; Sage: embeddings (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/number_field/number_field.py)
formal: mathlib IsStrictOrderedRing (with LinearOrder: the ordered field), Subsemiring.IsOrdering (positive cone, in a commutative ring), IsSemireal, isFormallyReal_iff_isSemireal, isSemireal_iff_exists_isPreordering (only preorderings) ; new for the Artin–Schreier theorem that a semireal field has an order
needs: 023.is-field 009.linear-order
test: ℚ and ℝ have exactly one order, ℚ(√2) two; not: ℚ(i) has an order.
from: Mathlib Algebra/Order/Ring/Cone ; Lam, Introduction to Quadratic Forms ch. VIII

### ordered-fields.forget-order
kind: functor
statement: (K,≤)↦K; faithful, not full, not surjective: image the formally real fields.
as-functor: Fibre X(K); Aut(K) acts on it.
why: not full: √2↦−√2 on ℚ(√2)
origin: native
compute: nothing to compute
engines: none
formal: new
needs: ordered-fields.ordering
test: ℝ→ℝ has only the identity as field morphism, and it is ordered; not: every field morphism between ordered fields is monotone.
from: survey 4.1

### ordered-fields.to-linear-orders
kind: functor
statement: Underlying linearly ordered set, dense and without endpoints; sign:K→{−1,0,1} multiplicative; |x|=max(x,−x) with |xy|=|x||y|, |x+y|≤|x|+|y|.
as-functor: Functor to linear orders; comparison x<y iff sign(y−x)=1.
why: none
origin: native
compute: ℚ: cross multiplication; real algebraic numbers: isolating intervals; general computable reals: x<y only semi-decidable
engines: Sage: sign (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/real_mpfr.pyx) ; AbstractAlgebra: sign (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/PermGroups.jl), is_positive (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Infinity.jl) ; PARI: sign (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: SignInt (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: sign (https://github.com/sympy/sympy/blob/master/sympy/functions/elementary/complexes.py)
formal: mathlib SignType.sign, sign_mul, abs_mul, abs_add_le, LinearOrderedSemiField.toDenselyOrdered
needs: ordered-fields.ordering 009.linear-order
test: 3/7<4/9 since 27<28; not: every countable dense ordered set carries a unique field structure.
from: cap:rationals.arithmetic ; Mathlib Data/Sign

### ordered-fields.rounding
kind: map
statement: For Archimedean K: ⌊x⌋=max{n∈ℤ: n≤x}, ⌈x⌉=−⌊−x⌋, truncation towards 0, nearest integer with a tie rule (up, down, away from 0, towards 0, to even), fractional part x−⌊x⌋.
as-functor: ⌊−⌋:K→ℤ monotone, right adjoint of ℤ→K as ordered sets; ⌈−⌉ left adjoint. Not additive.
why: Archimedean: in ℝ(x) with x infinite no integer is ≥x
origin: native
compute: ℚ: integer division; exact reals: needs a decision when x is an integer
engines: Sage: floor, ceil (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/real_mpfr.pyx), round (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/real_mpfr.pyx), trunc (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer.pyx) ; Nemo: floor, ceil (https://github.com/Nemocas/Nemo.jl/blob/master/src/calcium/ca.jl) ; PARI: floor, ceil, round, truncate (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: RoundCyc, Int (https://docs.gap-system.org/doc/ref/chap0.html) ; SymPy: floor, ceiling (https://github.com/sympy/sympy/blob/master/sympy/functions/elementary/integers.py)
formal: mathlib Int.floor, Int.ceil, Int.fract, round (nearest, ties up), Int.gc_coe_floor, Int.gc_ceil_coe ; new for truncation and the other tie rules
needs: ordered-fields.to-linear-orders integer-ring.integers
test: ⌊−7/2⌋=−4, truncation −3, 5/2 to even gives 2; not: ⌊x+y⌋=⌊x⌋+⌊y⌋.
from: cap:rationals.rounding m:rings:integral

### ordered-fields.archimedean-and-complete
kind: comparison
statement: K Archimedean iff every x is below some integer iff K embeds (uniquely) in ℝ as an ordered field. ℝ is the only Dedekind-complete ordered field, up to unique isomorphism.
as-functor: ℝ is terminal in Archimedean ordered fields, ℚ initial in all ordered fields.
why: Archimedean: ℚ(x) with x>n for all n does not embed
origin: native
compute: nothing to compute
engines: none
formal: mathlib Archimedean, ConditionallyCompleteLinearOrderedField.inducedOrderRingHom (an Archimedean K maps to ℝ), ConditionallyCompleteLinearOrderedField.inducedOrderRingIso ; new for the converse
needs: ordered-fields.ordering
test: ℚ(√2) with √2>0 embeds in ℝ in one way; not: every complete-valued ordered field is ℝ (ℝ((x))).
from: api:023-A07 leaf:023-r07 ; Mathlib Algebra/Order/CompleteField

### ordered-fields.real-closed
kind: decision
statement: K real closed: positive elements are squares and polynomials of odd degree have roots; iff K(√−1) is algebraically closed, −1 not a square; iff formally real and maximal among algebraic formally real extensions. The order is unique: P=squares.
as-functor: Every ordered K has a real closure, unique up to unique isomorphism over K: a reflection of ordered fields with algebraic extensions.
why: ordered: for fields without order, two real closures of ℚ(√2) are not isomorphic over ℚ(√2)
origin: native
compute: decidable first-order theory (Tarski), by cylindrical algebraic decomposition
engines: Sage: AA (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/qqbar.py) ; QEPCAD
formal: mathlib IsRealClosed, IsRealClosed.of_linearOrderedField, IsRealClosed.nonneg_iff_isSquare (uniqueness of the order) ; new for the equivalence with K(√−1) algebraically closed and for real closures
needs: ordered-fields.ordering 023.algebraic-closure
test: The real algebraic numbers and ℝ are real closed; not: ℚ(√2,√√2,…) generated by square roots alone is.
from: cap:fields.algebraic-closure ; Mathlib FieldTheory/IsRealClosed

### ordered-fields.real-root-count
kind: map
statement: K real closed, f∈K[x]∖0, a<b with f(a)f(b)≠0: number of distinct roots in (a,b)=V(a)−V(b), V=sign changes in the Sturm sequence f,f',−rem,…. Descartes: number of positive roots with multiplicity =sign changes of coefficients −2k. All roots: signature of the trace form Tr(xy) on K[x]/(f) is the number of distinct real roots.
as-functor: Additive over disjoint intervals; invariant under positive scaling.
why: f≠0; endpoints not roots for the plain formula; for K not real closed count roots in its real closure
origin: native
compute: exact over ℚ and real algebraic coefficients; with interval coefficients only if signs can be decided
engines: Sage: number_of_real_roots, number_of_roots_in_interval (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: sturm_sequence (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/Misc/Poly.jl) ; Hecke: n_real_roots (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Poly.jl) ; PARI: polsturm (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: count_roots (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib Polynomial.card_roots_Ioo_eq_sturmSignVariations_sub, Polynomial.card_roots_univ_eq_sturmSignVariations_sub (K = ℝ), Polynomial.roots_countP_pos_le_signVariations (Descartes, only ≤), Mathlib.Tactic.RealRootCount.SturmCertificate ; new for general real closed K, the parity in Descartes and the trace form
needs: ordered-fields.real-closed ordered-fields.to-linear-orders polynomial-rings.resultant
test: x³−3x+1 has 3 real roots, x³−2 has 1; not: Descartes' bound 2 for x²−x+1 is attained.
from: cap:polynomial-rings.real-roots m:rings:number_of_real_roots m:rings:number_of_roots_in_interval

### ordered-fields.real-root-isolation
kind: constructor
statement: For f∈ℚ[x] nonzero (or real algebraic coefficients): the ordered list of distinct real roots α_1<…<α_r with multiplicities, each by a rational interval (l_i,u_i] containing exactly one root; intervals are disjoint and can be refined below any width.
as-functor: Section: f↦roots in the real algebraic numbers; the roots are canonical, the intervals a choice.
why: f≠0; squarefree part for simple roots
origin: native
compute: Vincent–Collins–Akritas bisection, continued fractions (VAS), Bernstein coefficients; refinement by Newton or bisection
engines: Sage: real_roots, all_roots_in_interval (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx), real_root_intervals (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_integer_dense_flint.pyx) ; AbstractAlgebra: roots (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/Misc/Poly.jl) ; PARI: polrootsreal (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: intervals, refine_root (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py), real_roots (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib Mathlib.Tactic.RealRootCount.realRootCountIoo? (number of roots in an open interval from a certificate) ; new for the isolation
needs: ordered-fields.real-root-count unique-factorization-domains.squarefree-decomposition
test: x²−2: (−3/2,−1],(1,3/2]; not: isolating intervals are determined by f.
from: cap:polynomial-rings.real-roots m:rings:real_roots m:rings:all_roots_in_interval

### ordered-fields.real-rooted
kind: decision
statement: f∈ℝ[x]∖0 is real-rooted if it has deg f real roots with multiplicity. Closed under products and nonzero derivatives; for |deg f−deg g|≤1, f and g real-rooted: f and g interlace (weakly) iff each af+bg, a,b∈ℝ, is real-rooted or 0 (Hermite–Kakeya–Obreschkoff). Coefficients satisfy Newton's inequalities a_k²≥a_{k−1}a_{k+1}(1+1/k)(1+1/(n−k)).
as-functor: Submonoid of ℝ[x]∖0 under multiplication.
why: not closed under sums: x²−1 and 2
origin: native
compute: Sturm count of the squarefree part
engines: Sage: is_real_rooted (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx)
formal: mathlib Polynomial.Splits (over ℝ: real-rooted), Polynomial.Splits.mul, Polynomial.Splits.derivative ; new for interlacing and Newton's inequalities
needs: ordered-fields.real-root-count
test: (x+1)^n is real-rooted; not: Newton's inequalities imply real-rootedness.
from: m:rings:is_real_rooted

### ordered-fields.lorentzian-polynomials
kind: decision
statement: f∈ℝ_{≥0}[x_1..x_n] homogeneous of degree d is Lorentzian if its support is M-convex and every (d−2)-fold partial derivative is a quadratic form with at most one positive eigenvalue (Brändén–Huh). Products of Lorentzian polynomials are Lorentzian; for n=2: coefficients ultra log-concave without internal zeros.
as-functor: Closed cone-like set stable under nonnegative linear changes of variables and ∂_i.
why: nonnegative coefficients; homogeneous; support condition: the support {(3,0),(0,3)} of x³+y³ is not M-convex
origin: native
compute: finitely many signatures of rational matrices
engines: Sage: is_lorentzian (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx)
formal: new
needs: ordered-fields.to-linear-orders polynomial-rings.partial-derivative
test: x²+3xy+y² is Lorentzian (3²≥4); not: x²+xy+y² is.
from: m:rings:is_lorentzian

### ordered-fields.intervals-and-balls
kind: constructor
statement: Intervals [l,u] or balls [m±r] with rational (dyadic) data; f̃ is an enclosure of f:ℝ^n→ℝ if x∈X⇒f(x)∈f̃(X). The general calculus is in real-enclosures; numbers given by shrinking chains of such intervals are effective-reals.name.
as-functor: Points→intervals, restriction of real-enclosures.enclosure to bounded intervals and balls over ℝ; compact intervals form a commutative monoid for + and for ·, only sub-distributive: X(Y+Z)⊆XY+XZ; no ring.
why: [0,1]−[0,1]=[−1,1]≠0
origin: derived real-enclosures.enclosure real-enclosures.extension real-enclosures.arithmetic
compute: outward rounding; repeat with more precision until the output is narrow enough
engines: Sage: RealIntervalField (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/real_mpfi.pyx) ; Nemo: ArbField (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/ArbTypes.jl), contains, overlaps (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/Real.jl) ; MPFI, Arb
formal: mathlib NonemptyInterval ; new (enclosure calculus)
needs: real-enclosures.enclosure real-enclosures.extension real-enclosures.arithmetic ordered-fields.archimedean-and-complete
test: π∈[3.14,3.15]; √2·√2 encloses 2 and does not prove equality with 2; not: X−X=0 for intervals.
from: api:023-A07 leaf:023-r07 api:023-A08 leaf:023-r08 cap:reals.elementary-functions op:rings:Rings.ParentMethods.epsilon m:rings:is_exact ; survey 4.6

### ordered-fields.floating-point-rounding
kind: map
statement: The case of unbounded exponents of floating-point-numbers.rounding: for precision p, F_p={±m2^e: 2^{p−1}≤m<2^p}∪{0}; rnd:ℝ→F_p nearest (ties to even), down or up; |rnd(x)−x|≤2^{−p}|x| for nearest. Machine sum is rnd(x+y).
as-functor: rnd is monotone and idempotent; it is no morphism: machine + is commutative, not associative. So F_p is a set of points of ℝ, discrete away from 0, not an object of fields.
why: unbounded exponent for the error bound; overflow otherwise
origin: derived floating-point-numbers.rounding floating-point-numbers.rounded-operations
compute: correct rounding of algebraic operations is decidable; for transcendental functions by raising precision
engines: Sage: RealField (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/real_mpfr.pyx) ; Nemo: real_field (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/Real.jl) ; PARI: precision (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; MPFR
formal: new (the floating-point type of Mathlib/Data/FP/Basic.lean is deprecated and has no theorems)
needs: floating-point-numbers.rounding floating-point-numbers.rounded-operations
test: rnd(1+2^{−60})=1 for p=53; not: rnd(rnd(x+y)+z)=rnd(x+rnd(y+z)).
from: api:023-A07 leaf:023-r07 ; survey 4.6

### ordered-fields.elementary-functions
kind: map
statement: exp:(ℝ,+)≅(ℝ_{>0},·), log its inverse, log_b x=log x/log b, Γ with Γ(x+1)=xΓ(x), Γ(n)=(n−1)!, poles at 0,−1,−2,…; sin, cos, π. Values at rational arguments are given by enclosures of requested width; exact when known rational: log_b(b^k)=k.
as-functor: exp is an ordered group isomorphism; on ℚ it leaves ℚ except at 0 (Lindemann).
why: x>0 for log; b>0, b≠1; Γ not at non-positive integers
origin: native
compute: argument reduction and series with rigorous error bounds
engines: Sage: exp, log (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/real_mpfr.pyx), gamma (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/real_mpfr.pyx) ; AbstractAlgebra: exp (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/Real.jl), log (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/Real.jl) ; Nemo: gamma (https://github.com/Nemocas/Nemo.jl/blob/master/src/arb/Real.jl) ; PARI: exp, log, gamma, lngamma (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; SymPy: exp, log (https://github.com/sympy/sympy/blob/master/sympy/functions/elementary/exponential.py), gamma (https://github.com/sympy/sympy/blob/master/sympy/functions/special/gamma_functions.py)
formal: mathlib Real.exp, Real.expOrderIso, Real.log, Real.logb, Real.Gamma, Real.Gamma_add_one, Real.sin, Real.cos, Real.pi ; new for the enclosures as a specification
needs: ordered-fields.intervals-and-balls
test: log_2(8)=3 exactly, Γ(5)=24, exp(1)∈[2.718,2.719]; not: exp(1) is rational.
from: cap:reals.elementary-functions

### ordered-fields.sum-of-squares
kind: decision
statement: a∈K is a sum of squares iff positive in all orders. For number fields: Hasse, 4 squares suffice for totally positive a. For f∈ℝ(x_1..x_n): f≥0 everywhere iff sum of ≤2^n squares of rational functions (Artin, Pfister). Certificate: a=Σb_i².
as-functor: Submonoid ΣK²; Pythagoras number p(K).
why: rational functions: Motzkin's x⁴y²+x²y⁴−3x²y²+1≥0 is no sum of squares of polynomials
origin: native
compute: number fields: local-global; polynomials: semidefinite programming with exact rounding
engines: PARI: qfsolve (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Hecke: is_totally_positive (https://github.com/thofma/Hecke.jl/blob/master/src/NumField/ComplexEmbeddings/Generic.jl) ; SOS.m2 for Macaulay2
formal: mathlib IsSumSq, Nat.sum_four_squares (natural numbers only) ; new for the characterization by orders, number fields and Artin–Pfister
needs: ordered-fields.ordering 023.square-classes
test: 7 is a sum of 4 rational squares and not of 3; not: 1+√2 is a sum of squares in ℚ(√2).
from: Mathlib Algebra/Ring/SumsOfSquares ; Pfister 1967
