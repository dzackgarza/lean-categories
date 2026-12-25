module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

Between two objects there is at most one map.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- Between two objects there is at most one map. -/
instance (X Y : EPSet) : Subsingleton (X ⟶ Y) := by
  constructor
  intro f g
  rcases f with ⟨ff, hf⟩
  rcases g with ⟨fg, hg⟩
  have h : ff = fg := by
    funext x
    apply Y.ranked.indexOf_injective
    rw [hf x, hg x]
  cases h
  rfl

end LeanCategories.Foundation
