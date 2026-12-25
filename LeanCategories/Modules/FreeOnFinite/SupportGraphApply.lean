module

public import LeanCategories.Modules.FreeOnFinite.Basic

@[expose] public section

/-!
# The free module on a finite set and the module of functions

The value at a listed index, when no index occurs twice.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The value at a listed index, when no index occurs twice. -/
theorem supportGraph_apply (I : Type) (R : RingCat.{0}) (k : ℕ) (a : tuples (I × R) k)
    (h : Function.Injective fun j => (a j).1) (j : Fin k) : supportGraph I R k a (a j).1 = (a j).2
        := by
  have hne : ∀ i j : Fin k, i ≠ j → (a i).1 ≠ (a j).1 := by
    intro i j hij
    exact h.ne hij
  rw [supportGraph, _root_.sum_apply]
  rw [Finset.sum_eq_single (f := fun i => Finsupp.single (a i).1 (a i).2 ((a j).1)) j
    (fun i _ hi => Finsupp.single_eq_of_ne (Ne.symm (hne i j hi)))
    (fun hf => absurd (Finset.mem_univ j) hf)]
  rw [Finsupp.single_eq_same]

end LeanCategories.Modules
