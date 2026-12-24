/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.StructuredLifts.Definitions
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.StructuredLifts.ResidueFour

@[expose] public section

/-!
# The two lifts of the reduction ℤ/4 → ℤ/2 through itself

The lifts of the reduction `q : ℤ/4 → ℤ/2` through itself are the identity and the multiplication by
3. The kernel of `q` is `{0, 2}`, the group of the homomorphisms from ℤ/4 to it has 2 elements, and
the element that is not 0 exchanges the two lifts. The multiplication by 3 exchanges them too.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.StructuredLifts

/-- The kernel of the reduction is `{0, 2}`. -/
theorem mem_ker_reduction (a : ZMod 4) : a ∈ reduction.ker ↔ a = 0 ∨ a = 2 := by
  revert a
  change ∀ a, reduction a = 0 ↔ a = 0 ∨ a = 2
  decide

/-- The multiplication by 3 on ℤ/4. -/
def timesThree : ZMod 4 →+ ZMod 4 := AddMonoidHom.mulLeft 3

/-- The identity as a lift. -/
def identityLift : Lift reduction reduction := ⟨AddMonoidHom.id (ZMod 4), rfl⟩

/-- The multiplication by 3 as a lift. -/
def timesThreeLift : Lift reduction reduction :=
  ⟨timesThree, by
    exact (lift_reduction_iff timesThree).mpr (Or.inr rfl)
  ⟩

/-- There are exactly these two lifts, and they are different. -/
theorem lift_eq_or_eq (k : Lift reduction reduction) :
    k = identityLift ∨ k = timesThreeLift := by
  have ext4 : ∀ f g : ZMod 4 →+ ZMod 4, f 1 = g 1 → f = g := by
    intro f g h
    ext a
    have ha : a = a.val • (1 : ZMod 4) := by simp
    rw [ha, map_nsmul, map_nsmul, h]
  rcases (lift_reduction_iff k.val).mp k.property with h | h
  · exact Or.inl (Subtype.ext (ext4 _ _ h))
  · exact Or.inr (Subtype.ext (ext4 _ _ h))

/-- The number of the lifts is 2. -/
theorem card_lift_reduction : Nat.card (Lift reduction reduction) = 2 := by
  rw [Nat.card_eq_two_iff]
  refine ⟨identityLift, timesThreeLift, ?_, ?_⟩
  · intro h
    have h1 : (1 : ZMod 4) = 3 * 1 := DFunLike.congr_fun (congrArg Subtype.val h) 1
    exact absurd h1 (by decide)
  · ext k
    simpa using lift_eq_or_eq k

/-- The composite with the multiplication by 3 exchanges the two lifts. -/
theorem timesThree_exchanges_lifts :
    timesThree.comp identityLift.val = timesThreeLift.val ∧
      timesThree.comp timesThreeLift.val = identityLift.val := by
  refine ⟨rfl, ?_⟩
  ext a
  exact (by decide : ∀ a : ZMod 4, 3 * (3 * a) = a) a

/-- The group of the homomorphisms from ℤ/4 to the kernel `{0, 2}` has 2 elements. -/
theorem card_hom_ker_reduction : Nat.card (ZMod 4 →+ reduction.ker) = 2 := by
  have e : (ZMod 4 →+ reduction.ker) ≃ Lift reduction reduction :=
    { toFun t := translate t identityLift
      invFun k := difference k identityLift
      left_inv t := difference_translate t identityLift
      right_inv k := translate_difference k identityLift }
  rw [Nat.card_congr e, card_lift_reduction]

/-- The homomorphism `a ↦ 2 a` to the kernel sends the first lift to the second. -/
theorem translate_identityLift :
    ∃ t : ZMod 4 →+ reduction.ker, (∀ a, (t a : ZMod 4) = 2 * a) ∧
      translate t identityLift = timesThreeLift := by
  refine ⟨difference timesThreeLift identityLift, ?_, translate_difference _ _⟩
  intro a
  exact (by decide : ∀ a : ZMod 4, 3 * a - a = 2 * a) a

end CasCatalogue.Independent.FullExtensionTrials.StructuredLifts
