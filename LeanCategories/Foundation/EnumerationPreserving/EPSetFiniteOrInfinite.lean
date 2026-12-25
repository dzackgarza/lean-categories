module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

Every object is finite or infinite.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- Every object is finite or infinite. -/
theorem EPSet.finite_or_infinite (X : EPSet) : EPSet.finite X ∨ EPSet.infinite X := by
  unfold EPSet.finite EPSet.infinite
  cases X.ranked.shape with
  | finite n => exact Or.inl rfl
  | omega => exact Or.inr rfl

end LeanCategories.Foundation
