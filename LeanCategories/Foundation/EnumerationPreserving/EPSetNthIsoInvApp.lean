module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

The inverse sends an element to its position.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The inverse sends an element to its position. -/
theorem EPSet.nthIso_inv_app (X : EPSet) (x : X.ranked.carrier) :
    (EPSet.nthIso.inv.app X x).val = X.ranked.indexOf x := by
  rfl

end LeanCategories.Foundation
