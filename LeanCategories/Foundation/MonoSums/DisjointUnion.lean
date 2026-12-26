/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSums.Basic
public import LeanCategories.Foundation.MonoSets.HomInjective

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The statement `disjointUnion`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

def disjointUnion : MonoSetCat.{u} × MonoSetCat.{u} ⥤ MonoSetCat.{u} where
  obj P := of (P.1.obj ⊕ P.2.obj)
  map f := injection (Sum.map f.1.hom f.2.hom) ((hom_injective f.1).sumMap (hom_injective f.2))
  map_id _ := by
    apply WideSubcategory.hom_ext
    apply TypeCat.homEquiv.injective
    funext x
    cases x <;> rfl
  map_comp _ _ := by
    apply WideSubcategory.hom_ext
    apply TypeCat.homEquiv.injective
    funext x
    cases x <;> rfl

def left (X Y : MonoSetCat.{u}) : X ⟶ disjointUnion.obj (X, Y) := injection Sum.inl
    Sum.inl_injective

def right (X Y : MonoSetCat.{u}) : Y ⟶ disjointUnion.obj (X, Y) := injection Sum.inr
    Sum.inr_injective

end LeanCategories.Foundation.MonoSets
