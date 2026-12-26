/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSums.Basic

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The statement `copair_injective_iff`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

theorem copair_injective_iff {X Y Z : Type u} (h : X → Z) (k : Y → Z) :
    Function.Injective (Sum.elim h k) ↔
      Function.Injective h ∧ Function.Injective k ∧ Disjoint (Set.range h) (Set.range k) := by
  rw [Sum.elim_injective]
  constructor
  · rintro ⟨hh, hk, hne⟩
    refine ⟨hh, hk, ?_⟩
    rw [Set.disjoint_left]
    rintro x ⟨a, ha⟩ ⟨b, hb⟩
    exact hne a b (ha.trans hb.symm)
  · rintro ⟨hh, hk, hdisj⟩
    refine ⟨hh, hk, fun a b hab => ?_⟩
    exact (Set.disjoint_left.mp hdisj ⟨a, rfl⟩) ⟨b, hab.symm⟩

end LeanCategories.Foundation.MonoSets
