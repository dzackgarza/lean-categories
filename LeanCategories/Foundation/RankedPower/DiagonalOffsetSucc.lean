module

public import LeanCategories.Foundation.RankedPower.Basic

@[expose] public section

/-!
# Positions in a finite power and the number of tuples with a given sum

The statement `diagonalOffset_succ`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem diagonalOffset_succ (n s : ℕ) [NeZero n] :
    diagonalOffset n (s + 1) = diagonalOffset n s + (List.Nat.antidiagonalTuple n s).length := by
  have hlen : ∀ k t : ℕ, 1 ≤ k → (List.Nat.antidiagonalTuple k t).length =
      Nat.choose (t + k - 1) (k - 1) := by
    intro k
    induction k with
    | zero => intro t h; omega
    | succ k ih =>
      intro t ht
      rcases Nat.lt_or_ge k 1 with hk | hk
      · have hk0 : k = 0 := by omega
        subst hk0
        simp
      · have hset : (List.Nat.antidiagonal t).toFinset =
            (Finset.range (t + 1)).image (fun i => (i, t - i)) := by
          ext ⟨a, b⟩
          simp only [List.mem_toFinset, List.Nat.mem_antidiagonal, Finset.mem_image,
            Finset.mem_range]
          constructor
          · rintro h
            refine ⟨a, by omega, ?_⟩
            exact Prod.ext rfl (by omega)
          · rintro ⟨x, hx, hpair⟩
            have h1 : x = a := congrArg Prod.fst hpair
            have h2 : t - x = b := congrArg Prod.snd hpair
            omega
        have hrec : (List.Nat.antidiagonalTuple (k + 1) t).length =
            ∑ j ∈ Finset.range (t + 1), (List.Nat.antidiagonalTuple k j).length := by
          rw [List.Nat.antidiagonalTuple, List.length_flatMap]
          simp only [List.length_map]
          rw [← List.sum_toFinset
            (fun a : ℕ × ℕ => (List.Nat.antidiagonalTuple k a.2).length)
            (List.Nat.nodup_antidiagonal t), hset]
          rw [Finset.sum_image]
          · exact Finset.sum_range_reflect
              (fun j => (List.Nat.antidiagonalTuple k j).length) (t + 1)
          · intro x hx y hy h
            exact congrArg Prod.fst h
        calc
          (List.Nat.antidiagonalTuple (k + 1) t).length
              = ∑ j ∈ Finset.range (t + 1), (List.Nat.antidiagonalTuple k j).length := hrec
          _ = ∑ j ∈ Finset.range (t + 1), Nat.choose (j + k - 1) (k - 1) := by
                refine Finset.sum_congr rfl ?_
                intro j hj
                exact ih j hk
          _ = ∑ j ∈ Finset.range (t + 1), Nat.choose (j + (k - 1)) (k - 1) := by
                refine Finset.sum_congr rfl ?_
                intro j hj
                congr 2
                omega
          _ = Nat.choose (t + (k - 1) + 1) ((k - 1) + 1) := by
                rw [Nat.sum_range_add_choose]
          _ = Nat.choose (t + (k + 1) - 1) ((k + 1) - 1) := by
                congr 1 <;> omega
  have hn : 0 < n := Nat.pos_of_neZero n
  have hlen' := hlen n s (Nat.succ_le_of_lt hn)
  rw [diagonalOffset, diagonalOffset, hlen']
  have hN : s + 1 + n - 1 = s + n := by omega
  rw [hN]
  have hpas := Nat.choose_succ_right (s + n) (n - 1) (by omega)
  have hsub : n - 1 + 1 = n := Nat.sub_add_cancel (Nat.succ_le_of_lt hn)
  rw [hsub] at hpas
  rw [hpas]
  exact add_comm _ _

end LeanCategories.Foundation
