module

public import LeanCategories.Modules.RegularSection.Basic

@[expose] public section

/-!
# A ring as a module over itself

The value at a ring is the ring as a left module over itself.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Algebra

/-- The value at a ring is the ring as a left module over itself. -/
theorem regularSection_obj (R : RingCat.{0}) :
    regularSection.obj R = (ModulesOverRings.fibreInclusion R).obj (ModuleCat.of R R) := by
  rfl

end LeanCategories.Modules
