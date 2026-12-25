module

public import LeanCategories.Modules.BasedVectors.Basic
public import LeanCategories.Foundation.Tuples.Basic
public import Mathlib.Algebra.Category.Ring.Basic

@[expose] public section

/-!
# The free module on a finite set and the module of functions

The definitions, without the statements about them.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The free module on Fin n is the module of functions on Fin n. -/
noncomputable def freeFinIsoVec (R : Type) [Ring R] (n : ℕ) :
    StandardFreeModule R (Fin n) ≅ ModuleCat.of R (Fin n → R) :=
  (Finsupp.linearEquivFunOnFinite R R (Fin n)).toModuleIso

/-- The function of finite support that is written as a list of pairs `i ↦ r`. -/
noncomputable def supportGraph (I : Type) (R : RingCat.{0}) (k : ℕ) (a : tuples (I × R) k) : I →₀ R
    :=
  ∑ j, Finsupp.single (a j).1 (a j).2

end LeanCategories.Modules
