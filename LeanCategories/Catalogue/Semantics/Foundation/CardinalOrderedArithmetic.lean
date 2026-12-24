/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Foundation.Cardinality

@[expose] public section

/-!
# Sum, product and power on the ordered cardinals

In the category of cardinals ordered by `≤` a map `κ ⟶ μ` exists exactly for `κ ≤ μ`, that is,
when a set with `κ` elements embeds into one with `μ` elements. Sum and product are functors in both
arguments. The power is a functor in the base, and in the exponent when the base is not 0.
-/

open CategoryTheory

namespace CasCatalogue.Foundation.CardinalOrderedArithmetic

open Cardinality

universe u

/-- A map `|X| ⟶ |Y|` exists exactly when there is an injective map `X → Y`. -/
theorem hom_iff_embedding (X Y : Type u) :
    Nonempty ((Cardinal.mk X : cardinalitiesCategory.{u}) ⟶ Cardinal.mk Y) ↔
      ∃ f : X → Y, Function.Injective f := by
  rw [cardinalities_hom_iff, Cardinal.le_def]
  exact ⟨fun ⟨f⟩ => ⟨f, f.injective⟩, fun ⟨f, h⟩ => ⟨⟨f, h⟩⟩⟩

/-- The sum of cardinals as a functor in both arguments. -/
def sum : cardinalitiesCategory.{u} × cardinalitiesCategory.{u} ⥤ cardinalitiesCategory.{u} where
  obj p := (show Cardinal.{u} from p.1) + (show Cardinal.{u} from p.2)
  map f := homOfLE (X := Cardinal.{u}) (by
    exact add_le_add (leOfHom f.1) (leOfHom f.2)
    )

/-- The product of cardinals as a functor in both arguments. -/
def product :
    cardinalitiesCategory.{u} × cardinalitiesCategory.{u} ⥤ cardinalitiesCategory.{u} where
  obj p := (show Cardinal.{u} from p.1) * (show Cardinal.{u} from p.2)
  map f := homOfLE (X := Cardinal.{u}) (by
    exact mul_le_mul' (leOfHom f.1) (leOfHom f.2)
    )

/-- The power `κ ↦ κ ^ μ` as a functor in the base. -/
noncomputable def powerBase (μ : Cardinal.{u}) :
    cardinalitiesCategory.{u} ⥤ cardinalitiesCategory.{u} where
  obj κ := (show Cardinal.{u} from κ) ^ μ
  map f := homOfLE (X := Cardinal.{u}) (by
    exact Cardinal.power_le_power_right (leOfHom f)
    )

/-- The power `μ ↦ κ ^ μ` as a functor in the exponent, for `κ ≠ 0`. -/
noncomputable def powerExponent (κ : Cardinal.{u}) (h : κ ≠ 0) :
    cardinalitiesCategory.{u} ⥤ cardinalitiesCategory.{u} where
  obj μ := κ ^ (show Cardinal.{u} from μ)
  map f := homOfLE (X := Cardinal.{u}) (by
    exact Cardinal.power_le_power_left h (leOfHom f)
    )

/-- The hypothesis `κ ≠ 0` is needed: `0 ≤ 1`, and there is no map `0 ^ 0 ⟶ 0 ^ 1`. -/
theorem powerExponent_zero_refused :
    Nonempty (((0 : Cardinal.{u}) : cardinalitiesCategory.{u}) ⟶ (1 : Cardinal.{u})) ∧
      IsEmpty (((0 : Cardinal.{u}) ^ (0 : Cardinal.{u}) : cardinalitiesCategory.{u}) ⟶
        (0 : Cardinal.{u}) ^ (1 : Cardinal.{u})) := by
  refine ⟨⟨homOfLE (X := Cardinal.{u}) zero_le_one⟩, ⟨fun f => ?_⟩⟩
  have h := leOfHom f
  rw [Cardinal.power_zero, Cardinal.power_one] at h
  exact not_le_of_gt zero_lt_one h

/-- `ℵ₀ + ℵ₀ = ℵ₀` and `ℵ₀ * ℵ₀ = ℵ₀`. -/
theorem aleph0_values :
    sum.{u}.obj (Cardinal.aleph0, Cardinal.aleph0) = Cardinal.aleph0 ∧
      product.{u}.obj (Cardinal.aleph0, Cardinal.aleph0) = Cardinal.aleph0 := by
  exact ⟨Cardinal.aleph0_add_aleph0, Cardinal.aleph0_mul_aleph0⟩

/-- `Fin 2` is countable, and its cardinal is not `ℵ₀`. -/
theorem countable_two_ne_aleph0 : Countable (Fin 2) ∧ Cardinal.mk (Fin 2) ≠ Cardinal.aleph0 := by
  exact ⟨inferInstance, (Cardinal.mk_lt_aleph0 (α := Fin 2)).ne⟩

end CasCatalogue.Foundation.CardinalOrderedArithmetic
