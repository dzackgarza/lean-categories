/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.KernelFunctor
public import Mathlib.Algebra.Category.ModuleCat.EpiMono
public import Mathlib.CategoryTheory.Category.Preorder
public import Mathlib.RingTheory.Ideal.Defs

@[expose] public section

/-!
# Ideals as subobjects of the regular module

A left ideal `I` of a ring `R` is a submodule of the regular module, so it is the monomorphism
`I ↪ R` of `R`-modules. An inclusion `I ≤ J` gives the commutative square with the inclusion
`I → J` on the left and the identity of `R` on the right. This is a functor from the partial order
of ideals to the category of monomorphisms of `R`-modules.
-/

open CategoryTheory

namespace LeanCategories.Modules

universe u

variable (R : Type u) [Ring R]

/-- The functor `I ↦ (I ↪ R)` from the ideals of `R`, ordered by inclusion, to the monomorphisms of
`R`-modules. An inclusion of ideals goes to its square over the identity of `R`. -/
def idealToSubobject : Ideal R ⥤ (isMonoArrow (ModuleCat.{u} R)).FullSubcategory where
  obj I := ⟨Arrow.mk (ModuleCat.ofHom I.subtype), by
    exact (ModuleCat.mono_iff_injective _).2 I.injective_subtype
    ⟩
  map {I J} h := ObjectProperty.homMk
    (Arrow.homMk (ModuleCat.ofHom (Submodule.inclusion (leOfHom h))) (𝟙 (ModuleCat.of R R)) (by
      rfl
      ))
  map_id I := by
    rfl
  map_comp f g := by
    rfl

/-- The ambient module of the subobject of an ideal is the regular module. -/
theorem idealToSubobject_obj_right (I : Ideal R) :
    ((idealToSubobject R).obj I).obj.right = ModuleCat.of R R := by
  rfl

/-- The ambient component of the image of an inclusion is the identity. -/
theorem idealToSubobject_map_right {I J : Ideal R} (h : I ⟶ J) :
    ((idealToSubobject R).map h).hom.right = 𝟙 (ModuleCat.of R R) := by
  rfl

/-- The subobject of `I` has the ideal `I` as its image in `R`. -/
theorem range_idealToSubobject (I : Ideal R) :
    LinearMap.range (((idealToSubobject R).obj I).obj.hom.hom : I →ₗ[R] R) = I := by
  exact Submodule.range_subtype I

/-- The left component of the image of `I ≤ J` is the inclusion of `I` in `J`. -/
theorem idealToSubobject_map_left {I J : Ideal R} (h : I ⟶ J) :
    ((idealToSubobject R).map h).hom.left =
      ModuleCat.ofHom (Submodule.inclusion (leOfHom h)) := by
  rfl

end LeanCategories.Modules
