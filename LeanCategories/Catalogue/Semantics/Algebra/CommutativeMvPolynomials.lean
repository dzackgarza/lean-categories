/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.Algebras

@[expose] public section

/-!
# Polynomials in several variables as a commutative ring

For a commutative ring `R` and an index type `σ` the ring `R[x_s : s ∈ σ]` is commutative. For
`σ = {0, …, n - 1}` its underlying ring is the registered ring `R[x₀, …, xₙ₋₁]`, and it is the ring
of the registered `R`-algebra of this name. A map `R ⟶ S` acts on the coefficients. A map out of
`R[x_s : s ∈ σ]` is given by a map on `R` and the images of the variables.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.CommutativeMvPolynomials

/-- The commutative ring `R[x_s : s ∈ σ]`. -/
noncomputable abbrev polynomialRing (σ : Type) (R : CommRingCat.{0}) : CommRingCat.{0} :=
  CommRingCat.of (MvPolynomial σ R)

/-- The commutative ring `R[x₀, …, xₙ₋₁]`. -/
noncomputable abbrev commutativeMvPolynomials (n : ℕ) (R : CommRingCat.{0}) : CommRingCat.{0} :=
  polynomialRing (Fin n) R

/-- The underlying ring is the registered ring `R[x₀, …, xₙ₋₁]`, by the identity. -/
noncomputable def ringIdentification (n : ℕ) (R : CommRingCat.{0}) :
    (forget₂ CommRingCat RingCat).obj (commutativeMvPolynomials n R) ≅
      MvPolynomials.ringMvPolynomials n R :=
  Iso.refl _

/-- The registered `R`-algebra `R[x₀, …, xₙ₋₁]` has this commutative ring. -/
theorem algebrasForget_mvAlgebra (n : ℕ) (R : CommRingCat.{0}) :
    (Algebras.algebrasForget R).obj (Algebras.mvAlgebra n R) = commutativeMvPolynomials n R :=
  rfl

/-- The constants `R ⟶ R[x_s : s ∈ σ]`. -/
noncomputable def constants (σ : Type) (R : CommRingCat.{0}) : R ⟶ polynomialRing σ R :=
  CommRingCat.ofHom MvPolynomial.C

/-- The structure map of the registered `R`-algebra is the map of the constants. -/
theorem mvAlgebra_hom (n : ℕ) (R : CommRingCat.{0}) :
    (Algebras.mvAlgebra n R).hom = constants (Fin n) R :=
  rfl

/-- The functor `R ↦ R[x_s : s ∈ σ]`, which acts on the coefficients. -/
noncomputable def coefficientFunctor (σ : Type) : CommRingCat.{0} ⥤ CommRingCat.{0} where
  obj R := polynomialRing σ R
  map f := CommRingCat.ofHom (MvPolynomial.map f.hom)
  map_id R := by
    exact CommRingCat.hom_ext (RingHom.ext fun p => MvPolynomial.map_id p)
  map_comp f g := by
    exact CommRingCat.hom_ext (RingHom.ext fun p => (MvPolynomial.map_map f.hom g.hom p).symm)

/-- The constants are natural in the ring. -/
noncomputable def constantsTransformation (σ : Type) :
    𝟭 CommRingCat.{0} ⟶ coefficientFunctor σ where
  app R := constants σ R
  naturality R S f := by
    exact CommRingCat.hom_ext (RingHom.ext fun r => (MvPolynomial.map_C f.hom r).symm)

/-- For `f : R ⟶ S` and elements `a s ∈ S` there is exactly one map `R[x_s : s ∈ σ] ⟶ S` that is
`f` on the constants and sends `x_s` to `a s`. -/
theorem existsUnique_hom (σ : Type) {R S : CommRingCat.{0}} (f : R ⟶ S) (a : σ → S) :
    ∃! g : polynomialRing σ R ⟶ S,
      constants σ R ≫ g = f ∧ ∀ s, g.hom (MvPolynomial.X s) = a s := by
  refine ⟨CommRingCat.ofHom (MvPolynomial.eval₂Hom f.hom a), ⟨?_, fun s => ?_⟩, ?_⟩
  · exact CommRingCat.hom_ext (RingHom.ext fun r => MvPolynomial.eval₂Hom_C f.hom a r)
  · exact MvPolynomial.eval₂Hom_X' f.hom a s
  · rintro g ⟨h, hX⟩
    apply CommRingCat.hom_ext
    apply MvPolynomial.ringHom_ext
    · intro r
      refine (congrArg (fun k : R ⟶ S => k.hom r) h).trans ?_
      exact (MvPolynomial.eval₂Hom_C f.hom a r).symm
    · intro s
      exact (hX s).trans (MvPolynomial.eval₂Hom_X' f.hom a s).symm

end CasCatalogue.Algebra.CommutativeMvPolynomials
