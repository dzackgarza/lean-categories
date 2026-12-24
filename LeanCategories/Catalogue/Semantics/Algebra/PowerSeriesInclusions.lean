/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.Calculus
public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import Mathlib.RingTheory.PowerSeries.Basic

@[expose] public section

/-!
# The inclusion of power series rings

A ring map `f : R ⟶ S` acts on the coefficients of power series. The map `R[[t]] → S[[t]]` is a
monomorphism of sets exactly when `f` is injective. For `ℚ ⊆ ℝ` it is an inclusion. For the
reduction `ℤ → ℤ/2` it is not.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.PowerSeriesInclusions

open Foundation.PowerSets Calculus NamedCommutativeRings

/-- The map `R[[t]] → S[[t]]` that applies `f` to each coefficient. -/
noncomputable def powerSeriesMap (R S : CommRingCat.{0}) (f : R ⟶ S) :
    powerSeries R ⟶ powerSeries S :=
  TypeCat.ofHom (PowerSeries.map f.hom)

/-- The coefficient of `tⁿ` of the image is the image of the coefficient of `tⁿ`. -/
theorem coefficient_powerSeriesMap (R S : CommRingCat.{0}) (f : R ⟶ S) (p : PowerSeries R)
    (n : ℕ) : coefficient S (powerSeriesMap R S f p, n) = f.hom (coefficient R (p, n)) := by
  exact PowerSeries.coeff_map f.hom n p

/-- The map of the identity is the identity. -/
theorem powerSeriesMap_id (R : CommRingCat.{0}) :
    powerSeriesMap R R (𝟙 R) = 𝟙 (powerSeries R) := by
  ext p n
  exact PowerSeries.coeff_map (𝟙 R : R ⟶ R).hom n p

/-- The map of a composite is the composite of the maps. -/
theorem powerSeriesMap_comp (R S T : CommRingCat.{0}) (f : R ⟶ S) (g : S ⟶ T) :
    powerSeriesMap R T (f ≫ g) = powerSeriesMap R S f ≫ powerSeriesMap S T g := by
  ext p n
  refine (PowerSeries.coeff_map (f ≫ g).hom n p).trans ?_
  refine Eq.symm ((PowerSeries.coeff_map g.hom n (PowerSeries.map f.hom p)).trans ?_)
  rw [PowerSeries.coeff_map]
  rfl

/-- The map is a monomorphism of sets exactly when `f` is injective. -/
theorem powerSeriesMap_mono_iff (R S : CommRingCat.{0}) (f : R ⟶ S) :
    Mono (powerSeriesMap R S f) ↔ Function.Injective f.hom := by
  rw [mono_iff_injective]
  constructor
  · intro h a b hab
    refine PowerSeries.C_injective (h ?_)
    change PowerSeries.map f.hom (PowerSeries.C a) = PowerSeries.map f.hom (PowerSeries.C b)
    rw [PowerSeries.map_C, PowerSeries.map_C, hab]
  · intro h
    exact PowerSeries.map_injective f.hom h

/-- The inclusion `R[[t]] ⊆ S[[t]]` of an injective ring map `f : R ⟶ S`. -/
noncomputable def powerSeriesInclusion (R S : CommRingCat.{0}) (f : R ⟶ S)
    (_h : Function.Injective f.hom) : powerSeries R ⟶ powerSeries S :=
  powerSeriesMap R S f

/-- The inclusion is a monomorphism. -/
theorem powerSeriesInclusion_mono (R S : CommRingCat.{0}) (f : R ⟶ S)
    (h : Function.Injective f.hom) : Mono (powerSeriesInclusion R S f h) := by
  exact (powerSeriesMap_mono_iff R S f).2 h

/-- The coefficients `ℚ → ℝ` give an inclusion `ℚ[[t]] ⊆ ℝ[[t]]`. -/
theorem rationalReal_injective : Function.Injective rationalRealCoefficients.hom := by
  exact Rat.cast_injective

/-- The reduction `ℤ → ℤ/2` is refused, and `ℤ[[t]] → (ℤ/2)[[t]]` is not a monomorphism. -/
theorem residue_two_refused :
    ¬ Function.Injective (integerCoefficients (integersMod 2)).hom ∧
      ¬ Mono (powerSeriesMap integers (integersMod 2) (integerCoefficients (integersMod 2))) := by
  have h : ¬ Function.Injective (integerCoefficients (integersMod 2)).hom := by
    intro hi
    have h2 : (Int.castRingHom (ZMod 2)) 2 = (Int.castRingHom (ZMod 2)) 0 := by decide
    exact absurd (hi h2) (by decide)
  exact ⟨h, fun hm => h ((powerSeriesMap_mono_iff _ _ _).1 hm)⟩

end CasCatalogue.Algebra.PowerSeriesInclusions
