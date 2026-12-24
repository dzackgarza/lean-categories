/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic
public import LeanCategories.Foundation.MonoSets.HomInjective

@[expose] public section

/-!
# Sets and injective maps

`|X| ≤ |Y|` holds exactly when there is an injection from `X` to `Y`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- `|X| ≤ |Y|` holds exactly when there is an injection from `X` to `Y`. -/
theorem mk_le_mk_iff (X Y : MonoSetCat.{u}) :
    toCardinalities.obj X ≤ toCardinalities.obj Y ↔ ¬ IsEmpty (X ⟶ Y) := by
  change Cardinal.mk X.obj ≤ Cardinal.mk Y.obj ↔ ¬ IsEmpty (X ⟶ Y)
  rw [Cardinal.le_def, not_isEmpty_iff]
  constructor
  · rintro ⟨e⟩
    refine ⟨⟨TypeCat.ofHom e, ?_⟩⟩
    exact (mono_iff_injective _).mpr e.injective
  · rintro ⟨f⟩
    exact ⟨toEmbedding f⟩

end LeanCategories.Foundation.MonoSets
