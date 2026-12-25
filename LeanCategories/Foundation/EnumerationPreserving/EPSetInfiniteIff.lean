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
  rcases X with ⟨⟨carrier, shape, ranking⟩⟩
  cases shape with
  | finite n =>
    have hfin : Finite carrier := ranking.finite_fin
    constructor
    · intro h
      exact absurd h (by decide : true ≠ false)
    · intro h
      exact absurd hfin h.not_finite
  | omega =>
    have hinf : Infinite carrier := ranking.infinite_nat
    constructor
    · intro _
      exact hinf
    · intro _
      rfl

end LeanCategories.Foundation
