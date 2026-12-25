module

public import Mathlib.Algebra.Category.Ring.Limits
public import Mathlib.Algebra.Category.AlgCat.Basic
public import Mathlib.Algebra.Ring.Pi
public import Mathlib.Algebra.Algebra.Pi
public import Mathlib.Data.Fin.VecNotation
public import LeanCategories.Foundation.Tuples.Basic

@[expose] public section

/-!
# The power ring and the power algebra

The definitions, without the statements about them.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- The product of `n` copies of a commutative ring, with componentwise operations. -/
def powerRing (R : CommRingCat.{0}) (n : ℕ) : CommRingCat.{0} := CommRingCat.of (Fin n → R)

/-- The `i`-th projection of the power ring. -/
def powerRing.leg (R : CommRingCat.{0}) (n : ℕ) (i : Fin n) : powerRing R n ⟶ R :=
  CommRingCat.ofHom (Pi.evalRingHom (fun _ => R) i)

/-- The map into the power ring with the given components. -/
def powerRing.factor (R : CommRingCat.{0}) (n : ℕ) {S : CommRingCat.{0}} (f : Fin n → (S ⟶ R)) :
    S ⟶ powerRing R n := CommRingCat.ofHom (RingHom.pi fun i => (f i).hom)

/-- The power ring with its projections is a product in the category of commutative rings. -/
def powerRing.limitCone (R : CommRingCat.{0}) (n : ℕ) :
    CategoryTheory.Limits.LimitCone (CategoryTheory.Discrete.functor fun _ : Fin n => R) where
  cone := Limits.Fan.mk (powerRing R n) (powerRing.leg R n)
  isLimit := Limits.Fan.IsLimit.mk _ (fun s => powerRing.factor R n s.proj) (fun _ _ => rfl)
    fun _ _ h => CommRingCat.hom_ext <| RingHom.ext fun x => funext fun i =>
      congrArg (fun g => g.hom x) (h i)

/-- The multiplication of the power ring is componentwise. -/
theorem powerRing_mul (R : CommRingCat.{0}) (n : ℕ) (a b : powerRing R n) (i : Fin n) :
    (a * b) i = a i * b i := rfl

/-- The product of `n` copies of a commutative ring as an algebra over that ring. -/
def powerAlgebra (R : CommRingCat.{0}) (n : ℕ) : AlgCat.{0} R := AlgCat.of R (Fin n → R)

/-- The ring of the power algebra is the power ring. -/
theorem powerAlgebra_toRing (R : CommRingCat.{0}) (n : ℕ) :
    (forget₂ (AlgCat R) RingCat).obj (powerAlgebra R n)
      = (forget₂ CommRingCat RingCat).obj (powerRing R n) := rfl

/-- The module of the power algebra is the module of tuples. -/
theorem powerAlgebra_toModule (R : CommRingCat.{0}) (n : ℕ) :
    (forget₂ (AlgCat R) (ModuleCat R)).obj (powerAlgebra R n) = ModuleCat.of R (Fin n → R) := rfl

/-- The elements of the power ring are the tuples. -/
theorem powerRing_carrier (R : CommRingCat.{0}) (n : ℕ) : (powerRing R n : Type) = tuples R n := rfl

end LeanCategories.Algebra
