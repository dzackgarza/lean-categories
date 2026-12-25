module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

An action of ℤ[x]/(p) is determined by the endomorphism by which x acts.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- An action of ℤ[x]/(p) is determined by the endomorphism by which x acts. -/
theorem generatorAction_unique (p) (A) [AddCommGroup A] (T) (h) (ρ : AdjoinRoot p →+* AddMonoid.End
    A)
    (hρ : ρ (AdjoinRoot.root p) = T) : ρ = generatorAction p A T h := by
  apply Ideal.Quotient.ringHom_ext
  apply Polynomial.ringHom_ext
  · intro a
    have hC := RingHom.ext_int ((ρ.comp (Ideal.Quotient.mk (Ideal.span {p}))).comp Polynomial.C)
      (((generatorAction p A T h).comp (Ideal.Quotient.mk (Ideal.span {p}))).comp Polynomial.C)
    exact RingHom.congr_fun hC a
  · show ρ (AdjoinRoot.root p) = generatorAction p A T h (AdjoinRoot.root p)
    rw [hρ]
    change T = Polynomial.aeval T Polynomial.X
    rw [Polynomial.aeval_X]

end LeanCategories.Modules
