/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.BindersAdmission.Definitions
public import Mathlib.Data.Set.Function

@[expose] public section

/-!
# The index is compatible with reindexing and with inverse images

Let `A` be a disjoint family with the index set `I`. For an injective map `e : J → I` the index of
`x` in `A` is `e` of its index in the family `A ∘ e`. For a map `g : Y → X` the index of `y` in the
family of the inverse images is the index of `g y`. The fibre of the index over `i` is `A i`, so the
fibres divide the union into the members of the family.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.BindersAdmission

namespace DisjointFamily

/-- The union over `J` is contained in the union over `I`. -/
theorem reindex_union_subset {I : Type u} {X : Type v} {J : Type w} (A : DisjointFamily I X)
    (e : J → I) (he : Function.Injective e) : (A.reindex e he).union ⊆ A.union := by
  intro x hx
  obtain ⟨j, hj⟩ := Set.mem_iUnion.mp hx
  exact Set.mem_iUnion.mpr ⟨e j, hj⟩

/-- The index in `A` is `e` of the index in `A ∘ e`. -/
theorem index_reindex {I : Type u} {X : Type v} {J : Type w} (A : DisjointFamily I X) (e : J → I)
    (he : Function.Injective e) (x : (A.reindex e he).union) :
    A.index ⟨x.val, A.reindex_union_subset e he x.property⟩ = e ((A.reindex e he).index x) := by
  exact A.index_eq _ ((A.reindex e he).mem_index x)

/-- The union of the inverse images is the inverse image of the union. -/
theorem pullback_union {I : Type u} {X : Type v} {Y : Type w} (A : DisjointFamily I X) (g : Y → X) :
    (A.pullback g).union = g ⁻¹' A.union := by
  ext y
  simp [union, pullback]

/-- The index of `y` in the family of the inverse images is the index of `g y`. -/
theorem index_pullback {I : Type u} {X : Type v} {Y : Type w} (A : DisjointFamily I X) (g : Y → X)
    (y : Y) (hy : y ∈ (A.pullback g).union) (hy' : g y ∈ A.union) :
    (A.pullback g).index ⟨y, hy⟩ = A.index ⟨g y, hy'⟩ := by
  exact (A.pullback g).index_eq _ (A.mem_index ⟨g y, hy'⟩)

/-- The fibre of the index over `i` is the subset `A i`. -/
theorem image_fibre_index {I : Type u} {X : Type v} (A : DisjointFamily I X) (i : I) :
    Subtype.val '' (A.index ⁻¹' {i}) = A.sets i := by
  ext x
  constructor
  · rintro ⟨y, rfl, rfl⟩
    exact A.mem_index y
  · intro hx
    have hx' : x ∈ A.union := Set.mem_iUnion.mpr ⟨i, hx⟩
    exact ⟨⟨x, hx'⟩, A.index_eq ⟨x, hx'⟩ hx, rfl⟩

/-- The union of the family is the disjoint sum of its members. -/
noncomputable def unionEquivSigma {I : Type u} {X : Type v} (A : DisjointFamily I X) :
    A.union ≃ (i : I) × A.sets i where
  toFun x := ⟨A.index x, ⟨x.val, A.mem_index x⟩⟩
  invFun p := ⟨p.2.val, Set.mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
  left_inv := by
    intro x
    rfl
  right_inv := by
    rintro ⟨i, x, hx⟩
    have h := A.index_eq ⟨x, Set.mem_iUnion.mpr ⟨i, hx⟩⟩ hx
    refine Sigma.ext h ?_
    dsimp only
    congr! 1
    rw [h]

end DisjointFamily

end CasCatalogue.Independent.FullExtensionTrials.BindersAdmission
