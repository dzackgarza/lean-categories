module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.RankedSet.Basic
public import LeanCategories.Foundation.RankedPower.Basic
public import Mathlib.Data.Fin.Tuple.NatAntidiagonal
public import Mathlib.Algebra.BigOperators.Fin
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRank
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRankApply
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRankSymmApply

@[expose] public section

/-!
# The diagonal order of the tuples of natural numbers, and the power of a ranked set

The statement `diagonalRank_two`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem diagonalRank_two (i j : ℕ) : diagonalRank 2 ![i, j] = (i + j) * (i + j + 1) / 2 + i := by
  rw [diagonalRank_apply 2 ![i, j], Fin.sum_univ_two]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
  set s := i + j with hs
  have hidx : (List.Nat.antidiagonalTuple 2 s).idxOf ![i, j] = i := by
    have hmem : ![i, j] ∈ List.Nat.antidiagonalTuple 2 s := by
      rw [List.Nat.mem_antidiagonalTuple, hs]
      simp [Fin.sum_univ_two]
    have hlt : (List.Nat.antidiagonalTuple 2 s).idxOf ![i, j]
        < (List.Nat.antidiagonalTuple 2 s).length := List.idxOf_lt_length_of_mem hmem
    have hget : ∀ k (hk : k < (List.Nat.antidiagonalTuple 2 s).length),
        (List.Nat.antidiagonalTuple 2 s)[k]'hk = ![k, s - k] := by
      intro k hk
      have hk' : k < s + 1 := by
        simpa only [List.Nat.antidiagonalTuple_two, List.length_map, List.Nat.length_antidiagonal]
          using hk
      simp only [List.Nat.antidiagonalTuple_two, List.Nat.antidiagonal, List.map_map,
        Function.comp_def, List.getElem_map, List.getElem_range (by simp only [List.length_range]; omega)]
    have hentry := hget (List.idxOf ![i, j] (List.Nat.antidiagonalTuple 2 s)) hlt
    rw [List.getElem_idxOf hlt] at hentry
    exact (Matrix.vecCons_inj.mp hentry).1.symm
  rw [hidx]
  show Nat.choose (s + 2 - 1) 2 + i = s * (s + 1) / 2 + i
  rw [show s + 2 - 1 = s + 1 by omega, Nat.choose_two_right, show s + 1 - 1 = s by omega]
  congr 1
  exact congrArg (· / 2) (Nat.mul_comm _ _)

end LeanCategories.Foundation
