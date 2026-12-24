/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.RouteComparisons.Component
public import Mathlib.Algebra.Category.Grp.Basic

@[expose] public section

/-!
# The comparisons of the set of a product with the product of the sets

On abelian groups let `F(A)` be the underlying set of the group `A × A` and `G(A)` the product of
the underlying set of `A` with itself. Each integral matrix `M` gives the natural transformation
`α_M` from `F` to `G` with the components `combine M`. Different matrices give different
transformations. With the identification of `F` and `G` by `α_1` the product of matrices is the
composite, and `α_M` is an isomorphism for an invertible matrix.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.RouteComparisons

/-- The functor `F(A) = U(A × A)`. -/
def setOfProduct : AddCommGrpCat.{u} ⥤ Type u where
  obj A := AddCommGrpCat.of (A × A)
  map f := ↾(f.hom.prodMap f.hom)
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The functor `G(A) = U(A) × U(A)`. -/
def productOfSets : AddCommGrpCat.{u} ⥤ Type u where
  obj A := A × A
  map f := ↾(Prod.map f.hom f.hom)
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The comparison `α_M`. -/
def comparison (M : Matrix (Fin 2) (Fin 2) ℤ) : setOfProduct.{u} ⟶ productOfSets where
  app A := ↾(combine (A := A) M)
  naturality := by
    intro A B f
    apply ConcreteCategory.hom_ext
    intro p
    exact combine_natural f.hom M p

/-- The comparison of an invertible matrix as an isomorphism. -/
def comparisonIso (M N : Matrix (Fin 2) (Fin 2) ℤ) (h : N * M = 1) (h' : M * N = 1) :
    setOfProduct.{u} ≅ productOfSets where
  hom := comparison M
  inv :=
    { app A := ↾(combine (A := A) N)
      naturality := by
        intro A B f
        apply ConcreteCategory.hom_ext
        intro p
        exact combine_natural f.hom N p
    }
  hom_inv_id := by
    apply NatTrans.ext
    funext A
    apply ConcreteCategory.hom_ext
    intro p
    exact (combineEquiv M N h h').left_inv p
  inv_hom_id := by
    apply NatTrans.ext
    funext A
    apply ConcreteCategory.hom_ext
    intro p
    exact (combineEquiv M N h h').right_inv p

/-- The identification of `F` and `G` by the comparison of the unit matrix. -/
def identification : setOfProduct.{u} ≅ productOfSets :=
  comparisonIso 1 1 (one_mul 1) (one_mul 1)

/-- First `α_N`, then `α_M`, is `α_(M * N)`. The two are composed by the identification. -/
theorem comparison_comp (M N : Matrix (Fin 2) (Fin 2) ℤ) :
    comparison.{u} N ≫ identification.inv ≫ comparison M = comparison (M * N) := by
  apply NatTrans.ext
  funext A
  apply ConcreteCategory.hom_ext
  intro (p : A × A)
  change combine M (combine 1 (combine N p)) = combine (M * N) p
  rw [combine_one, combine_mul]

/-- Two matrices with the same comparison are equal. -/
theorem comparison_injective :
    Function.Injective (comparison : _ → (setOfProduct.{0} ⟶ productOfSets)) := by
  intro M N h
  have key : ∀ p : ℤ × ℤ, combine M p = combine N p := fun p =>
    ConcreteCategory.congr_hom (NatTrans.congr_app h (AddCommGrpCat.of ℤ)) p
  have h1 := key (1, 0)
  have h2 := key (0, 1)
  simp only [combine, smul_eq_mul, mul_one, mul_zero, add_zero, zero_add, Prod.mk.injEq] at h1 h2
  ext i j
  fin_cases i <;> fin_cases j
  · exact h1.1
  · exact h2.1
  · exact h1.2
  · exact h2.2

end CasCatalogue.Independent.FullExtensionTrials.RouteComparisons
