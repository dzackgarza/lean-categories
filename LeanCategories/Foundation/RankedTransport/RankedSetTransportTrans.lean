module

public import LeanCategories.Foundation.RankedTransport.Basic

@[expose] public section

/-!
# Transport of a ranking along a bijection

The statement `RankedSet.transport_trans`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.transport_trans (E : RankedSet) {Y Z : Type} (c : Y ≃ E.carrier) (d : Z ≃ Y) :
    (E.transport c).transport d = E.transport (d.trans c) := by
  rfl

end LeanCategories.Foundation
