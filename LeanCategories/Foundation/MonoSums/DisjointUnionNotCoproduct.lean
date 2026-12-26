/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSums.Basic
public import LeanCategories.Foundation.MonoSums.DisjointUnion

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The statement `disjointUnion_not_coproduct`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

theorem disjointUnion_not_coproduct :
    IsEmpty (Limits.IsColimit (Limits.BinaryCofan.mk (left (of (Fin 1)) (of (Fin 1))) (right _ _)))
        := by
  refine ⟨fun h => ?_⟩
  let m := Limits.BinaryCofan.IsColimit.desc h (𝟙 (of (Fin 1))) (𝟙 (of (Fin 1)))
  have hleft : left (of (Fin 1)) (of (Fin 1)) ≫ m = 𝟙 (of (Fin 1)) :=
    Limits.BinaryCofan.IsColimit.inl_desc h (𝟙 (of (Fin 1))) (𝟙 (of (Fin 1)))
  have hright : right (of (Fin 1)) (of (Fin 1)) ≫ m = 𝟙 (of (Fin 1)) :=
    Limits.BinaryCofan.IsColimit.inr_desc h (𝟙 (of (Fin 1))) (𝟙 (of (Fin 1)))
  have h1 : m.hom (Sum.inl (0 : Fin 1)) = 0 :=
    congrArg (fun f : of (Fin 1) ⟶ of (Fin 1) => f.hom 0) hleft
  have h2 : m.hom (Sum.inr (0 : Fin 1)) = 0 :=
    congrArg (fun f : of (Fin 1) ⟶ of (Fin 1) => f.hom 0) hright
  have hEq : Sum.inl (0 : Fin 1) = Sum.inr (0 : Fin 1) :=
    hom_injective m (h1.trans h2.symm)
  cases hEq

end LeanCategories.Foundation.MonoSets
