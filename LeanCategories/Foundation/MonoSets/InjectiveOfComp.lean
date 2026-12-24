/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

If `g ∘ f` is injective, then `f` is injective.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- If `g ∘ f` is injective, then `f` is injective. -/
theorem injective_of_comp {X Y Z : Type u} {f : X → Y} {g : Y → Z} :
    Function.Injective (g ∘ f) → Function.Injective f := by
  exact Function.Injective.of_comp

end LeanCategories.Foundation.MonoSets
