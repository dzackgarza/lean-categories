module

public import LeanCategories.Modules.FrameComparison.Basic

@[expose] public section

/-!
# The coordinate bijection of a module with a chosen basis

A morphism that carries basis to basis keeps the coordinates.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- A morphism that carries basis to basis keeps the coordinates. -/
theorem basedCarrier_strict_natural {R : Type} [Ring R] {n : ℕ} {X Y : BasedModule R (Fin n)}
    (f : X ⟶ Y) (v : X.obj.right) :
    basedCarrier ((Coord.fromBasedModule R (Fin n)).obj Y) (f.hom.right v)
      = basedCarrier ((Coord.fromBasedModule R (Fin n)).obj X) v := by
  change (Finsupp.linearEquivFunOnFinite R R (Fin n))
      ((Coord.basisIso R (Fin n) ((Coord.mk Y))).toLinearEquiv.symm
        (f.hom.right v)) =
    (Finsupp.linearEquivFunOnFinite R R (Fin n))
      ((Coord.basisIso R (Fin n) ((Coord.mk X))).toLinearEquiv.symm v)
  apply (Finsupp.linearEquivFunOnFinite R R (Fin n)).toEquiv.apply_eq_iff_eq.mpr
  rw [LinearEquiv.symm_apply_eq]
  change f.hom.right v = Y.obj.hom
    ((Coord.basisIso R (Fin n) ((Coord.mk X))).toLinearEquiv.symm v)
  rw [← StructuredArrow.w f.hom]
  simp
  exact congrArg (fun w => f.hom.right w)
    ((Coord.basisIso R (Fin n) (Coord.mk X)).toLinearEquiv.apply_symm_apply v).symm

end LeanCategories.Modules
