/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Quandle
public import Mathlib.Data.Set.Operations

@[expose] public section

/-!
# The image of a morphism of quandles

A map of racks that respects `◃` also respects the inverse operation `◃⁻¹`. Therefore its image is
closed under both operations. A quandle is a rack, so the statements hold for quandles.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.Construction

open Quandles

/-- A morphism respects the inverse operation. -/
theorem map_invAct {Q R : Type*} [Rack Q] [Rack R] (f : Q →◃ R) (x y : Q) :
    f (x ◃⁻¹ y) = f x ◃⁻¹ f y := by
      rw [← Rack.left_cancel (f x), ← ShelfHom.map_act, Rack.act_invAct_eq, Rack.act_invAct_eq]

/-- The image of a morphism is closed under `◃`. -/
theorem act_mem_range {Q R : Type*} [Rack Q] [Rack R] (f : Q →◃ R) {u v : R}
    (hu : u ∈ Set.range f) (hv : v ∈ Set.range f) : u ◃ v ∈ Set.range f := by
      obtain ⟨x, rfl⟩ := hu
      obtain ⟨y, rfl⟩ := hv
      exact ⟨x ◃ y, ShelfHom.map_act f⟩

/-- The image of a morphism is closed under `◃⁻¹`. -/
theorem invAct_mem_range {Q R : Type*} [Rack Q] [Rack R] (f : Q →◃ R) {u v : R}
    (hu : u ∈ Set.range f) (hv : v ∈ Set.range f) : u ◃⁻¹ v ∈ Set.range f := by
      obtain ⟨x, rfl⟩ := hu
      obtain ⟨y, rfl⟩ := hv
      exact ⟨x ◃⁻¹ y, map_invAct f x y⟩

end CasCatalogue.Independent.FullExtensionTrials.Construction
