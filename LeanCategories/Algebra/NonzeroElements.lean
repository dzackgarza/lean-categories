/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.CategoryTheory.Types.Basic
public import Mathlib.Algebra.Polynomial.Basic
public import Mathlib.Data.ZMod.Basic

@[expose] public section

/-!
# The nonzero elements of a set with a zero

For a set `X` with a zero the set `X ∖ {0}` has its inclusion into `X`. A map that sends nonzero
elements to nonzero elements restricts to the nonzero elements, and this respects identities and
composites. An injective ring map has this property. The reduction `ℤ → ℤ/2` does not: it sends 2
to 0.
-/

open CategoryTheory Polynomial

namespace LeanCategories.Algebra

universe u

/-- The nonzero elements of a set with a zero. -/
abbrev Nonzero (X : Type u) [Zero X] : Type u := {x : X // x ≠ 0}

/-- The inclusion of the nonzero elements. -/
def nonzeroInclusion (X : Type u) [Zero X] : Nonzero X ⟶ X := TypeCat.ofHom Subtype.val

/-- A map preserves nonzero elements if it sends no nonzero element to zero. -/
def PreservesNonzero {X Y : Type u} [Zero X] [Zero Y] (f : X → Y) : Prop :=
  ∀ x, x ≠ 0 → f x ≠ 0

/-- The map of the nonzero elements. -/
def nonzeroMap {X Y : Type u} [Zero X] [Zero Y] (f : X → Y) (h : PreservesNonzero f) :
    Nonzero X ⟶ Nonzero Y :=
  TypeCat.ofHom fun x => ⟨f x.val, h x.val x.property⟩

/-- The map of the nonzero elements is the restriction of the map. -/
theorem nonzeroMap_inclusion {X Y : Type u} [Zero X] [Zero Y] (f : X → Y)
    (h : PreservesNonzero f) :
    nonzeroMap f h ≫ nonzeroInclusion Y = nonzeroInclusion X ≫ TypeCat.ofHom f := by
  rfl

/-- The identity preserves nonzero elements and restricts to the identity. -/
theorem nonzeroMap_id (X : Type u) [Zero X] :
    ∃ h : PreservesNonzero (id : X → X), nonzeroMap id h = 𝟙 (Nonzero X) := by
  exact ⟨fun _ h => h, rfl⟩

/-- Composites preserve nonzero elements and restrict to composites. -/
theorem nonzeroMap_comp {X Y Z : Type u} [Zero X] [Zero Y] [Zero Z] (f : X → Y) (g : Y → Z)
    (hf : PreservesNonzero f) (hg : PreservesNonzero g) :
    ∃ h : PreservesNonzero (g ∘ f), nonzeroMap (g ∘ f) h = nonzeroMap f hf ≫ nonzeroMap g hg := by
  exact ⟨fun x hx => hg _ (hf x hx), rfl⟩

/-- A ring homomorphism preserves nonzero elements exactly when it is injective. -/
theorem preservesNonzero_ringHom_iff {R S : Type u} [Ring R] [Ring S] (f : R →+* S) :
    PreservesNonzero f ↔ Function.Injective f := by
  rw [injective_iff_map_eq_zero]
  exact ⟨fun h x hx => by_contra fun h0 => h x h0 hx, fun h x h0 hx => h0 (h x hx)⟩

/-- The reduction from `ℤ` to `ℤ/2` does not preserve nonzero elements. -/
theorem reduction_not_preservesNonzero :
    ¬ PreservesNonzero (Int.castRingHom (ZMod 2)) := by
  intro h
  exact h 2 (by decide) (by decide)

/-- The constant polynomials: the inclusion of `R` in `R[x]` preserves nonzero elements. -/
theorem preservesNonzero_polynomial_C (R : Type u) [Ring R] :
    PreservesNonzero (Polynomial.C : R →+* R[X]) := by
  exact (preservesNonzero_ringHom_iff _).2 Polynomial.C_injective

end LeanCategories.Algebra
