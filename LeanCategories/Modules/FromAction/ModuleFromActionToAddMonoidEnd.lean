module

public import LeanCategories.Modules.FromAction.Basic
public import LeanCategories.Modules.FromAction.ModuleFromActionSmul

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The module from the action of a module is that module.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The module from the action of a module is that module. -/
theorem moduleFromAction_toAddMonoidEnd (R : Type) [Ring R] (M : ModuleCat.{0} R) :
    moduleFromAction R M (Module.toAddMonoidEnd R M) = M := by
  rfl

end LeanCategories.Modules
