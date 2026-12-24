/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Finset.Basic
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fin.VecNotation

@[expose] public section

/-!
# Families that are refused, and a finite family that is decided

The multiples of 2 and the multiples of 3 have the common element 6. The subsets `{0, 1}` and
`{2}` of `Fin 4` are disjoint, which a computation decides. A family that repeats a nonempty set
is not disjoint.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.BindersAdmission

/-- The number 6 is a multiple of 2 and of 3. -/
theorem six_mem_multiples : 6 ∈ {n : ℕ | 2 ∣ n} ∩ {n : ℕ | 3 ∣ n} := by
  decide

/-- The multiples of 2 and the multiples of 3 are not disjoint. -/
theorem multiples_not_disjoint : ¬ Disjoint {n : ℕ | 2 ∣ n} {n : ℕ | 3 ∣ n} := by
  intro h
  exact Set.disjoint_left.mp h (show 6 ∈ {n : ℕ | 2 ∣ n} by decide)
    (show 6 ∈ {n : ℕ | 3 ∣ n} by decide)

/-- The family `{0, 1}`, `{2}` of subsets of `Fin 4`. -/
def finiteFamily : Fin 2 → Finset (Fin 4) := ![{0, 1}, {2}]

/-- The members of the finite family are disjoint in pairs. -/
theorem finiteFamily_disjoint : ∀ i j, i ≠ j → Disjoint (finiteFamily i) (finiteFamily j) := by
  decide

/-- If `e i = e j` for two different `i`, `j` and `A (e i)` has an element, then `A ∘ e` is not
disjoint in pairs. -/
theorem reindex_not_disjoint {I : Type u} {J : Type v} {X : Type w} (A : I → Set X) (e : J → I)
    {i j : J} (hij : i ≠ j) (he : e i = e j) (hA : (A (e i)).Nonempty) :
    ¬ ∀ k l, k ≠ l → Disjoint (A (e k)) (A (e l)) := by
  intro h
  have hd := h i j hij
  rw [he] at hd hA
  obtain ⟨x, hx⟩ := hA
  exact Set.disjoint_left.mp hd hx hx

end CasCatalogue.Independent.FullExtensionTrials.BindersAdmission
