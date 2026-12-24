/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.FiniteDiagrams
public import Mathlib.CategoryTheory.Limits.Shapes.BinaryProducts.ProdComparison
public import Mathlib.SetTheory.Cardinal.Finite

@[expose] public section

/-!
# The empty diagram, products and coproducts of sets

The chosen limit of the empty diagram has one element and its chosen colimit has none. The chosen
limit of a pair of sets is their product and the chosen colimit is their disjoint union, so for
finite sets the numbers of elements are the product and the sum.
-/

open CategoryTheory Limits

namespace LeanCategories.Foundation

universe u

/-- The chosen limit of the empty diagram has exactly one element. -/
instance limitSet_empty_unique : Unique (LimitSet (Functor.empty.{0} (Type u))) where
  default := ⟨fun j => j.as.elim, by
    intro i
    exact i.as.elim
    ⟩
  uniq x := by
    exact Subtype.ext (funext fun j => j.as.elim)

/-- The chosen colimit of the empty diagram has no element. -/
instance colimitSet_empty_isEmpty : IsEmpty (ColimitSet (Functor.empty.{0} (Type u))) where
  false := by
    intro p
    induction p using Quot.ind with
    | _ p => exact p.1.as.elim

/-- The chosen limit of the pair `X`, `Y` is the product: a family goes to its two coordinates. -/
def limitSetPair (X Y : Type u) : LimitSet (pair X Y) ≃ X × Y where
  toFun x := (x.val ⟨WalkingPair.left⟩, x.val ⟨WalkingPair.right⟩)
  invFun p := ⟨fun j => match j with
    | ⟨WalkingPair.left⟩ => p.1
    | ⟨WalkingPair.right⟩ => p.2, by
    rintro ⟨_ | _⟩ _ ⟨⟨⟨⟩⟩⟩ <;> rfl
    ⟩
  left_inv x := by
    refine Subtype.ext (funext ?_)
    rintro ⟨_ | _⟩ <;> rfl
  right_inv p := by
    rfl

/-- The chosen colimit of the pair `X`, `Y` is the disjoint union. -/
def colimitSetPair (X Y : Type u) : X ⊕ Y ≃ ColimitSet (pair X Y) where
  toFun := Sum.elim (fun x => Quot.mk _ ⟨⟨WalkingPair.left⟩, x⟩)
    (fun y => Quot.mk _ ⟨⟨WalkingPair.right⟩, y⟩)
  invFun := Quot.lift (fun p => match p with
    | ⟨⟨WalkingPair.left⟩, x⟩ => Sum.inl x
    | ⟨⟨WalkingPair.right⟩, y⟩ => Sum.inr y) (by
    rintro ⟨⟨i⟩, x⟩ _ ⟨⟨⟨⟨⟩⟩⟩, _⟩
    cases i <;> rfl
    )
  left_inv p := by
    cases p <;> rfl
  right_inv p := by
    induction p using Quot.ind with
    | _ p =>
      obtain ⟨⟨_ | _⟩, x⟩ := p <;> rfl

/-- The chosen limit of a pair has the product of the numbers of elements. -/
theorem card_limitSet_pair (X Y : Type u) :
    Nat.card (LimitSet (pair X Y)) = Nat.card X * Nat.card Y := by
  rw [Nat.card_congr (limitSetPair X Y), Nat.card_prod]

/-- The chosen colimit of a pair of finite sets has the sum of the numbers of elements. -/
theorem card_colimitSet_pair (X Y : Type u) [Finite X] [Finite Y] :
    Nat.card (ColimitSet (pair X Y)) = Nat.card X + Nat.card Y := by
  rw [← Nat.card_congr (colimitSetPair X Y), Nat.card_sum]

/-- For sets with 2 and 3 elements the product has 6 elements and the coproduct has 5. -/
theorem card_pair_two_three :
    Nat.card (LimitSet (pair (Fin 2) (Fin 3))) = 6 ∧
      Nat.card (ColimitSet (pair (Fin 2) (Fin 3))) = 5 := by
  rw [card_limitSet_pair, card_colimitSet_pair]
  simp

end LeanCategories.Foundation
