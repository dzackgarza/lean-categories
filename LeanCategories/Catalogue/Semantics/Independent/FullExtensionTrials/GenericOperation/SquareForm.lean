/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Linarith

@[expose] public section

/-!
# The automorphisms of the form x² + y² on ℤ²

The automorphisms of `x² + y²` on ℤ² are the integral matrices `M` with `M * Mᵀ = 1`. There are 8:
the matrices `(±1, 0; 0, ±1)` and `(0, ±1; ±1, 0)`. Four of them have the determinant 1, and two of
them fix the vector `(1, 0)`.
-/

open Matrix

namespace CasCatalogue.Independent.FullExtensionTrials.GenericOperation

/-- The group of the automorphisms of `x² + y²` on ℤ². -/
abbrev SquareGroup : Type := Matrix.orthogonalGroup (Fin 2) ℤ

/-- The 8 matrices `(±1, 0; 0, ±1)` and `(0, ±1; ±1, 0)`. -/
def squareMatrices : Finset (Matrix (Fin 2) (Fin 2) ℤ) :=
  {!![1, 0; 0, 1], !![1, 0; 0, -1], !![-1, 0; 0, 1], !![-1, 0; 0, -1],
    !![0, 1; 1, 0], !![0, 1; -1, 0], !![0, -1; 1, 0], !![0, -1; -1, 0]}

/-- An integral matrix is an automorphism of `x² + y²` if and only if it is one of the 8. -/
theorem mem_squareGroup_iff (M : Matrix (Fin 2) (Fin 2) ℤ) :
    M ∈ Matrix.orthogonalGroup (Fin 2) ℤ ↔ M ∈ squareMatrices := by
  constructor
  · intro h
    rw [Matrix.mem_orthogonalGroup_iff] at h
    have h00 := congrFun (congrFun h 0) 0
    have h01 := congrFun (congrFun h 0) 1
    have h11 := congrFun (congrFun h 1) 1
    simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.transpose_apply, Matrix.one_apply_eq,
      Matrix.one_apply_ne (zero_ne_one : (0 : Fin 2) ≠ 1)] at h00 h01 h11
    have unit : ∀ a b : ℤ, a * a + b * b = 1 → (a = 0 ∨ a = 1 ∨ a = -1) := by
      intro a b hab
      have h1 : a ≤ 1 := by nlinarith [mul_self_nonneg b]
      have h2 : -1 ≤ a := by nlinarith [mul_self_nonneg b]
      omega
    have ha := unit _ _ h00
    have hb := unit _ _ ((add_comm _ _).trans h00)
    have hc := unit _ _ h11
    have hd := unit _ _ ((add_comm _ _).trans h11)
    rw [Matrix.eta_fin_two M]
    rcases ha with ha | ha | ha <;> rcases hb with hb | hb | hb <;> rw [ha, hb] at h00 h01 <;>
      simp at h00 <;> rcases hc with hc | hc | hc <;> rcases hd with hd | hd | hd <;>
      rw [hc, hd] at h01 h11 <;> simp at h01 h11 <;> rw [ha, hb, hc, hd] <;> decide
  · intro h
    rw [Matrix.mem_orthogonalGroup_iff]
    revert M
    decide

/-- The subgroup of the automorphisms with the determinant 1. -/
def rotations : Subgroup SquareGroup where
  carrier := {g | g.val.det = 1}
  mul_mem' := by
    intro a b (ha : a.val.det = 1) (hb : b.val.det = 1)
    change (a.val * b.val).det = 1
    rw [Matrix.det_mul, ha, hb, one_mul]
  one_mem' := by
    exact Matrix.det_one
  inv_mem' := by
    intro a (ha : a.val.det = 1)
    have h := congrArg (fun g : SquareGroup => g.val.det) (mul_inv_cancel a)
    change (a.val * a⁻¹.val).det = (1 : Matrix (Fin 2) (Fin 2) ℤ).det at h
    rw [Matrix.det_mul, ha, one_mul, Matrix.det_one] at h
    exact h

/-- The subgroup of the automorphisms that fix the vector `(1, 0)`. -/
def fixFirst : Subgroup SquareGroup where
  carrier := {g | g.val *ᵥ ![1, 0] = ![1, 0]}
  mul_mem' := by
    intro a b (ha : a.val *ᵥ ![1, 0] = ![1, 0]) (hb : b.val *ᵥ ![1, 0] = ![1, 0])
    change (a.val * b.val) *ᵥ ![1, 0] = ![1, 0]
    rw [← Matrix.mulVec_mulVec, hb, ha]
  one_mem' := by
    exact Matrix.one_mulVec _
  inv_mem' := by
    intro a (ha : a.val *ᵥ ![1, 0] = ![1, 0])
    have h : a⁻¹.val * a.val = 1 := congrArg Subtype.val (inv_mul_cancel a)
    change a⁻¹.val *ᵥ ![1, 0] = ![1, 0]
    nth_rw 1 [← ha]
    rw [Matrix.mulVec_mulVec, h, Matrix.one_mulVec]

/-- The group has 8 elements. -/
theorem card_squareGroup : Nat.card SquareGroup = 8 := by
  rw [Nat.card_congr (Equiv.subtypeEquivRight mem_squareGroup_iff), Nat.card_eq_fintype_card]
  decide

/-- Four elements have the determinant 1. -/
theorem card_rotations : Nat.card rotations = 4 := by
  have e : rotations ≃ {M : squareMatrices // M.val.det = 1} :=
    (Equiv.subtypeEquivRight mem_squareGroup_iff).subtypeEquiv fun _ => Iff.rfl
  rw [Nat.card_congr e, Nat.card_eq_fintype_card]
  decide

/-- Two elements fix the vector `(1, 0)`. -/
theorem card_fixFirst : Nat.card fixFirst = 2 := by
  have e : fixFirst ≃ {M : squareMatrices // M.val *ᵥ ![1, 0] = ![1, 0]} :=
    (Equiv.subtypeEquivRight mem_squareGroup_iff).subtypeEquiv fun _ => Iff.rfl
  rw [Nat.card_congr e, Nat.card_eq_fintype_card]
  decide

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
