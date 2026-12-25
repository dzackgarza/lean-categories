module

public import LeanCategories.Foundation.RankedTransport.Basic
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRank

@[expose] public section

/-!
# Transport of a ranking along a bijection

The statement `RankedSet.power_transport`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

/-- The power preserves rank-preserving bijections. -/
theorem RankedSet.power_transport (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) (n : ℕ) :
    (E.transport c).power n = (E.power n).transport (Equiv.arrowCongr (Equiv.refl (Fin n)) c) := by
  rcases E with ⟨X, s, r⟩
  cases n with
  | zero =>
    cases s <;>
      dsimp [RankedSet.transport, RankedSet.power, RankedSet.powerRank, powerShape] <;>
      congr 1 <;>
      congr 1 <;>
      apply Equiv.ext <;>
      intro <;>
      rfl
  | succ n =>
    cases s <;> rfl

end LeanCategories.Foundation
