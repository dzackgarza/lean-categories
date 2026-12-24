/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.All
public import Lean.Util.CollectAxioms

@[expose] public section

/-!
# Kernel-axiom audit

Checks every exported `LeanCategories` and `CasCatalogue` (the catalogue) declaration against the standard Lean axiom budget.
This is a kernel-assumption audit only; it does not establish that a Lean statement has
the intended mathematical meaning.
-/

open Lean Elab Command

namespace LeanCategories.Tools.AxiomAudit

/-- The standard Lean axioms permitted by the authoritative release policy. -/
def permitted : Array Name := #[
  ``propext, ``Classical.choice, ``Quot.sound]

/-- Reject exported LeanCategories declarations, and those of the CAS catalogue (namespace
`CasCatalogue`, modules `LeanCategories.Catalogue.*`), that use nonstandard assumptions. -/
def audit : CommandElabM Unit := do
  let env ← getEnv
  let names := env.constants.toList.map Prod.fst |>.filter fun name =>
    (`LeanCategories).isPrefixOf name || (`CasCatalogue).isPrefixOf name
  -- The bodies of imported declarations are not in `env` under the module system. This request
  -- imports the same modules with their private data and collects the axioms of all names at once.
  let assumptionsOf ← CollectAxioms.handleRequest
    { imports := env.header.imports, searchPath := (← searchPathRef.get).toArray
      consts := names.toArray } {}
  let mut violations : Array (Name × Array Name) := #[]
  for name in names, assumptions in assumptionsOf do
    let unexpected := assumptions.filter fun assumption => !permitted.contains assumption
    if !unexpected.isEmpty then
      violations := violations.push (name, unexpected.qsort Name.lt)
  if !violations.isEmpty then
    throwError m!"nonstandard axiom dependencies: {violations.toList}"

run_cmd audit

/-- The audit is performed during elaboration; this executable exists for Lake and `just`. -/
def main : IO UInt32 := pure 0

end LeanCategories.Tools.AxiomAudit
