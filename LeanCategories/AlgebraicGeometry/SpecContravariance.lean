/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.AlgebraicGeometry.GammaSpecAdjunction
public import Mathlib.Algebra.Category.Ring.Under.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.RingTheory.Localization.FractionRing

@[expose] public section

/-!
# The spectrum reverses the direction of ring maps

`Spec` is a functor from the opposite of the category of commutative rings to schemes. A ring map
`f : A → B` gives `Spec f : Spec B → Spec A`, and `Spec (g ∘ f) = Spec f ∘ Spec g`. On points it is
the preimage of prime ideals. Different ring maps give different maps of schemes.
-/

open CategoryTheory AlgebraicGeometry Opposite

namespace LeanCategories.AlgebraicGeometry

universe u v w

/-- The maps in the opposite category: `op` reverses the order of composition. -/
theorem op_comp_eq {C : Type u} [Category.{v} C] {A B D : C} (f : A ⟶ B) (g : B ⟶ D) :
    (f ≫ g).op = g.op ≫ f.op := by
  rfl

/-- The opposite of the opposite of a category is equivalent to the category, and the equivalence
sends `op (op X)` to `X`. -/
theorem opOp_comparison (C : Type u) [Category.{v} C] :
    (unopUnop C).IsEquivalence ∧ ∀ X : C, (unopUnop C).obj (op (op X)) = X := by
  exact ⟨inferInstance, fun _ => rfl⟩

variable {A B C : CommRingCat.{u}}

/-- `Spec (g ∘ f) = Spec f ∘ Spec g`. -/
theorem spec_map_comp (f : A ⟶ B) (g : B ⟶ C) :
    Scheme.Spec.map (f ≫ g).op = Scheme.Spec.map g.op ≫ Scheme.Spec.map f.op := by
  exact Scheme.Spec.map_comp g.op f.op

/-- `Spec` of the identity of a ring is the identity. -/
theorem spec_map_id (A : CommRingCat.{u}) :
    Scheme.Spec.map (𝟙 A).op = 𝟙 (Spec A) := by
  exact Scheme.Spec.map_id (op A)

/-- `Spec f` sends a prime ideal of `B` to its preimage in `A`. -/
theorem spec_map_point (f : A ⟶ B) (p : Spec B) :
    (Spec.map f p).asIdeal = p.asIdeal.comap f.hom := by
  rfl

/-- Two ring maps with the same map of spectra are equal. -/
theorem spec_map_injective (f g : A ⟶ B) (h : Scheme.Spec.map f.op = Scheme.Spec.map g.op) :
    f = g := by
  exact Spec.map_injective h

/-- For `ℤ → ℚ` the map of spectra goes from `Spec ℚ` to `Spec ℤ` and sends the point of `Spec ℚ`
to the zero ideal. -/
theorem spec_int_rat_point (p : Spec (CommRingCat.of ℚ)) :
    (Spec.map (CommRingCat.ofHom (Int.castRingHom ℚ)) p).asIdeal = ⊥ := by
  rw [spec_map_point]
  have hp : p.asIdeal = ⊥ := by
    rcases Ideal.eq_bot_or_top (K := ℚ) p.asIdeal with h | h
    · exact h
    · exact absurd h p.isPrime.ne_top
  rw [hp]
  exact (RingHom.injective_iff_ker_eq_bot _).1 Int.cast_injective

end LeanCategories.AlgebraicGeometry
