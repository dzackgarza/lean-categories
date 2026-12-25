module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The module over the integers from any action is the abelian group with its only integer module
structure.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The module over the integers from any action is the abelian group with its only integer module
structure. -/
theorem moduleFromAction_int (A : Type) [AddCommGroup A] (ρ : ℤ →+* AddMonoid.End A) :
    moduleFromAction ℤ A ρ = ModuleCat.of ℤ A := by
  have h : Module.compHom A ρ = (inferInstance : Module ℤ A) :=
    AddCommGroup.uniqueIntModule.uniq _
  unfold moduleFromAction
  rw [h]

end LeanCategories.Modules
