module

public import LeanCategories.Foundation.RankedTransport.Basic
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRank

@[expose] public section

/-!
# Transport of a ranking along a bijection

The statement `power_indexOf_castLE`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

/-- The power does not preserve rank-preserving inclusions. -/
theorem power_indexOf_castLE :
    ((rankedFinStd 2).power 2).indexOf ![1, 0] = 2 ∧ ((rankedFinStd 3).power 2).indexOf ![1, 0] = 3
        := by
  decide +kernel

end LeanCategories.Foundation
