module

public import LeanCategories.Foundation.RankedRationals.Basic
public import LeanCategories.Foundation.RankedRationals.RatCodeInjective
public import LeanCategories.Foundation.RankedRationals.IsRatCodeIff

@[expose] public section

/-!
# The ranking of the rationals

There are infinitely many codes.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- There are infinitely many codes. -/
theorem infinite_isRatCode : {c | IsRatCode c}.Infinite := by
  refine Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ => ratCode (n : ℚ))
    (ratCode_injective.comp (Nat.cast_injective (R := ℚ))) ?_
  intro n
  exact (isRatCode_iff _).2 ⟨(n : ℚ), rfl⟩

/-- The rationals in the order of their codes. The rational at position n is the one with the first
code that has n codes below it. -/
def ratRanking : RankingData ℚ ℕ :=
  have hex (n : ℕ) : ∃ c, IsRatCode c ∧ Nat.count IsRatCode c = n :=
    ⟨Nat.nth IsRatCode n, Nat.nth_mem_of_infinite infinite_isRatCode n,
      Nat.count_nth_of_infinite infinite_isRatCode n⟩
  have hcode (c : ℕ) (h : IsRatCode c) :
      ratCode ⟨Equiv.intEquivNat.symm (Nat.unpair c).1, (Nat.unpair c).2, h.1.ne', h.2⟩ = c := by
    simp [ratCode]
  ⟨{ toFun := fun q => Nat.count IsRatCode (ratCode q)
     invFun := fun n =>
      ⟨Equiv.intEquivNat.symm (Nat.unpair (Nat.find (hex n))).1, (Nat.unpair (Nat.find (hex n))).2,
        (Nat.find_spec (hex n)).1.1.ne', (Nat.find_spec (hex n)).1.2⟩
     left_inv := fun q => ratCode_injective <| (hcode _ (Nat.find_spec (hex _)).1).trans <|
      Nat.count_injective (Nat.find_spec (hex _)).1 ((isRatCode_iff _).2 ⟨q, rfl⟩)
        (Nat.find_spec (hex _)).2
     right_inv := fun n => (congrArg (Nat.count IsRatCode) (hcode _ (Nat.find_spec (hex
         n)).1)).trans
      (Nat.find_spec (hex n)).2 }⟩

/-- The rationals as a ranked set. -/
abbrev rankedRationals : RankedSet := ⟨ℚ, .omega, ratRanking⟩

end LeanCategories.Foundation
