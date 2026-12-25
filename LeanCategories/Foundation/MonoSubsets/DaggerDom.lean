/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The domain of the partial inverse is the image.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The domain of the partial inverse is the image. -/
theorem dagger_dom (f : X ↪ Y) : (dagger f).Dom = Set.range f := by
  ext y
  simp [dagger, PFun.mem_dom, Set.mem_range]

end LeanCategories.Foundation.MonoSets
