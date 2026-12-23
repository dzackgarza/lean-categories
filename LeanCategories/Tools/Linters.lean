module

public meta import Batteries.Linter.Basic

@[expose] public meta section

open Lean Meta Batteries.Linter

namespace LeanCategories.Tools.VacuityAudit

@[env_linter] def noBareNonempty : Batteries.Linter where
  noErrorsFound := "No LeanCategories declaration exposes a bare Nonempty witness."
  errorsFound := "DECLARATIONS EXPOSE A BARE NONEMPTY WITNESS INSTEAD OF CONSTRUCTED DATA."
  test declName := do
    unless (`LeanCategories).isPrefixOf declName do return none
    if ← isPrivateOrAutoDecl declName then return none
    let info ← getConstInfo declName
    if info matches .recInfo .. then return none
    let some culprit := info.type.find? (·.isAppOf ``Nonempty) | return none
    return m!"type contains `{culprit}` — replace it with constructed data."

end LeanCategories.Tools.VacuityAudit
