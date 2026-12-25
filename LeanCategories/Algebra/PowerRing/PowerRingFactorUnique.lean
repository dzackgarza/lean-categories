module

public import LeanCategories.Algebra.PowerRing.Basic

@[expose] public section

/-!
# The power ring and the power algebra

A map into the power ring is determined by its components.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- A map into the power ring is determined by its components. -/
theorem powerRing.factor_unique (R : CommRingCat.{0}) (n : ℕ) {S : CommRingCat.{0}}
    (g : S ⟶ powerRing R n) : g = powerRing.factor R n fun i => g ≫ powerRing.leg R n i := by
  apply CommRingCat.hom_ext
  apply RingHom.ext
  intro x
  funext i
  rfl

end LeanCategories.Algebra
