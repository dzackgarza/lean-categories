# 062-pointed-sets: Pointed sets
objects: a set X with an element x∈X, equivalently a map x:1→X.
morphisms: f:X→Y with f(x)=y.
kind: chosen
paired-with: nonempty sets (existence of a point), a full subcategory of Sets; 062.forget lands there
equality: elements as in Sets; morphisms as maps; (X,x)≅(Y,y) iff |X|=|Y|.
forgets-to: 062.forget, 062.coslice-comparison, partial-maps-sets.from-pointed
parallel-routes: Sets_*→1/Sets→Sets and 062.forget: `cell 062.coslice-forget`; the limit of a diagram followed by 062.forget and 062.forget followed by the limit: `cell 062.forget-limits`

### 062.point
kind: constructor
statement: For a set X the bijections X≅Hom(1,X)≅Fun(1,Disc X), x↦(∗↦x). An element-valued operation op on a category C with underlying-set functor U:C→Sets is a choice op(c)∈U(c) with U(f)(op(c))=op(c') for f:c→c'; equivalently a functor C→Sets_* with composite U to Sets; equivalently a natural transformation 1⇒U; equivalently a section of the category of elements ∫U→C.
as-functor: Hom(1,−)≅id_Sets natural in X; 062-pointed-sets is the category of elements of id_Sets.
why: naturality is relative to the morphisms of C: "the last element" of [n] is natural for the identity maps of the objects [n] but not for inclusions, so its domain is the discrete category (truth).
origin: native
compute: a point is a value of a program; no search.
engines: CAP: MapOfFinSets (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gd) ; Sage: PointedSets (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/pointed_sets.py)
formal: mathlib Pointed, CategoryTheory.homOfElement, CategoryTheory.Functor.Elements
needs: 001.map 001.terminal 001.hom-set
test: 0 is an element-valued operation on groups: every homomorphism preserves it. not: "a generator" is one on cyclic groups of order 5 with isomorphisms.
from: api:062-A01 leaf:062-r01 ; Mathlib.CategoryTheory.Category.Pointed

### 062.pointed-set
kind: constructor
statement: (X,x) from x∈X, and maps f with f(x)=y; composition and identities of Sets.
as-functor: a map is a commuting triangle under 1.
why: none
origin: native
compute: condition f(x)=y needs one equality test in Y.
engines: Sage: PointedSets (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/pointed_sets.py)
formal: mathlib Pointed, Pointed.Hom
needs: 062.point
test: n↦2n is a map (ℤ,0)→(ℤ,0). not: n↦n+1 is.
from: api:062-A01 leaf:062-r01 api:062-A04 leaf:062-r04 cat:pointed_sets:PointedSets ; Mathlib.CategoryTheory.Category.Pointed

### 062.forget
kind: functor
statement: U:Sets_*→Sets, (X,x)↦X; faithful, creates limits and connected colimits; image: the nonempty sets.
as-functor: right adjoint of 062.add-point.
why: connected: the initial object 1 of Sets_* is not initial in Sets (truth).
origin: native
compute: identity on data.
engines: none
formal: mathlib CategoryTheory.forget, typeToPointedForgetAdjunction
needs: 062.pointed-set
test: U(ℤ,0)=ℤ=U(ℤ,1). not: U is full.
from: api:062-A01 leaf:062-r01 api:062-A02 leaf:062-r02 ; Mathlib.CategoryTheory.Category.Pointed

### 062.add-point
kind: functor
statement: X_+=(X⊔1,∗), f_+=f⊔id; left adjoint of 062.forget: Hom_*(X_+,(Y,y))≅Hom(X,Y).
as-functor: Sets→Sets_*; preserves colimits; (X×Y)_+≅X_+∧Y_+, 1_+=[2].
why: none
origin: derived 001.coproduct 061.add-base
compute: total.
engines: none
formal: mathlib typeToPointed, typeToPointedForgetAdjunction
needs: 062.pointed-set 062.forget 001.coproduct 061.add-base
test: |[3]_+|=4. not: X_+ is the product X×1.
from: api:062-A04 leaf:062-r04 ; Mathlib.CategoryTheory.Category.Pointed

### 062.coslice-comparison
kind: comparison
statement: Sets_*→1/Sets, (X,x)↦(x:1→X), an isomorphism of categories.
as-functor: identity on maps.
why: none
origin: native
compute: identity on data.
engines: none
formal: mathlib CategoryTheory.Under, Pointed
needs: 062.pointed-set 061.object 062.point
test: (ℤ,0) corresponds to the map ∗↦0. not: Sets_*≅Sets/1.
from: api:062-A01 leaf:062-r01 ; Mathlib.CategoryTheory.Category.Pointed

### 062.coslice-forget
kind: cell
statement: 061.codomain∘062.coslice-comparison=062.forget.
as-functor: identity components.
why: none
origin: derived 062.coslice-comparison 061.codomain 062.forget
compute: identity.
engines: none
formal: new (definitional)
needs: 062.coslice-comparison 061.codomain 062.forget
test: both send (ℤ,0) to ℤ. not: both send it to {0}.
from: api:062-A01 leaf:062-r01 ; Mathlib.CategoryTheory.Category.Pointed

### 062.zero-object
kind: universal
statement: (1,∗) is initial and terminal. The zero map 0:(X,x)→(Y,y) is the constant map y; f∘0=0=0∘f.
as-functor: Hom_*(X,Y) is itself pointed by 0; Sets_* is enriched in (Sets_*,∧).
why: none
origin: native
compute: constant.
engines: none
formal: mathlib CategoryTheory.Limits.HasZeroObject, CategoryTheory.Limits.HasZeroMorphisms
needs: 062.pointed-set
test: there is exactly one map (1,∗)→(ℤ,0). not: Sets_* is additive (Hom has no compatible addition).
from: api:062-A03 leaf:062-r03 ; Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects

### 062.limits
kind: universal
statement: Limits of pointed diagrams are the limits in Sets with the family of base points as base point: product (X×Y,(x,y)), equalizer {f=g}∋x, pullback, terminal 1.
as-functor: created by 062.forget.
why: none
origin: derived 001.limit 062.forget
compute: as 001.limit.
engines: CAP: DirectProduct (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd)
formal: mathlib CategoryTheory.CreatesLimit, CategoryTheory.Limits.Types.limitCone
needs: 062.forget 001.limit
test: the product of (ℤ,0),(ℤ,1) has base point (0,1). not: an equalizer can be empty.
from: api:062-A02 leaf:062-r02 api:062-A03 leaf:062-r03 ; Mathlib.CategoryTheory.Limits.Creates

### 062.forget-limits
kind: cell
statement: U(lim D)≅lim U∘D for every small diagram D in Sets_*, the canonical comparison map.
as-functor: natural isomorphism of functors Fun(J,Sets_*)→Sets with components the identity of the family set.
why: none
origin: derived 062.limits 062.forget 001.limit
compute: identity.
engines: none
formal: mathlib CategoryTheory.preservesLimitIso
needs: 062.limits
test: U((X,x)×(Y,y))=X×Y. not: U(X∨Y)≅X⊔Y.
from: api:062-A02 leaf:062-r02 ; Mathlib.CategoryTheory.Limits.Preserves.Limits

### 062.colimits
kind: universal
statement: The colimit of D:J→Sets_* is the colimit in Sets of D together with the base points 1→D(j): for J connected and nonempty it is colim U∘D, in general all base points are identified in addition. For J empty it is 1.
as-functor: left adjoint of the constant diagram functor; 061.colimits at B=1.
why: connected for agreement with Sets: X⊔Y has two marked points, X∨Y one (truth).
origin: derived 061.colimits 062.coslice-comparison
compute: as 001.colimit.
engines: CAP: Pushout (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd)
formal: mathlib CategoryTheory.Limits.HasColimits, CategoryTheory.Limits.Types.colimitCocone
needs: 061.colimits 062.coslice-comparison
test: the coequalizer of id and 0 on (X,x) is 1. not: the initial object is ∅.
from: api:062-A02 leaf:062-r02 ; Mathlib.CategoryTheory.Limits.Constructions.Over.Basic

### 062.wedge
kind: universal
statement: ⋁_iX_i=∐X_i/(x_i~x_j), base point the common class (1 for the empty family), the coproduct in Sets_*; points other than the base point: ∐(X_i∖{x_i}). The map ⋁X_i→∏X_i, x∈X_i↦(x at i, base points elsewhere) is injective.
as-functor: coproduct functor on families; the comparison is natural.
why: none
origin: derived 062.colimits
compute: total; equality with the base point needed for normal forms.
engines: none
formal: mathlib CategoryTheory.Limits.Sigma.desc, Pointed
needs: 062.colimits 062.limits
test: |X∨Y|=|X|+|Y|−1 for finite X,Y. not: X∨Y→X×Y is surjective for |X|=|Y|=2.
from: api:062-A03 leaf:062-r03 ; survey 1.8

### 062.smash
kind: constructor
statement: X∧Y=(X×Y)/((X×{y})∪({x}×Y)), base point the collapsed class; (X∖x)×(Y∖y) are its other points. Associative, commutative, unit [2]=1_+; distributes over ∨.
as-functor: Sets_*×Sets_*→Sets_*, symmetric monoidal; maps out of X∧Y are maps f(a,b) with f(x,b)=f(a,y)=z.
why: none
origin: derived 001.product 001.quotient
compute: normal form needs equality tests with the base points.
engines: none
formal: mathlib Pointed, CategoryTheory.MonoidalCategory
needs: 062.limits 062.wedge 001.quotient
test: |X∧Y|=(|X|−1)(|Y|−1)+1 for finite X,Y. not: X∧Y is the product in Sets_*.
from: api:062-A03 leaf:062-r03 ; survey 1.8

### 062.pointed-hom
kind: method
statement: Hom_*(X,Y) with base point 0. Adjunction Hom_*(X∧Y,Z)≅Hom_*(X,Hom_*(Y,Z)); for finite sets |Hom_*(X,Y)|=|Y|^{|X|−1}.
as-functor: Sets_*^op×Sets_*→Sets_*, closed structure for 062.smash.
why: X finite for enumerability: Hom_*(ℕ,[2]) is uncountable (truth).
origin: derived 001.hom-set 062.zero-object
compute: enumeration by 046.function-traversal on X∖x.
engines: none
formal: mathlib Pointed.Hom, CategoryTheory.MonoidalClosed
needs: 062.smash 062.zero-object 001.hom-set
test: |Hom_*([3],[2])|=4. not: it is 8.
from: api:062-A01 leaf:062-r01 api:062-A03 leaf:062-r03 ; survey 1.8

### 062.kernel
kind: universal
statement: ker f=(f^{-1}(y),x)→X for f:(X,x)→(Y,y), the equalizer of f and 0. f injective implies ker f=1; the converse fails.
as-functor: functor from arrows of Sets_* to Sets_*.
why: none
origin: derived 062.limits 062.zero-object
compute: predicate f(a)=y.
engines: GAP: PreImagesSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.Limits.kernel, CategoryTheory.Limits.KernelFork
needs: 062.limits 062.zero-object
test: f:([3],0)→([2],0), 0↦0,1,2↦1 has kernel 1 and is not injective. not: ker f=1 implies f injective.
from: api:062-A03 leaf:062-r03 ; Mathlib.CategoryTheory.Limits.Shapes.Kernels

### 062.cokernel
kind: universal
statement: coker f=Y/f(X), the quotient collapsing f(X) to the base point, the coequalizer of f and 0. coker f=1 iff f is surjective. The image of f is ker(coker f)=f(X).
as-functor: functor from arrows of Sets_* to Sets_*.
why: none
origin: derived 062.colimits 062.zero-object
compute: membership in f(X) decidable for finite X with equality test on Y, else semi-decidable.
engines: none
formal: mathlib CategoryTheory.Limits.cokernel, CategoryTheory.Limits.CokernelCofork
needs: 062.colimits 062.zero-object 062.kernel
test: coker({0}→X)=X. not: f=id iff ker f=coker f=1.
from: api:062-A03 leaf:062-r03 ; Mathlib.CategoryTheory.Limits.Shapes.Kernels

### 062.support
kind: method
statement: For f:I→(Y,y_0) the subset supp f={i : f(i)≠y_0}; supp(g∘f)⊆supp f for pointed g; f factors through the zero extension from supp f.
as-functor: Hom(I,Y)→P(I), natural in I by preimage: supp(f∘h)=h^{-1}supp f; lax in Y.
why: none
origin: native
compute: decidable membership if y=y_0 is decidable; emptiness of supp f undecidable for I=ℕ.
engines: none
formal: mathlib Function.support
needs: 062.point 006.from-predicate
test: supp(0,3,0,5)={1,3}. not: supp(g∘f)=supp f for every pointed g.
from: api:062-A04 leaf:062-r04 ; Mathlib.Algebra.Group.Support

### 062.classification
kind: theorem
statement: (X,x)≅(Y,y) iff |X|=|Y|; X∖{x}↦(X∖{x})_+ recovers (X,x).
as-functor: Core(Sets_*)≃Core(Sets) by X↦X∖{x}, inverse add-point.
why: x=a decidable to compute X∖{x} (computability).
origin: native
compute: total with an equality test.
engines: none
formal: mathlib Pointed.Iso.mk, Equiv.setCongr
needs: 062.add-point 002.exists-isomorphism
test: ([3],0)≅([3],2). not: there is only one isomorphism ([3],0)→([3],2).
from: api:062-A01 leaf:062-r01 ; Mathlib.Logic.Equiv.Option
