/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

The comparison of the two functors is the identity function at every set.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The comparison of the two functors is the identity function at every set. -/
theorem coreTriangle_app (X) : (coreTriangle.hom.app X) = 𝟙 _ := by
  rfl

end LeanCategories.Foundation.MonoSets
