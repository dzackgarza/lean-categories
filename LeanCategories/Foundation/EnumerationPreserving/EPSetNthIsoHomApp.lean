module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

The isomorphism sends a position to the element there.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The isomorphism sends a position to the element there. -/
theorem EPSet.nthIso_hom_app (X : EPSet) (k : ℕ) (h : X.ranked.realized k) :
    EPSet.nthIso.hom.app X ⟨k, h⟩ = X.ranked.nth k h := by
  rfl

end LeanCategories.Foundation
