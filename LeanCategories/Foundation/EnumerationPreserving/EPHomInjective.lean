module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

A map that preserves positions is injective.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- A map that preserves positions is injective. -/
theorem EPHom.injective {X Y : EPSet} (f : X ⟶ Y) : Function.Injective f.toFun := by
  intro x y hxy
  apply X.ranked.indexOf_injective
  rw [← f.indexOf_toFun x, ← f.indexOf_toFun y, hxy]

end LeanCategories.Foundation
