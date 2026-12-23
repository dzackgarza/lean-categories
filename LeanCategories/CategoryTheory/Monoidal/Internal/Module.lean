module

public import Mathlib.Algebra.Category.CommAlgCat.Basic
public import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
public import Mathlib.CategoryTheory.Monoidal.CommMon_
public import Mathlib.CategoryTheory.Monoidal.Internal.Module

public section

open CategoryTheory MonoidalCategory

namespace LeanCategories

universe u

variable {R : Type u} [CommRing R]

open ModuleCat.MonModuleEquivalenceAlgebra in
@[expose, instance_reducible]
noncomputable def _root_.ModuleCat.MonModuleEquivalenceAlgebra.MonObj.toCommRing
    (A : ModuleCat.{u} R) [MonObj A] [IsCommMonObj A] : CommRing A :=
  { MonObj.toRing A with
    mul_comm x y := congr($(ModuleCat.hom_ext_iff.mp (IsCommMonObj.mul_comm A)) (y ⊗ₜ x)) }

end LeanCategories

namespace ModuleCat

universe u

variable {R : Type u} [CommRing R]

namespace CommMonModuleEquivalenceCommAlgebra

open MonModuleEquivalenceAlgebra
open scoped MonObj

attribute [local instance] MonObj.toCommRing

@[expose]
noncomputable def functor : CommMon (ModuleCat.{u} R) ⥤ CommAlgCat.{u} R where
  obj A := CommAlgCat.of R A.X
  map f := CommAlgCat.ofHom (MonModuleEquivalenceAlgebra.functor.map f.hom).hom

@[expose]
noncomputable def inverse : CommAlgCat.{u} R ⥤ CommMon (ModuleCat.{u} R) where
  obj A :=
    letI := inverseObj (AlgCat.of R A)
    { X := ModuleCat.of R A
      comm.mul_comm := by
        ext : 1
        exact TensorProduct.ext' fun x y ↦ mul_comm y x }
  map f := CommMon.homMk (MonModuleEquivalenceAlgebra.inverse.map (AlgCat.ofHom f.hom))

theorem functor_obj (A : CommMon (ModuleCat.{u} R)) : functor.obj A = CommAlgCat.of R A.X :=
  rfl

@[simp]
theorem functor_map_apply {A B : CommMon (ModuleCat.{u} R)} (f : A ⟶ B) (x : A.X) :
    functor.map f x = f.hom.hom x :=
  rfl

@[simp]
theorem inverse_obj_X (A : CommAlgCat.{u} R) : (inverse.obj A).X = ModuleCat.of R A :=
  rfl

@[simp]
theorem inverse_obj_one (A : CommAlgCat.{u} R) :
    η[(inverse.obj A).X] = ModuleCat.ofHom (Algebra.linearMap R A) :=
  rfl

@[simp]
theorem inverse_obj_mul (A : CommAlgCat.{u} R) :
    μ[(inverse.obj A).X] = ModuleCat.ofHom (LinearMap.mul' R A) :=
  rfl

@[simp]
theorem inverse_map_hom_hom {A B : CommAlgCat.{u} R} (f : A ⟶ B) :
    (inverse.map f).hom.hom = ModuleCat.ofHom f.hom.toLinearMap :=
  rfl

end CommMonModuleEquivalenceCommAlgebra

open CommMonModuleEquivalenceCommAlgebra MonModuleEquivalenceAlgebra

attribute [local instance] MonObj.toCommRing

@[expose]
noncomputable def commMonModuleEquivalenceCommAlgebra :
    CommMon (ModuleCat.{u} R) ≌ CommAlgCat.{u} R where
  functor := functor
  inverse := inverse
  unitIso := NatIso.ofComponents
    (fun A ↦ CommMon.mkIso (Iso.refl _) (by ext; rfl) (by ext : 1; exact TensorProduct.ext rfl))
    (fun f ↦ by ext : 3; rfl)
  counitIso := NatIso.ofComponents
    (fun A ↦ CommAlgCat.isoMk
      (AlgEquiv.ofCommutes
        { toFun := _root_.id
          invFun := _root_.id
          left_inv _ := rfl
          right_inv _ := rfl
          map_add' _ _ := rfl
          map_mul' x y := LinearMap.mul'_apply (R := R) (a := x) (b := y) }
        (fun _ ↦ rfl)))
    (fun f ↦ by ext; rfl)

@[simp]
theorem commMonModuleEquivalenceCommAlgebra_functor :
    commMonModuleEquivalenceCommAlgebra.functor =
      (functor : CommMon (ModuleCat.{u} R) ⥤ CommAlgCat.{u} R) :=
  (rfl)

@[simp]
theorem commMonModuleEquivalenceCommAlgebra_inverse :
    commMonModuleEquivalenceCommAlgebra.inverse =
      (inverse : CommAlgCat.{u} R ⥤ CommMon (ModuleCat.{u} R)) :=
  (rfl)

instance : (functor : CommMon (ModuleCat.{u} R) ⥤ CommAlgCat.{u} R).IsEquivalence := by
  rw [← commMonModuleEquivalenceCommAlgebra_functor]
  infer_instance

instance : (inverse : CommAlgCat.{u} R ⥤ CommMon (ModuleCat.{u} R)).IsEquivalence := by
  rw [← commMonModuleEquivalenceCommAlgebra_inverse]
  infer_instance

end ModuleCat
