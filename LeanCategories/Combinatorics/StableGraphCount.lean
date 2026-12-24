/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Combinatorics.StableGraph
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.FinCases

@[expose] public section

/-!
# Counting the half-edges of a graph

The valences of the vertices add up to the number of half-edges, and the number of half-edges is
twice the number of edges plus the number of legs.
-/

namespace LeanCategories.Combinatorics.HalfEdgeGraph

universe u

variable {n : ℕ} (Γ : HalfEdgeGraph.{u} n)

/-- The number of half-edges is twice the number of edges plus the number of legs. -/
theorem card_halfEdge : Fintype.card Γ.HalfEdge = 2 * Γ.edges.card + n := by
  classical
  let s : Finset Γ.HalfEdge := Finset.univ.filter fun h => Γ.flip h ≠ h
  let f : Γ.HalfEdge → Finset Γ.HalfEdge := fun h => {h, Γ.flip h}
  have hnonfixed : s.card = 2 * Γ.edges.card := by
    change s.card = 2 * (s.image f).card
    rw [Finset.card_eq_sum_card_image f s, Finset.sum_const_nat ?_, Nat.mul_comm]
    intro e he
    obtain ⟨h, hh, rfl⟩ := Finset.mem_image.mp he
    have hhne : Γ.flip h ≠ h := (Finset.mem_filter.mp hh).2
    have hfiber : s.filter (fun k => f k = f h) = {h, Γ.flip h} := by
      ext k
      simp only [s, f, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
        Finset.mem_singleton]
      constructor
      · rintro ⟨hk, heq⟩
        have hmem : k ∈ ({k, Γ.flip k} : Finset Γ.HalfEdge) := by simp
        rw [heq] at hmem
        simpa using hmem
      · intro hk
        rcases hk with rfl | rfl
        · exact ⟨hhne, rfl⟩
        · constructor
          · simpa [Γ.flip_flip h] using hhne.symm
          · simp [Γ.flip_flip h, Finset.pair_comm]
    rw [hfiber]
    exact Finset.card_pair hhne.symm
  have hfixed : (Finset.univ.filter fun h => ¬Γ.flip h ≠ h).card = n := by
    rw [← Fintype.card_subtype]
    simp only [not_ne_iff]
    exact (Fintype.card_congr Γ.leg).symm.trans (Fintype.card_fin n)
  have hsplit := Finset.card_filter_add_card_filter_not
    (s := (Finset.univ : Finset Γ.HalfEdge)) (fun h => Γ.flip h ≠ h)
  change s.card + (Finset.univ.filter fun h => ¬Γ.flip h ≠ h).card =
    Fintype.card Γ.HalfEdge at hsplit
  rw [← hsplit, hnonfixed, hfixed]

/-- Each half-edge starts at one vertex, so the valences add up to the number of half-edges. -/
theorem sum_valence : ∑ v, Γ.valence v = Fintype.card Γ.HalfEdge := by
  unfold valence
  rw [← Fintype.card_sigma]
  exact Fintype.card_congr (Equiv.sigmaFiberEquiv Γ.vertex)

/-- The valences add up to twice the number of edges plus the number of legs. -/
theorem sum_valence_eq : ∑ v, Γ.valence v = 2 * Γ.edges.card + n := by
  rw [sum_valence, card_halfEdge]

end LeanCategories.Combinatorics.HalfEdgeGraph
