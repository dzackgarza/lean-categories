# 008-partial-orders: Partially ordered sets
objects: a set P with a relation ≤ that is reflexive, transitive and antisymmetric (x ≤ y ≤ x ⇒ x = y). The relation is structure on P; an enumeration of P, if any, need not follow it.
morphisms: monotone maps f : P → Q with x ≤ x′ ⇒ f(x) ≤ f(x′); composition of functions. Bijective monotone maps need not be isomorphisms.
kind: both-none
paired-with: linear-extensions
equality: elements: equality in the underlying set. Morphisms: equality of functions. Subposets: equality of the underlying subsets. Objects: isomorphism, never identified with equality. Decidable for finite posets; for infinite ones map equality is equality of functions and has no general algorithm.
forgets-to: 008.forget-to-preorders 008.forget-to-sets
parallel-routes: (008.forget-to-preorders then preorders.forget-to-sets) and 008.forget-to-sets: cell 008.forget-to-sets-comparison

### 008.poset
kind: constructor
statement: Given a set X and a relation R on X with xRx, (xRy, yRz ⇒ xRz) and (xRy, yRx ⇒ x = y), the poset (X,R) with the exact supplied relation. A relation failing a law is refused with the violating elements; it is not replaced by its closure or quotient.
as-functor: object of PartOrd over X: a lift of X along 008.forget-to-sets.
why: none
origin: native
compute: finite carrier given by a list of elements and a decidable relation: check the laws. Infinite X: relation decidable, laws by supplied proof.
engines: GAP: PartialOrderByOrderingFunction (https://docs.gap-system.org/doc/ref/chap33.html) ; Sage: Poset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) with an element list and a comparison function
formal: mathlib PartialOrder
needs: preorders.preorder
test: divisibility on {1,2,3,6} is a poset. not: divisibility on ℤ is a poset (2 ∣ −2 ∣ 2).
from: api:008-A01 leaf:008-r01 cat:posets:Posets cat:finite_posets:FinitePosets m:orders:Poset m:orders:FinitePoset m:orders:is_poset; survey 2.1

### 008.generated-poset
kind: constructor
statement: Given a set X and a relation R with no nontrivial cycle, the poset (X, R*) for the reflexive transitive closure R*. If R has a cycle x R … R y R … R x with x ≠ y, the constructor refuses; the quotient poset is obtained by preorders.antisymmetrization instead.
as-functor: restriction of preorders.generated-preorder to acyclic relations, with values in PartOrd.
why: none
origin: native
compute: finite X and listed R: topological sort and closure.
engines: Sage: Poset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) (a pair of elements and relations is always read this way, so it does not check transitivity of its input) ; Macaulay2: Posets::poset (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html) ; Oscar: partially_ordered_set (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: mathlib Relation.ReflTransGen (the closure) ; new for antisymmetry from acyclicity
needs: preorders.generated-preorder 008.poset
test: 1R2, 2R3 generates the 3-chain. not: 1R2, 2R1 on {1,2} is accepted.
from: m:orders:Poset m:orders:cover_relations; Sage constructor from cover relations

### 008.forget-to-preorders
kind: functor
statement: (X,≤) ↦ (X,≤) as a preorder. Fully faithful; its image is the antisymmetric preorders and is reflective, with reflection preorders.antisymmetrization.
as-functor: I : PartOrd → Preord, right adjoint to preorders.antisymmetrization; creates limits, does not preserve all coequalizers.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib preordToPartOrdForgetAdjunction
needs: 008.poset preorders.preorder
test: Hom_Preord(I P, I Q) = Hom_PartOrd(P,Q) for P = Q = {0<1}: 3 maps. not: every preorder is isomorphic to some I(P).
from: ; Mathlib Order/Category/PartOrd.lean

### 008.forget-to-sets
kind: functor
statement: U : PartOrd → Sets, P ↦ underlying set, f ↦ f. Faithful, not full; it does not reflect isomorphisms. It has the left adjoint 008.discrete and no right adjoint, since it does not preserve coequalizers.
as-functor: U : PartOrd → Sets, right adjoint of 008.discrete; preserves limits, and each limit cone of sets has the lift 008.limit; it does not reflect limits (a product set with the discrete order is a cone with bijective comparison), so it does not create them.
why: none
origin: derived preorders.forget-to-sets 008.forget-to-preorders 008.forget-to-sets-comparison
compute: immediate.
engines: none
formal: mathlib PartOrd (its CategoryTheory.ConcreteCategory instance)
needs: 008.forget-to-preorders preorders.forget-to-sets
test: U({0<1}) = U({0,1} discrete). not: a monotone bijection is an isomorphism.
from: api:008-A06 leaf:008-r06

### 008.forget-to-sets-comparison
kind: cell
statement: The identity natural isomorphism U_PartOrd ⇒ U_Preord ∘ I, component id_X at (X,≤); both composites return the same set and the same function.
as-functor: invertible 2-cell between functors PartOrd → Sets.
why: none
origin: native
compute: identity.
engines: none
formal: new identity isomorphism, from PartOrd.hasForgetToPreord and CategoryTheory.forget₂
needs: 008.forget-to-preorders preorders.forget-to-sets
test: component at the 3-chain is the identity of a 3-element set. not: a component may be a nontrivial permutation of the carrier.
from: ; the owner of parallel forgetful routes

### 008.discrete
kind: functor
statement: Δ(X) = (X, =), where distinct elements are incomparable. Δ is fully faithful, left adjoint to 008.forget-to-sets and right adjoint to 008.connected-components.
as-functor: Δ : Sets → PartOrd; adjunctions π₀ ⊣ Δ ⊣ U.
why: none
origin: native
compute: immediate.
engines: Sage: Poset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) with an empty relation list
formal: new Δ as the poset structure of equality on a type
needs: 008.forget-to-sets preorders.discrete
test: Hom(Δ{0,1}, {0<1}) has 4 elements. not: 0 ≤ 1 in Δ{0,1}.
from: ; mathematics (left adjoint of the forgetful functor)

### 008.monotone-map
kind: constructor
statement: Given posets P, Q and a function f with x ≤ x′ ⇒ f(x) ≤ f(x′), the morphism f. It is the same data as preorders.monotone-map because PartOrd is a full subcategory of Preord.
as-functor: lift of a morphism along the faithful functor 008.forget-to-sets.
why: none
origin: derived 008.forget-to-preorders preorders.monotone-map
compute: finite P: test the cover relations only. Infinite P: supplied proof or generators.
engines: Sage: FinitePosets.ParentMethods.is_poset_morphism (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html)
formal: mathlib PartOrd.ofHom
needs: preorders.monotone-map 008.forget-to-preorders
test: x ↦ gcd(x,2) is monotone on (ℕ_{>0},∣). not: x ↦ x+1 is monotone on (ℕ_{>0},∣).
from: api:008-A03 leaf:008-r03 op:finite_posets:FinitePosets.ParentMethods.is_poset_morphism

### 008.le
kind: map
statement: le_P : U(P)×U(P) → Ω, (x,y) ↦ (x ≤ y); its fibre over true is the order relation as a subset of P×P. The flipped map (x,y) ↦ (y ≤ x) is le of 008.dual, and comparison of x with y is the pair (le(x,y), le(y,x)).
as-functor: the map U(P)^2 → Ω in Sets; for monotone f, le_P(x,y) ⇒ le_Q(f x, f y), so le is a lax natural transformation to Ω ordered by implication.
why: none
origin: native
compute: decidable exactly when the presentation gives a decision; finite: table lookup.
engines: Sage: Posets.ParentMethods.le, ge (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html) ; Sage: FinitePoset.compare_elements (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::compare (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib LE.le (class field of the Lean core, on a PartialOrder)
needs: 008.poset 001.product
test: in divisors of 12, 4 ≤ 12. not: 4 ≤ 6 in divisors of 12.
from: api:008-A02 leaf:008-r02 api:008-A06 leaf:008-r06 op:posets:Posets.ParentMethods.le op:posets:Posets.ParentMethods.ge m:orders:compare_elements m:orders:is_lequal m:orders:is_gequal m:orders:lequal_matrix m:orders:number_of_relations m:orders:relations m:orders:relations_iterator

### 008.lt
kind: map
statement: lt_P(x,y) :⇔ x ≤ y and x ≠ y; an irreflexive transitive relation, and x ≤ y ⇔ (x < y or x = y). A monotone map need not preserve it; monotone injective maps do.
as-functor: map U(P)^2 → Ω in Sets, computed from 008.le and equality; lax natural only on the subcategory of injective monotone maps.
why: none
origin: native
compute: decidable when ≤ and equality are.
engines: Sage: Posets.ParentMethods.lt, gt (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html)
formal: mathlib LT.lt (class field of the Lean core, on a Preorder)
needs: 008.le
test: 2 < 6 in divisors of 12. not: 6 < 6.
from: op:posets:Posets.ParentMethods.lt op:posets:Posets.ParentMethods.gt m:orders:is_less_than m:orders:is_greater_than

### 008.strict-order-equivalence
kind: comparison
statement: Partial orders on X correspond bijectively to irreflexive transitive relations on X by ≤ ↦ (≤ and ≠), with inverse < ↦ (< or =). It is an isomorphism over Sets on injective monotone maps, not on all monotone maps.
as-functor: isomorphism of categories between (posets, injective monotone maps) and (strict orders, injective relation-preserving maps).
why: none
origin: native
compute: immediate when equality is decidable.
engines: none
formal: mathlib partialOrderOfSO
needs: 008.lt
test: the strict relation {(1,2)} on {1,2} corresponds to the 2-chain. not: {(1,2),(2,3)} on {1,2,3} is a strict order.
from: ; Mathlib Order/RelClasses.lean

### 008.hom-poset
kind: universal
statement: Q^P: monotone maps P → Q ordered pointwise, f ≤ g iff f(x) ≤ g(x) for all x. Hom(R×P, Q) ≅ Hom(R, Q^P) by currying; the mediator is unique. So PartOrd is cartesian closed, and Ω^P is the lattice of upper sets.
as-functor: internal hom PartOrd^op × PartOrd → PartOrd; (−×P) ⊣ (−)^P.
why: none
origin: derived 008.forget-to-preorders preorders.hom-preorder
compute: finite P, Q: enumerate, exponentially many.
engines: none
formal: mathlib OrderHom.curry
needs: preorders.hom-preorder 008.product
test: {0<1}^{n-chain} is an (n+1)-chain. not: {0<1}^{2-antichain} is a chain.
from: ; Sage P.poset exponent absent; mathematics

### 008.limit
kind: universal
statement: For small D : J → PartOrd the set limit lim U D with x ≤ y iff p_j(x) ≤ p_j(y) for every j. Projections are monotone and the set mediator of a cone of monotone maps is its unique monotone mediator. Special cases: terminal one-point poset, products, equalizers and pullbacks with the induced order.
as-functor: lim : Fun(J,PartOrd) → PartOrd, right adjoint to constant diagrams; preserved, not created, by 008.forget-to-sets (the order is the largest one making the projections monotone).
why: none
origin: native
compute: finite J: conjunction of the leg comparisons. Infinite J: failure of ≤ is semidecidable, ≤ itself is not.
engines: none
formal: new 001.limit with the induced order; Mathlib gives products by Pi.partialOrder and equalizers by Subtype.partialOrder
needs: 001.limit preorders.limit
test: the pullback of id: 2-chain → 2-chain along the inclusion of its top is one point. not: an equalizer may carry fewer relations than the order induced from its source.
from: ; survey 2.3

### 008.product
kind: universal
statement: ∏_{i∈I} P_i with x ≤ y iff x_i ≤ y_i for all i, with monotone projections; for monotone f_i : W → P_i there is exactly one monotone map W → ∏P_i with components f_i. I is any set; I = ∅ gives the one-point poset.
as-functor: right adjoint to the diagonal PartOrd → PartOrd^I.
why: none
origin: derived 008.limit 008.limit
compute: finite I. For infinite I, only elements presented with a decision for "for all i".
engines: Sage: FinitePoset.product (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::product (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib Pi.partialOrder
needs: 008.limit
test: 2-chain × 3-chain has 6 elements and 3 incomparable pairs. not: (0,1) ≤ (1,0) in 2-chain × 2-chain.
from: m:orders:product; survey 2.3

### 008.coproduct
kind: universal
statement: ∐_{i∈I} P_i on the disjoint union, elements of different summands incomparable, with monotone injections; monotone maps out are families of monotone maps, uniquely.
as-functor: left adjoint to the diagonal PartOrd → PartOrd^I; preserved by 008.forget-to-sets.
why: none
origin: native
compute: any I with decidable equality.
engines: Sage: FinitePoset.disjoint_union (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::union (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new Sum type with componentwise order; the anonymous PartialOrder instance on α ⊕ β in Mathlib Order/Sum/Order.lean
needs: 001.coproduct 008.poset
test: 1 ⊔ 1 is the 2-antichain. not: 1 ⊔ 1 is the 2-chain.
from: m:orders:disjoint_union; survey 2.3

### 008.colimit
kind: universal
statement: For small D : J → PartOrd: take preorders.colimit (set colimit with the preorder generated by the images of all relations), then preorders.antisymmetrization. The legs are monotone; a cocone of monotone maps to a poset factors by exactly one monotone map. Coequalizers and pushouts are special cases; points may be identified by order cycles, so 008.forget-to-sets does not preserve them.
as-functor: colim : Fun(J,PartOrd) → PartOrd, left adjoint to constant diagrams.
why: no finiteness of J: finiteness enters only the algorithm.
origin: derived preorders.antisymmetrization preorders.colimit
compute: finite J and finite D_j: reachability and strongly connected components. Infinite presented diagrams: the order is only semidecidable.
engines: none
formal: new PartOrd has colimits (reflective in Preord)
needs: preorders.colimit preorders.antisymmetrization
test: gluing two 2-chains a<b, b′<a′ along a=a′, b=b′ gives one point. not: that pushout has two points.
from: api:008-A05 leaf:008-r05; survey 2.4

### 008.directed-colimit
kind: theorem
statement: For a directed diagram D of posets, two representatives give the same element of colim D iff they become equal at some later stage, and x ≤ y in colim D iff representatives satisfy ≤ at some later stage. So the underlying set of colim D is the set colimit; no further identification occurs.
as-functor: 008.forget-to-sets preserves directed colimits.
why: directedness: truth (coequalizers create new relations and identifications).
origin: native
compute: representatives compared at each stage; only semidecidable for an infinite system.
engines: none
formal: mathlib PartOrdEmb.Limits.isColimitCocone (filtered colimits of posets along order embeddings, on the set colimit) ; new for monotone transition maps
needs: 008.colimit
test: ℕ = colim of chains {0<…<n}. not: 008.forget-to-sets preserves every coequalizer.
from: ; mathematics (filtered colimits of relational structures)

### 008.dual
kind: functor
statement: P^op with x ≤^op y iff y ≤ x; f ↦ the same function. Strictly involutive. It exchanges upper and lower sets, joins and meets, minimal and maximal elements; every "dual" operation in this file is the operation applied to P^op.
as-functor: (−)^op : PartOrd → PartOrd, covariant involutive isomorphism commuting with 008.forget-to-sets.
why: none
origin: derived 008.forget-to-preorders preorders.dual
compute: immediate.
engines: Sage: FinitePoset.dual (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::dual (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib PartOrd.dualEquiv
needs: preorders.dual
test: the dual of divisors of n is isomorphic to it by d ↦ n/d. not: every finite poset is isomorphic to its dual (one minimum under two maximal elements).
from: m:orders:dual

### 008.subposet
kind: constructor
statement: For a subset S ⊆ U(P), the set S with the restricted order and the inclusion S → P. A monotone map h : W → P with image in S factors uniquely through S. All pairs of P comparable in S stay comparable.
as-functor: initial (cartesian) lift of the inclusion along 008.forget-to-sets; functor Subsets(U P) → PartOrd/P.
why: none
origin: native
compute: given a decidable S.
engines: Sage: FinitePoset.subposet (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::subposet (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib Subtype.partialOrder
needs: 008.poset 001.map
test: {1,2,12} in divisors of 12 is a 3-chain though 2 → 12 is not a cover in P. not: a subposet inherits the cover relations of P and nothing else.
from: m:orders:subposet; survey 2.3

### 008.is-induced-subposet
kind: decision
statement: Given posets Q, P whose underlying sets satisfy U(Q) ⊆ U(P), whether x ≤_Q y ⇔ x ≤_P y for all x, y ∈ Q; that is, whether the inclusion Q → P is an order embedding.
as-functor: truth value on pairs (Q → P injective on elements), invariant under isomorphism of such arrows.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FinitePoset.is_induced_subposet (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib OrderEmbedding
needs: 008.embedding
test: the chain {1,6} in divisors of 6 is induced. not: the 2-antichain {1,6} with equality is an induced subposet of divisors of 6.
from: m:orders:is_induced_subposet

### 008.embedding
kind: decision
statement: Whether f : P → Q satisfies x ≤ y ⇔ f(x) ≤ f(y); then f is injective and P is isomorphic to the subposet f(P). These are the regular monomorphisms of PartOrd; monomorphisms are only the injective monotone maps.
as-functor: property of arrows of PartOrd, closed under composition and stable under pullback.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: none
formal: mathlib OrderEmbedding
needs: 008.monotone-map 008.subposet
test: p ↦ {q ≤ p} embeds P in its lower sets. not: the bijection 2-antichain → 2-chain is an embedding.
from: ; Mathlib Order/Hom/Basic.lean

### 008.isomorphism
kind: decision
statement: Whether P ≅ Q, returning a monotone bijection with monotone inverse; the underlying bijection alone does not suffice. For a given f, whether it is an isomorphism is the test bijective and x ≤ y ⇔ f(x) ≤ f(y).
as-functor: arrows of Core(PartOrd). Not equality of posets.
why: finiteness is used only by the algorithm.
origin: native
compute: finite: digraph isomorphism of Hasse diagrams; no polynomial algorithm known. Infinite computable posets: undecidable.
engines: Sage: FinitePoset.is_isomorphic (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Sage: FinitePosets.ParentMethods.is_poset_isomorphism (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html) ; Macaulay2: Posets::areIsomorphic, isomorphism (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib OrderIso
needs: 008.embedding
test: divisors of 12 ≅ divisors of 18. not: 2-chain ≅ 2-antichain.
from: api:008-A03 leaf:008-r03 m:orders:is_isomorphic op:finite_posets:FinitePosets.ParentMethods.is_poset_isomorphism

### 008.transport
kind: functor
statement: For a poset P and a bijection φ : U(P) → Y, the unique order on Y making φ an isomorphism, y ≤ y′ iff φ⁻¹(y) ≤ φ⁻¹(y′). Relabelling elements is this operation; the listing order of elements plays no part.
as-functor: 008.forget-to-sets : Core(PartOrd) → Core(Sets) is a discrete fibration; transport is its lifting.
why: none
origin: native
compute: immediate from φ and its inverse.
engines: Sage: FinitePoset.relabel, canonical_label (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::naturalLabeling (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib PartialOrder.lift
needs: 008.isomorphism
test: relabelling {0<1} by 0↦b, 1↦a gives b < a. not: relabelling {0<1} by 0↦b, 1↦a gives a < b.
from: m:orders:relabel m:orders:canonical_label m:orders:with_linear_extension

### 008.embeds-in
kind: decision
statement: The set of order embeddings Q → P, or of images of such, and whether it is nonempty. The number of embeddings is |Aut Q| times the number of induced subposets of P isomorphic to Q.
as-functor: Emb(Q,P) : (PartOrd_emb)^op × PartOrd_emb → Sets, where PartOrd_emb has embeddings as arrows.
why: finiteness: computability only.
origin: native
compute: finite: subgraph search, exponential in |Q|. Q finite and P infinite: semidecidable.
engines: Sage: FinitePoset.has_isomorphic_subposet, isomorphic_subposets (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib OrderEmbedding, PartOrdEmb (the category whose maps are the embeddings) ; new for the count by |Aut Q| and induced subposets
needs: 008.embedding 001.hom-set
test: the Boolean lattice on 3 atoms has 3 atoms, so it contains a 3-antichain. not: a chain contains a 2-antichain.
from: m:orders:has_isomorphic_subposet m:orders:isomorphic_subposets m:orders:isomorphic_subposets_iterator

### 008.principal-ideal
kind: map
statement: ↓x = {y ∈ P : y ≤ x}. x ≤ x′ ⇔ ↓x ⊆ ↓x′, so x ↦ ↓x is an order embedding P → 008.lower-sets. Dually ↑x = {y : y ≥ x} with x ≤ x′ ⇔ ↑x ⊇ ↑x′, which is ↓x of 008.dual.
as-functor: natural transformation Id ⇒ L of functors PartOrd → PartOrd, where L is 008.lower-sets with downward closure of images.
why: none
origin: native
compute: finite P; for infinite P a decidable subset.
engines: Sage: Posets.ParentMethods.principal_order_ideal, principal_order_filter (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html) ; Macaulay2: Posets::principalOrderIdeal, principalFilter (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib LowerSet.Iic
needs: 008.le 008.lower-sets
test: ↓6 = {1,2,3,6} in (ℕ_{>0},∣). not: 4 ∈ ↓6 in (ℕ_{>0},∣).
from: op:posets:Posets.ParentMethods.principal_order_ideal op:posets:Posets.ParentMethods.principal_order_filter m:orders:order_ideal_cardinality

### 008.lower-sets
kind: functor
statement: L(P): subsets I with x ≤ y ∈ I ⇒ x ∈ I ("order ideals" of combinatorics), ordered by inclusion; closed under arbitrary unions and intersections. I need not be directed: directed lower sets are 008.directed-ideals.
as-functor: covariant L : PartOrd → complete join-preserving maps, f ↦ ↓f(−); contravariant by preimage to complete lattice homomorphisms. For each f, ↓f(−) ⊣ f⁻¹.
why: none
origin: native
compute: finite P: enumerable, up to 2^|P| members. Infinite P: only finitely generated or decidable lower sets.
engines: Sage: Posets.ParentMethods.is_order_ideal (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html) ; Sage: FinitePosets.ParentMethods.directed_subsets (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html) ; Macaulay2: Posets::distributiveLattice (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib LowerSet
needs: 008.poset 001.powerset
test: L(2-antichain) has 4 elements. not: {2,4} is a lower set of (ℕ_{>0},∣).
from: op:posets:Posets.ParentMethods.is_order_ideal; Mathlib Order/UpperLower/CompleteLattice.lean

### 008.upper-sets
kind: functor
statement: F(P): subsets closed upwards ("order filters"), equal to L(P^op) as subsets; complement gives an inclusion-reversing bijection L(P) ≅ F(P)^op, natural for preimage.
as-functor: contravariant by preimage; F(P) ≅ Hom(P, {0<1}) by characteristic functions.
why: none
origin: derived 008.lower-sets 008.dual
compute: as 008.lower-sets.
engines: Sage: Posets.ParentMethods.is_order_filter (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html)
formal: mathlib upperSetIsoLowerSet
needs: 008.lower-sets 008.dual
test: {4,6,12} is an upper set of the divisors of 12 with 4, 6 minimal. not: {4,6} is an upper set of the divisors of 12.
from: op:posets:Posets.ParentMethods.is_order_filter

### 008.generated-lower-set
kind: map
statement: For a subset S ⊆ P, ↓S = {y : y ≤ s for some s ∈ S}, the least lower set containing S; S ↦ ↓S is left adjoint to the inclusion L(P) ⊆ 2^P. The generated upper set is ↓S in 008.dual.
as-functor: 2^{U P} → L(P), left adjoint; natural for ↓f(−).
why: none
origin: native
compute: finite S: membership decidable. Infinite S: semidecidable if S is enumerable.
engines: Sage: Posets.ParentMethods.order_ideal, order_filter, directed_subset (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html) ; Macaulay2: Posets::orderIdeal, filter (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib lowerClosure
needs: 008.lower-sets
test: ↓{4,6} = {1,2,3,4,6} in divisors of 12. not: ↓{4,6} = {4,6}.
from: op:posets:Posets.ParentMethods.directed_subset op:posets:Posets.ParentMethods.order_ideal op:posets:Posets.ParentMethods.order_filter m:orders:order_ideal m:orders:order_filter

### 008.directed-ideals
kind: functor
statement: Idl(P): nonempty lower sets I in which any two elements have an upper bound in I, ordered by inclusion; P → Idl(P), x ↦ ↓x. Idl(P) has directed suprema (unions) and every monotone map from P to a poset with directed suprema extends uniquely to a map preserving them.
as-functor: Idl : PartOrd → DCPO, left adjoint to the forgetful functor. Dual version: filters.
why: none
origin: native
compute: finite P: Idl(P) = P. Infinite P: elements given by cofinal sequences; inclusion not decidable.
engines: none
formal: mathlib Order.Ideal, Order.Ideal.principal (the map x ↦ ↓x), Order.isIdeal_sUnion_of_directedOn (directed unions) ; new for the universal property among posets with directed suprema
needs: 008.principal-ideal 008.directed-completeness
test: Idl(ℕ) = ℕ ∪ {ℕ}, one new top. not: the lower set {1,2,3} of (ℕ_{>0},∣) is a directed ideal.
from: ; Mathlib Order/Ideal.lean

### 008.directed-completeness
kind: decision
statement: Whether every directed (in particular nonempty) subset of P has a supremum. The category DCPO has these posets and the maps preserving directed suprema (Scott-continuous maps).
as-functor: isomorphism-invariant truth value: functor Core(PartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: the condition is about infinite directed sets; a finite directed set has a maximum, so every finite poset qualifies.
origin: native
compute: true for finite P; otherwise by proof.
engines: none
formal: mathlib CompletePartialOrder (a chosen supremum of every directed subset, the empty one included, so with a least element), UpperScottContinuous (the morphisms) ; new for the version without least element and for DCPO as a category
needs: 008.supremum
test: ℕ ∪ {∞} is directed complete. not: (ℕ,≤) is directed complete.
from: ; Mathlib Order/Category/OmegaCompletePartialOrder.lean

### 008.interval
kind: map
statement: [x,y] = {z : x ≤ z ≤ y} = ↑x ∩ ↓y, as a subposet; empty iff not x ≤ y. The open interval is (x,y) = [x,y] ∖ {x,y}.
as-functor: map {(x,y)} → subposets of P; [x,y] ⊆ [x′,y′] iff x′ ≤ x and y ≤ y′ for nonempty [x,y].
why: none
origin: native
compute: membership decidable; a list only in locally finite posets (locally-finite-posets.interval-list).
engines: Sage: FinitePoset.interval, open_interval (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::closedInterval, openInterval (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib Set.Icc
needs: 008.principal-ideal 008.subposet
test: [2,12] = {2,4,6,12} in divisibility. not: 3 ∈ [2,12] in divisibility.
from: m:orders:interval m:orders:open_interval m:orders:interval_as_poset

### 008.intervals-poset
kind: functor
statement: Int(P): nonempty closed intervals ordered by inclusion, [x,y] ≤ [x′,y′] iff x′ ≤ x ≤ y ≤ y′. It is the subposet {x ≤ y} of P^op × P.
as-functor: Int : PartOrd → PartOrd, [x,y] ↦ [f x, f y].
why: none
origin: native
compute: whenever ≤ is decidable.
engines: Sage: FinitePoset.intervals_poset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib NonemptyInterval
needs: 008.interval 008.product 008.dual
test: Int(2-chain) has 3 elements with top [0,1]. not: [0,0] ≤ [1,1] in Int(2-chain).
from: m:orders:intervals_poset

### 008.covers
kind: map
statement: x ⋖ y iff x < y and no z has x < z < y. Upper covers of x: {y : x ⋖ y}; lower covers: {y : y ⋖ x}. In a dense order there are none, and the covers generate ≤ exactly when P is the reflexive transitive closure of ⋖ (for example when P is locally finite).
as-functor: map U(P)^2 → Ω in Sets, preserved by isomorphisms, not by monotone maps.
why: generation by covers needs a hypothesis: truth, ℚ has no covers.
origin: native
compute: finite P. For infinite P the "no z" clause is co-semidecidable.
engines: Sage: FinitePoset.covers, cover_relations (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Sage: Posets.ParentMethods.upper_covers, lower_covers (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html) ; Macaulay2: Posets::coveringRelations (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib CovBy
needs: 008.lt
test: 2 ⋖ 6 under divisibility. not: 2 ⋖ 12 under divisibility.
from: m:orders:covers m:orders:cover_relations_iterator m:orders:upper_covers m:orders:upper_covers_iterator m:orders:lower_covers m:orders:lower_covers_iterator m:orders:common_upper_covers m:orders:common_lower_covers op:posets:Posets.ParentMethods.upper_covers op:posets:Posets.ParentMethods.lower_covers

### 008.maximal-elements
kind: map
statement: Max(P) = {x : no y > x} and Min(P) = Max(P^op); each is an antichain. A greatest element is maximal, the converse fails; an infinite P may have neither.
as-functor: subset of U(P) functorial for isomorphisms only.
why: none
origin: native
compute: finite P: one pass over covers. Infinite P: not computable from ≤.
engines: Sage: FinitePoset.maximal_elements, minimal_elements (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::maximalElements, minimalElements (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib IsMax
needs: 008.lt
test: Max of proper divisors of 12 is {4,6}. not: (ℤ,≤) has a maximal element.
from: m:orders:maximal_elements m:orders:minimal_elements

### 008.greatest-element
kind: decision
statement: Whether there is t ∈ P with x ≤ t for all x; such t is unique, so it is a property and, when it holds, a point 1 → U(P). The least element is that of P^op.
as-functor: partial point of U(P); preserved by isomorphisms and by surjective monotone maps.
why: none
origin: native
compute: finite P: unique maximal element test. Infinite: co-semidecidable for a given t.
engines: Sage: FinitePoset.top, has_top, bottom, has_bottom (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Oscar: greatest_element, least_element (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: mathlib IsGreatest
needs: 008.maximal-elements
test: 12 is greatest in divisors of 12. not: the 2-antichain has a greatest element.
from: m:orders:has_top m:orders:has_bottom m:orders:top m:orders:bottom

### 008.upper-bounds
kind: map
statement: For S ⊆ P, S^u = {y : s ≤ y for all s ∈ S} and S^l = {y : y ≤ s for all s ∈ S}, subposets of P with ∅^u = ∅^l = P. S ⊆ T^l ⇔ T ⊆ S^u, an antitone Galois connection on 2^P.
as-functor: maps 2^{U P} → F(P) and → L(P); (−)^u ⊣ (−)^l as functors 2^P → (2^P)^op.
why: none
origin: native
compute: finite S and decidable ≤: membership decidable. The whole set is listed only for finite P.
engines: none
formal: mathlib upperBounds
needs: 008.upper-sets preorders.galois-connection
test: {4,6}^u = {12} in divisors of 12. not: {4,6}^l = {1} in divisors of 12 (it is {1,2}).
from: api:008-A04 leaf:008-r04; Mathlib Order/Bounds/Defs.lean

### 008.cofinal-subset
kind: decision
statement: A ⊆ P is cofinal if every x ∈ P satisfies x ≤ a for some a ∈ A; coinitial is the dual. The cofinality cof(P) is the least |A| for A cofinal: 0 iff P = ∅, 1 iff P has a greatest element. For P directed, A is directed and every diagram on P has the same colimit as its restriction to A.
as-functor: cof : Core(PartOrd) → Cardinals. Monotone maps with cofinal image are closed under composition.
why: directedness for the colimit statement: in {x<a, x<b} the subset {a,b} is cofinal, and a pushout is not a coproduct (truth).
origin: native
compute: finite P: the least cofinal subset is the set of maximal elements. Infinite P: by proof.
engines: none
formal: mathlib IsCofinal, Order.cof, Order.cof_eq_zero_iff, Order.cof_eq_one_iff, CategoryTheory.Functor.Final.colimitIso (colimits along a final functor) ; new for directedness of A and finality of its inclusion
needs: 008.poset 008.subposet 002.cardinality
test: the even numbers are cofinal in (ℕ,≤), cof(ℕ) = ℵ₀. not: the primes are cofinal in (ℕ_{>0},∣).
from: ; Mathlib Order/Bounds/Defs.lean, SetTheory/Cardinal/Cofinality/Basic.lean

### 008.supremum
kind: map
statement: The supremum of S ⊆ P is the least element of S^u if there is one; the infimum is the supremum in P^op. sup ∅ is the least element of P. As a colimit: sup S is the colimit in the thin category P of the diagram S, so it is unique when it exists.
as-functor: partial map 2^{U P} ⇀ U(P); every monotone f gives sup f(S) ≤ f(sup S), with equality not guaranteed.
why: none
origin: native
compute: finite P: always decided. Infinite P: neither existence nor value is computable in general.
engines: none
formal: mathlib IsLUB
needs: 008.upper-bounds 008.greatest-element
test: sup{4,6} = 12 in divisors of 12. not: sup{2,3} exists in {2,3,12,18} under divisibility.
from: api:008-A04 leaf:008-r04 m:orders:meet_matrix m:orders:join_matrix; survey 2.6

### 008.is-chain
kind: decision
statement: Whether a subset S ⊆ P has all pairs comparable. The ordered form asks whether a sequence is strictly increasing. ∅ is a chain.
as-functor: subset of 2^{U P} preserved by monotone images: S chain ⇒ f(S) chain.
why: none
origin: native
compute: finite S. Infinite S: co-semidecidable.
engines: Sage: Posets.ParentMethods.is_chain_of_poset (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html) ; Sage: FinitePoset.is_chain (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib IsChain
needs: 008.le
test: {1,2,12} is a chain in divisibility. not: {2,3} is a chain in divisibility.
from: m:orders:is_chain_of_poset op:posets:Posets.ParentMethods.is_chain_of_poset m:orders:is_chain

### 008.is-antichain
kind: decision
statement: Whether distinct elements of S ⊆ P are pairwise incomparable. ∅ and singletons qualify.
as-functor: subset of 2^{U P}, reflected by injective monotone maps (f(S) an antichain ⇒ S an antichain), not preserved by monotone images.
why: none
origin: native
compute: finite S. Infinite S: co-semidecidable.
engines: Sage: Posets.ParentMethods.is_antichain_of_poset (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html)
formal: mathlib IsAntichain
needs: 008.le
test: {4,6} is an antichain in divisibility. not: {2,6} is an antichain in divisibility.
from: m:orders:is_antichain_of_poset op:posets:Posets.ParentMethods.is_antichain_of_poset

### 008.maximal-chains
kind: functor
statement: The set of chains of P that are maximal under inclusion. By Zorn's lemma every chain lies in one (Hausdorff maximality). A maximal chain need not be finite nor have a largest element.
as-functor: Core(PartOrd) → Sets.
why: none is assumed; the remark says that maximal chains may be infinite.
origin: native
compute: finite P: paths in the Hasse diagram from minimal to maximal elements. Infinite P: existence uses choice, no algorithm.
engines: Sage: FinitePoset.maximal_chains (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::maximalChains (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html) ; Oscar: maximal_chains (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: mathlib Flag, IsChain.exists_subset_flag (every chain lies in a maximal one)
needs: 008.is-chain
test: the Boolean lattice on 3 atoms has 6 maximal chains. not: every maximal chain of a finite poset has the same length (pentagon: lengths 2 and 3).
from: m:orders:maximal_chains m:orders:maximal_chains_iterator m:orders:random_maximal_chain

### 008.maximal-antichains
kind: functor
statement: The set of antichains of P maximal under inclusion; every antichain lies in one, by Zorn's lemma.
as-functor: Core(PartOrd) → Sets.
why: none
origin: native
compute: finite P: maximal independent sets of the comparability graph. Infinite: no algorithm.
engines: Sage: FinitePoset.maximal_antichains (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::maximalAntichains (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib IsMaxAntichain ; new for the existence above a given antichain, from zorn_subset_nonempty
needs: 008.is-antichain
test: in divisors of 12, {4,6} is maximal. not: {4} is maximal in divisors of 12.
from: m:orders:maximal_antichains m:orders:random_maximal_antichain

### 008.connected-components
kind: functor
statement: π₀(P): classes of the equivalence relation generated by comparability, and P = ∐ of its components as posets. P is connected iff π₀(P) is one point; ∅ is not connected.
as-functor: π₀ : PartOrd → Sets, left adjoint to 008.discrete.
why: none
origin: native
compute: finite P: graph components. Infinite P: equivalence semidecidable.
engines: Sage: FinitePoset.connected_components, is_connected (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib CategoryTheory.ConnectedComponents, CategoryTheory.decomposedEquiv (the coproduct of the components), CategoryTheory.IsConnected (all for P as a category, whose zigzags generate the relation of the statement)
needs: 008.discrete 008.coproduct 001.quotient
test: π₀(2-chain ⊔ 1) has 2 elements. not: (ℕ_{>0},∣) has infinitely many components.
from: m:orders:connected_components m:orders:is_connected

### 008.lexicographic-sum
kind: constructor
statement: For a poset P and posets (Q_p)_{p∈P}, the set {(p,q) : q ∈ Q_p} with (p,q) ≤ (p′,q′) iff p < p′, or p = p′ and q ≤ q′ in Q_p.
as-functor: for fixed P a functor ∏_{p∈P} PartOrd → PartOrd; for varying P functorial along strictly monotone maps f : P → P′ with maps Q_p → Q′_{f(p)}, not along all monotone maps.
why: none
origin: native
compute: decidable from the parts, for any P.
engines: Sage: FinitePoset.lexicographic_sum (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib Sigma.Lex.partialOrder
needs: 008.lt 001.coproduct
test: over the 2-chain with Q₀ = Q₁ = 2-antichain: every (0,q) < (1,q′). not: (0,a) and (0,b) become comparable there.
from: m:orders:lexicographic_sum

### 008.ordinal-sum
kind: constructor
statement: P ⊕ Q on the disjoint union with the orders of P and Q and every p < q; it is 008.lexicographic-sum over the 2-chain. Associative with unit ∅, not commutative.
as-functor: ⊕ : PartOrd × PartOrd → PartOrd, monoidal structure with unit ∅. The canonical map P ⊔ Q → P ⊕ Q is monotone and bijective.
why: none
origin: derived 008.lexicographic-sum 008.lexicographic-sum
compute: from the parts.
engines: Sage: FinitePoset.ordinal_sum (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib Sum.Lex.partialOrder
needs: 008.lexicographic-sum 008.coproduct
test: ℕ ⊕ 1 has a greatest element. not: 1 ⊕ ℕ ≅ ℕ ⊕ 1.
from: m:orders:ordinal_sum

### 008.ordinal-product
kind: constructor
statement: P · Q: pairs (p,q) with (p,q) ≤ (p′,q′) iff p < p′, or p = p′ and q ≤ q′; a copy of Q in place of each p. It is 008.lexicographic-sum with constant family Q. Distinct from 008.product, which has fewer relations.
as-functor: functor in Q on PartOrd; in P on strictly monotone maps. Associative with unit 1.
why: none
origin: derived 008.lexicographic-sum 008.lexicographic-sum
compute: from the parts.
engines: Sage: FinitePoset.ordinal_product (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib Prod.Lex.instPartialOrder
needs: 008.lexicographic-sum
test: ℕ · {0<1} ≅ ℕ. not: {0<1} · ℕ ≅ ℕ (it has two elements without predecessor).
from: m:orders:ordinal_product

### 008.slant-sum
kind: constructor
statement: For p ∈ P and q ∈ Q, the disjoint union with the orders of P and Q and the relation generated by p < q: x ≤ y for x ∈ P, y ∈ Q iff x ≤ p and q ≤ y.
as-functor: pushout in PartOrd of P ⊔ Q ← {p,q} → {p<q}, with {p,q} discrete; functorial in pointed posets (P,p), (Q,q).
why: none
origin: derived 008.colimit 008.colimit
compute: immediate.
engines: Sage: FinitePoset.slant_sum (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new slant sum of pointed posets as a pushout
needs: 008.colimit 008.coproduct
test: joining the top of a 2-chain below the bottom of a 2-chain gives a 4-chain. not: every element of P is below q.
from: m:orders:slant_sum

### 008.lexicographic-power
kind: constructor
statement: For a well-ordered index set I and posets P_i, the set ∏P_i with x < y iff x ≠ y and x_i < y_i at the least i where they differ.
as-functor: functor in the family on Core or strictly monotone maps.
why: well-ordering of I: truth, a least differing index is needed; I = ℤ fails.
origin: native
compute: finite I. Infinite I: equality is co-semidecidable, so < is semidecidable.
engines: none
formal: mathlib Pi.Lex, Pi.Lex.isStrictOrder
needs: 065.is-well-ordered 008.lt
test: in ℕ², (0,5) < (1,0) lexicographically. not: (0,5) < (1,0) in 008.product.
from: ; Mathlib Order/PiLex.lean

### 008.dedekind-macneille
kind: constructor
statement: DM(P) = {(A,B) : A = B^l, B = A^u} ordered by A ⊆ A′, with ι(x) = (↓x, ↑x). DM(P) is a complete lattice, ι is an order embedding preserving all existing suprema and infima, and ι(P) is join-dense and meet-dense; any complete lattice with a join- and meet-dense embedding of P is isomorphic to DM(P) by exactly one isomorphism over P.
as-functor: Core(PartOrd) → Core(complete lattices). Not a functor on monotone maps: it is the injective hull for order embeddings.
why: none
origin: native
compute: finite P: closure system generated by the ↓x, output up to 2^|P|. Infinite: elements are cuts, order undecidable.
engines: Sage: FinitePoset.completion_by_cuts, cuts (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib DedekindCut, DedekindCut.principalEmbedding, DedekindCut.biSup_principal_left, DedekindCut.biInf_principal_right (join- and meet-density), DedekindCut.factorEmbedding (minimality) ; new for the unique isomorphism with every join- and meet-dense completion
needs: 008.upper-bounds complete-lattices.is-complete 008.embedding
test: DM(2-antichain) has 4 elements. not: DM(2-antichain) has 3 elements.
from: m:orders:completion_by_cuts m:orders:cuts; Mathlib Order/Concept.lean

### 008.has-linear-extension
kind: theorem
statement: (Szpilrajn) Every partial order ≤ on X is contained in a linear order on X, and ≤ is the intersection of all linear orders containing it. For infinite X this uses choice; the chosen extension is data of linear-extensions.
as-functor: for each P the set LinExt(P) is nonempty; no natural choice exists, since the swap of the 2-antichain fixes none.
why: none
origin: native
compute: finite: topological sort. Computable infinite posets: a computable extension exists for an enumerated carrier.
engines: Sage: FinitePoset.linear_extension (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib extend_partialOrder ; new for the intersection of all linear extensions
needs: 008.poset 009.linear-order
test: divisors of 6 extend to 1<2<3<6. not: 1<6<2<3 is an extension.
from: ; Mathlib Order/Extension/Linear.lean

### 008.is-well-founded
kind: decision
statement: Whether every nonempty subset of P has a minimal element; equivalently (with dependent choice) P has no infinite strictly descending sequence. Then recursion and induction along < are valid.
as-functor: isomorphism-invariant truth value: functor Core(PartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: true for finite P; undecidable for computable infinite P (a Π¹₁-complete property).
engines: none
formal: mathlib WellFoundedLT
needs: 008.maximal-elements
test: (ℕ_{>0},∣) is well-founded. not: (ℤ,≤) is well-founded.
from: ; Mathlib Order/WellFounded.lean

### 008.well-founded-rank
kind: map
statement: For well-founded P, rk(x) = sup{rk(y)+1 : y < x} ∈ Ordinals; strictly monotone, and pointwise least among strictly monotone maps from P to ordinals.
as-functor: U(P) → Ordinals in PartOrd; invariant under isomorphism onto a lower set.
why: well-foundedness: truth.
origin: native
compute: finite P: longest chain below x. Infinite: no algorithm.
engines: none
formal: mathlib WellFounded.rank, WellFounded.rank_eq, WellFounded.rank_lt_of_rel ; new for minimality among strictly monotone maps
needs: 008.is-well-founded 068.supremum
test: rk(12) = 3 in divisibility. not: rk(12) = 5 in divisibility.
from: ; Mathlib SetTheory/Ordinal/Rank.lean

### 008.height-of-element
kind: map
statement: ht(x) = supremum of n such that x₀ < … < x_n = x exists, in ℕ ∪ {∞}; the Krull dimension of P is sup over x, and −∞ for ∅. Here a chain with n+1 elements has length n.
as-functor: U(P) → ℕ ∪ {∞}, monotone, invariant under isomorphism.
why: none
origin: native
compute: finite P: longest path. Infinite P: lower bounds only.
engines: Sage: FinitePoset.height (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) (counts elements, so its value is one more)
formal: mathlib Order.height, Order.krullDim, Order.krullDim_eq_iSup_height
needs: 008.is-chain
test: krull dimension of divisors of 12 is 3. not: krull dimension of divisors of 12 is 4.
from: ; Mathlib Order/KrullDimension.lean

### 008.toggle
kind: map
statement: For a lower set I and v ∈ P: τ_v(I) = I ∪ {v} if that is a lower set and v ∉ I; I ∖ {v} if that is a lower set and v ∈ I; otherwise I. τ_v is an involution of L(P), and τ_v τ_w = τ_w τ_v unless v, w are related by a cover. A list (v₁,…,v_n) gives the composite in the stated order.
as-functor: homomorphism from the free monoid on involutions U(P) to Aut_Sets(L(P)); not monotone.
why: none
origin: native
compute: decidable when lower and upper covers of v are listed.
engines: Sage: Posets.ParentMethods.order_ideal_toggle, order_ideal_toggles (https://doc.sagemath.org/html/en/reference/categories/sage/categories/posets.html)
formal: new toggles of LowerSet
needs: 008.lower-sets 008.covers
test: in the 2-chain, τ_0(∅) = {0}. not: τ_1(∅) = {1} in the 2-chain 0<1.
from: op:posets:Posets.ParentMethods.order_ideal_toggle op:posets:Posets.ParentMethods.order_ideal_toggles

### 008.is-semilattice-or-lattice
kind: decision
statement: Whether every pair in P has a supremum (join-semilattice), an infimum (meet-semilattice), or both (lattice). A positive answer is a property of P: the operations are then determined, and P is an object of join-semilattices or order-lattices.
as-functor: isomorphism-invariant truth value: functor Core(PartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: finite: check pairs. Infinite: proof. Finite join-semilattices with a least element are lattices.
engines: Sage: FinitePoset.is_join_semilattice, is_meet_semilattice (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Sage: FinitePosets.ParentMethods.is_lattice (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html) ; Macaulay2: Posets::isLattice, isLowerSemilattice, isUpperSemilattice (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new predicates on PartOrd; Mathlib has the structures SemilatticeSup and Lattice
needs: 008.supremum
test: (ℕ_{>0},∣) is a lattice. not: {2,3,12,18} under divisibility is a join-semilattice.
from: m:orders:is_join_semilattice m:orders:is_meet_semilattice op:finite_posets:FinitePosets.ParentMethods.is_lattice

### 008.is-bounded
kind: decision
statement: Whether P has both a least and a greatest element. ∅ is not bounded; the one-point poset is.
as-functor: isomorphism-invariant truth value: functor Core(PartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: derived 008.dual 008.greatest-element
compute: finite: decided from 008.greatest-element on P and P^op.
engines: Sage: FinitePoset.is_bounded (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::isBounded (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib BoundedOrder
needs: 008.greatest-element 008.dual
test: divisors of 12 are bounded. not: (ℕ,≤) is bounded.
from: m:orders:is_bounded

### 008.number-orders
kind: constructor
statement: The usual orders on ℕ, ℤ, ℚ, ℝ as posets: images of 009.number-orders under 009.forget-to-partial-orders. ≤ on them is 008.le of these objects; no separate comparison is published.
as-functor: composite 1 → LinOrd → PartOrd.
why: none
origin: derived 009.forget-to-partial-orders 009.number-orders
compute: exact for ℕ, ℤ, ℚ and real algebraic numbers; for computable reals ≤ is only co-semidecidable.
engines: none
formal: mathlib Real.partialOrder
needs: 009.number-orders 009.forget-to-partial-orders
test: 1/3 ≤ 1/2 in ℚ. not: 1/2 ≤ 1/3 in ℚ.
from: api:008-A06 leaf:008-r06

### 008.divisibility-order
kind: constructor
statement: For a commutative monoid M, a ∣ b iff b = ac for some c, a preorder on M; on M modulo associates it is a poset. On ℕ it is a poset with least element 1 and greatest element 0.
as-functor: CommMon → Preord, then preorders.antisymmetrization to PartOrd.
why: none
origin: native
compute: ℕ, ℤ and rings with a divisibility test.
engines: Macaulay2: Posets::divisorPoset (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib Associates
needs: preorders.preorder preorders.antisymmetrization
test: 3 ∣ 0 in ℕ, so 0 is greatest. not: 0 ≤ 3 in divisibility on ℕ.
from: ; Mathlib Algebra/GroupWithZero/Associated.lean
