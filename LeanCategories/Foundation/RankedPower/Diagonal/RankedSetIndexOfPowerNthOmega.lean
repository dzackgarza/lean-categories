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

The statement `RankedSet.indexOf_power_nth_omega`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.indexOf_power_nth_omega (E : RankedSet) (h : E.shape = .omega) (n : ℕ) [NeZero n]
    (k : ℕ)
    (hk : (E.power n).realized k) (i : Fin n) :
    E.indexOf ((E.power n).nth k hk i) = (diagonalRank n).symm k i := by
  obtain ⟨X, s, r⟩ := E
  subst h
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by have hn0 := NeZero.ne n; omega⟩
  have key : (RankedSet.power ⟨X, .omega, r⟩ (m + 1)).nth k hk
      = fun j => r.unrank ((diagonalRank (m + 1)).symm k j) := rfl
  simp only [key, RankedSet.indexOf]
  exact congrArg _ (r.rank_unrank ((diagonalRank (m + 1)).symm k i))
end LeanCategories.Foundation
