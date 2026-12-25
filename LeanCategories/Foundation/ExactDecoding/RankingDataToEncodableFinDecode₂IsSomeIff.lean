/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.ExactDecoding.RankingDataToEncodableFinDecode₂OfLt

@[expose] public section

/-!
# Define realized positions by the exact partial inverse of the encoding

The statement `RankingData.toEncodableFin_decode₂_isSome_iff`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankingData.toEncodableFin_decode₂_isSome_iff {X : Type u} {n : ℕ} (r : RankingData X (Fin
    n)) (m : ℕ) :
    (@Encodable.decode₂ X r.toEncodableFin m).isSome ↔ m < n := by
  constructor
  · intro h
    obtain ⟨x, hx⟩ := Option.isSome_iff_exists.mp h
    have henc := (@Encodable.decode₂_eq_some X r.toEncodableFin m x).mp hx
    rw [RankingData.toEncodableFin_encode] at henc
    exact henc ▸ (r.rank x).isLt
  · intro h
    rw [RankingData.toEncodableFin_decode₂_of_lt r h]
    rfl

end LeanCategories.Foundation
