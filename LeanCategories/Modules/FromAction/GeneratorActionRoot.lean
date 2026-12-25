module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The generator acts by the given endomorphism.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The generator acts by the given endomorphism. -/
theorem generatorAction_root (p) (A) [AddCommGroup A] (T) (h) :
    generatorAction p A T h (AdjoinRoot.root p) = T := by
  show (Polynomial.aeval T : Polynomial ℤ →ₐ[ℤ] AddMonoid.End A) Polynomial.X = T
  rw [Polynomial.aeval_X]

end LeanCategories.Modules
