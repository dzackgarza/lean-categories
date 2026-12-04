/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public meta import LeanCategories.Catalogue.Registry.Semantic
public meta import LeanCategories.Catalogue.Semantics.Algebra.CatalogueRegistration
public meta import LeanCategories.Catalogue.Semantics.Algebra.Schemes
public meta import LeanCategories.Catalogue.Semantics.Foundation.CatalogueRegistration
public meta import LeanCategories.Catalogue.Semantics.Modules.CatalogueRegistration
public import Mathlib.Tactic

@[expose] public section

/-!
# Acceptance: exactly one semantic identity per classifier at each generating host

FR-006 (feature 005 T005). A canonical row is registered once. Its older spelling is a
`PropertyEntry` alias, not another classifier identity. All fourteen collisions migrated to #30 in
issue comment 5126947443 are exercised through the public registration path. The inverse fixture
uses the actual unital-magma host selected by T004, rather than pretending that it is still hosted
directly on arbitrary magmas.
-/

namespace CasCatalogue.ClassifierIdentityTests

open LeanCategories
open Lean Meta Elab Command
open CategoryTheory AlgebraicGeometry

open CasCatalogue.ClassifierIdentity

universe u v

/-- The canonical commutative-ring host of the domain fixture. -/
meta def domainHost : CategoryExpr := Algebra.Catalogue.Rings.CommutativeRings

/-- The canonical set host of the infinite fixture. -/
meta def infiniteHost : CategoryExpr := Foundation.Sets

/-- The canonical magma host of the finite-generation fixture. -/
meta def magmaGenerationHost : CategoryExpr := Algebra.Catalogue.Magmas.Magmas

/-- A family host for λ-bracket algebras over an actual base-ring parameter. -/
meta def lambdaBracketFamilyId : CategoryFamilyId := ⟨"family.lambda_bracket_algebras"⟩

/-- The symbolic `LambdaBracketAlgebras(R)` host. -/
meta def lambdaBracketHost : CategoryExpr :=
  .familyApp lambdaBracketFamilyId #[.variable ParameterId.r]

/-- Equality-only transport for the λ-bracket family, matching the existing discrete family
infrastructure for schemes. -/
noncomputable def lambdaBracketFamilyTransport :=
  discreteFamilyTransport.{max u (v + 1), v, u + 1} (P := CommRingCat.{u})
    (fun R => LambdaBracketAlgebras.{u, v} R)

/-- Typed realization of the λ-bracket category family. -/
noncomputable def lambdaBracketFamilyRealization :
    CategoryFamilyRealization.{max u (v + 1), v, u + 1, u + 1}
      lambdaBracketFamilyId .commRing (P := Discrete (CommRingCat.{u})) where
  transport := lambdaBracketFamilyTransport
  transportSemantics := .discrete

/-- Typed realization of one λ-bracket host fibre. -/
noncomputable def lambdaBracketHostRealization (R : CommRingCat.{u}) :
    CategoryRealization lambdaBracketHost (LambdaBracketAlgebras.{u, v} R) where
  familyFibre := some (.mk lambdaBracketFamilyRealization {
    parameter := ⟨R⟩
    parameterQuotation := .commRingR R
    category_eq := by rfl })

/-- The symbolic finite bounded-lattice host. -/
meta def finiteLatticeHost : CategoryExpr := .atom ⟨"cat.finite_bounded_lattices"⟩

/-- The symbolic finite bounded-distributive-lattice host. -/
meta def finiteDistributiveLatticeHost : CategoryExpr :=
  .atom ⟨"cat.finite_bounded_distributive_lattices"⟩

/-- Domain realization at its own historical canonical identifier. -/
noncomputable def domainFixtureRealization :
    ClassifierRealization domainHost ⟨"clf.rings.domain"⟩
      LeanCategories.Algebra.CommutativeRings domainOnCommutativeRings :=
  { hostRealization := {}, totalRealization := {} }

/-- Infinite-set realization at its own historical canonical identifier. -/
noncomputable def infiniteFixtureRealization :
    ClassifierRealization infiniteHost ⟨"clf.sets_infinite"⟩
      LeanCategories.Foundation.Mathlib.Sets infinite :=
  { hostRealization := {}, totalRealization := {} }

/-- Finite-generation realization on magmas at its canonical identifier. -/
noncomputable def finitelyGeneratedMagmaFixtureRealization :
    ClassifierRealization magmaGenerationHost ⟨"clf.magmas.finitelygenerated"⟩
      LeanCategories.Algebra.Magmas finitelyGeneratedMagma :=
  { hostRealization := {}, totalRealization := {} }

/-- Relative-dimension-one realization at its canonical identifier and actual scheme fibre. -/
noncomputable def relativeDimensionOneFixtureRealization (S : CommRingCat.{u}) :
    ClassifierRealization Algebra.Schemes.SchemesOverRingExpr
      ⟨"clf.schemes_s.relativedimension"⟩
      (Algebra.Schemes.schemesOverRingCategory S)
      (relativeDimensionOneOverRing S) :=
  { hostRealization := Algebra.Schemes.schemesOverRingRealization S
    totalRealization := {} }

/-- Finite-generation realization on λ-bracket algebras at its canonical identifier. -/
noncomputable def finitelyGeneratedLambdaBracketFixtureRealization (R : CommRingCat.{u}) :
    ClassifierRealization lambdaBracketHost ⟨"clf.finitelygenerated_lambdabracket"⟩
      (LambdaBracketAlgebras.{u, v} R) (finitelyGeneratedLambdaBracket R) :=
  { hostRealization := lambdaBracketHostRealization R, totalRealization := {} }

/-- Typed realization of the finite bounded-lattice host. -/
noncomputable def finiteLatticeHostRealization :
    CategoryRealization finiteLatticeHost FiniteBoundedLattices := {}

/-- Typed realization of the finite bounded-distributive-lattice host. -/
noncomputable def finiteDistributiveLatticeHostRealization :
    CategoryRealization finiteDistributiveLatticeHost FiniteBoundedDistributiveLattices := {}

/-- Realization of the trim classifier. -/
noncomputable def trimFixtureRealization :
    ClassifierRealization finiteLatticeHost ⟨"clf.finite_lattices.trim"⟩
      FiniteBoundedLattices trim :=
  { hostRealization := finiteLatticeHostRealization, totalRealization := {} }

/-- Realization of the Stone classifier. -/
noncomputable def stoneFixtureRealization :
    ClassifierRealization finiteDistributiveLatticeHost
      ⟨"clf.finite_distributive_lattices.stone"⟩
      FiniteBoundedDistributiveLattices stone :=
  { hostRealization := finiteDistributiveLatticeHostRealization, totalRealization := {} }

/-- Realization of the extremal classifier. -/
noncomputable def extremalFixtureRealization :
    ClassifierRealization finiteLatticeHost ⟨"clf.finite_lattices.extremal"⟩
      FiniteBoundedLattices extremal :=
  { hostRealization := finiteLatticeHostRealization, totalRealization := {} }

/-- Realization of the semidistributive classifier. -/
noncomputable def semidistributiveFixtureRealization :
    ClassifierRealization finiteLatticeHost ⟨"clf.finite_lattices.semidistributive"⟩
      FiniteBoundedLattices semidistributive :=
  { hostRealization := finiteLatticeHostRealization, totalRealization := {} }

/-- Realization of the congruence-uniform classifier. -/
noncomputable def congruenceUniformFixtureRealization :
    ClassifierRealization finiteLatticeHost ⟨"clf.finite_lattices.congruence_uniform"⟩
      FiniteBoundedLattices congruenceUniform :=
  { hostRealization := finiteLatticeHostRealization, totalRealization := {} }

/-- Realization of the chain-graded classifier. -/
noncomputable def chainGradedFixtureRealization :
    ClassifierRealization finiteLatticeHost ⟨"clf.finite_lattices.chain_graded"⟩
      FiniteBoundedLattices chainGraded :=
  { hostRealization := finiteLatticeHostRealization, totalRealization := {} }

-- The five missing historical canonical identities and their actual family hosts.
normalized_registry .classifier
  { id := ⟨"clf.rings.domain"⟩
    declaration := ``domainOnCommutativeRings, host := domainHost
    realization := ``domainFixtureRealization }
normalized_registry .classifier
  { id := ⟨"clf.sets_infinite"⟩
    declaration := ``infinite, host := infiniteHost
    realization := ``infiniteFixtureRealization }
normalized_registry .classifier
  { id := ⟨"clf.magmas.finitelygenerated"⟩
    declaration := ``finitelyGeneratedMagma, host := magmaGenerationHost
    realization := ``finitelyGeneratedMagmaFixtureRealization }
normalized_registry .categoryFamily
  { id := lambdaBracketFamilyId, schema := .commRing
    realization := ``lambdaBracketFamilyRealization
    transport := ``lambdaBracketFamilyTransport
    transportSemantics := .discrete }
normalized_registry .classifier
  { id := ⟨"clf.finitelygenerated_lambdabracket"⟩
    declaration := ``finitelyGeneratedLambdaBracket, host := lambdaBracketHost
    realization := ``finitelyGeneratedLambdaBracketFixtureRealization }
normalized_registry .classifier
  { id := ⟨"clf.schemes_s.relativedimension"⟩
    declaration := ``relativeDimensionOneOverRing, host := Algebra.Schemes.SchemesOverRingExpr
    realization := ``relativeDimensionOneFixtureRealization }

-- The two finite-lattice hosts and all six operation-defined classifiers.
normalized_registry .category
  { id := ⟨"cat.finite_bounded_lattices"⟩
    declaration := ``FiniteBoundedLattices, expression := finiteLatticeHost
    realization := ``finiteLatticeHostRealization }
normalized_registry .category
  { id := ⟨"cat.finite_bounded_distributive_lattices"⟩
    declaration := ``FiniteBoundedDistributiveLattices, expression := finiteDistributiveLatticeHost
    realization := ``finiteDistributiveLatticeHostRealization }
normalized_registry .classifier
  { id := ⟨"clf.finite_lattices.trim"⟩
    declaration := ``trim, host := finiteLatticeHost
    realization := ``trimFixtureRealization }
normalized_registry .classifier
  { id := ⟨"clf.finite_distributive_lattices.stone"⟩
    declaration := ``stone, host := finiteDistributiveLatticeHost
    realization := ``stoneFixtureRealization }
normalized_registry .classifier
  { id := ⟨"clf.finite_lattices.extremal"⟩
    declaration := ``extremal, host := finiteLatticeHost
    realization := ``extremalFixtureRealization }
normalized_registry .classifier
  { id := ⟨"clf.finite_lattices.semidistributive"⟩
    declaration := ``semidistributive, host := finiteLatticeHost
    realization := ``semidistributiveFixtureRealization }
normalized_registry .classifier
  { id := ⟨"clf.finite_lattices.congruence_uniform"⟩
    declaration := ``congruenceUniform, host := finiteLatticeHost
    realization := ``congruenceUniformFixtureRealization }
normalized_registry .classifier
  { id := ⟨"clf.finite_lattices.chain_graded"⟩
    declaration := ``chainGraded, host := finiteLatticeHost
    realization := ``chainGradedFixtureRealization }

/-- Fail if a fresh spelling can be registered as a new semantic classifier. The ID is new, so
rejection is forced by the structural `(declaration, host)` identity, not by the ordinary ID check.
-/
meta def requireRejectedDuplicate (entry : ClassifierEntry) : MetaM Unit := do
  let state ← semanticState
  if state.classifiers.any (·.id == entry.id) then
    throwError "the duplicate fixture ID {entry.id.raw} is already registered"
  let rejected ← withoutModifyingState do
    try
      let _ ← addSemanticEntryChecked (.classifier entry)
      pure false
    catch _ => pure true
  unless rejected do
    throwError "the public registration path accepted a duplicate classifier/host identity"

/-- Register one historical collection of old spellings as aliases, verify that none creates a
second classifier, and reject that identity as a fresh classifier spelling. -/
meta def runHistoricalCollision (operation canonicalId : String) (aliases : Array String) :
    MetaM Unit := do
  let state ← semanticState
  let canonicalRows := state.classifiers.filter (·.id.raw == canonicalId)
  unless canonicalRows.size == 1 do
    throwError "expected exactly one canonical classifier {canonicalId} for {operation}"
  let canonical := canonicalRows[0]!
  for oldSpelling in aliases do
    let aliasEntry : PropertyEntry :=
      { id := ⟨oldSpelling⟩, name := oldSpelling, classifier := canonical.id
        receiver := some canonical.host }
    addSemanticEntryChecked (.property aliasEntry)
    let afterAlias ← semanticState
    unless afterAlias.properties.any fun entry =>
        entry.id.raw == oldSpelling && entry.classifier == canonical.id do
      throwError "the alias {oldSpelling} was not attached to {canonicalId}"
    if afterAlias.classifiers.any (·.id.raw == oldSpelling) then
      throwError "the alias {oldSpelling} created a second classifier identity"
  requireRejectedDuplicate
    { canonical with id := ⟨"clf.regression." ++ canonicalId ++ ".as_classifier"⟩ }

/-- The complete fourteen-collision corpus from issue comment 5126947443. Canonical identifiers are
retained where current mathematics already has them; every historical ID is then either that row or
an alias. `withbasis` uses the existing free-module classifier, the actual `Module.Free` owner. -/
meta def historicalCollisions : Array (String × String × Array String) := #[
  ("additive", "clf.magmas.additive", #["clf.additive"]),
  ("associative", "clf.magmas.associative", #["clf.ax_associative", "clf.associative"]),
  ("commutative", "clf.magmas.commutative", #["clf.ax_commutative", "clf.commutative"]),
  ("domain", "clf.rings.domain", #["clf.ax_domain"]),
  ("finite", "clf.sets.finite", #["clf.finite"]),
  ("lambda-bracket finite generation", "clf.finitelygenerated_lambdabracket",
    #["clf.lambdabracketalgebras_r.finitelygenerated"]),
  ("magma finite generation", "clf.magmas.finitelygenerated", #["clf.ax_finitelygenerated"]),
  ("finite rank", "clf.modules_finiterank", #["clf.finiterank"]),
  ("graded", "clf.sets.graded", #["clf.graded"]),
  ("infinite", "clf.sets_infinite", #["clf.infinite"]),
  ("inverse", "clf.magmas.inverse", #["clf.ax_inverse"]),
  ("relative dimension one", "clf.schemes_s.relativedimension",
    #["clf.schemes.relative_dimension_1"]),
  ("unital", "clf.magmas.unital", #["clf.ax_unital", "clf.unital"]),
  ("with basis", "clf.modules_free", #["clf.modules.with_basis", "clf.withbasis"])]

-- Each canonical row is already registered exactly once; every older spelling becomes an alias,
-- and a fresh second spelling of every semantic identity is refused by the real public path.
run_meta
  unless historicalCollisions.size = 14 do
    throwError "the fourteen historical collisions were not all retained"
  for (operation, canonicalId, aliases) in historicalCollisions do
    runHistoricalCollision operation canonicalId aliases

-- Persisted/replayed state validation also refuses the structural collision rather than relying on
-- the authored-registration boundary alone.
run_meta
  let state ← semanticState
  let some canonical := state.classifiers.find? (·.id.raw == "clf.magmas.additive")
    | throwError "the additive canonical classifier is missing"
  let duplicate : ClassifierEntry :=
    { canonical with id := ⟨"clf.regression.additive.replayed"⟩ }
  match validatePersistedSemanticState
      { state with classifiers := state.classifiers.push duplicate } with
  | .error _ => pure ()
  | .ok () => throwError "replayed-state validation accepted a classifier/host collision"

end CasCatalogue.ClassifierIdentityTests
