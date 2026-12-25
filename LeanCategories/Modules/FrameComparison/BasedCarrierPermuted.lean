module

public import LeanCategories.Modules.FrameComparison.Basic

@[expose] public section

/-!
# The coordinate bijection of a module with a chosen basis

In the permuted basis the coordinate with the number i is the entry σ(i).
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- In the permuted basis the coordinate with the number i is the entry σ(i). -/
theorem basedCarrier_permuted (R : Type) [Ring R] (n : ℕ) (σ : Equiv.Perm (Fin n))
    (v : Fin n → R) (i : Fin n) :
    basedCarrier ((Coord.fromBasedModule R (Fin n)).obj (permutedBasedVec R n σ)) v i = v (σ i) :=
        by
  have h : Coord.basisIso R (Fin n)
      ((Coord.fromBasedModule R (Fin n)).obj (permutedBasedVec R n σ)) =
      ((Finsupp.domLCongr σ).trans
        (Finsupp.linearEquivFunOnFinite R R (Fin n))).toModuleIso := by
    apply Iso.ext
    rfl
  unfold basedCarrier
  rw [h]
  change ((((Finsupp.domLCongr σ).trans
    (Finsupp.linearEquivFunOnFinite R R (Fin n))).symm) v) i = _
  rw [LinearEquiv.symm_trans_apply, Finsupp.domLCongr_symm]
  rfl

end LeanCategories.Modules
