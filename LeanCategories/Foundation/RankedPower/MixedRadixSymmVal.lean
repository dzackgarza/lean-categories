module

public import LeanCategories.Foundation.RankedPower.Basic

@[expose] public section

/-!
# Positions in a finite power and the number of tuples with a given sum

The statement `mixedRadix_symm_val`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

theorem mixedRadix_symm_val (m n : ℕ) (k : Fin (m ^ n)) (i : Fin n) :
    ((mixedRadix m n).symm k i).val = k.val / m ^ (n - 1 - i.val) % m := by
  simp [mixedRadix, Nat.sub_sub, Nat.add_comm]

end LeanCategories.Foundation
