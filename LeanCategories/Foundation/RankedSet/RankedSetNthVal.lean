/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.nth_val`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.nth_val (E : RankedSet) (i : E.Index) (h : E.realized i.val) : E.nth i.val h =
    E.nthAt i := by
  obtain ⟨carrier, shape, ranking⟩ := E
  cases shape with
  | finite n =>
      show ranking.unrank ⟨i.val, h⟩ = ranking.unrank i
      have hi : (⟨i.val, h⟩ : Fin n) = i := Fin.ext rfl
      rw [hi]
  | omega => rfl

end LeanCategories.Foundation
