/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GenericOperation.Definitions
public import Mathlib.GroupTheory.Perm.Fin

@[expose] public section

/-!
# The conjugation on commuting pairs

The element `x` of a group `G` sends the commuting pair `(g, h)` to `(x g x⁻¹, x h x⁻¹)`. This is an
action of `G` on the set of commuting pairs, it is the action of the inner automorphisms, and
homomorphisms respect it.
-/

universe u v

namespace CasCatalogue.Independent.FullExtensionTrials.GenericOperation

/-- The pair `(x g x⁻¹, x h x⁻¹)`. -/
def CommutingPairs.conj {G : Type u} [Group G] (x : G) (p : CommutingPairs G) :
    CommutingPairs G :=
  ⟨(x * p.val.1 * x⁻¹, x * p.val.2 * x⁻¹), by
    have h := p.property
    change x * p.val.1 * x⁻¹ * (x * p.val.2 * x⁻¹) = x * p.val.2 * x⁻¹ * (x * p.val.1 * x⁻¹)
    simp only [mul_assoc, inv_mul_cancel_left]
    rw [← mul_assoc p.val.1, h, mul_assoc]
  ⟩

/-- The conjugation by `x` is the action of the inner automorphism of `x`. -/
theorem CommutingPairs.conj_eq_map {G : Type u} [Group G] (x : G) (p : CommutingPairs G) :
    CommutingPairs.conj x p = CommutingPairs.map (MulAut.conj x).toMonoidHom p := by
  rfl

/-- The unit acts as the identity. -/
theorem CommutingPairs.conj_one {G : Type u} [Group G] (p : CommutingPairs G) :
    CommutingPairs.conj 1 p = p := by
  apply Subtype.ext
  simp [CommutingPairs.conj]

/-- A product acts as the composite. -/
theorem CommutingPairs.conj_mul {G : Type u} [Group G] (x y : G) (p : CommutingPairs G) :
    CommutingPairs.conj (x * y) p = CommutingPairs.conj x (CommutingPairs.conj y p) := by
  apply Subtype.ext
  simp [CommutingPairs.conj, mul_assoc]

/-- A homomorphism `f` sends the conjugate by `x` to the conjugate by `f x`. -/
theorem CommutingPairs.map_conj {G : Type u} {H : Type v} [Group G] [Group H] (f : G →* H) (x : G)
    (p : CommutingPairs G) :
    CommutingPairs.map f (CommutingPairs.conj x p) =
      CommutingPairs.conj (f x) (CommutingPairs.map f p) := by
  apply Subtype.ext
  simp [CommutingPairs.conj, CommutingPairs.map]

/-- A pair is fixed by all conjugations if and only if both members commute with all elements. -/
theorem CommutingPairs.conj_eq_self_iff {G : Type u} [Group G] (p : CommutingPairs G) :
    (∀ x : G, CommutingPairs.conj x p = p) ↔
      ∀ x : G, x * p.val.1 = p.val.1 * x ∧ x * p.val.2 = p.val.2 * x := by
  refine forall_congr' fun x => ?_
  rw [Subtype.ext_iff, Prod.ext_iff]
  simp [CommutingPairs.conj, mul_inv_eq_iff_eq_mul]

/-- In the symmetric group on 3 points the exchange of 0 and 1 sends the pair of the 3-cycle with
itself to the pair of the inverse 3-cycle with itself. -/
theorem CommutingPairs.conj_perm_three :
    (CommutingPairs.conj (Equiv.swap (0 : Fin 3) 1) ⟨(finRotate 3, finRotate 3), rfl⟩).val =
      ((finRotate 3)⁻¹, (finRotate 3)⁻¹) := by
  decide

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
