/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

The composite of two injections is the injection of the composite function.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The composite of two injections is the injection of the composite function. -/
theorem injection_comp {X Y Z : Type u} (f : X → Y) (g : Y → Z) (hf) (hg) :
    injection f hf ≫ injection g hg = injection (g ∘ f) (hg.comp hf) := by
  rfl

end LeanCategories.Foundation.MonoSets
