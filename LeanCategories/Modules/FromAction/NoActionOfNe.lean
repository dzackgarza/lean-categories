module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

An endomorphism that is not a root of p gives no action of ℤ[x]/(p).
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- An endomorphism that is not a root of p gives no action of ℤ[x]/(p). -/
theorem no_action_of_ne (p : Polynomial ℤ) (A : Type) [AddCommGroup A] (T : AddMonoid.End A) (h :
    Polynomial.aeval T p ≠ 0) :
    ¬ ∃ ρ : AdjoinRoot p →+* AddMonoid.End A, ρ (AdjoinRoot.root p) = T := by
  rintro ⟨ρ, hρ⟩
  apply h
  have h1 : Polynomial.aeval (AdjoinRoot.root p) p = 0 := by
    rw [AdjoinRoot.aeval_eq, AdjoinRoot.mk_self]
  have h2 : Polynomial.aeval (ρ (AdjoinRoot.root p)) p = ρ (Polynomial.aeval (AdjoinRoot.root p) p) := by
    rw [Polynomial.aeval_def, Polynomial.aeval_def, Polynomial.hom_eval₂]
    congr 1
    exact RingHom.ext_int _ _
  rw [← hρ, h2, h1, map_zero]

end LeanCategories.Modules
