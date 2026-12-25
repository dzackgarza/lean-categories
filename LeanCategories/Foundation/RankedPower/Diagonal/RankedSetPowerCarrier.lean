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

The statement `RankedSet.power_carrier`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.power_carrier (E : RankedSet) (n : ℕ) : (E.power n).carrier = (Fin n → E.carrier)
    := by
  rfl

end LeanCategories.Foundation
