/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.CommutativeMonoids
public import LeanCategories.Catalogue.Semantics.Algebra.Semirings
public meta import LeanCategories.Catalogue.Registry.Semantic
public meta import LeanCategories.Catalogue.Semantics.Algebra.CommutativeMonoids
public meta import LeanCategories.Catalogue.Semantics.Algebra.Ports

@[expose] public section

/-!
# Multiplicative and additive projections of a semiring

These are the two actual forgetful functors of `SemiRingCat`, not rows inferred
from underlying carriers. Reuse provenance: issue #193's published T004 record,
Mathlib `Algebra/Category/Ring/Basic.lean`, `SemiRingCat.hasForgetToMonCat` and
`SemiRingCat.hasForgetToAddCommMonCat`, pinned at
`7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`.
-/

open CategoryTheory

namespace CasCatalogue

namespace FunctorId

def semiringsMonoid : FunctorId := ⟨"fun.semirings.monoid"⟩
def semiringsAdditiveCommutativeMonoid : FunctorId :=
  ⟨"fun.semirings.additive_commutative_monoid"⟩

end FunctorId

namespace Algebra.SemiringPorts

universe u

/-- The multiplicative monoid of a semiring. -/
def semiringsMonoid : Semirings.Semirings.{u} ⟶ LeanCategories.Algebra.Monoids.{u} :=
  (forget₂ SemiRingCat MonCat).toCatHom

/-- The additive commutative monoid of a semiring. -/
def semiringsAdditiveCommutativeMonoid :
    Semirings.Semirings.{u} ⟶ CommMonoids.AdditiveCommutativeMonoids.{u} :=
  (forget₂ SemiRingCat AddCommMonCat).toCatHom

def SemiringsMonoidExpr :
    FunctorExpr Semirings.SemiringsExpr Catalogue.Magmas.Monoids :=
  .atomic FunctorId.semiringsMonoid

def SemiringsAdditiveCommutativeMonoidExpr :
    FunctorExpr Semirings.SemiringsExpr CommMonoids.AdditiveCommutativeMonoidsExpr :=
  .atomic FunctorId.semiringsAdditiveCommutativeMonoid

noncomputable def semiringsMonoidRealization :
    FunctorRealization SemiringsMonoidExpr Semirings.Semirings.{u}
      LeanCategories.Algebra.Monoids.{u}
      semiringsMonoid.toFunctor :=
  { sourceRealization := Semirings.semiringsRealization
    targetRealization := CatalogueRegistration.monoidsRealization }

noncomputable def semiringsAdditiveCommutativeMonoidRealization :
    FunctorRealization SemiringsAdditiveCommutativeMonoidExpr Semirings.Semirings.{u}
      CommMonoids.AdditiveCommutativeMonoids.{u}
      semiringsAdditiveCommutativeMonoid.toFunctor :=
  { sourceRealization := Semirings.semiringsRealization
    targetRealization := CommMonoids.additiveCommutativeMonoidsRealization }

/-- The direct semiring carrier and its actual additive projection agree. -/
noncomputable def semiringsAdditiveCarrierComparison :
    (semiringsAdditiveCommutativeMonoid.toFunctor ⋙
      (CommMonoids.additiveCommutativeMonoidsAdditiveMonoid.toFunctor ⋙
        (Ports.additiveMonoidsSemigroup.toFunctor ⋙
          (Ports.additiveSemigroupsMagma.toFunctor ⋙
            CatalogueRegistration.additiveMagmasForget)))) ≅ Semirings.semiringsForget.toFunctor :=
  NatIso.ofComponents (fun _ => Iso.refl _) (fun _ => rfl)

end Algebra.SemiringPorts
end CasCatalogue

namespace CasCatalogue

normalized_registry .functor
  { id := FunctorId.semiringsMonoid
    source := Algebra.Semirings.SemiringsExpr, target := Algebra.Catalogue.Magmas.Monoids
    declaration := `CasCatalogue.Algebra.SemiringPorts.semiringsMonoid
    realization := `CasCatalogue.Algebra.SemiringPorts.semiringsMonoidRealization
    expression := Algebra.SemiringPorts.SemiringsMonoidExpr
    structural := true }

normalized_registry .functor
  { id := FunctorId.semiringsAdditiveCommutativeMonoid
    source := Algebra.Semirings.SemiringsExpr
    target := Algebra.CommMonoids.AdditiveCommutativeMonoidsExpr
    declaration := `CasCatalogue.Algebra.SemiringPorts.semiringsAdditiveCommutativeMonoid
    realization :=
      `CasCatalogue.Algebra.SemiringPorts.semiringsAdditiveCommutativeMonoidRealization
    expression := Algebra.SemiringPorts.SemiringsAdditiveCommutativeMonoidExpr
    structural := true }

normalized_registry .cell
  { id := ⟨"cell.semirings.additive_carrier"⟩
    source := Algebra.Semirings.SemiringsExpr, target := Foundation.Sets
    left := #[.functor FunctorId.semiringsAdditiveCommutativeMonoid,
      .functor FunctorId.additiveCommutativeMonoidsAdditiveMonoid,
      .functor FunctorId.additiveMonoidsSemigroup,
      .functor FunctorId.additiveSemigroupsMagma, .functor FunctorId.additiveMagmasForget]
    right := #[.functor FunctorId.semiringsForget]
    declaration := `CasCatalogue.Algebra.SemiringPorts.semiringsAdditiveCarrierComparison
    invertible := true }

end CasCatalogue
