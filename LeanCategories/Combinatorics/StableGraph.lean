/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic

@[expose] public section

/-!
# Graphs with half-edges and stable graphs

A graph is given by its vertices, its half-edges, the vertex at which a half-edge starts, and the
involution that exchanges the two half-edges of an edge. The fixed points of the involution are the
legs. A loop is an edge whose two half-edges start at one vertex.
-/

namespace LeanCategories.Combinatorics

universe u

/-- A finite graph with half-edges, with `n` numbered legs and a natural number, the genus, at each
vertex. -/
structure HalfEdgeGraph (n : ℕ) where
  /-- The vertices. -/
  Vertex : Type u
  /-- The half-edges. -/
  HalfEdge : Type u
  [fintypeVertex : Fintype Vertex]
  [decidableEqVertex : DecidableEq Vertex]
  [fintypeHalfEdge : Fintype HalfEdge]
  [decidableEqHalfEdge : DecidableEq HalfEdge]
  /-- The vertex of a half-edge. -/
  vertex : HalfEdge → Vertex
  /-- The other half-edge of the same edge. A leg is sent to itself. -/
  flip : HalfEdge → HalfEdge
  flip_flip : Function.Involutive flip
  /-- The numbering of the legs. -/
  leg : Fin n ≃ {h : HalfEdge // flip h = h}
  /-- The genus of a vertex. -/
  genus : Vertex → ℕ

namespace HalfEdgeGraph

attribute [instance] fintypeVertex decidableEqVertex fintypeHalfEdge decidableEqHalfEdge

variable {n : ℕ} (Γ : HalfEdgeGraph.{u} n)

/-- The number of half-edges at a vertex. A loop counts twice and a leg once. -/
def valence (v : Γ.Vertex) : ℕ :=
  Fintype.card {h : Γ.HalfEdge // Γ.vertex h = v}

/-- The edges: the two-element orbits `{h, flip h}` of the involution. -/
def edges : Finset (Finset Γ.HalfEdge) :=
  (Finset.univ.filter fun h : Γ.HalfEdge => Γ.flip h ≠ h).image fun h => {h, Γ.flip h}

/-- Two different vertices are adjacent when an edge joins them. -/
def adjacency : SimpleGraph Γ.Vertex :=
  SimpleGraph.fromRel fun v w => ∃ h, Γ.vertex h = v ∧ Γ.vertex (Γ.flip h) = w

/-- The graph is nonempty and any two vertices are joined by a path. -/
def IsConnected : Prop :=
  Γ.adjacency.Connected

/-- Each vertex `v` satisfies `2 g(v) - 2 + val(v) > 0`. -/
def IsStable : Prop :=
  ∀ v, 2 < 2 * Γ.genus v + Γ.valence v

/-- The total genus is `g`: `|E| - |V| + 1 + ∑ v, g(v) = g`, written without subtraction. -/
def HasTotalGenus (g : ℕ) : Prop :=
  Γ.edges.card + 1 + ∑ v, Γ.genus v = g + Fintype.card Γ.Vertex

end HalfEdgeGraph

/-- A stable graph of genus `g` with `n` legs. -/
structure StableGraph (g n : ℕ) extends HalfEdgeGraph.{u} n where
  isConnected : toHalfEdgeGraph.IsConnected
  isStable : toHalfEdgeGraph.IsStable
  hasTotalGenus : toHalfEdgeGraph.HasTotalGenus g

/-- One vertex of genus `0` with a loop and one leg: a stable graph of genus `1` with one leg. The
half-edges `0` and `1` form the loop and `2` is the leg. -/
def nodalCubicGraph : StableGraph.{0} 1 1 where
  Vertex := Unit
  HalfEdge := Fin 3
  vertex _ := ()
  flip := ![1, 0, 2]
  flip_flip := by
    unfold Function.Involutive
    decide
  leg := ⟨fun _ => ⟨2, by decide⟩, fun _ => 0, by decide, by decide⟩
  genus _ := 0
  isConnected := by
    rw [HalfEdgeGraph.IsConnected, SimpleGraph.connected_iff_exists_forall_reachable]
    refine ⟨(), fun w => ?_⟩
    cases w
    exact SimpleGraph.Reachable.rfl
  isStable := by
    unfold HalfEdgeGraph.IsStable HalfEdgeGraph.valence
    decide
  hasTotalGenus := by
    unfold HalfEdgeGraph.HasTotalGenus HalfEdgeGraph.edges
    decide

end LeanCategories.Combinatorics
