/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.SetTheory.Cardinal.Finite

@[expose] public section

/-!
# Lifts through the reduction ℤ/4 → ℤ/2

Let `q : ℤ/4 → ℤ/2` be the reduction. An endomorphism `k` of ℤ/4 with `q ∘ k = q` has `k 1 = 1` or
`k 1 = 3`, and both occur. There is no homomorphism `k : ℤ/2 → ℤ/4` with `q ∘ k = id`. There are 8
pairs `(a, b)` in `ℤ/4 × ℤ/4` with `q a = q b`.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.StructuredLifts

/-- The reduction `ℤ/4 → ℤ/2`. -/
def reduction : ZMod 4 →+ ZMod 2 :=
  (ZMod.castHom (by decide : 2 ∣ 4) (ZMod 2)).toAddMonoidHom

/-- The lifts of the reduction through itself are the endomorphisms with `k 1 = 1` or `k 1 = 3`. -/
theorem lift_reduction_iff (k : ZMod 4 →+ ZMod 4) :
    reduction.comp k = reduction ↔ k 1 = 1 ∨ k 1 = 3 := by
      have hd : ∀ a : ZMod 4, reduction a = reduction 1 ↔ a = 1 ∨ a = 3 := by decide
      constructor
      · intro h
        exact (hd (k 1)).mp (by simpa using DFunLike.congr_fun h 1)
      · intro h
        have key : reduction (k 1) = reduction 1 := (hd (k 1)).mpr h
        have ha : ∀ a : ZMod 4, a = a.val • (1 : ZMod 4) := by
          intro a; rw [Nat.smul_one_eq_cast, ZMod.natCast_zmod_val]
        ext a
        have hk : k a = a.val • k 1 := by
          conv_lhs => rw [ha a]
          rw [map_nsmul k a.val 1]
        have hr : reduction a = a.val • reduction 1 := by
          conv_lhs => rw [ha a]
          rw [map_nsmul reduction a.val 1]
        simp only [AddMonoidHom.comp_apply]
        rw [hk, map_nsmul reduction a.val (k 1), key, hr]

/-- The identity of ℤ/2 has no lift through the reduction. -/
theorem no_lift_identity :
    ¬ ∃ k : ZMod 2 →+ ZMod 4, reduction.comp k = AddMonoidHom.id (ZMod 2) := by
      intro h
      obtain ⟨k, hk⟩ := h
      have h1 : reduction (k 1) = (1 : ZMod 2) := by simpa using DFunLike.congr_fun hk 1
      have hadd : k 1 + k 1 = 0 := by
        have h0 : (1 : ZMod 2) + 1 = 0 := by decide
        simpa [map_add] using congrArg k h0
      have hd : ∀ a : ZMod 4, a + a = 0 → reduction a ≠ 1 := by decide
      exact hd (k 1) hadd h1

/-- The pullback of the reduction along itself has 8 elements. -/
theorem card_pullback_reduction :
    Nat.card {p : ZMod 4 × ZMod 4 // reduction p.1 = reduction p.2} = 8 := by
      rw [Nat.card_eq_fintype_card]
      decide

/-- Multiplication by 3 exchanges the values 1 and 3 and does not change the reduction. -/
theorem three_mul_exchanges :
    (3 : ZMod 4) * 1 = 3 ∧ (3 : ZMod 4) * 3 = 1 ∧
      ∀ a : ZMod 4, reduction (3 * a) = reduction a := by
        decide

end CasCatalogue.Independent.FullExtensionTrials.StructuredLifts
