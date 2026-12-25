module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

Multiplication by the square is not an action, because it is not additive.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- Multiplication by the square is not an action, because it is not additive. -/
theorem square_not_action : ¬ ∃ ρ : ℤ →+* AddMonoid.End ℤ, ∀ n m, ρ n m = n ^ 2 * m := by
  rintro ⟨ρ, hρ⟩
  have h2 : ρ 2 = ρ 1 + ρ 1 := by
    rw [show (2 : ℤ) = 1 + 1 by norm_num, map_add]
  have key : (ρ 2) 1 = (ρ 1) 1 + (ρ 1) 1 := by
    calc (ρ 2) 1 = (ρ 1 + ρ 1) 1 := congrArg (fun f : AddMonoid.End ℤ => f 1) h2
    _ = (ρ 1) 1 + (ρ 1) 1 := AddMonoidHom.add_apply _ _ _
  rw [hρ 2 1, hρ 1 1] at key
  norm_num at key

end LeanCategories.Modules
