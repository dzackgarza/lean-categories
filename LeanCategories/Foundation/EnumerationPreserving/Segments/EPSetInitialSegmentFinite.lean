module

public import LeanCategories.Foundation.EnumerationPreserving.Segments.Basic

@[expose] public section

/-!
# Initial segments of enumerated sets

An initial segment is finite.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- An initial segment is finite. -/
theorem EPSet.initialSegment_finite (m : ℕ) (X : EPSet) : EPSet.finite ((EPSet.initialSegment m).obj
    X) := by
  cases X.ranked.shape <;> rfl

end LeanCategories.Foundation
