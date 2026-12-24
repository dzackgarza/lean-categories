/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets
public import Mathlib.Data.Multiset.Fintype
public import Mathlib.SetTheory.Cardinal.Finite

@[expose] public section

/-!
# The occurrences of a multiset

For a finite multiset `M` of elements of `X` an occurrence is a pair `(x, i)` with `i` less than the
number of times that `x` occurs in `M`. The map `(x, i) ↦ x` is a family of elements of `X` that has
the multiset `M` of values. There are as many occurrences as elements of `M`, counted with
multiplicity.
-/

open CategoryTheory

namespace CasCatalogue.Foundation.MultisetOccurrences

open PowerSets

open Classical in
/-- The set of the pairs `(x, i)` with `i < count x M`. -/
abbrev occurrences (X : Type) (M : Multiset X) : SetsCat.{0} := {p : X × ℕ // p.2 < M.count p.1}

/-- The element `x` of the occurrence `(x, i)`. -/
def label (X : Type) (M : Multiset X) : occurrences X M ⟶ (X : SetsCat.{0}) :=
  TypeCat.ofHom fun p => p.val.1

/-- The set of the occurrences is finite. -/
theorem finite_occurrences (X : Type) (M : Multiset X) : Finite (occurrences X M) := by
  classical
  refine Finite.of_injective
    (fun p : occurrences X M => (⟨p.val, ?_⟩ : M.toEnumFinset)) fun p q h => ?_
  · refine Multiset.mem_toEnumFinset M p.val |>.2 ?_
    convert p.property
  · exact Subtype.ext (congrArg (fun r : M.toEnumFinset => r.val) h)

/-- There are as many occurrences as elements of `M`, counted with multiplicity. -/
theorem card_occurrences (X : Type) (M : Multiset X) : Nat.card (occurrences X M) = M.card := by
  classical
  have e : occurrences X M ≃ M.toEnumFinset :=
    Equiv.subtypeEquivRight fun p => by
      rw [Multiset.mem_toEnumFinset]
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_coe, Multiset.card_toEnumFinset]

open Classical in
/-- The element `x` is the label of `count x M` occurrences. -/
theorem card_label_fibre (X : Type) (M : Multiset X) (x : X) :
    Nat.card {p : occurrences X M // label X M p = x} = M.count x := by
  have e : {p : occurrences X M // label X M p = x} ≃ Fin (M.count x) :=
    { toFun := fun p => ⟨p.val.val.2, by
        have h : p.val.val.1 = x := p.property
        have := p.val.property
        rwa [h] at this⟩
      invFun := fun i => ⟨⟨(x, i.val), i.isLt⟩, rfl⟩
      left_inv := by
        rintro ⟨⟨⟨y, i⟩, hi⟩, hy⟩
        obtain rfl : y = x := hy
        rfl
      right_inv := fun i => rfl }
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_fin]

/-- A label map is surjective onto the elements of `M`. -/
theorem range_label (X : Type) (M : Multiset X) : Set.range (label X M) = {x | x ∈ M} := by
  classical
  ext x
  constructor
  · rintro ⟨p, rfl⟩
    exact Multiset.count_pos.1 (lt_of_le_of_lt (Nat.zero_le _) p.property)
  · intro h
    exact ⟨⟨(x, 0), Multiset.count_pos.2 h⟩, rfl⟩

/-- The multiset `{1, 1, -2}` has three occurrences, and the set of its elements has two
elements. -/
theorem card_three :
    Nat.card (occurrences ℤ {1, 1, -2}) = 3 ∧ ({1, 1, -2} : Multiset ℤ).toFinset.card = 2 := by
  exact ⟨card_occurrences ℤ _, by decide⟩

end CasCatalogue.Foundation.MultisetOccurrences
