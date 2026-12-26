/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

There are infinitely many injections from a set with one element to `ℕ`, so the count needs a
finite target.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- There are infinitely many injections from a set with one element to `ℕ`, so the count needs a
finite target. -/
theorem infinite_injections : Infinite (of (Fin 1) ⟶ of ℕ) := by
  refine Infinite.of_injective
    (fun n : ℕ => injection (fun _ : Fin 1 => n) (fun _ _ _ => Subsingleton.elim _ _)) ?_
  intro m n h
  have h0 := congrArg (fun g : of (Fin 1) ⟶ of ℕ => g.hom 0) h
  exact h0

end LeanCategories.Foundation.MonoSets
