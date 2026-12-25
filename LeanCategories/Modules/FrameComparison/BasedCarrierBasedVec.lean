module

public import LeanCategories.Modules.FrameComparison.Basic

@[expose] public section

/-!
# The coordinate bijection of a module with a chosen basis

In the standard basis of Rⁿ a tuple is its own coordinates.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- In the standard basis of Rⁿ a tuple is its own coordinates. -/
theorem basedCarrier_basedVec (R : Type) [Ring R] (n : ℕ) :
    basedCarrier ((Coord.fromBasedModule R (Fin n)).obj (basedVec R n)) = Equiv.refl (Fin n → R) :=
        by
  let e := Finsupp.linearEquivFunOnFinite R R (Fin n)
  let X := (Coord.fromBasedModule R (Fin n)).obj (basedVec R n)
  have hi : Coord.basisIso R (Fin n) X = e.toModuleIso := Iso.ext rfl
  have hie : (e.toModuleIso).toLinearEquiv = e := by
    apply LinearEquiv.ext
    intro x
    rw [Iso.toLinearEquiv_apply]
    simp
  change ((Coord.basisIso R (Fin n) X).toLinearEquiv.symm.trans e).toEquiv = Equiv.refl (Fin n → R)
  erw [hi, hie]
  change (e.symm.trans e).toEquiv = Equiv.refl (Fin n → R)
  ext x
  simp

end LeanCategories.Modules
