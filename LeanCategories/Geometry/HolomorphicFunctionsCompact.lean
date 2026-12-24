/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
public import Mathlib.Geometry.Manifold.Complex

@[expose] public section

/-!
# Holomorphic functions on a compact connected complex manifold

On a compact connected complex manifold every holomorphic function to `ℂ` is constant, so the
vector space of these functions has dimension 1.
-/

open scoped Manifold ContDiff

namespace LeanCategories.Geometry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℂ E H) [I.Boundaryless]
  (X : Type*) [TopologicalSpace X] [ChartedSpace H X] [CompactSpace X] [ConnectedSpace X]
  [IsManifold I 1 X]

/-- The constants are all holomorphic functions on a compact connected complex manifold. -/
noncomputable def constantsEquivHolomorphic : ℂ ≃ₗ[ℂ] C^ω⟮I, X; 𝓘(ℂ, ℂ), ℂ⟯ :=
  LinearEquiv.ofBijective
    { toFun := fun c => ⟨fun _ => c, contMDiff_const⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
    (by
      constructor
      · intro a b h
        obtain ⟨x⟩ := (inferInstance : Nonempty X)
        exact DFunLike.congr_fun h x
      · intro f
        obtain ⟨c, hc⟩ :=
          (f.contMDiff.mdifferentiable (by simp)).exists_eq_const_of_compactSpace
        exact ⟨c, ContMDiffMap.coe_injective hc.symm⟩
      )

@[simp]
theorem constantsEquivHolomorphic_apply (c : ℂ) (x : X) :
    constantsEquivHolomorphic I X c x = c :=
  rfl

/-- The space of holomorphic functions on a compact connected complex manifold has dimension 1. -/
theorem finrank_holomorphic : Module.finrank ℂ C^ω⟮I, X; 𝓘(ℂ, ℂ), ℂ⟯ = 1 := by
  rw [← (constantsEquivHolomorphic I X).finrank_eq, Module.finrank_self]

end LeanCategories.Geometry
