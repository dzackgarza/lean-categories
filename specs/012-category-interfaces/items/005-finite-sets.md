# 005-finite-sets: Finite sets
objects: a set X for which some bijection [n]→X, n∈ℕ, exists. Neither n nor the bijection is chosen; n is determined by X.
morphisms: all functions; a full subcategory of Sets.
kind: existence
paired-with: 046-enumerated-sets restricted to |X|<∞ (chosen bijection), by 005.from-enumerated; its essentially inverse choice is a restriction of 045.choose-enumeration
equality: elements: finiteness gives no equality test by itself (a quotient of [2] by an undecided proposition is finite). With equality tests, equality of maps, of subsets and isomorphism of objects are decidable.
forgets-to: 005.forget-to-sets, 005.to-countable
parallel-routes: 005→045→Sets and 005→Sets: `cell 005.countable-triangle`; finite enumerated→005→045 and finite enumerated→046→045: `cell 005.enumerated-square`

### 005.is-finite
kind: decision
statement: X is finite iff X≅[n] for some n; iff every injection X→X is surjective (Dedekind).
as-functor: an isomorphism-invariant property, inherited by subsets, quotients and finite products and coproducts.
why: "Dedekind-finite implies finite" uses countable choice (choice).
origin: native
compute: not computable from a membership program; computable from a presentation closed under the constructions of 005.finite-limits, 005.finite-colimits, 005.function-sets; n≤b from a bound b and a decidable predicate.
engines: Sage: is_finite (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; GAP: IsFinite (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Finite, Set.Finite, Finite.injective_iff_surjective
needs: 001.map 002.iso
test: {n∈ℤ : n²≤10} is finite with 7 elements. not: {n∈ℤ : n²≥10} is finite.
from: api:005-A03 leaf:005-r03 api:005-A10 leaf:005-r10 api:005-A11 leaf:005-r11 m:sets:is_finite m:sets:has_finite_length op:finite_sets:FiniteSets.ParentMethods.is_finite cat:finite_sets:FiniteSets cat:finite_sets:FiniteSets.ParentMethods op:sets_cat:Sets.SubcategoryMethods.Finite ; Mathlib.Data.Finite.Defs

### 005.forget-to-sets
kind: functor
statement: FiniteSets→Sets, inclusion of a full subcategory; preserves and reflects finite limits and finite colimits, exponentials and the subobject classifier.
as-functor: full and faithful, identity on maps.
why: finite limits and colimits only: the product and coproduct of ℕ copies of [2] in Sets are infinite.
origin: native
compute: identity.
engines: none
formal: mathlib FintypeCat.incl ; lean-categories LeanCategories.Foundation.Mathlib.FiniteSets
needs: 005.is-finite
test: the image of [3] is [3]. not: the inclusion preserves the coproduct of ℕ copies of [1] (it does not exist in FiniteSets).
from: api:005-A09 leaf:005-r09 ; Mathlib.CategoryTheory.FintypeCat

### 005.to-countable
kind: functor
statement: FiniteSets→CountableSets, identity on sets and maps; full and faithful.
as-functor: functor on all maps.
why: none
origin: native
compute: identity.
engines: none
formal: lean-categories CasCatalogue.FunctorId.finiteToCountable
needs: 005.is-finite 045.countable
test: [5] is countable. not: every countable set is in the essential image.
from: api:005-A08 leaf:005-r08 api:045-A02 leaf:045-r02 ; LeanCategories.Foundation.Sets

### 005.countable-triangle
kind: cell
statement: 045.forget-to-sets∘005.to-countable=005.forget-to-sets.
as-functor: identity components.
why: the word countable names the middle category; no hypothesis is added.
origin: derived 005.to-countable 045.forget-to-sets 005.forget-to-sets
compute: identity.
engines: none
formal: new (definitional)
needs: 005.forget-to-sets 005.to-countable 045.forget-to-sets
test: component at [2] is id. not: the routes give different sets.
from: api:005-A08 leaf:005-r08 ; survey 1.2

### 005.from-enumerated
kind: functor
statement: The full subcategory EnumSets_{<∞} of 046 on objects with |X|<∞ maps to FiniteSets by (X,N,e)↦X; an equivalence of categories.
as-functor: identity on functions; quasi-inverse by choice of a bijection [n]→X for each X.
why: |X|<∞ (truth). Quasi-inverse: choice of enumerations (choice).
origin: native
compute: identity; a finite X with equality test and some finite listing yields an enumeration by removing repeats.
engines: none
formal: mathlib Fintype.truncEquivFin, Fintype.equivFin (the enumerations) ; new for the functor and the equivalence
needs: 046.enumeration 046.forget-to-countable 005.is-finite
test: ((a,b),2) and ((b,a),2) both map to {a,b}. not: the functor is injective on objects.
from: api:005-A05 leaf:005-r05 op:finite_enumerated_sets:FiniteEnumeratedSets.CartesianProducts.extra_super_categories ; Mathlib.Data.Fintype.EquivFin

### 005.enumerated-square
kind: cell
statement: The composites EnumSets_{<∞}→FiniteSets→CountableSets and EnumSets_{<∞}→EnumSets→CountableSets are equal.
as-functor: identity components.
why: none
origin: derived 005.from-enumerated 005.to-countable 046.forget-to-countable
compute: identity.
engines: none
formal: new (definitional)
needs: 005.from-enumerated 005.to-countable 046.forget-to-countable
test: both send ((a,b),2) to {a,b}. not: the square commutes only up to a choice of enumeration.
from: api:005-A08 leaf:005-r08 ; survey 1.2

### 005.cardinality
kind: functor
statement: |−|:Core(FiniteSets)→Disc(ℕ), |X|=n iff X≅[n]. For the maps of FiniteSets: an injection X→Y gives |X|≤|Y|, a surjection X→Y gives |X|≥|Y|, and |X|=|Y| iff X≅Y.
as-functor: functor on bijections only; it is the restriction of 002.cardinality to finite sets, followed by 003.to-natural; as a functor to the order (ℕ,≤) it is defined on injections.
why: finite: |ℕ|∉ℕ (truth).
origin: native
compute: count a duplicate-free listing; from constructors: |X⊔Y|=|X|+|Y|, |X×Y|=|X||Y|, |Y^X|=|Y|^{|X|}, |P(X)|=2^{|X|}, |A∪B|=|A|+|B|−|A∩B|.
engines: CAP: Length (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; GAP: Size (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd) ; Sage: cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_enumerated_set.py) ; SymPy: FiniteSet (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py)
formal: mathlib Fintype.card, Finset.card, Nat.card, Fintype.card_eq
needs: 005.is-finite 002.cardinality 003.to-natural
test: |P([3])×[2]|=16. not: |A∪B|=|A|+|B| for A=B=[1].
from: api:001-A10 leaf:001-r10 api:002-A09 leaf:002-r09 cat:sets_cat:Sets.Infinite.ParentMethods ; Mathlib.Data.Fintype.Card

### 005.uniform-element
kind: map
statement: Let X be a finite nonempty set with a chosen bijection [n]→X, i↦x_i, and b the least integer with 2^b≥n. The map u from sequences of bits to X reads blocks of b bits as numbers and returns x_i for the first block with value i<n. Its distribution is uniform: among the 2^(jb) strings of j blocks each x in X is returned by the same number of strings, and exactly (2^b−n)^j strings return nothing. Since 2^b<2n for n≥2, the part without result is less than 2^(−j), and with fair independent bits u returns each x with probability 1/n and stops with probability 1. A bijection X→Y carries u to the map for Y with the same distribution; for X×Y two calls on successive bits give the uniform distribution. For a finite module the map is applied to its underlying set, and for R^m with R finite to each coordinate.
as-functor: On finite sets with a bijection [n]→X; the distribution is natural for all bijections of X, the map u only for those that respect the bijection from [n].
why: finite and nonempty (truth): there is no uniform distribution on a countably infinite set, and no element of ∅. A bijection instead of a list with repetitions: repeated values would have a larger probability.
origin: native
compute: at most 2b bits on average; the source of bits is an argument, so the result is a function of the input.
engines: Sage: random_element of finite enumerated sets (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/finite_enumerated_sets.py) ; GAP: Random (https://docs.gap-system.org/doc/ref/chap30.html)
formal: mathlib MeasureTheory.Measure.uniformOfFinset (the distribution; the map from bits is new)
needs: 005.is-finite 005.cardinality 005.from-enumerated
test: n=3, b=2: the blocks 00,01,10 return x_0,x_1,x_2, and 11 asks for the next block. not: reading 2 bits and returning x_(i mod 3) is uniform (x_0 has probability 1/2).
from: op:enumerated_sets:EnumeratedSets.ParentMethods.random_element op:sets_cat:Sets.CartesianProducts.ParentMethods.random_element m:sets:random_element m:based:random_element m:based:random_vector ; standard theory

### 005.finite-limits
kind: universal
statement: The limit in Sets of a finite diagram of finite sets is finite; FiniteSets has all finite limits (terminal [1], products, equalizers, pullbacks), created by the inclusion into Sets.
as-functor: 001.limit restricted; the mediators are the maps of Sets.
why: finite shape: ∏_ℕ[2] is infinite and no finite set P has Hom(1,P)≅[2]^ℕ (truth).
origin: native
compute: total: filter tuples; equality tests needed at the targets of the diagram's arrows.
engines: CAP: DirectProduct Equalizer (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; CAP: FinSet (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/SkeletalFinSets.gd) ; Catlab: limit (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Limits.jl) ; GAP: Cartesian (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: mathlib CategoryTheory.Limits.FintypeCat.hasFiniteLimits, CategoryTheory.Limits.FintypeCat.inclusionCreatesFiniteLimits
needs: 005.is-finite 001.limit
test: the pullback of [6]→ℤ/2←[6] by residues has 18 points. not: |X×_Z Y|=|X||Y|/|Z| in general.
from: api:005-A04 leaf:005-r04 api:005-A06 leaf:005-r06 api:005-A07 leaf:005-r07 api:005-A02 leaf:005-r02 ; Mathlib.CategoryTheory.Limits.FintypeCat

### 005.finite-colimits
kind: universal
statement: The colimit in Sets of a finite diagram of finite sets is finite; FiniteSets has initial object ∅, finite coproducts, coequalizers, pushouts, created by the inclusion.
as-functor: 001.colimit restricted.
why: finite shape: ∐_ℕ[1] is infinite (truth).
origin: native
compute: total: union-find on the disjoint union, near-linear in the size of the diagram.
engines: CAP: Coproduct Coequalizer (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Catlab: colimit (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Colimits.jl)
formal: mathlib CategoryTheory.Limits.FintypeCat.hasFiniteColimits, CategoryTheory.Limits.FintypeCat.inclusionCreatesFiniteColimits
needs: 005.is-finite 001.colimit 073.generated-equivalence
test: the pushout of [2]←[1]→[3] has 4 points. not: the pushout of [1]←[2]→[1] has 2 points.
from: api:005-A04 leaf:005-r04 api:005-A06 leaf:005-r06 ; Mathlib.CategoryTheory.Limits.FintypeCat

### 005.function-sets
kind: constructor
statement: For finite X,Y the sets Y^X, P(X) and the hom-sets are finite: |Y^X|=|Y|^{|X|}, |P(X)|=2^{|X|}. FiniteSets is cartesian closed with subobject classifier [2], hence an elementary topos.
as-functor: restriction of 001.hom-set and 001.powerset.
why: X finite: [2]^ℕ is infinite; Y finite: ℕ^[1] is infinite (truth).
origin: native
compute: enumeration by 046.function-traversal and 046.finite-subsets-traversal; size exponential.
engines: CAP: ExponentialOnObjects SubobjectClassifier (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Sage: FiniteSetMaps (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_maps.py)
formal: mathlib Fintype.card_fun, Fintype.card_set, Pi.instFintype (finiteness and counts) ; new for the cartesian closed structure and the classifier [2] on FintypeCat
needs: 005.is-finite 001.hom-set 001.powerset 001.subobject-classifier
test: |[2]^[10]|=1024. not: |[10]^[2]|=1024.
from: api:005-A05 leaf:005-r05 cap:sets.finite-function-spaces ; Mathlib.Data.Fintype.Pi

### 005.finite-map
kind: constructor
statement: For finite X, a list L∈(X×Y)* in which every x∈X is the first coordinate of exactly one entry defines f:X→Y with f(x)=y iff (x,y)∈L. Two maps X→Y are equal iff they agree at the points of X.
as-functor: the bijection of 001.map between maps and graphs, restricted to finite graphs.
why: X finite: for X=ℕ no finite list is total (truth).
origin: derived 001.map 001.equal-maps
compute: total with an equality test on X; equality of maps needs one on Y.
engines: CAP: MapOfFinSets (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gd) ; CAP: FinSet (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/SkeletalFinSets.gd) ; Sage: FiniteSetMaps_Set (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_maps.py)
formal: lean-categories LeanCategories.Foundation.Mathlib.FiniteSets ; mathlib Fintype.decidablePiFintype
needs: 001.map 001.equal-maps
test: L=((1,2),(2,2)) is the constant map 2 on {1,2}. not: L=((1,2),(1,3)) defines a map on {1}.
from: api:005-A02 leaf:005-r02 m:sets:FiniteSetMaps m:sets:FiniteSetMaps_MN m:sets:FiniteSetMaps_Set ; Mathlib.Data.Fintype.Pi

### 005.pigeonhole
kind: theorem
statement: For finite X,Y with |X|=|Y| and f:X→Y: injective iff surjective iff bijective. If |X|>k|Y| some fibre has more than k points. An infinite X and finite Y: some fibre is infinite.
as-functor: every monomorphism and every epimorphism X→X in FiniteSets is an isomorphism.
why: finite: n↦n+1 on ℕ is injective and not surjective (truth).
origin: native
compute: a fibre with maximal size by counting.
engines: none
formal: mathlib Finite.injective_iff_surjective, Finite.exists_ne_map_eq_of_infinite, Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to
needs: 005.cardinality 001.fibre
test: among 13 integers two are congruent mod 12. not: every surjection ℕ→ℕ is injective.
from: api:005-A03 leaf:005-r03 ; Mathlib.Combinatorics.Pigeonhole

### 005.count-by-fibres
kind: theorem
statement: For finite X and f:X→Y, |X|=Σ_{y∈Y}|f^{-1}(y)| (finitely many nonzero terms); if all fibres over a finite Y have k points, |X|=k|Y|. For a finite group acting on X: |X|=Σ of orbit sizes.
as-functor: 005.cardinality applied to X≅∐_y f^{-1}(y).
why: X finite: for X=ℕ,Y=1 the sum is not in ℕ (truth).
origin: derived 005.cardinality 001.fibre 001.coproduct
compute: total.
engines: none
formal: mathlib Finset.card_eq_sum_card_fiberwise, Fintype.card_sigma
needs: 005.cardinality 001.fibre
test: P([4])→[5] by size: 16=1+4+6+4+1. not: all fibres of this map have equal size.
from: api:001-A49 leaf:001-r49 ; Mathlib.Algebra.BigOperators.Group.Finset

### 005.skeleton
kind: comparison
statement: The full subcategory on the sets [n], n∈ℕ, is a skeleton of FiniteSets; Hom([m],[n])=words of length m in [n]. The inclusion is an equivalence, its inverse needs an enumeration of each X.
as-functor: functor from the skeleton, strictly compatible with ordinal sum [m]⊔[n]=[m+n] and lexicographic product [m]×[n]=[mn].
why: inverse equivalence: choice of a bijection for each X (choice).
origin: native
compute: total on the skeleton.
engines: CAP: FinSet (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/SkeletalFinSets.gd) ; Catlab: SkelFinSet (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/SkelFinSetCat.jl)
formal: mathlib FintypeCat.Skeleton, FintypeCat.Skeleton.equivalence, FintypeCat.isSkeleton
needs: 005.from-enumerated
test: [2] and [3] are not isomorphic in the skeleton. not: X↦[|X|] on objects extends to an equivalence without choices.
from: api:005-A01 leaf:005-r01 cap:sets.finite-enumeration ; Mathlib.CategoryTheory.FintypeCat

### 005.finitary-extension
kind: theorem
statement: X is finite iff Hom(X,−):Sets→Sets preserves filtered colimits. Every set is the directed union of its finite subsets, Sets=Ind(FiniteSets), and restriction along i:FiniteSets→Sets is an equivalence from functors Sets→Sets preserving filtered colimits onto functors FiniteSets→Sets, with inverse Lan_i.
as-functor: Lan_i:Fun(FiniteSets,D)→Fun(Sets,D) for D with filtered colimits; (Lan_iF)(X)=colim of F(A) over the directed poset of finite A⊆X.
why: filtered-colimit preservation: P (direct image) agrees with Lan_i(P|)=P_fin only on finite sets (truth).
origin: native
compute: an algorithm for F on finite sets computes Lan_iF at X from a point of F(A), A⊆X finite: elements are pairs (A,a), equal iff their images agree in F(B) for some finite B⊇A∪A'; B=A∪A' suffices if F preserves injections.
engines: none
formal: mathlib CategoryTheory.IsFinitelyPresentable, CategoryTheory.Functor.leftKanExtension, FintypeCat.incl (the notions) ; new for the statement that restriction and Lan along FintypeCat.incl are inverse equivalences
needs: 005.forget-to-sets 001.filtered-colimit diagrams-sets.left-kan-extension
test: P_fin, X*, free commutative monoids on X, X×A are extensions of their finite restrictions. not: X↦X^ℕ is the left Kan extension of its restriction.
from: api:005-A06 leaf:005-r06 ; Mathlib.CategoryTheory.Presentable.Finite

### 005.extremum-by
kind: method
statement: For finite nonempty X and f:X→L into a linear order, min f(X), max f(X) and the nonempty subsets argmin, argmax⊆X.
as-functor: argmin is natural for bijections of X and strictly monotone maps of L.
why: finite: f(n)=1/(n+1) on ℕ has no minimum; nonempty: ∅ (truth). Linear order: two incomparable values have no minimum (truth).
origin: native
compute: |X|−1 comparisons in L; one element of argmin is chosen only with an enumeration of X.
engines: GAP: MinimumList MaximumList PositionMaximum (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: mathlib Finset.exists_min_image, Finset.exists_max_image (the extremum is attained), Finset.inf', Finset.sup' (the values), Function.argmin, Function.argmax (one chosen point) ; new for the subsets argmin and argmax
needs: 005.is-finite 009.linear-order
test: f(n)=(n−3)² on [7] has argmin {3}. not: argmax has exactly one element for every f.
from: api:001-A64 leaf:001-r64 ; Mathlib.Data.Finset.Max
