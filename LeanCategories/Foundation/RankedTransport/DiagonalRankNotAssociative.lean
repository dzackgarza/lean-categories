module

public import LeanCategories.Foundation.RankedTransport.Basic
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRank

@[expose] public section

/-!
# Transport of a ranking along a bijection

The statement `diagonalRank_not_associative`.
-/

namespace LeanCategories.Foundation

open CategoryTheory

/-- Regrouping the factors changes the ranks when the factor is infinite. -/
theorem diagonalRank_not_associative :
    diagonalRank 2 ![diagonalRank 2 ![0, 1], diagonalRank 2 ![0, 0]] = 2 ∧
      diagonalRank 4 ![0, 1, 0, 0] = 3 := by
  have h1 : diagonalRank 2 ![0, 1] = 1 := rfl
  have h2 : diagonalRank 2 ![0, 0] = 0 := rfl
  rw [h1, h2]
  exact ⟨rfl, rfl⟩

end LeanCategories.Foundation
