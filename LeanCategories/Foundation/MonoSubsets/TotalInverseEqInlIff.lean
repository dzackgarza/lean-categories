/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The value at `y` is the element `x` exactly when `f x = y`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The value at `y` is the element `x` exactly when `f x = y`. -/
theorem totalInverse_eq_inl_iff [Fintype X] [DecidableEq Y] {f : X ↪ Y} {x : X} {y : Y} :
    totalInverse f y = Sum.inl x ↔ f x = y := by
  by_cases h : ∃ z ∈ (Finset.univ : Finset X), f z = y
  · rw [totalInverse, dite_eq_left h, Sum.inl.injEq, Finset.choose_eq_iff]
    exact ⟨fun hh => hh.2, fun hh => ⟨Finset.mem_univ x, hh⟩⟩
  · rw [totalInverse, dite_eq_right h]
    constructor
    · intro hh
      cases hh
    · intro hfx
      exact absurd ⟨x, Finset.mem_univ x, hfx⟩ h

end LeanCategories.Foundation.MonoSets
