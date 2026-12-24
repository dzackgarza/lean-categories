# linear-programs: Linear and mixed integer linear programs
objects: Data over an ordered field K (Q, a real algebraic field, R): objective c ∈ (K^n)^*, sense min or max, constraints Ax ≤ b, equations, variable bounds, and a subset J of integral variables; J empty is a linear program.
morphisms: Affine maps of variable spaces carrying feasible points to feasible points (lattice-preserving on J) and objective to objective; slack and elimination of equations give isomorphisms of feasible sets.
kind: chosen
paired-with: the feasible polyhedron with its linear functional; a presentation by inequalities is chosen data
equality: Equality of feasible sets with objective; two systems may present the same polyhedron; solver status is separate from the value.
forgets-to: linear-programs.feasible-polyhedron linear-programs.to-conic-programs
parallel-routes: polyhedron of the program against polyhedron of its standard form: two functors linear-programs.feasible-polyhedron linear-programs.standard-form (splitting free variables changes the polyhedron, not the value)

### linear-programs.program
kind: constructor
statement: A program from named variables with bounds and types (real, integer, binary), linear functions, constraints ≤, ≥, = and chained constraints, objective; indexed families of variables; adding and removing constraints; counting; reading the matrix back.
as-functor: Object; adding a constraint is a subobject inclusion of feasible sets, removing is the reverse.
why: finite number of variables and constraints
origin: native
compute: sparse matrix storage
engines: Sage: sage.numerical.mip MixedIntegerLinearProgram.{new_variable, add_constraint, set_objective, remove_constraint, constraints, number_of_constraints, number_of_variables, set_integer, set_binary, set_real, set_min, set_max} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.numerical.interactive_simplex_method {InteractiveLPProblem, InteractiveLPProblemStandardForm}; Oscar: linear_program (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/PolyhedralGeometry/Optimization/linear_program.jl), mixed_integer_linear_program (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/PolyhedralGeometry/Optimization/mixed_integer_linear_program.jl)
formal: new
needs: ordered-fields.ordering matrices-r.matrix
test: max x+y with x+2y ≤ 4, 3x+y ≤ 6, x,y ≥ 0 has two constraints and two bounds; not: every program has a feasible point.
from: cap:numerical.analysis; Sage names of the same operation: numerical.mip * numerical.backends.* *

### linear-programs.linear-functions
kind: constructor
statement: Affine functions b+Σ a_i x_i on a free module of variables, tensors with a vector or matrix space as values, and the constraints between them; equality, triviality, coefficients, evaluation.
as-functor: Affine functions Aff(V,W) = W ⊕ Hom(V,W); a vector-valued constraint is a family of scalar constraints.
why: variables form a free module; only finitely many coefficients are nonzero
origin: native
compute: sparse vectors
engines: Sage: sage.numerical.linear_functions {LinearFunctionsParent, LinearFunction, LinearConstraint} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.numerical.linear_functions LinearConstraint.{equations, inequalities, is_equation, is_less_or_equal, is_trivial}, sage.numerical.linear_tensor LinearTensorParent, sage.numerical.linear_tensor_constraints LinearTensorConstraint
formal: mathlib AffineMap | mathlib Finsupp.linearCombination
needs: 025.free 025.tensor
test: 2x+1 ≤ x+3 is the constraint x ≤ 2; not: a product of two linear functions is a linear function.
from: cap:numerical.analysis; Sage names of the same operation: numerical.linear_functions * numerical.linear_tensor * numerical.linear_tensor_constraints * numerical.linear_tensor_element *

### linear-programs.optimal-value
kind: universal
statement: Value sup{c(x) : Ax ≤ b} ∈ K ∪ {±∞}; status infeasible, unbounded, or optimal with the optimal face; J = ∅: the supremum exists in K ∪ {±∞} and is attained if finite; J ≠ ∅: the same for rational data.
as-functor: Functor from (programs, inclusions of feasible sets) to the poset K ∪ {±∞}: larger feasible set, larger maximum.
why: attainment uses that a polyhedron has finitely many inequalities; false for general convex sets; rational data: max y−√2x over integers x ≥ 0, y with y ≤ √2x is 0 only at x = 0, and with x ≥ 1 the supremum 0 is not attained
origin: native
compute: simplex, interior point, with exact verification
engines: Sage: sage.numerical.mip MixedIntegerLinearProgram.{solve, get_objective_value, get_values, best_known_objective_bound, get_relative_objective_gap} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.numerical.interactive_simplex_method InteractiveLPProblem.{optimal_solution, optimal_value, is_feasible, is_bounded, is_optimal}; Oscar: optimal_value (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/PolyhedralGeometry/Optimization/linear_program.jl), optimal_vertex, optimal_solution (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/PolyhedralGeometry/Optimization/mixed_integer_linear_program.jl), solve_lp
formal: mathlib IsLUB | new attainment for polyhedra
needs: linear-programs.program convex-polyhedra.optimize
test: max x+y with x+2y ≤ 4, 3x+y ≤ 6, x,y ≥ 0 is 14/5 at (8/5,6/5); not: a finite supremum of a linear function over a closed convex set is attained.
from: cap:numerical.analysis

### linear-programs.duality
kind: theorem
statement: Dual of max{c x : Ax ≤ b, x ≥ 0} is min{y b : yA ≥ c, y ≥ 0}; weak duality c x ≤ y b; strong duality when either value is finite; complementary slackness; Farkas's lemma as certificate of infeasibility.
as-functor: Contravariant involution on programs (transpose of A, exchange of b and c); the double dual is the original up to sign.
why: ordered field and finitely many constraints; strong duality fails for infinite or general conic programs
origin: native
compute: dual multipliers read from the final basis
engines: Sage: sage.numerical.interactive_simplex_method InteractiveLPProblem.{dual, is_primal} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.numerical.backends.glpk_backend GLPKBackend.{get_row_dual, get_col_dual} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical/backends)
formal: mathlib ProperCone.hyperplane_separation (separation from a closed cone over ℝ) ; lean-categories LeanCategories/ForMathlib/PointedConeFiniteDuality.lean:40 (Farkas's lemma for a finitely generated cone over an ordered field), LeanCategories/ForMathlib/PointedConeAlternative.lean:153 (Tucker's theorem; Gordan and Stiemke at lines 170 and 190) ; new for the dual program, weak and strong duality and complementary slackness
needs: linear-programs.optimal-value
test: the dual of the example has value 14/5 at y = (2/5,1/5); not: if the primal is infeasible the dual is unbounded.
from: cap:numerical.analysis

### linear-programs.certificate
kind: decision
statement: Exact check of a claimed status: optimality by a primal–dual pair of equal value, infeasibility by y ≥ 0 with yA = 0, yb < 0, unboundedness by a feasible point and a ray with c(r) > 0; floating-point output is rounded and re-verified over Q.
as-functor: Subobject of data triples defined by linear identities and inequalities; verification is a product of decidable predicates.
why: decidable order on K; finite number of inequalities
origin: native
compute: matrix–vector products over Q
engines: none
formal: lean-categories LeanCategories/ForMathlib/PointedConeFiniteDuality.lean:40 (existence of a separating functional, from which completeness of the infeasibility certificate follows) ; new for certificates and their check
needs: linear-programs.duality
test: y = (2/5,1/5) proves that 14/5 is optimal; not: a primal solution within 10^{−9} of the optimum certifies the optimal value.
from: none

### linear-programs.dictionary
kind: method
statement: Basic and nonbasic variables, dictionary x_B = b' − A'x_N, objective z = z_0+c'x_N; basic solution, feasibility, dual feasibility, optimality; entering and leaving candidates, ratio test, pivot update, revised form with B^{−1}.
as-functor: Objects are bases of the oriented matroid of the program; pivots are the edges of the graph of bases.
why: rank condition on A; finitely many bases
origin: native
compute: exact pivoting over K
engines: Sage: sage.numerical.interactive_simplex_method {LPDictionary, LPRevisedDictionary} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.numerical.interactive_simplex_method LPAbstractDictionary.{basic_solution, basic_variables, nonbasic_variables, entering, leaving, possible_entering, possible_leaving, ratios, dual_ratios, is_feasible, is_dual_feasible, is_optimal, update}, sage.numerical.backends.glpk_backend GLPKBackend.{eval_tab_row, eval_tab_col, warm_up} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical/backends)
formal: mathlib Mathlib.Tactic.Linarith.SimplexAlgorithm.Tableau, Mathlib.Tactic.Linarith.SimplexAlgorithm.doPivotOperation, Mathlib.Tactic.Linarith.SimplexAlgorithm.chooseEnteringVar, Mathlib.Tactic.Linarith.SimplexAlgorithm.chooseExitingVar (rational tableaux of the linarith oracle, programs without theorems) ; new for dictionaries with their mathematical meaning, for duality and for the revised form
needs: linear-programs.program matroids.represented
test: the initial dictionary of the example is feasible because b ≥ 0; not: every pivot strictly increases the objective.
from: cap:numerical.analysis; Sage names of the same operation: numerical.interactive_simplex_method *

### linear-programs.simplex-method
kind: method
statement: Primal, dual and two-phase simplex method: auxiliary problem for a first feasible basis, pivoting until optimal or unbounded; Bland's rule prevents cycling.
as-functor: Path in the pivot graph with monotone objective; ends in a sink.
why: termination from finitely many bases with an anti-cycling rule
origin: native
compute: pivoting; worst case exponential number of steps for known rules
engines: Sage: sage.numerical.interactive_simplex_method LPAbstractDictionary.{run_simplex_method, run_dual_simplex_method} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.numerical.interactive_simplex_method InteractiveLPProblemStandardForm.{auxiliary_problem, initial_dictionary, feasible_dictionary, final_dictionary, run_simplex_method, run_revised_simplex_method}
formal: mathlib Mathlib.Tactic.Linarith.SimplexAlgorithm.runSimplexAlgorithm (primal method with Bland's rule in the linarith oracle, a program without theorems) ; new for the methods as stated, for termination and for correctness
needs: linear-programs.dictionary
test: two pivots solve the example; not: the simplex method with arbitrary tie-breaking always terminates.
from: cap:numerical.analysis

### linear-programs.standard-form
kind: method
statement: Conversions: to max with ≤ and x ≥ 0 by splitting free variables, shifting bounds and doubling equations; slack form; to a polyhedron and back; exchange formats MPS and LP.
as-functor: Isomorphisms or retractions of feasible sets that preserve the optimal value; the transformation of solutions is recorded.
why: none
origin: native
compute: substitution of variables
engines: Sage: sage.numerical.interactive_simplex_method InteractiveLPProblem.{standard_form, add_constraint, feasible_set, Abcx} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.numerical.mip MixedIntegerLinearProgram.{polyhedron, interactive_lp_problem, write_lp, write_mps}; Oscar: save_lp (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/PolyhedralGeometry/Optimization/LP_file_format.jl), save_mps, feasible_region (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/PolyhedralGeometry/Optimization/linear_program.jl)
formal: new
needs: linear-programs.program convex-polyhedra.from-inequalities
test: a free variable x becomes x⁺−x⁻; not: the standard form with split variables has the same vertices as the original polyhedron.
from: cap:numerical.analysis

### linear-programs.integer-programming
kind: method
statement: Optimum over feasible points integral in J: branch and bound, cutting planes (Gomory, Chvátal–Gomory closure), gap between relaxation and optimum; integral hull is a polyhedron for rational data; totally unimodular A gives integral vertices.
as-functor: Relaxation is the map to the program with J empty; the bound is monotone along it.
why: rational data: for irrational data the integral hull need not be a polyhedron; feasibility is NP-complete
origin: native
compute: branch and cut with lower and upper bounds as certificate
engines: Sage: sage.numerical.mip MixedIntegerLinearProgram.{solve, is_integer, is_binary, is_real} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical); Oscar: mixed_integer_linear_program (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/PolyhedralGeometry/Optimization/mixed_integer_linear_program.jl), optimal_solution
formal: mathlib Matrix.IsTotallyUnimodular | new integral hull theorem
needs: linear-programs.optimal-value lattice-polytopes.integer-hull
test: max x with 2x ≤ 3, x ∈ Z is 1 while the relaxation gives 3/2; not: rounding an optimal relaxed solution gives an optimal integral solution.
from: cap:numerical.analysis

### linear-programs.knapsack
kind: method
statement: Subset sum and knapsack: max Σ v_i x_i with Σ w_i x_i ≤ W, x binary or integral; superincreasing sequences solved greedily; dynamic programming in pseudo-polynomial time; bin packing with minimal number of bins.
as-functor: Special programs with one constraint; bin packing is an assignment program.
why: finite set of items; decision version NP-complete
origin: native
compute: dynamic programming, greedy algorithm, integer program
engines: Sage: sage.numerical.knapsack {knapsack, Superincreasing} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.numerical.knapsack Superincreasing.{is_superincreasing, subset_sum, largest_less_than}, sage.numerical.optimize binpacking
formal: mathlib Finset.subsetSum (the set of all subset sums of a finite set) ; new for knapsack, superincreasing sequences, dynamic programming and bin packing
needs: linear-programs.integer-programming
test: 1,2,5,21,69 is superincreasing and 28 = 21+5+2; not: the greedy algorithm solves subset sum for every set of weights.
from: cap:numerical.analysis; Sage names of the same operation: numerical.knapsack *

### linear-programs.feasible-polyhedron
kind: functor
statement: A linear program (J = ∅) over K with constraints on K^n ↦ the polyhedron P = {x : Ax ≤ b, Dx = d, bounds} ⊂ K^n with its affine functional c; for J ≠ ∅ the pair (relaxed polyhedron, lattice condition on J).
as-functor: J = ∅: equivalence onto polyhedra with affine functional over (K,c), since morphisms of programs are affine maps of feasible sets; not injective on objects: redundant rows and the choice of inequalities are forgotten.
why: finitely many rows: definition of polyhedron
origin: derived linear-programs.program convex-polyhedra.from-inequalities
compute: Identity on the inequality data.
engines: Sage: sage.numerical.mip MixedIntegerLinearProgram.polyhedron (https://doc.sagemath.org/html/en/reference/numerical/sage/numerical/mip.html) ; Oscar: feasible_region (https://docs.oscar-system.org/stable/PolyhedralGeometry/linear_programs/)
formal: new (.program and .from-inequalities)
needs: linear-programs.program convex-polyhedra.from-inequalities
test: the example max x+y ↦ the quadrilateral (0,0),(2,0),(8/5,6/5),(0,2). not: two programs with the same polyhedron have the same number of rows.
from: none ; category structure

### linear-programs.to-conic-programs
kind: functor
statement: Program in standard form min{c x : Ax = b, x ≥ 0} on K^n ↦ (K^n,K^m,K^n_{≥0},A,b,c). Dual and value are preserved: the orthant is self-dual, so the conic dual max{y b : c−yA ≥ 0} is the linear programming dual.
as-functor: Fully faithful from standard-form programs, with linear maps preserving orthant, equations and objective, to conic-programs.conic-program data.
why: standard form: equations and signs are the only constraints of a conic program; slack variables bring any linear program there
origin: native
compute: Identity on (A,b,c).
engines: none
formal: mathlib ProperCone, ProperCone.positive (the orthant as a proper cone) ; new for the functor and for the comparison of duals and values
needs: linear-programs.standard-form linear-programs.duality conic-programs.conic-program
test: min x with x−s = 1, x,s ≥ 0 has value 1 on both sides. not: every semidefinite program comes from a linear program.
from: none ; category structure
