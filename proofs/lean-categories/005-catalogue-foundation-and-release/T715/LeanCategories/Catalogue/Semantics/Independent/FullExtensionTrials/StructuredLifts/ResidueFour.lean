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
    reduction.comp k = reduction ↔ k 1 = 1 ∨ k 1 = 3 := by --P
  have key : ∀ a : ZMod 4, reduction a = reduction 1 ↔ a = 1 ∨ a = 3 := by decide
  rw [← key]
  constructor
  · intro h
    exact DFunLike.congr_fun h 1
  · intro h
    ext a
    have ha : a = a.val • (1 : ZMod 4) := by simp
    rw [ha, map_nsmul, map_nsmul]
    exact congrArg _ h
--E

/-- The identity of ℤ/2 has no lift through the reduction. -/
theorem no_lift_identity :
    ¬ ∃ k : ZMod 2 →+ ZMod 4, reduction.comp k = AddMonoidHom.id (ZMod 2) := by --P
  rintro ⟨k, h⟩
  have h1 : reduction (k 1) = 1 := DFunLike.congr_fun h 1
  have h2 : k 1 + k 1 = 0 := by
    rw [← map_add]
    exact map_zero k
  have key : ∀ a : ZMod 4, a + a = 0 → reduction a ≠ 1 := by decide
  exact key _ h2 h1
--E

/-- The pullback of the reduction along itself has 8 elements. -/
theorem card_pullback_reduction :
    Nat.card {p : ZMod 4 × ZMod 4 // reduction p.1 = reduction p.2} = 8 := by --P
  rw [Nat.card_eq_fintype_card]
  decide
--E

/-- Multiplication by 3 exchanges the values 1 and 3 and does not change the reduction. -/
theorem three_mul_exchanges :
    (3 : ZMod 4) * 1 = 3 ∧ (3 : ZMod 4) * 3 = 1 ∧
      ∀ a : ZMod 4, reduction (3 * a) = reduction a := by --P
  decide
--E

end CasCatalogue.Independent.FullExtensionTrials.StructuredLifts
