module

public import LeanCategories.Modules.BasedVectors.Basic

@[expose] public section

/-!
# The coordinate bijection of a module with a chosen basis

The definitions, without the statements about them.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The coordinates of an element with respect to the chosen basis. The family is natural for
morphisms that carry basis to basis, and not for all linear maps. -/
noncomputable def basedCarrier {R : Type} [Ring R] {n : ℕ} (X : Coord R (Fin n)) :
    X.carrierObj ≃ (Fin n → R) :=
  ((Coord.basisIso R (Fin n) X).toLinearEquiv.symm.trans
    (Finsupp.linearEquivFunOnFinite R R (Fin n))).toEquiv

end LeanCategories.Modules
