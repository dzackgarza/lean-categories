module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The zero map on the integers is not an action, because it does not send 1 to the identity.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The zero map on the integers is not an action, because it does not send 1 to the identity. -/
theorem zero_not_action : ¬ ∃ ρ : ℤ →+* AddMonoid.End ℤ, ∀ n, ρ n = 0 := by
  rintro ⟨ρ, hρ⟩
  have h := hρ 1
  rw [map_one] at h
  have h' := congrArg (fun f : AddMonoid.End ℤ => f 1) h
  simp at h'

end LeanCategories.Modules
