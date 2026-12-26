/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

Between finite sets with `m` and `n` elements there are `n (n - 1) ⋯ (n - m + 1)` injections.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- Between finite sets with `m` and `n` elements there are `n (n - 1) ⋯ (n - m + 1)` injections. -/
theorem card_injections (X Y : MonoSetCat.{u}) [Finite X.obj] [Finite Y.obj] :
    Nat.card (X ⟶ Y) = (Nat.card Y.obj).descFactorial (Nat.card X.obj) := by
  classical
  have : Fintype X.obj := Fintype.ofFinite _
  have : Fintype Y.obj := Fintype.ofFinite _
  have e : (X ⟶ Y) ≃ (X.obj ↪ Y.obj) :=
    { toFun := fun f => ⟨f.hom, (mono_iff_injective f.hom).mp f.property⟩
      invFun := fun g => injection g g.injective
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card,
    Nat.card_eq_fintype_card]
  exact Fintype.card_embedding_eq

end LeanCategories.Foundation.MonoSets
