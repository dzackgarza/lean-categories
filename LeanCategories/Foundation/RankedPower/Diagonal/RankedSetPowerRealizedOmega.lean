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

The statement `RankedSet.power_realized_omega`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.power_realized_omega (E : RankedSet) (h : E.shape = .omega) (n : ℕ) [NeZero n] (k
    : ℕ) :
    (E.power n).realized k := by
  cases n with
  | zero => exact absurd rfl (NeZero.ne 0)
  | succ m =>
      have hs : powerShape E.shape (m + 1) = SelectedOrderType.omega := by
        rw [h]
        rfl
      simp only [RankedSet.realized, hs]

end LeanCategories.Foundation
