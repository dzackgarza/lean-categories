/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.CategoryTheory.Core
public import Mathlib.CategoryTheory.Category.Preorder
public import Mathlib.CategoryTheory.Discrete.Basic

@[expose] public section

/-!
# The core of a partial order is discrete

A partial order `P` is a category with one map `x → y` when `x ≤ y`. Two isomorphic elements are
equal, by antisymmetry, so the core of `P` is the discrete category on the elements of `P`. For the
partial order of the ideals of a ring this compares the category of ideals with inclusions and the
discrete category of ideals.
-/

open CategoryTheory

namespace LeanCategories

universe u

variable (P : Type u) [PartialOrder P]

/-- The functor from the core of a partial order to the discrete category on its elements. -/
def coreToDiscrete : Core P ⥤ Discrete P where
  obj x := Discrete.mk x.of
  map f := Discrete.eqToHom (by
    exact le_antisymm (leOfHom f.iso.hom) (leOfHom f.iso.inv)
    )

/-- The functor from the discrete category on the elements of a partial order to its core. -/
def discreteToCore : Discrete P ⥤ Core P :=
  Discrete.functor fun x => Core.mk x

/-- The core of a partial order is equivalent to the discrete category on its elements, and both
round trips fix every element. -/
def coreEquivalenceDiscrete : Core P ≌ Discrete P where
  functor := coreToDiscrete P
  inverse := discreteToCore P
  unitIso := NatIso.ofComponents (fun x => Iso.refl x) (by
    intro x y f
    apply CoreHom.ext
    exact Iso.ext (Subsingleton.elim _ _)
    )
  counitIso := NatIso.ofComponents (fun x => Iso.refl x) (by
    intro x y f
    exact Subsingleton.elim _ _
    )
  functor_unitIso_comp := by
    intro x
    exact Subsingleton.elim _ _

/-- In a preorder that is not a partial order this fails: two elements with `x ≤ y` and `y ≤ x`
are isomorphic. -/
theorem nonempty_iso_iff_le_and_le {Q : Type u} [Preorder Q] (x y : Q) :
    Nonempty (x ≅ y) ↔ x ≤ y ∧ y ≤ x := by
  constructor
  · rintro ⟨e⟩
    exact ⟨leOfHom e.hom, leOfHom e.inv⟩
  · rintro ⟨h, k⟩
    exact ⟨⟨homOfLE h, homOfLE k, Subsingleton.elim _ _, Subsingleton.elim _ _⟩⟩

end LeanCategories
