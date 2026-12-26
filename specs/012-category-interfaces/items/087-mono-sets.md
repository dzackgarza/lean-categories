# 087-mono-sets: Sets with injections
objects: sets.
morphisms: injections X→Y; injectivity is a property of the map.
kind: both-none
paired-with: 004-cardinalities (existence of an injection instead of a chosen one), by 087.cardinality
equality: as in Sets; isomorphic iff injections exist in both directions (001.schroeder-bernstein).
forgets-to: 087.to-sets, 087.cardinality, 087.partial-inverse
parallel-routes: Core(Sets)→087→Sets and 002.inclusion: `cell 087.core-triangle`; Core(Sets)→087→004 and Core(Sets)→003→004: `cell 087.cardinality-triangle`

### 087.injection
kind: constructor
statement: f:X→Y with f(x)=f(x')⇒x=x'; identities and composites are injective, and gf injective implies f injective.
as-functor: the wide subcategory of monomorphisms of Sets; f makes X≅f(X).
why: none
origin: native
compute: decidable for finite X with equality tests; else a proof is input.
engines: GAP: IsInjective (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd) ; Sage: Arrangements (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/permutation.py) ; CAP: IsMonomorphism (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib Function.Embedding, CategoryTheory.MorphismProperty.monomorphisms, CategoryTheory.WideSubcategory
needs: 001.is-injective 001.compose
test: n↦2n on ℤ is a morphism. not: n↦n² on ℤ is one.
from: api:087-A01 leaf:087-r01 ; Mathlib.Logic.Embedding.Basic

### 087.to-sets
kind: functor
statement: 087→Sets, identity on objects and maps; wide, faithful, not full. It preserves pullbacks, equalizers and filtered colimits.
as-functor: functor on injections.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.wideSubcategoryInclusion, CategoryTheory.wideSubcategory.faithful ; new for the preservation of pullbacks, equalizers and filtered colimits
needs: 087.injection
test: Hom([2],[3]) has image of 6 among 9 maps. not: 087 has binary products preserved by the functor (the projections are not injective).
from: api:087-A01 leaf:087-r01 ; Mathlib.CategoryTheory.Widesubcategory

### 087.core-inclusion
kind: functor
statement: Core(Sets)→087, a bijection as an injection; it is the core of 087.
as-functor: identity on objects.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib Equiv.toEmbedding (on arrows), CategoryTheory.Core.inclusion (of the core of any category) ; new for the functor from Core(Sets) and for the equality with the core of 087
needs: 087.injection 002.iso
test: every isomorphism of 087 is in the image. not: n↦n+1 on ℕ is.
from: api:087-A04 leaf:087-r04 ; Mathlib.Logic.Equiv.Embedding

### 087.disjoint-union
kind: functor
statement: (X,Y)↦X⊔Y, (f,g)↦f⊔g, unit ∅; ∅ is initial in 087. The inclusions X→X⊔Y←Y are morphisms. Their cocone is a coproduct in 087 iff X=∅ or Y=∅: for injections h:X→W and k:Y→W the copairing is injective iff h(X)∩k(Y)=∅. Every span of injections f:Z→X, g:Z→Y has an amalgam X⊔_ZY in Sets with both legs injective. This Set pushout is a pushout in 087 iff f or g is surjective.
as-functor: symmetric monoidal structure on 087 whose unit is initial; 087.to-sets is strong monoidal to (Sets,⊔).
why: none
origin: derived 087.to-sets 001.coproduct 001.pushout
compute: tagged elements; the amalgam needs decidable images of Z.
engines: none
formal: mathlib Function.Embedding.sumMap, Function.Embedding.inl, Function.Embedding.inr, Sum.elim_injective (the copairing criterion), CategoryTheory.Limits.Types.instMonoPushoutInl (legs of the amalgam) ; new for the functor on 087 and its monoidal structure
needs: 087.injection 087.to-sets 001.coproduct 001.pushout
test: [2]⊔[3] has 5 elements; two copies of [2] amalgamated over [1] have 3. not: [1]⊔[1] is a coproduct in 087 (the pair id,id:[1]→[1] has no injective copairing).
from: ; Mathlib Logic/Embedding/Basic.lean

### 087.core-triangle
kind: cell
statement: 087.to-sets∘087.core-inclusion=002.inclusion.
as-functor: identity components.
why: none
origin: derived 087.to-sets 087.core-inclusion 002.inclusion
compute: identity.
engines: none
formal: new (definitional)
needs: 087.to-sets 087.core-inclusion 002.inclusion
test: component at [2] is id. not: the routes differ on the swap.
from: api:087-A04 leaf:087-r04 ; LeanCategories.Foundation.Subsets

### 087.cardinality
kind: functor
statement: 087→Cardinalities, X↦|X|, f↦(|X|≤|Y|); full in the sense that |X|≤|Y| implies Hom(X,Y)≠∅, surjective on objects, not faithful.
as-functor: functor on injections.
why: none
origin: native
compute: as 002.cardinality.
engines: none
formal: mathlib Cardinal.mk_le_of_injective
needs: 087.injection 004.order
test: [2]→ℕ goes to 2≤ℵ₀. not: Hom(X,Y)=∅ whenever X is a quotient of Y.
from: api:087-A01 leaf:087-r01 ; Mathlib.SetTheory.Cardinal.Order

### 087.cardinality-triangle
kind: cell
statement: 087.cardinality∘087.core-inclusion=003.to-cardinalities∘002.cardinality as functors Core(Sets)→Cardinalities.
as-functor: identity components at |X|.
why: none
origin: derived 087.cardinality 087.core-inclusion 003.to-cardinalities 002.cardinality
compute: identity.
engines: none
formal: new (all diagrams in an order category commute)
needs: 087.cardinality 087.core-inclusion 003.to-cardinalities 002.cardinality
test: both send [2] to 2. not: the triangle extends to all maps of Sets.
from: api:087-A01 leaf:087-r01 ; LeanCategories.Foundation.Cardinality

### 087.k-subsets
kind: functor
statement: For k∈ℕ, Sub_k(X)={A⊆X : |A|=k}, Sub_k(f)(A)=f(A); |Sub_k(X)|=C(|X|,k) for finite X; Sub_0(X)={∅}, Sub_1(X)≅X.
as-functor: 087→087: f injective gives |f(A)|=k, and f(A)=f(B) implies A=B.
why: injective f: the map [2]→[1] sends the 2-element set to a 1-element set (truth).
origin: native
compute: enumerated for enumerated X by 046.k-subsets-traversal.
engines: Sage: Subsets_sk (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/subset.py) ; GAP: Combinations NrCombinations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; SymPy: subsets (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/utilities/iterables.py)
formal: mathlib Set.powersetCard.map, Set.powersetCard.card, Set.powersetCard.ofSingleton (Sub_1(X)≅X) ; lean-categories CasCatalogue.Foundation.TwoSubsets.twoSubsets (k=2) ; new for the functor on 087
needs: 087.injection 005.cardinality 001.image
test: |Sub_2([5])|=10; Sub_2 of [2]→[3], {0,1}↦{0,1}. not: Sub_2 is a functor on Sets.
from: api:087-A02 leaf:087-r02 api:001-A21 leaf:001-r21 cap:sets.finite-function-spaces ; Mathlib.Data.Set.PowersetCard

### 087.k-subsets-inclusion
kind: map
statement: Sub_k(X)→P(X), A↦A, and the decomposition P_fin(X)=∐_k Sub_k(X).
as-functor: natural transformation Sub_k⇒P∘(087.to-sets) with P by direct image; P_fin restricted to 087 is the coproduct of the Sub_k.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib Set.powersetCard (its elements are elements of Finset X), Set.powersetCard.prodEquiv (the decomposition of P_fin(X))
needs: 087.k-subsets 001.powerset 001.finite-subsets
test: 2^n=Σ_k C(n,k) for X=[n]. not: the coproduct of all Sub_k(ℕ) is P(ℕ).
from: api:087-A03 leaf:087-r03 ; Mathlib.Data.Finset.Powerset

### 087.two-subsets-comparison
kind: cell
statement: 002.two-subsets=087.to-sets∘Sub_2∘087.core-inclusion.
as-functor: natural isomorphism of functors Core(Sets)→Sets with components the identity of {A : |A|=2}.
why: none
origin: derived 087.k-subsets 087.core-inclusion 002.two-subsets
compute: identity.
engines: none
formal: lean-categories CasCatalogue.Foundation.TwoSubsets.onCore (defined from the action CasCatalogue.Foundation.TwoSubsets.map of embeddings) ; new for the equality with the composite through 087
needs: 087.k-subsets 087.core-inclusion 002.two-subsets
test: on e=swap of [2] both sides fix {0,1}. not: the comparison extends to constant maps.
from: api:087-A04 leaf:087-r04 ; LeanCategories.Foundation.Subsets

### 087.partial-inverse
kind: functor
statement: An injection f:X→Y gives the partial map f^†:Y⇀X defined on f(X), f^†(f(x))=x; (gf)^†=f^†g^†, f^†f=id_X.
as-functor: 087→partial-maps-sets^op; composed with pointed sets: Y⊔1→X⊔1 collapsing Y∖f(X).
why: injective (truth).
origin: native
compute: decidable domain needs decidable image f(X); value by inversion or search.
engines: GAP: InverseGeneralMapping (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib Function.partialInv, Function.Injective.isPartialInv, Function.partialInv_left (f^†f=id), Function.IsPartialInv.comp (composites) ; new for the functor to partial maps
needs: 087.injection partial-maps-sets.map
test: f(n)=2n: f^†(6)=3, f^†(7) undefined. not: f f^†=id_Y for every injection.
from: api:087-A01 leaf:087-r01 ; Mathlib.Data.PEquiv

### 087.count-injections
kind: method
statement: For finite X,Y with |X|=k,|Y|=n the number of injections X→Y is n(n−1)…(n−k+1), and 0 for k>n; they are enumerated lexicographically as words without repeats.
as-functor: Hom in 087 restricted to finite sets (the category FI); a torsor under Perm(X) over Sub_k(Y).
why: finite: Hom([1],ℕ) is infinite (truth).
origin: derived 087.injection 046.function-traversal
compute: total.
engines: GAP: Arrangements NrArrangements (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; Sage: Arrangements (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/permutation.py) ; SymPy: ff (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/functions/combinatorial/factorials.py)
formal: mathlib Fintype.card_embedding_eq, Nat.descFactorial (0 for k>n: Nat.descFactorial_eq_zero_iff_lt) ; new for the lexicographic enumeration
needs: 087.injection 005.cardinality 087.k-subsets 046.function-traversal
test: 6 injections [2]→[3]. not: 9.
from: api:087-A02 leaf:087-r02 ; Mathlib.Data.Fintype.CardEmbedding
