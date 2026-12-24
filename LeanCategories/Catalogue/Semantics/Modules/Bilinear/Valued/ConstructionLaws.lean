/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Modules.Bilinear.Valued.Constructions

@[expose] public section

/-!
# Bilinear maps are the functions that are bilinear

The set of bilinear maps `M × N → W` is the set of the functions on the set `M × N` that are
additive and compatible with the scalars in each argument. The inclusion into all functions is
injective, and admission is its inverse on the bilinear functions. A formed object is given by
its carrier, its values and its bilinear map.
-/

open CategoryTheory LeanCategories.Modules.Bilinear.Valued

namespace CasCatalogue.Modules.Bilinear.Valued.Constructions

universe u

variable (R : CommRingCat.{u}) (M N W : ModuleCat.{u} R)

/-- Two bilinear maps with the same function are equal. -/
theorem bilinearInclusion_injective : Function.Injective (bilinearInclusion R M N W) := by
  intro b c h
  refine LinearMap.ext fun x => LinearMap.ext fun y => ?_
  exact congrFun h (x, y)

/-- A function on `M × N` comes from a bilinear map exactly when it is bilinear. -/
theorem mem_range_bilinearInclusion (f : M × N → W) :
    f ∈ Set.range (bilinearInclusion R M N W) ↔ IsBilinearMap R (fun x y => f (x, y)) := by
  constructor
  · rintro ⟨b, rfl⟩
    let c : M →ₗ[R] N →ₗ[R] W := b
    exact ⟨fun x y z => LinearMap.map_add₂ c x y z, fun r x y => LinearMap.map_smul₂ c r x y,
      fun x y z => (c x).map_add y z, fun r x y => (c x).map_smul r y⟩
  · intro h
    exact ⟨h.toLinearMap, rfl⟩

/-- The function of an admitted bilinear function is the given function. -/
theorem admitBilinear_inclusion (f : M × N → W) (h : IsBilinearMap R (fun x y => f (x, y))) :
    bilinearInclusion R M N W (admitBilinear R M N W f h PUnit.unit) = f := by
  rfl

/-- The admission of the function of a bilinear map gives the bilinear map back. -/
theorem admitBilinear_of_inclusion (b : bilinearMaps R M N W)
    (h : IsBilinearMap R (fun x y => bilinearInclusion R M N W b (x, y))) :
    admitBilinear R M N W (bilinearInclusion R M N W b) h PUnit.unit = b := by
  exact bilinearInclusion_injective R M N W rfl

/-- The function of a bilinear map is its evaluation. -/
theorem bilinearApplication_eq (b : bilinearMaps R M N W) (x : M) (y : N) :
    bilinearApplication R M N W (b, (x, y)) = bilinearInclusion R M N W b (x, y) := by
  rfl

/-- The formed object `(M, W, b)` has the bilinear map `b`. -/
theorem formMap_formed (b : bilinearMaps R M M W) :
    formMap R (formed R M W b) PUnit.unit = b := by
  rfl

/-- The object `(M, b)` with the fixed values `W` becomes `(M, W, b)` in the category with variable
values. -/
theorem fixedValueInclusion_bilinear (b : bilinearMaps R M M W) :
    (fixedValueInclusion R W).obj (bilinear R M W b) = formed R M W b := by
  rfl

/-- Every formed object is the formed object of its carrier, its values and its bilinear map. -/
theorem formed_formMap (L : BilWFormCat R) :
    formed R L.carrier L.value (formMap R L PUnit.unit) = L := by
  have h : (TensorProduct.lift.equiv (.id R) L.carrier L.carrier L.value) L.formed.bilinMap =
      L.form := LinearEquiv.apply_symm_apply _ _
  change BilWFormCat.of L.carrier L.value
    ((TensorProduct.lift.equiv (.id R) L.carrier L.carrier L.value) L.formed.bilinMap) = L
  rw [h]
  rfl

end CasCatalogue.Modules.Bilinear.Valued.Constructions
