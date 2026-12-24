# convex-polyhedra: Convex polyhedra over ordered fields
objects: (V,P) with V a finite-dimensional vector space over an ordered field K (ℚ, a real number field, ℝ) and P ⊂ V a finite intersection of closed half spaces; P = ∅ allowed
morphisms: affine maps f with f(P) ⊂ P'
kind: both-none
paired-with: lattice-polytopes (lattice chosen); chosen V- or H-descriptions in convex-polyhedra.from-points, convex-polyhedra.from-inequalities
equality: as sets, decidable by mutual containment; affine, combinatorial isomorphism as separate relations
forgets-to: convex-polyhedra.to-sets
parallel-routes: V- and H-description: cell convex-polyhedra.minkowski-weyl


### convex-polyhedra.from-points
kind: constructor
statement: P = conv(p_1..p_k)+cone(r_1..r_l)+span(l_j); polytopes: no rays, lines.
as-functor: Functor from finite based configurations with affine maps: f(conv S) = conv f(S).
why: finitely many points: definition, the closed disc is the hull of its circle; an unbounded P needs rays
origin: native
compute: Remove redundancy by linear programming.
engines: Sage: Polyhedron (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/constructor.html); Oscar: convex_hull (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/Polyhedra/constructions.md); Macaulay2: convexHull (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html)
formal: mathlib convexHull, Convexity.IsPolytope, PointedCone.hull ; new for the sum of the three parts
needs: 025.forget-to-sets rational-cones.from-generators
test: Square from 4 points. not: every convex set is of this form (disc).
from: cap:discrete-geometry.polyhedra cat:polyhedra:PolyhedralSets

### convex-polyhedra.from-inequalities
kind: constructor
statement: P = {x : ⟨a_i,x⟩ ≤ b_i, ⟨c_j,x⟩ = d_j} for finitely many rows; empty system gives V; infeasible gives ∅ with Farkas certificate y ≥ 0, y^TA = 0, y^Tb < 0.
as-functor: Contravariant: preimages of polyhedra are polyhedra.
why: finitely many rows: definition, a disc needs infinitely many
origin: native
compute: Double description to vertices; exact simplex for feasibility.
engines: Sage: Polyhedron (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/constructor.html); Oscar: polyhedron (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/intro.md); Macaulay2: polyhedronFromHData (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html)
formal: mathlib PointedCone.DualFG (cones given by finitely many inequalities) ; lean-categories LeanCategories/ForMathlib/PointedConeFiniteDuality.lean:40 (a functional that separates a point from a finitely generated cone, over any ordered field: the certificate) ; new for inhomogeneous systems
needs: 025.forget-to-sets rational-cones.dual
test: x ≥ 0, y ≥ 0, x+y ≤ 1: triangle. not: infinitely many inequalities give a polyhedron.
from: cap:discrete-geometry.polyhedra

### convex-polyhedra.minkowski-weyl
kind: cell
statement: Every P has both descriptions; conversion is the duality of the homogenization cone {(x,t)}: closure of cone(P×{1}); minimal H-description unique up to scaling and equations; minimal V-description unique for pointed P up to scaling of rays.
as-functor: Invertible cell between the two constructions.
why: finitely many: truth
origin: native
compute: Double description, reverse search.
engines: Sage: Polyhedron_base0.Vrepresentation, Polyhedron_base0.Hrepresentation (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base0.html); Oscar: facets, vertices (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md)
formal: new (Mathlib has polyhedral cones PointedCone.DualFG)
needs: convex-polyhedra.from-points convex-polyhedra.from-inequalities rational-cones.dual
test: Cube: 8 vertices, 6 facets. not: sizes of the two descriptions are polynomially related in the dimension.
from: cap:discrete-geometry.polyhedra

### convex-polyhedra.to-sets
kind: functor
statement: (V,P) ↦ P as a set (or subspace of a topological space over ℝ).
as-functor: Faithful on the full subcategory of P with aff(P) = V; in general two affine maps are identified iff they agree on aff(P).
why: none
origin: native
compute: Membership test.
engines: Sage: Polyhedron_base1.relative_interior_contains (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base1.html)
formal: mathlib convexHull
needs: convex-polyhedra.from-inequalities
test: ½ ∈ [0,1]. not: conservative on finite point sets with different embeddings.
from:  ; category structure

### convex-polyhedra.face-lattice
kind: method
statement: Faces P∩{⟨a,x⟩ = max}, with ∅ and P: finite graded atomic coatomic lattice, order-dual for polar polytope; f-vector, flag f-vector, h-vector; vertex graph, incidence matrix; combinatorial equivalence and automorphisms = lattice isomorphisms.
as-functor: Functor on isomorphisms to finite lattices.
why: P a polytope for atomic: truth, a half space has no vertices
origin: native
compute: Closure of vertex–facet incidences.
engines: Sage: Polyhedron_base4.face_lattice, Polyhedron_base3.f_vector, Polyhedron_base4.combinatorial_automorphism_group, Polyhedron_base4.is_combinatorially_isomorphic, CombinatorialPolyhedron (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base4.html); Oscar: f_vector (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md)
formal: mathlib IsExposed (faces P∩{⟨a,x⟩=max}), PointedCone.Face, PointedCone.Face.instCompleteLattice (the face lattice of a cone) ; new for polyhedra, for gradedness and for the numbers
needs: convex-polyhedra.minkowski-weyl 008.poset
test: 3-cube: (8,12,6). not: the f-vector determines the combinatorial type.
from: cap:discrete-geometry.polyhedra

### convex-polyhedra.operations
kind: functor
statement: Minkowski sum P+Q, difference {x: x+Q ⊂ P}, intersection, conv(P∪Q), product, join, free sum, pyramid, prism, bipyramid, dilation, projection, wedge, truncation, Lawrence extension; Minkowski summand test and decomposition.
as-functor: (Polyhedra in V,+) is a commutative monoid with neutral {0}, cancellative on nonempty polytopes; products are categorical.
why: polytopes: truth, cancellation fails with rays
origin: native
compute: On V-descriptions for sums, H for intersections.
engines: Sage: Polyhedron_base5.minkowski_sum, Polyhedron_base5.minkowski_difference, Polyhedron_base5.product, Polyhedron_base5.pyramid, Polyhedron_base.is_minkowski_summand (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base5.html); Oscar: minkowski_sum (https://github.com/oscar-system/Oscar.jl/blob/master/src/PolyhedralGeometry/Polyhedron/standard_constructions.jl); Macaulay2: minkowskiSum (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html)
formal: mathlib convexHull_add, Convexity.IsPolytope.image, Convexity.IsPolytope.convexHull_union ; new for the other operations and for the decomposition
needs: convex-polyhedra.minkowski-weyl
test: Segment+segment = parallelogram. not: (P+Q)−Q = P for unbounded P,Q.
from: cap:discrete-geometry.polyhedra cat:polyhedra:PolyhedralSets

### convex-polyhedra.polar
kind: functor
statement: For P with 0 ∈ int P bounded: P° = {y: ⟨x,y⟩ ≥ −1 ∀x ∈ P} (toric sign), P°° = P, faces reversed; projective dual; self-dual test; Gale transform.
as-functor: Contravariant under linear isomorphisms.
why: 0 interior, bounded: truth, otherwise P°° = conv(P∪0) closure
origin: native
compute: Swap descriptions.
engines: Sage: Polyhedron_base5.polar, Polyhedron_base6.gale_transform (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base5.html); Oscar: polarize (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/cones.md)
formal: new (from rational-cones.dual)
needs: convex-polyhedra.face-lattice rational-cones.dual
test: Cube ↔ octahedron. not: P° invariant under translation.
from: cap:discrete-geometry.polyhedra

### convex-polyhedra.volume
kind: method
statement: Euclidean or lattice-normalized volume in the affine hull, exact in K for the coordinate volume; integrals of polynomials; centroid; triangulations; volume polynomial vol(ΣλiPi) and mixed volumes.
as-functor: Additive valuation, vol(AP) = |det A|vol(P).
why: coordinate volume: Euclidean volume of a lower-dimensional P may need a square root
origin: native
compute: Signed decomposition, triangulation.
engines: Sage: Polyhedron_base7.volume, Polyhedron_base7.integrate, Polyhedron_base7.triangulate, Polyhedron_base7.centroid (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base7.html); Oscar: volume (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/Polyhedra/auxiliary.md); Macaulay2: volume (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html)
formal: mathlib MeasureTheory.Measure.addHaar_image_linearMap, MeasureTheory.Measure.addHaar_smul (scaling laws) ; new for polytopes, triangulations and mixed volumes
needs: convex-polyhedra.minkowski-weyl
test: Standard n-simplex: 1/n!. not: vol(P+Q) = vol P+vol Q.
from: cap:discrete-geometry.polyhedra

### convex-polyhedra.optimize
kind: method
statement: max{⟨c,x⟩: x ∈ P}: value, optimal face, dual certificate (strong duality), or unbounded ray, or infeasible; integer version: optimum over P∩ℤ^n.
as-functor: For P, Q ≠ ∅: support function h_P: V^* → K∪{∞}; h_{P+Q} = h_P+h_Q.
why: rational data for integer version: truth of attainment
origin: native
compute: Exact simplex; branch and bound.
engines: Sage: Polyhedron_base.to_linear_program (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base.html); Oscar: solve_lp (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/Optimization/linear_programs.md)
formal: new (strong duality from LeanCategories/ForMathlib/PointedConeFiniteDuality.lean:40 in lean-categories)
needs: convex-polyhedra.from-inequalities
test: max x+y on unit square = 2. not: the integer optimum is a vertex of P.
from: cap:discrete-geometry.polyhedra

### convex-polyhedra.library
kind: constructor
statement: Regular polytopes, simplices, cubes, cross-polytopes, cyclic C(n,d), hypersimplices, permutahedra, associahedra, Birkhoff, Gelfand–Tsetlin, zonotopes, Gosset, 24-, 120-, 600-cell, with exact coordinates.
as-functor: Functors of combinatorial or root data (permutahedron of a Weyl group).
why: none
origin: native
compute: Closed formulas.
engines: Sage: Polytopes (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/library.html); Oscar: cyclic_polytope, birkhoff_polytope, cross_polytope (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/Polyhedra/constructions.md)
formal: mathlib Convexity.StdSimplex, doublyStochastic, doublyStochastic_eq_convexHull_permMatrix (simplices and Birkhoff polytopes) ; new for the others (.from-points)
needs: convex-polyhedra.from-points
test: C(n,4) is 2-neighbourly. not: 120-cell has rational coordinates.
from: cap:discrete-geometry.polyhedra

### convex-polyhedra.properties
kind: decision
statement: Simple, simplicial, neighbourly (k-), prism, pyramid, inscribed, Lawrence, self-dual; compact, full-dimensional.
as-functor: Combinatorial or affine invariants as stated: inscribed is not combinatorial.
why: none
origin: native
compute: From incidences.
engines: Sage: Polyhedron_base3.is_simple, Polyhedron_base3.is_simplicial, Polyhedron_base3.is_neighborly, Polyhedron_base.is_inscribed (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base3.html)
formal: new (predicates on .face-lattice)
needs: convex-polyhedra.face-lattice
test: Dodecahedron simple. not: simple and simplicial implies a simplex in dimension 2.
from: cap:discrete-geometry.polyhedra

### convex-polyhedra.recession-and-hull
kind: method
statement: P ≠ ∅ given by ⟨a_i,x⟩ ≤ b_i, ⟨c_j,x⟩ = d_j: rec(P) = {v : P+v ⊂ P} = {v : ⟨a_i,v⟩ ≤ 0, ⟨c_j,v⟩ = 0}, a polyhedral cone; lineal(P) = rec(P)∩−rec(P); P = Q+rec(P) with Q a polytope; P bounded iff rec(P) = 0; P has a vertex iff lineal(P) = 0. aff(P), dim P (−1 for ∅), relative interior, nonempty and dense in P.
as-functor: An affine f with f(P) ⊂ P' has linear part mapping rec(P) to rec(P') and lineal(P) to lineal(P'): functor from nonempty polyhedra to polyhedral cones; aff is a functor to affine spaces.
why: P ≠ ∅: every v satisfies ∅+v ⊂ ∅ although the homogeneous system may have few solutions
origin: native
compute: Homogenize the inequalities; implicit equations by linear programming.
engines: Oscar: recession_cone, lineality_space, affine_hull, dim (https://docs.oscar-system.org/stable/PolyhedralGeometry/Polyhedra/polyhedra/) ; Sage: Polyhedron_base0.rays, Polyhedron_base0.lines, Polyhedron_base6.affine_hull (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base6.html)
formal: mathlib affineSpan, intrinsicInterior, intrinsicInterior_nonempty, PointedCone.lineal (of a cone) ; lean-categories LeanCategories/ForMathlib/PointedConeMinkowskiWeyl.lean:62 (finitely generated = finitely many inequalities, for cones) ; new for rec(P) and for P=Q+rec(P)
needs: convex-polyhedra.minkowski-weyl rational-cones.from-generators
test: {y ≥ |x|}: rec = itself, one vertex. not: Q in P = Q+rec(P) is unique.
from: none ; Ziegler, Lectures on Polytopes, Section 1.5
