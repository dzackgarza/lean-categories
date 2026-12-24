/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GroupValued.Functoriality
public import Mathlib.Algebra.Category.Grp.Basic

@[expose] public section

/-!
# The category of bilinear maps and the Heisenberg functor

The objects are the bilinear maps `β : A × B → C` of abelian groups. A morphism from `β` to `β'` is
a triple of homomorphisms `(f, g, h)` with `h (β(a, b)) = β'(f a, g b)`. The Heisenberg group is a
functor from this category to groups. The inclusion of `C` and the projection to `A × B` are natural
transformations.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.GroupValued

/-- A bilinear map `A × B → C` of abelian groups. -/
structure BilinearMap : Type (u + 1) where
  /-- The first source. -/
  A : Type u
  /-- The second source. -/
  B : Type u
  /-- The target. -/
  C : Type u
  [groupA : AddCommGroup A]
  [groupB : AddCommGroup B]
  [groupC : AddCommGroup C]
  /-- The bilinear map. -/
  form : A →+ B →+ C

attribute [instance] BilinearMap.groupA BilinearMap.groupB BilinearMap.groupC

namespace BilinearMap

/-- A triple `(f, g, h)` with `h (β(a, b)) = β'(f a, g b)`. -/
@[ext]
structure Hom (β β' : BilinearMap.{u}) where
  /-- The homomorphism of the first sources. -/
  f : β.A →+ β'.A
  /-- The homomorphism of the second sources. -/
  g : β.B →+ β'.B
  /-- The homomorphism of the targets. -/
  h : β.C →+ β'.C
  /-- The three homomorphisms respect the bilinear maps. -/
  comm : ∀ a b, h (β.form a b) = β'.form (f a) (g b)

instance : Category.{u} BilinearMap.{u} where
  Hom := Hom
  id β := ⟨AddMonoidHom.id β.A, AddMonoidHom.id β.B, AddMonoidHom.id β.C, fun _ _ => rfl⟩
  comp s t := ⟨t.f.comp s.f, t.g.comp s.g, t.h.comp s.h, by
    intro a b
    exact (congrArg t.h (s.comm a b)).trans (t.comm (s.f a) (s.g b))
  ⟩

/-- The functor `β ↦ H(β)` to groups. -/
def heisenbergFunctor : BilinearMap.{u} ⥤ GrpCat.{u} where
  obj β := GrpCat.of (Heisenberg β.form)
  map s := GrpCat.ofHom (Heisenberg.map s.f s.g s.h s.comm)
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The functor `β ↦ C`. -/
def targetFunctor : BilinearMap.{u} ⥤ GrpCat.{u} where
  obj β := GrpCat.of (Multiplicative β.C)
  map s := GrpCat.ofHom (AddMonoidHom.toMultiplicative s.h)
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The functor `β ↦ A × B`. -/
def sourceFunctor : BilinearMap.{u} ⥤ GrpCat.{u} where
  obj β := GrpCat.of (Multiplicative (β.A × β.B))
  map s := GrpCat.ofHom (AddMonoidHom.toMultiplicative (s.f.prodMap s.g))
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The inclusions `C → H(β)` as a natural transformation. -/
def inclusionTransformation : targetFunctor.{u} ⟶ heisenbergFunctor where
  app β := GrpCat.ofHom (Heisenberg.inclusion β.form)
  naturality := by
    intro β β' s
    apply GrpCat.hom_ext
    apply MonoidHom.ext
    intro c
    exact (Heisenberg.map_inclusion s.f s.g s.h s.comm c.toAdd).symm

/-- The projections `H(β) → A × B` as a natural transformation. -/
def projectionTransformation : heisenbergFunctor.{u} ⟶ sourceFunctor where
  app β := GrpCat.ofHom (Heisenberg.projection β.form)
  naturality := by
    intros
    rfl

end BilinearMap

end CasCatalogue.Independent.FullExtensionTrials.GroupValued
