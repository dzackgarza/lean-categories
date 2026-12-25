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

The statement `RankedSet.power_indexOf_finite`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem RankedSet.power_indexOf_finite {m : ℕ} (E : RankedSet) (h : E.shape = .finite m) (n : ℕ)
    (x : Fin n → E.carrier) :
    (E.power n).indexOf x = ∑ i : Fin n, E.indexOf (x i) * m ^ (n - 1 - i.val) := by
  have mixedRadix_val (n : ℕ) (a : Fin n → Fin m) :
      (mixedRadix m n a).val = ∑ i : Fin n, (a i).val * m ^ (n - 1 - i.val) := by
    rw [mixedRadix, Equiv.trans_apply, finFunctionFinEquiv_apply]
    rw [← Equiv.sum_comp Fin.revPerm]
    apply Fintype.sum_congr
    intro i
    simp only [Equiv.arrowCongr_apply, Equiv.refl_apply, Function.comp_apply,
      Fin.revPerm_symm, Fin.revPerm_apply, Fin.val_rev, Fin.rev_rev]
    congr 2
    omega
  obtain ⟨X, shape, ranking⟩ := E
  simp only at h
  subst shape
  cases n with
  | zero => rfl
  | succ n =>
      change (mixedRadix m (n + 1) (fun i => ranking.rank (x i))).val = _
      simpa only [RankedSet.indexOf, SelectedOrderType.Index.val] using
        (mixedRadix_val (n + 1) (fun i => ranking.rank (x i)))

end LeanCategories.Foundation
