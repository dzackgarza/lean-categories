module

public import LeanCategories.Foundation.RankedPower.Basic

@[expose] public section

/-!
# Positions in a finite power and the number of tuples with a given sum

The statement `mixedRadix_val`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem mixedRadix_val (m n : ℕ) (a : Fin n → Fin m) :
    (mixedRadix m n a).val = ∑ i : Fin n, (a i).val * m ^ (n - 1 - i.val) := by
  rw [mixedRadix, Equiv.trans_apply, finFunctionFinEquiv_apply]
  rw [← Equiv.sum_comp Fin.revPerm]
  apply Fintype.sum_congr
  intro i
  simp only [Equiv.arrowCongr_apply, Equiv.refl_apply, Function.comp_apply,
    Fin.revPerm_symm, Fin.revPerm_apply, Fin.val_rev, Fin.rev_rev]
  congr 2
  omega

end LeanCategories.Foundation
