/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The partial inverse sends `y` to `x` exactly when `f x = y`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The partial inverse sends `y` to `x` exactly when `f x = y`. -/
theorem mem_dagger {f : X ↪ Y} {x : X} {y : Y} : x ∈ dagger f y ↔ f x = y := by
  simp only [dagger, Part.mem_mk_iff]
  constructor
  · rintro ⟨h, rfl⟩
    exact h.choose_spec
  · intro hxy
    let h : ∃ x, f x = y := ⟨x, hxy⟩
    exact ⟨h, f.injective (h.choose_spec.trans hxy.symm)⟩

end LeanCategories.Foundation.MonoSets
