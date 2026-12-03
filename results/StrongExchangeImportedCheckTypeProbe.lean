module

public meta import LeanCategories.ForMathlib.Coxeter.StrongExchange
meta import all LeanCategories.ForMathlib.Coxeter.StrongExchange
public meta import Batteries.Tactic.Lint

@[expose] public meta section

/-! Reproduce the genuine audit boundary. The emitted #check lines must be the same three names
reported by MathlibLintAudit, not unknown-identifier errors from private aliases. -/

#lint only checkType in LeanCategories.ForMathlib.Coxeter.StrongExchange
