/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

Every set is the underlying set of exactly one object.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- Every set is the underlying set of exactly one object. -/
theorem toSets_obj_bijective : Function.Bijective toSets.obj := by
  constructor
  · intro X Y h
    exact WideSubcategory.ext h
  · intro X
    exact ⟨of X, rfl⟩

end LeanCategories.Foundation.MonoSets
