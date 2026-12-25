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

The statement `RankedSet.power_one_indexOf`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.power_one_indexOf (E : RankedSet) (x : Fin 1 → E.carrier) :
    (E.power 1).indexOf x = E.indexOf (x 0) := by
  rcases E with ⟨X, shape, ranking⟩
  cases shape with
  | finite m =>
      change RankingData X (Fin m) at ranking
      change (mixedRadix m 1 (fun i => (ranking.rank (x i) : Fin m))).val =
        (ranking.rank (x 0)).val
      rw [mixedRadix, Equiv.trans_apply, finFunctionFinEquiv_apply]
      simp
  | omega =>
      change RankingData X ℕ at ranking
      have hx : (fun i => ranking.rank (x i)) = ![ranking.rank (x 0)] := by
        funext i
        have hi : i = 0 := Subsingleton.elim _ _
        subst i
        rfl
      change diagonalRank 1 (fun i => ranking.rank (x i)) = ranking.rank (x 0)
      simp [diagonalRank, diagonalOffset, List.Nat.antidiagonalTuple_one, hx]

end LeanCategories.Foundation
