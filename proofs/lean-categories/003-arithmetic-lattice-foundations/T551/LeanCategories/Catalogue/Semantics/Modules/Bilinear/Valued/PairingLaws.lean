/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Modules.Bilinear.Valued.Constructions

@[expose] public section

/-!
# The pairing and the diagonal under formed maps and restriction

Let `(f, α)` be a morphism of formed modules `(M, W, b) → (M', W', b')`. Then
`α (b (x, y)) = b' (f x, f y)`, so also the diagonals `b (x, x)` correspond. The restriction of a
form to a submodule has the pairing and the diagonal of the form.
-/

open CategoryTheory LeanCategories.Modules.Bilinear.Valued

namespace CasCatalogue.Modules.Bilinear.Valued.Constructions

universe u

variable (R : CommRingCat.{u})

/-- The pairing is the evaluation of the bilinear map of the object. -/
theorem pairing_eq_application (L : BilWFormCat R) (x y : L.carrier) :
    pairing R L (x, y) =
      bilinearApplication R L.carrier L.carrier L.value (formMap R L PUnit.unit, (x, y)) := by
  rfl

/-- The diagonal is the value of the pairing at two equal arguments. -/
theorem quadratic_eq_pairing (L : BilWFormCat R) (x : L.carrier) :
    quadratic R L x = pairing R L (x, x) := by
  rfl

/-- A formed map is compatible with the pairings. -/
theorem valueMap_pairing {X Y : BilWFormCat R} (f : X ⟶ Y) (x y : X.carrier) :
    (BilWFormCat.valueMap f).hom (pairing R X (x, y)) =
      pairing R Y ((BilWFormCat.carrierMap f).hom x, (BilWFormCat.carrierMap f).hom y) := by
  exact BilWFormCat.map_pairing f x y

/-- A formed map is compatible with the diagonals. -/
theorem valueMap_quadratic {X Y : BilWFormCat R} (f : X ⟶ Y) (x : X.carrier) :
    (BilWFormCat.valueMap f).hom (quadratic R X x) =
      quadratic R Y ((BilWFormCat.carrierMap f).hom x) := by
  exact BilWFormCat.map_pairing f x x

/-- The diagonal multiplies by the square of a scalar. -/
theorem quadratic_smul (L : BilWFormCat R) (r : R) (x : L.carrier) :
    (quadratic R L (r • x) : L.value) = (r * r) • (quadratic R L x : L.value) := by
  exact QuadraticMap.map_smul (LinearMap.BilinMap.toQuadraticMap L.formed.bilinMap) r x

/-- The diagonal of a sum has the two mixed values of the pairing as its defect. -/
theorem quadratic_add (L : BilWFormCat R) (x y : L.carrier) :
    (quadratic R L (x + y) : L.value) =
      (quadratic R L x : L.value) + (pairing R L (x, y) : L.value) +
        (pairing R L (y, x) : L.value) + (quadratic R L y : L.value) := by
  change L.formed.pairing (x + y) (x + y) = L.formed.pairing x x + L.formed.pairing x y +
    L.formed.pairing y x + L.formed.pairing y y
  rw [BilinModuleCat.pairing_add_left, BilinModuleCat.pairing_add_right,
    BilinModuleCat.pairing_add_right]
  abel

/-- The diagonal of the restriction to a submodule is the diagonal on the submodule. -/
theorem quadratic_restrict (W : ModuleCat.{u} R) (L : BilinModuleCat R W)
    (N : Submodule R L.carrier) (x : N) :
    quadratic R ((fixedValueInclusion R W).obj (L.restrict N)) x =
      quadratic R ((fixedValueInclusion R W).obj L) (x : L.carrier) := by
  rfl

end CasCatalogue.Modules.Bilinear.Valued.Constructions
