module

public import LeanCategories.Modules.FrameComparison.Basic

@[expose] public section

/-!
# The coordinate bijection of a module with a chosen basis

The coordinates are linear.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The coordinates are linear. -/
theorem basedCarrier_linear {R : Type} [Ring R] {n : ℕ} (X : Coord R (Fin n)) (r : R)
    (v w : X.carrierObj) :
    basedCarrier X (r • v + w) = r • basedCarrier X v + basedCarrier X w := by
  simp only [basedCarrier, LinearEquiv.coe_toEquiv, LinearEquiv.trans_apply,
    LinearEquiv.map_add, LinearEquiv.map_smul]

end LeanCategories.Modules
