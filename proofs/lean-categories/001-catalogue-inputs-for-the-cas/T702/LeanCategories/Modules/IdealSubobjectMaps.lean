/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Modules.IdealSubobjects
public import Mathlib.RingTheory.Ideal.Span
public import Mathlib.Algebra.Ring.Int.Defs

@[expose] public section

/-!
# Which maps of subobjects come from inclusions of ideals

A map of subobjects of the regular module is a commutative square, and its right side may be any
endomorphism of `R`. The squares with the identity on the right are exactly the inclusions of
ideals. Multiplication by 2 on `ℤ` gives a square from `ℤ` to `(2)` although `ℤ` is not contained in
`(2)`, so the functor from ideals to subobjects is faithful and not full.
-/

open CategoryTheory

namespace LeanCategories.Modules

universe u

variable (R : Type u) [Ring R]

/-- `I ≤ J` holds exactly when some map of subobjects from `I` to `J` is the identity on `R`. -/
theorem ideal_le_iff_exists_subobject_map (I J : Ideal R) :
    I ≤ J ↔ ∃ f : (idealToSubobject R).obj I ⟶ (idealToSubobject R).obj J,
      f.hom.right = 𝟙 (ModuleCat.of R R) := by
  constructor
  · intro h
    exact ⟨(idealToSubobject R).map (homOfLE h), rfl⟩
  · rintro ⟨f, hf⟩ x hx
    have hw := ConcreteCategory.congr_hom f.hom.w (⟨x, hx⟩ : I)
    have hr : (ConcreteCategory.hom f.hom.right) x = x := by rw [hf]; rfl
    have h2 : J.subtype (ConcreteCategory.hom f.hom.left (⟨x, hx⟩ : I)) = x := hw.trans hr
    rw [← h2]
    exact Subtype.property (p := (· ∈ J)) _

/-- The functor from ideals to subobjects is faithful. -/
instance idealToSubobject_faithful : (idealToSubobject R).Faithful where
  map_injective := by
    intro I J f g _
    exact Subsingleton.elim f g

/-- Multiplication by 2, as a map from the subobject `ℤ` of `ℤ` to the subobject `(2)`. -/
def doubleToEven :
    (idealToSubobject ℤ).obj ⊤ ⟶ (idealToSubobject ℤ).obj (Ideal.span {2}) :=
  ObjectProperty.homMk (Arrow.homMk
    (ModuleCat.ofHom ((LinearMap.toSpanSingleton ℤ (Ideal.span {(2 : ℤ)})
      ⟨2, Ideal.mem_span_singleton_self 2⟩).comp (Submodule.subtype ⊤)))
    (ModuleCat.ofHom (LinearMap.toSpanSingleton ℤ ℤ 2)) (by
      rfl
      ))

/-- The functor from ideals of `ℤ` to subobjects of `ℤ` is not full: `doubleToEven` is not the image
of an inclusion, because `ℤ` is not contained in `(2)`. -/
theorem not_full_idealToSubobject_int : ¬ (idealToSubobject ℤ).Full := by
  intro h
  obtain ⟨f, -⟩ := h.map_surjective doubleToEven
  have h1 : (1 : ℤ) ∈ Ideal.span {(2 : ℤ)} := leOfHom f trivial
  rw [Ideal.mem_span_singleton] at h1
  revert h1
  decide

/-- The inclusion of the multiples of 4 in the multiples of 2. -/
theorem span_four_le_span_two : Ideal.span {(4 : ℤ)} ≤ Ideal.span {(2 : ℤ)} := by
  rw [Ideal.span_singleton_le_span_singleton]
  decide

/-- The square of `(4) ≤ (2)` sends `4` to `4` on the left and is the identity of `ℤ` on the
right. -/
theorem idealToSubobject_map_four :
    (Ideal.span {(2 : ℤ)}).subtype
        (((idealToSubobject ℤ).map (homOfLE span_four_le_span_two)).hom.left.hom
          (⟨4, Ideal.mem_span_singleton_self 4⟩ : Ideal.span {(4 : ℤ)})) = 4 ∧
      ((idealToSubobject ℤ).map (homOfLE span_four_le_span_two)).hom.right =
        𝟙 (ModuleCat.of ℤ ℤ) := by
  exact ⟨rfl, rfl⟩

end LeanCategories.Modules
