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

/-- `List.getD` at an in-range index, proved from the core `getD` API. -/
private theorem list_getD_eq_getElem {α : Type*} {l : List α} {d : α} {i : ℕ}
    (hi : i < l.length) : l.getD i d = l[i] := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]

private theorem sum_choose_sub (s k : ℕ) :
    ∑ i ∈ Finset.range (s + 1), Nat.choose (s - i + k) k = Nat.choose (s + k + 1) (k + 1) := by
  induction s with
  | zero =>
      rw [Finset.sum_range_one, show (0 : ℕ) - 0 + k = k by omega, Nat.choose_self,
        Nat.choose_self]
  | succ s ih =>
      rw [Finset.sum_range_succ']
      have e : ∀ i, s + 1 - (i + 1) + k = s - i + k := fun i => by omega
      simp only [e, show s + 1 - 0 + k = s + k + 1 by omega]
      rw [show s + 1 + k + 1 = s + k + 1 + 1 by omega]
      rw [ih, Nat.choose_succ_succ' (s + k + 1) k]
      exact Nat.add_comm _ _

/-- Summing a `map` of `List.range` as a finset sum over `Finset.range`. -/
private theorem range_map_sum (f : ℕ → ℕ) : ∀ m,
    ((List.range m).map f).sum = ∑ i ∈ Finset.range m, f i := by
  intro m
  induction m with
  | zero => rfl
  | succ m ih =>
      rw [List.range_succ, List.map_append, List.map_singleton, List.sum_append,
        List.sum_singleton, ih, Finset.sum_range_succ]

/-- The defining equation of `List.Nat.antidiagonalTuple` at a successor exponent. -/
private theorem antidiagonalTuple_succ_eq (k s : ℕ) :
    List.Nat.antidiagonalTuple (Nat.succ k) s =
      (List.Nat.antidiagonal s).flatMap fun (ni : ℕ × ℕ) =>
        (List.Nat.antidiagonalTuple k ni.2).map fun (x : Fin k → ℕ) =>
          Fin.cons (α := fun _ => ℕ) ni.1 x := rfl

/-- The length of the antidiagonal of tuples: `Nat.choose (s + n - 1) (n - 1)`, for `n ≥ 1`. -/
private theorem length_antidiagonalTuple (n : ℕ) (hn : 1 ≤ n) :
    ∀ s, (List.Nat.antidiagonalTuple n s).length = Nat.choose (s + n - 1) (n - 1) := by
  induction n with
  | zero => intro s; omega
  | succ n ih =>
      intro s
      cases n with
      | zero =>
          rw [List.Nat.antidiagonalTuple_one, List.length_singleton, show s + 1 - 1 = s by omega,
            Nat.choose_zero_right]
      | succ m =>
          rw [antidiagonalTuple_succ_eq, List.length_flatMap]
          simp only [List.length_map]
          change (((List.range (s + 1)).map fun i => (i, s - i)).map fun ni =>
              (List.Nat.antidiagonalTuple (m + 1) ni.2).length).sum = _
          rw [List.map_map]
          simp only [Function.comp_def]
          rw [range_map_sum]
          have e : ∀ i ∈ Finset.range (s + 1),
              (List.Nat.antidiagonalTuple (m + 1) (s - i)).length = Nat.choose (s - i + m) m :=
            fun i _ => by rw [ih (by omega) (s - i)]; congr 1
          rw [Finset.sum_congr rfl e, sum_choose_sub]
          congr 1

/-- One step of the count of tuples with sum `< s + 1`, for `n ≥ 1`. -/
private theorem diagonalOffset_succ (hn : 1 ≤ n) (s : ℕ) :
    diagonalOffset n (s + 1) = diagonalOffset n s + Nat.choose (s + n - 1) (n - 1) := by
  have key : Nat.choose (s + n) n
      = Nat.choose (s + n - 1) n + Nat.choose (s + n - 1) (n - 1) := by
    have h := Nat.choose_succ_succ' (s + n - 1) (n - 1)
    rw [show s + n - 1 + 1 = s + n by omega, show n - 1 + 1 = n by omega] at h
    exact h.trans (Nat.add_comm _ _)
  have h1 : s + 1 + n - 1 = s + n := by omega
  change Nat.choose (s + 1 + n - 1) n = Nat.choose (s + n - 1) n + Nat.choose (s + n - 1) (n - 1)
  rw [h1]; exact key

private theorem diagonalOffset_add_length (hn : 1 ≤ n) (s : ℕ) :
    diagonalOffset n (s + 1) =
      diagonalOffset n s + (List.Nat.antidiagonalTuple n s).length := by
  rw [diagonalOffset_succ hn s, length_antidiagonalTuple n hn s]

/-- The antidiagonal of the tuples of a given sum is non-empty, for `n ≥ 1`. -/
private theorem length_antidiagonalTuple_pos (hn : 1 ≤ n) (s : ℕ) :
    0 < (List.Nat.antidiagonalTuple n s).length := by
  rw [length_antidiagonalTuple n hn s]
  exact Nat.choose_pos (by omega : n - 1 ≤ s + n - 1)

private theorem le_diagonalOffset (hn : 1 ≤ n) (s : ℕ) : s ≤ diagonalOffset n s := by
  induction s with
  | zero => exact Nat.zero_le _
  | succ s ih =>
      have hstep := diagonalOffset_add_length hn s
      have hpos := length_antidiagonalTuple_pos hn s
      omega

theorem diagonalRank_symm_apply (n : ℕ) [NeZero n] (k : ℕ) :
    ∃ h, (diagonalRank n).symm k =
      (List.Nat.antidiagonalTuple n (diagonalTotal n k))[k - diagonalOffset n (diagonalTotal n k)]'h
          := by
  have hn : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr (NeZero.ne n)
  have hP0 : diagonalOffset n 0 ≤ k := by
    have h0 : diagonalOffset n 0 = 0 := by
      change Nat.choose (0 + n - 1) n = 0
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
  change (List.Nat.antidiagonalTuple n t).getD (k - diagonalOffset n t) 0 = _
  simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hd]

end LeanCategories.Foundation
