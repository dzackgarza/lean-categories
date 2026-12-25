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

The statement `RankedSet.power_realized_finite`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.power_realized_finite {m : ℕ} (E : RankedSet) (h : E.shape = .finite m) (n k : ℕ)
    :
    (E.power n).realized k ↔ k < m ^ n := by
  cases n <;> simp [RankedSet.realized, powerShape, h]

end LeanCategories.Foundation
