/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Presentations.Isomorphism

@[expose] public section

/-!
# The groups of units of the two presentations

The isomorphism of the two rings gives an isomorphism of their groups of units, which is compatible
with the inclusions of the units. The unit `1 + x` with the inverse `x - 1` goes to the unit `y`
with the inverse `y - 2`.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.Presentations

/-- The isomorphism of the groups of units. -/
noncomputable def unitsComparison : RootTwoˣ ≃* Shiftedˣ := Units.mapEquiv comparison.toMulEquiv

/-- The isomorphism is compatible with the inclusions of the units. -/
theorem unitsComparison_val (v : RootTwoˣ) :
    (unitsComparison v : Shifted) = comparison (v : RootTwo) := by
  rfl

/-- The unit `1 + x` with the inverse `x - 1`. -/
noncomputable def oneAddX : RootTwoˣ where
  val := 1 + x
  inv := x - 1
  val_inv := by
    linear_combination x_sq
  inv_val := by
    linear_combination x_sq

/-- The unit `y` with the inverse `y - 2`. -/
noncomputable def unitY : Shiftedˣ where
  val := y
  inv := y - 2
  val_inv := by
    linear_combination y_sq
  inv_val := by
    linear_combination y_sq

/-- The unit `1 + x` goes to the unit `y`. -/
theorem unitsComparison_oneAddX : unitsComparison oneAddX = unitY := by
  exact Units.ext comparison_one_add_x

/-- The square of the unit `1 + x` is `3 + 2 x`, and the square of `y` is `1 + 2 y`. -/
theorem sq_units :
    (oneAddX ^ 2 : RootTwoˣ).val = 3 + 2 * x ∧ (unitY ^ 2 : Shiftedˣ).val = 1 + 2 * y := by
  constructor
  · change (1 + x) ^ 2 = 3 + 2 * x
    linear_combination x_sq
  · change y ^ 2 = 1 + 2 * y
    linear_combination y_sq

end CasCatalogue.Independent.FullExtensionTrials.Presentations
