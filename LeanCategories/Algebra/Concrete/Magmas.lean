/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Category.Semigrp.Basic
public import Mathlib.Algebra.Category.Grp.Basic
public import Mathlib.Algebra.Category.Ring.Basic
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Group.Defs
public import Mathlib.CategoryTheory.Category.Cat
public import Mathlib.CategoryTheory.ConcreteCategory.Basic
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
public import LeanCategories.Foundation.Mathlib

@[expose] public section

/-!
# Mathlib algebra atoms on Magmas

* Associative — `Semigrp → MagmaCat`
* Commutative — full subcategory of commutative magmas (property)
* Unital — magmas with a designated unit and **unit-preserving** morphisms
  (structure: faithful, not full)
* Inverse — unital magmas with an inverse operation satisfying both inverse laws,
  with inverse- and unit-preserving morphisms.
-/

namespace LeanCategories.Algebra

open CategoryTheory
open LeanCategories
open LeanCategories.Foundation.Mathlib

universe u

set_option linter.checkUnivs false

/-- Commutativity of a magma's own multiplication. (Not `Nonempty (CommMagma M)`: that asks
whether the carrier admits *some* commutative multiplication, unrelated to `M`'s, and holds for
every magma, e.g. by a constant operation.) -/
def IsCommutativeMagma (M : MagmaCat.{u}) : Prop := ∀ a b : M, a * b = b * a

/-- Commutative magmas as a full subcategory of `MagmaCat`. -/
abbrev CommMagmaCat : Type (u + 1) :=
  ObjectProperty.FullSubcategory (C := MagmaCat.{u}) IsCommutativeMagma

/-- Magma with a designated two-sided unit. -/
structure UnitalMagma where
  underlyingSet : Type u
  mul : Mul underlyingSet
  one : One underlyingSet
  one_mul : ∀ a : underlyingSet, (1 : underlyingSet) * a = a
  mul_one : ∀ a : underlyingSet, a * (1 : underlyingSet) = a

attribute [instance] UnitalMagma.mul UnitalMagma.one

namespace UnitalMagma

/-- Morphisms preserve multiplication and the unit. -/
@[ext]
structure Hom (A B : UnitalMagma.{u}) where
  toFun : A.underlyingSet → B.underlyingSet
  map_mul : ∀ x y, toFun (x * y) = toFun x * toFun y
  map_one : toFun (1 : A.underlyingSet) = (1 : B.underlyingSet)

instance : Category UnitalMagma.{u} where
  Hom := Hom
  id A :=
    { toFun := id
      map_mul := by intro x y; rfl
      map_one := rfl }
  comp {A B C} f g :=
    { toFun := g.toFun ∘ f.toFun
      map_mul := by
        intro x y
        simp [f.map_mul, g.map_mul]
      map_one := by simp [f.map_one, g.map_one] }

/-- Forgetful to `MagmaCat`. -/
def toMagmaCatFunctor : UnitalMagma.{u} ⥤ MagmaCat.{u} where
  obj A := MagmaCat.of A.underlyingSet
  map {A B} f := MagmaCat.ofHom
    { toFun := f.toFun
      map_mul' := f.map_mul }

end UnitalMagma

/-- A unital magma with two-sided inverse equations. -/
structure UnitalMagmaWithInv where
  toUnitalMagma : UnitalMagma.{u}
  inv : toUnitalMagma.underlyingSet → toUnitalMagma.underlyingSet
  mul_inv : ∀ x : toUnitalMagma.underlyingSet, x * inv x = 1
  inv_mul : ∀ x : toUnitalMagma.underlyingSet, inv x * x = 1

namespace UnitalMagmaWithInv

/-- Morphisms preserve multiplication, the chosen unit, and inverse. -/
@[ext]
structure Hom (A B : UnitalMagmaWithInv.{u}) where
  toHom : A.toUnitalMagma ⟶ B.toUnitalMagma
  map_inv : ∀ x : A.toUnitalMagma.underlyingSet,
    toHom.toFun (A.inv x) = B.inv (toHom.toFun x)

instance : Category UnitalMagmaWithInv.{u} where
  Hom := Hom
  id A :=
    { toHom := 𝟙 A.toUnitalMagma
      map_inv := by intro x; rfl }
  comp {A B C} f g :=
    { toHom := f.toHom ≫ g.toHom
      map_inv := by
        intro x
        change g.toHom.toFun (f.toHom.toFun (A.inv x)) = _
        rw [f.map_inv, g.map_inv]
        rfl }

 /-- Forgetful to the selected unital-magma host. -/
def toUnitalMagmaFunctor : UnitalMagmaWithInv.{u} ⥤ UnitalMagma.{u} where
  obj A := A.toUnitalMagma
  map {A B} f := f.toHom

end UnitalMagmaWithInv

/-- Operation-role wrapper for the additive presentation of a magma. -/
structure AdditiveMagma where
  toMagma : MagmaCat.{u}

namespace AdditiveMagma

abbrev Hom (A B : AdditiveMagma.{u}) := A.toMagma ⟶ B.toMagma

instance : Category AdditiveMagma.{u} where
  Hom := Hom
  id A := 𝟙 A.toMagma
  comp f g := f ≫ g

def toMagmaCatFunctor : AdditiveMagma.{u} ⥤ MagmaCat.{u} where
  obj A := A.toMagma
  map f := f

end AdditiveMagma

/-- Operation-role wrapper for the multiplicative presentation of a magma. -/
structure MultiplicativeMagma where
  toMagma : MagmaCat.{u}

namespace MultiplicativeMagma

abbrev Hom (A B : MultiplicativeMagma.{u}) := A.toMagma ⟶ B.toMagma

instance : Category MultiplicativeMagma.{u} where
  Hom := Hom
  id A := 𝟙 A.toMagma
  comp f g := f ≫ g

def toMagmaCatFunctor : MultiplicativeMagma.{u} ⥤ MagmaCat.{u} where
  obj A := A.toMagma
  map f := f

end MultiplicativeMagma

/-- Associative classifier. -/
noncomputable def associative : Classifier Magmas where
  total := Cat.of Semigrp.{u}
  forget := (forget₂ Semigrp MagmaCat).toCatHom

/-- Commutative classifier (property: full subcategory). -/
noncomputable def commutative : Classifier Magmas where
  total := Cat.of CommMagmaCat.{u}
  forget := (ObjectProperty.ι (C := MagmaCat.{u}) IsCommutativeMagma).toCatHom

/-- Unital classifier: unit-preserving morphisms (structure, not full). -/
noncomputable def unital : Classifier Magmas where
  total := Cat.of UnitalMagma.{u}
  forget := UnitalMagma.toMagmaCatFunctor.toCatHom

/-- The named host category for inverse laws. -/
noncomputable def UnitalMagmas : ObjCat := unital.total

/-- Inverse classifier on unital magmas, with both group inverse equations. -/
noncomputable def inverse : Classifier unital.total where
  total := Cat.of UnitalMagmaWithInv.{u}
  forget := UnitalMagmaWithInv.toUnitalMagmaFunctor.toCatHom

/-- Magmas.Additive retains the operation role in its categorical objects. -/
noncomputable def additive : Classifier Magmas where
  total := Cat.of AdditiveMagma.{u}
  forget := AdditiveMagma.toMagmaCatFunctor.toCatHom

/-- Magmas.Multiplicative retains the operation role in its categorical objects. -/
noncomputable def multiplicative : Classifier Magmas where
  total := Cat.of MultiplicativeMagma.{u}
  forget := MultiplicativeMagma.toMagmaCatFunctor.toCatHom

def Magmas : ObjCat.{u + 1, u} := Foundation.Mathlib.Magmas
def Semigroups : ObjCat.{u + 1, u} := Cat.of Semigrp.{u}
def Monoids : ObjCat.{u + 1, u} := Cat.of MonCat.{u}
def Groups : ObjCat.{u + 1, u} := Cat.of GrpCat.{u}
def AdditiveMagmas : ObjCat.{u + 1, u} := Cat.of AddMagmaCat.{u}
def AdditiveSemigroups : ObjCat.{u + 1, u} := Cat.of AddSemigrp.{u}
def AdditiveMonoids : ObjCat.{u + 1, u} := Cat.of AddMonCat.{u}
def AdditiveGroups : ObjCat.{u + 1, u} := Cat.of AddGrpCat.{u}

/-! ## The operation roles (`Def. 12.2`)

`Role := {add, mul}` is the discrete two-point category and the role-decorated category of magmas
is `Role × Mag`. Its two components are `AddMag` and `MulMag`: each is **equivalent** to `MagmaCat`
by a proved equivalence, and neither is *equal* to it. The distinction is the source's, not a
presentational one — a ring's two operations live on one carrier with structurally different
multiplications, so the decoration is a label on a copy and is never an equation relating the two
operations nor a law that one of them satisfies. -/

/-- The two operation roles of `Def. 12.2`. -/
inductive Role where
  | add
  | mul

/-- The role decoration `Role := {add, mul}_disc` of `Def. 12.2`, as a discrete category. -/
noncomputable abbrev roleCategory : ObjCat.{0, 0} := Cat.of (Discrete Role)

/-- `AddMag` (`Def. 12.2`): the additive role component of `Role × Mag`, a category in its own
right. -/
noncomputable abbrev AddMag : ObjCat.{u + 1, u} := Cat.of AdditiveMagma.{u}

/-- `MulMag` (`Def. 12.2`): the multiplicative role component of `Role × Mag`. -/
noncomputable abbrev MulMag : ObjCat.{u + 1, u} := Cat.of MultiplicativeMagma.{u}

/-- The object of `AddMag` attached to a magma: the same operation, role-labelled `add`. -/
def addMagOf (M : MagmaCat.{u}) : AdditiveMagma.{u} := ⟨M⟩

/-- The object of `MulMag` attached to a magma: the same operation, role-labelled `mul`. -/
def mulMagOf (M : MagmaCat.{u}) : MultiplicativeMagma.{u} := ⟨M⟩

instance : AdditiveMagma.toMagmaCatFunctor.{u}.Faithful where
  map_injective := fun h => h

instance : AdditiveMagma.toMagmaCatFunctor.{u}.Full where
  map_surjective := fun φ => ⟨φ, rfl⟩

instance : AdditiveMagma.toMagmaCatFunctor.{u}.EssSurj where
  mem_essImage M := ⟨addMagOf M, ⟨Iso.refl M⟩⟩

instance : AdditiveMagma.toMagmaCatFunctor.{u}.IsEquivalence where

instance : MultiplicativeMagma.toMagmaCatFunctor.{u}.Faithful where
  map_injective := fun h => h

instance : MultiplicativeMagma.toMagmaCatFunctor.{u}.Full where
  map_surjective := fun φ => ⟨φ, rfl⟩

instance : MultiplicativeMagma.toMagmaCatFunctor.{u}.EssSurj where
  mem_essImage M := ⟨mulMagOf M, ⟨Iso.refl M⟩⟩

instance : MultiplicativeMagma.toMagmaCatFunctor.{u}.IsEquivalence where

/-- **`AddMag ≌ MagmaCat`**: the additive role component is equivalent to the undecorated operation
theory, by a proved equivalence (both directions, and both composites). -/
noncomputable def addMagEquivMagmaCat : AddMag.{u} ≌ MagmaCat.{u} :=
  AdditiveMagma.toMagmaCatFunctor.asEquivalence

/-- **`MulMag ≌ MagmaCat`**: the multiplicative role component, by a proved equivalence. -/
noncomputable def mulMagEquivMagmaCat : MulMag.{u} ≌ MagmaCat.{u} :=
  MultiplicativeMagma.toMagmaCatFunctor.asEquivalence

/-- The additive role component of a ring's carrier: the ring's *addition* as the operation. -/
noncomputable def AddMag.ofRing (R : RingCat.{u}) : AdditiveMagma.{u} :=
  ⟨MagmaCat.of (Multiplicative R)⟩

/-- The multiplicative role component of a ring's carrier: the ring's *multiplication*. -/
noncomputable def MulMag.ofRing (R : RingCat.{u}) : MultiplicativeMagma.{u} :=
  ⟨MagmaCat.of R⟩

/-! ## The inverse classifier, hosted on monoids (research D3, `Def. 12.1`) -/

/-- **Uniqueness of a two-sided inverse in a monoid**: if `y` inverts `x` on the right and `z`
inverts `x` on the left then `y = z`. This single monoid-theoretic fact is the whole content of
`𝐆𝐫𝐩 → 𝐌𝐨𝐧` being fully faithful, and it is why the inverse is a *property* once the host is
`Mon` while it is *structure* over unital magmas (D3). -/
theorem inv_unique {M : Type u} [Monoid M] {x y z : M} (hy : x * y = 1) (hz : z * x = 1) :
    y = z := by
  calc y = 1 * y := (one_mul y).symm
    _ = (z * x) * y := by rw [hz]
    _ = z * (x * y) := mul_assoc z x y
    _ = z * 1 := by rw [hy]
    _ = z := mul_one z

/-- A monoid homomorphism between groups preserves inverses — by uniqueness of inverse in the
target monoid, not by an extra hypothesis. This is what the forgetful `𝐆𝐫𝐩 → 𝐌𝐨𝐧` forgets and
still sees. -/
theorem map_inv_of_monoidHom {G H : Type u} [Group G] [Group H] (f : G →* H) (x : G) :
    f x⁻¹ = (f x)⁻¹ := by
  refine inv_unique ?_ (inv_mul_cancel (f x))
  rw [← map_mul, mul_inv_cancel, map_one]

/-- **The inverse classifier, hosted on monoids** (`Def. 12.1`, research D3): the host is `Mon`,
the total object the category of groups, and the classifying 1-morphism the forgetful
`𝐆𝐫𝐩 → 𝐌𝐨𝐧`. The two inverse diagrams are imposed on a monoid, the host on which they are a
property. -/
noncomputable def inverseOnMonoids : Classifier Monoids.{u} where
  total := Cat.of GrpCat.{u}
  forget := (forget₂ GrpCat.{u} MonCat.{u}).toCatHom

/-- The forgetful `𝐆𝐫𝐩 → 𝐌𝐨𝐧` is faithful: a group morphism is its own underlying function. -/
theorem grpToMon_faithful : (forget₂ GrpCat.{u} MonCat.{u}).Faithful where
  map_injective {G H} f g h := by
    refine GrpCat.hom_ext (MonoidHom.ext fun x => ?_)
    have hx := congrFun (congrArg
      (fun φ : (forget₂ GrpCat.{u} MonCat.{u}).obj G ⟶ (forget₂ GrpCat.{u} MonCat.{u}).obj H =>
        (φ : (forget₂ GrpCat.{u} MonCat.{u}).obj G → (forget₂ GrpCat.{u} MonCat.{u}).obj H)) h) x
    exact hx

/-- **The forgetful `𝐆𝐫𝐩 → 𝐌𝐨𝐧` is full**: every monoid homomorphism between groups is a group
homomorphism, because it preserves the inverse (`map_inv_of_monoidHom`) and inverses in a monoid
are unique (`inv_unique`). -/
theorem grpToMon_full : (forget₂ GrpCat.{u} MonCat.{u}).Full where
  map_surjective φ :=
    ⟨GrpCat.ofHom φ.hom, MonCat.ofHom_hom φ⟩

/-- **The inverse classifier on monoids is a property classifier** (`Def. 6.2`): its fibre over a
monoid is the truth value "the inverse equations hold", carried by the full-and-faithful forgetful
functor whose essential image is replete. -/
theorem inverseOnMonoids_isProperty : inverseOnMonoids.{u}.IsProperty :=
  ⟨grpToMon_full, grpToMon_faithful,
    inferInstanceAs ((Classifier.forgetFunctor inverseOnMonoids.{u}).essImage
      |>.IsClosedUnderIsomorphisms)⟩

end LeanCategories.Algebra
