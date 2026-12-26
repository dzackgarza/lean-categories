/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The inverse at `f x` is `x`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The inverse at `f x` is `x`. -/
theorem totalInverse_comp_self [Fintype X] [DecidableEq Y] (f : X ↪ Y) : totalInverse f ∘ f =
    Sum.inl := by
  funext x
  rw [Function.comp_apply, totalInverse, dite_eq_left ⟨x, Finset.mem_univ x, rfl⟩,
    Sum.inl.injEq, Finset.choose_eq_iff]
  exact ⟨Finset.mem_univ x, rfl⟩

end LeanCategories.Foundation.MonoSets
