/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Category.ModuleCat.Basic
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.CategoryTheory.InducedCategory
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic

@[expose] public section

/-!
# Modules with a chosen splitting into a free and a torsion part

Let `R` be an integral domain. A certified module is a module `M` with a free module `F` of finite
rank, a torsion module `T` and an isomorphism `φ : F × T ≃ M`. `T` is then isomorphic to the
torsion submodule of `M`, but `F` as a submodule of `M` is a choice.
-/

open CategoryTheory

namespace LeanCategories.Modules

universe w u

/-- An `R`-module `M` with a chosen isomorphism from the product of a free module `F` of finite
rank and a module `T` in which each element is killed by a nonzero element of `R`. The three
modules lie in one universe, because they are objects of one category. -/
structure CertifiedModule (R : Type u) [CommRing R] [IsDomain R] where
  /-- The module that carries the splitting. -/
  M : ModuleCat.{w} R
  /-- The free part. -/
  F : ModuleCat.{w} R
  /-- The torsion part. It need not be finitely generated. -/
  T : ModuleCat.{w} R
  [free_F : Module.Free R F]
  [finite_F : Module.Finite R F]
  isTorsion_T : Module.IsTorsion R T
  /-- The chosen isomorphism. -/
  φ : (F × T) ≃ₗ[R] M

namespace CertifiedModule

variable (R : Type u) [CommRing R] [IsDomain R]

/-- A morphism of certified modules is a linear map of the underlying modules. It need not respect
the two parts. -/
instance : Category (CertifiedModule.{w} R) :=
  inferInstanceAs (Category (InducedCategory (ModuleCat.{w} R) CertifiedModule.M))

/-- The functor that forgets the splitting. -/
def forget : CertifiedModule.{w} R ⥤ ModuleCat.{w} R :=
  inducedFunctor CertifiedModule.M

/-- Forgetting the splitting loses nothing on morphisms. -/
def fullyFaithfulForget : (forget.{w} R).FullyFaithful :=
  fullyFaithfulInducedFunctor CertifiedModule.M

instance : (forget.{w} R).Full := (fullyFaithfulForget R).full

instance : (forget.{w} R).Faithful := (fullyFaithfulForget R).faithful

@[simp]
theorem forget_obj (X : CertifiedModule.{w} R) : (forget R).obj X = X.M :=
  rfl

end CertifiedModule

/-- The modules that are isomorphic to the module `M` of a certified module. -/
def HasFreeTorsionSplitting (R : Type u) [CommRing R] [IsDomain R] :
    ObjectProperty (ModuleCat.{w} R) :=
  (CertifiedModule.forget.{w} R).essImage

theorem hasFreeTorsionSplitting_iff_nonempty (R : Type u) [CommRing R] [IsDomain R]
    (M : ModuleCat.{w} R) :
    HasFreeTorsionSplitting R M ↔ ∃ X : CertifiedModule.{w} R, Nonempty (X.M ≅ M) :=
  Iff.rfl

end LeanCategories.Modules
