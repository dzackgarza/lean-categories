module

public import LeanCategories.Modules.FrameComparison.Basic

@[expose] public section

/-!
# The coordinate bijection of a module with a chosen basis

The element with the coordinates a is the sum of the basis vectors with the coefficients a.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The element with the coordinates a is the sum of the basis vectors with the coefficients a. -/
theorem basedCarrier_symm_apply {R : Type} [Ring R] {n : ℕ} (X : Coord R (Fin n)) (a : Fin n → R) :
    (basedCarrier X).symm a = ∑ i, a i • X.basis.obj.hom (Finsupp.single i 1) := by
  have h : (basedCarrier X).symm
      = ((Finsupp.linearEquivFunOnFinite R R (Fin n)).symm.trans
          (Coord.basisIso R (Fin n) X).toLinearEquiv).toEquiv := by
    unfold basedCarrier
    rw [← LinearEquiv.toEquiv_symm, LinearEquiv.trans_symm, LinearEquiv.symm_symm]
  have happ2 : ((Finsupp.linearEquivFunOnFinite R R (Fin n)).symm.trans
        (Coord.basisIso R (Fin n) X).toLinearEquiv).toEquiv a
      = (Coord.basisIso R (Fin n) X).toLinearEquiv
          ((Finsupp.linearEquivFunOnFinite R R (Fin n)).symm a) := rfl
  have happ : ∀ y : (Fin n →₀ R), (Coord.basisIso R (Fin n) X).toLinearEquiv y
      = X.basis.obj.hom y := by
    intro y
    rw [Coord.basisIso, CategoryTheory.Iso.toLinearEquiv_apply, CategoryTheory.asIso_hom]
  have hE : (Finsupp.linearEquivFunOnFinite R R (Fin n)).symm a
      = ∑ i, a i • Finsupp.single i 1 := by
    ext j
    rw [congrFun (Finsupp.linearEquivFunOnFinite_symm_apply R R (Fin n) a) j]
    simp [Finsupp.single_apply]
  rw [h, happ2, hE, map_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [LinearEquiv.map_smul, happ]

end LeanCategories.Modules
