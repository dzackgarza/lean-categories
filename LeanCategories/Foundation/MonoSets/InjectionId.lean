/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

The identity function gives the identity morphism.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The identity function gives the identity morphism. -/
theorem injection_id (X : Type u) : injection id Function.injective_id = 𝟙 (of X) := by
  rfl

end LeanCategories.Foundation.MonoSets
