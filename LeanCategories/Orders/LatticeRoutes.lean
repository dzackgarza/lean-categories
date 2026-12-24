/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.ForMathlib.Order.Category.JoinSemilat
public import LeanCategories.ForMathlib.Order.Category.MeetSemilat
public import Mathlib.Order.Category.BoolAlg
public import Mathlib.Order.Category.LinOrd

@[expose] public section

/-!
# The two ways from lattices to partial orders agree

A lattice has the order of its join-semilattice and the order of its meet-semilattice, and the two
are the same order. So the two composites from lattices to partial orders agree with the Mathlib
functor, with identity maps as components. The same holds for linear orders, whose join is the
maximum and whose meet is the minimum.
-/

open CategoryTheory

namespace LeanCategories.Orders

universe u

/-- Lattices to join-semilattices to partial orders is the functor from lattices to partial
orders. -/
def joinRoute : JoinSemilat.ofLat.{u} ⋙ JoinSemilat.toPartOrd ≅ forget₂ Lat PartOrd :=
  NatIso.ofComponents (fun L => Iso.refl (PartOrd.of L)) (by
    intro L M f
    rfl
    )

/-- Lattices to meet-semilattices to partial orders is the functor from lattices to partial
orders. -/
def meetRoute : MeetSemilat.ofLat.{u} ⋙ MeetSemilat.toPartOrd ≅ forget₂ Lat PartOrd :=
  NatIso.ofComponents (fun L => Iso.refl (PartOrd.of L)) (by
    intro L M f
    rfl
    )

/-- The comparison of the two routes is the identity at every lattice. -/
theorem joinRoute_trans_meetRoute_symm_app (L : Lat.{u}) :
    (joinRoute.{u} ≪≫ meetRoute.symm).hom.app L = 𝟙 (PartOrd.of L) := by
  rfl

/-- In a linear order the join is the maximum and the meet is the minimum. -/
theorem linearOrder_join_meet (L : LinOrd.{u}) (x y : L) :
    ((x ⊔ y : JoinSemilat.ofLat.obj ((forget₂ LinOrd Lat).obj L)) = max x y) ∧
      ((x ⊓ y : MeetSemilat.ofLat.obj ((forget₂ LinOrd Lat).obj L)) = min x y) := by
  exact ⟨rfl, rfl⟩

/-- The Boolean algebra of the subsets of `X`, as a join-semilattice, has the union as join. -/
theorem subsets_join (X : Type u) (A B : Set X) :
    ((show Set X from A) ⊔ (show Set X from B) : JoinSemilat.ofLat.obj ((forget₂ BddLat Lat).obj
      ((forget₂ BddDistLat BddLat).obj
        ((forget₂ BoolAlg BddDistLat).obj (BoolAlg.of (Set X)))))) = A ∪ B := by
  rfl

end LeanCategories.Orders
