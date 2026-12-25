module

public import LeanCategories.Foundation.RankedTransport.Basic

@[expose] public section

/-!
# Transport of a ranking along a bijection

The statement `RankedSet.transport_refl`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.transport_refl (E : RankedSet) : E.transport (Equiv.refl E.carrier) = E := by
  rfl

end LeanCategories.Foundation
