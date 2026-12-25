module

public import LeanCategories.Modules.IndexedFrames.Basic

@[expose] public section

/-!
# Modules with a chosen basis on any index type, and the module of polynomials

The element of a family of coefficients is the linear combination of the basis vectors with these
coefficients.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The element of a family of coefficients is the linear combination of the basis vectors with
these coefficients. -/
theorem indexedBasedCarrier_symm_apply {R : Type} [Ring R] {I : Type} (X : Coord R I) (a : I →₀ R) :
    (indexedBasedCarrier X).symm a = a.sum fun i r => r • X.basis.obj.hom (Finsupp.single i 1) := by
  change (Coord.basisIso R I X).toLinearEquiv a = _
  calc
    _ = (Coord.basisIso R I X).toLinearEquiv (a.sum Finsupp.single) := by
      rw [Finsupp.sum_single]
    _ = a.sum fun i r => (Coord.basisIso R I X).toLinearEquiv (Finsupp.single i r) := by
      rw [map_finsuppSum]
    _ = _ := by
      apply Finsupp.sum_congr
      intro i _
      calc
        (Coord.basisIso R I X).toLinearEquiv (Finsupp.single i (a i)) =
            (Coord.basisIso R I X).toLinearEquiv (a i • Finsupp.single i 1) := by
          rw [Finsupp.smul_single_one]
        _ = a i • (Coord.basisIso R I X).toLinearEquiv (Finsupp.single i 1) :=
          map_smul _ _ _
        _ = a i • X.basis.obj.hom (Finsupp.single i 1) := by
          rw [Coord.basisIso, CategoryTheory.Iso.toLinearEquiv_apply, CategoryTheory.asIso_hom]

end LeanCategories.Modules
