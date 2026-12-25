module

public import LeanCategories.Algebra.PowerRing.Basic

@[expose] public section

/-!
# The power ring and the power algebra

The components of the map with given components are the given ones.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- The components of the map with given components are the given ones. -/
theorem powerRing.factor_leg (R : CommRingCat.{0}) (n : ℕ) {S : CommRingCat.{0}}
    (f : Fin n → (S ⟶ R)) (i : Fin n) : powerRing.factor R n f ≫ powerRing.leg R n i = f i := by
  exact CommRingCat.hom_ext (RingHom.ext fun x => rfl)

end LeanCategories.Algebra
