module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.RankedSet.Basic
public import LeanCategories.Foundation.RankedPower.Basic
public import Mathlib.Data.Fin.Tuple.NatAntidiagonal
public import Mathlib.Algebra.BigOperators.Fin
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRank
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRankApply

@[expose] public section

/-!
# The diagonal order of the tuples of natural numbers, and the power of a ranked set

The statement `diagonalRank_symm_apply`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem diagonalRank_symm_apply (n : ℕ) [NeZero n] (k : ℕ) :
    ∃ h, (diagonalRank n).symm k =
      (List.Nat.antidiagonalTuple n (diagonalTotal n k))[k - diagonalOffset n (diagonalTotal n k)]'h
          := by
  have hn : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr (NeZero.ne n)
  have hP0 : diagonalOffset n 0 ≤ k := by
    have h0 : diagonalOffset n 0 = 0 := by
      show Nat.choose (0 + n - 1) n = 0
      rw [show (0 : ℕ) + n - 1 = n - 1 by omega,
        Nat.choose_eq_zero_of_lt (by omega : n - 1 < n)]
    rw [h0]; exact Nat.zero_le k
  set t := diagonalTotal n k with ht
  have hspec : diagonalOffset n t ≤ k := by
    have hdef : diagonalTotal n k =
        Nat.findGreatest (fun s => diagonalOffset n s ≤ k) k := rfl
    rw [ht, hdef]
    exact Nat.findGreatest_spec (P := fun s => diagonalOffset n s ≤ k) (Nat.zero_le k) hP0
  have hnot : ¬ diagonalOffset n (t + 1) ≤ k := by
    intro hle
    have htk : t + 1 ≤ k := le_trans (le_diagonalOffset hn _) hle
    have hfg : t = Nat.findGreatest (fun s => diagonalOffset n s ≤ k) k := by rw [ht]; rfl
    exact (Nat.findGreatest_eq_iff.1 hfg.symm).2.2 (Nat.lt_succ_self t) htk hle
  have hd : k - diagonalOffset n t < (List.Nat.antidiagonalTuple n t).length := by
    have hstep : diagonalOffset n t + (List.Nat.antidiagonalTuple n t).length
        = diagonalOffset n (t + 1) := (diagonalOffset_add_length hn t).symm
    rw [Nat.sub_lt_iff_lt_add hspec]
    omega
  refine ⟨hd, ?_⟩
  show (List.Nat.antidiagonalTuple n t).getD (k - diagonalOffset n t) 0 = _
  simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hd]

end LeanCategories.Foundation
