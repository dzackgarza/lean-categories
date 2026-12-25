module

public import LeanCategories.Modules.RegularSection.Basic

@[expose] public section

/-!
# A ring as a module over itself

The comparison does not change an element.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Algebra

/-- The comparison does not change an element. -/
theorem regularSectionAdditive_hom_app (R : RingCat.{0}) (x : R) :
    (regularSectionAdditive.hom.app R).hom x = x := by
  rfl

end LeanCategories.Modules
