/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.ModuleOverRings
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Matrix.ToLin

@[expose] public section

/-!
# The module and the values of a bilinear form are different functors

The form `b(x, y) = x₀ * y₀` on `ℤ²` has values in `ℤ`. Its module has rank 2 and its module of
values has rank 1. The zero form on the zero module with values in `ℤ` shows that the two functors
`(R, M, W, b) ↦ (R, M)` and `(R, M, W, b) ↦ (R, W)` are not isomorphic.
-/

open CategoryTheory TensorProduct

noncomputable section

namespace LeanCategories.Lattices.Valued

open LeanCategories.Modules.Bilinear.Valued

/-- The form `b(x, y) = x₀ * y₀` on `ℤ²` with values in `ℤ`. -/
def firstCoordinateForm : BilinFormsOverRings.{0} :=
  ⟨CommRingCat.of ℤ, (fixedValueInclusion ℤ (ModuleCat.of ℤ ℤ)).obj (BilinModuleCat.ofBilinMap
    ((LinearMap.mul ℤ ℤ).compl₁₂ (LinearMap.proj 0) (LinearMap.proj 0) :
      LinearMap.BilinMap ℤ (Fin 2 → ℤ) ℤ))⟩

/-- The module of the form is `ℤ²`, of rank 2. -/
theorem module_firstCoordinateForm :
    BilinFormsOverRings.module.obj firstCoordinateForm =
        ⟨CommRingCat.of ℤ, ModuleCat.of ℤ (Fin 2 → ℤ)⟩ ∧
      Module.finrank ℤ (Fin 2 → ℤ) = 2 := by
  exact ⟨rfl, by simp⟩

/-- The module of values of the form is `ℤ`, of rank 1. -/
theorem values_firstCoordinateForm :
    BilinFormsOverRings.values.obj firstCoordinateForm =
        ⟨CommRingCat.of ℤ, ModuleCat.of ℤ ℤ⟩ ∧
      Module.finrank ℤ ℤ = 1 := by
  exact ⟨rfl, by simp⟩

/-- The zero form on the zero module with values in `ℤ`. -/
def zeroModuleForm : BilinFormsOverRings.{0} :=
  ⟨CommRingCat.of ℤ, (fixedValueInclusion ℤ (ModuleCat.of ℤ ℤ)).obj (BilinModuleCat.ofBilinMap
    (0 : LinearMap.BilinMap ℤ PUnit ℤ))⟩

/-- `(ℤ, 0)` and `(ℤ, ℤ)` are not isomorphic in the category of modules over rings. -/
theorem isEmpty_module_iso_values_zeroModuleForm :
    IsEmpty (BilinFormsOverRings.module.obj zeroModuleForm ≅
      BilinFormsOverRings.values.obj zeroModuleForm) := by
  refine ⟨fun e => ?_⟩
  have key : ∀ f g : BilinFormsOverRings.values.obj zeroModuleForm ⟶
      BilinFormsOverRings.module.obj zeroModuleForm, f = g := by
    intro f g
    have hb : f.base = g.base :=
      CommRingCat.hom_ext (RingHom.ext_int f.base.hom g.base.hom)
    refine Pseudofunctor.Grothendieck.Hom.ext _ _ hb ?_
    exact (ModuleCat.isZero_of_subsingleton (ModuleCat.of ℤ PUnit)).eq_of_tgt _ _
  let z : BilinFormsOverRings.values.obj zeroModuleForm ⟶
      BilinFormsOverRings.values.obj zeroModuleForm :=
    ⟨𝟙 _, (0 : _ ⟶ ModuleCat.of ℤ ℤ)⟩
  let o : BilinFormsOverRings.values.obj zeroModuleForm ⟶
      BilinFormsOverRings.values.obj zeroModuleForm :=
    ⟨𝟙 _, regularComparison (𝟙 (CommRingCat.of ℤ))⟩
  have h : z = o := by
    rw [← Category.comp_id z, ← Category.comp_id o, ← e.inv_hom_id, ← Category.assoc,
      ← Category.assoc, key (z ≫ e.inv) (o ≫ e.inv)]
  have h2 : (0 : _ ⟶ ModuleCat.of ℤ ℤ) = regularComparison (𝟙 (CommRingCat.of ℤ)) := by
    injection h
  have h3 : (0 : ℤ) = 1 • 1 := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h2)
    ((1 : ℤ) ⊗ₜ[ℤ] (1 : ℤ))
  simp at h3

/-- The functors `(R, M, W, b) ↦ (R, M)` and `(R, M, W, b) ↦ (R, W)` are not isomorphic. -/
theorem isEmpty_module_iso_values :
    IsEmpty (BilinFormsOverRings.module.{0} ≅ BilinFormsOverRings.values.{0}) := by
  exact ⟨fun e => isEmpty_module_iso_values_zeroModuleForm.false (e.app zeroModuleForm)⟩

end LeanCategories.Lattices.Valued

end
