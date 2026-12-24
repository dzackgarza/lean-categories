/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Logic.Pairwise

@[expose] public section

/-!
# The index of an element in a disjoint family of sets

The input is a family `A : I → P(X)` with a proof that `A i ∩ A j = ∅` for `i ≠ j`. The result is
the map from the union to `I` that sends `x` to the unique `i` with `x ∈ A i`. The index set can
be infinite.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.BindersAdmission

/-- A family of subsets of `X` with the index set `I` whose members are disjoint in pairs. -/
structure DisjointFamily (I : Type u) (X : Type v) where
  /-- The subset with index `i`. -/
  sets : I → Set X
  /-- Two subsets with different indices have no common element. -/
  disjoint : ∀ i j, i ≠ j → Disjoint (sets i) (sets j)

namespace DisjointFamily

/-- The union of the family. -/
def union {I : Type u} {X : Type v} (A : DisjointFamily I X) : Set X := ⋃ i, A.sets i

/-- The index of an element of the union. -/
noncomputable def index {I : Type u} {X : Type v} (A : DisjointFamily I X) (x : A.union) : I :=
  (Set.mem_iUnion.mp x.property).choose

/-- An element lies in the subset with its index. -/
theorem mem_index {I : Type u} {X : Type v} (A : DisjointFamily I X) (x : A.union) :
    (x : X) ∈ A.sets (A.index x) := by --P
  exact (Set.mem_iUnion.mp x.property).choose_spec
--E

/-- If `x ∈ A i`, then `i` is the index of `x`. -/
theorem index_eq {I : Type u} {X : Type v} (A : DisjointFamily I X) (x : A.union) {i : I}
    (hi : (x : X) ∈ A.sets i) : A.index x = i := by --P
  by_contra h
  exact Set.disjoint_left.mp (A.disjoint _ _ h) (A.mem_index x) hi
--E

/-- The family `A ∘ e` for an injective map `e : J → I`. -/
def reindex {I : Type u} {X : Type v} {J : Type w} (A : DisjointFamily I X) (e : J → I)
    (he : Function.Injective e) : DisjointFamily J X where
  sets j := A.sets (e j)
  disjoint := by --P
    intro i j h
    exact A.disjoint _ _ (he.ne h)
  --E

/-- The family of the inverse images under a map `g : Y → X`. -/
def pullback {I : Type u} {X : Type v} {Y : Type w} (A : DisjointFamily I X) (g : Y → X) :
    DisjointFamily I Y where
  sets i := g ⁻¹' A.sets i
  disjoint := by --P
    intro i j h
    exact (A.disjoint i j h).preimage g
  --E

end DisjointFamily

end CasCatalogue.Independent.FullExtensionTrials.BindersAdmission
