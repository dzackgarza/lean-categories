module

public import LeanCategories.Foundation.RankedTransport.Basic

@[expose] public section

/-!
# Transport of a ranking along a bijection

The statement `RankedSet.transport_realized`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.transport_realized (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) (k : ℕ) :
    (E.transport c).realized k ↔ E.realized k := by
  rfl

end LeanCategories.Foundation
