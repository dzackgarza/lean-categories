/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

A finite subset is determined by its indicator function.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- A finite subset is determined by its indicator function. -/
theorem indicator_injective [DecidableEq X] : Function.Injective (indicator : Finset X → _) := by
  intro A B h
  apply Finset.ext
  intro x
  have hx : (if x ∈ A then (1 : Fin 2) else 0) = if x ∈ B then (1 : Fin 2) else 0 :=
    congrFun h x
  by_cases hA : x ∈ A
  · rw [ite_eq_left hA] at hx
    by_cases hB : x ∈ B
    · simp [hA, hB]
    · rw [ite_eq_right hB] at hx
      exact absurd hx (by decide)
  · rw [ite_eq_right hA] at hx
    by_cases hB : x ∈ B
    · rw [ite_eq_left hB] at hx
      exact absurd hx.symm (by decide)
    · simp [hA, hB]

end LeanCategories.Foundation.MonoSets
