/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.ForMathlib.Order.Category.JoinSemilat
public import Mathlib.Order.Category.LinOrd
public import Mathlib.Order.Category.Semilat
public import Mathlib.Order.Fin.Basic
public import Mathlib.Algebra.Order.Ring.Int

@[expose] public section

/-!
# Examples in the category of join-semilattices

The integers with the maximum are a join-semilattice without a least element, so they are not the
underlying semilattice of an object of `SemilatSupCat`. A monotone map need not preserve joins: the
truth function "both coordinates are 1" on `{0, 1} × {0, 1}` is monotone and not a morphism.
-/

open CategoryTheory

namespace LeanCategories.Orders

/-- The integers with the maximum, as a join-semilattice. -/
def intMax : JoinSemilat.{0} := JoinSemilat.of ℤ

/-- The join of `intMax` is the maximum. -/
theorem intMax_sup (x y : ℤ) : (x ⊔ y : intMax) = max x y := by
  rfl

/-- `intMax` has no least element. -/
theorem intMax_no_least : ¬ ∃ b : intMax, ∀ x : intMax, b ≤ x := by
  rintro ⟨b, hb⟩
  have h : (show ℤ from b) ≤ (show ℤ from b) - 1 := hb _
  exact absurd h (by omega)

/-- No join-semilattice with a least element has the partial order of the integers. -/
theorem intMax_not_from_semilatSupCat (X : SemilatSupCat.{0}) :
    IsEmpty ((forget₂ SemilatSupCat PartOrd).obj X ≅ JoinSemilat.toPartOrd.obj intMax) := by
  refine ⟨fun e => intMax_no_least ⟨e.hom (⊥ : X), fun x => ?_⟩⟩
  have h : e.hom (⊥ : X) ≤ e.hom (e.inv x) :=
    (PartOrd.Hom.hom e.hom).monotone (bot_le (α := X))
  have h2 : e.hom (e.inv x) = x := ConcreteCategory.congr_hom e.inv_hom_id x
  rwa [h2] at h

/-- The meet of the two coordinates of a pair of truth values, as a monotone map. -/
def bothCoordinates :
    (forget₂ Lat PartOrd).obj (Lat.of (Fin 2 × Fin 2)) ⟶
      (forget₂ Lat PartOrd).obj (Lat.of (Fin 2)) :=
  PartOrd.ofHom ⟨fun p : Fin 2 × Fin 2 => p.1 ⊓ p.2, by
    intro p q h
    exact inf_le_inf h.1 h.2
    ⟩

/-- `bothCoordinates` is monotone and is not a morphism of join-semilattices: it sends the join of
`(1, 0)` and `(0, 1)` to 1 and both elements to 0. -/
theorem bothCoordinates_not_morphism :
    ¬ ∃ f : JoinSemilat.ofLat.obj (Lat.of (Fin 2 × Fin 2)) ⟶
        JoinSemilat.ofLat.obj (Lat.of (Fin 2)),
      ∀ p : Fin 2 × Fin 2, f p = p.1 ⊓ p.2 := by
  rintro ⟨f, hf⟩
  have h := JoinSemilat.map_sup f ((1, 0) : Fin 2 × Fin 2) ((0, 1) : Fin 2 × Fin 2)
  have h2 : f ((1, 1) : Fin 2 × Fin 2) =
      f ((1, 0) : Fin 2 × Fin 2) ⊔ f ((0, 1) : Fin 2 × Fin 2) := h
  rw [hf, hf, hf] at h2
  exact absurd h2 (by change ¬ ((1 : Fin 2) = 0); decide)

/-- The relation `0 ≤ 1` of the linear order `Fin 5` holds in its preorder. -/
theorem fin_five_zero_le_one :
    ((0 : Fin 5) ≤ (1 : Fin 5)) ∧
      ((forget₂ PartOrd Preord).obj ((forget₂ Lat PartOrd).obj
        ((forget₂ LinOrd Lat).obj (LinOrd.of (Fin 5)))) : Type) = Fin 5 := by
  exact ⟨by decide, rfl⟩

end LeanCategories.Orders
