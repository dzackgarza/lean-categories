module

public import LeanCategories.Modules.IndexedFrames.Basic
public import Mathlib.Algebra.Category.AlgCat.Basic

@[expose] public section

/-!
# The module of the polynomial algebra has the basis of monomials

The module of the algebra K[x] is the module with the basis of monomials.
-/

namespace LeanCategories.Algebra

open CategoryTheory

/-- The module of the algebra K[x] is the module with the basis of monomials. -/
theorem polynomial_module_based (K : Type) [CommRing K] :
    (forget₂ (AlgCat K) (ModuleCat K)).obj (AlgCat.of K (Polynomial K))
      = (Modules.BasedModule.forget K ℕ).obj (Modules.basedPolynomial K) := by
  rfl

end LeanCategories.Algebra
