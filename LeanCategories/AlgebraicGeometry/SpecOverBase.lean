/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.AlgebraicGeometry.Group.Affine
public import Mathlib.Analysis.Complex.Basic

@[expose] public section

/-!
# The spectrum of an algebra, over the spectrum of the base ring

The functor `algSpec R` of Mathlib sends an `R`-algebra `A` to `Spec A` with its structure map to
`Spec R`. After forgetting the structure map it is `Spec` of the ring `A`. The affine line over
`Spec R` is its value at `R[x]`. The structure map is part of an object over a base: the identity of
`Spec ℂ` and the map of the complex conjugation are two different objects over `Spec ℂ` with the
same scheme.
-/

open CategoryTheory AlgebraicGeometry Opposite Polynomial

namespace LeanCategories.AlgebraicGeometry

universe u

/-- Forgetting the structure map of the spectrum of an algebra gives the spectrum of its ring. -/
noncomputable def algSpecForget (R : CommRingCat.{u}) :
    algSpec R ⋙ Over.forget (Spec R) ≅
      (forget₂ (CommAlgCat.{u} R) CommRingCat.{u}).op ⋙ Scheme.Spec :=
  NatIso.ofComponents (fun A => Iso.refl (Spec (CommRingCat.of A.unop))) (by
    intro A B f
    exact (Category.comp_id _).trans (Category.id_comp _).symm
    )

/-- The spectrum of the polynomial ring over the base is the value of the relative spectrum at the
algebra `R[x]`. -/
theorem algSpec_polynomial (R : CommRingCat.{u}) :
    (algSpec R).obj (op (CommAlgCat.of R R[X])) =
      Over.mk (Spec.map (CommRingCat.ofHom (Polynomial.C : R →+* R[X]))) := by
  rfl

/-- Two objects over `S` with the same scheme are equal exactly when their structure maps are. -/
theorem over_mk_eq_iff {X S : Scheme.{u}} (f g : X ⟶ S) : Over.mk f = Over.mk g ↔ f = g := by
  constructor
  · intro h
    injection h
  · rintro rfl
    rfl

/-- The complex conjugation, as a map of commutative rings. -/
noncomputable def complexConjugation : CommRingCat.of ℂ ⟶ CommRingCat.of ℂ :=
  CommRingCat.ofHom (starRingEnd ℂ)

/-- The identity and the complex conjugation give two different objects over `Spec ℂ`. -/
theorem conjugate_structure_ne :
    Over.mk (𝟙 (Spec (CommRingCat.of ℂ))) ≠ Over.mk (Spec.map complexConjugation) := by
  intro h
  have h1 : Spec.map (𝟙 (CommRingCat.of ℂ)) = Spec.map complexConjugation :=
    (Spec.map_id _).trans ((over_mk_eq_iff _ _).1 h)
  have h2 : Complex.I = (starRingEnd ℂ) Complex.I :=
    ConcreteCategory.congr_hom (Spec.map_injective h1) Complex.I
  rw [Complex.conj_I] at h2
  have h3 := congrArg Complex.im h2
  norm_num at h3

/-- The two objects have the same scheme. -/
theorem conjugate_structure_left :
    (Over.mk (𝟙 (Spec (CommRingCat.of ℂ)))).left =
      (Over.mk (Spec.map complexConjugation)).left := by
  rfl

end LeanCategories.AlgebraicGeometry
