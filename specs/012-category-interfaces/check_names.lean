import Lean

/-!
Looks up declaration names in the built modules of a project.

`lake env lean --run check_names.lean MODULES NAMES OUT`

`MODULES` and `NAMES` are files with one name per line. `OUT` receives one line per name, with the
fields separated by tabs: the name; the state `found`, `alias` or `missing`; the full name (for a
missing name up to six names with the same last components); the kind; the module; the deprecation
(`since`, replacement and text, or empty); the signature on one line.
`check_names.py` in this directory writes the input files and reads the result.
-/

open Lean Meta

def kindOf (env : Environment) (n : Name) (c : ConstantInfo) : String :=
  if isClass env n then "class" else if isStructure env n then "structure" else
  match c with
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "constructor"
  | .recInfo _ => "recursor"
  | .thmInfo _ => "theorem"
  | .axiomInfo _ => "axiom"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quotient"
  | .defnInfo d =>
    if isInstanceCore env n then "instance" else if d.hints.isAbbrev then "abbrev" else "def"

def oneLine (s : String) : String :=
  " ".intercalate ((s.splitToList Char.isWhitespace).filter (· ≠ ""))

def deprecation (env : Environment) (n : Name) : String :=
  match Linter.deprecatedAttr.getParam? env n with
  | none => ""
  | some e =>
    let new := (e.newName?.map toString).getD "no replacement"
    oneLine s!"{e.since?.getD "?"}: {new} {e.text?.getD ""}"

/-- The names whose last components are the components of `n`. -/
def candidates (index : Std.HashMap Name (Array Name)) (n : Name) : Array Name :=
  let found := index.getD (.mkSimple n.getString!) #[]
  let ending := found.filter fun m => n.components.isSuffixOf m.components
  (if ending.isEmpty then found else ending).qsort fun a b => (toString a).length < (toString b).length

unsafe def main (args : List String) : IO UInt32 := do
  let [modules, names, out] := args | do
    IO.eprintln "usage: check_names.lean MODULES NAMES OUT"; return 2
  let lines (f : String) : IO (Array String) := do
    return ((← IO.FS.lines f).map (·.trimAscii.toString)).filter (· ≠ "")
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let imports := (← lines modules).map fun m => ({ module := m.toName } : Import)
  let env ← importModules imports {} (trustLevel := 1024) (loadExts := true)
  let mut index : Std.HashMap Name (Array Name) := {}
  for data in env.header.moduleData do
    for n in data.constNames do
      unless n.isInternalDetail || !n.isStr do
        index := index.alter (.mkSimple n.getString!) fun a => some ((a.getD #[]).push n)
  let h ← IO.FS.Handle.mk out .write
  let options : Options := (({} : Options).set `format.width 100000).set `pp.proofs true
  for line in ← lines names do
    let n := line.toName
    let (state, full) :=
      if env.contains n then ("found", n) else
      match getAliases env n (skipProtected := false) with
      | m :: _ => ("alias", m)
      | [] => ("missing", n)
    let fields ← match env.find? full with
      | none =>
        let near := (candidates index n).toList.eraseDups.take 6
        pure ["missing", " ".intercalate (near.map toString), "", "", "", ""]
      | some c =>
        let module := match env.getModuleIdxFor? full with
          | some i => toString env.header.moduleNames[i.toNat]!
          | none => ""
        let (signature, _) ← (PrettyPrinter.ppSignature full).toIO
          { fileName := "", fileMap := default, options, maxHeartbeats := 0 } { env }
        pure [state, toString full, kindOf env full c, module, deprecation env full,
          oneLine signature.fmt.pretty]
    h.putStrLn ("\t".intercalate (line :: fields))
  return 0
