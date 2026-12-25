module

public import LeanCategories.Modules.BasedVectors.Basic

@[expose] public section

/-!
# The standard and the permuted basis of Rⁿ

The basis vector with the number i of the permuted basis is e_{σ(i)}.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The basis vector with the number i of the permuted basis is e_{σ(i)}. -/
theorem permutedBasedVec_frame (R : Type) [Ring R] (n : ℕ) (σ : Equiv.Perm (Fin n)) (i : Fin n) :
    (permutedBasedVec R n σ).obj.hom (Finsupp.single i 1) = Pi.single (σ i) 1 := by
  show (((Finsupp.domLCongr σ).trans (Finsupp.linearEquivFunOnFinite R R (Fin n))) :
      (Fin n →₀ R) ≃ₗ[R] (Fin n → R)) (Finsupp.single i 1) = Pi.single (σ i) 1
  rw [LinearEquiv.trans_apply, Finsupp.domLCongr_single, Finsupp.linearEquivFunOnFinite_single]

end LeanCategories.Modules
