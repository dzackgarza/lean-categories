/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Combinatorics.StableGraph
public import Mathlib.CategoryTheory.Groupoid
public import Mathlib.Logic.Equiv.Fintype

@[expose] public section

/-!
# Isomorphisms of stable graphs

An isomorphism consists of a bijection of the vertices and a bijection of the half-edges. It fixes
the number of each leg. The stable graphs of genus `g` with `n` legs and their isomorphisms form a
groupoid.
-/

open CategoryTheory

namespace LeanCategories.Combinatorics

universe u

/-- An isomorphism of graphs with half-edges: bijections of the vertices and of the half-edges that
respect the vertex of a half-edge, the involution, the genera, and the numbering of the legs. -/
@[ext]
structure HalfEdgeGraph.Iso {n : ℕ} (Γ Δ : HalfEdgeGraph.{u} n) where
  /-- The bijection of the vertices. -/
  onVertex : Γ.Vertex ≃ Δ.Vertex
  /-- The bijection of the half-edges. -/
  onHalfEdge : Γ.HalfEdge ≃ Δ.HalfEdge
  vertex_onHalfEdge : ∀ h, Δ.vertex (onHalfEdge h) = onVertex (Γ.vertex h)
  flip_onHalfEdge : ∀ h, Δ.flip (onHalfEdge h) = onHalfEdge (Γ.flip h)
  genus_onVertex : ∀ v, Δ.genus (onVertex v) = Γ.genus v
  onHalfEdge_leg : ∀ i, onHalfEdge (Γ.leg i) = Δ.leg i

namespace HalfEdgeGraph.Iso

variable {n : ℕ} {Γ Δ Θ : HalfEdgeGraph.{u} n}

/-- The identity of a graph. -/
@[simps]
def refl (Γ : HalfEdgeGraph.{u} n) : Iso Γ Γ where
  onVertex := Equiv.refl _
  onHalfEdge := Equiv.refl _
  vertex_onHalfEdge _ := rfl
  flip_onHalfEdge _ := rfl
  genus_onVertex _ := rfl
  onHalfEdge_leg _ := rfl

/-- The composite of two isomorphisms, the first one written first. -/
@[simps]
def trans (e : Iso Γ Δ) (f : Iso Δ Θ) : Iso Γ Θ where
  onVertex := e.onVertex.trans f.onVertex
  onHalfEdge := e.onHalfEdge.trans f.onHalfEdge
  vertex_onHalfEdge h := by --[
    simp [f.vertex_onHalfEdge, e.vertex_onHalfEdge]
--]
  flip_onHalfEdge h := by --[
    simp [f.flip_onHalfEdge, e.flip_onHalfEdge]
--]
  genus_onVertex v := by --[
    simp [f.genus_onVertex, e.genus_onVertex]
--]
  onHalfEdge_leg i := by --[
    simp [e.onHalfEdge_leg, f.onHalfEdge_leg]
--]

/-- The inverse of an isomorphism. -/
@[simps]
def symm (e : Iso Γ Δ) : Iso Δ Γ where
  onVertex := e.onVertex.symm
  onHalfEdge := e.onHalfEdge.symm
  vertex_onHalfEdge h := by --[
    rw [Equiv.eq_symm_apply, ← e.vertex_onHalfEdge, Equiv.apply_symm_apply]
--]
  flip_onHalfEdge h := by --[
    rw [Equiv.eq_symm_apply, ← e.flip_onHalfEdge, Equiv.apply_symm_apply]
--]
  genus_onVertex v := by --[
    rw [← e.genus_onVertex, Equiv.apply_symm_apply]
--]
  onHalfEdge_leg i := by --[
    rw [Equiv.symm_apply_eq, e.onHalfEdge_leg]
--]

/-- An isomorphism preserves the number of half-edges at a vertex. -/
theorem valence_onVertex (e : Iso Γ Δ) (v : Γ.Vertex) :
    Δ.valence (e.onVertex v) = Γ.valence v := by --[
  refine (Fintype.card_congr (e.onHalfEdge.subtypeEquiv fun h => ?_)).symm
  rw [e.vertex_onHalfEdge, e.onVertex.injective.eq_iff]
--]

end HalfEdgeGraph.Iso

/-- The groupoid of stable graphs of genus `g` with `n` numbered legs. -/
instance stableGraphGroupoid (g n : ℕ) : Groupoid (StableGraph.{u} g n) where
  Hom Γ Δ := HalfEdgeGraph.Iso Γ.toHalfEdgeGraph Δ.toHalfEdgeGraph
  id Γ := HalfEdgeGraph.Iso.refl Γ.toHalfEdgeGraph
  comp e f := e.trans f
  inv e := e.symm
  id_comp _ := rfl
  comp_id _ := rfl
  assoc _ _ _ := rfl
  inv_comp e := by --[
    apply HalfEdgeGraph.Iso.ext
    · exact Equiv.symm_trans_self e.onVertex
    · exact Equiv.symm_trans_self e.onHalfEdge
--]
  comp_inv e := by --[
    apply HalfEdgeGraph.Iso.ext
    · exact Equiv.self_trans_symm e.onVertex
    · exact Equiv.self_trans_symm e.onHalfEdge
--]

/-- The nontrivial automorphism of the nodal cubic graph exchanges the two half-edges of the loop.
-/
def nodalCubicGraphSwap : nodalCubicGraph ⟶ nodalCubicGraph where
  onVertex := Equiv.refl Unit
  onHalfEdge := (Equiv.swap 0 1 : Fin 3 ≃ Fin 3)
  vertex_onHalfEdge _ := rfl
  flip_onHalfEdge := by --[
    change ∀ h : Fin 3, (![1, 0, 2] : Fin 3 → Fin 3) (Equiv.swap (0 : Fin 3) 1 h) =
      Equiv.swap (0 : Fin 3) 1 ((![1, 0, 2] : Fin 3 → Fin 3) h)
    decide
--]
  genus_onVertex _ := rfl
  onHalfEdge_leg _ := by --[
    change (Equiv.swap 0 1 : Fin 3 ≃ Fin 3) 2 = 2
    decide
--]

theorem nodalCubicGraphSwap_ne_id : nodalCubicGraphSwap ≠ 𝟙 nodalCubicGraph := by --[
  intro h
  have h0 : (Equiv.swap 0 1 : Fin 3 ≃ Fin 3) 0 = 0 :=
    congrArg (fun e : HalfEdgeGraph.Iso _ _ => e.onHalfEdge (0 : Fin 3)) h
  exact absurd h0 (by decide)
--]

end LeanCategories.Combinatorics
