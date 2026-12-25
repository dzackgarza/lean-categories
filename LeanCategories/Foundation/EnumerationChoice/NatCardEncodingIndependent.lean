module

public import LeanCategories.Foundation.EnumerationChoice.Basic

@[expose] public section

/-!
# The existence of an enumeration and a chosen enumeration

The number of elements does not depend on the encoding.
-/

namespace LeanCategories.Foundation

universe u v

open CategoryTheory

/-- The number of elements does not depend on the encoding. -/
theorem nat_card_encoding_independent (X : Type u) (e₁ e₂ : Encodable X) :
    Nat.card (@EnumeratedSetCat.mk X e₁).carrier = Nat.card (@EnumeratedSetCat.mk X e₂).carrier :=
        by
  rfl

end LeanCategories.Foundation
