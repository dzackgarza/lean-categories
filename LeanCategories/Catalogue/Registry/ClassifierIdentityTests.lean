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
    ClassifierRealization Foundation.Sets ⟨"clf.sets_infinite"⟩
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

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def additiveDuplicateRealization :
    ClassifierRealization Algebra.Catalogue.Magmas.Magmas
      ⟨"clf.regression.clf.magmas.additive.as_classifier"⟩
      LeanCategories.Algebra.Magmas LeanCategories.Algebra.additive :=
  { hostRealization := Algebra.CatalogueRegistration.magmasRealization, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def associativeDuplicateRealization :
    ClassifierRealization Algebra.Catalogue.Magmas.Magmas
      ⟨"clf.regression.clf.magmas.associative.as_classifier"⟩
      LeanCategories.Algebra.Magmas LeanCategories.Algebra.associative :=
  { hostRealization := Algebra.CatalogueRegistration.magmasRealization, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def commutativeDuplicateRealization :
    ClassifierRealization Algebra.Catalogue.Magmas.Magmas
      ⟨"clf.regression.clf.magmas.commutative.as_classifier"⟩
      LeanCategories.Algebra.Magmas LeanCategories.Algebra.commutative :=
  { hostRealization := Algebra.CatalogueRegistration.magmasRealization, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def domainDuplicateRealization :
    ClassifierRealization domainHost
      ⟨"clf.regression.clf.rings.domain.as_classifier"⟩
      LeanCategories.Algebra.CommutativeRings domainOnCommutativeRings :=
  { hostRealization := {}, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def finiteDuplicateRealization :
    ClassifierRealization Foundation.Sets
      ⟨"clf.regression.clf.sets.finite.as_classifier"⟩
      LeanCategories.Foundation.Mathlib.Sets LeanCategories.Foundation.Mathlib.finite :=
  { hostRealization := Foundation.CatalogueRegistration.setsRealization, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def finitelyGeneratedLambdaBracketDuplicateRealization :
    ClassifierRealization lambdaBracketHost
      ⟨"clf.regression.clf.finitelygenerated_lambdabracket.as_classifier"⟩
      (LambdaBracketAlgebras.{u, v} R) (finitelyGeneratedLambdaBracket R) :=
  { hostRealization := lambdaBracketHostRealization R, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def finitelyGeneratedMagmaDuplicateRealization :
    ClassifierRealization magmaGenerationHost
      ⟨"clf.regression.clf.magmas.finitelygenerated.as_classifier"⟩
      LeanCategories.Algebra.Magmas finitelyGeneratedMagma :=
  { hostRealization := {}, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def finiteRankDuplicateRealization :
    ClassifierRealization Modules.Modules
      ⟨"clf.regression.clf.modules_finiterank.as_classifier"⟩
      (Modules.Mathlib.ModulesOf R) (Modules.Mathlib.finiteRank R) :=
  { hostRealization := Modules.CatalogueRegistration.modulesRealization R, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def gradedDuplicateRealization :
    ClassifierRealization Foundation.Sets
      ⟨"clf.regression.clf.sets.graded.as_classifier"⟩
      LeanCategories.Foundation.Mathlib.Sets LeanCategories.Foundation.Mathlib.graded :=
  { hostRealization := Foundation.CatalogueRegistration.setsRealization, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def infiniteDuplicateRealization :
    ClassifierRealization Foundation.Sets
      ⟨"clf.regression.clf.sets_infinite.as_classifier"⟩
      LeanCategories.Foundation.Mathlib.Sets infinite :=
  { hostRealization := {}, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def inverseDuplicateRealization :
    ClassifierRealization (.classifierTotal ClassifierId.magmasUnital)
      ⟨"clf.regression.clf.magmas.inverse.as_classifier"⟩
      LeanCategories.Algebra.UnitalMagmas LeanCategories.Algebra.inverse :=
  { hostRealization := {}, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def relativeDimensionOneDuplicateRealization :
    ClassifierRealization Algebra.Schemes.SchemesOverRingExpr
      ⟨"clf.regression.clf.schemes_s.relativedimension.as_classifier"⟩
      (Algebra.Schemes.schemesOverRingCategory S) (relativeDimensionOneOverRing S) :=
  { hostRealization := Algebra.Schemes.schemesOverRingRealization S, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def unitalDuplicateRealization :
    ClassifierRealization Algebra.Catalogue.Magmas.Magmas
      ⟨"clf.regression.clf.magmas.unital.as_classifier"⟩
      LeanCategories.Algebra.Magmas LeanCategories.Algebra.unital :=
  { hostRealization := Algebra.CatalogueRegistration.magmasRealization, totalRealization := {} }

/-- Realization of a duplicate classifier row with the fresh duplicate identifier. -/
noncomputable def withBasisDuplicateRealization :
    ClassifierRealization Modules.Modules
      ⟨"clf.regression.clf.modules_free.as_classifier"⟩
      (Modules.Mathlib.ModulesOf R) (Modules.Mathlib.free R) :=
  { hostRealization := Modules.CatalogueRegistration.modulesRealization R, totalRealization := {} }


/-- Fail if a fresh spelling can be registered as a new semantic classifier. The ID is new, so
rejection is forced by the structural `(declaration, host)` identity, not by the ordinary ID check.
Each duplicate also has a realization with its fresh ID, so realization-ID validation cannot mask
that check.
-/
meta def requireRejectedDuplicate (entry : ClassifierEntry) : MetaM Unit := do
  let state ← semanticState
  if state.classifiers.any (·.id == entry.id) then
    throwError "the duplicate fixture ID {entry.id.raw} is already registered"
  unless state.hasClassifierAndHost entry do
    throwError "the duplicate fixture {entry.id.raw} has no canonical classifier/host collision"
  let rejected ← withoutModifyingState do
    try
      let _ ← addSemanticEntryChecked (.classifier entry)
      pure false
    catch error =>
      let message ← error.toMessageData.toString
      let expected :=
        "duplicate normalized registry classifier/host identity: " ++ entry.id.raw
      unless message == expected do
        throwError
          "registration rejected {entry.id.raw} for an unrelated reason: {message}"
      pure true
  unless rejected do
    throwError "the public registration path accepted a duplicate classifier/host identity"

/-- Register one historical collection of old spellings as aliases, verify that none creates a
second classifier, and reject that identity as a fresh classifier spelling. -/
meta def runHistoricalCollision (operation canonicalId : String) (aliases : Array String)
    (realization : Name) :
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
    { id := ⟨"clf.regression." ++ canonicalId ++ ".as_classifier"⟩,
      declaration := canonical.declaration, host := canonical.host
      realization := realization }

/-- The complete fourteen-collision corpus from issue comment 5126947443. Canonical identifiers are
retained where current mathematics already has them; every historical ID is then either that row or
an alias. `withbasis` uses the existing free-module classifier, the actual `Module.Free` owner. -/
meta def historicalCollisions : Array (String × String × Array String × Name) := #[
  ("additive", "clf.magmas.additive", #["clf.additive"], ``additiveDuplicateRealization),
  ("associative", "clf.magmas.associative",
    #["clf.ax_associative", "clf.associative"], ``associativeDuplicateRealization),
  ("commutative", "clf.magmas.commutative",
    #["clf.ax_commutative", "clf.commutative"], ``commutativeDuplicateRealization),
  ("domain", "clf.rings.domain", #["clf.ax_domain"], ``domainDuplicateRealization),
  ("finite", "clf.sets.finite", #["clf.finite"], ``finiteDuplicateRealization),
  ("lambda-bracket finite generation", "clf.finitelygenerated_lambdabracket",
    #["clf.lambdabracketalgebras_r.finitelygenerated"],
    ``finitelyGeneratedLambdaBracketDuplicateRealization),
  ("magma finite generation", "clf.magmas.finitelygenerated",
    #["clf.ax_finitelygenerated"], ``finitelyGeneratedMagmaDuplicateRealization),
  ("finite rank", "clf.modules_finiterank", #["clf.finiterank"], ``finiteRankDuplicateRealization),
  ("graded", "clf.sets.graded", #["clf.graded"], ``gradedDuplicateRealization),
  ("infinite", "clf.sets_infinite", #["clf.infinite"], ``infiniteDuplicateRealization),
  ("inverse", "clf.magmas.inverse", #["clf.ax_inverse"], ``inverseDuplicateRealization),
  ("relative dimension one", "clf.schemes_s.relativedimension",
    #["clf.schemes.relative_dimension_1"], ``relativeDimensionOneDuplicateRealization),
  ("unital", "clf.magmas.unital",
    #["clf.ax_unital", "clf.unital"], ``unitalDuplicateRealization),
  ("with basis", "clf.modules_free",
    #["clf.modules.with_basis", "clf.withbasis"], ``withBasisDuplicateRealization),]

-- Each canonical row is already registered exactly once; every older spelling becomes an alias,
-- and a fresh second spelling of every semantic identity is refused by the real public path.
run_meta
  unless historicalCollisions.size = 14 do
    throwError "the fourteen historical collisions were not all retained"
  for (operation, canonicalId, aliases, realization) in historicalCollisions do
    runHistoricalCollision operation canonicalId aliases realization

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

/-- The bottom of the three-chain doubled at `Icc 0 1`. -/
def chainThreeZeroZero : DayDoubling (Set.Icc (0 : Fin 3) 1) :=
  ⟨(0, false), ⟨0, by decide, by decide⟩⟩

/-- The two lower middle points in Day's doubling of the three-chain at `Icc 0 1`. -/
def chainThreeZeroOne : DayDoubling (Set.Icc (0 : Fin 3) 1) :=
  ⟨(0, true), Or.inr (by decide)⟩

/-- The other middle point in Day's doubling of the three-chain at `Icc 0 1`. -/
def chainThreeOneZero : DayDoubling (Set.Icc (0 : Fin 3) 1) :=
  ⟨(1, false), ⟨1, by decide, by decide⟩⟩

/-- The common join of the two lower middle points in the pentagon. -/
def chainThreeOneOne : DayDoubling (Set.Icc (0 : Fin 3) 1) :=
  ⟨(1, true), Or.inr (by decide)⟩

/-- The point above the original interval in the pentagon. -/
def chainThreeTwoOne : DayDoubling (Set.Icc (0 : Fin 3) 1) :=
  ⟨(2, true), Or.inl (by
    rintro ⟨x, hx, h2x⟩
    exact (by decide : ¬ (2 : Fin 3) ≤ 1) (h2x.trans hx.2))⟩

/-- The three-chain doubled at `Icc 0 1` has exactly these five coordinates. -/
theorem chainThree_dayDoubling_carrier (x : DayDoubling (Set.Icc (0 : Fin 3) 1)) :
    x = chainThreeZeroZero ∨ x = chainThreeZeroOne ∨ x = chainThreeOneZero ∨
      x = chainThreeOneOne ∨ x = chainThreeTwoOne := by
  rcases x with ⟨⟨a, tag⟩, ha⟩
  fin_cases a <;> cases tag <;>
    simp_all [DayDoubling, chainThreeZeroZero, chainThreeZeroOne, chainThreeOneZero,
      chainThreeOneOne, chainThreeTwoOne]
  change ∃ y ∈ Set.Icc (0 : Fin 3) 1, (2 : Fin 3) ≤ y at ha
  obtain ⟨y, hy, h2y⟩ := ha
  exfalso
  exact (by decide : ¬ (2 : Fin 3) ≤ 1) (h2y.trans hy.2)

/-- Mühle, arXiv:1708.02104v5, §2.2: these two elements are incomparable in Day's
product-order doubling. Their comparability is the defect of restricted lexicographic doubling. -/
theorem chainThree_dayDoubling_incomparable :
    ¬ chainThreeZeroOne ≤ chainThreeOneZero ∧
      ¬ chainThreeOneZero ≤ chainThreeZeroOne := by
  decide

/-- The remaining shape constraints identify the five points as the pentagon, not a chain. -/
theorem chainThree_dayDoubling_pentagon :
    chainThreeZeroZero ≤ chainThreeZeroOne ∧
      chainThreeZeroZero ≤ chainThreeOneZero ∧
      chainThreeZeroOne ≤ chainThreeOneOne ∧
      chainThreeOneZero ≤ chainThreeOneOne ∧
      chainThreeOneOne ≤ chainThreeTwoOne ∧
      chainThreeZeroOne ⊔ chainThreeOneZero = chainThreeOneOne ∧
      chainThreeZeroOne ⊓ chainThreeOneZero = chainThreeZeroZero := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, rfl, ?_⟩
  have lower_iff (z : DayDoubling (Set.Icc (0 : Fin 3) 1)) :
      z ≤ chainThreeZeroOne ∧ z ≤ chainThreeOneZero ↔ z ≤ chainThreeZeroZero := by
    constructor
    · intro h
      rcases chainThree_dayDoubling_carrier z with hz | hz | hz | hz | hz <;>
        subst z <;> revert h <;> decide
    · intro h
      exact ⟨h.trans (by decide), h.trans (by decide)⟩
  apply le_antisymm
  · exact (lower_iff _).1 ⟨inf_le_left, inf_le_right⟩
  · exact le_inf (by decide) (by decide)

end CasCatalogue.ClassifierIdentityTests
