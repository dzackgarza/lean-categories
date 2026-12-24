/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.ForMathlib.Order.Category.JoinSemilat
public import LeanCategories.ForMathlib.Order.Category.MeetSemilat
public import Mathlib.Order.Category.LinOrd
public import Mathlib.Order.Fin.Basic

@[expose] public section

/-!
# The operations of the categories of orders

The relations `≤` and `<` of a preorder `P` are maps `P × P → Prop`, the join and the meet of a
semilattice `X` are maps `X × X → X`. Morphisms of semilattices are compatible with the join and the
meet, monotone maps preserve `≤`. Monotone maps do not preserve `<`: the map from `{0, 1}` to one
point is monotone. So `<` is an operation at each object and not a natural family.
-/

open CategoryTheory

namespace LeanCategories.Orders

/-- The relation `≤` of a preorder, as a map to the truth values. -/
def leOperation (P : Preord.{0}) : (P × P : Type) ⟶ Prop :=
  TypeCat.ofHom fun p => p.1 ≤ p.2

/-- The relation `<` of a preorder, as a map to the truth values. -/
def ltOperation (P : Preord.{0}) : (P × P : Type) ⟶ Prop :=
  TypeCat.ofHom fun p => p.1 < p.2

/-- The join of a join-semilattice, as a map. -/
def joinOperation (X : JoinSemilat.{0}) : (X × X : Type) ⟶ (X : Type) :=
  TypeCat.ofHom fun p => p.1 ⊔ p.2

/-- The meet of a meet-semilattice, as a map. -/
def meetOperation (X : MeetSemilat.{0}) : (X × X : Type) ⟶ (X : Type) :=
  TypeCat.ofHom fun p => p.1 ⊓ p.2

/-- `x < y` means `x ≤ y` and not `y ≤ x`. -/
theorem ltOperation_iff (P : Preord.{0}) (x y : P) :
    ltOperation P (x, y) ↔ leOperation P (x, y) ∧ ¬ leOperation P (y, x) := by
  exact lt_iff_le_not_ge

/-- A monotone map preserves `≤`. -/
theorem leOperation_map {P Q : Preord.{0}} (f : P ⟶ Q) (x y : P) (h : leOperation P (x, y)) :
    leOperation Q (f x, f y) := by
  exact (Preord.Hom.hom f).monotone h

/-- Not every monotone map preserves `<`: the map from `{0, 1}` to one point does not. -/
theorem ltOperation_not_natural :
    ∃ (f : Preord.of (Fin 2) ⟶ Preord.of (Fin 1)) (x y : Fin 2),
      ltOperation (Preord.of (Fin 2)) (x, y) ∧ ¬ ltOperation (Preord.of (Fin 1)) (f x, f y) := by
  refine ⟨Preord.ofHom ⟨fun _ => 0, fun _ _ _ => le_refl _⟩, 0, 1, ?_, ?_⟩
  · exact (show (0 : Fin 2) < 1 by decide)
  · exact (lt_irrefl (0 : Fin 1))

/-- A morphism of join-semilattices commutes with the join. -/
theorem joinOperation_map {X Y : JoinSemilat.{0}} (f : X ⟶ Y) (x y : X) :
    f (joinOperation X (x, y)) = joinOperation Y (f x, f y) := by
  exact JoinSemilat.map_sup f x y

/-- A morphism of meet-semilattices commutes with the meet. -/
theorem meetOperation_map {X Y : MeetSemilat.{0}} (f : X ⟶ Y) (x y : X) :
    f (meetOperation X (x, y)) = meetOperation Y (f x, f y) := by
  exact MeetSemilat.map_inf f x y

/-- `x ≤ y` in the order of a join-semilattice means that the join of `x` and `y` is `y`. -/
theorem joinOperation_eq_right (X : JoinSemilat.{0}) (x y : X) :
    joinOperation X (x, y) = y ↔
      leOperation ((forget₂ PartOrd Preord).obj (JoinSemilat.toPartOrd.obj X)) (x, y) := by
  exact sup_eq_right

/-- In the linear order `L` the join of `x` and `y` is their maximum. -/
theorem joinOperation_linear (L : LinOrd.{0}) (x y : L) :
    joinOperation (JoinSemilat.ofLat.obj ((forget₂ LinOrd Lat).obj L)) (x, y) = max x y := by
  rfl

end LeanCategories.Orders
