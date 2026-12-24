/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
public import Mathlib.Geometry.Manifold.VectorBundle.Pullback

@[expose] public section

/-!
# Pullback of sections of a vector bundle

A `C^n` map `f : M' → M` carries a `C^n` section `s` of a vector bundle `V` over `M` to the
section `x ↦ s (f x)` of the pullback bundle `f *ᵖ V`. This is linear in `s`.
-/

open Bundle
open scoped Manifold ContDiff

namespace LeanCategories.Geometry

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  {H' : Type*} [TopologicalSpace H'] {I' : ModelWithCorners 𝕜 E' H'}
  {M' : Type*} [TopologicalSpace M'] [ChartedSpace H' M']
  {n : ℕ∞ω} (F : Type*) [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  (V : M → Type*) [TopologicalSpace (TotalSpace F V)] [∀ x, TopologicalSpace (V x)]
  [FiberBundle F V] [∀ x, AddCommGroup (V x)]

/-- The fibres of a pullback bundle are additive groups. -/
instance pullbackFibreAddCommGroup {B B' : Type*} (g : B' → B) (W : B → Type*)
    [∀ x, AddCommGroup (W x)] (x : B') : AddCommGroup ((g *ᵖ W) x) :=
  inferInstanceAs (AddCommGroup (W (g x)))

/-- The pullback of a `C^n` section along a `C^n` map is a `C^n` section of the pullback bundle. -/
theorem contMDiff_pullback_section (f : C^n⟮I', M'; I, M⟯) (s : Cₛ^n⟮I; F, V⟯) :
    ContMDiff I' (I'.prod 𝓘(𝕜, F)) n
      (fun x => TotalSpace.mk' F (E := (f : M' → M) *ᵖ V) x (s (f x))) := by
  intro x
  exact (contMDiffAt_section_iff (E := (f : M' → M) *ᵖ V) x).mpr
    (((contMDiffAt_section_iff (f x)).mp (s.contMDiff (f x))).comp x (f.contMDiff x))

variable [∀ x, Module 𝕜 (V x)] [VectorBundle 𝕜 F V]

/-- The pullback of `C^n` sections along a `C^n` map, as a linear map. -/
def pullbackSections (f : C^n⟮I', M'; I, M⟯) :
    Cₛ^n⟮I; F, V⟯ →ₗ[𝕜] Cₛ^n⟮I'; F, (f : M' → M) *ᵖ V⟯ where
  toFun s := ⟨fun x => s (f x), contMDiff_pullback_section F V f s⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp]
theorem pullbackSections_apply (f : C^n⟮I', M'; I, M⟯) (s : Cₛ^n⟮I; F, V⟯) (x : M') :
    pullbackSections F V f s x = s (f x) :=
  rfl

end LeanCategories.Geometry
