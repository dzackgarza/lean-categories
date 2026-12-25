module

public import LeanCategories.Foundation.RankedPower.Basic

@[expose] public section

/-!
# Positions in a finite power and the number of tuples with a given sum

The statement `diagonalTotal_spec`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem diagonalTotal_spec (n k : ℕ) [NeZero n] :
    diagonalOffset n (diagonalTotal n k) ≤ k ∧ k < diagonalOffset n (diagonalTotal n k + 1) := by
  have hbound : ∀ s : ℕ, s ≤ diagonalOffset n s := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (NeZero.ne n)
    simp only [Nat.succ_eq_add_one]
    intro s
    induction s with
    | zero => exact Nat.zero_le _
    | succ s ih =>
      have hsucc : diagonalOffset (m + 1) (s + 1) =
          Nat.choose (s + m) m + diagonalOffset (m + 1) s := by
        simp only [diagonalOffset]
        rw [show s + 1 + (m + 1) - 1 = (s + m) + 1 by omega,
          show s + (m + 1) - 1 = s + m by omega,
          Nat.choose_succ_succ]
      rw [hsucc]
      have hpos : 0 < Nat.choose (s + m) m :=
        Nat.choose_pos (Nat.le_add_left m s)
      omega
  have hzero : diagonalOffset n 0 = 0 := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (NeZero.ne n)
    simp [diagonalOffset, Nat.succ_eq_add_one]
  constructor
  · exact Nat.findGreatest_spec (P := fun s => diagonalOffset n s ≤ k) (m := 0)
      (Nat.zero_le k) (by rw [hzero]; exact Nat.zero_le k)
  · have hle : diagonalTotal n k ≤ k := Nat.findGreatest_le k
    by_cases h : diagonalTotal n k < k
    · have hnot : ¬diagonalOffset n (diagonalTotal n k + 1) ≤ k :=
        Nat.findGreatest_is_greatest (P := fun s => diagonalOffset n s ≤ k) (n := k)
          (k := diagonalTotal n k + 1) (by
            change diagonalTotal n k < diagonalTotal n k + 1
            omega) (Nat.succ_le_of_lt h)
      exact Nat.lt_of_not_ge hnot
    · have heq : diagonalTotal n k = k := by omega
      rw [heq]
      have := hbound (k + 1)
      omega

end LeanCategories.Foundation
