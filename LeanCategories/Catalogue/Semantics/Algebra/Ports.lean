/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.CatalogueRegistration
public import LeanCategories.Catalogue.Semantics.Exceptional.CatalogueRegistration
public import Mathlib.Algebra.Category.Ring.Basic
public import Mathlib.Algebra.Category.MonCat.Adjunctions
public import Mathlib.Algebra.Category.Grp.EquivalenceGroupAddGroup
public meta import LeanCategories.Catalogue.Registry.Semantic
public meta import LeanCategories.Catalogue.Semantics.Algebra.Catalogue.Magmas
public meta import LeanCategories.Catalogue.Semantics.Algebra.Catalogue.Rings

@[expose] public section

/-!
# The two operation ports of a ring (#53 §9)

A ring has two ways to view an underlying monoid, and they are different structure:

* the multiplicative port `Ring → Mon` (Mathlib `forget₂ RingCat SemiRingCat ⋙ forget₂ SemiRingCat
  MonCat`), and
* the additive port `Ring → AddGrp → Grp`, where `AddGrpCat.toGrp` reads the additive group
  multiplicatively (Mathlib's `Multiplicative`, `Grp/EquivalenceGroupAddGroup.lean`).

Below monoids both continue `Mon → Semigrp` by Mathlib's `forget₂`, and `Semigrp → Magma` is the
forgetful functor of the associativity classifier (semigroups are its total), not a row here.
Only the structural forgetful functors supply inherited operations. The additive-group equivalence
to groups is not structural, because it renames addition as multiplication. The ordinary
additive-monoid, additive-semigroup and additive-magma forgetful functors are structural.
The routes are *not* identified here: identification needs a registered comparison (CC-COHERE),
and without one a method reached along both is ambiguous (CC-RESOLVE).
-/

open CategoryTheory
open LeanCategories LeanCategories.Algebra
open CasCatalogue.Algebra.Catalogue.Magmas CasCatalogue.Algebra.Catalogue.Rings
open CasCatalogue.Algebra.CatalogueRegistration

namespace CasCatalogue

namespace FunctorId
def ringsMultiplicative : FunctorId := ⟨"fun.rings.multiplicative_monoid"⟩
def ringsAdditive : FunctorId := ⟨"fun.rings.additive_group"⟩
def additiveGroupsToGroups : FunctorId := ⟨"fun.additive_groups.to_groups"⟩
def groupsMonoid : FunctorId := ⟨"fun.groups.monoid"⟩
def monoidsSemigroup : FunctorId := ⟨"fun.monoids.semigroup"⟩
def additiveMonoidsSemigroup : FunctorId := ⟨"fun.additive_monoids.semigroup"⟩
def additiveSemigroupsMagma : FunctorId := ⟨"fun.additive_semigroups.magma"⟩
def additiveMagmasForget : FunctorId := ⟨"fun.additive_magmas.forget"⟩
end FunctorId

namespace Algebra.Ports

universe u

def RingsMultiplicativeExpr : FunctorExpr Rings Monoids := .atomic FunctorId.ringsMultiplicative
def RingsAdditiveExpr : FunctorExpr Rings AdditiveGroups := .atomic FunctorId.ringsAdditive
def AdditiveGroupsToGroupsExpr : FunctorExpr AdditiveGroups Groups :=
  .atomic FunctorId.additiveGroupsToGroups
def GroupsMonoidExpr : FunctorExpr Groups Monoids := .atomic FunctorId.groupsMonoid
def MonoidsSemigroupExpr : FunctorExpr Monoids Semigroups := .atomic FunctorId.monoidsSemigroup
def AdditiveMonoidsSemigroupExpr : FunctorExpr AdditiveMonoids AdditiveSemigroups :=
  .atomic FunctorId.additiveMonoidsSemigroup
def AdditiveSemigroupsMagmaExpr : FunctorExpr AdditiveSemigroups AdditiveMagmas :=
  .atomic FunctorId.additiveSemigroupsMagma
def AdditiveMagmasForgetExpr : FunctorExpr AdditiveMagmas Foundation.Sets :=
  .atomic FunctorId.additiveMagmasForget

/-- The multiplicative monoid of a ring. -/
def ringsMultiplicative : Algebra.Rings.{u} ⟶ Algebra.Monoids.{u} :=
  (forget₂ RingCat SemiRingCat ⋙ forget₂ SemiRingCat MonCat).toCatHom
/-- The additive group of a ring. -/
def ringsAdditive : Algebra.Rings.{u} ⟶ Algebra.AdditiveGroups.{u} :=
  (forget₂ RingCat AddCommGrpCat ⋙ forget₂ AddCommGrpCat AddGrpCat).toCatHom
/-- An additive group read multiplicatively. -/
def additiveGroupsToGroups : Algebra.AdditiveGroups.{u} ⟶ Algebra.Groups.{u} :=
  AddGrpCat.toGrp.toCatHom
def groupsMonoid : Algebra.Groups.{u} ⟶ Algebra.Monoids.{u} := (forget₂ GrpCat MonCat).toCatHom
def monoidsSemigroup : Algebra.Monoids.{u} ⟶ Algebra.Semigroups.{u} :=
  (forget₂ MonCat Semigrp).toCatHom

/-- The additive semigroup of an additive monoid. -/
def additiveMonoidsSemigroup : Algebra.AdditiveMonoids.{u} ⟶ Algebra.AdditiveSemigroups.{u} :=
  (forget₂ AddMonCat AddSemigrp).toCatHom

/-- The additive magma of an additive semigroup. -/
def additiveSemigroupsMagma : Algebra.AdditiveSemigroups.{u} ⟶ Algebra.AdditiveMagmas.{u} :=
  (forget₂ AddSemigrp AddMagmaCat).toCatHom

/-- The carrier of an additive magma. -/
def additiveMagmasForget : Algebra.AdditiveMagmas.{u} ⟶ Foundation.Mathlib.Sets.{u} :=
  (forget AddMagmaCat).toCatHom

noncomputable def additiveMonoidsSemigroupRealization :
    FunctorRealization AdditiveMonoidsSemigroupExpr Algebra.AdditiveMonoids.{u}
      Algebra.AdditiveSemigroups.{u} additiveMonoidsSemigroup.toFunctor :=
  { sourceRealization := additiveMonoidsRealization
    targetRealization := additiveSemigroupsRealization }
noncomputable def additiveSemigroupsMagmaRealization :
    FunctorRealization AdditiveSemigroupsMagmaExpr Algebra.AdditiveSemigroups.{u}
      Algebra.AdditiveMagmas.{u} additiveSemigroupsMagma.toFunctor :=
  { sourceRealization := additiveSemigroupsRealization
    targetRealization := additiveMagmasRealization }
noncomputable def additiveMagmasForgetRealization :
    FunctorRealization AdditiveMagmasForgetExpr Algebra.AdditiveMagmas.{u}
      Foundation.Mathlib.Sets.{u} additiveMagmasForget.toFunctor :=
  { sourceRealization := additiveMagmasRealization
    targetRealization := Foundation.CatalogueRegistration.setsRealization }

noncomputable def ringsMultiplicativeRealization :
    FunctorRealization RingsMultiplicativeExpr Algebra.Rings.{u} Algebra.Monoids.{u}
      ringsMultiplicative.toFunctor :=
  { sourceRealization := ringsRealization, targetRealization := monoidsRealization }
noncomputable def ringsAdditiveRealization :
    FunctorRealization RingsAdditiveExpr Algebra.Rings.{u} Algebra.AdditiveGroups.{u}
      ringsAdditive.toFunctor :=
  { sourceRealization := ringsRealization, targetRealization := additiveGroupsRealization }
noncomputable def additiveGroupsToGroupsRealization :
    FunctorRealization AdditiveGroupsToGroupsExpr Algebra.AdditiveGroups.{u} Algebra.Groups.{u}
      additiveGroupsToGroups.toFunctor :=
  { sourceRealization := additiveGroupsRealization, targetRealization := groupsRealization }
noncomputable def groupsMonoidRealization :
    FunctorRealization GroupsMonoidExpr Algebra.Groups.{u} Algebra.Monoids.{u}
      groupsMonoid.toFunctor :=
  { sourceRealization := groupsRealization, targetRealization := monoidsRealization }
noncomputable def monoidsSemigroupRealization :
    FunctorRealization MonoidsSemigroupExpr Algebra.Monoids.{u} Algebra.Semigroups.{u}
      monoidsSemigroup.toFunctor :=
  { sourceRealization := monoidsRealization, targetRealization := semigroupsRealization }

end Algebra.Ports

normalized_registry .functor
  { id := FunctorId.ringsMultiplicative, source := Rings, target := Monoids
    declaration := `CasCatalogue.Algebra.Ports.ringsMultiplicative
    realization := `CasCatalogue.Algebra.Ports.ringsMultiplicativeRealization
    expression := Algebra.Ports.RingsMultiplicativeExpr
    structural := true }
normalized_registry .functor
  { id := FunctorId.ringsAdditive, source := Rings, target := AdditiveGroups
    declaration := `CasCatalogue.Algebra.Ports.ringsAdditive
    realization := `CasCatalogue.Algebra.Ports.ringsAdditiveRealization
    expression := Algebra.Ports.RingsAdditiveExpr
    structural := true }
normalized_registry .functor
  { id := FunctorId.additiveGroupsToGroups, source := AdditiveGroups, target := Groups
    declaration := `CasCatalogue.Algebra.Ports.additiveGroupsToGroups
    realization := `CasCatalogue.Algebra.Ports.additiveGroupsToGroupsRealization
    expression := Algebra.Ports.AdditiveGroupsToGroupsExpr
    structural := false }
normalized_registry .functor
  { id := FunctorId.groupsMonoid, source := Groups, target := Monoids
    declaration := `CasCatalogue.Algebra.Ports.groupsMonoid
    realization := `CasCatalogue.Algebra.Ports.groupsMonoidRealization
    expression := Algebra.Ports.GroupsMonoidExpr
    structural := true }
normalized_registry .functor
  { id := FunctorId.monoidsSemigroup, source := Monoids, target := Semigroups
    declaration := `CasCatalogue.Algebra.Ports.monoidsSemigroup
    realization := `CasCatalogue.Algebra.Ports.monoidsSemigroupRealization
    expression := Algebra.Ports.MonoidsSemigroupExpr
    structural := true }

normalized_registry .functor
  { id := FunctorId.additiveMonoidsSemigroup
    source := AdditiveMonoids, target := AdditiveSemigroups
    declaration := `CasCatalogue.Algebra.Ports.additiveMonoidsSemigroup
    realization := `CasCatalogue.Algebra.Ports.additiveMonoidsSemigroupRealization
    expression := Algebra.Ports.AdditiveMonoidsSemigroupExpr
    structural := true }
normalized_registry .functor
  { id := FunctorId.additiveSemigroupsMagma, source := AdditiveSemigroups, target := AdditiveMagmas
    declaration := `CasCatalogue.Algebra.Ports.additiveSemigroupsMagma
    realization := `CasCatalogue.Algebra.Ports.additiveSemigroupsMagmaRealization
    expression := Algebra.Ports.AdditiveSemigroupsMagmaExpr
    structural := true }
normalized_registry .functor
  { id := FunctorId.additiveMagmasForget, source := AdditiveMagmas, target := Foundation.Sets
    declaration := `CasCatalogue.Algebra.Ports.additiveMagmasForget
    realization := `CasCatalogue.Algebra.Ports.additiveMagmasForgetRealization
    expression := Algebra.Ports.AdditiveMagmasForgetExpr
    structural := true }

end CasCatalogue
