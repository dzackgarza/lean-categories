module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.RankedSet.Basic
public import LeanCategories.Foundation.RankedPower.Basic
public import Mathlib.Data.Fin.Tuple.NatAntidiagonal
public import Mathlib.Algebra.BigOperators.Fin
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRank

@[expose] public section

/-!
# The diagonal order of the tuples of natural numbers, and the power of a ranked set

The statement `RankedSet.indexOf_power_nth_finite`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

/-- The rank of component `i` of the element at position `k`. -/
theorem RankedSet.indexOf_power_nth_finite {m : ℕ} (E : RankedSet) (h : E.shape = .finite m) (n k :
    ℕ)
    (hk : (E.power n).realized k) (i : Fin n) :
    E.indexOf ((E.power n).nth k hk i) = k / m ^ (n - 1 - i.val) % m := by
  cases E with
  | mk carrier shape ranking =>
    cases h
    cases n with
    | zero => exact Fin.elim0 i
    | succ n =>
      dsimp only [RankedSet.nth, RankedSet.power, RankedSet.realized, powerShape] at hk ⊢
      let e : carrier ≃ Fin m := ranking.rank
      change (e ((((Equiv.refl (Fin (n + 1))).arrowCongr e).trans
          (mixedRadix m (n + 1))).symm ⟨k, hk⟩ i)).val =
        k / m ^ (n + 1 - 1 - i.val) % m
      rw [Equiv.symm_trans_apply]
      simp [mixedRadix]

end LeanCategories.Foundation
