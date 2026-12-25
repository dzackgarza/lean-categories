module

public import LeanCategories.Foundation.RankedPower.Basic

@[expose] public section

/-!
# Positions in a finite power and the number of tuples with a given sum

The statement `length_antidiagonalTuple`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

private theorem sum_choose_antidiagonal (k s : ℕ) :
    ((List.Nat.antidiagonal s).map fun p => Nat.choose (p.2 + k) k).sum
      = Nat.choose (s + k + 1) (k + 1) := by
  induction s with
  | zero =>
      simp [List.Nat.antidiagonal]
  | succ s ih =>
      rw [List.Nat.antidiagonal_succ]
      simp only [List.map_cons, List.sum_cons, List.map_map]
      have hmap : ((fun p : ℕ × ℕ => Nat.choose (p.2 + k) k) ∘
          Prod.map Nat.succ id) = fun p : ℕ × ℕ => Nat.choose (p.2 + k) k := by
        funext p; rfl
      rw [hmap, ih]
      have h1 : s + 1 + k = s + k + 1 := by omega
      rw [h1]
      exact (Nat.choose_succ_succ' (s + k + 1) k).symm

private theorem length_antidiagonalTuple_succ (k s : ℕ) :
    (List.Nat.antidiagonalTuple (k + 1) s).length =
      Nat.choose (s + k) k := by
  induction k generalizing s with
  | zero =>
      simp
  | succ k ih =>
      rw [List.Nat.antidiagonalTuple, List.length_flatMap]
      simp only [List.length_map]
      have hcongr : (List.map (fun a : ℕ × ℕ => (List.Nat.antidiagonalTuple (k + 1) a.2).length)
          (List.Nat.antidiagonal s)) =
          (List.map (fun p : ℕ × ℕ => Nat.choose (p.2 + k) k) (List.Nat.antidiagonal s)) := by
        apply List.map_congr_left
        intro p hp
        exact ih p.2
      rw [hcongr, sum_choose_antidiagonal k s]
      rw [show s + (k + 1) = s + k + 1 by omega]

theorem length_antidiagonalTuple (n s : ℕ) [NeZero n] :
    (List.Nat.antidiagonalTuple n s).length = Nat.choose (s + n - 1) (n - 1) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (NeZero.ne n)
  rw [length_antidiagonalTuple_succ]
  rw [show s + (k + 1) - 1 = s + k by omega, show (k + 1) - 1 = k by omega]

end LeanCategories.Foundation
