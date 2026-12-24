/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Quandle
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Set.Image

@[expose] public section

/-!
# A direct image and a refused map for dihedral quandles

The map `x ↦ 2 * x` of the dihedral quandle of ℤ/3 sends the subset `{0, 1}` to `{0, 2}`.
In the dihedral quandle of ℤ/4 one has `0 ◃ 2 = 2` and `1 ◃ 2 = 0`; hence the permutation that
exchanges 0 and 1 and fixes 2 and 3 is not a morphism.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.Construction

open Quandles

/-- Multiplication by 2 as an endomorphism of the dihedral quandle of ℤ/3. -/
def doubleThree : Quandle.Dihedral 3 →◃ Quandle.Dihedral 3 where
  toFun := (fun x => 2 * x : ZMod 3 → ZMod 3)
  map_act' := by --P
    exact fun {x y} => (by decide : ∀ x y : ZMod 3, 2 * (2 * x - y) = 2 * (2 * x) - 2 * y) x y
  --E

/-- The direct image of `{0, 1}` under `x ↦ 2 * x` is `{0, 2}`. -/
theorem doubleThree_image :
    Set.image (α := ZMod 3) (β := ZMod 3) doubleThree {0, 1} = {0, 2} := by --P
  exact Set.image_pair (α := ZMod 3) (β := ZMod 3) doubleThree 0 1
--E

/-- No endomorphism of the dihedral quandle of ℤ/4 exchanges 0 and 1 and fixes 2 and 3. -/
theorem dihedral_four_exchange_refused :
    ¬ ∃ f : Quandle.Dihedral 4 →◃ Quandle.Dihedral 4,
      f (0 : ZMod 4) = (1 : ZMod 4) ∧ f (1 : ZMod 4) = (0 : ZMod 4) ∧
        f (2 : ZMod 4) = (2 : ZMod 4) ∧ f (3 : ZMod 4) = (3 : ZMod 4) := by --P
  rintro ⟨f, h0, -, h2, -⟩
  have h := f.map_act' (x := (0 : ZMod 4)) (y := (2 : ZMod 4))
  change f (2 : ZMod 4) = (f (0 : ZMod 4)) ◃ (f (2 : ZMod 4)) at h
  rw [h0, h2] at h
  exact absurd h (by decide : ¬ ((2 : ZMod 4) = 2 * 1 - 2))
--E

end CasCatalogue.Independent.FullExtensionTrials.Construction
