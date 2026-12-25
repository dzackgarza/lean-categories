/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The indicator function of the image of `A`, restricted along the injection, is the indicator
function of `A`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The indicator function of the image of `A`, restricted along the injection, is the indicator
function of `A`. -/
theorem indicator_map [DecidableEq X] [DecidableEq Y] (f : X ↪ Y) (A : Finset X) :
    indicator (A.map f) ∘ f = indicator A := by
  funext x
  simp [indicator, Finset.mem_map']

end LeanCategories.Foundation.MonoSets
