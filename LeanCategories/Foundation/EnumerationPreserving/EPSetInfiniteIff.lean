module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

The order type is infinite exactly when the set of elements is infinite.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The order type is infinite exactly when the set of elements is infinite. -/
theorem EPSet.infinite_iff (X : EPSet) : EPSet.infinite X ↔ Infinite X.ranked.carrier := by
  rcases X with ⟨⟨α, s, r⟩⟩
  cases s with
  | finite n =>
    simp only [EPSet.infinite, SelectedOrderType.isFinite, Bool.true_eq_false, false_iff]
    intro h
    exact h.not_finite (Finite.of_equiv (Fin n) r.rank.symm)
  | omega =>
    simp only [EPSet.infinite, SelectedOrderType.isFinite, true_iff]
    exact r.rank.infinite_iff.mpr (show Infinite ℕ from inferInstance)

end LeanCategories.Foundation
