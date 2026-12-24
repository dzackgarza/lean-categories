/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.Finset.Basic
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Fin.VecNotation

@[expose] public section

/-!
# The decision whether a finite family of finite sets is disjoint

For a finite index set `I` and finite subsets `A i` of `X` the set of the witnesses contains the
triples `(i, j, x)` with `i ≠ j` and `x ∈ A i ∩ A j`. The family is disjoint in pairs if and only if
there is no witness. The set of the witnesses is computed, so a refusal shows a common element.
-/

universe u v

namespace CasCatalogue.Independent.FullExtensionTrials.BindersAdmission

/-- The triples `(i, j, x)` with `i ≠ j`, `x ∈ A i` and `x ∈ A j`. -/
def witnesses {I : Type u} {X : Type v} [Fintype I] [DecidableEq I] [DecidableEq X]
    (A : I → Finset X) : Finset ((I × I) × X) :=
  ((Finset.univ : Finset (I × I)).filter fun p => p.1 ≠ p.2).biUnion fun p =>
    (A p.1 ∩ A p.2).image fun x => (p, x)

/-- The meaning of a witness. -/
theorem mem_witnesses {I : Type u} {X : Type v} [Fintype I] [DecidableEq I] [DecidableEq X]
    (A : I → Finset X) (i j : I) (x : X) :
    ((i, j), x) ∈ witnesses A ↔ i ≠ j ∧ x ∈ A i ∧ x ∈ A j := by
  constructor
  · intro h
    simp only [witnesses, Finset.mem_biUnion, Finset.mem_filter, Finset.mem_univ, true_and,
      Finset.mem_image, Finset.mem_inter] at h
    obtain ⟨p, hp, y, hy, h⟩ := h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    exact ⟨hp, hy⟩
  · rintro ⟨h, hx⟩
    simp only [witnesses, Finset.mem_biUnion, Finset.mem_filter, Finset.mem_univ, true_and,
      Finset.mem_image, Finset.mem_inter]
    exact ⟨(i, j), h, x, hx, rfl⟩

/-- The family is disjoint in pairs if and only if it has no witness. -/
theorem witnesses_eq_empty_iff {I : Type u} {X : Type v} [Fintype I] [DecidableEq I] [DecidableEq X]
    (A : I → Finset X) :
    witnesses A = ∅ ↔ ∀ i j, i ≠ j → Disjoint (A i : Set X) (A j) := by
  constructor
  · intro h i j hij
    rw [Set.disjoint_left]
    intro x hi hj
    have hx := (mem_witnesses A i j x).mpr ⟨hij, hi, hj⟩
    rw [h] at hx
    exact Finset.notMem_empty _ hx
  · intro h
    rw [Finset.eq_empty_iff_forall_notMem]
    rintro ⟨⟨i, j⟩, x⟩ hx
    obtain ⟨hij, hi, hj⟩ := (mem_witnesses A i j x).mp hx
    exact Set.disjoint_left.mp (h i j hij) hi hj

/-- The decision for a finite family of finite sets. -/
instance decidableDisjointFamily {I : Type u} {X : Type v} [Fintype I] [DecidableEq I]
    [DecidableEq X] (A : I → Finset X) :
    Decidable (∀ i j, i ≠ j → Disjoint (A i : Set X) (A j)) :=
  decidable_of_iff _ (witnesses_eq_empty_iff A)

/-- The family `{0, 1}`, `{2}` in `Fin 4` has no witness. -/
theorem witnesses_disjoint_example :
    witnesses (![{0, 1}, {2}] : Fin 2 → Finset (Fin 4)) = ∅ := by
  decide

/-- The multiples of 2 and of 3 up to 6 have the witnesses `(0, 1, 6)` and `(1, 0, 6)` and no
others. -/
theorem witnesses_overlap_example :
    witnesses (![{2, 4, 6}, {3, 6}] : Fin 2 → Finset ℕ) = {((0, 1), 6), ((1, 0), 6)} := by
  decide

end CasCatalogue.Independent.FullExtensionTrials.BindersAdmission
