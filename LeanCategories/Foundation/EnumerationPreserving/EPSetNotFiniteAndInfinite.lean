module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

No object is both finite and infinite.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- No object is both finite and infinite. -/
theorem EPSet.not_finite_and_infinite (X : EPSet) : ¬ (EPSet.finite X ∧ EPSet.infinite X) := by
  rintro ⟨hfinite, hinfinite⟩
  unfold EPSet.finite at hfinite
  unfold EPSet.infinite at hinfinite
  rw [hfinite] at hinfinite
  cases hinfinite

end LeanCategories.Foundation
