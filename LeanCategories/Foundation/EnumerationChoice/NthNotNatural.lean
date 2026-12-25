module

public import LeanCategories.Foundation.EnumerationChoice.Basic
public import LeanCategories.Foundation.EnumerationChoice.NthNotEncodingIndependent

@[expose] public section

/-!
# The existence of an enumeration and a chosen enumeration

The statement `nth_not_natural`.
-/

namespace LeanCategories.Foundation

universe u v

open CategoryTheory

/-- A bijection need not commute with `nth`. -/
theorem nth_not_natural :
    ∃ f : Fin 2 ≃ Fin 2, f ((rankedFinStd 2).nth 0 (by decide)) ≠ (rankedFinStd 2).nth 0 (by decide)
        := by
  exact ⟨Equiv.swap 0 1, by decide⟩

end LeanCategories.Foundation
