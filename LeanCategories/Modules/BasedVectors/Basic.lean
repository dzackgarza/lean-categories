module

public import LeanCategories.Modules.TruncatedResolutions
public import Mathlib.LinearAlgebra.Finsupp.Pi

@[expose] public section

/-!
# The standard and the permuted basis of Rⁿ

The definitions, without the statements about them.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- Rⁿ with the basis e₀, …, e_{n-1}. -/
noncomputable def basedVec (R : Type) [Ring R] (n : ℕ) : BasedModule R (Fin n) :=
  ⟨StructuredArrow.mk (Finsupp.linearEquivFunOnFinite R R (Fin n)).toModuleIso.hom,
    (Finsupp.linearEquivFunOnFinite R R (Fin n)).toModuleIso.isIso_hom⟩

/-- The module of the standard basis is Rⁿ. -/
theorem basedVec_forget (R : Type) [Ring R] (n : ℕ) :
    (BasedModule.forget R (Fin n)).obj (basedVec R n) = ModuleCat.of R (Fin n → R) := rfl

/-- Rⁿ with the basis whose vector with the number i is e_{σ(i)}. -/
noncomputable def permutedBasedVec (R : Type) [Ring R] (n : ℕ) (σ : Equiv.Perm (Fin n)) :
    BasedModule R (Fin n) :=
  ⟨StructuredArrow.mk
      ((Finsupp.domLCongr σ).trans (Finsupp.linearEquivFunOnFinite R R (Fin n))).toModuleIso.hom,
    ((Finsupp.domLCongr σ).trans (Finsupp.linearEquivFunOnFinite R R (Fin
        n))).toModuleIso.isIso_hom⟩

/-- The module of the permuted basis is Rⁿ. -/
theorem permutedBasedVec_forget (R : Type) [Ring R] (n : ℕ) (σ : Equiv.Perm (Fin n)) :
    (BasedModule.forget R (Fin n)).obj (permutedBasedVec R n σ) = ModuleCat.of R (Fin n → R) := rfl

end LeanCategories.Modules
