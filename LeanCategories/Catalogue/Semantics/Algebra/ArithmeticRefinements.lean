/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.AdditiveOperations
public import LeanCategories.Catalogue.Semantics.Algebra.NamedRings
public import LeanCategories.Catalogue.Semantics.Algebra.SemiringPorts
public import LeanCategories.Catalogue.Semantics.Modules.Operations
public meta import LeanCategories.Catalogue.Registry.Semantic
public meta import LeanCategories.Catalogue.Semantics.Algebra.AdditiveOperations
public meta import LeanCategories.Catalogue.Semantics.Algebra.SemiringPorts

@[expose] public section

/-!
# Arithmetic operations as restrictions of their generating owners

The rows are validated only after both endpoints of each forgetful route are
available. Every identification abstracts the complete supplied object, and
both operands of natural power, rather than selecting a specimen. The sources
are the pinned Mathlib declarations recorded by issue #193's T004 search and
its existing whole-family operation schemas.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.ArithmeticRefinements

universe u

/-- Semiring multiplication is the multiplication of its multiplicative magma -/
theorem semiring_mul_restriction (R : SemiRingCat.{0}) :
    Semirings.mul R = MagmaOperations.mul
      ((SemiringPorts.semiringsMonoid.toFunctor ⋙ (Ports.monoidsSemigroup.toFunctor ⋙
        forget₂ Semigrp MagmaCat)).obj R) := rfl

/-- Semiring addition is the addition of its additive monoid -/
theorem semiring_add_restriction (R : SemiRingCat.{0}) :
    Semirings.add R = MagmaOperations.add
      ((SemiringPorts.semiringsAdditiveCommutativeMonoid.toFunctor ⋙
        (CommMonoids.additiveCommutativeMonoidsAdditiveMonoid.toFunctor ⋙
          (Ports.additiveMonoidsSemigroup.toFunctor ⋙
            Ports.additiveSemigroupsMagma.toFunctor))).obj R) := rfl

/-- A semiring's natural power is the power of its multiplicative monoid -/
theorem semiring_pow_restriction (R : SemiRingCat.{0}) (k : ℕ) :
    Semirings.pow R k = MonoidOperations.pow
      (SemiringPorts.semiringsMonoid.toFunctor.obj R) k := rfl

/-- Ring multiplication is the multiplication of its multiplicative monoid -/
theorem ring_mul_restriction (R : RingCat.{0}) :
    NamedRings.mul R = MagmaOperations.mul
      ((Ports.ringsMultiplicative.toFunctor ⋙ (Ports.monoidsSemigroup.toFunctor ⋙
        forget₂ Semigrp MagmaCat)).obj R) := rfl

/-- Ring addition is the addition of its additive monoid -/
theorem ring_add_restriction (R : RingCat.{0}) :
    NamedRings.add R = MagmaOperations.add
      ((Ports.ringsAdditive.toFunctor ⋙ (AdditiveOperations.additiveGroupsMonoid ⋙
        (Ports.additiveMonoidsSemigroup.toFunctor ⋙
          Ports.additiveSemigroupsMagma.toFunctor))).obj R) := rfl

/-- A ring's natural power is the power of its multiplicative monoid -/
theorem ring_pow_restriction (R : RingCat.{0}) (k : ℕ) :
    NamedRings.pow R k = MonoidOperations.pow (Ports.ringsMultiplicative.toFunctor.obj R) k := rfl

/-- Ring negation is the negation of its additive group -/
theorem ring_neg_restriction (R : RingCat.{0}) :
    NamedRings.neg R = AdditiveOperations.neg (Ports.ringsAdditive.toFunctor.obj R) := rfl

/-- Additive-group addition is the addition of its additive magma. -/
theorem additiveGroup_add_restriction (G : AddGrpCat.{u}) :
    AdditiveOperations.groupAdd G = MagmaOperations.add
      ((AdditiveOperations.additiveGroupsMonoid ⋙ (Ports.additiveMonoidsSemigroup.toFunctor ⋙
        Ports.additiveSemigroupsMagma.toFunctor)).obj G) := rfl

/-- Additive-group zero is the zero of its additive monoid. -/
theorem additiveGroup_zero_restriction (G : AddGrpCat.{u}) :
    AdditiveOperations.groupZero G =
      AdditiveOperations.zero (AdditiveOperations.additiveGroupsMonoid.obj G) := rfl

/-- A fixed-fibre module's zero is the zero of its additive monoid -/
theorem module_zero_restriction (R : RingCat.{u}) (M : ModuleCat.{u} R) :
    Modules.Operations.zero R M = AdditiveOperations.zero
      ((Modules.CatalogueRegistration.modulesFibreInclusionDeclaration R ⋙
        (Modules.CatalogueRegistration.modulesAdditiveGroupDeclaration ⋙
          AdditiveOperations.additiveGroupsMonoid)).obj M) := rfl

/-- The scalar action of a module over a varying ring, at the total category -/
noncomputable def totalScalarAction
    (X : Modules.CatalogueRegistration.modulesTotalCategory.{u, u}) :
    ((RingCat.carrier X.base × ModuleCat.carrier (R := X.base) X.fiber : Type u) ⟶
      (ModuleCat.carrier (R := X.base) X.fiber : Type u)) :=
  TypeCat.ofHom fun p => (X.fiber.smul p.1).asHom p.2

/-- The scalar action of a fixed-fibre module is the total scalar action -/
theorem module_scalarAction_restriction (R : RingCat.{u}) (M : ModuleCat.{u} R) :
    Modules.Operations.scalarAction R M = totalScalarAction
      ((Modules.CatalogueRegistration.modulesFibreInclusionDeclaration R).obj M) := rfl

/-- The two actual additive-monoid routes of a ring are the same functor -/
def ringAdditiveMonoidComparison :
    (Ports.ringsAdditive.toFunctor ⋙ AdditiveOperations.additiveGroupsMonoid) ≅
      (CommMonoids.ringsAdditiveCommutative.toFunctor ⋙
        CommMonoids.additiveCommutativeMonoidsAdditiveMonoid.toFunctor) :=
  NatIso.ofComponents (fun _ => Iso.refl _) (fun _ => rfl)

end CasCatalogue.Algebra.ArithmeticRefinements

namespace CasCatalogue

open Algebra.ArithmeticRefinements

normalized_registry .operation
  { id := ⟨"op.semirings.mul"⟩, category := CategoryId.semirings, name := "·", arity := 2
    declaration := `CasCatalogue.Algebra.Semirings.mul
    refines := some
      { base := ⟨"op.magmas.mul"⟩
        route := #[.functor FunctorId.semiringsMonoid, .functor FunctorId.monoidsSemigroup,
          .classifierForget ClassifierId.magmasAssociative]
        identification := `CasCatalogue.Algebra.ArithmeticRefinements.semiring_mul_restriction } }

normalized_registry .operation
  { id := ⟨"op.semirings.add"⟩, category := CategoryId.semirings, name := "+", arity := 2
    declaration := `CasCatalogue.Algebra.Semirings.add
    refines := some
      { base := ⟨"op.additive_magmas.add"⟩
        route := #[.functor FunctorId.semiringsAdditiveCommutativeMonoid,
          .functor FunctorId.additiveCommutativeMonoidsAdditiveMonoid,
          .functor FunctorId.additiveMonoidsSemigroup,
          .functor FunctorId.additiveSemigroupsMagma]
        identification := `CasCatalogue.Algebra.ArithmeticRefinements.semiring_add_restriction } }

normalized_registry .operation
  { id := ⟨"op.semirings.pow"⟩, category := CategoryId.semirings, name := "^", arity := 1
    numerals := 1, declaration := `CasCatalogue.Algebra.Semirings.pow
    refines := some
      { base := ⟨"op.monoids.pow"⟩
        route := #[.functor FunctorId.semiringsMonoid]
        identification := `CasCatalogue.Algebra.ArithmeticRefinements.semiring_pow_restriction } }

normalized_registry .operation
  { id := ⟨"op.rings.mul"⟩, category := CategoryId.rings, name := "·", arity := 2
    declaration := `CasCatalogue.Algebra.NamedRings.mul
    refines := some
      { base := ⟨"op.magmas.mul"⟩
        route := #[.functor FunctorId.ringsMultiplicative, .functor FunctorId.monoidsSemigroup,
          .classifierForget ClassifierId.magmasAssociative]
        identification := `CasCatalogue.Algebra.ArithmeticRefinements.ring_mul_restriction } }

normalized_registry .operation
  { id := ⟨"op.rings.add"⟩, category := CategoryId.rings, name := "+", arity := 2
    declaration := `CasCatalogue.Algebra.NamedRings.add
    refines := some
      { base := ⟨"op.additive_magmas.add"⟩
        route := #[.functor FunctorId.ringsAdditive, .functor FunctorId.additiveGroupsMonoid,
          .functor FunctorId.additiveMonoidsSemigroup,
          .functor FunctorId.additiveSemigroupsMagma]
        identification := `CasCatalogue.Algebra.ArithmeticRefinements.ring_add_restriction } }

normalized_registry .operation
  { id := ⟨"op.rings.pow"⟩, category := CategoryId.rings, name := "^", arity := 1, numerals := 1
    declaration := `CasCatalogue.Algebra.NamedRings.pow
    refines := some
      { base := ⟨"op.monoids.pow"⟩
        route := #[.functor FunctorId.ringsMultiplicative]
        identification := `CasCatalogue.Algebra.ArithmeticRefinements.ring_pow_restriction } }

normalized_registry .operation
  { id := ⟨"op.rings.neg"⟩, category := CategoryId.rings, name := "-", arity := 1
    declaration := `CasCatalogue.Algebra.NamedRings.neg
    refines := some
      { base := ⟨"op.additive_groups.neg"⟩, route := #[.functor FunctorId.ringsAdditive]
        identification := `CasCatalogue.Algebra.ArithmeticRefinements.ring_neg_restriction } }

normalized_registry .operation
  { id := ⟨"op.additive_groups.add"⟩, category := CategoryId.additiveGroups, name := "+", arity := 2
    declaration := `CasCatalogue.Algebra.AdditiveOperations.groupAdd
    refines := some
      { base := ⟨"op.additive_magmas.add"⟩
        route := #[.functor FunctorId.additiveGroupsMonoid,
          .functor FunctorId.additiveMonoidsSemigroup,
          .functor FunctorId.additiveSemigroupsMagma]
        identification :=
          `CasCatalogue.Algebra.ArithmeticRefinements.additiveGroup_add_restriction } }

normalized_registry .operation
  { id := ⟨"op.additive_groups.zero"⟩, category := CategoryId.additiveGroups, name := "0", arity := 0
    declaration := `CasCatalogue.Algebra.AdditiveOperations.groupZero
    refines := some
      { base := ⟨"op.additive_monoids.zero"⟩, route := #[.functor FunctorId.additiveGroupsMonoid]
        identification :=
          `CasCatalogue.Algebra.ArithmeticRefinements.additiveGroup_zero_restriction } }

normalized_registry .operation
  { id := ⟨"op.modules.zero"⟩, category := CategoryId.modulesR, name := "0", arity := 0
    declaration := `CasCatalogue.Modules.Operations.zero
    refines := some
      { base := ⟨"op.additive_monoids.zero"⟩
        route := #[.functor FunctorId.modulesFibreInclusion,
          .functor FunctorId.modulesAdditiveGroup, .functor FunctorId.additiveGroupsMonoid]
        identification := `CasCatalogue.Algebra.ArithmeticRefinements.module_zero_restriction } }

normalized_registry .operation
  { id := ⟨"op.modules_total.scalar_action"⟩, category := CategoryId.modulesTotal
    name := "•", arity := 2
    declaration := `CasCatalogue.Algebra.ArithmeticRefinements.totalScalarAction }

normalized_registry .operation
  { id := ⟨"op.modules.scalar_action"⟩, category := CategoryId.modulesR, name := "•", arity := 2
    declaration := `CasCatalogue.Modules.Operations.scalarAction
    refines := some
      { base := ⟨"op.modules_total.scalar_action"⟩
        route := #[.functor FunctorId.modulesFibreInclusion]
        identification :=
          `CasCatalogue.Algebra.ArithmeticRefinements.module_scalarAction_restriction } }

normalized_registry .cell
  { id := ⟨"cell.rings.additive_monoid.routes"⟩
    source := Algebra.Catalogue.Rings.Rings, target := Algebra.Catalogue.Magmas.AdditiveMonoids
    left := #[.functor FunctorId.ringsAdditive, .functor FunctorId.additiveGroupsMonoid]
    right := #[.functor FunctorId.ringsAdditiveCommutative,
      .functor FunctorId.additiveCommutativeMonoidsAdditiveMonoid]
    declaration := `CasCatalogue.Algebra.ArithmeticRefinements.ringAdditiveMonoidComparison
    invertible := true }

end CasCatalogue
