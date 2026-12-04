import LeanCategories.AlgebraicGeometry.ProjectiveSpectrum.BaseChange
import LeanCategories.RingTheory.GradedAlgebra.HomogeneousLocalization.BaseChange
import Mathlib.AlgebraicGeometry.Pullbacks

open CategoryTheory CategoryTheory.Limits HomogeneousLocalization
open scoped TensorProduct
open LeanCategories.GradedAlgebra

namespace AlgebraicGeometry.Proj

universe u

variable {R A : Type u} [CommRing R] [CommRing A] [Algebra R A]
  (𝒜 : ℕ → Submodule R A) [GradedAlgebra 𝒜]

variable (S : Type u) [CommRing S] [Algebra R S]

section IsBaseChange

variable {S} {B : Type u} [CommRing B] [Algebra R B] [Algebra S B] [IsScalarTower R S B]
  {ℬ : ℕ → Submodule S B} [GradedAlgebra ℬ] (f : 𝒜 →+*ᵍ ℬ)
  (hfR : ∀ r : R, f (algebraMap R A r) = algebraMap R B r)

example : (AlgHom.mk f.toRingHom hfR
      (map_smul_of_commutes f.toRingHom f.toRingHom.map_mul hfR) : A →ₐ[R] B) =
    { f.toRingHom with commutes' := hfR } := rfl

example : (AlgHom.mk f.toRingHom hfR
      (map_smul_of_commutes f.toRingHom f.toRingHom.map_mul hfR) : A →ₐ[R] B).toLinearMap =
    ({ f.toRingHom with commutes' := hfR } : A →ₐ[R] B).toLinearMap := rfl

example :
    (IsBaseChange S (AlgHom.mk f.toRingHom hfR
      (map_smul_of_commutes f.toRingHom f.toRingHom.map_mul hfR) : A →ₐ[R] B).toLinearMap →
      Function.Bijective (baseChangeLift 𝒜 f hfR)) =
    (IsBaseChange S ({ f.toRingHom with commutes' := hfR } : A →ₐ[R] B).toLinearMap →
      Function.Bijective (baseChangeLift 𝒜 f hfR)) := rfl

example :
    (∀ _hf : IsBaseChange S (AlgHom.mk f.toRingHom hfR
      (map_smul_of_commutes f.toRingHom f.toRingHom.map_mul hfR) : A →ₐ[R] B).toLinearMap,
      ℬ →+*ᵍ (fun n ↦ (𝒜 n).baseChange S)) =
    (∀ _hf : IsBaseChange S ({ f.toRingHom with commutes' := hfR } : A →ₐ[R] B).toLinearMap,
      ℬ →+*ᵍ (fun n ↦ (𝒜 n).baseChange S)) := rfl

example :
    (∀ hf : IsBaseChange S (AlgHom.mk f.toRingHom hfR
      (map_smul_of_commutes f.toRingHom f.toRingHom.map_mul hfR) : A →ₐ[R] B).toLinearMap,
      Function.RightInverse (baseChangeLiftInv 𝒜 f hfR hf) (baseChangeLift 𝒜 f hfR)) =
    (∀ hf : IsBaseChange S ({ f.toRingHom with commutes' := hfR } : A →ₐ[R] B).toLinearMap,
      Function.RightInverse (baseChangeLiftInv 𝒜 f hfR hf) (baseChangeLift 𝒜 f hfR)) := rfl

example :
    (∀ hf : IsBaseChange S (AlgHom.mk f.toRingHom hfR
      (map_smul_of_commutes f.toRingHom f.toRingHom.map_mul hfR) : A →ₐ[R] B).toLinearMap,
      Function.LeftInverse (baseChangeLiftInv 𝒜 f hfR hf) (baseChangeLift 𝒜 f hfR)) =
    (∀ hf : IsBaseChange S ({ f.toRingHom with commutes' := hfR } : A →ₐ[R] B).toLinearMap,
      Function.LeftInverse (baseChangeLiftInv 𝒜 f hfR hf) (baseChangeLift 𝒜 f hfR)) := rfl

example :
    (IsBaseChange S (AlgHom.mk f.toRingHom hfR
      (map_smul_of_commutes f.toRingHom f.toRingHom.map_mul hfR) : A →ₐ[R] B).toLinearMap →
      HomogeneousIdeal.irrelevant ℬ ≤ (HomogeneousIdeal.irrelevant 𝒜).map f) =
    (IsBaseChange S ({ f.toRingHom with commutes' := hfR } : A →ₐ[R] B).toLinearMap →
      HomogeneousIdeal.irrelevant ℬ ≤ (HomogeneousIdeal.irrelevant 𝒜).map f) := rfl

example :
    (∀ hf : IsBaseChange S (AlgHom.mk f.toRingHom hfR
      (map_smul_of_commutes f.toRingHom f.toRingHom.map_mul hfR) : A →ₐ[R] B).toLinearMap,
      IsPullback (map f (HomogeneousIdeal.irrelevant_le_map_of_isBaseChange 𝒜 f hfR hf))
        (toSpecCoeff ℬ) (toSpecCoeff 𝒜) (Spec.map (CommRingCat.ofHom (algebraMap R S)))) =
    (∀ hf : IsBaseChange S ({ f.toRingHom with commutes' := hfR } : A →ₐ[R] B).toLinearMap,
      IsPullback (map f (HomogeneousIdeal.irrelevant_le_map_of_isBaseChange 𝒜 f hfR hf))
        (toSpecCoeff ℬ) (toSpecCoeff 𝒜) (Spec.map (CommRingCat.ofHom (algebraMap R S)))) := rfl

end IsBaseChange

end AlgebraicGeometry.Proj
