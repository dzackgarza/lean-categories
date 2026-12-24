# 042-core-subobjects-sets: Core of subobjects of sets
objects: an injection i:S→X, as in 006.
morphisms: pairs of bijections (a:S→T, b:X→Y) with b∘i=j∘a; equivalently a bijection b:X→Y with b(im i)=im j.
kind: both-none
paired-with: none
equality: (i:S→X)≅(j:T→Y) iff |S|=|T| and |X∖S|=|Y∖T|; morphisms are equal iff their ambient components are.
forgets-to: 042.inclusion, 042.ambient, 042.domain, 042.contains, 042.set-eq
parallel-routes: 042.ambient and the composite of 042.contains with the projection 043.projection followed by 042.ambient: `cell 042.contains-section`; the same for 042.set-eq and 044.projection: `cell 042.set-eq-section`

### 042.iso
kind: constructor
statement: From a bijection b:X→Y with b(S)=T the isomorphism (b|_S,b), inverse (b^{-1}|_T,b^{-1}).
as-functor: maximal subgroupoid of 006-subobjects-sets.
why: b(S)=T, not only ⊆: b(n)=n+1 on ℤ maps ℕ into but not onto ℕ (truth).
origin: native
compute: from b,b^{-1}; checking b(S)=T is decidable for finite S,T.
engines: none
formal: lean-categories CasCatalogue.Foundation.Subsets.CoreSubobjectsSets ; mathlib CategoryTheory.Core
needs: 006.from-mono 002.iso
test: x↦−x is an isomorphism (ℕ⊂ℤ)≅(−ℕ⊂ℤ). not: n↦2n is an isomorphism (ℤ⊂ℤ)≅(2ℤ⊂ℤ).
from: api:042-A01 leaf:042-r01 api:042-A04 leaf:042-r04 ; Mathlib.CategoryTheory.Core

### 042.inclusion
kind: functor
statement: 042→006, identity on objects; faithful.
as-functor: Core inclusion.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.Core.inclusion
needs: 042.iso
test: (id,id) goes to the identity. not: the functor is full.
from: api:042-A01 leaf:042-r01 ; Mathlib.CategoryTheory.Core

### 042.ambient
kind: functor
statement: 042→Core(Sets), (i:S→X)↦X, (a,b)↦b; faithful, and a discrete-fibre isofibration: for b:X→Y and S⊆X the unique lift with target b(S).
as-functor: the core of 006.ambient.
why: none
origin: native
compute: identity.
engines: none
formal: lean-categories LeanCategories.Foundation.Subsets.ambientEquiv
needs: 042.iso 006.ambient 002.iso
test: the swap of [2] lifts to ({0}⊂[2])→({1}⊂[2]). not: it lifts to an endomorphism of {0}⊂[2].
from: api:042-A04 leaf:042-r04 api:042-A05 leaf:042-r05 ; LeanCategories.Foundation.Subsets

### 042.domain
kind: functor
statement: 042→Core(Sets), (i:S→X)↦S, (a,b)↦a. With 002.cardinality it gives |S|; likewise X∖S gives |X∖S|.
as-functor: the core of 006.domain; not faithful.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.Functor.mapIso
needs: 042.iso 006.domain
test: (id, swap of 1,2) on {0}⊂[3] has domain component id. not: domain is faithful.
from: api:042-A05 leaf:042-r05 ; LeanCategories.Foundation.Subsets

### 042.classification
kind: theorem
statement: The isomorphism class of S⊆X is the pair (|S|,|X∖S|); every pair of cardinals occurs. Aut(S⊆X)≅Perm(S)×Perm(X∖S).
as-functor: 042≅Core(Sets)×Core(Sets), (S⊆X)↦(S,X∖S), with inverse (A,B)↦(A→A⊔B).
why: none
origin: native
compute: total for finite X; needs decidable S to form X∖S.
engines: none
formal: mathlib Equiv.Set.sumCompl, Equiv.Perm.subtypeCongr
needs: 042.iso 006.complement 002.automorphism-group
test: |Aut({0,1}⊂[5])|=12. not: 2ℤ⊂ℤ and ℤ⊂ℤ are isomorphic.
from: api:042-A04 leaf:042-r04 ; Mathlib.Logic.Equiv.Set

### 042.point-predicates
kind: functor
statement: PP:042→Sets, (S⊆X)↦Hom(X,Ω), (a,b)↦(p↦p∘b^{-1}).
as-functor: composite of 042.ambient with the covariant functor X↦Ω^X on Core(Sets).
why: none
origin: derived 042.ambient 001.hom-set
compute: total: evaluate p at b^{-1}(y).
engines: none
formal: lean-categories CasCatalogue.Foundation.Subsets.PointPredicates
needs: 042.ambient 001.hom-set
test: b=swap of [2] sends the predicate x=0 to x=1. not: PP acts by p↦p∘b.
from: api:042-A02 leaf:042-r02 ; LeanCategories.Foundation.Subsets

### 042.subset-predicates
kind: functor
statement: SP:042→Sets, (S⊆X)↦Hom(P(X),Ω), (a,b)↦(P↦(B↦P(b^{-1}(B)))).
as-functor: composite of 042.ambient with X↦Ω^{P(X)} on Core(Sets).
why: none
origin: derived 042.ambient 001.powerset 001.hom-set
compute: total from programs on subset presentations.
engines: none
formal: lean-categories CasCatalogue.Foundation.Subsets.SubsetPredicates
needs: 042.ambient 001.powerset 001.hom-set
test: b=swap of [2] sends the predicate A∋0 to A∋1. not: |SP([2])|=4 (it is 16).
from: api:042-A02 leaf:042-r02 ; LeanCategories.Foundation.Subsets

### 042.contains
kind: functor
statement: (S⊆X)↦((S⊆X), x↦x∈S), a functor 042→043-subsets-point-predicates; for (a,b) the predicate x∈S is sent to y∈b(S)=T.
as-functor: a section of 043.projection; the element-valued operation "membership predicate" as a natural transformation 1⇒PP.
why: none
origin: native
compute: membership of 006.contains.
engines: none
formal: lean-categories CasCatalogue.Foundation.Subsets.containsDeclaration
needs: 042.point-predicates 006.contains 043.object
test: contains(2ℤ⊂ℤ) evaluated at 4 is true. not: the square holds for non-invertible morphisms of 006.
from: api:042-A03 leaf:042-r03 ; LeanCategories.Foundation.Subsets

### 042.set-eq
kind: functor
statement: (S⊆X)↦((S⊆X), A↦A=S), a functor 042→044-subsets-subset-predicates.
as-functor: a section of 044.projection; a natural transformation 1⇒SP; naturality: b^{-1}(B)=S iff B=b(S).
why: none
origin: native
compute: decidable as 006.equal-subobjects.
engines: none
formal: lean-categories CasCatalogue.Foundation.Subsets.equalsDeclaration
needs: 042.subset-predicates 006.equal-subobjects 044.object
test: set-eq({0}⊂[2]) is true at {0} only. not: it is true at every subset of S.
from: api:042-A03 leaf:042-r03 ; LeanCategories.Foundation.Subsets

### 042.contains-section
kind: cell
statement: 043.projection∘042.contains=id_{042}.
as-functor: identity components.
why: none
origin: derived 042.contains 043.projection
compute: identity.
engines: none
formal: new (definitional)
needs: 042.contains 043.projection
test: the projection of contains(2ℤ⊂ℤ) is 2ℤ⊂ℤ. not: 042.contains∘043.projection=id.
from: api:042-A03 leaf:042-r03 ; LeanCategories.Foundation.Subsets

### 042.set-eq-section
kind: cell
statement: 044.projection∘042.set-eq=id_{042}.
as-functor: identity components.
why: none
origin: derived 042.set-eq 044.projection
compute: identity.
engines: none
formal: new (definitional)
needs: 042.set-eq 044.projection
test: the projection of set-eq({0}⊂[2]) is {0}⊂[2]. not: set-eq is surjective on objects.
from: api:042-A03 leaf:042-r03 ; LeanCategories.Foundation.Subsets

### 042.transport
kind: method
statement: For b:X≅Y and S⊆X the subset b(S)⊆Y with inclusion j=b∘i∘(b|_S)^{-1}, and the isomorphism (b|_S,b); |b(S)|=|S|, b(S∩S')=b(S)∩b(S'), b(X∖S)=Y∖b(S).
as-functor: the unique lift of b along 042.ambient; an action of the groupoid Core(Sets) on subsets by Boolean isomorphisms.
why: none
origin: derived 042.ambient 006.direct-image
compute: membership y∈b(S) as b^{-1}(y)∈S: total for decidable S.
engines: GAP: ImagesSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib Equiv.image_eq_preimage_symm, Set.image_compl_eq
needs: 042.ambient 006.direct-image 006.complement
test: b(n)=n+1 on ℤ sends 2ℤ to 2ℤ+1. not: transport along non-injective maps preserves intersections.
from: api:042-A05 leaf:042-r05 api:042-A06 leaf:042-r06 api:042-A07 leaf:042-r07 ; Mathlib.Logic.Equiv.Set
