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

The functor to cardinal numbers is not faithful: the set with two elements has two bijections to
itself.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The functor to cardinal numbers is not faithful: the set with two elements has two bijections to
itself. -/
theorem toCardinalities_not_faithful : ¬ toCardinalities.{0}.Faithful := by
  intro h
  let e : Equiv.Perm (Fin 2) := Equiv.swap 0 1
  let f : of (Fin 2) ⟶ of (Fin 2) := injection e e.injective
  have hf : f = 𝟙 (of (Fin 2)) :=
    h.map_injective (Subsingleton.elim _ _)
  have h0 := congrArg (fun g : of (Fin 2) ⟶ of (Fin 2) => g.hom 0) hf
  simp [f, e, injection] at h0

end LeanCategories.Foundation.MonoSets
