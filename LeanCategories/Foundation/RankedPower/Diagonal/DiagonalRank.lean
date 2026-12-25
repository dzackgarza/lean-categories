module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.RankedSet.Basic
public import LeanCategories.Foundation.RankedPower.Basic
public import Mathlib.Data.Fin.Tuple.NatAntidiagonal
public import Mathlib.Algebra.BigOperators.Fin

@[expose] public section

/-!
# The diagonal order of the tuples of natural numbers, and the power of a ranked set

The statement `diagonalRank`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

/-- `List.getD` at an in-range index, proved from the core `getD` API. -/
private theorem list_getD_eq_getElem {α : Type*} {l : List α} {d : α} {i : ℕ}
    (hi : i < l.length) : l.getD i d = l[i] := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]

/-- A list analogue of the hockey-stick identity, in the reflected form: summing
`Nat.choose (s - i + k) k` over `i < s + 1` gives `Nat.choose (s + k + 1) (k + 1)`. -/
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
          show (((List.range (s + 1)).map fun i => (i, s - i)).map fun ni =>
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
  show Nat.choose (s + 1 + n - 1) n = Nat.choose (s + n - 1) n + Nat.choose (s + n - 1) (n - 1)
  rw [h1]; exact key

/-- The number of tuples with sum `< s + 1` is the previous count plus the number of tuples
of sum exactly `s`, for `n ≥ 1`. -/
private theorem diagonalOffset_add_length (hn : 1 ≤ n) (s : ℕ) :
    diagonalOffset n (s + 1) =
      diagonalOffset n s + (List.Nat.antidiagonalTuple n s).length := by
  rw [diagonalOffset_succ hn s, length_antidiagonalTuple n hn s]

/-- The antidiagonal of the tuples of a given sum is non-empty, for `n ≥ 1`. -/
private theorem length_antidiagonalTuple_pos (hn : 1 ≤ n) (s : ℕ) :
    0 < (List.Nat.antidiagonalTuple n s).length := by
  rw [length_antidiagonalTuple n hn s]
  exact Nat.choose_pos (by omega : n - 1 ≤ s + n - 1)

private theorem diagonalOffset_le_succ (hn : 1 ≤ n) (s : ℕ) :
    diagonalOffset n s ≤ diagonalOffset n (s + 1) := by
  rw [diagonalOffset_add_length hn s]; exact Nat.le_add_right _ _

private theorem monotone_diagonalOffset (hn : 1 ≤ n) : Monotone (diagonalOffset n) :=
  monotone_nat_of_le_succ (diagonalOffset_le_succ hn)

private theorem le_diagonalOffset (hn : 1 ≤ n) (s : ℕ) : s ≤ diagonalOffset n s := by
  induction s with
  | zero => exact Nat.zero_le _
  | succ s ih =>
      have hstep := diagonalOffset_add_length hn s
      have hpos := length_antidiagonalTuple_pos hn s
      omega

/-- Tuples of natural numbers by increasing sum, lexicographically inside one sum. -/
def diagonalRank (n : ℕ) [NeZero n] : (Fin n → ℕ) ≃ ℕ where
  toFun a := diagonalOffset n (∑ i, a i) + (List.Nat.antidiagonalTuple n (∑ i, a i)).idxOf a
  invFun k := (List.Nat.antidiagonalTuple n (diagonalTotal n k)).getD
    (k - diagonalOffset n (diagonalTotal n k)) 0
  left_inv _ := by
    rename_i a
    dsimp only
    have hn : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr (NeZero.ne n)
    have ha : a ∈ List.Nat.antidiagonalTuple n (∑ i, a i) := List.Nat.mem_antidiagonalTuple.mpr rfl
    have hidx : (List.Nat.antidiagonalTuple n (∑ i, a i)).idxOf a
        < (List.Nat.antidiagonalTuple n (∑ i, a i)).length := List.idxOf_lt_length_of_mem ha
    set k := diagonalOffset n (∑ i, a i) + (List.Nat.antidiagonalTuple n (∑ i, a i)).idxOf a with hk
    have hP : diagonalOffset n (∑ i, a i) ≤ k := by rw [hk]; exact Nat.le_add_right _ _
    have hle : ∑ i, a i ≤ k := le_trans (le_diagonalOffset hn _) hP
    have htotal : diagonalTotal n k = ∑ i, a i := by
      have hdef : diagonalTotal n k =
          Nat.findGreatest (fun s => diagonalOffset n s ≤ k) k := rfl
      rw [hdef, Nat.findGreatest_eq_iff]
      refine ⟨hle, fun _ => hP, fun t ht hkt => ?_⟩
      have hmono : diagonalOffset n (∑ i, a i + 1) ≤ diagonalOffset n t :=
        monotone_diagonalOffset hn (by omega)
      rw [diagonalOffset_add_length hn] at hmono
      omega
    rw [htotal, hk, Nat.add_sub_cancel_left, list_getD_eq_getElem hidx, List.getElem_idxOf hidx]
  right_inv _ := by
    rename_i k
    dsimp only
    have hn : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr (NeZero.ne n)
    set t := diagonalTotal n k with ht
    have hP0 : diagonalOffset n 0 ≤ k := by
      have h0 : diagonalOffset n 0 = 0 := by
        show Nat.choose (0 + n - 1) n = 0
        rw [show (0 : ℕ) + n - 1 = n - 1 by omega,
          Nat.choose_eq_zero_of_lt (by omega : n - 1 < n)]
      rw [h0]; exact Nat.zero_le k
    have hspec : diagonalOffset n t ≤ k := by
      have hdef : diagonalTotal n k =
          Nat.findGreatest (fun s => diagonalOffset n s ≤ k) k := rfl
      rw [ht, hdef]
      exact Nat.findGreatest_spec (P := fun s => diagonalOffset n s ≤ k) (Nat.zero_le k) hP0
    set l := List.Nat.antidiagonalTuple n t
    set d := k - diagonalOffset n t with hd_def
    have hd : d < l.length := by
      by_cases hkt : t < k
      · have hle : t + 1 ≤ k := by omega
        have hfg : t = Nat.findGreatest (fun s => diagonalOffset n s ≤ k) k := by rw [ht]; rfl
        have hthird := (Nat.findGreatest_eq_iff.1 hfg.symm).2.2
        have hmax : ¬ diagonalOffset n (t + 1) ≤ k := hthird (Nat.lt_succ_self t) hle
        have hstep : diagonalOffset n t + l.length = diagonalOffset n (t + 1) :=
          (diagonalOffset_add_length hn t).symm
        omega
      · have htle : t ≤ k := by
          have hdef : diagonalTotal n k =
              Nat.findGreatest (fun s => diagonalOffset n s ≤ k) k := rfl
          rw [ht, hdef]; exact Nat.findGreatest_le k
        have htk : t = k := by omega
        have hstep : diagonalOffset n t + l.length = diagonalOffset n (t + 1) :=
          (diagonalOffset_add_length hn t).symm
        have hle1 : t + 1 ≤ diagonalOffset n (t + 1) := le_diagonalOffset hn _
        omega
    have hx : l.getD d 0 = l[d] := list_getD_eq_getElem hd
    have hxmem : l[d] ∈ l := List.getElem_mem hd
    have hsum : ∑ i, l[d] i = t := List.Nat.mem_antidiagonalTuple.mp hxmem
    have hsumx : ∑ i, l.getD d 0 i = t := by rw [hx]; exact hsum
    have hidx2 : l.idxOf l[d] < l.length := List.idxOf_lt_length_iff.mpr hxmem
    have hxidx : l.idxOf l[d] = d :=
      (List.Nodup.getElem_inj_iff (List.Nat.nodup_antidiagonalTuple n t)).mp
        (List.getElem_idxOf hidx2)
    have hxidx2 : (List.Nat.antidiagonalTuple n t).idxOf (l.getD d 0) = d := by
      rw [hx]; exact hxidx
    rw [hsumx, hxidx2, hd_def, Nat.add_sub_cancel' hspec]

/-- The ranking of a power, by cases on the exponent and the shape. -/
def RankedSet.powerRank {X : Type} : (s : SelectedOrderType) → (n : ℕ) → RankingData X s.Index →
    (Fin n → X) ≃ (powerShape s n).Index
  | _, 0, _ => (Equiv.ofUnique (Fin 0 → X) (Fin 1) :)
  | .finite m, n + 1, r =>
      (Equiv.arrowCongr (Equiv.refl (Fin (n + 1))) (r.rank : X ≃ Fin m)).trans (mixedRadix m (n +
          1))
  | .omega, n + 1, r =>
      (Equiv.arrowCongr (Equiv.refl (Fin (n + 1))) (r.rank : X ≃ ℕ)).trans (diagonalRank (n + 1))

/-- The `n`-fold power with the chosen traversal. -/
abbrev RankedSet.power (E : RankedSet) (n : ℕ) : RankedSet :=
  ⟨Fin n → E.carrier, powerShape E.shape n, ⟨powerRank E.shape n E.ranking⟩⟩

end LeanCategories.Foundation
