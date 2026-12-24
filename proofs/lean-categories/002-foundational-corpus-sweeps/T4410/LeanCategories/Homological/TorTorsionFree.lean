/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Homological.TorExercise3A2
public import LeanCategories.Homological.TorFreeResolution

@[expose] public section

/-!
# `Tor₁(A, B) = 0` for a torsion-free abelian group `A`

`TorExercise3A2` proves that `A` is torsion-free exactly when `Tor₁(A, B) = 0` for all `B`. This
file states one direction for the objects of `ModuleCat ℤ` that `TorFreeResolution` uses, without
the hypothesis that `A` is finitely generated.
-/

open CategoryTheory Limits

namespace LeanCategories.Homological.TorTorsionFree

/-- For a torsion-free abelian group `A`, finitely generated or not, `Tor₁(A, B) = 0` for every
abelian group `B`. -/
theorem isZero_torOne_of_torsionFree (A : Type) [AddCommGroup A] [Module ℤ A]
    [Module.IsTorsionFree ℤ A] (B : ModuleCat.{0} ℤ) :
    IsZero (TorFreeResolution.torOne (ModuleCat.of ℤ A) B) := by --[
  obtain rfl : ‹Module ℤ A› = AddCommGroup.toIntModule A := Subsingleton.elim _ _
  have hB : B = @ModuleCat.of ℤ _ B _ (AddCommGroup.toIntModule B) := by
    obtain ⟨B⟩ := B
    congr 1
    exact Subsingleton.elim _ _
  rw [hB]
  have := (TorExercise3A2.isTorsionFree_iff_forall_subsingleton_torOne A).mp inferInstance B
  exact ModuleCat.isZero_of_subsingleton _
--]

/-- The rational numbers are torsion-free and not finitely generated. -/
theorem isZero_torOne_rat (B : ModuleCat.{0} ℤ) :
    IsZero (TorFreeResolution.torOne (ModuleCat.of ℤ ℚ) B) := by --[
  exact isZero_torOne_of_torsionFree ℚ B
--]

end LeanCategories.Homological.TorTorsionFree
