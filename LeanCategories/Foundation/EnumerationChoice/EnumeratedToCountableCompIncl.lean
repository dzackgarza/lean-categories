module

public import LeanCategories.Foundation.EnumerationChoice.Basic

@[expose] public section

/-!
# The existence of an enumeration and a chosen enumeration

The statement `enumeratedToCountable_comp_incl`.
-/

namespace LeanCategories.Foundation

universe u v

open CategoryTheory

/-- Forgetting the enumeration and then the countability evidence gives the carrier. -/
theorem enumeratedToCountable_comp_incl :
    enumeratedToCountable.{u} ⋙ CountableSetCat.incl = EnumeratedSetCat.forget := by
  rfl

end LeanCategories.Foundation
