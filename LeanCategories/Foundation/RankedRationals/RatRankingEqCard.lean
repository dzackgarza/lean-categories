module

public import LeanCategories.Foundation.RankedRationals.Basic
public import LeanCategories.Foundation.RankedRationals.RatCodeInjective
public import LeanCategories.Foundation.RankedRationals.IsRatCodeIff
public import LeanCategories.Foundation.RankedRationals.InfiniteIsRatCode
public import LeanCategories.Foundation.RankedRationals.RatRankingRank

@[expose] public section

/-!
# The ranking of the rationals

The position of a rational is the number of smaller numbers that Mathlib decodes.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The position of a rational is the number of smaller numbers that Mathlib decodes. -/
theorem ratRanking_eq_card (q : ℚ) :
    ratRanking.rank q = Nat.card {c : ℕ // c < Encodable.encode q ∧ (Encodable.decode₂ ℚ c).isSome}
        := by
  have hdecode (c : ℕ) : (Encodable.decode₂ ℚ c).isSome ↔ IsRatCode c := by
    rw [Option.isSome_iff_ne_none, Encodable.decode₂_ne_none_iff]
    change (∃ q : ℚ, ratCode q = c) ↔ IsRatCode c
    exact (isRatCode_iff c).symm
  rw [ratRanking_rank, show Encodable.encode q = ratCode q from rfl,
    Nat.count_eq_card_filter_range]
  symm
  apply Nat.subtype_card
  intro c
  simp [hdecode]

end LeanCategories.Foundation
