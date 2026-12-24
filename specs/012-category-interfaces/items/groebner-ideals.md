# groebner-ideals: Ideals of polynomial rings with a chosen monomial order and Gröbner basis
objects: (K, S, <, I, G): K a field, S finite, < a global monomial order on ℕ^S, I⊆K[S] an ideal, G a finite subset of I with (lt(g):g∈G)=lt(I). Variants over ℤ or a PID, and for local orders, are stated in their entries
morphisms: over a fixed (K,S,<): one arrow (I,G)→(J,H) when I⊆J. Changes of K along field maps and order-preserving renamings of S are functors between these categories
kind: chosen
paired-with: 047-ideals-r over K[S]; functor groebner-ideals.forget-basis
equality: same order, same ideal and same basis; restricted to reduced bases, equality of ideals and equality of bases coincide, which makes ideal equality decidable
forgets-to: groebner-ideals.forget-basis groebner-ideals.to-generated-ideals
parallel-routes: to 047 directly or through generated ideals: identity cell, by the definition of groebner-ideals.to-generated-ideals.

### groebner-ideals.forget-basis
kind: functor
statement: (I,G)↦I. Equivalent to the category of ideals of K[S], since arrows ignore G; surjective on objects by existence of Gröbner bases. The reduced basis is a strict section.
as-functor: Equivalence of 1-categories; the choice of G lives on objects only.
why: field, finite S, global order: for S infinite an ideal such as (x_1,x_2,…) has no finite basis
origin: native
compute: nothing to compute
engines: none
formal: new
needs: groebner-ideals.groebner-basis 047.ideal
test: The bases {x,y} and {x,y,x+y} of (x,y) have the same image; not: the functor is injective on objects.
from: api:047-A16 leaf:047-r16

### groebner-ideals.to-generated-ideals
kind: functor
statement: (I,G)↦(G, inclusion): the elements of G generate I. An arrow I⊆J is lifted to a matrix by division of each g∈G by H with a fixed division rule.
as-functor: A functor to generated ideals when an arrow there is the inclusion of ideals, or a matrix modulo rows in Syz(H); with chosen division matrices composition holds only up to such rows.
why: none
origin: derived groebner-ideals.normal-form
compute: division with quotients
engines: Macaulay2: quotientRemainder (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: division (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new from MonomialOrder.div_set (division with remainder by a set)
needs: groebner-ideals.normal-form generated-ideals.from-family
test: G={x²−y,xy−1,y²−x} gives 3 generators; not: every generating family is a Gröbner basis (x²−y, xy−1 for degree-lexicographic order).
from: api:047-A16 leaf:047-r16

### groebner-ideals.named-orders
kind: constructor
statement: Total orders on ℕ^n compatible with +: lex, invlex, deglex, degrevlex, weighted wdeglex and wdegrevlex for weights w∈ℤ_{>0}^n, and their negatives neglex, negdeglex, negdegrevlex, negwdeglex, negwdegrevlex, degneglex. α<β is decided by comparison of (weighted) degree, then the first or last difference.
as-functor: Points of the set of monomial orders on ℕ^n; permutations of variables act on it.
why: none
origin: derived 009.monomial-order
compute: a comparison of exponent vectors; equivalently a sort key in a linearly ordered group
engines: Sage: TermOrder, greater_tuple_degrevlex, sortkey_lex (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/term_order.py) ; Oscar: lex, degrevlex, wdegrevlex, neglex (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/orderings.jl) ; Singular: ring (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib MonomialOrder.lex, MonomialOrder.degLex ; new for invlex, degrevlex, the weighted orders and the negative orders (MonomialOrder requires a well-order)
needs: 009.monomial-order
test: With x>y>z: xz<y² in degrevlex and xz>y² in deglex; not: neglex is a well-order (1>x>x²>…).
from: m:rings:TermOrder m:rings:term_order m:rings:greater_tuple m:rings:greater_tuple_lex m:rings:greater_tuple_invlex m:rings:greater_tuple_deglex m:rings:greater_tuple_degrevlex m:rings:greater_tuple_degneglex m:rings:greater_tuple_wdeglex m:rings:greater_tuple_wdegrevlex m:rings:greater_tuple_neglex m:rings:greater_tuple_negdeglex m:rings:greater_tuple_negdegrevlex m:rings:greater_tuple_negwdeglex m:rings:greater_tuple_negwdegrevlex m:rings:sortkey m:rings:sortkey_lex m:rings:sortkey_invlex m:rings:sortkey_deglex m:rings:sortkey_degrevlex m:rings:sortkey_degneglex m:rings:sortkey_wdeglex m:rings:sortkey_wdegrevlex m:rings:sortkey_neglex m:rings:sortkey_negdeglex m:rings:sortkey_negdegrevlex m:rings:sortkey_negwdeglex m:rings:sortkey_negwdegrevlex m:rings:name m:rings:termorder_from_singular m:rings:singular_str m:rings:macaulay2_str m:rings:magma_str

### groebner-ideals.matrix-and-block-orders
kind: constructor
statement: For M∈Mat_{m×n}(ℝ) with trivial kernel on ℤ^n: α<_Mβ iff Mα<Mβ lexicographically. Every monomial order arises so (Robbiano). Block order of <_1 on ℕ^S, <_2 on ℕ^T: compare on S first, then on T. A weight order needs a tie-break by another order.
as-functor: Block product: MonOrd(S)×MonOrd(T)→MonOrd(S⊔T), associative, not symmetric.
why: trivial kernel for totality: M=(1 1) does not separate x from y
origin: native
compute: rational M: exact comparison; real M: decidable for algebraic entries
engines: Sage: greater_tuple_matrix, greater_tuple_block, sortkey_block, tuple_weight, blocks (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/term_order.py) ; Oscar: matrix_ordering (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/MPolyMap/flattenings.jl), weight_ordering (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/orderings.jl) ; Singular: ring (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib MonomialOrder ; new (matrix orders)
needs: groebner-ideals.named-orders 009.linear-order
test: Rows (1,1),(0,−1) give degrevlex in two variables; not: (1 2) alone gives a total order on ℕ².
from: m:rings:greater_tuple_matrix m:rings:greater_tuple_block m:rings:sortkey_matrix m:rings:sortkey_block m:rings:matrix m:rings:blocks m:rings:weights m:rings:tuple_weight m:rings:singular_moreblocks m:rings:is_block_order m:rings:is_weighted_degree_order

### groebner-ideals.global-and-local-orders
kind: decision
statement: Global: 1<x_s for all s, equivalently a well-order for finite S. Local: x_s<1 for all s. Otherwise mixed. For <, the ring of the order is K[S]_{lt=1}={f/u: lt(u)=1}: K[S] if global, K[S]_{(S)} if local.
as-functor: Decomposition of the set of monomial orders into three subsets; local orders are the opposites of global ones.
why: finite S for the well-order (Dickson): for infinite S, x_1>x_2>… is possible in a global order
origin: native
compute: compare 1 with each variable
engines: Sage: is_global, is_local (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/term_order.py) ; Oscar: is_global (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/groebner/factoring.jl), is_local (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-localizations.jl), is_mixed (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/orderings.jl)
formal: mathlib MonomialOrder.wellFoundedLT_syn, MonomialOrder.bot_eq_zero (every MonomialOrder is global) ; new for local and mixed orders, the equivalence and the ring of the order
needs: groebner-ideals.matrix-and-block-orders
test: degrevlex is global and negdegrevlex is local; not: lex on x>y as a block of a local and a global order is global.
from: m:rings:is_global m:rings:is_local

### groebner-ideals.leading-term
kind: map
statement: For f≠0: lm(f) the largest monomial of f, lc(f) its coefficient, lt(f)=lc(f)lm(f). lm(fg)=lm(f)lm(g) and lm(f+g)≤max(lm f,lm g) if f+g≠0. For f=0, lt(0)=0 and lm is undefined.
as-functor: lm:(K[S]∖0,·)→ℕ^S is a monoid morphism; lt is multiplicative, not additive.
why: nonzero; K a domain for multiplicativity (over ℤ/4, (2x)(2x)=0)
origin: native
compute: maximum over the support
engines: Sage: lt, lm, lc (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: leading_term, leading_monomial (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/MPoly.jl) ; Macaulay2: leadTerm, leadMonomial, leadCoefficient (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: lead, leadcoef, leadmonom (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: LT (https://github.com/sympy/sympy/blob/master/sympy/parsing/latex/_antlr/latexparser.py), LM (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py), LC (https://github.com/sympy/sympy/blob/master/sympy/polys/polyclasses.py)
formal: mathlib MonomialOrder.leadingTerm ; MonomialOrder.leadingCoeff ; MonomialOrder.degree_mul
needs: 022.polynomial-ring groebner-ideals.named-orders
test: lt(3xy²+x²) is 3xy² for deglex and x² for lex with x>y; not: lt(f+g)=lt(f)+lt(g).
from: m:rings:lt m:rings:lm m:rings:lc

### groebner-ideals.initial-ideal
kind: constructor
statement: in(I)=(lm(f): 0≠f∈I), a monomial ideal; I⊆J implies in(I)⊆in(J), and I⊆J with in(I)=in(J) implies I=J. dim K[S]/I in each degree equals that of K[S]/in(I) for homogeneous I. in(I)in(J)⊆in(IJ).
as-functor: Monotone map Ideal(K[S])→monomial ideals, lax monoidal; not compatible with sums.
why: sums: I=(x), J=(x+y): in(I)+in(J)=(x) for x>y, while in(I+J)=(x,y)
origin: native
compute: leading monomials of a Gröbner basis
engines: Oscar: leading_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/groebner/leading-ideal.jl) ; Macaulay2: leadTerm (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: lead (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib MonomialOrder.leadingTerm, MonomialOrder.span_leadingTerm_eq_span_monomial₀ (in(I) as the span of leading terms) ; new for monotonicity, equality of ideals with equal in(I), dimensions and products
needs: groebner-ideals.leading-term 047.generated-by
test: in((x²−y,xy−1))=(x²,xy,y²) for deglex; not: it is (x²,xy).
from: Oscar leading_ideal ; Cox–Little–O'Shea ch. 2

### groebner-ideals.groebner-basis
kind: constructor
statement: A finite G⊆I with in(I)=(lm(g):g∈G); then G generates I. It is reduced if lc(g)=1 and no monomial of g is divisible by lm(h) for h≠g; for each (I,<) there is exactly one reduced Gröbner basis.
as-functor: Section I↦G_red of groebner-ideals.forget-basis on objects. Stable under field extension: G_red(I⊗L)=G_red(I) for K⊆L.
why: K a field for monic normalisation; finite S (Noetherian) for finite G; < global for termination of division: with a local order 1−x divides x for ever
origin: native
compute: Buchberger, F4, F5; equality test in K is needed; worst case doubly exponential degrees in |S|
engines: Sage: groebner_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/ideal.py) ; Oscar: groebner_basis, standard_basis (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubModuleOfFreeModule.jl) ; Macaulay2: gb (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: groebner, std, slimgb (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: groebner (https://github.com/sympy/sympy/blob/master/sympy/polys/groebnertools.py) ; GAP: ReducedGroebnerBasis (https://docs.gap-system.org/doc/ref/chap0.html)
formal: lean-categories MonomialOrder.IsGroebnerBasis, MonomialOrder.IsGroebnerBasis.IsMinimal, MonomialOrder.IsGroebnerBasis.IsReduced (definitions) ; new for finiteness, generation of I and existence and uniqueness of the reduced basis
needs: groebner-ideals.initial-ideal 047.is-finitely-generated
test: For (x²−y,xy−1), deglex x>y: {x²−y,xy−1,y²−x}; not: {x²−y,xy−1} is a Gröbner basis.
from: api:047-A16 leaf:047-r16 cap:ideals.groebner-basis m:rings:groebner_basis m:rings:MPolynomialIdeal m:rings:MPolynomialIdeal_singular_repr m:rings:std

### groebner-ideals.normal-form
kind: map
statement: Division: for f and an ordered list G, f=Σq_ig_i+r with no monomial of r divisible by any lm(g_i) and lm(q_ig_i)≤lm(f). If G is a Gröbner basis, r=NF_G(f) depends only on I and <; NF is K-linear and f∈I iff NF(f)=0.
as-functor: K-linear section K[S]/I→K[S] of the projection with image the span of standard monomials; not a ring morphism.
why: Gröbner: dividing xy²−x by (xy+1,y²−1) in the two orders gives −x−y and 0
origin: native
compute: long division; terminates for global orders
engines: Sage: reduce (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Oscar: normal_form, reduce (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/ModuleGens.jl), divrem (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly.jl) ; Macaulay2: quotientRemainder (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: reduce (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: reduced (https://github.com/sympy/sympy/blob/master/sympy/polys/numberfields/modules.py)
formal: mathlib MonomialOrder.div_set ; MonomialOrder.div
needs: 022.polynomial-ring groebner-ideals.leading-term
test: NF(x³)=1 for {x²−y,xy−1,y²−x}, since x³→xy→1; not: NF(fg)=NF(f)NF(g).
from: api:047-A16 leaf:047-r16 cap:ideals.polynomial-normal-form

### groebner-ideals.buchberger-criterion
kind: decision
statement: S(f,g)=(L/lt f)f−(L/lt g)g, L=lcm(lm f,lm g). A finite G is a Gröbner basis of (G) iff every S(g_i,g_j) has remainder 0 on division by G. Pairs with coprime leading monomials reduce to 0.
as-functor: The relations between lt(g_i) lift to syzygies of G, giving generators of Syz(G) (Schreyer).
why: K a field: over ℤ, xy=x·3y−y·2x lies in (2x,3y) while 1 is divisible by neither 2 nor 3, so G-polynomials from gcds of leading coefficients are needed
origin: native
compute: finitely many divisions
engines: Sage: basis_is_groebner (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: is_groebner_basis (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/groebner/reduce.jl) ; SymPy: is_groebner (https://github.com/sympy/sympy/blob/master/sympy/polys/groebnertools.py)
formal: mathlib MonomialOrder.sPolynomial ; new (criterion)
needs: groebner-ideals.normal-form generated-ideals.syzygies
test: S(x²−y,xy−1)=x−y² for {x²−y,xy−1}, which is nonzero, so this is not a basis; not: every pair of generators passes.
from: m:rings:basis_is_groebner

### groebner-ideals.standard-monomials
kind: constructor
statement: B={x^α∉in(I)}; its classes form a K-basis of K[S]/I (Macaulay). B is finite iff I is zero-dimensional or (1), and then dim_K K[S]/I=|B|≥ the number of K̄-points of V(I), with equality iff I is radical (K perfect).
as-functor: Coordinates K[S]/I≅K^(B); a map to based modules, depending on <.
why: perfect: for K=F_p(t), (x^p−t) is radical with one K̄-point and dimension p
origin: native
compute: complement of a monomial ideal
engines: Sage: normal_basis, vector_space_dimension (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: monomial_basis (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Methods.jl), vector_space_dim (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/FreeMod.jl) ; Macaulay2: basis, degree (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: kbase, vdim (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib MvPolynomial.basisMonomials ; new (quotient basis)
needs: groebner-ideals.initial-ideal groebner-ideals.normal-form 054.basis
test: For (x²−y,xy−1): {1,x,y}, dimension 3; not: the set B is independent of <.
from: m:rings:normal_basis m:rings:vector_space_dimension

### groebner-ideals.elimination
kind: constructor
statement: For S=X⊔Y and an order in which every monomial involving X exceeds all monomials in Y, G∩K[Y] is a Gröbner basis of I∩K[Y]. Kernels of K-algebra maps K[Y]→K[X]/J are the eliminations of (y−φ(y))+J.
as-functor: Contraction along K[Y]→K[X⊔Y], computed as intersection of bases.
why: elimination order: for degree orders G∩K[Y] can miss elements
origin: derived groebner-ideals.groebner-basis 047.contraction
compute: one Gröbner basis for a block order, or resultants when there are two polynomials
engines: Sage: elimination_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: eliminate (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/PBWAlgebra.jl) ; Macaulay2: eliminate (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: eliminate (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.comap ; new (elimination theorem)
needs: groebner-ideals.groebner-basis 047.contraction groebner-ideals.matrix-and-block-orders
test: Eliminating t from (x−t²,y−t³) gives (x³−y²); not: V(I∩K[Y]) equals the projection of V(I) (xy−1 projects to y≠0).
from: m:rings:elimination_ideal m:rings:remove_var

### groebner-ideals.dimension-from-basis
kind: map
statement: dim K[S]/I = the largest |T|, T⊆S, with no monomial of in(I) in K[T] alone; −1 for I=(1). T is then independent modulo I. For a degree-compatible order the same holds for the affine Hilbert polynomial degree.
as-functor: Invariant of I, independent of <; monotone decreasing in I.
why: none
origin: derived groebner-ideals.initial-ideal
compute: minimum vertex-cover type search on supports of the leading monomials
engines: Sage: dimension (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; AbstractAlgebra: dim (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/generic/FreeModule.jl) ; Macaulay2: dim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: dim (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib ringKrullDim ; new (computation from in(I))
needs: groebner-ideals.initial-ideal 022.krull-dimension
test: (xz,yz) has dimension 2; not: codimension equals the number of generators.
from: m:rings:dimension

### groebner-ideals.hilbert-series
kind: map
statement: For homogeneous I (positive weights allowed): H(t)=Σ_d dim_K(K[S]/I)_d t^d=N(t)/Π(1−t^{w_s}). For weights 1, H=Q(t)/(1−t)^d with Q(1)≠0, d the dimension and Q(1) the degree; dim_K(K[S]/I)_m=P(m) for m≫0, P the Hilbert polynomial of degree d−1.
as-functor: Additive on graded exact sequences; depends only on in(I).
why: homogeneous: for inhomogeneous I use dimensions of the filtration by degree; positive weights for finite dimensions
origin: native
compute: recursion on monomial ideals
engines: Sage: hilbert_series, hilbert_numerator, hilbert_polynomial (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: hilbert_series (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/hilbert.jl), hilbert_polynomial, hilbert_function (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-affine-algebras.jl) ; Macaulay2: hilbertSeries, hilbertPolynomial, hilbertFunction (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: hilb, hilbPoly (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Polynomial.hilbertPoly, Polynomial.coeff_mul_invOneSubPow_eq_hilbertPoly_eval (P from Q(t)/(1−t)^d) ; lean-categories LeanCategories.Algebra.HilbertFunction, LeanCategories.Algebra.GradedModuleHilbertPolynomialData (definitions) ; new for the rational form of H(t) of K[S]/I, dimension and degree
needs: groebner-ideals.initial-ideal groebner-ideals.dimension-from-basis
test: Twisted cubic: H=(1+2t)/(1−t)², P(m)=3m+1; not: P(m) equals the Hilbert function for all m≥0 (fails for (x,y)² in K[x,y,z] at m=0).
from: m:rings:hilbert_series m:rings:hilbert_numerator m:rings:hilbert_polynomial

### groebner-ideals.degree-and-genus
kind: map
statement: For homogeneous I with Hilbert polynomial P of degree r: degree=r!·lead(P), arithmetic genus p_a=(−1)^r(P(0)−1). For a curve the geometric genus is the genus of the normalisation of each component and is ≤p_a for an integral curve over an algebraically closed field.
as-functor: Invariants of the projective scheme with its embedding (degree) or without it (genus).
why: I≠irrelevant so that P≠0; integral for geometric≤arithmetic: truth, two skew lines have p_a=−1, and a double line can have any negative p_a
origin: derived groebner-ideals.hilbert-series
compute: from P; geometric genus by normalisation
engines: Sage: genus (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: degree (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Curves/ProjectivePlaneCurve.jl), arithmetic_genus (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/ProjectiveSchemes/Objects/Attributes.jl) ; Macaulay2: degree, genus (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: genus, mult (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: lean-categories LeanCategories.AlgebraicGeometry.projectiveDegreeValueData (definition of the degree) ; new for the arithmetic and geometric genus
needs: groebner-ideals.hilbert-series
test: Plane cubic: P(m)=3m, degree 3, p_a=1; y²z=x³ has geometric genus 0; not: arithmetic and geometric genus agree for the cuspidal cubic.
from: m:rings:genus

### groebner-ideals.regularity-degrees
kind: map
statement: Castelnuovo–Mumford regularity: max{j−i: β_{ij}(K[S]/I)≠0}. For a sequence of forms of degrees d_1..d_m in n variables, the degree of semi-regularity is the index of the first non-positive coefficient of Π(1−t^{d_i})/(1−t)^n, when it exists.
as-functor: reg is an invariant of graded modules; reg(I)=reg(gin_{revlex}(I)) over an infinite field (Bayer–Stillman). The second number depends only on (n,d_i).
why: m≥n: truth, for m<n all coefficients are positive, and for m=n the first non-positive one is at Σ(d_i−1)+1; homogeneous of positive degree
origin: native
compute: minimal resolution; power series coefficients
engines: Sage: degree_of_semi_regularity (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: cm_regularity (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl) ; Macaulay2: regularity (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: regularity (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new
needs: generated-ideals.free-resolution
test: Three quadrics in 2 variables: (1−t²)³/(1−t)²=1+2t+0·t²−…, index 2; not: reg(I) equals the largest generator degree.
from: m:rings:degree_of_semi_regularity

### groebner-ideals.order-conversion
kind: map
statement: From (I,<_1,G_1) compute the reduced basis for <_2. The two reduced bases determine each other through I.
as-functor: Isomorphism between the sets of reduced bases for <_1 and <_2, over the identity of ideals.
why: FGLM needs K[S]/I finite-dimensional; the Gröbner walk does not
origin: derived groebner-ideals.groebner-basis
compute: FGLM: linear algebra in dimension D in O(|S|D³); walk through the Gröbner fan; Hilbert-driven
engines: Sage: transformed_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: fglm (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/groebner/fglm.jl), groebner_walk (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/GroebnerWalk/src/common.jl) ; Singular: fglm, stdfglm (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new
needs: groebner-ideals.groebner-basis groebner-ideals.standard-monomials
test: (x²−y,xy−1): lex x>y gives {x−y²,y³−1}; not: FGLM applies to (xy) in K[x,y].
from: m:rings:transformed_basis

### groebner-ideals.groebner-fan
kind: constructor
statement: For I and w∈ℝ_{≥0}^S, in_w(I) is spanned by top-weight parts. The closures of the classes {w: in_w(I)=in_<(I)} are finitely many cones, one for each reduced Gröbner basis of I. The union of reduced bases with marked terms is a universal Gröbner basis.
as-functor: Constructor to polyhedral fans; invariant under renaming variables. For homogeneous I the fan is complete in ℝ^S.
why: homogeneous (positive grading) for completeness
origin: native
compute: flip through facets starting from one reduced basis
engines: Sage: groebner_fan (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py), reduced_groebner_bases (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/groebner_fan.py) ; gfan
formal: new
needs: groebner-ideals.groebner-basis groebner-ideals.matrix-and-block-orders
test: (x−y) has two cones, in(I)=(x) or (y); not: an ideal has infinitely many initial ideals over all orders.
from: m:rings:groebner_fan

### groebner-ideals.comprehensive-basis
kind: constructor
statement: For I⊆K[A][S] with parameters A: a finite partition of the affine space K̄^A into locally closed segments and, for each, a finite G_i⊆family of polynomials with coefficients regular on the segment whose specialisation at every point a of the segment is the reduced Gröbner basis of I_a up to units.
as-functor: Stratification of parameter space on which I↦G_red commutes with specialisation.
why: specialisation without segments fails: (ax−1) at a=0 is (1)
origin: native
compute: Montes' algorithm; Suzuki–Sato
engines: Sage: groebner_cover (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Singular: grobcov (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new
needs: groebner-ideals.groebner-basis 022.evaluation
test: (ax+b): segments a≠0:{x+b/a}; a=0,b≠0:{1}; a=b=0:∅; not: one generic basis over K(a,b) specialises correctly everywhere.
from: m:rings:groebner_cover

### groebner-ideals.triangular-decomposition
kind: constructor
statement: For zero-dimensional I over K: triangular sets T_1..T_k (T_i={f_1(x_1),f_2(x_1,x_2),…}, f_j monic in x_j) with V(I)=∪V(T_i), disjoint union for the Möller and Lazard variants. In positive dimension: regular chains with leading coefficients (initials) not vanishing.
as-functor: A choice; the zero-sets are pairwise disjoint pieces over K̄, stable under Gal(K̄/K).
why: zero-dimensional for monic f_j
origin: native
compute: from a lex basis by splitting along gcds in products of fields
engines: Sage: triangular_decomposition (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Singular: triangL, triangLfak, triangM (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new
needs: groebner-ideals.groebner-basis groebner-ideals.standard-monomials
test: (x²−1,(x−1)y,y²−y): x=1 with y∈{0,1}, x=−1 with y=0, two triangular sets; not: this ideal is itself generated by one triangular set.
from: m:rings:triangular_decomposition

### groebner-ideals.solution-set
kind: constructor
statement: For zero-dimensional I and a field L⊇K: the finite set V_L(I)={p∈L^S: f(p)=0 ∀f∈I}=Hom_K(K[S]/I,L); |V_L(I)|≤dim_K K[S]/I.
as-functor: Contravariant functor in I, covariant in L; its values are Hom-sets of K-algebras K[S]/I→L.
why: zero-dimensional: (x−y)⊂ℚ[x,y] has infinitely many solutions; equality of the bound needs L algebraically closed, I radical and K perfect: x²+1 has no root in ℝ; x^p−t over F_p(t) is radical with one root
origin: native
compute: triangular sets plus root finding in L; eigenvalues of multiplication matrices for approximate points; rational univariate representation for real points
engines: Sage: variety (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: rational_solutions, real_solutions (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/solving.jl) ; Singular: solve (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: solve_poly_system (https://github.com/sympy/sympy/blob/master/sympy/solvers/polysys.py) ; Macaulay2: decompose (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib MvPolynomial.zeroLocus ; new for the bound by the dimension
needs: groebner-ideals.triangular-decomposition 022.evaluation 047.zero-locus
test: (x²+1,y−x): empty over ℚ, two points over ℚ(i); not: |V_K̄(I)|=dim K[S]/I for I=(x²).
from: m:rings:variety

### groebner-ideals.strong-basis-over-pid
kind: constructor
statement: Over a PID A: G⊆I such that for each f∈I some g∈G has lt(g)|lt(f), coefficients included. It exists and is finite; minimal ones have leading terms unique up to units. Over a field it is an ordinary Gröbner basis. Reduction modulo a prime p of G is a Gröbner basis of I mod p when p divides no lc(g).
as-functor: A choice of basis over the ideal; localises to a Gröbner basis over Frac(A).
why: PID: over a Noetherian ring only the weak form (ideals of leading coefficients) exists
origin: native
compute: Buchberger with S- and G-polynomials; Euclidean A with chosen remainders gives a unique normal form
engines: Sage: groebner_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/ideal.py) ; Oscar: groebner_basis (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubModuleOfFreeModule.jl) ; Singular: std (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; Macaulay2: gb (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: new
needs: groebner-ideals.buchberger-criterion generated-ideals.principal-generator
test: (2x,3y)⊂ℤ[x,y] has strong basis {2x,3y,xy}; not: {2x,3y} is strong.
from: Singular rings with integer coefficients ; Oscar groebner_basis over ZZ

### groebner-ideals.standard-basis-local
kind: constructor
statement: For a local order, G⊆I generating I·K[S]_{(S)} with in(I)=(lm(g)). Mora's weak normal form: uf=Σq_ig_i+r with lt(u)=1 a unit of the local ring. Then f∈IK[S]_{(S)} iff the weak normal form is 0. Multiplicity and Milnor and Tjurina numbers are read from standard monomials.
as-functor: Computes in the localisation at the origin; functorial for the localisation map only.
why: local order: ordinary division of x by x−x² does not terminate
origin: native
compute: Mora's tangent cone algorithm
engines: Oscar: standard_basis (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubModuleOfFreeModule.jl), standard_basis_highest_corner (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/groebner/general.jl) ; Singular: std, milnor, tjurina, mult (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new
needs: groebner-ideals.global-and-local-orders 022.localization-at-prime groebner-ideals.leading-term
test: In K[x]_{(x)}, (x−x²)=(x), standard basis {x} up to a unit; not: x∈(x−x²) in K[x].
from: Singular std ; Oscar standard_basis

### groebner-ideals.homogenisation
kind: functor
statement: For f of degree d: f^h=x_0^d f(x/x_0); I^h=(f^h:f∈I)=((f_i^h):x_0^∞) for generators f_i. Setting x_0=1 gives I back; I^h is saturated for x_0. The irrelevant ideal is (x_s:s∈S), whose zero-locus in projective space is empty.
as-functor: Monotone section of dehomogenisation: homogeneous x_0-saturated ideals ↔ ideals of K[S], a bijection.
why: saturation: for (y−x²,z−x³) the homogenised generators cut out also a line at infinity
origin: derived groebner-ideals.groebner-basis 047.saturation
compute: homogenise a Gröbner basis for a degree-compatible order
engines: Sage: homogenize (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial.pyx), irrelevant_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ring_base.pyx) ; Macaulay2: homogenize (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: homog (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib MvPolynomial.IsHomogeneous ; new for homogenisation and saturation
needs: groebner-ideals.groebner-basis 047.saturation
test: (y−x²)^h=(yw−x²); not: (f_1,f_2)^h=(f_1^h,f_2^h) always.
from: m:rings:irrelevant_ideal m:rings:homogenize

### groebner-ideals.subalgebra-bases
kind: constructor
statement: For a subalgebra A=K[f_1..f_k]⊆K[S], a SAGBI basis is F⊆A with K[lm(f):f∈F]=span(lm(a):a∈A). Subduction then decides a∈A and returns a polynomial expression. It need not be finite.
as-functor: Analogue of groebner-ideals.groebner-basis for subrings; deforms A to a semigroup algebra.
why: finiteness fails: K[x+y,xy,xy²] in K[x,y] has no finite one for any order
origin: native
compute: finite cases by completion; membership in A in general by elimination with tag variables
engines: Macaulay2: sagbi (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: sagbi (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; Oscar: subalgebra_membership (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-affine-algebras.jl)
formal: new
needs: groebner-ideals.leading-term groebner-ideals.elimination
test: Symmetric polynomials in x,y: {x+y,xy} is a SAGBI basis; not: every finitely generated subalgebra has a finite SAGBI basis.
from: Macaulay2 SubalgebraBases ; Singular sagbi.lib

### groebner-ideals.toric-ideals
kind: constructor
statement: For A∈ℤ^{d×n}, I_A=ker(K[x_1..x_n]→K[t^{±1}],x_j↦t^{a_j})=(x^{u⁺}−x^{u⁻}:u∈ker A∩ℤ^n), a prime ideal generated by binomials. Its reduced Gröbner bases consist of binomials; the Graver basis contains every reduced Gröbner basis.
as-functor: Functor of the affine monoid ℕA; K[x]/I_A≅K[ℕA].
why: a lattice basis u of ker A is not enough: generators need saturation by x_1⋯x_n
origin: native
compute: saturation (4ti2); lattice algorithms
engines: Oscar: toric_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/ToricVarieties/NormalToricVarieties/attributes.jl) ; Singular: toric_ideal (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; 4ti2 markov
formal: new
needs: groebner-ideals.groebner-basis 020.monoid-ring 047.saturation
test: A=(2 3): I_A=(x³−y²) ; not: I_A for A=(1 2 3) is generated by one binomial.
from: Singular toric.lib ; Oscar toric_ideal

### groebner-ideals.noether-normalisation
kind: constructor
statement: For I≠(1): d=dim K[S]/I and elements y_1..y_d∈K[S]/I, algebraically independent, with K[y_1..y_d]→K[S]/I finite. For infinite K the y_i can be linear forms in S; for homogeneous I homogeneous of equal degree.
as-functor: A choice; it exhibits K[S]/I as a finite module over a polynomial ring, of rank ≥1.
why: infinite K for linear y_i: over F2 the plane curve xy(x+y)=0 contains the zero line of each of the three nonzero linear forms, so none of them works
origin: native
compute: random linear changes of variables, tested by a lex or block Gröbner basis
engines: Oscar: noether_normalization (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-affine-algebras.jl) ; Macaulay2: noetherNormalization (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: noetherNormal (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib exists_finite_inj_algHom_of_fg
needs: groebner-ideals.dimension-from-basis 022.finiteness-of-morphisms
test: K[x,y]/(xy−1) is finite over K[x+y]; not: it is finite over K[x].
from: Mathlib RingTheory/NoetherNormalization ; Oscar noether_normalization

### groebner-ideals.noncommutative-basis
kind: constructor
statement: For a G-algebra (PBW algebra) A=K⟨x_1..x_n | x_jx_i=c_{ij}x_ix_j+d_{ij}⟩ with c_{ij}≠0, lm(d_{ij})<x_ix_j and the non-degeneracy conditions: a left Gröbner basis G of a left ideal has lm(I)=∪(ℕ^n+lm(g)). A two-sided basis is a left basis of the two-sided ideal. Finite ones exist; free resolutions follow by left syzygies.
as-functor: As groebner-ideals.groebner-basis with left ideals of A.
why: non-degeneracy for x^α to be a basis; for free algebras finite Gröbner bases can fail to exist
origin: native
compute: left Buchberger algorithm (Plural)
engines: Sage: twostd, NCPolynomialIdeal (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: pbw_algebra, left_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/PBWAlgebra.jl) ; Singular: twostd (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new
needs: groebner-ideals.groebner-basis 020.presented-ring 020.two-sided-ideal
test: In the Weyl algebra ∂x=x∂+1, the left ideal (x,∂) is (1); not: the left ideal A∂ is two-sided.
from: m:rings:NCPolynomialIdeal m:rings:std m:rings:twostd m:rings:res
