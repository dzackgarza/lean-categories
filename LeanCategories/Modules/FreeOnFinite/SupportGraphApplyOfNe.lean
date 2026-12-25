module

public import LeanCategories.Modules.FreeOnFinite.Basic

@[expose] public section

/-!
# The free module on a finite set and the module of functions

The value at an index that is not listed is 0.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The value at an index that is not listed is 0. -/
theorem supportGraph_apply_of_ne (I : Type) (R : RingCat.{0}) (k : ℕ) (a : tuples (I × R) k)
    (i : I) (h : ∀ j, (a j).1 ≠ i) : supportGraph I R k a i = 0 := by
  rw [supportGraph, _root_.sum_apply]
  apply Finset.sum_eq_zero
  intro j _
  exact Finsupp.single_eq_of_ne (Ne.symm (h j))

end LeanCategories.Modules
