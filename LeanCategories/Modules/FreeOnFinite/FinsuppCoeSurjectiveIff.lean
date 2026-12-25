module

public import LeanCategories.Modules.FreeOnFinite.Basic

@[expose] public section

/-!
# The free module on a finite set and the module of functions

Every function has finite support exactly when the index set is finite.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- Every function has finite support exactly when the index set is finite. -/
theorem finsupp_coe_surjective_iff (R : Type) [Ring R] [Nontrivial R] (I : Type) :
    Function.Surjective (fun f : I →₀ R => (f : I → R)) ↔ Finite I := by
  constructor
  · intro h
    obtain ⟨f, hf⟩ := h (fun _ => 1)
    have hsupp : (f.support : Set I) = Set.univ := by
      ext i
      constructor
      · intro _
        exact Set.mem_univ i
      · intro _
        rw [Finset.mem_coe, Finsupp.mem_support_iff]
        intro h0
        have h1 : f i = 1 := by simpa using congrFun hf i
        exact one_ne_zero (h1.symm.trans h0)
    have hfin : (Set.univ : Set I).Finite := by
      rw [← hsupp]
      exact Finset.finite_toSet f.support
    exact Set.finite_univ_iff.mp hfin
  · intro hI g
    exact ⟨Finsupp.equivFunOnFinite.symm g, rfl⟩

end LeanCategories.Modules
