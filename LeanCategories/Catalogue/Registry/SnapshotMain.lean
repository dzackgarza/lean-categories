/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Lean

/-!
# `cas-catalogue-snapshot`

Loads the environment of `LeanCategories.All` when it runs and prints
`CasCatalogue.RegistrySnapshot.snapshotLines`. The root imports only `Lean`, so that the
executable does not compile the modules of the library; the line `needs` of the executable
builds their oleans before it runs.
-/

open Lean

/-- Print the registry snapshot of `LeanCategories.All`. -/
public unsafe def main (args : List String) : IO UInt32 := do
  unless args.isEmpty do
    IO.eprintln "usage: cas-catalogue-snapshot"
    return 2
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let env ← importModules #[{ module := `LeanCategories.All }] {} (loadExts := true)
  let lines ← IO.ofExcept <| env.evalConst (CoreM (Array String)) {}
    `CasCatalogue.RegistrySnapshot.snapshotLines
  let (out, _) ← lines.toIO
    { fileName := "", fileMap := default, maxHeartbeats := 0 } { env }
  for line in out do IO.println line
  return 0
