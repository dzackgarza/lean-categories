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

The statement `RankedSet.power_realized_zero`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.power_realized_zero (E : RankedSet) (k : ℕ) : (E.power 0).realized k ↔ k = 0 := by
  change k < 1 ↔ k = 0
  omega

end LeanCategories.Foundation
