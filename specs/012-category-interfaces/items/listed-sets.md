# listed-sets: Listed sets
objects: a pair (X, ℓ) with X a set and ℓ:ℕ→1⊔X a map such that every x∈X is a value ℓ(n); values in 1 mean "no output at step n". Repeats and gaps are allowed. This is the notion of a set presented by a (semi-decidable) search procedure.
morphisms: all functions X→Y.
kind: chosen
paired-with: 045-countable-sets, by listed-sets.forget-to-countable; compare 046-enumerated-sets (no repeats, no gaps, |X| given), by listed-sets.from-enumeration and listed-sets.deduplicate
equality: elements: semi-decidable at best; a listing gives no equality test. Objects are isomorphic iff cardinals agree, which is not decidable from listings.
forgets-to: listed-sets.forget-to-sets, listed-sets.forget-to-countable
parallel-routes: listed-sets→Sets directly and through 045: `cell listed-sets.forget-triangle`; 046→listed-sets→045 and 046.forget-to-countable: `cell listed-sets.enumeration-route`

### listed-sets.listing
kind: constructor
statement: From ℓ:ℕ→1⊔X with X⊆im ℓ the object (X,ℓ). For X≠∅ it is equivalent to give a surjection ℕ→X; for X=∅ only the constant ℓ=∗ exists.
as-functor: fibre of the forgetful functor over X: the set of such ℓ, nonempty iff X is countable.
why: 1⊔X instead of X: ∅ has no map ℕ→∅ but must be an object (truth); a program that searches does not know whether X=∅ (computability).
origin: native
compute: any program producing values with delays.
engines: Sage: RecursivelyEnumeratedSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/recursively_enumerated_set.pyx) ; Sage: EnumeratedSetFromIterator (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set_from_iterator.py) ; Haskell logict: Logic (https://hackage.haskell.org/package/logict-0.8.1.0/docs/Control-Monad-Logic.html)
formal: mathlib Encodable (decode : ℕ → Option X is a listing, together with a chosen position of each element), countable_iff_exists_surjective ; new for a listing without a chosen section
needs: 001.map 001.coproduct
test: ℓ(n)=n mod 3 lists [3] with repeats. not: every (X,ℓ) determines |X| by a computation.
from: m:sets:EnumeratedSetFromIterator m:sets:RecursivelyEnumeratedSet ; survey 1.2

### listed-sets.forget-to-sets
kind: functor
statement: (X,ℓ)↦X, f↦f; full and faithful with essential image the countable sets.
as-functor: functor on all functions.
why: countable describes the image: a listing gives a surjection from a subset of ℕ.
origin: native
compute: identity.
engines: none
formal: lean-categories LeanCategories.Foundation.EnumeratedSetCat.forget (for sets with a chosen Encodable structure) ; new for listed sets
needs: listed-sets.listing
test: the two listings 0,1,0,1,… and 1,0,1,0,… of [2] have the same image. not: P(ℕ) has a listing.
from: none ; survey 1.2

### listed-sets.forget-to-countable
kind: functor
statement: (X,ℓ)↦X∈CountableSets; full, faithful, surjective on objects, hence an equivalence when a listing is chosen for each countable set.
as-functor: identity on functions.
why: choice for the quasi-inverse (choice).
origin: native
compute: identity.
engines: none
formal: lean-categories LeanCategories.Foundation.enumeratedToCountable (for sets with a chosen Encodable structure) ; mathlib Set.Countable.exists_eq_range, countable_iff_exists_surjective (each countable set has a listing) ; new for listed sets
needs: listed-sets.listing 045.countable
test: ℚ lifts. not: the functor is injective on objects.
from: none ; survey 1.2

### listed-sets.forget-triangle
kind: cell
statement: (listed→CountableSets→Sets)=(listed→Sets).
as-functor: natural isomorphism with identity components.
why: none
origin: derived listed-sets.forget-to-countable 045.forget-to-sets
compute: identity.
engines: none
formal: new (definitional)
needs: listed-sets.forget-to-sets listed-sets.forget-to-countable
test: component at (ℕ,ℓ) is id_ℕ. not: the components depend on ℓ.
from: none ; survey 1.2

### listed-sets.from-enumeration
kind: functor
statement: (X,N,e)↦(X,ℓ_e) with ℓ_e(n)=e(n) for n<N and ∗ for n≥N; f↦f. Full and faithful, an equivalence of categories.
as-functor: functor EnumSets→listed-sets over CountableSets.
why: none
origin: native
compute: total, since n<N is decidable.
engines: none
formal: mathlib Encodable.decode₂
needs: 046.enumeration listed-sets.listing
test: [2] becomes 0,1,∗,∗,…. not: every listing is of the form ℓ_e.
from: none ; survey 1.2

### listed-sets.enumeration-route
kind: cell
statement: listed-sets.forget-to-countable∘listed-sets.from-enumeration=046.forget-to-countable.
as-functor: identity components.
why: the word countable names the target category; no hypothesis is added.
origin: derived listed-sets.from-enumeration listed-sets.forget-to-countable 046.forget-to-countable
compute: identity.
engines: none
formal: new (definitional)
needs: listed-sets.from-enumeration listed-sets.forget-to-countable 046.forget-to-countable
test: both send (ℤ,∞,e) to ℤ. not: the two composites differ on finite sets.
from: none ; survey 1.2

### listed-sets.deduplicate
kind: functor
statement: D(X,ℓ)=(X,|X|,e) with e listing X in the order of first occurrence in ℓ; f↦f. D∘from-enumeration=id, and from-enumeration∘D≅id by identities on X.
as-functor: functor listed-sets→EnumSets, quasi-inverse to listed-sets.from-enumeration.
why: equality test on X: without it "first occurrence" cannot be recognised, as for words modulo an undecidable congruence (computability). |X| is not computable from ℓ: a listing that outputs a point when a machine halts has |X|∈{0,1} (computability).
origin: native
compute: with an equality test e(n) by search, stopping iff n<|X|; rank always; |X| never uniformly.
engines: Sage: EnumeratedSetFromIterator (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set_from_iterator.py) ; Haskell universe: universe without repeats is a law, not checked (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html)
formal: mathlib Nat.nth, Denumerable.ofEncodableOfInfinite (ingredients: re-indexing by the n-th occupied position, X infinite) ; new for the functor and the finite case
needs: listed-sets.from-enumeration 046.from-encoding
test: ℓ=2,∗,2,0,… (then constant 0) on {0,2} gives e=(2,0). not: D is computable for groups given by generators and relations.
from: none ; survey 1.2

### listed-sets.semi-decide-member
kind: decision
statement: For a listed subset (A,ℓ) of a set X with equality test, the search "n with ℓ(n)=x" stops iff x∈A. A subset A of an enumerated X is decidable iff A and X∖A are both listed (Post).
as-functor: A↦χ_A is defined on all subsets; the computable part is the map X→{true, no answer}.
why: listed complement: K={n : program n halts on n} is listed and not decidable (computability). Equality test on X (computability).
origin: native
compute: search; decision by running both listings of A and X∖A in parallel.
engines: Haskell logict: observe (https://hackage.haskell.org/package/logict-0.8.1.0/docs/Control-Monad-Logic.html) ; Sage: __contains__ (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/recursively_enumerated_set.pyx)
formal: mathlib REPred, ComputablePred ; new for listed subsets
needs: listed-sets.listing 001.equal-elements
test: for A={squares}, both A and its complement in ℕ are listed, and 10∉A is found. not: every listed subset of ℕ is decidable.
from: none ; Mathlib.Computability.Halting

### listed-sets.image
kind: constructor
statement: For (X,ℓ) and f:X→Y, im f listed by n↦f(ℓ(n)); for an equivalence relation ~, X/~ listed by [ℓ(n)].
as-functor: covariant: f restricts to a map X→im f in listed-sets; no equality test in Y is used.
why: none
origin: native
compute: total from f and ℓ.
engines: Sage: ImageSubobject (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/image_set.py) ; GAP: List (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: mathlib Set.range, Set.Countable.image (existence of a listing) ; new for the listing
needs: listed-sets.listing 001.image 001.quotient
test: the image of n↦n² mod 5 is listed 0,1,4,4,1,0,…. not: from the listing of im f one can decide y∈im f for every computable f:ℕ→ℕ.
from: none ; Sage sets/image_set.py, survey 1.2

### listed-sets.quotient
kind: constructor
statement: For a listed X and any relation R⊆X×X listed as a set of pairs, the coequalizer X/⟨R⟩ is listed by the classes of ℓ(n), and equality of classes is itself listed: the pairs (x,y) with x~y are produced by searching finite zigzags.
as-functor: value of 001.coequalizer on listed relations.
why: no decidability of R or ~ is used; equality of classes is only semi-decidable, e.g. the word problem of groups (computability).
origin: derived listed-sets.image 073.generated-equivalence
compute: listing total; equality of two classes: search stopping iff they are equal.
engines: GAP: EquivalenceRelationByPairs finite sets (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd)
formal: mathlib Relation.EqvGen, Quot
needs: listed-sets.image 001.coequalizer 073.generated-equivalence
test: words in a,a⁻¹ modulo aa⁻¹=1: aa⁻¹a~a is found. not: inequality of classes is found by some terminating search for every listed R.
from: api:001-A64 leaf:001-r64 ; survey 1.13

### listed-sets.product
kind: constructor
statement: For listed X_1,…,X_k the product is listed by n↦(ℓ_1(n_1),…,ℓ_k(n_k)) for the n-th vector of ℕ^k (diagonal order), with output ∗ if some coordinate is ∗.
as-functor: lifts 001.product; a functor for all functions.
why: finitely many factors: ∏_ℕ[2] is uncountable (truth).
origin: derived 046.product-traversal 001.product
compute: total.
engines: Haskell logict: >>- (https://hackage.haskell.org/package/logict-0.8.1.0/docs/Control-Monad-Logic.html) ; Haskell universe: +*+ (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html)
formal: mathlib Nat.pairEquiv
needs: listed-sets.listing 046.product-traversal
test: [2]×∅ is listed by ∗,∗,…. not: the product of two listings by n↦(ℓ_1(n),ℓ_2(n)) lists X_1×X_2.
from: none ; survey 1.2

### listed-sets.countable-coproduct
kind: constructor
statement: For a listed I and a family of listings (X_i,ℓ_i) given uniformly in i, ∐X_i is listed by running step b of ℓ_{ℓ_I(a)} at stage (a,b) of the diagonal of ℕ². The union ⋃X_i of listed subsets of one set is its image.
as-functor: lifts 001.coproduct over listed index sets.
why: uniform family: listings chosen separately need countable choice (choice); I listed: ∐_ℝ1 is uncountable (truth).
origin: native
compute: total from the uniform program.
engines: Haskell universe: diagonal (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html) ; Haskell logict: interleave (https://hackage.haskell.org/package/logict-0.8.1.0/docs/Control-Monad-Logic.html)
formal: mathlib Sigma.encodable (the coproduct with a chosen encoding), Set.countable_iUnion (the union, existence only), Nat.unpair
needs: listed-sets.listing listed-sets.image
test: ⋃_i{multiples of i} is ℕ. not: listing X_0 completely and then X_1 lists X_0⊔X_1 for infinite X_0.
from: none ; survey 1.2

### listed-sets.pullback
kind: constructor
statement: For listed X,Y and f:X→B,g:Y→B, with equality in B semi-decidable, X×_B Y is listed by testing the pairs of X×Y in parallel and emitting a pair when f(x)=g(y) is confirmed. Special cases: fibres, equalizers, intersections, solution sets of equations.
as-functor: lifts 001.pullback; with 001.product and 001.equalizer this gives all finite limits.
why: semi-decidable equality in B: with B=[2]^ℕ (0-1 sequences given by programs) f(x)=g(y) is not confirmed by any search (computability).
origin: native
compute: total as a listing; emptiness and |X×_B Y| are not computable (Hilbert's tenth problem for X=ℕ^k, B=ℤ).
engines: Haskell logict: >>- interleave (https://hackage.haskell.org/package/logict-0.8.1.0/docs/Control-Monad-Logic.html) ; Sage: ConditionSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/condition_set.py)
formal: mathlib CategoryTheory.Limits.Types.pullbackLimitCone (the pullback of sets), Subtype.encodable (a listing of a subset with a decidable predicate) ; new for semi-decidable equality
needs: listed-sets.product 001.pullback
test: {(x,y,z)∈ℕ_{>0}³ : x²+y²=z²} is listed and (3,4,5) appears. not: a listing of a pullback shows that it is empty when it is.
from: api:001-A64 leaf:001-r64 ; survey 1.2

### listed-sets.generated-subset
kind: constructor
statement: For a set U, listed seeds S⊆U and listed operations s_i:U→U, the smallest subset containing S and closed under all s_i is listed by breadth-first search over words of operations. If S and the family (s_i) are finite, U is graded in ℕ with finite grades and each s_i raises the grade, it is a decidable subset.
as-functor: value of 001.generated-subset; functorial for maps commuting with the operations.
why: grading and finiteness for decidability: whether 0 is a product of matrices from a finite subset of M_3(ℤ) is undecidable (computability).
origin: derived listed-sets.countable-coproduct listed-sets.image 001.generated-subset
compute: total listing; membership is a search that stops iff the element belongs.
engines: Sage: RecursivelyEnumeratedSet breadth_first_search_iterator elements_of_depth_iterator graded_component (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/recursively_enumerated_set.pyx)
formal: mathlib Set.iUnion, Relation.ReflTransGen
needs: listed-sets.countable-coproduct listed-sets.image 001.generated-subset
test: seeds {1}, operations n↦2n, n↦3n: 1,2,3,4,6,9,8,…. not: one program decides for all finite A⊂M_3(ℤ) whether 0 is a product of elements of A.
from: m:sets:RecursivelyEnumeratedSet_generic m:sets:RecursivelyEnumeratedSet_graded m:sets:RecursivelyEnumeratedSet_symmetric m:sets:RecursivelyEnumeratedSet_forest m:sets:breadth_first_search_iterator m:sets:depth_first_search_iterator m:sets:elements_of_depth_iterator m:sets:graded_component m:sets:graded_component_iterator m:sets:naive_search_iterator m:sets:seeds ; survey 1.2
