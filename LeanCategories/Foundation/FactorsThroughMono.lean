/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.ImageFactorization

@[expose] public section

/-!
# Maps through a monomorphism, and the image as a quotient

A map `h : W → Y` factors through a monomorphism `j : J → Y` exactly when the values of `h` are
values of `j`, and then the factor is unique. The image of `f : X → Y` is the quotient of `X` by the
relation `f x = f x'`: the map from the quotient to the image has an inverse.
-/

open CategoryTheory

namespace LeanCategories.Foundation

universe u

/-- A map factors through a monomorphism of sets exactly when its values lie in the image. -/
theorem monoFactorIff {W J Y : Type u} (j : J ⟶ Y) [Mono j] (h : W ⟶ Y) :
    (∃! k : W ⟶ J, k ≫ j = h) ↔ Set.range h ⊆ Set.range j := by
  constructor
  · rintro ⟨k, rfl, -⟩
    rintro _ ⟨w, rfl⟩
    exact ⟨k w, rfl⟩
  · intro hr
    have hc : ∀ w, ∃ x, j x = h w := fun w => hr ⟨w, rfl⟩
    choose k hk using hc
    refine ⟨TypeCat.ofHom k, ?_, fun k' hk' => ?_⟩
    · ext w
      exact hk w
    · rw [← cancel_mono j, hk']
      ext w
      exact (hk w).symm

variable {X Y : Type u} (f : X ⟶ Y)

/-- The equivalence relation `f x = f x'`. -/
def kernelPair : Setoid X where
  r x y := f x = f y
  iseqv := by
    exact ⟨fun _ => rfl, fun h => h.symm, fun h h' => h.trans h'⟩

/-- The quotient of `X` by the relation `f x = f x'`. -/
def CoimageSet : Type u := Quotient (kernelPair f)

/-- The map from `X` to the quotient. -/
def toCoimage : X ⟶ CoimageSet f := TypeCat.ofHom (Quotient.mk (kernelPair f))

/-- The comparison from the quotient to the image. It sends the class of `x` to `f x`. -/
def coimageToImage : CoimageSet f ⟶ ImageSet f :=
  TypeCat.ofHom (Quotient.lift (fun x => toImage f x) (by
    intro x y h
    exact Subtype.ext h
    ))

/-- The comparison commutes with the two maps from `X`. -/
theorem toCoimage_comp_coimageToImage : toCoimage f ≫ coimageToImage f = toImage f := by
  rfl

/-- The comparison has an inverse: there is a map that satisfies both equations. -/
theorem coimageImageComparison :
    ∃ c : ImageSet f ⟶ CoimageSet f,
      coimageToImage f ≫ c = 𝟙 (CoimageSet f) ∧ c ≫ coimageToImage f = 𝟙 (ImageSet f) := by
  have hc : ∀ y : ImageSet f, f y.property.choose = y.val := fun y => y.property.choose_spec
  refine ⟨TypeCat.ofHom fun y => toCoimage f y.property.choose, ?_, ?_⟩
  · ext p
    induction p using Quotient.ind with
    | _ x => exact Quotient.sound (s := kernelPair f) (hc (toImage f x))
  · ext y
    exact Subtype.ext (hc y)

/-- The map `{0} → {0, 1}` with value `a`. -/
def pointOfTwo (a : Fin 2) : Fin 1 ⟶ Fin 2 := TypeCat.ofHom fun _ => a

/-- The point 1 of `{0, 1}` does not factor through the point 0. -/
theorem pointOfTwo_not_factor : ¬ ∃ k : Fin 1 ⟶ Fin 1, k ≫ pointOfTwo 0 = pointOfTwo 1 := by
  rintro ⟨k, hk⟩
  have h : (0 : Fin 2) = 1 := ConcreteCategory.congr_hom hk (0 : Fin 1)
  exact absurd h (by decide)

/-- The point 0 of `{0, 1}` factors through itself in exactly one way. -/
theorem pointOfTwo_factor : ∃! k : Fin 1 ⟶ Fin 1, k ≫ pointOfTwo 0 = pointOfTwo 0 := by
  have : Mono (pointOfTwo 0) :=
    (mono_iff_injective _).2 fun x y _ => Subsingleton.elim (α := Fin 1) x y
  exact (monoFactorIff (pointOfTwo 0) (pointOfTwo 0)).2 subset_rfl

end LeanCategories.Foundation
