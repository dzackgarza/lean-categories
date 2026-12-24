module

public meta import LeanCategories.All
meta import all LeanCategories.All
meta import all LeanCategories.ForMathlib.Coxeter.StrongExchange
public meta import Batteries.Tactic.Lint

@[expose] public meta section

/-! Direct inspection of the actual stored generated equations in the aggregate environment.
The three source-boundary aliases used by the local probe are retained verbatim below:
#check @CoxeterSystem.reflectionSwapFun.eq_1
#check @CoxeterSystem.reflectionSwapHom.eq_1
#check @CoxeterSystem.reflectionParity.eq_1
-/

open Lean Elab Command Meta

run_cmd liftTermElabM do
  let env ← getEnv
  for (declName, info) in env.constants.toList do
    let text := declName.toString
    let isEqOne := text.endsWith ".eq_1"
    let wanted := declName.getPrefix.getString! ∈ ["reflectionSwapFun", "reflectionSwapHom", "reflectionParity"]
    if isEqOne && wanted then
      logInfo m!"STORED: {declName}\nAUTO: {env.isAutoDecl declName}\nMODULE: {env.getModuleIdxFor? declName}\nTYPE: {info.type}\n"
      try
        Lean.Meta.check info.type
        logInfo m!"META.CHECK ACCEPTED: {declName}"
      catch ex =>
        logInfo m!"META.CHECK REJECTED: {declName}\n{ex.toMessageData}\n"
