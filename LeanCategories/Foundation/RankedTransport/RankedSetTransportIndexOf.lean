module

public import LeanCategories.Foundation.RankedTransport.Basic

@[expose] public section

/-!
# Transport of a ranking along a bijection

The statement `RankedSet.transport_indexOf`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.transport_indexOf (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) (y : Y) :
    (E.transport c).indexOf y = E.indexOf (c y) := by
  rfl

end LeanCategories.Foundation
