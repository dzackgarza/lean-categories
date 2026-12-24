# 045-countable-sets: Countable sets
objects: a set X for which an injection X→ℕ exists; equivalently X is finite or in bijection with ℕ; equivalently X=∅ or a surjection ℕ→X exists. The injection is not part of the object.
morphisms: all functions; a full subcategory of Sets.
kind: existence
paired-with: 046-enumerated-sets (chosen bijection with an initial segment of ℕ), by 046.forget-to-countable; listed-sets (chosen surjection with repeats), by listed-sets.forget-to-countable
equality: as in Sets: no equality test for elements follows from countability (an X with undecidable equality can be countable). Objects are isomorphic iff their cardinals in ℕ∪{ℵ₀} agree.
forgets-to: 045.forget-to-sets
parallel-routes: 046→045→Sets and 046→Sets: `cell 046.forget-triangle`; 005→045→Sets and 005→Sets: `cell 005.countable-triangle`; listed-sets→045→Sets and listed-sets→Sets: `cell listed-sets.forget-triangle`

### 045.countable
kind: decision
statement: For a set X the proposition Countable(X): there is an injection X→ℕ. Equivalent: X is finite or X≅ℕ; X=∅ or there is a surjection ℕ→X (from s take x↦min s^{-1}(x), no choice needed).
as-functor: an isomorphism-invariant property of objects of Sets, inherited along injections into X and surjections out of X.
why: none for the statement; no choice of the injection is made.
origin: native
compute: not computable from a program for membership in general; decided structurally: countable if built by 045.closure rules, uncountable by 001.cantor.
engines: none
formal: mathlib Countable, countable_iff_exists_injective, Set.Countable
needs: 001.map 001.is-injective
test: ℚ and ℤ[x] are countable. not: P(ℕ) is countable.
from: api:045-A01 leaf:045-r01 ; Mathlib.Data.Countable.Defs

### 045.forget-to-sets
kind: functor
statement: J:CountableSets→Sets, the inclusion of the full subcategory; it preserves and reflects finite limits and countable colimits, and creates them.
as-functor: full and faithful, identity on functions.
why: countable colimits: a coproduct of ℝ copies of 1 is not countable; finite limits: [2]^ℕ is not countable.
origin: native
compute: identity.
engines: none
formal: lean-categories LeanCategories.Foundation.CountableSets
needs: 045.countable 045.finite-limits 045.countable-colimits
test: J(ℕ)=ℕ and every map ℕ→ℤ in Sets is a map in CountableSets. not: J has ℝ in its image.
from: cat:sets_cat:Sets.ParentMethods ; LeanCategories.Foundation.Sets

### 045.closure
kind: theorem
statement: If X is countable, so are every subset, every quotient and image, X^k for k∈ℕ, X*, P_fin(X), and the finitely supported functions X→(Y,y_0) for countable Y. A disjoint union ∐_{i∈I}X_i is countable for countable I and countable X_i.
as-functor: closure of the full subcategory under the functors 001.lists, 001.finite-subsets and under subobjects and quotients.
why: disjoint union over infinite I: needs one enumeration of each X_i, that is countable choice (choice). Finite k: [2]^ℕ is uncountable; I countable: ∐_ℝ 1 is uncountable (truth).
origin: native
compute: with enumerations given, by the traversals of 046.
engines: none
formal: mathlib Finsupp, Set.Countable.image, Set.Countable.mono, Set.countable_iUnion
needs: 045.countable 001.finitely-supported-functions 001.finite-subsets 001.lists
test: the set of polynomials in countably many variables over ℚ is countable. not: X countable implies P(X) countable.
from: api:045-A05 leaf:045-r05 api:045-A06 leaf:045-r06 ; Mathlib.Data.Set.Countable

### 045.finite-limits
kind: universal
statement: CountableSets has all finite limits, computed as in Sets: the limit of a finite diagram is a subset of a finite product.
as-functor: 001.limit restricted to finite shapes; J creates them.
why: finite shapes: the product of ℕ copies of [2] in Sets is uncountable, and no countable P is a product: Hom(1,P) would biject with [2]^ℕ (truth).
origin: native
compute: with enumerations: 046.fibre-traversal.
engines: none
formal: mathlib CategoryTheory.Limits.Types.limitCone, Set.Countable.mono (the ingredients) ; new for the category of countable sets
needs: 045.closure 001.limit
test: the equalizer of two maps ℤ→ℤ is countable. not: CountableSets has all countable products.
from: api:045-A05 leaf:045-r05 ; survey 1.2

### 045.countable-colimits
kind: universal
statement: CountableSets has colimits of all diagrams of countable shape, computed as in Sets: a quotient of a countable disjoint union.
as-functor: 001.colimit restricted to countable shapes; J creates them.
why: countable shapes: the coproduct of ℝ many points in Sets is uncountable, and no countable C has Hom(C,[2])≅[2]^ℝ (truth). Countable choice enters through 045.closure (choice).
origin: native
compute: listed by listed-sets.quotient; enumerated only with a decidable generated relation.
engines: none
formal: mathlib CategoryTheory.Limits.Types.colimitCocone, Set.countable_iUnion
needs: 045.closure 001.colimit
test: the colimit of [0]⊂[1]⊂[2]⊂… is ℕ. not: CountableSets is closed under all small colimits.
from: api:045-A05 leaf:045-r05 ; Mathlib.CategoryTheory.Limits.Types.Colimits

### 045.not-cartesian-closed
kind: theorem
statement: CountableSets has no exponential [2]^ℕ: an object E with Hom(T×ℕ,[2])≅Hom(T,E) naturally in T would have uncountably many points at T=1. For finite I and countable Y the set Y^I is the exponential.
as-functor: (−×I)⊣(−)^I on CountableSets exists exactly when I is finite.
why: I finite: the stated counterexample; the converse needs a set with 2 elements (truth).
origin: native
compute: not computable: no object exists; for finite I use 046.function-traversal.
engines: none
formal: mathlib Cardinal.cantor (ℵ₀<2^ℵ₀), CategoryTheory.MonoidalClosed (the notion) ; new for the statement on CountableSets
needs: 001.hom-set 001.cantor 045.finite-limits
test: ℤ^[3] is an exponential in CountableSets. not: Hom(ℕ,ℕ) is an object of CountableSets.
from: api:045-A03 leaf:045-r03 ; Mathlib.SetTheory.Cardinal.Basic

### 045.cardinality
kind: functor
statement: card:Core(CountableSets)→Disc(ℕ∪{ℵ₀}), the restriction of 002.cardinality; two countable sets are isomorphic iff the values agree.
as-functor: on Core only: a map that is not bijective does not preserve the value.
why: countable restricts the values to ℕ∪{ℵ₀}: ℝ has none of them.
origin: derived 045.forget-to-sets 002.cardinality
compute: not computable from membership and countability alone; read off an enumeration (046.cardinality); undecidable from a listing.
engines: none
formal: mathlib Cardinal.mk_le_aleph0_iff, Cardinal.aleph0
needs: 002.cardinality 045.countable
test: |ℤ|=|ℚ|=ℵ₀. not: |ℚ|>|ℤ|.
from: api:045-A03 leaf:045-r03 api:045-A04 leaf:045-r04 ; Mathlib.SetTheory.Cardinal.Basic

### 045.countably-infinite-unique
kind: theorem
statement: Every infinite countable set is in bijection with ℕ; every infinite subset P⊆ℕ is order-isomorphic to ℕ by listing it increasingly.
as-functor: the full subcategory of infinite countable sets has one isomorphism class; its objects have automorphism group ≅Perm(ℕ).
why: infinite: [3] is countable and not ≅ℕ (truth).
origin: native
compute: for decidable infinite P: n↦n-th element by search.
engines: none
formal: mathlib Nat.Subtype.orderIsoOfNat, nonempty_equiv_of_countable, Denumerable.ofEncodableOfInfinite
needs: 045.countable
test: the primes are in bijection with ℕ. not: every infinite set is in bijection with ℕ.
from: api:045-A04 leaf:045-r04 ; Mathlib.Basic.Denumerable

### 045.choose-enumeration
kind: functor
statement: S:CountableSets→EnumSets choosing for each X a bijection e_X from an initial segment of ℕ, with S(f)=f. W∘S=id, and id≅S∘W by the changes of enumeration, so S is a quasi-inverse of W=046.forget-to-countable.
as-functor: a functor on all functions, because morphisms of 046 are all functions. It does not factor through enumeration-preserving-sets or 067: see 045.no-canonical-enumeration.
why: choice for a family indexed by all countable sets of the universe, which countable choice does not give: X↦e_X is a choice function on it (choice); no algorithm produces e_X from the proposition Countable(X) (computability).
origin: native
compute: not computable: the input contains no listing. For X with a decidable equality and a listing: listed-sets.deduplicate.
engines: none
formal: mathlib nonempty_encodable, nonempty_denumerable, Set.Countable.toEncodable
needs: 046.forget-to-countable 046.change-of-enumeration 001.choice
test: V∘S equals the inclusion CountableSets→Sets. not: S∘W is the identity functor.
from: api:045-A02 leaf:045-r02 ; survey 1.2

### 045.no-canonical-enumeration
kind: theorem
statement: There is no functor T:Core(CountableSets)→enumeration-preserving-sets whose composite with the functor to CountableSets is naturally isomorphic to the inclusion of the core. Reason: the swap τ of a 2-element set would go to an endomorphism in a thin category, hence the identity, while τ≠id.
as-functor: statement about sections of the forgetful functor from enumeration-preserving-sets.
why: countable sets with at least 2 elements are needed: on sets with ≤1 element T exists (truth).
origin: native
compute: not computable: nothing to compute.
engines: none
formal: new (from thinness of enumeration-preserving-sets)
needs: 045.choose-enumeration enumeration-preserving-sets.thin
test: the swap of {a,b} fixes no enumeration of {a,b}. not: choosing "alphabetical order" gives a functor on all bijections of finite sets.
from: api:045-A02 leaf:045-r02 ; survey 1.2

### 045.descent-of-computations
kind: theorem
statement: For a functor G:EnumSets→C there is a functor G' on CountableSets with G'∘W≅G, unique up to unique isomorphism compatible with this one; G'=G∘S. For enumerations e,e' of X the canonical isomorphism G(X,e)→G(X,e') is G(id_X).
as-functor: precomposition with W is an equivalence Fun(CountableSets,C)→Fun(EnumSets,C).
why: choice as in 045.choose-enumeration, because W is an equivalence only with it (choice).
origin: native
compute: G'(X) is computed from any supplied enumeration of X; the result depends on it only by the given isomorphism.
engines: none
formal: mathlib CategoryTheory.Equivalence.congrLeft (precomposition with an equivalence) ; lean-categories LeanCategories.Foundation.EnumeratedSetCat.forget (the functor to Sets) ; new for W as an equivalence onto CountableSets
needs: 045.choose-enumeration 046.change-of-enumeration
test: G=P_fin on enumerated sets descends to P_fin on countable sets. not: X↦first(X) on nonempty sets descends to a functor Core(CountableSets)→Sets_*.
from: api:045-A02 leaf:045-r02 api:046-A03 leaf:046-r03 ; survey 1.2

### 045.filtered-colimit-of-finite
kind: theorem
statement: A set is countable iff it is the colimit in Sets of a chain X_0→X_1→… of finite sets; iff it is the union of an increasing chain of finite subsets.
as-functor: CountableSets is the closure of the image of FiniteSets under ω-chains; the chain is not functorial in X.
why: ω-chain: every set is the directed union of its finite subsets, so arbitrary filtered shapes give all of Sets (truth). A countable union of finite sets is countable by countable choice of their enumerations (choice).
origin: native
compute: with an enumeration: X_i={e_k : k<i}.
engines: none
formal: mathlib Set.Countable.finiteExhaustion, Set.FiniteExhaustion (an increasing chain of finite subsets with union the set), Set.countable_iUnion (the converse) ; new for the colimit form
needs: 001.filtered-colimit 005.is-finite
test: ℚ=⋃_n {p/q : |p|,q≤n}. not: ℝ is the union of a chain X_0⊆X_1⊆… of finite sets.
from: api:045-A04 leaf:045-r04 ; Mathlib.Data.Set.FiniteExhaustion
