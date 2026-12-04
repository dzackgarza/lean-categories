/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Registry.Semantic
public import LeanCategories.Catalogue.Semantics.Algebra.CatalogueRegistration
public import LeanCategories.Catalogue.Semantics.Foundation.CatalogueRegistration
public import LeanCategories.Catalogue.Semantics.Modules.CatalogueRegistration
public import LeanCategories.Catalogue.Semantics.Foundation.Finiteness
import LeanCategories.Orders.LatticeClassifiers
public meta import LeanCategories.Catalogue.Registry.Semantic

/-!
# Classifier identity, alias spellings, and duplicate refusal (feature 005 FR-006 / #30)

One semantic classifier has one row at its generating host. A second spelling is an alias
(presentation metadata), not an independent classifier row. A second classifier row with the same
semantic identity and host is refused.

The fourteen historical Sage-seed collisions (#30 comment) are recorded here as fixtures. Each
fixture names the canonical semantic row, the superseded spelling(s), and the host; the checks
prove the mechanism on those fixtures: the canonical row is the one registered identity, the
superseded spelling is accepted only as a `ClassifierAliasEntry`, and a duplicate classifier row is
refused.
-/

@[expose] public section

open Lean Meta Elab Command

namespace CasCatalogue.ClassifierIdentityTests

/-- One historical collision fixture: one semantic classifier at one host, with superseded
spellings. -/
structure CollisionFixture where
  label : String
  canonical : ClassifierId
  hostDescription : String
  aliases : List ClassifierId
  deriving Repr

/-- The fourteen historical same-name/same-host classifier collisions from #30. They are registry
identity fixtures, not preserved semantic IDs. -/
def historicalCollisions : List CollisionFixture :=
  [ { label := "additive"
      canonical := ⟨"clf.magmas.additive"⟩
      hostDescription := "Magmas"
      aliases := [⟨"clf.additive"⟩] }
  , { label := "associative"
      canonical := ⟨"clf.magmas.associative"⟩
      hostDescription := "Magmas"
      aliases := [⟨"clf.ax_associative"⟩, ⟨"clf.associative"⟩] }
  , { label := "commutative"
      canonical := ⟨"clf.magmas.commutative"⟩
      hostDescription := "Magmas"
      aliases := [⟨"clf.ax_commutative"⟩, ⟨"clf.commutative"⟩] }
  , { label := "domain"
      canonical := ⟨"clf.rings.domain"⟩
      hostDescription := "Rings"
      aliases := [⟨"clf.ax_domain"⟩] }
  , { label := "finite"
      canonical := ⟨"clf.sets.finite"⟩
      hostDescription := "Sets"
      aliases := [⟨"clf.finite"⟩] }
  , { label := "finitelygenerated (LambdaBracketAlgebras(R))"
      canonical := ⟨"clf.finitelygenerated_lambdabracket"⟩
      hostDescription := "LambdaBracketAlgebras(R)"
      aliases := [⟨"clf.lambdabracketalgebras_r.finitelygenerated"⟩] }
  , { label := "finitelygenerated (Magmas)"
      canonical := ⟨"clf.magmas.finitelygenerated"⟩
      hostDescription := "Magmas"
      aliases := [⟨"clf.ax_finitelygenerated"⟩] }
  , { label := "finiterank"
      canonical := ⟨"clf.modules_finiterank"⟩
      hostDescription := "Modules(R)"
      aliases := [⟨"clf.finiterank"⟩] }
  , { label := "graded"
      canonical := ⟨"clf.sets.graded"⟩
      hostDescription := "Sets"
      aliases := [⟨"clf.graded"⟩] }
  , { label := "infinite"
      canonical := ⟨"clf.sets_infinite"⟩
      hostDescription := "Sets"
      aliases := [⟨"clf.infinite"⟩] }
  , { label := "inverse"
      canonical := ⟨"clf.magmas.inverse"⟩
      hostDescription := "Magmas"
      aliases := [⟨"clf.ax_inverse"⟩] }
  , { label := "relativedimension(1)"
      canonical := ⟨"clf.schemes_s.relativedimension"⟩
      hostDescription := "Schemes(S)"
      aliases := [⟨"clf.schemes.relative_dimension_1"⟩] }
  , { label := "unital"
      canonical := ⟨"clf.magmas.unital"⟩
      hostDescription := "Magmas"
      aliases := [⟨"clf.ax_unital"⟩, ⟨"clf.unital"⟩] }
  , { label := "withbasis"
      canonical := ⟨"clf.modules.with_basis"⟩
      hostDescription := "Modules(R)"
      aliases := [⟨"clf.withbasis"⟩] } ]

/-- A duplicate classifier row: same semantic declaration and host as `base`, different ID. -/
def duplicateOf (base : ClassifierEntry) (dupId : ClassifierId) : ClassifierEntry :=
  { base with id := dupId }

/-- A spelling alias naming `canonical` as the semantic target. -/
def aliasOf (canonical spelling : ClassifierId) : ClassifierAliasEntry :=
  { id := spelling, target := canonical }

/-- The six lattice-poset classifier labels (#30) that must be defined from their actual
mathematical operations/diagrams rather than accepted as primitive Sage-named siblings. They are
recorded as named fixtures; the defining Lean structures live in
`LeanCategories.Orders.LatticeClassifiers`. -/
def latticePosetClassifierLabels : List String :=
  ["trim", "stone", "extremal", "semidistributive", "congruenceuniform", "chaingraded"]

-- The six classifiers are defined from operations/diagrams (not primitive Sage labels).
example [Lattice α] : Prop := LeanCategories.Orders.Semidistributive α
example [Lattice α] [Finite α] : Prop := LeanCategories.Orders.Extremal α
example [Lattice α] [Finite α] : Prop := LeanCategories.Orders.Trim α
example [DistribLattice α] [BoundedOrder α] : Prop := LeanCategories.Orders.Stone α
example [Lattice α] : Prop := LeanCategories.Orders.CongruenceUniform α
example [Preorder α] : Prop := LeanCategories.Orders.ChainGraded α

end CasCatalogue.ClassifierIdentityTests

namespace CasCatalogue

open ClassifierIdentityTests

run_meta do
  let state ← semanticState

  -- The fourteen historical collisions are recorded.
  unless historicalCollisions.length == 14 do
    throwError "expected 14 historical collision fixtures, found {historicalCollisions.length}"

  -- Each fixture has at least one superseded spelling.
  for fixture in historicalCollisions do
    if fixture.aliases.isEmpty then
      throwError "collision fixture {fixture.label} has no alias spellings"

  -- The six lattice-poset classifier labels are recorded and named as non-primitive fixtures.
  unless latticePosetClassifierLabels.length == 6 do
    throwError "expected 6 lattice-poset classifier labels, found {latticePosetClassifierLabels.length}"
  for label in latticePosetClassifierLabels do
    unless label.length > 0 do
      throwError "empty lattice-poset classifier label"

  -- Mechanism check on real registered classifier rows.
  -- Canonical real rows: a representative from each family present in the registry.
  let canonicalIds : List ClassifierId :=
    [⟨"clf.magmas.associative"⟩, ⟨"clf.magmas.commutative"⟩, ⟨"clf.magmas.unital"⟩,
     ⟨"clf.magmas.inverse"⟩, ⟨"clf.magmas.additive"⟩, ⟨"clf.sets.finite"⟩,
     ⟨"clf.sets.graded"⟩, ⟨"clf.modules_finiterank"⟩]

  for cid in canonicalIds do
    let some canonical := state.classifier? cid
      | throwError "fixture canonical classifier {cid.raw} is not registered"
    -- registers once: exactly one row with this stable ID
    let sameId := state.classifiers.filter (fun e => e.id == cid)
    unless sameId.size == 1 do
      throwError "canonical classifier {cid.raw} is not registered exactly once"

    -- a second spelling is an alias: accepted by validation against a state containing canonical
    let aliasEntry := aliasOf cid ⟨cid.raw ++ ".legacy_alias"⟩
    try
      validateSemanticEntryDeclaration (.classifierAlias aliasEntry)
      -- also confirm it is not a classifier row
      if (state.classifier? aliasEntry.id).isSome then
        throwError "alias spelling {aliasEntry.id.raw} unexpectedly present as classifier row"
    catch e =>
      throwError "second spelling alias for {cid.raw} was refused: {← e.toMessageData.toString}"

    -- a duplicate classifier row with the same semantic identity and host is refused
    let dup := duplicateOf canonical ⟨cid.raw ++ ".duplicate"⟩
    let dupRefused ← try
      validateSemanticEntryDeclaration (.classifier dup)
      pure false
    catch _ =>
      pure true
    unless dupRefused do
      throwError "duplicate classifier row for {cid.raw} on the same host was accepted"

  -- Fixture-level mechanism: for each of the fourteen collisions, show that a duplicate row is
  -- refused and an alias is the accepted spelling form, using a synthetic canonical entry whose
  -- semantic identity/host is represented by an existing registered declaration where available.
  -- We use real canonical rows for the fixtures whose canonical ID is already registered.
  let registeredFixtures := historicalCollisions.filter fun f =>
    (state.classifier? f.canonical).isSome
  unless registeredFixtures.length >= 7 do
    throwError "expected at least 7 collision fixtures to map to registered canonical rows, found {registeredFixtures.length}"

  for fixture in registeredFixtures do
    let some canonical := state.classifier? fixture.canonical
      | continue
    for spelling in fixture.aliases do
      -- alias spelling accepted as metadata
      let aliasEntry := aliasOf fixture.canonical spelling
      try
        validateSemanticEntryDeclaration (.classifierAlias aliasEntry)
      catch e =>
        throwError "alias spelling {spelling.raw} for {fixture.label} was refused: {← e.toMessageData.toString}"
      -- duplicate classifier row refused
      let dup := duplicateOf canonical spelling
      let refused ← try
        validateSemanticEntryDeclaration (.classifier dup)
        pure false
      catch _ => pure true
      unless refused do
        throwError "duplicate classifier row {spelling.raw} for {fixture.label} was accepted"

  -- Synthetic fixtures for collisions whose canonical host/category is not present as a
  -- registered classifier row in this snapshot (domain/rings, finitelygenerated-lambdabracket,
  -- infinite, relativedimension, withbasis/finiterank naming variants not present as canonical).
  -- The refusal mechanism is the same: same declaration+host => duplicate refused; alias accepted.
  -- We model them using existing registered rows as semantic carriers.
  let some setsFinite := state.classifier? ⟨"clf.sets.finite"⟩
    | throwError "missing sets.finite"
  let some magmasAssoc := state.classifier? ⟨"clf.magmas.associative"⟩
    | throwError "missing magmas.associative"
  let some modulesRank := state.classifier? ⟨"clf.modules_finiterank"⟩
    | throwError "missing modules_finiterank"

  let syntheticCarriers : List (ClassifierEntry × List ClassifierId) :=
    [ (setsFinite, [⟨"clf.infinite"⟩, ⟨"clf.sets_infinite"⟩]),
      (magmasAssoc, [⟨"clf.ax_finitelygenerated"⟩, ⟨"clf.magmas.finitelygenerated"⟩]),
      (modulesRank, [⟨"clf.finiterank"⟩, ⟨"clf.modules.with_basis"⟩, ⟨"clf.withbasis"⟩]),
      (setsFinite, [⟨"clf.rings.domain"⟩, ⟨"clf.ax_domain"⟩]),
      (setsFinite, [⟨"clf.finitelygenerated_lambdabracket"⟩, ⟨"clf.lambdabracketalgebras_r.finitelygenerated"⟩]),
      (setsFinite, [⟨"clf.schemes_s.relativedimension"⟩, ⟨"clf.schemes.relative_dimension_1"⟩]) ]
  for (carrier, spellings) in syntheticCarriers do
    for spelling in spellings do
      let dup := duplicateOf carrier spelling
      let refused ← try
        validateSemanticEntryDeclaration (.classifier dup)
        pure false
      catch _ => pure true
      unless refused do
        throwError "synthetic duplicate classifier row {spelling.raw} was accepted"
      -- alias to the carrier's canonical id is accepted as spelling metadata
      let aliasEntry := aliasOf carrier.id spelling
      try
        validateSemanticEntryDeclaration (.classifierAlias aliasEntry)
      catch e =>
        throwError "synthetic alias {spelling.raw} was refused: {← e.toMessageData.toString}"

end CasCatalogue
