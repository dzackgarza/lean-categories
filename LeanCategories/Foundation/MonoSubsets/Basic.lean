/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.Set.PowersetCard
public import Mathlib.CategoryTheory.Category.PartialFun
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Sum
public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The image of an injection from `[k]`, as a subset with `k` elements. -/
def image (k : ℕ) {X : Type u} (g : Fin k ↪ X) : Set.powersetCard X k := Set.powersetCard.ofFinEmb k
    X g

/-- The subsets with one element are the elements. -/
noncomputable def kSubsetsOne (X : Type u) : X ≃ Set.powersetCard X 1 :=
    Set.powersetCard.ofSingleton

/-- A finite subset is a number `k` together with a subset with `k` elements. -/
def sizeDecomposition (X : Type u) : (Σ k, Set.powersetCard X k) ≃ Finset X :=
    Set.powersetCard.prodEquiv

/-- The function with the value 1 on `A` and 0 elsewhere. -/
def indicator {X : Type u} [DecidableEq X] (A : Finset X) : X → Fin 2 := fun x => if x ∈ A then 1
    else 0

/-- The partial inverse of an injection. Its domain is the image. -/
noncomputable def dagger {X Y : Type u} (f : X ↪ Y) : Y →. X := fun y => ⟨∃ x, f x = y, fun h =>
    h.choose⟩

/-- The partial inverse as a function with the value `Sum.inr 0` outside the image. It searches the
finite source, so it is computable. -/
def totalInverse [Fintype X] [DecidableEq Y] (f : X ↪ Y) : Y → X ⊕ Fin 1 := fun y =>
  if h : ∃ x ∈ (Finset.univ : Finset X), f x = y then
    Sum.inl (Finset.univ.choose (fun x => f x = y) (by
      obtain ⟨x, hx, e⟩ := h
      exact ⟨x, ⟨hx, e⟩, fun z hz => f.injective (hz.2.trans e.symm)⟩))
  else Sum.inr 0

end LeanCategories.Foundation.MonoSets
