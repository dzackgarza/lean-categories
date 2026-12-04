module

public meta import LeanCategories.All
public meta import LeanCategories.Tools.Linters

@[expose] public meta section

open Lean Elab Command Meta Batteries.Linter LeanCategories.Tools.VacuityAudit

namespace LeanCategories.Tools.VacuityAudit

def audit : CommandElabM Unit := do
  let env ← getEnv
  let names := env.constants.toList.map Prod.fst |>.filter fun name =>
    (`LeanCategories).isPrefixOf name
  let mut violations : Array (Name × MessageData) := #[]
  for name in names do
    if ← liftTermElabM (shouldBeLinted `noBareNonempty name) then
      if let some msg ← liftTermElabM (Batteries.Linter.test noBareNonempty name) then
        violations := violations.push (name, msg)
  unless violations.isEmpty do
    throwError m!"bare Nonempty witnesses: {violations.toList}"

run_cmd audit

end LeanCategories.Tools.VacuityAudit
