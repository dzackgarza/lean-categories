# 009-linear-orders: Linearly ordered sets
objects: a poset L in which any two elements are comparable. The empty order is allowed. The order is data on the set and is independent of any listing of the elements.
morphisms: monotone maps; full subcategory of 008-partial-orders. Injective monotone maps are exactly the strictly monotone maps and the order embeddings.
kind: both-none
paired-with: none
equality: as in 008-partial-orders; for a decidable linear order equality follows from ≤ both ways. Order type is isomorphism class, not equality.
forgets-to: 009.forget-to-partial-orders 009.forget-to-distributive-lattices 009.forget-to-sets
parallel-routes: (009.forget-to-distributive-lattices then to posets) and 009.forget-to-partial-orders on all monotone maps: cell 009.lattice-route-comparison

### 009.linear-order
kind: constructor
statement: From a poset, or a set X with a reflexive, antisymmetric, transitive relation R, such that xRy or yRx for all x, y; refuses with an incomparable pair otherwise.
as-functor: object of LinOrd, full subcategory of PartOrd on the total ones.
why: none
origin: native
compute: finite carrier given by a list of elements and a decidable relation: check all pairs. Infinite: decidable R with supplied proof.
engines: Sage: FinitePoset.is_chain (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib LinOrd (LinearOrder)
needs: 008.poset
test: {1,2,4} by divisibility. not: {2,3} by divisibility.
from: api:009-A02 leaf:009-r02; Mathlib Order/Category/LinOrd.lean

### 009.forget-to-partial-orders
kind: functor
statement: LinOrd ⊂ PartOrd, full; closed under subposets and duals, not under products or coproducts. There is no reflection: a universal map η from the 2-antichain {a,b} would have η(a) ≤ η(b) or η(b) ≤ η(a), and the map to {0<1} reversing that does not factor.
as-functor: fully faithful; has no left adjoint.
why: none
origin: native
compute: immediate.
engines: none
formal: lean-categories LeanCategories.Foundation.linearOrdersToPartialOrders ; mathlib LinOrd.hasForgetToLat
needs: 009.linear-order 008.poset
test: ≤ of L and of its image are the same map. not: every poset has a universal monotone map to a linear order.
from: api:009-A03 leaf:009-r03

### 009.forget-to-distributive-lattices
kind: functor
statement: x ∧ y = min, x ∨ y = max; a monotone map of linear orders preserves both, so this is a fully faithful functor to distributive lattices.
as-functor: LinOrd → DistLat, fully faithful, image the distributive lattices in which x ∨ y is always x or y.
why: none
origin: native
compute: from ≤.
engines: none
formal: mathlib LinOrd.hasForgetToLat (the functor to Lat), instDistribLatticeOfLinearOrder ; new for the target DistLat and full faithfulness
needs: 009.linear-order distributive-lattices.is-distributive
test: max(2,5) = 5. not: every monotone map of posets preserves existing maxima of pairs.
from: ; Mathlib Order/Category/LinOrd.lean

### 009.lattice-route-comparison
kind: cell
statement: The composite LinOrd → DistLat → PartOrd equals 009.forget-to-partial-orders: identity comparison.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: new identity 2-cell
needs: 009.forget-to-distributive-lattices 009.forget-to-partial-orders
test: identity on ℤ. not: the component is n ↦ −n.
from: ; owner of the diamond

### 009.forget-to-sets
kind: functor
statement: U : LinOrd → Sets, the composite of 009.forget-to-partial-orders and 008.forget-to-sets.
as-functor: faithful, not full; no left adjoint.
why: none
origin: derived 008.forget-to-sets 009.forget-to-partial-orders
compute: immediate.
engines: none
formal: mathlib LinOrd (its CategoryTheory.ConcreteCategory instance)
needs: 009.forget-to-partial-orders 008.forget-to-sets
test: U(3-chain) has 3 elements. not: a set of 2 elements has a free linear order on it.
from: api:009-A03 leaf:009-r03

### 009.compare
kind: map
statement: cmp : U(L)² → {<,=,>}; exactly one of x < y, x = y, x > y. ≤ and < are 008.le and 008.lt of the underlying poset and are not published again.
as-functor: map in Sets; preserved by injective monotone maps.
why: none
origin: derived 008.le 009.forget-to-partial-orders
compute: decidable when ≤ is.
engines: none
formal: mathlib cmp
needs: 008.le 009.linear-order
test: cmp(1/3,1/2) is <. not: cmp(1/2,2/4) is <.
from: api:009-A03 leaf:009-r03 api:009-A05 leaf:009-r05

### 009.dual
kind: functor
statement: L^op, again linear; the underlying map of an arrow is unchanged. Covariant with square the identity.
as-functor: LinOrd → LinOrd, involutive isomorphism.
why: none
origin: derived 008.dual 009.forget-to-partial-orders
compute: immediate.
engines: none
formal: mathlib LinOrd.dualEquiv
needs: 008.dual 009.linear-order
test: ℤ^op ≅ ℤ by negation. not: ℕ^op ≅ ℕ.
from: api:009-A04 leaf:009-r04

### 009.finite-chain
kind: constructor
statement: For n ∈ ℕ the n-chain [n] = {0<1<…<n−1}, and its dual with n−1 < … < 0. The two are isomorphic by i ↦ n−1−i, but are different orders on the same set for n ≥ 2.
as-functor: objects [n]; with all monotone maps between n ≥ 1 they form the simplex category.
why: n finite: definition.
origin: native
compute: immediate.
engines: Macaulay2: Posets::chain (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib NonemptyFinLinOrd (nonempty finite linear orders; the objects are the core types Fin n)
needs: 009.linear-order 009.dual
test: in [3]^op, 2 ≤ 0. not: in [3], 2 ≤ 0.
from: api:009-A01 leaf:009-r01

### 009.finite-classification
kind: theorem
statement: Every finite linear order with n elements is isomorphic to [n] by exactly one isomorphism, x ↦ |{y : y < x}|; so finite linear orders have no nontrivial automorphisms.
as-functor: Core(finite linear orders) ≃ discrete category ℕ.
why: finiteness: truth, ℤ has nontrivial automorphisms.
origin: native
compute: sorting.
engines: Sage: FinitePoset.sorted (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib Finset.orderIsoOfFin
needs: 009.finite-chain 005.cardinality
test: {5,2,9} ⊂ ℤ: 2↦0, 5↦1, 9↦2. not: [2] has 2 automorphisms.
from: m:orders:sorted; Mathlib Data/Finset/Sort.lean

### 009.number-orders
kind: constructor
statement: The usual orders on ℕ, ℤ, ℚ and ℝ, with x ≤ y iff y − x is a sum of squares (ℤ: four squares; ℝ: one) or, on ℕ, y = x + z for some z. Inclusions ℕ ⊂ ℤ ⊂ ℚ ⊂ ℝ are order embeddings.
as-functor: four points 1 → Ob(LinOrd) with three arrows.
why: none
origin: native
compute: exact on ℕ, ℤ, ℚ, real algebraic numbers. For computable reals x < y is semidecidable and x ≤ y is not decidable.
engines: none
formal: mathlib Real.linearOrder
needs: 009.linear-order
test: √2 < 3/2. not: 22/7 ≤ π.
from: api:009-A05 leaf:009-r05

### 009.lexicographic-product
kind: constructor
statement: For linear L_1,…,L_n, or a well-ordered index set I, the set of tuples ordered by the first differing coordinate; a linear order. For two factors this is 008.ordinal-product.
as-functor: functorial for strictly monotone maps in each factor and all monotone maps in the last.
why: well-ordered I: truth, otherwise there may be no first difference.
origin: derived 008.lexicographic-power 009.forget-to-partial-orders
compute: finite I.
engines: none
formal: mathlib Pi.Lex, Prod.Lex.instLinearOrder
needs: 008.lexicographic-power 008.ordinal-product
test: (0,9) < (1,0) in ℕ². not: (0,9) < (1,0) in the componentwise order.
from: ; survey 2.3

### 009.ordinal-sum
kind: constructor
statement: Σ_{i∈I} L_i for a linear order I: i-th blocks placed one after another; 008.lexicographic-sum of linear orders over a linear order is linear. For I = {0<1}: L_0 ⊕ L_1.
as-functor: for fixed I a functor in the family.
why: none
origin: derived 008.lexicographic-sum 009.forget-to-partial-orders
compute: from the parts.
engines: none
formal: mathlib Sum.Lex.linearOrder
needs: 008.lexicographic-sum
test: ℕ ⊕ ℕ has two elements without predecessor. not: ℕ^op ⊕ ℕ ≅ ℕ ⊕ ℕ^op.
from: ; survey 2.3

### 009.limit
kind: universal
statement: A diagram has a limit in LinOrd when its limit in posets is linear, and that is then the limit: equalizers always, pullbacks when the fibre product is a chain (for example along an injective map); the one-point order is terminal. Binary products of orders with ≥ 2 elements do not exist in LinOrd.
as-functor: partial right adjoint to constant diagrams; 009.forget-to-partial-orders creates those that exist there.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: none
formal: new limits in LinOrd and a proof that [2]×[2] is absent
needs: 008.limit 009.forget-to-partial-orders
test: the equalizer of two monotone maps is an induced suborder. not: [2]×[2] exists in LinOrd.
from: ; survey 2.3

### 009.directed-colimit
kind: universal
statement: Directed colimits of linear orders are computed in Sets with x ≤ y iff it holds at some stage. Coproducts of two nonempty orders do not exist in LinOrd.
as-functor: 009.forget-to-partial-orders creates directed colimits.
why: directedness: truth.
origin: derived 008.directed-colimit 009.forget-to-partial-orders
compute: at a finite stage.
engines: none
formal: new directed colimits in LinOrd
needs: 008.directed-colimit 009.linear-order
test: ℚ is the union of its finite subsets. not: 1 ⊔ 1 exists in LinOrd.
from: ; mathematics

### 009.interval
kind: map
statement: 008.interval in a linear order. S ⊆ L is convex if x, z ∈ S and x ≤ y ≤ z imply y ∈ S; a nonempty convex S consists of the elements of L between its infimum and supremum in 009.dedekind-completion, each end in or out. Intersections of convex subsets are convex.
as-functor: x ≤ y ↦ [x,y].
why: none
origin: derived 008.interval 009.forget-to-partial-orders
compute: endpoints comparison.
engines: none
formal: mathlib Set.OrdConnected
needs: 008.interval 009.dedekind-completion
test: {x ∈ ℚ : x² < 2} is convex. not: it is an interval with rational ends.
from: ; Mathlib Order/Interval/Set/OrdConnected.lean

### 009.successor
kind: map
statement: succ(x) = least element above x, if x is not maximal and such exists; pred dually. succ exists for all nonmaximal x iff every nonmaximal x has an upper cover.
as-functor: partial map U(L) ⇀ U(L), functorial for isomorphisms.
why: none
origin: native
compute: not computable from ≤ on an infinite order; given for ℕ, ℤ and finite chains.
engines: none
formal: mathlib SuccOrder, Order.succ
needs: 008.covers
test: succ(3) = 4 in ℤ. not: succ(0) exists in ℚ.
from: ; Mathlib Order/SuccPred/Basic.lean

### 009.is-dense
kind: decision
statement: Whether x < y implies x < z < y for some z. Cantor: any two countable nonempty dense linear orders without least and greatest element are isomorphic, and every countable linear order embeds in ℚ.
as-functor: isomorphism-invariant truth value: functor Core(LinOrd) → Ω (Ω discrete); not functorial for other morphisms
why: countability: truth of the isomorphism theorem (ℝ and ℝ∖{0}).
origin: native
compute: by proof for infinite L; the back-and-forth isomorphism is computable from enumerations.
engines: none
formal: mathlib DenselyOrdered (the predicate), Order.iso_of_countable_dense, Order.embedding_from_countable_to_dense
needs: 009.linear-order 045.countable 046.enumeration
test: ℚ ≅ ℚ∖{0}. not: ℤ is dense.
from: ; Mathlib Order/CountableDenseLinearOrder.lean

### 009.dedekind-completion
kind: constructor
statement: 008.dedekind-macneille of L is a complete linear order whose elements are cuts; for ℚ it is ℝ ∪ {±∞}. Conditionally complete: every nonempty subset bounded above has a supremum; this holds for ℝ and ℤ.
as-functor: Core(LinOrd) → Core(complete linear orders).
why: none
origin: derived 008.dedekind-macneille 009.forget-to-partial-orders
compute: cuts given by decision procedures.
engines: none
formal: mathlib DedekindCut.instCompleteLinearOrder, EReal.dedekindCutOrderIso (ℚ), ConditionallyCompleteLinearOrder
needs: 008.dedekind-macneille
test: {x ∈ ℚ : x² < 2} has supremum √2 in the completion. not: ℚ is conditionally complete.
from: ; Mathlib Order/Completion.lean

### 009.isomorphism
kind: decision
statement: Whether L ≅ L′ in LinOrd. A monotone bijection of linear orders is automatically an isomorphism, unlike for posets.
as-functor: arrows of Core(LinOrd); 009.forget-to-partial-orders reflects them.
why: none
origin: derived 008.isomorphism 009.forget-to-partial-orders
compute: finite: compare sizes. Infinite computable orders: undecidable.
engines: none
formal: mathlib StrictMono.orderIsoOfSurjective
needs: 008.isomorphism
test: ℤ ≅ 2ℤ. not: ℕ ≅ ℤ.
from: ; Mathlib Order/Hom/Set.lean

### 009.order-topology
kind: functor
statement: The topology on L generated by open rays; owned here as a map to topological spaces. Monotone maps need not be continuous; isomorphisms are.
as-functor: Core(LinOrd) → Top; also functorial for injective monotone maps with order-convex image; injectivity is needed: the surjection [0,1] → {0<1} with step at 1/2 is not continuous.
why: none
origin: native
compute: basis of intervals.
engines: none
formal: mathlib OrderTopology
needs: 082.generated-topology 009.linear-order
test: on ℤ it is discrete. not: every monotone map ℝ → ℝ is continuous.
from: ; Mathlib Topology/Order/Basic.lean

### 009.monomial-order
kind: constructor
statement: For a set of variables X: a linear order ≺ on the free commutative monoid ℕ^{(X)} with (i) a ≺ b ⇒ a+c ≺ b+c and (ii) ≺ a well-order. Given (i) and X finite, (ii) is equivalent to 0 ≼ a for all a (Dickson). For infinite X, (ii) forces a choice of well-order on X, and 0 ≼ a alone does not suffice.
as-functor: objects: pairs (X,≺); a lift of 021.free-commutative-monoid(X) to well-ordered monoids. Restricts along injections of variables.
why: X finite only in the equivalence (ii) ⇔ 0 ≼ a: truth, x₀ ≻ x₁ ≻ x₂ ≻ … with lex is positive and not a well-order.
origin: native
compute: comparison decidable for the named and matrix orders with X finite.
engines: Sage: TermOrder.is_global, matrix, sortkey (https://doc.sagemath.org/html/en/reference/polynomial_rings/sage/rings/polynomial/term_order.html) ; Singular orderings (https://www.singular.uni-kl.de/Manual/latest/sing_36.htm)
formal: mathlib MonomialOrder
needs: 021.free-commutative-monoid ordered-monoids.is-compatible 065.is-well-ordered 005.cardinality
test: lex on ℕ² . not: a ≺ b iff a > b on ℕ (0 is not least).
from: ; survey 2.9; Mathlib Data/Finsupp/MonomialOrder.lean

### 009.named-monomial-orders
kind: constructor
statement: For linearly ordered X = {x₁ ≻ … ≻ x_n}: lex; graded lex (total degree, ties by lex); graded reverse lex (total degree, ties: a ≻ b iff the last nonzero entry of a−b is negative); weighted versions for w ∈ ℝ_{>0}^n; block (product) orders on X ⊔ Y. Plain reverse lex has 1 greatest and is not a monomial order in the sense above (local order).
as-functor: points over the set of finite linear orders of variables.
why: n finite: truth for graded reverse lex, whose rule uses the last variable.
origin: native
compute: O(n).
engines: Sage: TermOrder.sortkey_lex, sortkey_deglex, sortkey_degrevlex, sortkey_block (https://doc.sagemath.org/html/en/reference/polynomial_rings/sage/rings/polynomial/term_order.html)
formal: mathlib MonomialOrder.lex, MonomialOrder.degLex ; new for graded reverse lex, weighted and block orders
needs: 009.monomial-order 009.lexicographic-product
test: x₁x₃ vs x₂²: lex and deglex ≻, degrevlex ≺. not: lex and degrevlex agree in degree 2 for n = 3.
from: ; survey 2.9

### 009.matrix-order
kind: constructor
statement: For A ∈ Mat_{m×n}(ℝ) injective on ℤ^n: a ≺ b iff Aa <_lex Ab. It is compatible with addition, and a monomial order iff the first nonzero entry of every column is positive. Every monomial order on finitely many variables arises (Robbiano).
as-functor: order pulled back from the lexicographic order on ℝ^m along the monoid map A.
why: n finite: truth of Robbiano's theorem; matrices are a presentation of the map ℕ^n → ℝ^m.
origin: native
compute: exact over ℚ or real algebraic entries.
engines: Sage: TermOrder.matrix (https://doc.sagemath.org/html/en/reference/polynomial_rings/sage/rings/polynomial/term_order.html)
formal: new matrix presentation of monomial orders
needs: 009.monomial-order 009.lexicographic-product matrices-r.matrix
test: rows (1,1),(1,0): deglex on ℕ². not: rows (1,−1),(0,1) give a well-order on ℕ².
from: ; Robbiano 1985

### 009.local-monomial-order
kind: constructor
statement: A linear order on ℕ^{(X)} compatible with addition, without the well-order condition: local when a ≼ 0 for all a, mixed otherwise. Used for localizations and power series; standard-basis algorithms need Mora's normal form there.
as-functor: compatible linear orders on 021.free-commutative-monoid(X); the dual of a global order is local.
why: none
origin: native
compute: as 009.monomial-order.
engines: Sage: TermOrder.is_local, is_block_order (https://doc.sagemath.org/html/en/reference/polynomial_rings/sage/rings/polynomial/term_order.html)
formal: new compatible linear orders on Finsupp
needs: 009.monomial-order 009.dual ordered-monoids.is-compatible
test: negative lex: 1 ≻ x ≻ x². not: negative lex is a well-order.
from: ; survey 2.9

### 009.order-from-enumeration
kind: theorem
statement: Different linear orders on one set are different objects: an enumeration e : ℕ → X of a countable set induces the order x ≤_e y iff min e⁻¹(x) ≤ min e⁻¹(y), which is a well-order and is generally not the order of L on the same set.
as-functor: functor from enumerated sets to well-ordered sets on enumeration-preserving maps.
why: countability of X: truth, only countable sets have an enumeration by ℕ.
origin: native
compute: from the enumeration.
engines: none
formal: mathlib Encodable.encode' (order pulled back along an embedding in ℕ)
needs: 046.enumeration 009.linear-order
test: ℤ enumerated 0,1,−1,2,… gives 1 <_e −1. not: 1 <_e −1 implies 1 < −1 in ℤ.
from: ; listing order versus order
