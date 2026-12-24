# 046-enumerated-sets: Enumerated sets
objects: a triple (X, N, e) with X a set, N∈ℕ∪{∞} and e:{k∈ℕ : k<N}→X a bijection (for N=∞ the domain is ℕ). Its inverse r:X→{k<N} is the rank. N=|X| is therefore part of the data and no value is repeated or skipped. A surjection ℕ→X with repeats, or a partial or semi-decidable listing, is a different object: listed-sets. An injective code X→ℕ with arbitrary image is an input of 046.from-encoding, not an object.
morphisms: all functions X→Y; no compatibility with the enumerations. Consequence: 046.forget-to-countable is full, faithful and surjective on objects. Compatibility conditions define two further categories with the same objects: monotone maps (067-enumerated-monotone-sets) and maps with f(e_n)=e_n for all n<|X| (enumeration-preserving-sets).
kind: chosen
paired-with: 045-countable-sets; 046.forget-to-countable forgets the enumeration, 045.choose-enumeration is its noncomputable quasi-inverse
equality: elements: decidable, by equality of ranks (046.decidable-equality). Objects: (X,N,e)=(X,N,e') iff e=e'. Isomorphism: every bijection, so iff the values N agree, decidable from the data. Morphisms: 001.equal-maps, decidable for |X| finite, undecidable for |X|=∞ (whether a computable f:ℕ→ℕ is constantly 0 is the complement of the halting problem).
forgets-to: 046.forget-to-sets, 046.forget-to-countable
parallel-routes: 046→Sets and 046→045→Sets: `cell 046.forget-triangle` (identity components); the two routes 067→046 and 067→009-linear-orders→Sets: `cell 067.order-route`

### 046.enumeration
kind: constructor
statement: Given a set X, N∈ℕ∪{∞} and mutually inverse maps e:{k<N}→X and r:X→{k<N}, the object (X,N,e). Special cases: a list x_0,…,x_{N−1} without repeats exhausting X; the identity enumerations of [N] and of ℕ.
as-functor: the objects over X form the set of pairs (N, bijection {k<N}→X); this is the fibre of 046.forget-to-sets over X, empty exactly for uncountable X.
why: bijection: with repeats allowed "the n-th element" depends on more than X and |X| is not readable from the data (truth); N given: for a program ℕ→1+X listing X without repeats, whether |X|<∞ is undecidable (computability).
origin: native
compute: from any pair of programs e, r; the inverse laws are a proof obligation, checkable for finite N. e alone gives r by search when X has an equality test; r alone gives e only if a listing of X is available.
engines: Sage: FiniteEnumeratedSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_enumerated_set.py) ; Sage: TotallyOrderedFiniteSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/totally_ordered_finite_set.py) ; GAP: EnumeratorByFunctions (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: lean-categories LeanCategories.Foundation.RankingData (rank and unrank with laws ; the category LeanCategories.Foundation.EnumeratedSetCat there uses Encodable and allows gaps)
needs: 001.map 002.iso 045.countable
test: the list (b,a) enumerates {a,b} with e(0)=b. not: the list (a,b,a) is an enumeration of {a,b}.
from: api:046-A01 leaf:046-r01 cat:enumerated_sets:EnumeratedSets cat:finite_enumerated_sets:FiniteEnumeratedSets cat:infinite_enumerated_sets:InfiniteEnumeratedSets cap:sets.ordered-finite-carriers op:sets_cat:Sets.SubcategoryMethods.Enumerated m:sets:FiniteEnumeratedSet ; survey 1.2, Mathlib.Basic.Denumerable

### 046.forget-to-sets
kind: functor
statement: V:EnumSets→Sets, (X,N,e)↦X, f↦f. It is full and faithful; its essential image is the countable sets.
as-functor: functor on all morphisms; isofibration: a bijection X→Y transports e.
why: countable describes the image: ℝ has no enumeration.
origin: native
compute: identity on data.
engines: none
formal: lean-categories LeanCategories.Foundation.EnumeratedSetCat.forget
needs: 046.enumeration
test: V([2]→[1]) is the unique map. not: ℝ lies in the essential image of V.
from: api:046-A03 leaf:046-r03 api:045-A02 leaf:045-r02 ; LeanCategories.Foundation.Sets

### 046.forget-to-countable
kind: functor
statement: W:EnumSets→CountableSets, (X,N,e)↦X. W is full, faithful and surjective on objects, so an equivalence as soon as an enumeration is chosen for every countable set.
as-functor: identity on functions.
why: choice: a quasi-inverse needs an enumeration of every countable set, that is choice over the family of all countable sets, not only countable choice (choice); see 045.choose-enumeration.
origin: native
compute: identity on data, while its quasi-inverse is not computable.
engines: none
formal: lean-categories CasCatalogue.FunctorId.enumeratedToCountable
needs: 046.enumeration 045.countable
test: two enumerations of [2] give isomorphic objects over the same countable set. not: W is injective on objects.
from: op:enumerated_sets:EnumeratedSets.super_categories ; api 045-A02

### 046.forget-triangle
kind: cell
statement: (CountableSets→Sets)∘W = V as functors EnumSets→Sets.
as-functor: natural isomorphism with component id_X at (X,N,e).
why: none
origin: derived 046.forget-to-countable 045.forget-to-sets
compute: identity.
engines: none
formal: new (definitional equality of the two composites)
needs: 046.forget-to-sets 046.forget-to-countable 045.forget-to-sets
test: the component at ([3],3,id) is id_[3]. not: the component at ℕ depends on its enumeration.
from: api:046-A06 leaf:046-r06 ; survey 1.2

### 046.rank
kind: method
statement: r:X→{k<N}, the inverse of e; e(r(x))=x and r(e(n))=n for n<N.
as-functor: a point of Hom(X,ℕ), equivalently the lift X↦(X, r:X→ℕ) of V to the slice Sets/ℕ. It is functorial for maps preserving ranks (enumeration-preserving-sets), not for all functions.
why: none for the statement; X without an equality test and with only e given leaves r uncomputable (computability).
origin: native
compute: direct when r is part of the data; else search e(0),e(1),… until x is met, which terminates on X.
engines: Sage: rank (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_enumerated_set.py) ; Sage: unrank (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/non_negative_integers.py) ; GAP: Position (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: lean-categories LeanCategories.Foundation.EnumeratedSetCat.indexMap ; mathlib Denumerable.eqv
needs: 046.enumeration
test: in ℤ with 0,−1,1,−2,2,… rank(−2)=3. not: rank(x)=0 for some x of the empty set.
from: op:enumerated_sets:EnumeratedSets.ElementMethods.rank cat:enumerated_sets:EnumeratedSets.ElementMethods m:sets:rank ; survey 1.2

### 046.nth
kind: method
statement: For an enumerated set X and n<|X|, nth(X,n)=e(n)∈X. The domain is the set of pairs (X,n) with n<|X|; for n≥|X| there is no value.
as-functor: fix n. On the full subcategory of enumeration-preserving-sets on objects with n<|X|, X↦(X,e_n) is a functor to 062-pointed-sets lifting V along 062.forget, since f(e_n)=e_n. All n together: the isomorphism of functors enumeration-preserving-sets.nth-iso from the initial segment functor X↦{n<|X|} to X↦X. It is not natural for all functions of 046.
why: n<|X|: X=∅ has no element to return (truth). Enumeration-preserving: the swap of {a,b} does not fix e_0, so no functor to pointed sets exists on all bijections (truth).
origin: native
compute: three cases. |X| finite: read entry n of the list, or evaluate e. |X|=∞: evaluate e at n. Extension: if only finite initial segments X_{≤m} are given with their enumerations, nth(X,n)=nth(X_{≤m},n) for any m≥n, because X=colim X_{≤m} and the inclusions preserve e; so an algorithm on finite enumerated sets determines the infinite case by enumeration-preserving-sets.finite-extension, once the initial segment of length n+1 can be produced.
engines: Sage: unrank (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_enumerated_set.py) ; Sage: unrank (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/integer_range.py) ; Haskell universe: index into universe (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html)
formal: lean-categories LeanCategories.Foundation.EnumeratedSetCat.nthMap ; mathlib Denumerable.ofNat
needs: 046.enumeration 062.point
test: nth(ℤ,4)=2 for ℤ=0,−1,1,−2,2,…; nth([3],3) is rejected. not: nth([2]×[2],2)=(0,1) (it is (1,0)).
from: api:046-A02 leaf:046-r02 m:sets:unrank op:enumerated_sets:EnumeratedSets.CartesianProducts.ParentMethods.first ; Mathlib.Order.Nat.nth, survey 1.2

### 046.first
kind: method
statement: first(X)=nth(X,0) for X≠∅.
as-functor: value of 046.nth at n=0: a functor from nonempty enumeration-preserving sets to pointed sets.
why: X≠∅ (truth).
origin: derived 046.nth
compute: evaluate e(0); for a product, the tuple of first elements if all factors are nonempty.
engines: Sage: first (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_enumerated_set.py) ; GAP: First (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: new (046.nth at 0)
needs: 046.nth
test: first of [2]×[3] is (0,0). not: first(∅) exists.
from: m:sets:first ; op enumerated_sets first

### 046.last
kind: method
statement: For 0<|X|<∞, last(X)=nth(X,|X|−1).
as-functor: a point of X; functorial only for bijections preserving ranks, because the inclusion [2]⊂[3] does not preserve the last element.
why: |X| finite: ℕ has no last element (truth); nonempty (truth).
origin: derived 046.nth 046.cardinality
compute: evaluate e(N−1).
engines: Sage: last (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_enumerated_set.py) ; GAP: Last (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: mathlib Fin.last
needs: 046.nth 046.cardinality
test: last of [2]×[3] is (1,2). not: ℤ has a last element in 0,−1,1,….
from: m:sets:last op:finite_enumerated_sets:FiniteEnumeratedSets.CartesianProducts.ParentMethods.last ; survey 1.2

### 046.successor
kind: method
statement: The partial maps next, prev: X⇀X with next(e_n)=e_{n+1} for n+1<|X| and prev(e_{n+1})=e_n; they are mutually inverse partial bijections. For |X|=∞ next is total and injective with image X∖{e_0}.
as-functor: morphisms of partial-maps-sets; next is natural for enumeration-preserving maps f:X→Y in the sense f(next x)=next f(x) wherever next x is defined.
why: n+1<|X|: the last element of a finite X has no successor (truth).
origin: derived 046.rank 046.nth
compute: nth(rank(x)+1); often cheaper by a local step (odometer for tuples).
engines: Sage: next (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/integer_range.py) ; GAP: PositionProperty (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: mathlib Order.succ, Order.pred (for the induced order; total, constant at a maximal or minimal element) ; new for the partial bijections
needs: 046.rank 046.nth partial-maps-sets.map
test: in ℤ as above next(1)=−2. not: next(1)=2 there.
from: m:sets:next ; Sage EnumeratedSets.ParentMethods.next

### 046.initial-segment
kind: method
statement: For n∈ℕ, X_{<n}={x : r(x)<n}⊆X, enumerated by the restriction of e; more generally the slice X[a,b)={e_k : a≤k<b, k<|X|} enumerated by k↦e_{a+k}. |X_{<n}|=min(n,|X|).
as-functor: for fixed n, X↦X_{<n} is an endofunctor of enumeration-preserving-sets with natural inclusion into the identity; n↦X_{<n} is a functor (ℕ,≤)→EnumSets with colimit X.
why: none
origin: native
compute: total: list e_a,…,e_{b−1}.
engines: Sage: iterator_range unrank_range (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/enumerated_sets.py)
formal: mathlib Finset.range, Set.Iio
needs: 046.nth 006.from-predicate
test: ℤ[1,4)=(−1,1,−2). not: slices X[0,n) of an infinite X are eventually equal to X.
from: op:enumerated_sets:EnumeratedSets.ParentMethods.iterator_range op:enumerated_sets:EnumeratedSets.ParentMethods.unrank_range op:finite_enumerated_sets:FiniteEnumeratedSets.ParentMethods.iterator_range op:finite_enumerated_sets:FiniteEnumeratedSets.ParentMethods.unrank_range ; survey 1.2

### 046.to-list
kind: method
statement: For |X| finite, list(X)=(e_0,…,e_{N−1})∈X*; the map from enumerations of X to words in X is injective with image the words that contain each point of X exactly once.
as-functor: f↦f*(list(X)) agrees with list(Y) exactly for enumeration-preserving bijections.
why: |X| finite: a word is finite; ℕ has no list (truth).
origin: native
compute: evaluate e on [N].
engines: Sage: list tuple (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/enumerated_sets.py) ; GAP: AsList (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib List.Nodup, List.finRange
needs: 046.enumeration 001.lists
test: list([2]×[2])=((0,0),(0,1),(1,0),(1,1)). not: two different enumerations of a finite X can have the same list.
from: m:sets:list op:enumerated_sets:EnumeratedSets.ParentMethods.list op:enumerated_sets:EnumeratedSets.ParentMethods.tuple op:finite_enumerated_sets:FiniteEnumeratedSets.ParentMethods.tuple op:infinite_enumerated_sets:InfiniteEnumeratedSets.ParentMethods.list op:infinite_enumerated_sets:InfiniteEnumeratedSets.ParentMethods.tuple ; Mathlib.Data.List.FinRange

### 046.cardinality
kind: method
statement: N(X,N,e)=N; it equals 005.cardinality(X) for finite X and ℵ₀ otherwise. In particular emptiness (N=0) and finiteness are decidable from the data.
as-functor: Core(EnumSets)→Core(CountableSets)→Disc(ℕ∪{∞}).
why: decidability is a consequence of the stored N; from a listing alone finiteness is undecidable (computability).
origin: derived 046.forget-to-sets 002.cardinality
compute: read N.
engines: Sage: NonNegativeIntegers (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/non_negative_integers.py) ; Sage: is_empty is_finite (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/enumerated_sets.py)
formal: mathlib Fintype.card, Denumerable
needs: 046.enumeration 002.cardinality
test: |ℤ×[0]|=0 and |ℤ×[2]|=ℵ₀. not: |ℤ×[2]|>|ℤ|.
from: op:enumerated_sets:EnumeratedSets.ParentMethods.is_empty cat:enumerated_sets:EnumeratedSets.ParentMethods ; survey 1.2

### 046.decidable-equality
kind: decision
statement: An enumeration of X decides equality of points: x=y iff r(x)=r(y).
as-functor: a map X×X→{true,false} equal to the diagonal predicate.
why: a rank program: a listing by surjection does not suffice; listing the group elements of a finitely presented group with unsolvable word problem gives no equality test (computability).
origin: derived 046.rank 001.equal-elements
compute: total, two ranks and one comparison in ℕ.
engines: none
formal: mathlib Encodable.decidableEqOfEncodable
needs: 046.rank 001.equal-elements
test: in ℚ, 1/2 and 2/4 have equal rank. not: every surjection ℕ→X computes equality in X.
from: cat:enumerated_sets:EnumeratedSets.ElementMethods ; Mathlib.Logic.Encodable.Basic

### 046.change-of-enumeration
kind: cell
statement: For enumerations e,e' of the same X, σ=e'^{-1}∘e is the unique permutation of {k<|X|} with e'∘σ=e, and id_X:(X,e)→(X,e') is an isomorphism of 046. Ranks satisfy r'=σ∘r.
as-functor: a natural isomorphism between two sections (X)↦(X,e_X),(X,e'_X) of V over any subcategory of countable sets; it lies over the identity of Sets.
why: none
origin: native
compute: total: σ(k)=r'(e(k)).
engines: none
formal: mathlib Equiv.Perm
needs: 046.rank 046.nth
test: for [2]×[2] with lexicographic order and with box order σ=id; for [2]×[3] with first and with last coordinate fastest σ≠id. not: σ is the identity for any two enumerations.
from: api:046-A06 leaf:046-r06 ; survey 1.2

### 046.enumerations-torsor
kind: theorem
statement: The set of enumerations of a countable X is a torsor under Perm({k<|X|}) acting by e·σ=e∘σ. For |X|=n finite there are n!; for |X|=ℵ₀ there are 2^ℵ₀.
as-functor: X↦Enum(X)=Iso({k<|X|},X) is a functor Core(CountableSets)→Sets.
why: countable: for uncountable X the set is empty, hence not a torsor (truth).
origin: native
compute: for finite X the set is itself enumerated by 046.permutations-traversal.
engines: none
formal: mathlib Equiv.Perm, Fintype.card_perm (the finite count) ; new for the torsor and the infinite count
needs: 046.change-of-enumeration 002.automorphism-group
test: a 3-element set has 6 enumerations. not: a 2-element set has a canonical enumeration fixed by all bijections.
from: api:045-A02 leaf:045-r02 ; Mathlib.GroupTheory.Perm

### 046.transport
kind: constructor
statement: For an enumerated (Y,N,e) and a bijection c:X→Y, the object (X,N,c^{-1}∘e); its rank is r_Y∘c and c is an isomorphism preserving ranks.
as-functor: cartesian lift of the isomorphism c along V.
why: none
origin: derived 046.enumeration 002.iso
compute: from c and c^{-1}.
engines: GAP: EnumeratorByFunctions (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Encodable.ofEquiv, Denumerable.ofEquiv
needs: 046.enumeration 002.iso
test: transport of ℕ along ℤ/2×ℕ→ℕ, (a,n)↦2n+a, gives nth(3)=(1,1). not: transport along the surjection ℕ→[2] exists.
from: api:046-A09 leaf:046-r09 cat:finite_enumerated_sets:FiniteEnumeratedSets.IsomorphicObjects op:finite_enumerated_sets:FiniteEnumeratedSets.IsomorphicObjects.ParentMethods.cardinality ; Sage IsomorphicObjects

### 046.from-encoding
kind: constructor
statement: For an injection c:X→ℕ with image P, e(n)=c^{-1}(p_n), p_n the n-th smallest element of P, is an enumeration of X with N=|P|; r(x)=#{k∈P : k<c(x)}. Every countable X arises, and c, r induce the same order on X.
as-functor: a retraction from pairs (X,c) onto pairs (X,r) with r an initial-segment-valued injection; identity on functions.
why: injection: c(x)=0 constant loses points (truth); computing N needs a bound on P (computability).
origin: native
compute: with a decidable test k∈P and c^{-1} on P: r by counting, always; e(n) by search upward, which stops iff n<|P|; N is not computable from c.
engines: GAP: EnumeratorByFunctions (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Encodable.equivRangeEncode, Encodable.decode₂, Nat.nth, Nat.count, Denumerable.ofEncodableOfInfinite
needs: 046.enumeration
test: X={a,b}, c(a)=7, c(b)=2 gives e=(b,a). not: e(n)=c^{-1}(n) defines nth for every n<|X|.
from: api:046-A04 leaf:046-r04 ; Mathlib.Order.Nat.nth, survey 1.2

### 046.realized-positions
kind: comparison
statement: For a code c:X→ℕ put Pos(c)=im c. The rank map restricts to an order isomorphism Pos(c)→{k<|X|}, and c^{-1}:Pos(c)→X equals e∘(this map). Hence indexing by codes and by ranks agree iff Pos(c) is an initial segment of ℕ.
as-functor: for a fixed c, an isomorphism in the category of linear orders between Pos(c) and {k<|X|}.
why: none
origin: native
compute: Pos(c) is decidable when c and a partial inverse are; its cardinality is not computable.
engines: none
formal: lean-categories LeanCategories.Foundation.EnumeratedSetCat.realizedPositions
needs: 046.from-encoding
test: code of the subset {even numbers}⊂ℕ by inclusion: Pos={0,2,4,…}, rank of 4 is 2. not: the position of 4 equals its rank 2.
from: api:046-A02 leaf:046-r02 api:046-A06 leaf:046-r06 ; lean-categories EnumeratedSetCat uses the raw decoder where Encodable.decode₂ is needed

### 046.singleton
kind: constructor
statement: For x∈X with X={x}, the unique enumeration of X; N=1, e(0)=x. The empty set likewise has exactly one enumeration.
as-functor: value at one-point sets of 046.enumerations-torsor (Perm of [1] and of [0] is trivial).
why: none
origin: derived 046.enumeration 001.terminal
compute: constant.
engines: none
formal: mathlib Unique, Encodable.ofEquiv
needs: 046.enumeration 001.terminal
test: the only enumeration of {5} has rank(5)=0. not: a one-point set has two enumerations.
from: api:046-A05 leaf:046-r05 api:046-A07 leaf:046-r07 ; Mathlib.Basic.Unique

### 046.integers-traversal
kind: constructor
statement: ℤ enumerated by 0,−1,1,−2,2,…: e(2k)=k, e(2k+1)=−k−1; r(k)=2k for k≥0, r(−k−1)=2k+1.
as-functor: an object of 046 over the set ℤ; no group homomorphism ℤ→ℤ except the identity preserves it.
why: none
origin: native
compute: total by formula.
engines: Sage: IntegerRing_class (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/integer_ring.pyx)
formal: mathlib Denumerable.int, Equiv.intEquivNat
needs: 046.enumeration 001.number-sets
test: e=(0,−1,1,−2,2,…), rank(−5)=9. not: rank(m+n)=rank(m)+rank(n).
from: api:046-A01 leaf:046-r01 ; Mathlib.Logic.Equiv.Nat

### 046.rationals-traversal
kind: constructor
statement: ℚ enumerated through the code c(p/q)=π(r_ℤ(p),q) for p/q in lowest terms, q>0, π(a,b)=b²+a if a<b and a²+a+b otherwise; e lists ℚ in increasing code: 0,−1,−1/2,1,1/2,−1/3,1/3,−2,….
as-functor: an object of 046 over the set ℚ, by 046.from-encoding.
why: none
origin: derived 046.from-encoding 046.integers-traversal
compute: total: rank by counting coprime pairs below a code; nth by search, which terminates since ℚ is infinite.
engines: Sage: __iter__ in another order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/rational_field.py)
formal: mathlib Rat, Denumerable.ofEncodableOfInfinite, Nat.pair
needs: 046.from-encoding 046.integers-traversal
test: nth(ℚ,4)=1/2 and rank(−1)=1. not: the enumeration of ℚ is increasing for the order of ℚ.
from: api:046-A01 leaf:046-r01 ; Mathlib.Data.Rat.Denumerable

### 046.subset-traversal
kind: constructor
statement: For an enumerated X and a predicate P with truth set A⊆X, A is enumerated in the induced order: rank_A(a)=#{x : r(x)<r(a), P(x)}, e_A(n) the n-th element of A met in X. |A| is the third datum.
as-functor: not functorial for all maps of predicates; if f:X→Y is monotone for ranks and restricts to a bijection A→B, then f(e_A(n))=e_B(n).
why: decidable P: for the halting set K⊂ℕ no program computes rank_K (computability). |A| not computable: for P_M(k)="M halts in at most k steps" deciding |A|=0 decides halting.
origin: native
compute: with P decidable: rank_A by counting, always; e_A(n) by search through X, which stops iff n<|A|; for finite X everything is computable.
engines: Sage: ConditionSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/condition_set.py) ; GAP: Filtered (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd) ; Haskell logict: observe (https://hackage.haskell.org/package/logict-0.8.1.0/docs/Control-Monad-Logic.html)
formal: mathlib Nat.Subtype.orderIsoOfNat, Nat.nth, Encodable.decidableRangeEncode
needs: 046.rank 046.nth 001.subset-by-predicate
test: primes in ℕ: e(3)=7, rank(11)=4. not: the search for the first element of an empty decidable A⊂ℕ stops.
from: api:046-A06 leaf:046-r06 ; survey 1.2, Mathlib.Order.Nat.nth

### 046.find-first
kind: method
statement: For an enumerated X and a predicate P with nonempty truth set, μ(P)=e(min{n : P(e_n)}), the P-element of least rank.
as-functor: a map {A∈P(X) : A≠∅}→X with μ(A)∈A, that is a choice function on the nonempty subsets of X. For enumeration-preserving f:X→Y and Q⊆Y with f^{-1}Q≠∅, f(μ(f^{-1}Q))=μ(Q).
why: nonempty truth set (truth); decidable P for the search (computability).
origin: derived 046.subset-traversal 046.first
compute: linear search, terminating iff P holds somewhere.
engines: GAP: First PositionProperty (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd) ; Haskell logict: observe once (https://hackage.haskell.org/package/logict-0.8.1.0/docs/Control-Monad-Logic.html)
formal: mathlib Encodable.choose, Nat.find
needs: 046.subset-traversal
test: least prime above 90 in ℕ is 97. not: μ(P) is defined for P=∅.
from: api:046-A06 leaf:046-r06 ; Mathlib.Logic.Encodable.Basic

### 046.quotient-traversal
kind: constructor
statement: For an enumerated X and an equivalence relation ~, X/~ is enumerated by its first representatives: with F={x : no y~x has r(y)<r(x)}, F→X/~ is bijective and X/~ gets the order of F. The section [x]↦first element of [x] is computed by the same data.
as-functor: the quotient map X→X/~ is not monotone in general.
why: decidable ~: for a finitely presented group with unsolvable word problem, F⊂words is not computable though X/~ is listed (computability); listed ~ gives an object of listed-sets only.
origin: derived 046.subset-traversal 001.quotient
compute: with ~ decidable: rank by counting F below the first representative, nth by search stopping iff n<|X/~|.
engines: GAP: EquivalenceRelationPartition (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd)
formal: mathlib Quotient.rep, Denumerable.ofEncodableOfInfinite
needs: 046.subset-traversal 001.quotient
test: ℤ modulo n~−n: classes in the order {0},{±1},{±2},… represented by 0,−1,−2. not: |X/~| is computable from a program for ~.
from: op:quotients:QuotientsCategory.default_super_categories ; Mathlib.Logic.Encodable.Basic

### 046.image-traversal
kind: constructor
statement: For enumerated X and f:X→Y, im f is enumerated by first occurrence: y precedes y' iff min r(f^{-1}y)<min r(f^{-1}y').
as-functor: value of 046.quotient-traversal at the kernel relation of f, along X/ker f≅im f.
why: equality test in Y: it decides ker f; without it repeats cannot be removed (computability).
origin: derived 046.quotient-traversal 001.coimage-image
compute: with decidable equality of Y: next new value by search; membership y∈im f is only semi-decidable for infinite X.
engines: Sage: ImageSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/image_set.py) ; GAP: ImagesSource (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib Quotient.rep, Set.range
needs: 046.quotient-traversal 001.coimage-image
test: f:ℕ→ℕ, f(n)=⌊n/2⌋² has image 0,1,4,9,… in this order. not: membership in the image of a computable f:ℕ→ℕ is decidable.
from: api:001-A67 leaf:001-r67 api:046-A06 leaf:046-r06 ; survey 1.2

### 046.product-traversal
kind: constructor
statement: For enumerated X_1,…,X_k, the product ∏X_i is enumerated by one rule. If some |X_i|=0 it is empty; k=0 gives one point. If all |X_i| are finite: lexicographic order of rank vectors, last coordinate fastest, rank(x)=Σ_i r(x_i)∏_{j>i}|X_j|. Otherwise: increasing total rank Σr(x_i), ties lexicographic; for two infinite factors rank(x,y)=(s(s+1))/2+r(x) with s=r(x)+r(y).
as-functor: with 046 having all functions as morphisms, a functor EnumSets^k→EnumSets lifting 001.product. It does not preserve enumeration-preserving maps ([2]²⊂[2]×[3] moves (1,0) from 2 to 3).
why: finitely many factors: ∏_ℕ[2] is uncountable (truth). Total rank for infinite factors: lexicographic order of ℕ×ℕ puts infinitely many pairs before (1,0) (truth).
origin: native
compute: total; finite case by mixed radix digits, infinite case by the triangular formula or by counting vectors with bounded sum when some factors are finite.
engines: Sage: cartesian_product_iterator (https://github.com/sagemath/sage/blob/10.9/src/sage/misc/mrange.py) ; Sage: rank unrank (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/finite_enumerated_sets.py) ; GAP: Cartesian EnumeratorOfCartesianProduct IteratorOfCartesianProduct (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; Haskell universe: +*+ cartesianProduct choices (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html)
formal: mathlib Denumerable.prod (box order), finProdFinEquiv, finPiFinEquiv
needs: 046.enumeration 001.product
test: ℕ×ℕ: nth(4)=(1,1); [2]×[3]: nth(4)=(1,1), rank(1,2)=5. not: ℕ×[2] in this order has nth(1)=(1,0) (it is (0,1)).
from: api:046-A08 leaf:046-r08 cat:enumerated_sets:EnumeratedSets.CartesianProducts cat:finite_enumerated_sets:FiniteEnumeratedSets.CartesianProducts cat:finite_enumerated_sets:FiniteEnumeratedSets.CartesianProducts.ParentMethods cat:enumerated_sets:EnumeratedSets.CartesianProducts.ParentMethods op:enumerated_sets:EnumeratedSets.CartesianProducts.ParentMethods.first op:finite_enumerated_sets:FiniteEnumeratedSets.CartesianProducts.ParentMethods.rank op:finite_enumerated_sets:FiniteEnumeratedSets.CartesianProducts.ParentMethods.unrank ; survey 1.2

### 046.box-traversal
kind: constructor
statement: For enumerated X and k≥1, X^k enumerated by increasing max of ranks, ties lexicographic. For k=2, |X|=∞: rank(x,y)=π(r(x),r(y)), π(a,b)=b²+a if a<b, a²+a+b otherwise.
as-functor: an endofunctor of enumeration-preserving-sets: X_{<n}^k is the initial segment of X^k of length n^k.
why: |X|=∞ for the formula only; the rule is defined for every X.
origin: native
compute: total by formula, integer k-th roots for nth.
engines: Haskell universe: box order not provided; diagonal order only diagonals (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html)
formal: mathlib Nat.pair, Nat.unpair, Nat.pairEquiv
needs: 046.product-traversal
test: ℕ²: 0..4 ↦ (0,0),(0,1),(1,0),(1,1),(0,2). not: the box and diagonal enumerations of ℕ² agree (at 3: (1,1) against (0,2)).
from: api:046-A08 leaf:046-r08 ; Mathlib.Data.Nat.Pairing

### 046.coproduct-traversal
kind: constructor
statement: For an enumerated set I and enumerated X_i (i∈I), ∐X_i is enumerated by increasing r(i)+r(x), ties by r(i). If I and all X_i are finite, concatenation (all of X_{i_0}, then X_{i_1},…) is a second enumeration.
as-functor: a functor from families over I lifting 001.coproduct on underlying sets.
why: total rank instead of concatenation: ℕ⊔ℕ concatenated puts infinitely many points before the second copy (truth). I countable: ∐_{ℝ}1=ℝ is uncountable (truth).
origin: native
compute: total; |∐X_i| needs all |X_i| and, for infinite I, whether finitely many X_i are nonempty, which is undecidable from a program i↦|X_i|.
engines: Sage: DisjointUnionEnumeratedSets (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/disjoint_union_enumerated_sets.py) ; Haskell universe: interleave diagonal +++ (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html)
formal: mathlib Denumerable.sum, Denumerable.sigma, finSumFinEquiv
needs: 046.enumeration 001.coproduct
test: ℕ⊔ℕ: nth(0..4)=(0,0),(0,1),(1,0),(0,2),(1,1) as (copy,point). not: concatenation enumerates ℕ⊔ℕ.
from: m:sets:DisjointUnionEnumeratedSets api:046-A06 leaf:046-r06 ; Sage combinat, Mathlib.Basic.Denumerable

### 046.union-traversal
kind: constructor
statement: For decidable subsets A,B of an enumerated X, the enumerations of A∪B, A∩B, A∖B, A△B and X∖A induced from X. Without an ambient enumeration: A∪B from enumerations of A and of B by alternating A and B and omitting repeats.
as-functor: the first form is 046.subset-traversal of a Boolean combination; it is monotone for inclusions A⊆A'.
why: decidable membership (computability): intersection of two listed sets is listed but the search for its first element may not stop.
origin: derived 046.subset-traversal 046.coproduct-traversal 046.image-traversal 006.meet 006.join
compute: Boolean form as in 046.subset-traversal; alternating form needs equality tests between A and B.
engines: Sage: union intersection difference symmetric_difference (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; Haskell universe: +++ (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html)
formal: mathlib Set.Countable.union, Encodable.decidableRangeEncode
needs: 046.subset-traversal 046.coproduct-traversal 046.image-traversal
test: in ℕ, multiples of 2 or 3: 0,2,3,4,6,8,9. not: |A∩B| is computable from decision programs for A and B.
from: api:001-A64 leaf:001-r64 ; survey 1.1

### 046.increasing-union-traversal
kind: constructor
statement: Let X_0⊆X_1⊆… be finite enumerated sets such that each e_{j} restricts to e_{i} on ranks <|X_i|. Then X=⋃X_i has the enumeration e(n)=e_j(n) for any j with n<|X_j|.
as-functor: colimit in enumeration-preserving-sets of a chain; the colimit cocone consists of initial segments.
why: compatibility: {0}⊂{0,1} with e_1=(1,0) gives two values at n=0 (truth).
origin: native
compute: nth by searching j with n<|X_j|, which stops iff n<|X|; |X|=sup|X_j| not computable.
engines: none
formal: mathlib Nat.exists_strictMono_subsequence, Set.iUnion
needs: 046.enumeration 001.increasing-union
test: X_i=[i]² with box order gives the box order of ℕ². not: X_i=[i]² with lexicographic order is a compatible chain.
from: api:005-A05 leaf:005-r05 ; survey 1.2

### 046.function-traversal
kind: constructor
statement: For a finite enumerated I and enumerated Y, Y^I=∏_{i∈I}Y is enumerated by 046.product-traversal in the order of I; for |Y|=m finite, rank(f)=Σ r(f(i))m^{|I|−1−r(i)}, and |Y^I|=m^{|I|} with 0^0=1.
as-functor: covariant in Y and contravariant in I on underlying sets (001.hom-set).
why: I finite: [2]^ℕ is uncountable (truth).
origin: derived 046.product-traversal 001.hom-set
compute: digits in base m; diagonal order for infinite Y.
engines: Sage: FiniteSetMaps (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_maps.py) ; GAP: Tuples EnumeratorOfTuples (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; CAP: ExponentialOnObjects (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; PARI: forvec (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib finFunctionFinEquiv, Denumerable.ofEncodableOfInfinite
needs: 046.product-traversal 001.hom-set
test: [2]^[3]: nth(5)=(1,0,1). not: |[0]^[0]|=0.
from: api:046-A08 leaf:046-r08 ; Mathlib.Data.Fintype.Pi

### 046.finite-support-traversal
kind: constructor
statement: I enumerated with ranks r(i), (Y,y_0) an enumerated set with a point; F=functions f:I→Y with f(i)=y_0 for all but finitely many i. Let ρ rank Y with y_0 moved to the front, so ρ(y_0)=0. If |Y|=b is finite, the position of f is Σ_i ρ(f(i))·b^{r(i)}, the number with the digits ρ(f(i)) in base b: for b≥2 a bijection onto ℕ if I is infinite and onto {k<b^{|I|}} if I is finite; for b=1 the only function has position 0. If Y is infinite, let p_0=2, p_1=3, p_2=5, … be the primes and N(f)=Π_i p_{r(i)}^{ρ(f(i))}. N is injective by unique factorisation, and F is enumerated by increasing N. If I is infinite too, N takes every positive integer and the position of f is N(f)−1.
as-functor: 001.finitely-supported-functions on underlying sets (covariant in pointed maps, and in I by finite-support sums only when Y is a commutative monoid).
why: finite support: [2]^ℕ is uncountable (truth). Point y_0 with y=y_0 decidable: needed to read supports (computability). Two formulas: for |Y|=b finite no exponent b occurs, so N−1 omits the position 2^b−1; for Y infinite there is no base (truth). Prime exponents and not lexicographic order: in ℤ[x] lexicographic order puts infinitely many constants before x (truth).
origin: native
compute: total. Y finite: digits in base |Y|, and their sum. Y infinite: position to function by factoring, function to position by the product; if I is finite and Y infinite, the position is the number of smaller positive integers all of whose prime factors are among p_0,…,p_{|I|−1}. |F| is 1 if I=∅ or |Y|=1, |Y|^{|I|} if both are finite, ∞ otherwise.
engines: Sage: factor (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/misc.py) ; SymPy: factorint (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/ntheory/factor_.py)
formal: mathlib Finsupp, Nat.factorization, Nat.nth, Nat.digits, Nat.ofDigits
needs: 046.enumeration 001.finitely-supported-functions 062.point
test: ℤ[x] as finite-support functions ℕ→(ℤ,0), with ℤ ranked 0,−1,1,−2,…: 0, −1, −x, 1, −x², −1−x at positions 0 to 5; 𝔽₂[x] with 0 before 1: 0, 1, x, 1+x, x², 1+x² at positions 0 to 5. not: this enumeration lists all constant polynomials before x.
from: api:045-A06 leaf:045-r06 api:046-A08 leaf:046-r08 ; Mathlib.Data.Finsupp.Encodable, survey 1.2

### 046.finite-support-finite-index
kind: comparison
statement: For I finite, finitely supported functions I→(Y,y_0) are all functions, so 046.finite-support-traversal and 046.function-traversal enumerate the same set Y^I; the two orders differ by the permutation of 046.change-of-enumeration.
as-functor: isomorphism of 046 with underlying map the identity of Y^I; natural in Y for pointed maps.
why: I finite: for I=ℕ, Y=[2] the inclusion of finitely supported functions is not surjective (truth).
origin: derived 046.finite-support-traversal 046.function-traversal 046.change-of-enumeration
compute: total, by composing ranks.
engines: none
formal: mathlib Finsupp.equivFunOnFinite ; new for the comparison of the two orders
needs: 046.finite-support-traversal 046.function-traversal
test: in ℤ^[2] the element of rank 1 is (−1,0) in finite-support order and (0,−1) in total-rank order. not: the two orders agree on ℤ^[2].
from: api:046-A08 leaf:046-r08 ; Mathlib.Data.Finsupp.Defs

### 046.word-traversal
kind: constructor
statement: For an enumerated alphabet A, A* is enumerated by weight Σ_j(r(a_j)+1), ties by length, then lexicographically. Weight 0 is the empty word; for |A|=∞ there are 2^{w−1} words of weight w≥1.
as-functor: lifts 001.lists on underlying sets; concatenation does not preserve ranks.
why: weight: for |A|=∞ the words of length 1 are already infinitely many, so ordering by length first is not an enumeration (truth).
origin: native
compute: total: words of weight w are compositions of w with parts ≤|A|.
engines: Sage: Compositions (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/composition.py) ; Haskell universe: choices (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html)
formal: mathlib Denumerable.denumerableList, List.encodable
needs: 046.enumeration 001.lists
test: ℕ*: (),(0),(1),(0,0),(2),(0,1),(1,0),(0,0,0). not: ordering ℕ* by length then lexicographically is an enumeration.
from: api:046-A08 leaf:046-r08 ; Mathlib.Logic.Equiv.List

### 046.shortlex-traversal
kind: constructor
statement: For a finite enumerated alphabet with k letters, A* ordered by length, then lexicographically: rank(a_1…a_l)=Σ_{j<l}k^j+Σ_i r(a_i)k^{l−i}. For k=0 the only word is empty; for k≥1, |A*|=∞.
as-functor: preserved by the maps A→B that are bijections preserving ranks; the inclusion [1]⊂[2] does not preserve it.
why: finite alphabet: with infinitely many letters the words of length 2 never appear (truth).
origin: native
compute: total, base-k digits; the inverse is bijective base-k numeration.
engines: Sage: FiniteWords iterate_by_length (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/words/words.py)
formal: mathlib List.Shortlex
needs: 046.word-traversal
test: over {a,b}: (),a,b,aa,ab,ba,bb,aaa. not: rank(ba)=rank(ab).
from: m:sets:EnumeratedSetFromIterator ; Mathlib.Data.List.Shortlex

### 046.finite-subsets-traversal
kind: constructor
statement: For an enumerated X, P_fin(X) is enumerated by the binary code rank(A)=Σ_{a∈A}2^{r(a)}; for |X|=n this is a bijection onto {k<2^n}, for |X|=∞ onto ℕ.
as-functor: an endofunctor of enumeration-preserving-sets by direct image: P_fin(X_{<n}) is the initial segment of length 2^n.
why: finite subsets: P(ℕ) is uncountable (truth).
origin: native
compute: total: binary digits; A as a point needs a finite list.
engines: Sage: Subsets (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/subset.py) ; GAP: Combinations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; Haskell containers: powerSet (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html) ; SymPy: rank_binary unrank_binary (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/combinatorics/subsets.py)
formal: mathlib Denumerable.finset, Finset.equivBitIndices
needs: 046.enumeration 001.finite-subsets
test: P_fin(ℕ): nth(5)={0,2}. not: rank(A∪B)=rank(A)+rank(B) for overlapping A,B.
from: api:001-A21 leaf:001-r21 ; Mathlib.Combinatorics.Colex, survey 1.2

### 046.k-subsets-traversal
kind: constructor
statement: For k∈ℕ, the k-element subsets {a_1,…,a_k} of X, r(a_1)<…<r(a_k), ordered colexicographically: rank=Σ_i C(r(a_i),i). For |X|=n there are C(n,k).
as-functor: for fixed k an endofunctor of enumeration-preserving-sets with injections by direct image; X_{<n} contributes the initial segment of length C(n,k).
why: colexicographic: lexicographic order on 2-subsets of ℕ puts all {0,m} before {1,2} (truth).
origin: native
compute: total: greedy choice of the largest c with C(c,k)≤ rank.
engines: Sage: Combinations rank from_rank (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/combination.py) ; GAP: Combinations EnumeratorOfCombinations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; SymPy: subsets (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/utilities/iterables.py)
formal: mathlib Set.powersetCard, Set.powersetCard.card (the set and its count), Finset.Colex.instLinearOrder (the order) ; new for the rank formula and the enumeration
needs: 046.enumeration 087.k-subsets
test: 2-subsets of ℕ: 01,02,12,03,13,23; rank{1,3}=4. not: rank{1,3}=C(1,2)+C(3,1).
from: api:046-A08 leaf:046-r08 ; Mathlib.Combinatorics.Colex

### 046.permutations-traversal
kind: constructor
statement: For a finite enumerated X with n points, Perm(X) enumerated by the lexicographic order of the word (r(σ(e_0)),…,r(σ(e_{n−1}))); rank=Σ_i c_i (n−1−i)!, c_i=#{j>i : σ(e_j) before σ(e_i)} (Lehmer code).
as-functor: an enumeration of the set Aut(X) of 002.automorphism-group; not functorial for conjugation by a relabelling.
why: X finite: Perm(ℕ) is uncountable (truth).
origin: native
compute: total, factorial base digits.
engines: Sage: Permutations rank from_rank to_lehmer_code from_lehmer_code (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/permutation.py) ; GAP: PermutationsList Arrangements (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; SymPy: rank unrank_lex (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/combinatorics/permutations.py)
formal: mathlib Fintype.card_perm, Equiv.Perm.decomposeFin (one step of a recursive code) ; new for the lexicographic order and the rank by the Lehmer code
needs: 046.enumeration 002.automorphism-group
test: Perm([3]): nth(3)=120 as word (1,2,0). not: the rank of the inverse equals the rank.
from: api:002-A07 leaf:002-r07 ; survey 1.1

### 046.set-partitions-traversal
kind: constructor
statement: For a finite enumerated X with n points, the set partitions of X (equivalently equivalence relations) correspond to restricted growth words w: w_0=0, w_i≤1+max_{j<i}w_j, w_i=index of the block of e_i in order of first element; ordered lexicographically. Their number is the Bell number B_n, those with k blocks S(n,k).
as-functor: an enumeration of the set of quotients of X (073.quotient-lattice).
why: X finite: ℕ has 2^ℵ₀ partitions (truth).
origin: native
compute: total; rank by counting growth words with a given prefix.
engines: Sage: SetPartitions (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/set_partition.py) ; GAP: PartitionsSet Bell Stirling2 (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; SymPy: multiset_partitions (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/utilities/iterables.py)
formal: mathlib Setoid.Partition.orderIso (partitions and equivalence relations), Nat.bell, Nat.stirlingSecond (the numbers, by recursion) ; new for restricted growth words, the order and the two counts
needs: 046.enumeration 001.quotient
test: for [3] the words are 000,001,010,011,012, five partitions. not: 021 is a restricted growth word.
from: m:sets:number_of_subsets ; survey 1.13

### 046.fibre-traversal
kind: constructor
statement: For enumerated X, a set B with equality test, f:X→B and b∈B, f^{-1}(b) enumerated in the order of X. For enumerated X,Y and f:X→B,g:Y→B, the pullback X×_B Y is enumerated as the subset f(x)=g(y) of X×Y in the order of 046.product-traversal.
as-functor: lifts 001.fibre and 001.pullback on underlying sets; the lift is all of it, universal properties come from Sets.
why: equality test in B: without it f(x)=g(y) cannot be tested (computability).
origin: derived 046.subset-traversal 046.product-traversal 001.pullback
compute: rank always; nth by search that stops iff n<|X×_B Y|. Without a bound on the ranks of solutions emptiness is undecidable: for polynomials f,g:ℕ^k→ℤ it is Hilbert's tenth problem. With X,Y finite all is computable.
engines: Catlab: pullback (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/setcat/Limits.jl) ; Haskell logict: interleave (https://hackage.haskell.org/package/logict-0.8.1.0/docs/Control-Monad-Logic.html)
formal: mathlib CategoryTheory.Limits.Types.pullbackLimitCone, Nat.Subtype.orderIsoOfNat
needs: 046.subset-traversal 046.product-traversal 001.pullback 001.fibre
test: pairs (x,y)∈ℕ² with x²=y in diagonal order: (0,0),(1,1),(2,4),…. not: some program decides from programs f,g:ℕ→ℕ whether their pullback is empty.
from: api:001-A64 leaf:001-r64 ; survey 1.2

### 046.finite-limits-and-colimits
kind: universal
statement: EnumSets has all finite limits and all countable coproducts and coequalizers, hence all countable colimits; V creates none of the enumerations but preserves and reflects these limits and colimits. A limit cone of a finite diagram is the limit in Sets with any enumeration.
as-functor: the choice functors are 046.product-traversal, 046.fibre-traversal, 046.coproduct-traversal, 046.quotient-traversal.
why: finite limits: ∏_ℕ[2] is uncountable (truth). Countable colimits: ∐_ℝ1 is uncountable (truth).
origin: derived 046.forget-to-countable 045.finite-limits 045.countable-colimits
compute: enumerations as in the four constructors; the coequalizer only when the generated relation is decidable.
engines: none
formal: mathlib CategoryTheory.Limits.Types.limitCone, CategoryTheory.Limits.HasFiniteLimits
needs: 046.product-traversal 046.fibre-traversal 046.coproduct-traversal 046.quotient-traversal 045.finite-limits 045.countable-colimits
test: the equalizer of two maps ℕ⇉[2] is an object of 046. not: EnumSets has the product of ℕ copies of [2].
from: op:sets_cat:Sets.CartesianProducts.ParentMethods.is_empty op:sets_cat:Sets.CartesianProducts.ParentMethods.is_finite op:sets_cat:Sets.CartesianProducts.ParentMethods.cardinality ; survey 1.2

### 046.fold
kind: method
statement: For a finite enumerated X, a set S, s∈S and a:X→End(S), the point a(e_{N−1})(…a(e_0)(s)); for infinite X the sequence of partial folds ℕ→S.
as-functor: evaluation of the word a*(list X) under End(S)^{op}-composition (012.free-monoid): a monoid action applied to 046.to-list.
why: X finite for one value: Σ of 1 over ℕ in (ℕ,+) has none (truth). Order matters: the result is independent of the enumeration if the a(x) commute pairwise on the orbit of s; for |X|=2 this need only hold at s, and for |X|≥3 it is not necessary (all three-letter words may agree at s while a(x)a(y)s≠a(y)a(x)s) (truth).
origin: derived 046.to-list 012.free-monoid
compute: total by N steps.
engines: GAP: Iterated (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: mathlib List.foldl, Fin.foldl (finite X) ; new for the sequence of partial folds of an infinite X
needs: 046.to-list 001.iterate
test: S=ℕ*, a(x)=append x, s=() gives list(X). not: with a(x)(s)=x−s and s=0 the orders (1,2) and (2,1) give equal results (they give 1 and −1).
from: api:001-A60 leaf:001-r60 ; Mathlib.Data.List.Basic

### 046.induced-order
kind: functor
statement: (X,N,e)↦(X,≤_e), x≤_e y iff r(x)≤r(y): a linear order in which every x has finitely many predecessors. It is a bijection between enumerations of X and linear orders on X with that property.
as-functor: a functor from 067-enumerated-monotone-sets to linear orders; not functorial on 046, where maps need not be monotone.
why: finitely many predecessors: the order of ℕ⊔{∞} is a countable well-order that comes from no enumeration (truth).
origin: native
compute: total by comparison of ranks; from an order with this property r(x)=#{y<x}, computable when the predecessors can be listed.
engines: Sage: le (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/totally_ordered_finite_set.py)
formal: lean-categories LeanCategories.Foundation.EnumeratedSetCat.inducedLinearOrder ; mathlib LocallyFiniteOrderBot
needs: 046.rank 009.linear-order
test: in ℤ with 0,−1,1,… one has −1 <_e 1 <_e −2. not: ≤_e on ℤ is the usual order.
from: m:sets:TotallyOrderedFiniteSet m:sets:le api:067-A01 leaf:067-r01 ; LeanCategories.Foundation.EnumeratedMonotone
