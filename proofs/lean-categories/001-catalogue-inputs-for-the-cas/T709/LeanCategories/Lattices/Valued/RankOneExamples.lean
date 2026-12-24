/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.Arithmetic
public import LeanCategories.Lattices.Valued.Standard

@[expose] public section

/-!
# Even and unimodular lattices of rank one

The lattice `ℤ` with the form `a x y` is unimodular exactly when `a` is a unit, for `a ≠ 0`, and
even exactly when `a` is even. So `ℤ` with `x y` is unimodular and not even, and `ℤ` with `2 x y`
is even and not unimodular: neither full subcategory contains the other.
-/

open CategoryTheory

namespace LeanCategories.Lattices.Valued

/-- The lattice `ℤ` with the form `a x y` is finite and free. -/
theorem isFiniteFreeLattice_rankOneLattice (a : ℤ) :
    isFiniteFreeLattice ℤ ℤ (rankOneLattice a) := by
  constructor
  · change Module.Finite ℤ (Fin 1 → ℤ)
    infer_instance
  · change Module.Free ℤ (Fin 1 → ℤ)
    infer_instance

/-- The lattice `ℤ` with the form `a x y` is even exactly when `a` is even. -/
theorem rankOneLattice_isEven_iff (a : ℤ) : IsEven (rankOneLattice a) ↔ 2 ∣ a := by
  constructor
  · intro h
    have h1 := (isIEven_iff_value_mem _ _).1 h (Pi.single 0 1 : Fin 1 → ℤ)
    rw [Ideal.mem_span_singleton] at h1
    change (2 : ℤ) ∣ (rankOneLattice a).obj.pairing (Pi.single 0 1) (Pi.single 0 1) at h1
    simpa [rankOneLattice_pairing] using h1
  · intro h
    refine isEven_of_basis (rankOneLattice a) (Pi.basisFun ℤ (Fin 1)) fun i => ?_
    rw [Ideal.mem_span_singleton]
    change (2 : ℤ) ∣ (rankOneLattice a).obj.pairing (Pi.basisFun ℤ (Fin 1) i)
      (Pi.basisFun ℤ (Fin 1) i)
    rw [rankOneLattice_pairing]
    exact Dvd.dvd.mul_right h _

/-- For `a ≠ 0` the form `a x y` is perfect over `ℚ`. -/
theorem rankOneLattice_isFractionFieldPerfect {a : ℤ} (ha : a ≠ 0) :
    IsFractionFieldPerfect ℤ (rankOneLattice a) := by
  rw [isFractionFieldPerfect_iff_determinant_ne_zero ℤ (rankOneLattice a)
    (Pi.basisFun ℤ (Fin 1)), rankOneLattice_determinant]
  exact ha

/-- For `a ≠ 0` the lattice `ℤ` with the form `a x y` is unimodular exactly when `a` is a unit. -/
theorem rankOneLattice_isUnimodular_iff {a : ℤ} (ha : a ≠ 0) :
    IsUnimodular ℤ (rankOneLattice a) ↔ IsUnit a := by
  rw [← isPerfect_iff_isUnimodular ℤ _ (rankOneLattice_isFractionFieldPerfect ha)]
  exact rankOneLattice_isPerfect_iff a

/-- `ℤ` with `x y` is unimodular and not even. -/
theorem rankOneLattice_one : IsUnimodular ℤ (rankOneLattice 1) ∧ ¬ IsEven (rankOneLattice 1) := by
  rw [rankOneLattice_isUnimodular_iff one_ne_zero, rankOneLattice_isEven_iff]
  exact ⟨isUnit_one, by decide⟩

/-- `ℤ` with `2 x y` is even and not unimodular. -/
theorem rankOneLattice_two : IsEven (rankOneLattice 2) ∧ ¬ IsUnimodular ℤ (rankOneLattice 2) := by
  rw [rankOneLattice_isUnimodular_iff two_ne_zero, rankOneLattice_isEven_iff]
  exact ⟨dvd_refl 2, by decide⟩

end LeanCategories.Lattices.Valued
