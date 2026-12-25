module

public import LeanCategories.Foundation.EnumerationChoice.Basic

@[expose] public section

/-!
# The existence of an enumeration and a chosen enumeration

Choosing an encoding and then forgetting it is the identity.
-/

namespace LeanCategories.Foundation

universe u v

open CategoryTheory

/-- Choosing an encoding and then forgetting it is the identity. -/
theorem countableToEnumerated_comp :
    countableToEnumerated.{u} ⋙ enumeratedToCountable = 𝟭 CountableSetCat := by
  rfl

end LeanCategories.Foundation
