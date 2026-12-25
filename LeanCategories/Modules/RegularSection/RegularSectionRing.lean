module

public import LeanCategories.Modules.RegularSection.Basic

@[expose] public section

/-!
# A ring as a module over itself

The ring of the module `(R, R)` is `R`.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Algebra

/-- The ring of the module `(R, R)` is `R`. -/
theorem regularSection_ring : regularSection ⋙ ModulesOverRings.ring = 𝟭 RingCat.{0} := by
  rfl

end LeanCategories.Modules
