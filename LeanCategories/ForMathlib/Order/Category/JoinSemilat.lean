/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Order.Category.Lat

@[expose] public section

/-!
# The category of join-semilattices without bounds

An object is a set with a partial order in which every two elements have a supremum. A morphism is
a map that preserves the join of two elements; it is then monotone. The Mathlib category
`SemilatSupCat` asks for a least element that the morphisms preserve, so the integers with
`max` are an object here and not there.
-/

open CategoryTheory

namespace LeanCategories.Orders

universe u

/-- The category of join-semilattices, with no condition on bounds. -/
structure JoinSemilat where
  /-- Bundle a join-semilattice. -/
  of ::
  /-- The underlying set. -/
  carrier : Type u
  [str : SemilatticeSup carrier]

attribute [instance] JoinSemilat.str

namespace JoinSemilat

instance : CoeSort JoinSemilat.{u} (Type u) :=
  ⟨JoinSemilat.carrier⟩

/-- A morphism of join-semilattices is a map that preserves binary joins. -/
@[ext]
structure Hom (X Y : JoinSemilat.{u}) where
  /-- The underlying map that preserves binary joins. -/
  hom' : SupHom X Y

instance : Category JoinSemilat.{u} where
  Hom X Y := Hom X Y
  id X := ⟨SupHom.id X⟩
  comp f g := ⟨g.hom'.comp f.hom'⟩

instance : ConcreteCategory JoinSemilat.{u} (SupHom · ·) where
  hom := Hom.hom'
  ofHom := Hom.mk

/-- A morphism of join-semilattices from a map that preserves binary joins. -/
abbrev ofHom {X Y : Type u} [SemilatticeSup X] [SemilatticeSup Y] (f : SupHom X Y) :
    of X ⟶ of Y :=
  ConcreteCategory.ofHom (C := JoinSemilat) f

/-- A morphism of join-semilattices preserves the join of two elements. -/
theorem map_sup {X Y : JoinSemilat.{u}} (f : X ⟶ Y) (x y : X) : f (x ⊔ y) = f x ⊔ f y := by
  exact (ConcreteCategory.hom f).map_sup' x y

/-- A morphism of join-semilattices is monotone. -/
theorem monotone {X Y : JoinSemilat.{u}} (f : X ⟶ Y) : Monotone f := by
  exact OrderHomClass.mono (ConcreteCategory.hom f)

/-- The functor from join-semilattices to partial orders. A map that preserves joins goes to the
same map, which is monotone. -/
def toPartOrd : JoinSemilat.{u} ⥤ PartOrd.{u} where
  obj X := PartOrd.of X
  map f := PartOrd.ofHom ⟨f, monotone f⟩
  map_id X := by
    rfl
  map_comp f g := by
    rfl

/-- The functor from lattices to join-semilattices, which forgets the meet. -/
def ofLat : Lat.{u} ⥤ JoinSemilat.{u} where
  obj L := of L
  map f := ofHom ⟨f, by
    exact (Lat.Hom.hom f).map_sup'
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

end JoinSemilat

end LeanCategories.Orders
