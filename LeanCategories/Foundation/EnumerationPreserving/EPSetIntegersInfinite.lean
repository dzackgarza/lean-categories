module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

The integers are infinite and not finite.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The integers are infinite and not finite. -/
theorem EPSet.integers_infinite : EPSet.infinite EPSet.integers ∧ ¬ EPSet.finite EPSet.integers :=
    by
  constructor <;> simp [EPSet.infinite, EPSet.finite, EPSet.integers, rankedIntegers, SelectedOrderType.isFinite]

end LeanCategories.Foundation
