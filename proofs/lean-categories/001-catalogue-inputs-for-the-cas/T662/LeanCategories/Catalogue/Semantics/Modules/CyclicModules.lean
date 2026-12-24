/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Modules.IntegerResidueModules
public import Mathlib.Algebra.Category.ModuleCat.EpiMono
public import Mathlib.CategoryTheory.ObjectProperty.ClosedUnderIsomorphisms
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory

@[expose] public section

/-!
# Cyclic modules

A left module `M` over a ring `R` is cyclic when an epimorphism `R ⟶ M` from the regular module
exists. This holds exactly when `R m = M` for some `m ∈ M`. The property does not choose `m`.
-/

open CategoryTheory

namespace CasCatalogue.Modules.CyclicModules

open CatalogueRegistration IntegerResidueModules

/-- The property that an epimorphism `R ⟶ M` from the regular module exists. -/
def isCyclic (R : RingCat.{0}) : ObjectProperty (ModuleCat.{0} R) :=
  fun M => ∃ f : regularModule R ⟶ M, Epi f

/-- The full subcategory of the cyclic modules. -/
abbrev cyclicModules (R : RingCat.{0}) := (isCyclic R).FullSubcategory

/-- The inclusion of the cyclic modules into the modules. -/
abbrev cyclicModulesInclusion (R : RingCat.{0}) : cyclicModules R ⥤ ModuleCat.{0} R :=
  (isCyclic R).ι

/-- A module is cyclic exactly when its elements are the multiples of one element. -/
theorem isCyclic_iff (R : RingCat.{0}) (M : ModuleCat.{0} R) :
    isCyclic R M ↔ ∃ m : M, ∀ x : M, ∃ r : R, r • m = x := by
  constructor
  · rintro ⟨f, hf⟩
    have hs := (ModuleCat.epi_iff_surjective f).1 hf
    refine ⟨f.hom (1 : R), fun x => ?_⟩
    obtain ⟨r, hr⟩ := hs x
    refine ⟨r, ?_⟩
    refine (f.hom.map_smul (show R from r) (1 : R)).symm.trans ?_
    exact (congrArg f.hom (mul_one (show R from r))).trans hr
  · rintro ⟨m, hm⟩
    refine ⟨ModuleCat.ofHom (X := R) (Y := M) (LinearMap.toSpanSingleton R M m), ?_⟩
    exact (ModuleCat.epi_iff_surjective _).2 hm

/-- The target of an epimorphism from a cyclic module is cyclic. -/
theorem isCyclic_of_epi (R : RingCat.{0}) (M N : ModuleCat.{0} R) (g : M ⟶ N) [Epi g]
    (h : isCyclic R M) : isCyclic R N := by
  obtain ⟨f, hf⟩ := h
  exact ⟨f ≫ g, epi_comp f g⟩

/-- The property is closed under isomorphisms. -/
theorem isCyclic_isClosedUnderIsomorphisms (R : RingCat.{0}) :
    (isCyclic R).IsClosedUnderIsomorphisms := by
  exact ⟨fun e h => isCyclic_of_epi R _ _ e.hom h⟩

/-- The `ℤ`-module `ℤ/n` is cyclic. -/
theorem isCyclic_residueModule (n : ℕ) :
    isCyclic (RingCat.of ℤ) (integerResidueModule n) := by
  refine (isCyclic_iff (RingCat.of ℤ) _).2 ⟨(1 : ZMod n), fun x => ?_⟩
  obtain ⟨r, hr⟩ := ZMod.intCast_surjective (show ZMod n from x)
  exact ⟨r, (mul_one (r : ZMod n)).trans hr⟩

/-- The `ℤ`-module `ℤ/2 × ℤ/3` is cyclic, and `ℤ/2 × ℤ/2` is not. -/
theorem isCyclic_products :
    isCyclic (RingCat.of ℤ) (ModuleCat.of ℤ (ZMod 2 × ZMod 3)) ∧
      ¬ isCyclic (RingCat.of ℤ) (ModuleCat.of ℤ (ZMod 2 × ZMod 2)) := by
  rw [isCyclic_iff, isCyclic_iff]
  constructor
  · have h : ∀ x : ZMod 2 × ZMod 3, ∃ k : Fin 6, (k.val : ℤ) • ((1, 1) : ZMod 2 × ZMod 3) = x := by
      decide
    refine ⟨((1, 1) : ZMod 2 × ZMod 3), fun x => ?_⟩
    obtain ⟨k, hk⟩ := h x
    exact ⟨(k.val : ℤ), hk⟩
  · rintro ⟨m, hm⟩
    have h : ∀ m : ZMod 2 × ZMod 2, ∃ x : ZMod 2 × ZMod 2,
        x ≠ (0 : ZMod 2) • m ∧ x ≠ (1 : ZMod 2) • m := by
      decide
    obtain ⟨x, h₀, h₁⟩ := h m
    obtain ⟨r, hr⟩ := hm x
    have hr' : (r : ZMod 2) • (show ZMod 2 × ZMod 2 from m) = x := by
      rw [← hr]
      exact Int.cast_smul_eq_zsmul (ZMod 2) r (show ZMod 2 × ZMod 2 from m)
    have hc : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
    rcases hc (r : ZMod 2) with hc | hc
    · exact h₀ (hr'.symm.trans (by rw [hc]))
    · exact h₁ (hr'.symm.trans (by rw [hc]))

end CasCatalogue.Modules.CyclicModules
