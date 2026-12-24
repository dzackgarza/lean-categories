/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Order.Category.Lat

@[expose] public section

/-!
# The category of meet-semilattices without bounds

An object is a set with a partial order in which every two elements have a greatest lower bound. A
morphism is a map that preserves the meet of two elements; it is then monotone. The Mathlib category
`SemilatInfCat` asks for a greatest element that the morphisms preserve, so the integers with
`min` are an object here and not there.
-/

open CategoryTheory

namespace LeanCategories.Orders

universe u

/-- The category of meet-semilattices, with no condition on bounds. -/
structure MeetSemilat where
  /-- Bundle a meet-semilattice. -/
  of ::
  /-- The underlying set. -/
  carrier : Type u
  [str : SemilatticeInf carrier]

attribute [instance] MeetSemilat.str

namespace MeetSemilat

instance : CoeSort MeetSemilat.{u} (Type u) :=
  ⟨MeetSemilat.carrier⟩

/-- A morphism of meet-semilattices is a map that preserves binary meets. -/
@[ext]
structure Hom (X Y : MeetSemilat.{u}) where
  /-- The underlying map that preserves binary meets. -/
  hom' : InfHom X Y

instance : Category MeetSemilat.{u} where
  Hom X Y := Hom X Y
  id X := ⟨InfHom.id X⟩
  comp f g := ⟨g.hom'.comp f.hom'⟩

instance : ConcreteCategory MeetSemilat.{u} (InfHom · ·) where
  hom := Hom.hom'
  ofHom := Hom.mk

/-- A morphism of meet-semilattices from a map that preserves binary meets. -/
abbrev ofHom {X Y : Type u} [SemilatticeInf X] [SemilatticeInf Y] (f : InfHom X Y) :
    of X ⟶ of Y :=
  ConcreteCategory.ofHom (C := MeetSemilat) f

/-- A morphism of meet-semilattices preserves the meet of two elements. -/
theorem map_inf {X Y : MeetSemilat.{u}} (f : X ⟶ Y) (x y : X) : f (x ⊓ y) = f x ⊓ f y := by
  exact (ConcreteCategory.hom f).map_inf' x y

/-- A morphism of meet-semilattices is monotone. -/
theorem monotone {X Y : MeetSemilat.{u}} (f : X ⟶ Y) : Monotone f := by
  exact OrderHomClass.mono (ConcreteCategory.hom f)

/-- The functor from meet-semilattices to partial orders. A map that preserves meets goes to the
same map, which is monotone. -/
def toPartOrd : MeetSemilat.{u} ⥤ PartOrd.{u} where
  obj X := PartOrd.of X
  map f := PartOrd.ofHom ⟨f, monotone f⟩
  map_id X := by
    rfl
  map_comp f g := by
    rfl

/-- The functor from lattices to meet-semilattices, which forgets the join. -/
def ofLat : Lat.{u} ⥤ MeetSemilat.{u} where
  obj L := of L
  map f := ofHom ⟨f, by
    exact (Lat.Hom.hom f).map_inf'
    ⟩
  map_id L := by
    rfl
  map_comp f g := by
    rfl

instance toPartOrd_faithful : toPartOrd.{u}.Faithful where
  map_injective := by
    intro X Y f g h
    apply ConcreteCategory.hom_ext
    intro x
    exact ConcreteCategory.congr_hom h x

instance ofLat_faithful : ofLat.{u}.Faithful where
  map_injective := by
    intro X Y f g h
    apply Lat.ext
    intro x
    exact ConcreteCategory.congr_hom h x

end MeetSemilat

end LeanCategories.Orders
