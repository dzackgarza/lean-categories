module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

The numbers below n are finite and not infinite.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The numbers below n are finite and not infinite. -/
theorem EPSet.fin_finite (n : ℕ) : EPSet.finite (EPSet.fin n) ∧ ¬ EPSet.infinite (EPSet.fin n) := by
  constructor
  · rfl
  · intro h
    cases h

end LeanCategories.Foundation
