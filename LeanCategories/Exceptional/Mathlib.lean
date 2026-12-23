/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Category.Semigrp.Basic
public import Mathlib.Algebra.Field.Defs
public import Mathlib.CategoryTheory.Category.Cat
public import Mathlib.CategoryTheory.ConcreteCategory.Basic
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
public import Mathlib.CategoryTheory.Types.Basic
public import LeanCategories.Algebra.Concrete.Magmas
public import LeanCategories.Foundation.Mathlib

@[expose] public section

/-!
# Exceptional hosts

* `MagmasWithTwoOperations` — categorical pullback of the underlying types
  `MagmaCat ×_{Type} AddMagmaCat` (two operations on one underlying set up to
  the structural isomorphism). Not the cartesian product of two magma categories.
* `distributive` — full subcategory of that pullback where the transported
  operations satisfy left and right distributivity.
* `Crystals` — combinatorial crystals as types with Kashiwara operators.
-/

namespace LeanCategories.Exceptional.Mathlib

open CategoryTheory CategoryTheory.Limits
open LeanCategories LeanCategories.Algebra
open LeanCategories.Foundation.Mathlib

universe u

set_option linter.checkUnivs false

/-- Forgetful functors used for the two-operation pullback. -/
noncomputable abbrev magmaForget : MagmaCat.{u} ⥤ Type u := forget MagmaCat.{u}

/-- The underlying type of the additive factor of a two-operation host. -/
noncomputable abbrev additiveMagmaForget : AddMagmaCat.{u} ⥤ Type u := forget AddMagmaCat.{u}

/-- A multiplicative magma and an additive magma over one identified carrier. -/
noncomputable def MagmasWithTwoOperations : ObjCat.{u + 1, u} :=
  Cat.of (CategoricalPullback magmaForget additiveMagmaForget)

/-- The first, multiplicative magma projection. -/
noncomputable def multiplicativePort : MagmasWithTwoOperations ⟶ Algebra.Magmas :=
  (CategoricalPullback.π₁ magmaForget additiveMagmaForget).toCatHom

/-- The second, additive magma projection. -/
noncomputable def additivePort : MagmasWithTwoOperations ⟶ AdditiveMagmas :=
  (CategoricalPullback.π₂ magmaForget additiveMagmaForget).toCatHom

/-- The pullback's structural isomorphism between its two carrier projections. -/
noncomputable def projectionCarrierComparison :
    (multiplicativePort.toFunctor ⋙ magmaForget) ≅
      (additivePort.toFunctor ⋙ additiveMagmaForget) :=
  NatIso.ofComponents (fun x => x.iso) (fun f => f.w)

/-- Transport the additive operation onto the first factor's underlying set. -/
noncomputable def addOnFst (x : CategoricalPullback magmaForget additiveMagmaForget) :
    x.fst → x.fst → x.fst := fun a b =>
  x.iso.inv (x.iso.hom a + x.iso.hom b)

/-- Left and right distributivity of `*` over the transported `+`. -/
def IsDistributive (x : CategoricalPullback magmaForget additiveMagmaForget) : Prop :=
  (∀ a b c : x.fst,
      a * addOnFst x b c = addOnFst x (a * b) (a * c)) ∧
    (∀ a b c : x.fst,
      addOnFst x b c * a = addOnFst x (b * a) (c * a))

/-- Distributive two-operation objects as a full subcategory of the pullback. -/
abbrev DistributiveTwoOpCat : Type (u + 1) :=
  ObjectProperty.FullSubcategory
    (C := CategoricalPullback magmaForget additiveMagmaForget) IsDistributive

/-- Distributivity classifier on `MagmasWithTwoOperations`. -/
noncomputable def distributive : Classifier MagmasWithTwoOperations where
  total := Cat.of DistributiveTwoOpCat.{u}
  forget :=
    (ObjectProperty.ι
        (C := CategoricalPullback magmaForget additiveMagmaForget) IsDistributive).toCatHom

/-- The two operations carried by this object form a division ring.
This is a property classifier on the two-operation host. It is **not** Magmas.Inverse. -/
def IsDivisionRingUnderlyingSet
    (x : CategoricalPullback magmaForget additiveMagmaForget) : Prop :=
  let mulOnFst : x.fst → x.fst → x.fst := (· * ·)
  ∃ D : DivisionRing x.fst,
    let _ : DivisionRing x.fst := D
    (∀ a b : x.fst, a + b = addOnFst x a b) ∧
      ∀ a b : x.fst, a * b = mulOnFst a b

abbrev DivisionTwoOpCat : Type (u + 1) :=
  ObjectProperty.FullSubcategory
    (C := CategoricalPullback magmaForget additiveMagmaForget) IsDivisionRingUnderlyingSet

/-- Division classifier on `MagmasWithTwoOperations` (host for Rings.Division). -/
noncomputable def division : Classifier MagmasWithTwoOperations where
  total := Cat.of DivisionTwoOpCat.{u}
  forget :=
    (ObjectProperty.ι
        (C := CategoricalPullback magmaForget additiveMagmaForget) IsDivisionRingUnderlyingSet).toCatHom

/-- Combinatorial crystal: underlying set with Kashiwara operators. -/
structure Crystal where
  underlyingSet : Type u
  e : ℕ → underlyingSet → Option underlyingSet
  f : ℕ → underlyingSet → Option underlyingSet

namespace Crystal

/-- Morphisms are functions commuting with `e` and `f`. -/
@[ext]
structure Hom (X Y : Crystal.{u}) where
  toFun : X.underlyingSet → Y.underlyingSet
  map_e : ∀ i x, (X.e i x).map toFun = Y.e i (toFun x)
  map_f : ∀ i x, (X.f i x).map toFun = Y.f i (toFun x)

instance : Category Crystal.{u} where
  Hom := Hom
  id X :=
    { toFun := id
      map_e := by
        intro i x
        simp [Option.map_id]
      map_f := by
        intro i x
        simp [Option.map_id] }
  comp {X Y Z} f g :=
    { toFun := g.toFun ∘ f.toFun
      map_e := by
        intro i x
        calc
          Option.map (g.toFun ∘ f.toFun) (X.e i x)
              = Option.map g.toFun (Option.map f.toFun (X.e i x)) :=
                (Option.map_map g.toFun f.toFun (X.e i x)).symm
          _ = Option.map g.toFun (Y.e i (f.toFun x)) := by rw [f.map_e]
          _ = Z.e i (g.toFun (f.toFun x)) := g.map_e i (f.toFun x)
      map_f := by
        intro i x
        calc
          Option.map (g.toFun ∘ f.toFun) (X.f i x)
              = Option.map g.toFun (Option.map f.toFun (X.f i x)) :=
                (Option.map_map g.toFun f.toFun (X.f i x)).symm
          _ = Option.map g.toFun (Y.f i (f.toFun x)) := by rw [f.map_f]
          _ = Z.f i (g.toFun (f.toFun x)) := g.map_f i (f.toFun x) }

/-- Forgetful Crystal → Type. -/
def forgetFunctor : Crystal.{u} ⥤ Type u where
  obj X := X.underlyingSet
  map {X Y} f := TypeCat.ofHom f.toFun

end Crystal

/-- Crystals category. -/
def Crystals : ObjCat.{u + 1, u} := Cat.of Crystal.{u}

/-- Crystals → Sets. -/
noncomputable def crystalsToSets : Crystals ⟶ Sets :=
  Crystal.forgetFunctor.toCatHom

end LeanCategories.Exceptional.Mathlib
