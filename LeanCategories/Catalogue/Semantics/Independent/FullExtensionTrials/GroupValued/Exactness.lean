/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GroupValued.Definitions
public import Mathlib.GroupTheory.Subgroup.Center

@[expose] public section

/-!
# The central extension of the Heisenberg group

The sequence `C → H(β) → A × B` is exact: the inclusion is injective, the projection is surjective
and the kernel of the projection is the image of the inclusion. This image lies in the centre.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.GroupValued

/-- The inclusion `C → H(β)` is injective. -/
theorem Heisenberg.inclusion_injective {A : Type u} {B : Type v} {C : Type w} [AddCommGroup A]
    [AddCommGroup B] [AddCommGroup C] (β : A →+ B →+ C) :
    Function.Injective (Heisenberg.inclusion β) := by
      intro x y h
      exact congrArg Heisenberg.value h

/-- The projection `H(β) → A × B` is surjective. -/
theorem Heisenberg.projection_surjective {A : Type u} {B : Type v} {C : Type w} [AddCommGroup A]
    [AddCommGroup B] [AddCommGroup C] (β : A →+ B →+ C) :
    Function.Surjective (Heisenberg.projection β) := by
      intro p
      exact ⟨⟨p.toAdd.1, p.toAdd.2, 0⟩, rfl⟩

/-- The image of the inclusion is the kernel of the projection. -/
theorem Heisenberg.range_inclusion {A : Type u} {B : Type v} {C : Type w} [AddCommGroup A]
    [AddCommGroup B] [AddCommGroup C] (β : A →+ B →+ C) :
    (Heisenberg.inclusion β).range = (Heisenberg.projection β).ker := by
      ext x
      simp only [MonoidHom.mem_range, MonoidHom.mem_ker]
      constructor
      · rintro ⟨c, rfl⟩
        rfl
      · intro h
        have h' : (x.left, x.right) = (0, 0) := congrArg Multiplicative.toAdd h
        refine ⟨Multiplicative.ofAdd x.value, ?_⟩
        apply Heisenberg.ext
        · exact (congrArg Prod.fst h').symm
        · exact (congrArg Prod.snd h').symm
        · rfl

/-- The image of the inclusion lies in the centre. -/
theorem Heisenberg.range_inclusion_le_center {A : Type u} {B : Type v} {C : Type w} [AddCommGroup A]
    [AddCommGroup B] [AddCommGroup C] (β : A →+ B →+ C) :
    (Heisenberg.inclusion β).range ≤ Subgroup.center (Heisenberg β) := by
      rintro x ⟨c, rfl⟩
      rw [Subgroup.mem_center_iff]
      intro g
      ext <;> simp [Heisenberg.inclusion, add_comm]

end CasCatalogue.Independent.FullExtensionTrials.GroupValued
