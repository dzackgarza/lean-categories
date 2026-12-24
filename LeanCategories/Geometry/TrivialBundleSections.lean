/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
public import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection

@[expose] public section

/-!
# Sections of a trivial vector bundle

A section of the trivial bundle with fibre `F` over `M` is a function `M → F`, and the section is
`C^n` exactly when the function is.
-/

open Bundle
open scoped Manifold ContDiff

namespace LeanCategories.Geometry

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {H : Type*} [TopologicalSpace H] (I : ModelWithCorners 𝕜 E H)
  (M : Type*) [TopologicalSpace M] [ChartedSpace H M]
  (F : Type*) [NormedAddCommGroup F] [NormedSpace 𝕜 F] (n : ℕ∞ω)

variable {M F} in
/-- A section of a trivial bundle is `C^n` exactly when it is `C^n` as a function. -/
theorem contMDiff_trivial_section_iff (s : M → F) :
    ContMDiff I (I.prod 𝓘(𝕜, F)) n (fun x => TotalSpace.mk' F (E := Bundle.Trivial M F) x (s x)) ↔
      ContMDiff I 𝓘(𝕜, F) n s := by
  simp only [ContMDiff, contMDiffAt_section_iff]
  rfl

/-- The `C^n` sections of the trivial bundle with fibre `F` are the `C^n` functions to `F`. -/
def trivialSectionsEquiv :
    Cₛ^n⟮I; F, Bundle.Trivial M F⟯ ≃ₗ[𝕜] C^n⟮I, M; 𝓘(𝕜, F), F⟯ where
  toFun s := ⟨fun x => s x, (contMDiff_trivial_section_iff I n _).mp s.contMDiff⟩
  invFun f := ⟨fun x => f x, (contMDiff_trivial_section_iff I n _).mpr f.contMDiff⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

@[simp]
theorem trivialSectionsEquiv_apply (s : Cₛ^n⟮I; F, Bundle.Trivial M F⟯) (x : M) :
    trivialSectionsEquiv I M F n s x = s x :=
  rfl

@[simp]
theorem trivialSectionsEquiv_symm_apply (f : C^n⟮I, M; 𝓘(𝕜, F), F⟯) (x : M) :
    (trivialSectionsEquiv I M F n).symm f x = f x :=
  rfl

end LeanCategories.Geometry
