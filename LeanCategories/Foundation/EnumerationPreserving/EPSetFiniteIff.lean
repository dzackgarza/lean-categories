module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

The order type is finite exactly when the set of elements is finite.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The order type is finite exactly when the set of elements is finite. -/
theorem EPSet.finite_iff (X : EPSet) : EPSet.finite X ↔ Finite X.ranked.carrier := by
  rcases X with ⟨⟨carrier, shape, ranking⟩⟩
  cases shape with
  | finite n =>
    exact ⟨fun _ => ranking.finite_fin, fun _ => rfl⟩
  | omega =>
    have hinf : Infinite carrier := ranking.infinite_nat
    constructor
    · intro h
      exact absurd h Bool.false_ne_true
    · intro h
      exact absurd h (not_finite_iff_infinite.mpr hinf)

end LeanCategories.Foundation
