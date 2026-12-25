module

public import LeanCategories.Foundation.EnumerationChoice.Basic

@[expose] public section

/-!
# The existence of an enumeration and a chosen enumeration

Each component of the isomorphism is the identity function.
-/

namespace LeanCategories.Foundation

universe u v

open CategoryTheory

/-- Each component of the isomorphism is the identity function. -/
theorem enumeratedToCountableCompIso_apply (E : EnumeratedSetCat.{u}) (x : E.carrier) :
    (enumeratedToCountableCompIso.hom.app E).hom x = x := by
  rfl

end LeanCategories.Foundation
