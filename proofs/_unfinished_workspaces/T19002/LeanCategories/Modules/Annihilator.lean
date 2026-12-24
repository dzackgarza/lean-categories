/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Category.ModuleCat.Basic
public import Mathlib.CategoryTheory.Core
public import Mathlib.CategoryTheory.Discrete.Basic
public import Mathlib.RingTheory.Ideal.Maps
public import Mathlib.RingTheory.TwoSidedIdeal.Operations

@[expose] public section

/-!
# The annihilator as an isomorphism invariant

The annihilator `Ann_R(M) = {r | r • M = 0}` of an `R`-module depends on `M` only up to
isomorphism (`LinearEquiv.annihilator_eq`): a functor `Core(Mod_R) ⥤ Disc(Ideal R)`.
-/

open CategoryTheory

namespace LeanCategories.Modules

universe w u

/-- The annihilator as a left ideal, on the core of left `R`-modules. The two-sided ideal is
`twoSidedAnnihilatorFunctor`; for commutative `R` the two agree. -/
def annihilatorFunctor (R : Type u) [Ring R] : Core (ModuleCat.{w} R) ⥤ Discrete (Ideal R) where
  obj M := ⟨Module.annihilator R M.of⟩
  map f := eqToHom (congrArg Discrete.mk f.iso.toLinearEquiv.annihilator_eq)
  map_id _ := Subsingleton.elim _ _
  map_comp _ _ := Subsingleton.elim _ _

/-- The annihilator of a left module over any ring, as a two-sided ideal. It is a functor on
isomorphisms only: a general linear map gives no inclusion between annihilators, for example
`0 : ℤ/2 → ℤ/3`. -/
def twoSidedAnnihilatorFunctor (R : Type u) [Ring R] :
    Core (ModuleCat.{w} R) ⥤ Discrete (TwoSidedIdeal R) where
  obj M := ⟨(Module.annihilator R M.of).toTwoSided⟩
  map f := eqToHom (congrArg Discrete.mk (by
    ext r
    simp only [Ideal.mem_toTwoSided]
    rw [f.iso.toLinearEquiv.annihilator_eq]))
  map_id _ := Subsingleton.elim _ _
  map_comp _ _ := Subsingleton.elim _ _

theorem mem_twoSidedAnnihilatorFunctor (R : Type u) [Ring R] (M : Core (ModuleCat.{w} R)) (r : R) :
    r ∈ ((twoSidedAnnihilatorFunctor R).obj M).as ↔ ∀ m : M.of, r • m = 0 := by
  change r ∈ (Module.annihilator R M.of).toTwoSided ↔ _
  rw [Ideal.mem_toTwoSided, Module.mem_annihilator]

/-- Forgetting two-sidedness gives the annihilator as a left ideal. -/
def twoSidedAnnihilatorCompAsIdeal (R : Type u) [Ring R] :
    twoSidedAnnihilatorFunctor.{w} R ⋙
        Discrete.functor (fun I => Discrete.mk (TwoSidedIdeal.asIdeal I)) ≅
      annihilatorFunctor.{w} R :=
  NatIso.ofComponents (fun M => eqToIso (congrArg Discrete.mk
    (Ideal.asIdeal_toTwoSided (Module.annihilator R M.of))))
    (fun _ => Subsingleton.elim _ _)

end LeanCategories.Modules
