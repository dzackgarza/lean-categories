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

The statement `diagonalRank_apply`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem diagonalRank_apply (n : ℕ) [NeZero n] (a : Fin n → ℕ) :
    diagonalRank n a = diagonalOffset n (∑ i, a i)
      + (List.Nat.antidiagonalTuple n (∑ i, a i)).idxOf a := by
  rfl

end LeanCategories.Foundation
