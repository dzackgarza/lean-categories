# 063-core-pointed-sets: Core of pointed sets
objects: a pointed set (X,x).
morphisms: bijections e:X→Y with e(x)=y.
kind: chosen
paired-with: none
equality: as in 062; isomorphic iff |X|=|Y|.
forgets-to: 063.inclusion, 063.forget, 063.stabilizer
parallel-routes: Core(Sets_*)→Sets_*→Sets and Core(Sets_*)→Core(Sets)→Sets: `cell 063.forget-square`; ambient group of 063.stabilizer and Aut∘063.forget: `cell 063.stabilizer-ambient`

### 063.iso
kind: constructor
statement: From a bijection e:X→Y with inverse d and e(x)=y the isomorphism (e,d); then d(y)=x.
as-functor: maximal subgroupoid of Sets_*.
why: none
origin: native
compute: one equality test in Y.
engines: none
formal: mathlib Pointed.Iso.mk, CategoryTheory.Core
needs: 062.pointed-set 002.iso
test: n↦n+1 is an isomorphism (ℤ,0)→(ℤ,1). not: it is an automorphism of (ℤ,0).
from: api:063-A01 leaf:063-r01 ; Mathlib.CategoryTheory.Category.Pointed

### 063.inclusion
kind: functor
statement: Core(Sets_*)→Sets_*, identity on objects, faithful.
as-functor: core inclusion.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.Core.inclusion
needs: 063.iso
test: the zero map of ([2],0) is not in the image. not: the functor is full.
from: api:063-A01 leaf:063-r01 ; Mathlib.CategoryTheory.Core

### 063.forget
kind: functor
statement: Core(Sets_*)→Core(Sets), (X,x)↦X; a discrete opfibration with fibre X over X: it is the category of elements of Core(Sets)→Sets.
as-functor: core of 062.forget.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.Functor.Elements.π
needs: 063.iso 062.forget
test: the fibre over [3] has 3 objects, all isomorphic. not: the functor is full.
from: api:063-A01 leaf:063-r01 ; Mathlib.CategoryTheory.Elements

### 063.forget-square
kind: cell
statement: 062.forget∘063.inclusion=002.inclusion∘063.forget.
as-functor: identity components.
why: none
origin: derived 063.inclusion 062.forget 063.forget 002.inclusion
compute: identity.
engines: none
formal: mathlib CategoryTheory.Functor.coreCompInclusionIso
needs: 063.inclusion 063.forget 062.forget 002.inclusion
test: both send (ℤ,0) to ℤ. not: they differ by the choice of the point.
from: api:063-A01 leaf:063-r01 ; LeanCategories

### 063.stabilizer
kind: functor
statement: (X,x)↦(Stab(x)={g∈Perm(X) : g(x)=x}⊆Perm(X)), e↦conjugation g↦ege^{-1}, which maps Stab(x) onto Stab(y). Stab(x)≅Perm(X∖{x}); for |X|=n its order is (n−1)! and index n.
as-functor: Core(Sets_*)→subobjects of groups (040-subobjects-groups).
why: none
origin: native
compute: membership is one equality test; for finite X listed by 046.permutations-traversal of X∖{x}.
engines: GAP: Stabilizer
formal: lean-categories CasCatalogue.FunctorId.corePointedSetsStabilizer ; mathlib MulAction.stabilizer
needs: 063.iso 002.automorphism-group 040.subgroup
test: |Stab(0)|=6 for X=[4]. not: Stab(x) is normal in Perm(X) for |X|=3.
from: api:063-A02 leaf:063-r02 ; Mathlib.GroupTheory.GroupAction.Defs

### 063.stabilizer-ambient
kind: cell
statement: The ambient group of Stab(x)⊆Perm(X) is Aut(063.forget(X,x)).
as-functor: natural isomorphism Core(Sets_*)→Groups with identity components, both functors act by conjugation.
why: none
origin: derived 063.stabilizer 040.ambient 002.automorphism-group 063.forget
compute: identity.
engines: none
formal: lean-categories CasCatalogue.Algebra.Automorphisms.stabilizersCodomainIso (for any set-valued functor)
needs: 063.stabilizer 002.automorphism-group 063.forget 040.ambient
test: at ([4],0) the component is id of S_4. not: Stab(x)=Aut(X) for |X|>1.
from: api:063-A02 leaf:063-r02 ; LeanCategories

### 063.remove-point
kind: comparison
statement: Core(Sets)→Core(Sets_*), X↦X_+, is an equivalence; the inverse sends (X,x) to X∖{x}. It restricts Aut(X_+)=Stab(∗)≅Perm(X).
as-functor: equivalence of groupoids; not of Sets with Sets_*: a pointed map may send points to the base point.
why: invertible maps: the zero map ([2],0)→([2],0) has no counterpart in Sets (truth). Decidable x=a (computability).
origin: native
compute: total with an equality test.
engines: none
formal: mathlib Equiv.optionSubtype, Equiv.removeNone
needs: 063.iso 062.add-point
test: automorphisms of ([5],0): 24. not: it extends to an equivalence Sets≃Sets_*.
from: api:063-A02 leaf:063-r02 ; Mathlib.Logic.Equiv.Option
