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
theorem card_halfEdge : Fintype.card Γ.HalfEdge = 2 * Γ.edges.card + n := by --[
  classical
  have hleg : (Finset.univ.filter fun h : Γ.HalfEdge => Γ.flip h = h).card = n := by
    rw [← Fintype.card_subtype, ← Fintype.card_congr Γ.leg, Fintype.card_fin]
  have hedge : (Finset.univ.filter fun h : Γ.HalfEdge => Γ.flip h ≠ h).card =
      Γ.edges.card * 2 := by
    rw [Finset.card_eq_sum_card_image (fun h => ({h, Γ.flip h} : Finset Γ.HalfEdge))]
    refine Finset.sum_const_nat fun e he => ?_
    obtain ⟨h, hh, rfl⟩ := Finset.mem_image.mp he
    have hne : Γ.flip h ≠ h := (Finset.mem_filter.mp hh).2
    rw [← Finset.card_pair hne.symm]
    congr 1
    ext k
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
      Finset.mem_singleton]
    constructor
    · rintro ⟨-, hk⟩
      have : k ∈ ({h, Γ.flip h} : Finset Γ.HalfEdge) := hk ▸ Finset.mem_insert_self k _
      simpa using this
    · rintro (rfl | rfl)
      · exact ⟨hne, rfl⟩
      · rw [Γ.flip_flip h]
        exact ⟨hne.symm, Finset.pair_comm _ _⟩
  have := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset Γ.HalfEdge))
    (fun h => Γ.flip h = h)
  rw [Finset.card_univ, hleg, hedge] at this
  omega
--]

/-- Each half-edge starts at one vertex, so the valences add up to the number of half-edges. -/
theorem sum_valence : ∑ v, Γ.valence v = Fintype.card Γ.HalfEdge := by --[
  simp only [valence, ← Fintype.card_sigma]
  exact Fintype.card_congr (Equiv.sigmaFiberEquiv Γ.vertex)
--]

/-- The valences add up to twice the number of edges plus the number of legs. -/
theorem sum_valence_eq : ∑ v, Γ.valence v = 2 * Γ.edges.card + n := by --[
  rw [Γ.sum_valence, Γ.card_halfEdge]
--]

end LeanCategories.Combinatorics.HalfEdgeGraph
