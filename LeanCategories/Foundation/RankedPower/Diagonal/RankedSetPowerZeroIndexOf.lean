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

The statement `RankedSet.power_zero_indexOf`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.power_zero_indexOf (E : RankedSet) (x : Fin 0 → E.carrier) : (E.power 0).indexOf x
    = 0 := by
  rfl

end LeanCategories.Foundation
