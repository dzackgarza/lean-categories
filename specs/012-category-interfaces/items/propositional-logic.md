# propositional-logic: Propositional logic
objects: Boolean formulas over a set V of variables: the free term algebra on ∧, ∨, ¬, →, ↔, ⊕; semantics as elements of the free Boolean algebra on V.
morphisms: Substitutions V → Formulas(V'); valuations are maps V → {0,1}.
kind: existence
paired-with: a normal form or an ordering of the variables for truth tables is chosen data
equality: Syntactic equality of terms; logical equivalence is the quotient giving the Lindenbaum–Tarski algebra.
forgets-to: 007.boolean-algebra
parallel-routes: Boolean polynomial rings; clopen sets of Cantor space

### propositional-logic.formula
kind: constructor
statement: Abstract syntax trees from connectives, parsing with precedence and printing (infix, prefix), subformulas, length, set of variables, combination by a connective.
as-functor: Free algebra functor on sets of variables.
why: each formula is a finite tree over an arbitrary V
origin: native
compute: recursive descent parser
engines: Sage: sage.logic.propcalc formula (https://github.com/sagemath/sage/tree/10.9/src/sage/logic), sage.logic.boolformula BooleanFormula, sage.logic.boolformula BooleanFormula.{tree, full_tree, length, implies, iff, ifthen, add_statement}, sage.logic.logic SymbolicLogic
formal: mathlib Mathlib.Tactic.ITauto.IProp (inductive type of propositional formulas inside a tactic, atoms ℕ, intuitionistic) ; new for the type over a set V with ⊕ and parsing
needs: 001.map
test: each non-atomic formula has a unique main connective; not: (p∧q)∧r and p∧(q∧r) are syntactically equal.
from: cap:recon-logic.documented-source-families; Sage names of the same operation: logic.logicparser * logic.propcalc * logic.logic * logic.boolformula *

### propositional-logic.semantics
kind: method
statement: Evaluation at a valuation, truth table over 2^V rows for finite V, Boolean function of the formula; soundness with substitution.
as-functor: Homomorphism from the term algebra to functions 2^V → 2, natural in V.
why: truth table needs finitely many occurring variables, always true
origin: native
compute: evaluate the tree
engines: Sage: sage.logic.booleval {eval_formula, eval_f} (https://github.com/sagemath/sage/tree/10.9/src/sage/logic), sage.logic.boolformula BooleanFormula.{evaluate, truthtable}, sage.logic.logictable Truthtable
formal: mathlib BooleanAlgebra | new evaluation of formulas
needs: propositional-logic.formula
test: p → q has value 0 only at (1,0); not: the truth table depends on the order of connectives in equivalent formulas.
from: cap:recon-logic.documented-source-families; Sage names of the same operation: logic.booleval * logic.logictable *

### propositional-logic.normal-forms
kind: method
statement: Conjunctive and disjunctive normal forms by table, by recursion, by adding variables (Tseitin, equisatisfiable), algebraic normal form as a Boolean polynomial (unique), simplification to a minimal sum.
as-functor: Section of the quotient for the canonical full forms; ANF is an isomorphism with the Boolean polynomial ring.
why: finite set of occurring variables
origin: native
compute: distribute; Möbius transform for ANF
engines: Sage: sage.logic.boolformula BooleanFormula.{convert_cnf, convert_cnf_table, convert_cnf_recur, satformat} (https://github.com/sagemath/sage/tree/10.9/src/sage/logic), sage.logic.logic SymbolicLogic.simplify
formal: mathlib Sat.Fmla (lists of clauses), BooleanAlgebra.toBooleanRing (Boolean ring of a Boolean algebra) ; new for the conversions and the algebraic normal form
needs: propositional-logic.semantics
test: p⊕q has ANF p+q; not: Tseitin's form is logically equivalent in the original variables without quantifying the new ones.
from: cap:recon-logic.documented-source-families

### propositional-logic.consequence
kind: decision
statement: Satisfiable, tautology, contradiction, equivalence, consistency of a set and semantic consequence Γ ⊨ φ; completeness of a proof calculus and compactness.
as-functor: Preorder of entailment; quotient is a Boolean algebra.
why: finite Γ is decidable by tables; compactness reduces infinite Γ to finite subsets, giving semi-decidability for enumerated Γ
origin: native
compute: truth table or SAT
engines: Sage: sage.logic.boolformula BooleanFormula.{is_satisfiable, is_tautology, is_contradiction, equivalent, is_consequence} (https://github.com/sagemath/sage/tree/10.9/src/sage/logic), sage.logic.propcalc consistent, sage.logic.logic SymbolicLogic.prove
formal: new propositional consequence and compactness (first-order analogue: mathlib FirstOrder.Language.Theory.isSatisfiable_iff_isFinitelySatisfiable)
needs: propositional-logic.semantics sat-problems.satisfiability
test: p∨¬p is a tautology; not: consistency of each pair of formulas implies consistency of the set.
from: cap:recon-logic.documented-source-families
