/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GroupValued.Definitions
public import Mathlib.Algebra.Group.Commutator

@[expose] public section

/-!
# Commutators in the Heisenberg group

The commutator of `(a, b, c)` and `(a', b', c')` is `(0, 0, β(a, b') - β(a', b))`. Two elements
commute if and only if `β(a, b') = β(a', b)`. For `β = 0` the group is abelian.
-/

universe u v w

open scoped commutatorElement

namespace CasCatalogue.Independent.FullExtensionTrials.GroupValued

/-- The commutator `x * y * x⁻¹ * y⁻¹` is `(0, 0, β(a, b') - β(a', b))`. -/
theorem Heisenberg.commutator_eq {A : Type u} {B : Type v} {C : Type w} [AddCommGroup A]
    [AddCommGroup B] [AddCommGroup C] {β : A →+ B →+ C} (x y : Heisenberg β) :
    ⁅x, y⁆ = ⟨0, 0, β x.left y.right - β y.left x.right⟩ := by --P
  rw [commutatorElement_def]
  ext <;> simp
  abel
--E

/-- Two elements commute if and only if `β(a, b') = β(a', b)`. -/
theorem Heisenberg.commute_iff {A : Type u} {B : Type v} {C : Type w} [AddCommGroup A]
    [AddCommGroup B] [AddCommGroup C] {β : A →+ B →+ C} (x y : Heisenberg β) :
    x * y = y * x ↔ β x.left y.right = β y.left x.right := by --P
  rw [Heisenberg.ext_iff]
  simp [add_comm]
--E

/-- The Heisenberg group of the zero map is abelian. -/
theorem Heisenberg.mul_comm_of_zero {A : Type u} {B : Type v} {C : Type w} [AddCommGroup A]
    [AddCommGroup B] [AddCommGroup C] (x y : Heisenberg (0 : A →+ B →+ C)) :
    x * y = y * x := by --P
  rw [Heisenberg.commute_iff]
  simp
--E

end CasCatalogue.Independent.FullExtensionTrials.GroupValued
