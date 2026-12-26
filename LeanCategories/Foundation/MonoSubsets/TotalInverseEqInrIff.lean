/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The value at `y` is the added element exactly when `y` is not in the image.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The value at `y` is the added element exactly when `y` is not in the image. -/
theorem totalInverse_eq_inr_iff [Fintype X] [DecidableEq Y] {f : X ↪ Y} {y : Y} :
    totalInverse f y = Sum.inr 0 ↔ y ∉ Set.range f := by
  constructor
  · rintro h hy
    obtain ⟨x, hx⟩ := hy
    have h' : ∃ x ∈ (Finset.univ : Finset X), f x = y := ⟨x, Finset.mem_univ x, hx⟩
    simp only [totalInverse, dite_eq_left h'] at h
    exact absurd h (by simp)
  · intro hy
    have h' : ¬ ∃ x ∈ (Finset.univ : Finset X), f x = y := by
      rintro ⟨x, -, hx⟩
      exact hy ⟨x, hx⟩
    simp only [totalInverse, dite_eq_right h']

end LeanCategories.Foundation.MonoSets
