# 006-subobjects-sets: Subobjects of sets
objects: an injection i:S→X; X is the ambient set, S the extent. X varies over all sets.
morphisms: (a,b):(i:S→X)→(j:T→Y) with b∘i=j∘a. Since j is injective a is determined by b, and exists iff b(im i)⊆im j. So this is the full subcategory of 041-arrows-sets on injections.
kind: both-none
paired-with: none
equality: four notions: equality of points of X; equality of subsets im i=im i' in one ambient (006.equal-subobjects); isomorphism over id_X, equivalent to the former; isomorphism in the total category, allowing bijections of the ambient sets (042). Decidable for finite X with equality test, or as decided by the presentation (progressions, intervals, congruence sets).
forgets-to: 006.domain, 006.ambient, 006.inclusion-to-arrows
parallel-routes: 006→041→Sets and 006→Sets, for domain and for codomain: `cell 006.arrow-comparisons`; 006.domain and 006.ambient themselves: `two functors 006.domain 006.ambient`, related by the non-invertible transformation 006.inclusion-map

### 006.from-mono
kind: constructor
statement: An injection i:S→X gives the subobject (i). For a predicate p:X→Ω the subset inclusion {x : p(x)}→X is one. Two injections with the same image give isomorphic, not identical, objects over X.
as-functor: object map of the replete full subcategory of 041 on monomorphisms.
why: injective: [2]→[1] is not a subobject (truth).
origin: native
compute: from i and a proof of injectivity; decidable for finite S with an equality test in X.
engines: Sage: ImageSubobject (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/image_set.py) ; CAP: FinSet (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gd) ; Catlab: Subobject (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/Subsets.jl)
formal: mathlib CategoryTheory.MonoOver, Set.inclusion ; lean-categories CasCatalogue.Constructed.SubobjectsSets
needs: 001.map 001.is-injective
test: {0,2}→[3] is a subobject with extent of 2 points. not: every map with finite source is a subobject.
from: api:006-A01 leaf:006-r01 api:006-A05 leaf:006-r05 cat:sets_cat:Sets.Subobjects cat:sets_cat:Sets.Subobjects.ParentMethods con:Subobjects op:sets_cat:Sets.SubcategoryMethods.Subobjects op:sets_cat:Sets.Subquotients.ParentMethods.ambient m:sets:ambient ; Mathlib.CategoryTheory.Subobject.MonoOver

### 006.morphism
kind: constructor
statement: For subobjects i:S→X, j:T→Y and b:X→Y with b(im i)⊆im j the unique morphism (a,b), a=j^{-1}∘b∘i.
as-functor: composition (a',b')∘(a,b)=(a'a,b'b); the map Hom(i,j)→Hom(X,Y), (a,b)↦b, is injective with image {b : b(im i)⊆im j}.
why: b(im i)⊆im j: for i=id_[1], j:∅→[1] no a exists (truth).
origin: native
compute: a by inverting j on its image: table for finite T, search for enumerated T.
engines: CAP: LiftAlongMonomorphism (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/DerivedMethods.gi) ; Catlab: hom (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/Subsets.jl)
formal: mathlib CategoryTheory.MonoOver.homMk, Set.MapsTo.restrict
needs: 006.from-mono
test: b(n)=2n maps ℕ⊂ℤ into 2ℤ⊂ℤ. not: b(n)=n+1 maps 2ℤ into 2ℤ.
from: api:006-A02 leaf:006-r02 ; Mathlib.CategoryTheory.Subobject.MonoOver

### 006.domain
kind: functor
statement: (i:S→X)↦S, (a,b)↦a.
as-functor: 006→Sets; right adjoint of 006.whole; preserves limits.
why: none
origin: native
compute: identity on data; for S={x : p(x)} the points of S are found by search in X.
engines: Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py)
formal: mathlib CategoryTheory.Arrow.leftFunc
needs: 006.from-mono 006.morphism
test: the domain of {0,2}⊂[3] has 2 points. not: domain(S)=ambient(S) for every subobject.
from: api:006-A05 leaf:006-r05 op:sets_cat:Sets.Subquotients.ParentMethods.lift ; Mathlib.CategoryTheory.Comma.Arrow

### 006.ambient
kind: functor
statement: (i:S→X)↦X, (a,b)↦b. It is faithful and a bifibration: the cartesian lift of b at j:T→Y is 006.preimage, the cocartesian lift at i is 006.direct-image; the fibre over X is the preorder of injections into X.
as-functor: 006→Sets; left adjoint of 006.whole, right adjoint of 006.empty.
why: none
origin: native
compute: identity on data.
engines: none
formal: mathlib CategoryTheory.Functor.IsFibered (the class), CategoryTheory.MonoOver.map, CategoryTheory.MonoOver.pullback (the lifts) ; new for the functor on all of 006 and the instance
needs: 006.from-mono 006.morphism
test: ambient({0,2}⊂[3])=[3]. not: ambient is full.
from: api:006-A05 leaf:006-r05 ; Mathlib.CategoryTheory.FiberedCategory.Fibered

### 006.inclusion-map
kind: map
statement: i_S:domain(S)→ambient(S), the injection itself.
as-functor: natural transformation 006.domain⇒006.ambient; naturality is the square b∘i=j∘a.
why: none
origin: native
compute: evaluation of i.
engines: none
formal: mathlib CategoryTheory.Arrow, CategoryTheory.MonoOver.arrow
needs: 006.domain 006.ambient
test: the component at {0,2}⊂[3] sends the second point to 2. not: the components are isomorphisms.
from: api:006-A01 leaf:006-r01 ; Mathlib.CategoryTheory.Subobject.MonoOver

### 006.inclusion-to-arrows
kind: functor
statement: The full inclusion of 006 in 041-arrows-sets. It has a left adjoint f↦(im f→cod f) (006.direct-image of the whole domain).
as-functor: full and faithful; reflector: 001.image, unit the square (X→im f, id).
why: none
origin: native
compute: identity; reflector by 046.image-traversal or listing.
engines: none
formal: mathlib CategoryTheory.MonoOver.forget, CategoryTheory.MonoOver.image
needs: 006.from-mono 041.arrow 001.image
test: the reflection of [2]→[2] constant 0 is {0}⊂[2]. not: the inclusion has a right adjoint sending f to its kernel pair.
from: api:006-A01 leaf:006-r01 api:006-A05 leaf:006-r05 ; Mathlib.CategoryTheory.Subobject.MonoOver

### 006.arrow-comparisons
kind: cell
statement: 041.domain∘006.inclusion-to-arrows=006.domain and 041.codomain∘006.inclusion-to-arrows=006.ambient.
as-functor: natural isomorphisms with identity components, taking 041.arrow-map to 006.inclusion-map.
why: none
origin: derived 006.inclusion-to-arrows 041.domain 041.codomain 006.domain 006.ambient
compute: identity.
engines: none
formal: new (definitional)
needs: 006.inclusion-to-arrows 041.domain 041.codomain
test: at {0,2}⊂[3] both give [3] as codomain. not: domain is isomorphic to ambient.
from: api:006-A05 leaf:006-r05 ; Mathlib.CategoryTheory.Comma.Arrow

### 006.whole
kind: functor
statement: whole:Sets→006, X↦(id_X:X→X), f↦(f,f). It is full and faithful with ambient⊣whole⊣domain.
as-functor: Hom(i:S→X, whole Y)=Hom(X,Y) and Hom(whole X, j:T→Y)=Hom(X,T).
why: none
origin: native
compute: identity.
engines: none
formal: lean-categories LeanCategories.Foundation.wholeSubset
needs: 006.from-mono 006.domain 006.ambient
test: domain(whole(ℤ))=ℤ. not: Hom(whole [2], {0}⊂[2]) has 4 elements (it has 1).
from: api:001-A09 leaf:001-r09 ; LeanCategories.Foundation.Subsets

### 006.empty
kind: functor
statement: empty:Sets→006, X↦(∅→X), f↦(id_∅,f); full and faithful, with empty⊣ambient.
as-functor: Hom(empty X, j:T→Y)=Hom(X,Y).
why: none
origin: native
compute: constant.
engines: none
formal: mathlib CategoryTheory.MonoOver.instBot (the empty subobject in one fibre) ; new for the functor and the adjunction
needs: 006.from-mono 006.ambient 001.initial
test: Hom(empty [2], {0}⊂[2]) has 4 elements. not: empty has a left adjoint.
from: api:006-A04 leaf:006-r04 ; Mathlib.CategoryTheory.Subobject.Lattice

### 006.from-predicate
kind: constructor
statement: Sub(X)≅Hom(X,Ω)≅P(X): p↦{x : p(x)}, i↦(x↦x∈im i); bijection of isomorphism classes over X with predicates.
as-functor: natural isomorphism Sets^op→Sets between Sub (preimage) and Hom(−,Ω).
why: none
origin: native
compute: from any formula p; membership decidable iff p is.
engines: Sage: ConditionSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/condition_set.py) ; SymPy: ConditionSet (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/conditionset.py) ; GAP: Filtered (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd) ; CAP: ClassifyingMorphismOfSubobject (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib Types.subobjectEquivSet (Sub(X)≅P(X); Set X is a structure whose one field is a predicate X→Prop)
needs: 006.from-mono 001.subobject-classifier 001.subset-by-predicate
test: {n∈ℤ : n²=4}={−2,2}. not: different formulas give different subsets.
from: api:006-A07 leaf:006-r07 api:006-A08 leaf:006-r08 m:sets:arguments ; Mathlib.CategoryTheory.Subobject.Classifier.Defs

### 006.mono-over
kind: comparison
statement: MonoOver(X), injections into X with maps over X, is a preorder: at most one map i→j, existing iff im i⊆im j. i↦im i is an equivalence onto the poset P(X), surjective on objects and not injective.
as-functor: equivalence of categories, natural in X for preimage and for direct image; quotient by isomorphism is an isomorphism of posets Sub(X)≅P(X).
why: none
origin: native
compute: i↦im i: membership in im i is a search in S.
engines: none
formal: mathlib CategoryTheory.MonoOver, CategoryTheory.Subobject, Types.subobjectEquivSet
needs: 006.from-mono 006.from-predicate
test: the injections 0↦1 and 5↦1 into ℕ from one-point sets are isomorphic over ℕ. not: they are equal as maps.
from: api:006-A04 leaf:006-r04 ; Mathlib.CategoryTheory.Subobject.Types

### 006.contains
kind: method
statement: For x∈X, S⊆X: x∈S iff x=i(s) for some s, unique if it exists; the lift of x along i.
as-functor: a map X→Ω, natural on Core(006) as 042.contains; a point of Ω for each x.
why: none
origin: native
compute: by the defining predicate, or by search through a listing of S (stops iff x∈S).
engines: Sage: __contains__ (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; SymPy: contains (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py) ; Haskell containers: member (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html) ; GAP: in (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Set.mem_ofPred_eq, CategoryTheory.Subobject.factors_iff
needs: 006.from-predicate
test: 6∈3ℤ. not: 7∈3ℤ.
from: api:006-A03 leaf:006-r03 api:001-A10 leaf:001-r10 m:sets:contains op:sets_cat:Sets.ParentMethods.is_parent_of ; Mathlib.CategoryTheory.Subobject.FactorThru

### 006.equal-subobjects
kind: decision
statement: S=T in P(X) iff ∀x (x∈S⇔x∈T) iff S⊆T and T⊆S iff i,j are isomorphic over X.
as-functor: the diagonal predicate P(X)×P(X)→Ω; preserved by preimage and direct image.
why: none for the statement; undecidable for S,T⊆ℕ given by decidable predicates, since S=∅ is undecidable (computability).
origin: native
compute: finite X, or presentations with normal forms (finite sets, congruence-sets, interval-unions, regular languages).
engines: GAP: IsEqualSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/set.gd) ; SymPy: Set (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py) ; Haskell containers: == (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html)
formal: mathlib CategoryTheory.Subobject.eq_of_comm, Types.subobjectEquivSet
needs: 006.from-predicate 006.mono-over
test: {n : 6 divides n}=2ℤ∩3ℤ. not: 2ℤ=4ℤ.
from: api:006-A03 leaf:006-r03 ; Mathlib.Data.Set.Basic

### 006.inclusion
kind: decision
statement: S⊆T iff ∀x∈S, x∈T; iff the unique map S→T over X exists. Strict inclusion S⊊T: S⊆T and S≠T. It is a partial order on P(X).
as-functor: the hom-sets of the thin category P(X), an object of 008.poset; covariant P:Sets→Posets by direct image, contravariant by preimage.
why: decidability only for the presentations of 006.equal-subobjects (computability).
origin: native
compute: finite S and decidable T: |S| tests.
engines: Sage: issubset issuperset (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; SymPy: is_subset is_proper_subset (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py) ; Haskell containers: isSubsetOf isProperSubsetOf (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html) ; GAP: IsSubset (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Set.Subset, Set.inclusion, CategoryTheory.Subobject.ofLE
needs: 006.from-predicate 008.poset
test: 6ℤ⊊2ℤ. not: S⊆T or T⊆S for all S,T⊆[2].
from: api:006-A04 leaf:006-r04 api:006-A08 leaf:006-r08 m:sets:issubset m:sets:issuperset m:sets:is_subset m:sets:is_superset ; Mathlib.Data.Set.Basic

### 006.selected-inclusions
kind: decision
statement: Let I be a chosen family of injective maps between sets that contains all identities, is closed under composition and has at most one map X→Y for each ordered pair (X,Y). Then X⊆_I Y iff I contains a map X→Y; this is a preorder, and the selected map is the inclusion used by x∈Y and by coercions. A family G of injections generates such an I iff any two composites of maps in G with the same ends are equal and every composite X→X is the identity. For subsets A,B of one set Z with the maps a↦a, A⊆_I B is A⊆B in P(Z). The answer false says only that I has no map X→Y.
as-functor: I is a wide subcategory of the category of sets and injective maps, and it is thin.
why: at most one map X→Y: otherwise "the inclusion" is not determined.
origin: native
compute: search in the generating graph; the coherence of a finite generating graph is equality of finitely many maps
engines: Sage: has_coerce_map_from (https://github.com/sagemath/sage/blob/10.9/src/sage/structure/parent.pyx)
formal: new CategoryTheory.WideSubcategory, Quiver.IsThin
needs: 006.inclusion 006.inclusion-map 001.is-injective
test: for I generated by ℕ→ℤ→ℚ→ℝ→ℂ: ℤ⊆ℚ is true and ℚ⊆ℤ is false. not: ℚ⊆ℤ is false because no injective map ℚ→ℤ exists (both sets are countable).
from: ; lean-categories #262

### 006.meet
kind: universal
statement: ⋂_{j∈J}S_j={x : x∈S_j for all j}, the greatest lower bound; it is the wide pullback of the injections S_j→X; the empty intersection is X.
as-functor: product in the thin category P(X); preserved by all preimages; direct image gives f(S∩T)⊆f(S)∩f(T), equality for all S,T iff f is injective.
why: "iff f is injective": f:[2]→[1], S={0},T={1} (truth).
origin: native
compute: conjunction of predicates; for infinite J a semi-decidable complement at best; empty J needs the ambient set.
engines: Sage: intersection (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; SymPy: Intersection (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py) ; Haskell containers: intersection (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html) ; GAP: Intersection (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd) ; CAP: FiberProduct (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd)
formal: mathlib Set.iInter, Set.inter_comm, CategoryTheory.Subobject.inf
needs: 006.inclusion 001.pullback
test: 4ℤ∩6ℤ=12ℤ. not: f(S∩T)=f(S)∩f(T) for every f.
from: api:006-A08 leaf:006-r08 cap:sets.set-theoretic-boolean-operations m:sets:intersection m:sets:Set_object_intersection m:sets:Set_boolean_operators ; Mathlib.CategoryTheory.Subobject.Lattice

### 006.join
kind: universal
statement: ⋃_{j∈J}S_j={x : x∈S_j for some j}, the least upper bound; it is the image of ∐S_j→X, and for two subsets the pushout of S←S∩T→T. The empty union is ∅.
as-functor: coproduct in P(X); preserved by all direct images and all preimages.
why: none
origin: native
compute: disjunction of predicates; listings: listed-sets.countable-coproduct.
engines: Sage: union Set_object_union (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; SymPy: Union (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py) ; Haskell containers: union unions (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html) ; GAP: Union (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Set.iUnion, CategoryTheory.Subobject.sup, Set.image_iUnion
needs: 006.inclusion 001.coproduct 001.image 001.pushout
test: ⋃_{n≥2} nℤ=ℤ∖{1,−1}. not: S∪T≅S⊔T for overlapping S,T.
from: api:006-A08 leaf:006-r08 m:sets:union m:sets:Set_object_union m:sets:Set_add_sub_operators ; Mathlib.CategoryTheory.Subobject.Lattice

### 006.complement
kind: method
statement: X∖S={x : x∉S}, the unique C with S∩C=∅ and S∪C=X; X∖(X∖S)=S; De Morgan: X∖⋃S_j=⋂(X∖S_j).
as-functor: isomorphism of posets P(X)→P(X)^op, natural for preimages: f^{-1}(Y∖T)=X∖f^{-1}T; not for direct images.
why: classical logic: x∈S or x∉S is decided only for decidable S (computability).
origin: native
compute: negation of a decidable predicate; the complement of a listed set need not be listed.
engines: Sage: complement (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/real_set.py) ; SymPy: Complement complement (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py) ; GAP: Difference (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Set.compl_inter, compl_compl, Set.compl_iUnion, Set.inter_compl_self, Set.union_compl_self
needs: 006.meet 006.join
test: X=[5], S={0,2}: {1,3,4}. not: f(X∖S)=Y∖f(S) for f:[2]→[1], S={0}.
from: api:006-A08 leaf:006-r08 m:sets:complement m:sets:Set_base ; Mathlib.Order.BooleanAlgebra.Set

### 006.difference
kind: method
statement: S∖T={x∈S : x∉T}=S∩(X∖T); S=(S∩T)⊔(S∖T) and (S∖T)∖U=S∖(T∪U).
as-functor: order preserving in S and reversing in T; preserved by preimages.
why: decidable T for a decidable result (computability).
origin: derived 006.meet 006.complement
compute: total on decidable predicates; no ambient set is needed.
engines: Sage: difference Set_object_difference (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; Haskell containers: difference \\ (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html) ; GAP: Difference (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Set.sdiff_eq, Set.sdiff_sdiff
needs: 006.meet 006.complement
test: 2ℤ∖4ℤ={n : n≡2 mod 4}. not: (S∖T)∪T=S for all S,T.
from: m:sets:difference m:sets:Set_object_difference m:sets:Set_object_binary ; Mathlib.Order.BooleanAlgebra.Set

### 006.symmetric-difference
kind: method
statement: S△T=(S∖T)∪(T∖S); (P(X),△) is an abelian group with zero ∅ and S△S=∅, and with ∩ a commutative ring, isomorphic to the ring of functions X→𝔽_2.
as-functor: P:Sets^op→commutative rings by preimage; direct image is not additive.
why: none
origin: derived 006.difference 006.join
compute: exclusive or of decidable predicates.
engines: Sage: symmetric_difference Set_object_symmetric_difference (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; SymPy: SymmetricDifference (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py)
formal: mathlib symmDiff, Set.symmDiff_def, AsBoolRing (the Boolean ring of P(X)) ; new for the isomorphism with the functions X→𝔽_2
needs: 006.difference 006.join
test: {0,1}△{1,2}={0,2}. not: S△S=S.
from: m:sets:symmetric_difference m:sets:Set_object_symmetric_difference ; Mathlib.Order.SymmDiff

### 006.disjoint
kind: decision
statement: S∩T=∅; for a family, pairwise disjoint: S_i∩S_j=∅ for i≠j; then ∐S_j→X is injective with image ⋃S_j. S meets T iff S∩T≠∅.
as-functor: a predicate on P(X)²; preserved by preimages and by direct images of injections, reflected by all direct images.
why: undecidable for decidable infinite subsets (computability): emptiness of S∩T.
origin: derived 006.meet 006.equal-subobjects
compute: finite S or T, or normal-form presentations.
engines: Sage: isdisjoint (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; SymPy: is_disjoint (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py) ; Haskell containers: disjoint (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html)
formal: mathlib Set.disjoint_iff, Set.PairwiseDisjoint
needs: 006.meet 001.coproduct
test: residue classes 0,1 mod 2 are disjoint. not: 4ℤ and 6ℤ+3 have a common element.
from: m:sets:isdisjoint m:sets:is_disjoint m:sets:are_pairwise_disjoint ; Mathlib.Data.Set.Pairwise.Basic

### 006.preimage
kind: functor
statement: For f:X→Y and T⊆Y, f^{-1}T={x : f(x)∈T}, the pullback of T→Y along f; (gf)^{-1}=f^{-1}g^{-1}.
as-functor: Sets^op→complete atomic Boolean algebras, preserving arbitrary ∪, ∩ and complement; the cartesian lifts of 006.ambient.
why: none
origin: native
compute: composition of the predicate with f; elements of f^{-1}T by search in X.
engines: GAP: PreImagesSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd) ; CAP: Preimage (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; CAP: FiberProduct (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd)
formal: mathlib Set.preimage, CategoryTheory.MonoOver.pullback, Set.preimage_iUnion
needs: 006.from-predicate 001.pullback
test: f(n)=n² on ℤ: f^{-1}{1,4}={−2,−1,1,2}. not: f(f^{-1}T)=T for every f.
from: api:006-A06 leaf:006-r06 api:006-A08 leaf:006-r08 ; Mathlib.CategoryTheory.Subobject.Basic

### 006.direct-image
kind: functor
statement: For f:X→Y and S⊆X, f(S)={f(s) : s∈S}, the image of f∘i; (gf)(S)=g(f(S)).
as-functor: covariant P:Sets→Sets, preserving arbitrary unions and ∅; the cocartesian lifts of 006.ambient.
why: none
origin: native
compute: listed from a listing of S; membership decidable for finite S, or finite computable fibres; else semi-decidable.
engines: Sage: ImageSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/image_set.py) ; SymPy: ImageSet (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/fancysets.py) ; GAP: ImagesSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd) ; CAP: ImageObject (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Haskell containers: map (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html)
formal: mathlib Set.image, CategoryTheory.MonoOver.map, Set.image_iUnion
needs: 001.image 006.join
test: n↦n² sends {−1,1,2} to {1,4}. not: |f(S)|=|S| for every f.
from: api:006-A06 leaf:006-r06 api:006-A08 leaf:006-r08 api:001-A67 leaf:001-r67 ; Mathlib.CategoryTheory.Subobject.Basic

### 006.universal-image
kind: functor
statement: ∀_f(S)={y∈Y : f^{-1}(y)⊆S}=Y∖f(X∖S). For f:X→1 it is 1 iff S=X; with f a projection X×Z→X it is the quantifier ∀z.
as-functor: right adjoint of 006.preimage; monotone, functorial in f covariantly, preserves arbitrary intersections.
why: finite fibres, enumerable from y, for decidability; otherwise only the complement is listed (computability).
origin: derived 006.direct-image 006.complement
compute: finite fibres: |f^{-1}(y)| tests.
engines: CAP: as dependent product of monomorphisms (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib Set.kernImage, Set.preimage_kernImage, Set.kernImage_eq_compl
needs: 006.direct-image 006.complement 001.fibre
test: f:ℤ→ℤ, n↦n², S=ℕ: ∀_f(S)={0}∪{non-squares}. not: ∀_f(S)⊆f(S) for every f.
from: api:006-A06 leaf:006-r06 ; Mathlib.Order.SetNotation

### 006.image-adjunctions
kind: theorem
statement: f(S)⊆T iff S⊆f^{-1}T, and f^{-1}T⊆S iff T⊆∀_f(S). Unit S⊆f^{-1}f(S), equality for all S iff f injective; counit f f^{-1}T⊆T, equality for all T iff f surjective.
as-functor: Galois connections f(−)⊣f^{-1}⊣∀_f between P(X) and P(Y).
why: the equality cases need injectivity, surjectivity: f:[2]→[1] and [1]→[2] (truth).
origin: native
compute: a statement; both sides decidable for finite X,Y.
engines: none
formal: mathlib Set.image_preimage, Set.preimage_kernImage, Set.image_subset_iff, CategoryTheory.MonoOver.existsPullbackAdj
needs: 006.preimage 006.direct-image 006.universal-image
test: for n↦n² on ℤ, f^{-1}f({2})={−2,2}. not: f^{-1}f(S)=S for this f.
from: api:006-A06 leaf:006-r06 ; Mathlib.CategoryTheory.Subobject.MonoOver

### 006.frobenius
kind: theorem
statement: f(S∩f^{-1}T)=f(S)∩T for f:X→Y, S⊆X, T⊆Y.
as-functor: isomorphism between two functors P(X)×P(Y)→P(Y).
why: none
origin: native
compute: both sides computable for finite X.
engines: none
formal: mathlib Set.image_inter_preimage
needs: 006.direct-image 006.preimage 006.meet
test: f=n², S={−1,0,1}, T={1}: both sides {1}. not: f(S∩S')=f(S)∩f(S') in general.
from: api:006-A06 leaf:006-r06 ; Mathlib.Data.Set.Image

### 006.beck-chevalley
kind: theorem
statement: For a pullback square p:P→X, q:P→Z, f:X→Y, g:Z→Y: g^{-1}(f(S))=q(p^{-1}(S)) for all S⊆X, and dually g^{-1}∀_f(S)=∀_q p^{-1}(S).
as-functor: invertible mate of the square of preimage functors under 006.image-adjunctions.
why: pullback square: with P=∅, X=Y=Z=[1] the left side is [1], the right ∅ (truth).
origin: native
compute: both sides computable for finite sets.
engines: none
formal: mathlib CategoryTheory.Subobject.map_pullback (the case f and g injective, in any category with pullbacks), CategoryTheory.Limits.Types.exists_of_isPullback (lifting of points of a pullback) ; new for all f and g, and for ∀_f
needs: 006.image-adjunctions 001.pullback
test: fibre products of finite sets satisfy it, e.g. f=g: S↦{z : f(z)∈f(S)}. not: it holds for every commutative square.
from: api:006-A06 leaf:006-r06 ; Mathlib.CategoryTheory.Subobject.MonoOver

### 006.to-boolean-algebras
kind: functor
statement: X↦(P(X),∪,∩,∖,∅,X), f↦f^{-1}, is an equivalence of Sets^op with complete atomic Boolean algebras and maps preserving all joins and meets; the inverse sends B to its set of atoms. For finite X every finite Boolean algebra arises.
as-functor: Sets^op→CABA; composed with the inclusion a functor to 007-boolean-algebras.
why: complete and atomic: the finite and cofinite subsets of ℕ form a Boolean algebra not isomorphic to any P(X) (truth).
origin: native
compute: for finite B: atoms by minimal nonzero elements.
engines: none
formal: mathlib Set.instBooleanAlgebra, CompleteAtomicBooleanAlgebra.toSetOfIsAtom (every complete atomic Boolean algebra is a power set) ; new for the category of these algebras and the equivalence
needs: 006.preimage 006.complement 007.boolean-algebra
test: Hom([3],[2]) corresponds to the 8 Boolean maps P([2])→P([3]). not: X↦P(X) with direct image lands in Boolean algebras.
from: api:001-A64 leaf:001-r64 m:sets:subsets_lattice ; Mathlib.Order.Category.FinBoolAlg

### 006.inclusion-exclusion
kind: theorem
statement: For finite subsets A_1,…,A_k of X: |⋃A_i|=Σ_{∅≠J⊆[k]}(−1)^{|J|+1}|⋂_{j∈J}A_j|.
as-functor: the valuation property |A∪B|+|A∩B|=|A|+|B| of cardinality on finite subsets.
why: finite: for infinite sets the alternating sum is undefined (truth).
origin: derived 005.cardinality 006.meet 006.join
compute: 2^k−1 intersections.
engines: none
formal: mathlib Finset.inclusion_exclusion_card_biUnion
needs: 005.cardinality 006.meet 006.join
test: numbers in {1..30} divisible by 2, 3 or 5: 22. not: |A∪B∪C|=|A|+|B|+|C|−|A∩B∩C| in general.
from: api:001-A64 leaf:001-r64 ; Mathlib.Combinatorics.Enumerative.InclusionExclusion

### 006.limits-and-colimits
kind: universal
statement: The category 006 has all limits and colimits. Limits are computed on domains and ambients separately. The colimit of (S_j→X_j) has ambient colim X_j and extent the image of colim S_j→colim X_j.
as-functor: limits created by 006.inclusion-to-arrows; colimits are reflections of those of 041; ambient preserves both.
why: image needed: the two morphisms (∅→[1])⇉([2]→[2]) picking the points 0 and 1 have coequalizer [2]→[1] in 041, not injective, and [1]→[1] in 006 (truth).
origin: native
compute: as 001.limit and 001.colimit together with 001.image.
engines: none
formal: mathlib CategoryTheory.Arrow.hasLimits, CategoryTheory.Arrow.hasColimits (the arrow category) ; new for the reflection of arrows of sets onto injections and for the resulting limits and colimits of 006
needs: 006.inclusion-to-arrows 041.limits-and-colimits 001.image
test: ({0}⊂[2])×({1}⊂[3])=({(0,1)}⊂[2]×[3]). not: domain preserves all colimits.
from: api:006-A05 leaf:006-r05 ; Mathlib.CategoryTheory.Adjunction.Reflective

### 006.generated-cover
kind: constructor
statement: A family of subsets S_j⊆X covers X if ⋃S_j=X; it is a partition if moreover the S_j are nonempty and pairwise disjoint, and then X≅∐S_j.
as-functor: covers are jointly surjective families; stable under preimage and composition.
why: none
origin: native
compute: decidable for finite X; undecidable for decidable infinite families.
engines: GAP: PartitionsSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; SymPy: Partition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/combinatorics/partitions.py)
formal: mathlib Set.iUnion_eq_univ_iff (covers), Setoid.IsPartition (partitions as sets of subsets), IndexedPartition (chosen data), Set.sigmaEquiv (∐S_j≅X)
needs: 006.join 006.disjoint
test: residue classes mod 3 partition ℤ. not: {2ℤ,3ℤ} covers ℤ.
from: api:043-A04 leaf:043-r04 ; Mathlib.Data.Setoid.Partition
