module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The exchange of the coordinates gives no action of ℤ[x]/(x² + 1), because its square is 1.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The exchange of the coordinates gives no action of ℤ[x]/(x² + 1), because its square is 1. -/
theorem exchange_no_action : ¬ ∃ ρ : AdjoinRoot (Polynomial.X ^ 2 + 1 : Polynomial ℤ) →+*
    AddMonoid.End (ℤ × ℤ),
    ρ (AdjoinRoot.root _) = exchange := by
  rintro ⟨ρ, hρ⟩
  have hroot : (AdjoinRoot.root (Polynomial.X ^ 2 + 1 : Polynomial ℤ)) ^ 2 = -1 := by
    have h : AdjoinRoot.mk (Polynomial.X ^ 2 + 1 : Polynomial ℤ) (Polynomial.X ^ 2 + 1) = 0 :=
      AdjoinRoot.mk_self
    rw [map_add, map_pow, map_one, AdjoinRoot.mk_X] at h
    exact eq_neg_of_add_eq_zero_left h
  have hsq : (ρ (AdjoinRoot.root (Polynomial.X ^ 2 + 1 : Polynomial ℤ))) ^ 2 = -1 := by
    rw [← map_pow, hroot, map_neg, map_one]
  rw [hρ] at hsq
  have h2 : exchange ^ 2 = 1 := by
    rw [pow_two]
    apply AddMonoidHom.ext
    intro v
    rcases v with ⟨a, b⟩
    rfl
  have hone : (1 : AddMonoid.End (ℤ × ℤ)) = -1 := by
    rw [← h2]
    exact hsq
  have hval := congrArg (fun f : AddMonoid.End (ℤ × ℤ) => f (1, 0)) hone
  change (1, 0) = (-1, 0) at hval
  norm_num at hval

end LeanCategories.Modules
