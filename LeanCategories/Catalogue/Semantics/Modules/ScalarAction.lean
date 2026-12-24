/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
public import Mathlib.Algebra.Category.Ring.Basic
public import Mathlib.Data.ZMod.Basic

@[expose] public section

/-!
# The scalar action of a module in a larger universe

For a ring `R` in universe `u` and an `R`-module `M` in universe `max u v` the scalar action is a
map of sets `R × M → M`. The sets `R × M` and `M` must lie in the same universe, so `M` cannot lie
in a universe below that of `R`. The action commutes with linear maps and with restriction of
scalars.
-/

open CategoryTheory

namespace CasCatalogue.Modules.ScalarAction

universe v u

/-- The scalar action `R × M → M`, `(r, m) ↦ r • m`. -/
def scalarAction (R : RingCat.{u}) (M : ModuleCat.{max u v} R) :
    (R × M : Type (max u v)) ⟶ (M : Type (max u v)) :=
  TypeCat.ofHom fun p => p.1 • p.2

/-- The value is the action of the module, given by `ModuleCat.smul`. -/
theorem scalarAction_apply (R : RingCat.{u}) (M : ModuleCat.{max u v} R) (r : R) (m : M) :
    scalarAction.{v} R M (r, m) = (M.smul r).asHom m := by
  rfl

/-- Linear maps commute with the scalar action. -/
theorem scalarAction_natural (R : RingCat.{u}) (M N : ModuleCat.{max u v} R) (f : M ⟶ N) :
    scalarAction.{v} R M ≫ TypeCat.ofHom f.hom =
      TypeCat.ofHom (Prod.map id f.hom) ≫ scalarAction.{v} R N := by
  ext p
  exact map_smul f.hom p.1 p.2

/-- After restriction of scalars along `φ : R ⟶ S` the element `r` acts as `φ r`. -/
theorem scalarAction_restrictScalars {R S : RingCat.{u}} (φ : R ⟶ S)
    (N : ModuleCat.{max u v} S) (r : R) (n : N) :
    scalarAction.{v} R ((ModuleCat.restrictScalars φ.hom).obj N) (r, n) =
      scalarAction.{v} S N (φ.hom r, n) := by
  rfl

/-- The scalar action of a product is the product of the scalar actions. -/
theorem scalarAction_mul (R : RingCat.{u}) (M : ModuleCat.{max u v} R) (r s : R) (m : M) :
    scalarAction.{v} R M (r * s, m) =
      scalarAction.{v} R M (r, scalarAction.{v} R M (s, m)) := by
  exact mul_smul r s m

/-- A module in universe 1 over the ring `ℤ` in universe 0: in `ℤ/5` one has `7 • 3 = 1`. -/
theorem value_residue_five :
    scalarAction.{1} (RingCat.of ℤ) (ModuleCat.of ℤ (ULift.{1} (ZMod 5))) (7, ⟨3⟩) = ⟨1⟩ := by
  exact congrArg ULift.up (by decide : (7 : ℤ) • (3 : ZMod 5) = 1)

end CasCatalogue.Modules.ScalarAction
