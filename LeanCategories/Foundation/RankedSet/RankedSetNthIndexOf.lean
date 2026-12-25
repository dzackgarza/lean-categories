/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic
public import LeanCategories.Foundation.RankedSet.RankedSetRealizedIndexOf

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.nth_indexOf`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.nth_indexOf (E : RankedSet) (x : E.carrier) : E.nth (E.indexOf x)
    (E.realized_indexOf x) = x := by
  obtain ⟨carrier, shape, ranking⟩ := E
  cases shape with
  | finite n =>
      simp only [RankedSet.nth, RankedSet.indexOf, RankingData.unrank]
      have h : (⟨(ranking.rank x).val, _⟩ : Fin n) = ranking.rank x := Fin.ext rfl
      rw [h]
      exact ranking.rank.symm_apply_apply x
  | omega =>
      simp only [RankedSet.nth, RankedSet.indexOf, RankingData.unrank]
      exact ranking.rank.symm_apply_apply x

end LeanCategories.Foundation
