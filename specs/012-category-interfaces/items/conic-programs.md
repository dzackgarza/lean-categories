# conic-programs: Conic and semidefinite programs
objects: Data (V,W,C,A,b,c): real vector spaces of finite dimension, a proper cone C ⊂ V (orthant, second-order cone, positive semidefinite matrices), A : V → W linear; minimize c(x) with Ax = b, x ∈ C.
morphisms: Linear maps respecting cones, equations and objective.
kind: chosen
paired-with: the convex feasible set; linear programs are the case of the orthant
equality: Equality of feasible sets with objective; numerical solutions are pairs with residuals.
forgets-to: none (linear programs are included by linear-programs.to-conic-programs)
parallel-routes: none

### conic-programs.semidefinite-program
kind: constructor
statement: Minimize Σ c_i x_i subject to linear matrix inequalities Σ x_iA_i ⪯ B in symmetric matrices of given sizes; variables, constraints, objective, block structure; Lovász ϑ as standard example.
as-functor: Object; feasible set is an affine preimage of the positive semidefinite cone (spectrahedron).
why: symmetric (Hermitian) matrices of finite size over a real field
origin: native
compute: interior point solver; exact data kept over Q
engines: Sage: sage.numerical.sdp SemidefiniteProgram (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical), sage.numerical.sdp SemidefiniteProgram.{new_variable, add_constraint, set_objective, number_of_constraints, number_of_variables}
formal: mathlib Matrix.PosSemidef (the cone) ; new for the program
needs: matrices-r.matrix conic-programs.conic-program
test: [x,1;1,y] ⪰ 0 describes xy ≥ 1, x ≥ 0; not: every spectrahedron is a polyhedron.
from: cap:numerical.analysis; Sage names of the same operation: numerical.sdp *

### conic-programs.conic-duality
kind: theorem
statement: Dual: maximize y(b) with c − A^*y ∈ C^*; weak duality always; strong duality with attainment on the dual side when the primal is strictly feasible (Slater) with finite value.
as-functor: Contravariant involution using C^{**} = C for closed convex cones.
why: Slater's condition; without it a positive gap or non-attainment occurs
origin: native
compute: read dual matrices from the solver
engines: Sage: sage.numerical.sdp SemidefiniteProgram.{dual_variable, slack} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical)
formal: mathlib ProperCone.innerDual | new Slater duality theorem
needs: conic-programs.semidefinite-program linear-programs.duality
test: inf{x : [x,1;1,y] ⪰ 0} = 0 is not attained; not: semidefinite programs with finite value always have zero duality gap.
from: cap:numerical.analysis

### conic-programs.solve
kind: method
statement: Approximate optimal value, primal and dual matrices to a tolerance; rational rounding to an exactly feasible point when the feasible set has interior; status infeasible or unbounded with certificate where available.
as-functor: Approximate section of the optimal set; the exact interval for the value comes from a verified primal–dual pair.
why: exact optimum is algebraic of possibly high degree, so only enclosures are returned in general
origin: native
compute: primal–dual interior point method
engines: Sage: sage.numerical.sdp SemidefiniteProgram.{solve, get_values} (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical); Oscar: optimal_value (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/PolyhedralGeometry/Optimization/linear_program.jl), optimal_solution (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/PolyhedralGeometry/Optimization/mixed_integer_linear_program.jl)
formal: new
needs: conic-programs.conic-duality real-enclosures.enclosure
test: the value ϑ(C_5) = √5 is irrational although the data are integral; not: a semidefinite program with rational data has a rational optimum when one exists.
from: cap:numerical.analysis

### conic-programs.sum-of-squares-relaxation
kind: method
statement: Polynomial nonnegativity through Gram matrices: for deg p ≤ 2d and z the vector of monomials of degree ≤ d: p = z^TQz with Q ⪰ 0 exactly when p is a sum of squares; hierarchy of relaxations for polynomial optimization over compact basic closed sets (Lasserre, Putinar).
as-functor: Linear map from quadratic forms on monomials to polynomials; fibre meets the positive semidefinite cone.
why: Archimedean condition on the constraint set for convergence
origin: native
compute: semidefinite feasibility, rational rounding
engines: none
formal: new
needs: conic-programs.semidefinite-program ordered-fields.sum-of-squares
test: x⁴+y⁴−2x²y²  = (x²−y²)²; not: every nonnegative polynomial in two variables is a sum of squares of polynomials.
from: none

### conic-programs.conic-program
kind: constructor
statement: K an ordered field (ℝ for duality and attainment), V, W finite-dimensional K-vector spaces, C ⊂ V a convex cone, A: V → W linear, b ∈ W, c ∈ V^*: minimize c(x) over {x ∈ C : Ax = b}; value in the order completion of K with ±∞, +∞ if infeasible. The inequality form {y ∈ W^* : c−A^*y ∈ C^*} is the feasible set of the dual. Over ℝ with C closed and pointed; products of orthants, second-order cones and positive semidefinite cones are the standard cases.
as-functor: Category of data (V,W,C,A,b,c) with pairs φ: V → V', ψ: W → W' linear, φ(C) ⊂ C', A'φ = ψA, ψ(b) = b', c'φ = c; the value is a monotone functor to the opposite order: a morphism gives inf' ≤ inf.
why: finite dimension: linear images and closures are controlled; C closed: truth for the double dual
origin: native
compute: Storage of A, b, c and of the type of C; the value by conic-programs.solve.
engines: Sage: sage.numerical.sdp SemidefiniteProgram (https://doc.sagemath.org/html/en/reference/numerical/sage/numerical/sdp.html)
formal: mathlib PointedCone (a convex cone with 0 over an ordered ring), PointedCone.dual, ProperCone (the closed ones), ProperCone.relative_hyperplane_separation (feasibility of Ax=b, x∈C, up to closure, in real Hilbert spaces) ; new for the program, its value and duality
needs: 025.hom-module ordered-fields.ordering
test: C = V gives a linear system with objective: value −∞ unless c vanishes on ker A (or infeasible). not: the feasible set of a conic program is polyhedral.
from: none ; category structure
