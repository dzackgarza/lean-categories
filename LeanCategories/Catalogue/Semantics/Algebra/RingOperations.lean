/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.AdditiveOperations
public import Mathlib.Algebra.Category.Ring.Basic

@[expose] public section

/-!
# The ring operations in every universe

For a ring `R` in any universe the addition, multiplication, negation and powers of `R` are maps of
sets between `R × R` and `R`. They commute with ring maps. The addition and the negation are those
of the additive group of `R`.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.RingOperations

universe u

/-- Addition, `R × R → R`. -/
def add (R : RingCat.{u}) : (R × R : Type u) ⟶ (R : Type u) :=
  TypeCat.ofHom fun p => p.1 + p.2

/-- Multiplication, `R × R → R`. -/
def mul (R : RingCat.{u}) : (R × R : Type u) ⟶ (R : Type u) :=
  TypeCat.ofHom fun p => p.1 * p.2

/-- Negation, `R → R`. -/
def neg (R : RingCat.{u}) : (R : Type u) ⟶ (R : Type u) :=
  TypeCat.ofHom fun x => -x

/-- The power `x ↦ x ^ k`, `R → R`. -/
def pow (R : RingCat.{u}) (k : ℕ) : (R : Type u) ⟶ (R : Type u) :=
  TypeCat.ofHom fun x => x ^ k

/-- The map `f × f : R × R → S × S` of a ring map `f : R ⟶ S`. -/
def pairMap {R S : RingCat.{u}} (f : R ⟶ S) : (R × R : Type u) ⟶ (S × S : Type u) :=
  TypeCat.ofHom (Prod.map f.hom f.hom)

/-- A ring map commutes with addition. -/
theorem add_natural {R S : RingCat.{u}} (f : R ⟶ S) :
    add R ≫ (forget RingCat).map f = pairMap f ≫ add S := by
  ext p
  exact map_add f.hom p.1 p.2

/-- A ring map commutes with multiplication. -/
theorem mul_natural {R S : RingCat.{u}} (f : R ⟶ S) :
    mul R ≫ (forget RingCat).map f = pairMap f ≫ mul S := by
  ext p
  exact map_mul f.hom p.1 p.2

/-- A ring map commutes with negation. -/
theorem neg_natural {R S : RingCat.{u}} (f : R ⟶ S) :
    neg R ≫ (forget RingCat).map f = (forget RingCat).map f ≫ neg S := by
  ext x
  exact map_neg f.hom x

/-- A ring map commutes with powers. -/
theorem pow_natural {R S : RingCat.{u}} (f : R ⟶ S) (k : ℕ) :
    pow R k ≫ (forget RingCat).map f = (forget RingCat).map f ≫ pow S k := by
  ext x
  exact map_pow f.hom x k

/-- The addition is that of the additive monoid of `R`. -/
theorem add_eq_additive (R : RingCat.{u}) :
    add R = AdditiveOperations.add (AddMonCat.of R) := by
  rfl

/-- The negation is that of the additive group of `R`. -/
theorem neg_eq_additive (R : RingCat.{u}) :
    neg R = AdditiveOperations.neg (AddGrpCat.of R) := by
  rfl

/-- In the ring `ℤ/6` of universe 1 the product of 4 and 5 is 2 and the sum is 3. -/
theorem values_residue_six :
    mul (RingCat.of (ULift.{1} (ZMod 6))) (⟨4⟩, ⟨5⟩) = ⟨2⟩ ∧
      add (RingCat.of (ULift.{1} (ZMod 6))) (⟨4⟩, ⟨5⟩) = ⟨3⟩ := by
  exact ⟨congrArg ULift.up (by decide : (4 * 5 : ZMod 6) = 2),
    congrArg ULift.up (by decide : (4 + 5 : ZMod 6) = 3)⟩

end CasCatalogue.Algebra.RingOperations
