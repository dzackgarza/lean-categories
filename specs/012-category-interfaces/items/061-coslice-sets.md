# 061-coslice-sets: Coslice of sets under B
objects: for a fixed set B, a map i:B→X; a set X with a B-indexed family of marked, possibly equal, points.
morphisms: f:X→Y with f∘i=j.
kind: both-none
paired-with: none
equality: (X,i)≅(Y,j) iff i,j have the same kernel relation on B and |X∖i(B)|=|Y∖j(B)|.
forgets-to: 061.codomain
parallel-routes: 1/Sets→Sets and Sets_*→Sets: `cell 062.coslice-forget`

### 061.object
kind: constructor
statement: i:B→X as an object of B/Sets; ∅/Sets≅Sets, 1/Sets≅Sets_* (062.coslice-comparison), [2]/Sets≅ sets with two marked points.
as-functor: fibre of 041.domain over B.
why: none
origin: native
compute: from any map.
engines: none
formal: mathlib CategoryTheory.Under
needs: 041.arrow
test: [2]→ℤ, 0↦0,1↦1. not: the marked points must be different.
from: api:061-A01 leaf:061-r01 ; Mathlib.CategoryTheory.Comma.Over.Basic

### 061.morphism
kind: constructor
statement: f:X→Y with f(i(b))=j(b) for all b∈B.
as-functor: composition as in Sets; isomorphisms are the bijections with this property.
why: none
origin: native
compute: condition decidable for finite B and an equality test on Y.
engines: none
formal: mathlib CategoryTheory.Under.homMk
needs: 061.object
test: n↦5n preserves 0 but not 1, so it is a map under {0} only. not: every constant map is a morphism.
from: api:061-A01 leaf:061-r01 ; Mathlib.CategoryTheory.Comma.Over.Basic

### 061.codomain
kind: functor
statement: U:B/Sets→Sets, (i:B→X)↦X; faithful, creates limits and connected colimits; right adjoint of Z↦(B→B⊔Z).
as-functor: Hom_B(B⊔Z,X)≅Hom(Z,X).
why: connected: the initial object id_B goes to B, not ∅ (truth).
origin: native
compute: identity on data.
engines: none
formal: mathlib CategoryTheory.Under.forget
needs: 061.morphism 001.coproduct
test: U(id_B)=B. not: U preserves coproducts.
from: api:061-A01 leaf:061-r01 ; Mathlib.CategoryTheory.Comma.Over.Basic

### 061.add-base
kind: functor
statement: Z↦(B→B⊔Z), g↦id_B⊔g, left adjoint of 061.codomain with unit Z→B⊔Z and counit (i,id):B⊔X→X.
as-functor: Sets→B/Sets; preserves colimits; always faithful, full only for B=∅.
why: none
origin: derived 001.coproduct
compute: total.
engines: none
formal: mathlib CategoryTheory.Under.costar, CategoryTheory.Under.costarAdjForget
needs: 061.codomain 001.coproduct
test: B=1: Z↦Z with a new point. not: it is full for B=1 (a point may go to the base point).
from: api:061-A02 leaf:061-r02 ; Mathlib.CategoryTheory.Category.Pointed

### 061.restriction
kind: functor
statement: For h:A→B, h^*:B/Sets→A/Sets, (j:B→Y)↦(j∘h).
as-functor: functor on maps under B; U_A∘h^*=U_B; preserves limits and connected colimits.
why: none
origin: derived 001.compose
compute: total.
engines: none
formal: mathlib CategoryTheory.Under.map, CategoryTheory.Under.mapForget
needs: 061.object 001.compose
test: along 1→[2] a set with two marked points keeps the first. not: h^* is faithful and full for every h.
from: api:061-A02 leaf:061-r02 ; Mathlib.CategoryTheory.Comma.Over.Basic

### 061.cobase-change
kind: functor
statement: For h:A→B, h_*:A/Sets→B/Sets, (i:A→X)↦(B→B⊔_A X); left adjoint of 061.restriction, unit X→B⊔_AX, counit (j,id):B⊔_AY→Y.
as-functor: functor; coherent isomorphisms (hk)_*≅h_*k_*.
why: none
origin: native
compute: as 001.pushout; needs union-find for finite sets.
engines: CAP: Pushout (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd) ; Catlab: colimit (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/setcat/Colimits.jl)
formal: mathlib CategoryTheory.Under.pushout, CategoryTheory.Under.mapPushoutAdj
needs: 061.restriction 001.pushout
test: along A→1 with A≠∅ the image of A is collapsed to one point: X/i(A); for A=∅ a point is added. not: h_* preserves |X| for every h.
from: api:061-A02 leaf:061-r02 ; Mathlib.CategoryTheory.Comma.Over.Pullback

### 061.colimits
kind: universal
statement: B/Sets has all colimits: initial id_B, coproduct X⊔_B Y, coequalizers as in Sets. The colimit of D is the colimit in Sets of D augmented by B with its maps to all vertices.
as-functor: left adjoint to the constant diagram functor.
why: none
origin: derived 001.colimit 001.pushout
compute: as 001.colimit.
engines: CAP: Pushout (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd) ; Catlab: colimit (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/setcat/Colimits.jl)
formal: mathlib CategoryTheory.Under.liftCocone, CategoryTheory.Under.isColimitLiftCocone ; new for the coproduct and the initial object in explicit form
needs: 061.object 001.colimit 001.pushout
test: the coproduct of two sets with one marked point has |X|+|Y|−1 points for finite X,Y. not: it is X⊔Y.
from: api:061-A03 leaf:061-r03 ; Mathlib.CategoryTheory.Limits.Constructions.Over.Basic

### 061.limits
kind: universal
statement: B/Sets has all limits, created by U: terminal B→1, product B→X×Y by (i,j).
as-functor: limit in Sets with the induced map from B.
why: none
origin: derived 001.limit 061.codomain
compute: as 001.limit.
engines: CAP: DirectProduct (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd)
formal: mathlib CategoryTheory.Under.createsLimitsOfSize, CategoryTheory.Limits.Types.limitCone
needs: 061.codomain 001.limit
test: the marked point of X×Y is (x,y) for B=1. not: the terminal object is id_B.
from: api:061-A03 leaf:061-r03 ; Mathlib.CategoryTheory.Limits.Comma

### 061.classification
kind: theorem
statement: (X,i) is determined up to isomorphism by the equivalence relation ker i on B and |X∖i(B)|; every pair occurs. Aut_B(X)=Perm(X∖i(B)).
as-functor: Core(B/Sets)≃∐_{~}Core(Sets).
why: none
origin: native
compute: finite B and X with equality tests.
engines: none
formal: mathlib CategoryTheory.Under.isoMk, Setoid.ker
needs: 061.morphism 001.coimage-image
test: under B=[2] there are 2 classes with |X|=2. not: |X| determines the class.
from: api:061-A01 leaf:061-r01 ; Mathlib.Data.Setoid.Basic

### 061.duality-with-slice
kind: comparison
statement: (B/Sets)^op≅Sets^op/B. Since Sets^op is not equivalent to Sets, the results of 060 do not transfer by symmetry: B/Sets is not cartesian closed for B≠∅.
as-functor: isomorphism of categories reversing arrows.
why: B≠∅: ∅/Sets=Sets is cartesian closed. For B≠∅, X×− would have to preserve the initial object id_B, but B→X×B, b↦(i(b),b), is not surjective when |X|≥2 (truth).
origin: native
compute: identity on data.
engines: none
formal: mathlib CategoryTheory.Over.opEquivOpUnder
needs: 061.object 060.object categories.opposite
test: products over B correspond to coproducts under B in Sets^op. not: B/Sets≅Sets/B.
from: api:061-A01 leaf:061-r01 ; Mathlib.CategoryTheory.Comma.Over.Basic
