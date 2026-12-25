module

public import LeanCategories.Foundation.RankedRationals.Basic
public import LeanCategories.Foundation.RankedRationals.RatCodeInjective
public import LeanCategories.Foundation.RankedRationals.IsRatCodeIff
public import LeanCategories.Foundation.RankedRationals.InfiniteIsRatCode

@[expose] public section

/-!
# The ranking of the rationals

The code of the rational at position n is the n-th code.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The code of the rational at position n is the n-th code. -/
theorem ratCode_unrank (n : ℕ) : ratCode (ratRanking.unrank n) = Nat.nth IsRatCode n := by
  have h := ratRanking.rank_unrank n
  change Nat.count IsRatCode (ratCode (ratRanking.unrank n)) = n at h
  have hc : IsRatCode (ratCode (ratRanking.unrank n)) :=
    (isRatCode_iff _).2 ⟨_, rfl⟩
  calc
    ratCode (ratRanking.unrank n) =
        Nat.nth IsRatCode (Nat.count IsRatCode (ratCode (ratRanking.unrank n))) :=
      (Nat.nth_count hc).symm
    _ = Nat.nth IsRatCode n := by rw [h]

end LeanCategories.Foundation
