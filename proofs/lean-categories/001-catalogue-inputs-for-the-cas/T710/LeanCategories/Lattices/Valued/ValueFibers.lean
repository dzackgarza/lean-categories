/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.ChangeValue
public import LeanCategories.Modules.Bilinear.Valued.Total

@[expose] public section

/-!
# Lattices with values in a module, as a functor of the module

For a commutative ring `R` and a linear map `f : W → W'` the functor `changeValue R W f` sends a
lattice with the form `b` to the same module with the form `f ∘ b`. It is the identity for the
identity map, and for `g ∘ f` it is the composite of the functors for `f` and `g`. So `W` goes to
the category of `W`-valued lattices as a functor from `R`-modules to categories. For bilinear and
quadratic forms the functors `valueFibers` and `quadraticValueFibers` exist already.
-/

open CategoryTheory

namespace LeanCategories.Lattices.Valued

universe u

variable (R : Type u) [CommRing R]

/-- The change of values of lattices along the identity is the identity functor. -/
theorem changeValue_id (W : Type u) [AddCommGroup W] [Module R W] :
    changeValue R W LinearMap.id = 𝟭 (LatticeCat R W) := by
  rfl

/-- The change of values of lattices along a composite is the composite of the changes. -/
theorem changeValue_comp (W W' W'' : Type u) [AddCommGroup W] [Module R W]
    [AddCommGroup W'] [Module R W'] [AddCommGroup W''] [Module R W'']
    (f : W →ₗ[R] W') (g : W' →ₗ[R] W'') :
    changeValue R W (g.comp f) = changeValue R W f ⋙ changeValue R W' g := by
  rfl

/-- The functor `W ↦ LatticeCat R W` from `R`-modules to categories. A map of modules goes to the
change of values along it. -/
def latticeValueFibers : ModuleCat.{u} R ⥤ Cat.{u, u + 1} where
  obj W := Cat.of (LatticeCat R W)
  map {W _} α := (changeValue R W α.hom).toCatHom
  map_id W := by
    rfl
  map_comp α β := by
    rfl

/-- The inclusion of the lattices in the bilinear forms, natural in the module of values. -/
def latticeValueFibersToBilinear :
    latticeValueFibers R ⟶ LeanCategories.Modules.Bilinear.Valued.valueFibers R where
  app W := (isLattice R W).ι.toCatHom
  naturality W W' α := by
    rfl

/-- The pairing of the changed lattice is the map of values applied to the pairing. -/
theorem latticeValueFibers_map_pairing {W W' : ModuleCat.{u} R} (α : W ⟶ W') (L : LatticeCat R W)
    (x y : L.obj.carrier) :
    ((changeValue R W α.hom).obj L).obj.pairing x y = α.hom (L.obj.pairing x y) := by
  rfl

end LeanCategories.Lattices.Valued
