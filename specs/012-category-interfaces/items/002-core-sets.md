# 002-core-sets: Core of sets
objects: sets.
morphisms: bijections X→Y, equivalently pairs of mutually inverse functions; the inverse is determined by the map, so having it is a property, but computing with it needs both maps.
kind: both-none
paired-with: none
equality: elements and maps as in Sets. Two sets are isomorphic iff their cardinals are equal (002.exists-isomorphism); choosing an isomorphism is a further step (002.iso-set).
forgets-to: 002.inclusion, 002.cardinality, 002.automorphism-group, 002.endomorphism-monoid
parallel-routes: units∘002.endomorphism-monoid and 002.automorphism-group: `cell 002.units-of-endomorphisms`; Core(Sets)→003→004 and Core(Sets)→087→004: `cell 087.cardinality-triangle`

### 002.iso
kind: constructor
statement: From f:X→Y and g:Y→X with g∘f=id_X and f∘g=id_Y the isomorphism (f,g):X≅Y; g is unique for f. A bijective f determines such a g.
as-functor: Core(Sets) is the maximal subgroupoid; f is a point of Iso(X,Y).
why: both laws: f:[1]→[2], g:[2]→[1] satisfy g∘f=id only (truth). From bijectivity alone g is not computable unless X can be searched (computability).
origin: native
compute: supplied pair: total; from f alone: invert the graph for finite X, search for enumerated X.
engines: Sage: FiniteSetMap_MN (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_map_cy.pyx) ; GAP: InverseGeneralMapping (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.Core, Equiv.ofBijective, Equiv.toIso
needs: 001.map 001.is-bijective 001.inverse
test: k↦n−1−k is its own inverse on [n]. not: ℕ→ℕ, n↦n+1 has a two-sided inverse.
from: api:002-A01 leaf:002-r01 api:002-A03 leaf:002-r03 api:002-A06 leaf:002-r06 cat:sets_cat:Sets.IsomorphicObjects cat:sets_cat:Sets.IsomorphicObjects.ParentMethods con:IsomorphicObjects op:sets_cat:Sets.SubcategoryMethods.IsomorphicObjects ; Mathlib.CategoryTheory.Core

### 002.compose
kind: method
statement: For X≅Y≅Z the composite with inverse f^{-1}∘g^{-1}; identities; (e^{-1})^{-1}=e.
as-functor: composition of the groupoid; inversion is an isomorphism Core(Sets)^op≅Core(Sets) that is the identity on objects.
why: none
origin: native
compute: total from supplied pairs.
engines: GAP: CompositionMapping InverseGeneralMapping (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.Core, CategoryTheory.CoreHom
needs: 002.iso
test: (f∘g)^{-1}=g^{-1}∘f^{-1}. not: (f∘g)^{-1}=f^{-1}∘g^{-1} for automorphisms of [3].
from: api:002-A06 leaf:002-r06 ; Mathlib.CategoryTheory.Core

### 002.inclusion
kind: functor
statement: ι:Core(Sets)→Sets, identity on objects, e↦underlying function; faithful, not full.
as-functor: every functor from a groupoid G to Sets factors uniquely through ι.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.Core.inclusion, CategoryTheory.Core.functorToCore
needs: 002.iso
test: ι is bijective on isomorphisms. not: the map [2]→[1] is in the image.
from: api:002-A01 leaf:002-r01 ; Mathlib.CategoryTheory.Core

### 002.cardinality
kind: functor
statement: card:Core(Sets)→Cardinals=Disc(Cardinal), X↦|X|, e↦the equality |X|=|Y|.
as-functor: functor on bijections only; for injections it becomes X↦|X| from 087-mono-sets to 004-cardinalities.
why: none
origin: native
compute: not computable for a set given by a membership program; computed structurally from constructors (products, sums, powers, finite lists).
engines: Sage: cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py) ; CAP: Length (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: lean-categories CasCatalogue.Foundation.Cardinality.setsCardinality ; mathlib Cardinal.mk
needs: 002.iso 003.cardinal
test: |ℤ×ℤ|=ℵ₀. not: |ℝ|=ℵ₀.
from: api:002-A02 leaf:002-r02 api:002-A09 leaf:002-r09 m:sets:cardinality ; LeanCategories.Foundation.Cardinality

### 002.iso-set
kind: method
statement: Iso(X,Y), the set of bijections X→Y; nonempty iff |X|=|Y|, and then a torsor under Aut(X) on the right and under Aut(Y) on the left.
as-functor: Core(Sets)^op×Core(Sets)→Sets, for a:X′→X, b:Y→Y′ the map Iso(X,Y)→Iso(X′,Y′), e↦b∘e∘a.
why: none
origin: native
compute: enumerated for finite X,Y of equal size n (n! elements); uncountable for X=Y=ℕ.
engines: Sage: FiniteSetMaps all maps, bijections by filter (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_maps.py)
formal: mathlib CategoryTheory.CoreHom, Equiv.toIso
needs: 002.iso
test: |Iso([3],[3])|=6, Iso([2],[3])=∅. not: |Iso([2],[2])|=4.
from: api:002-A04 leaf:002-r04 ; Mathlib.Logic.Equiv.Defs

### 002.exists-isomorphism
kind: decision
statement: X≅Y as sets iff |X|=|Y|; for finite X,Y iff their numbers of elements agree. This is the isomorphism of objects, distinct from X=Y as subsets of a common set.
as-functor: the relation on objects of Core(Sets) given by nonemptiness of 002.iso-set.
why: none for the statement; an explicit bijection from |X|=|Y| needs enumerations (computability).
origin: derived 002.cardinality 003.equality
compute: decided when both cardinals have normal forms as in 003.equality; undecidable for sets given by programs.
engines: none
formal: mathlib Cardinal.eq, Fintype.card_eq
needs: 002.cardinality 003.equality
test: {1,2}≅{3,4}. not: {1,2}={3,4} as subsets of ℕ.
from: api:002-A04 leaf:002-r04 ; Mathlib.SetTheory.Cardinal.Defs

### 002.automorphism-group
kind: functor
statement: Aut(X)=Iso(X,X) with composition; for e:X≅Y, Aut(e)(a)=e∘a∘e^{-1}.
as-functor: Core(Sets)→Groups; on bijections only.
why: none
origin: native
compute: for finite X all of it: elements as tables, order |X|!; as an enumerated set by 046.permutations-traversal.
engines: GAP: PermList (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd) ; Sage: Permutations (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/permutation.py) ; SymPy: Permutation (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/combinatorics/permutations.py)
formal: mathlib CategoryTheory.Aut, Equiv.Perm, CategoryTheory.Iso.conjAut
needs: 002.iso 013.group
test: Aut(∅) and Aut([1]) are trivial, |Aut([4])|=24. not: Aut([3]) is commutative.
from: api:002-A07 leaf:002-r07 api:002-A08 leaf:002-r08 ; Mathlib.CategoryTheory.Endomorphism

### 002.endomorphism-monoid
kind: functor
statement: End(X)=Hom(X,X) with composition; for e:X≅Y, a↦e∘a∘e^{-1}.
as-functor: Core(Sets)→Monoids.
why: none
origin: native
compute: for finite X, n^n elements, as an enumerated set 046.function-traversal.
engines: Sage: FiniteSetEndoMaps_N FiniteSetEndoMaps_Set (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_maps.py)
formal: mathlib CategoryTheory.End, Function.End
needs: 002.iso 001.hom-set 012.monoid
test: |End([3])|=27. not: every element of End([2]) is invertible.
from: api:002-A08 leaf:002-r08 m:sets:FiniteSetEndoMaps_N m:sets:FiniteSetEndoMaps_Set op:homsets:Homsets.SubcategoryMethods.Endset op:objects:Objects.SubcategoryMethods.Endsets op:morphism:Morphism.is_endomorphism op:homsets:Homsets.Endset.ParentMethods.is_endomorphism_set op:homsets:Homsets.ParentMethods.is_endomorphism_set ; Mathlib.CategoryTheory.Endomorphism

### 002.units-of-endomorphisms
kind: cell
statement: The group of units of the monoid End(X) is Aut(X), by f↦(f,f^{-1}).
as-functor: natural isomorphism of functors Core(Sets)→Groups between units∘End and Aut.
why: none
origin: native
compute: total from supplied pairs.
engines: none
formal: mathlib CategoryTheory.Aut.unitsEndEquivAut
needs: 002.automorphism-group 002.endomorphism-monoid
test: End([2]) has 4 elements and 2 units. not: every injective f∈End(ℕ) is a unit.
from: api:002-A08 leaf:002-r08 ; Mathlib.CategoryTheory.Endomorphism

### 002.displacement
kind: method
statement: For e,e':X≅Y the unique a∈Aut(X) with e∘a=e', a=e^{-1}∘e', and the unique b∈Aut(Y) with b∘e=e', b=e'∘e^{-1}; b=e∘a∘e^{-1}.
as-functor: the division map Iso(X,Y)×Iso(X,Y)→Aut(X) of the torsor; natural for isomorphisms of X and Y.
why: none
origin: native
compute: total from supplied pairs.
engines: none
formal: mathlib CategoryTheory.Iso.conjAut
needs: 002.iso-set 002.automorphism-group
test: for e=id,e'=swap of [2] both displacements are the swap. not: a=b for all e,e' with X=Y.
from: api:002-A07 leaf:002-r07 ; LeanCategories.Foundation.Subsets

### 002.reversal
kind: constructor
statement: rev_n:[n]→[n], k↦n−1−k; rev_n∘rev_n=id. More generally the reversal of a finite enumerated set X, e_k↦e_{N−1−k}.
as-functor: an automorphism of [n] in Core(Sets), not a map of 067 for n≥2; f↦rev∘f∘rev sends monotone maps [m]→[n] to monotone maps, an involution of the category of 067.simplex-category.
why: finite: ℕ has no last element to send 0 to (truth).
origin: native
compute: total.
engines: GAP: Reversed (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: mathlib Fin.revPerm
needs: 002.iso 046.last
test: rev_4(0)=3, and it is an even permutation with 2 transpositions. not: rev_3 has no fixed point.
from: api:002-A05 leaf:002-r05 ; Mathlib.Data.Fin.Rev

### 002.two-subsets
kind: functor
statement: X↦{A⊆X : |A|=2}, e↦(A↦e[A]).
as-functor: Core(Sets)→Sets; the restriction along Core(Sets)→087-mono-sets of 087.k-subsets at k=2.
why: none
origin: derived 087.k-subsets 087.core-inclusion
compute: enumerated for enumerated X by 046.k-subsets-traversal.
engines: GAP: Combinations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; Sage: Subsets_sk (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/subset.py)
formal: lean-categories CasCatalogue.Foundation.TwoSubsets.twoSubsets ; mathlib Set.powersetCard
needs: 087.k-subsets
test: [5] has 10 two-element subsets. not: a constant map induces a map on two-element subsets.
from: api:002-A05 leaf:002-r05 api:001-A21 leaf:001-r21 api:087-A04 leaf:087-r04 ; LeanCategories.Foundation.Subsets
