module

public import LeanCategories.Foundation.EnumerationChoice.Basic

@[expose] public section

/-!
# The existence of an enumeration and a chosen enumeration

The statement `nth_not_encoding_independent`.
-/

namespace LeanCategories.Foundation

universe u v

open CategoryTheory

/-- The element at position 0 is not such a quantity. -/
theorem nth_not_encoding_independent :
    ∃ r₁ r₂ : RankingData (Fin 2) (Fin 2), r₁.unrank 0 ≠ r₂.unrank 0 := by
  exact ⟨⟨Equiv.refl (Fin 2)⟩, ⟨Equiv.swap 0 1⟩, by decide⟩

end LeanCategories.Foundation
