/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Quandle

@[expose] public section

/-!
# The trivial quandle of a set

On every set `X` the operation `x ◃ y = y` is a quandle. Every map of sets respects it, so the
morphisms of trivial quandles are the maps of sets. The conjugation quandle of an abelian group has
the same operation.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.Construction

open Quandles

/-- The set `X` with the operation `x ◃ y = y`. -/
def TrivialQuandle (X : Type u) : Type u := X

instance (X : Type u) : Quandle (TrivialQuandle X) where
  act _ y := y
  invAct _ y := y
  self_distrib := rfl
  left_inv _ _ := rfl
  right_inv _ _ := rfl
  fix := rfl

/-- The operation is the second projection. -/
theorem trivial_act {X : Type u} (x y : TrivialQuandle X) : x ◃ y = y := by
  rfl

/-- A map of sets as a morphism of the trivial quandles. -/
def trivialMap {X : Type u} {Y : Type v} (f : X → Y) :
    TrivialQuandle X →◃ TrivialQuandle Y where
  toFun := f
  map_act' := by
    intros
    rfl

/-- The identity gives the identity. -/
theorem trivialMap_id (X : Type u) :
    trivialMap (id : X → X) = ShelfHom.id (TrivialQuandle X) := by
  rfl

/-- A composite gives the composite. -/
theorem trivialMap_comp {X : Type u} {Y : Type v} {Z : Type w} (g : Y → Z) (f : X → Y) :
    trivialMap (g ∘ f) = (trivialMap g).comp (trivialMap f) := by
  rfl

/-- Every morphism of trivial quandles comes from exactly one map of sets. -/
theorem trivialMap_bijective (X : Type u) (Y : Type v) :
    Function.Bijective (trivialMap : (X → Y) → (TrivialQuandle X →◃ TrivialQuandle Y)) := by
  constructor
  · intro f g h
    exact congrArg ShelfHom.toFun h
  · intro f
    exact ⟨f.toFun, rfl⟩

/-- In the conjugation quandle of an abelian group `x ◃ y = y`. -/
theorem conj_act_of_comm {G : Type u} [CommGroup G] (x y : Quandle.Conj G) : x ◃ y = y := by
  rw [Quandle.conj_act_eq_conj, mul_comm, inv_mul_cancel_left]

end CasCatalogue.Independent.FullExtensionTrials.Construction
