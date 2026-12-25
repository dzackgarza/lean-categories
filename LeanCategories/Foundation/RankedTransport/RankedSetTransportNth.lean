module

public import LeanCategories.Foundation.RankedTransport.Basic
public import LeanCategories.Foundation.RankedTransport.RankedSetTransportRealized

@[expose] public section

/-!
# Transport of a ranking along a bijection

The statement `RankedSet.transport_nth`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.transport_nth (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) (k : ℕ) (h :
    E.realized k) :
    (E.transport c).nth k ((E.transport_realized c k).mpr h) = c.symm (E.nth k h) := by
  rcases E with ⟨carrier, shape, ranking⟩
  cases shape <;> rfl

end LeanCategories.Foundation
