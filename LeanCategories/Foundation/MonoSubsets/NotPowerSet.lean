/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The finite subsets of `ℕ` are not all subsets of `ℕ`: the first set is countable and the second is
not.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The finite subsets of `ℕ` are not all subsets of `ℕ`: the first set is countable and the second
is not. -/
theorem not_power_set : IsEmpty ((Σ k, Set.powersetCard ℕ k) ≃ Set ℕ) := by
  refine ⟨fun e => ?_⟩
  have h₁ : Countable (Σ k, Set.powersetCard ℕ k) :=
    (Equiv.countable_iff (sizeDecomposition ℕ)).mpr inferInstance
  have h₂ : Countable (Set ℕ) := (Equiv.countable_iff e).mp h₁
  have h₃ : Cardinal.mk (Set ℕ) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.mpr h₂
  have h₄ : Cardinal.aleph0 < Cardinal.mk (Set ℕ) := by
    rw [Cardinal.mk_set, Cardinal.mk_nat]
    exact Cardinal.cantor Cardinal.aleph0
  exact not_le_of_gt h₄ h₃

end LeanCategories.Foundation.MonoSets
