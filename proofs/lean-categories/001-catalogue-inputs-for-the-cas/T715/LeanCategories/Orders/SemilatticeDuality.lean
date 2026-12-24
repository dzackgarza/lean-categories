/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.ForMathlib.Order.Category.JoinSemilat
public import LeanCategories.ForMathlib.Order.Category.MeetSemilat

@[expose] public section

/-!
# The opposite order exchanges joins and meets

The order dual of a join-semilattice is a meet-semilattice, and a map that preserves joins preserves
the meets of the dual orders. This is an equivalence of categories. It keeps the direction of the
maps and reverses the order inside each object.
-/

open CategoryTheory

namespace LeanCategories.Orders

universe u

/-- The order dual, from join-semilattices to meet-semilattices. -/
def joinToMeet : JoinSemilat.{u} ⥤ MeetSemilat.{u} where
  obj X := MeetSemilat.of Xᵒᵈ
  map f := MeetSemilat.ofHom (SupHom.dual (ConcreteCategory.hom f))
  map_id X := by
    rfl
  map_comp f g := by
    rfl

/-- The order dual, from meet-semilattices to join-semilattices. -/
def meetToJoin : MeetSemilat.{u} ⥤ JoinSemilat.{u} where
  obj X := JoinSemilat.of Xᵒᵈ
  map f := JoinSemilat.ofHom (InfHom.dual (ConcreteCategory.hom f))
  map_id X := by
    rfl
  map_comp f g := by
    rfl

/-- The order dual is an equivalence between join-semilattices and meet-semilattices. -/
def joinMeetEquivalence : JoinSemilat.{u} ≌ MeetSemilat.{u} where
  functor := joinToMeet
  inverse := meetToJoin
  unitIso := NatIso.ofComponents (fun X => Iso.refl X) (by
    intro X Y f
    rfl
    )
  counitIso := NatIso.ofComponents (fun X => Iso.refl X) (by
    intro X Y f
    rfl
    )
  functor_unitIso_comp := by
    intro X
    rfl

/-- The meet of the dual is the join. -/
theorem joinToMeet_inf (X : JoinSemilat.{u}) (x y : X) :
    (OrderDual.toDual x ⊓ OrderDual.toDual y : joinToMeet.obj X) = OrderDual.toDual (x ⊔ y) := by
  rfl

end LeanCategories.Orders
