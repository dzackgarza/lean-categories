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

The statement `RankedSet.power_indexOf_omega`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.power_indexOf_omega (E : RankedSet) (h : E.shape = .omega) (n : ℕ) [NeZero n]
    (x : Fin n → E.carrier) :
    (E.power n).indexOf x = diagonalRank n (fun i => E.indexOf (x i)) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (NeZero.ne n)
  cases E with
  | mk carrier shape ranking =>
    cases shape with
    | finite k => cases h
    | omega => rfl

end LeanCategories.Foundation
