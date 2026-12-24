# sat-problems: Satisfiability problems
objects: Finite sets of clauses over variables indexed by positive integers, a clause a finite set of literals ±x; extended clauses: XOR constraints; also systems of Boolean polynomial equations.
morphisms: Renamings with sign changes; reductions preserving satisfiability with a map of solutions back.
kind: existence
paired-with: the order of clauses and heuristics are not part of the problem
equality: Equality of clause sets; equivalence as equal solution sets.
forgets-to: propositional-logic.formula
parallel-routes: Boolean polynomial systems; exact covers; integer programs

### sat-problems.satisfiability
kind: decision
statement: Satisfying assignment, or a certificate of unsatisfiability (resolution derivation of the empty clause), with assumptions, conflict clause over assumptions, learnt clauses, all or bounded number of solutions, model count.
as-functor: Solution set is a contravariant functor on renamings.
why: NP-complete for finite instances; infinite clause sets by compactness
origin: native
compute: conflict driven clause learning; integer programming as a fallback
engines: Sage: sage.sat.solvers.satsolver {SAT, SatSolver} (https://github.com/sagemath/sage/tree/10.9/src/sage/sat/solvers), sage.sat.solvers.satsolver SatSolver.{add_clause, conflict_clause, learnt_clauses}, sage.sat.solvers.sat_lp SatLP, sage.sat.solvers.picosat PicoSAT, sage.sat.solvers.cryptominisat CryptoMiniSat, sage.sat.solvers.dimacs DIMACS
formal: mathlib Sat.Clause, Sat.Fmla, Sat.Valuation.satisfies_fmla, Sat.Fmla.refute (refutation from a checked LRAT proof) ; new for the solver, assumptions, learnt clauses and counting
needs: propositional-logic.normal-forms
test: {x∨y, ¬x, ¬y} is unsatisfiable; not: a clause set in which every two clauses are jointly satisfiable is satisfiable.
from: cap:recon-sat.documented-source-families; Sage names of the same operation: sat.solvers.* *

### sat-problems.polynomial-encoding
kind: functor
statement: Translate systems over F_2 with x² = x into CNF by truth tables, by splitting long sums with new variables, or into XOR clauses, and decode assignments to points; Boolean ideal member consequences learnt from a solver.
as-functor: From Boolean polynomial ideals to clause sets, contravariant on points: bijection on solutions after projecting new variables.
why: finitely many variables and monomials
origin: native
compute: sparse table or split on sums of length up to a cut
engines: Sage: sage.sat.converters.polybori CNFEncoder (https://github.com/sagemath/sage/tree/10.9/src/sage/sat/converters), sage.sat.converters.polybori CNFEncoder.{phi, split_xor, to_polynomial, clauses_sparse, clauses_dense}, sage.sat.boolean_polynomials {solve, learn} (https://github.com/sagemath/sage/tree/10.9/src/sage/sat), sage.sat.converters.anf2cnf ANF2CNFConverter
formal: new
needs: sat-problems.satisfiability 022.quotient
test: xy+1 = 0 becomes the clauses x and y; not: every encoding keeps the number of variables.
from: cap:recon-sat.documented-source-families; Sage names of the same operation: sat.converters.* * sat.boolean_polynomials *
