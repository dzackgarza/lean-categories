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

Every cardinal number is the cardinality of a set.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- Every cardinal number is the cardinality of a set. -/
theorem toCardinalities_surjective : Function.Surjective toCardinalities.{u}.obj := by
  intro c
  exact ⟨of c.out, Cardinal.mk_out c⟩

end LeanCategories.Foundation.MonoSets
