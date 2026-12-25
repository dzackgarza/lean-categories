module

public import LeanCategories.Foundation.RankedTransport.Basic

@[expose] public section

/-!
# Transport of a ranking along a bijection

The statement `mixedRadix_append`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

/-- Regrouping the factors preserves the ranks when the factor is finite. -/
theorem mixedRadix_append (m p q : ℕ) (a : Fin p → Fin m) (b : Fin q → Fin m) :
    (mixedRadix m (p + q) (Fin.append a b)).val
      = (mixedRadix m p a).val * m ^ q + (mixedRadix m q b).val := by
  have mixedRadix_val (n : ℕ) (f : Fin n → Fin m) :
      (mixedRadix m n f).val = ∑ i : Fin n, (f i).val * m ^ (n - 1 - i.val) := by
    rw [mixedRadix, Equiv.trans_apply, finFunctionFinEquiv_apply]
    rw [← Equiv.sum_comp Fin.revPerm]
    apply Fintype.sum_congr
    intro i
    simp only [Equiv.arrowCongr_apply, Equiv.refl_apply, Function.comp_apply,
      Fin.revPerm_symm, Fin.revPerm_apply, Fin.val_rev, Fin.rev_rev]
    congr 2
    omega
  rw [mixedRadix_val, mixedRadix_val, mixedRadix_val, Fin.sum_univ_add]
  simp only [Fin.append_left, Fin.append_right, Fin.val_castAdd, Fin.val_natAdd]
  have h₁ (i : Fin p) : p + q - 1 - i.val = (p - 1 - i.val) + q := by
    have hi := i.isLt
    omega
  have h₂ (j : Fin q) : p + q - 1 - (p + j.val) = q - 1 - j.val := by
    have hj := j.isLt
    omega
  simp_rw [h₁, h₂, pow_add]
  simp only [← mul_assoc]
  rw [← Finset.sum_mul]

end LeanCategories.Foundation
