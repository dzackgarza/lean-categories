module

public meta import LeanCategories.All
meta import all LeanCategories.All
meta import all LeanCategories.ForMathlib.Coxeter.StrongExchange
public meta import Batteries.Tactic.Lint

@[expose] public meta section

/-! The exact aggregate imports of MathlibLintAudit, restricted to its affected module. -/

#lint only checkType in LeanCategories.ForMathlib.Coxeter.StrongExchange
