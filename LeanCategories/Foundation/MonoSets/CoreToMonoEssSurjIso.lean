/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

Every isomorphism of the category of injective maps comes from a bijection.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- Every isomorphism of the category of injective maps comes from a bijection. -/
theorem coreToMono_essSurj_iso {X Y : MonoSetCat.{u}} (e : X ≅ Y) :
    ∃ f : Core.mk X.obj ⟶ Core.mk Y.obj, coreToMono.map f = e.hom := by
  refine ⟨CoreHom.mk (toSets.mapIso e), ?_⟩
  apply WideSubcategory.hom_ext
  rfl

end LeanCategories.Foundation.MonoSets
