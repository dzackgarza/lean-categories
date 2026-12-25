module

public import LeanCategories.Modules.IndexedFrames.Basic

@[expose] public section

/-!
# Modules with a chosen basis on any index type, and the module of polynomials

For the index type Fin n the family of coefficients is the tuple of coefficients.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- For the index type Fin n the family of coefficients is the tuple of coefficients. -/
theorem basedCarrier_eq_indexed {R : Type} [Ring R] {n : ℕ} (X : Coord R (Fin n)) :
    basedCarrier X = (indexedBasedCarrier X).trans Finsupp.equivFunOnFinite := by
  rfl

end LeanCategories.Modules
