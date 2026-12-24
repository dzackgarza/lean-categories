/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.Sets

@[expose] public section

/-!
# Define realized positions by the exact partial inverse of the encoding

The statement `RankingData.toEncodableFin_decode₂_of_lt`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankingData.toEncodableFin_decode₂_of_lt {X : Type u} {n : ℕ} (r : RankingData X (Fin n)) {m
    : ℕ} (h : m < n) :
    @Encodable.decode₂ X r.toEncodableFin m = some (r.unrank ⟨m, h⟩) := by
  apply (@Encodable.decode₂_eq_some X r.toEncodableFin m (r.unrank ⟨m, h⟩)).mpr
  simpa using RankingData.toEncodableFin_encode_unrank r ⟨m, h⟩

end LeanCategories.Foundation
