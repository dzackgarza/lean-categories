# lattice-polytopes: Lattice polytopes
objects: (M,Δ) with M a finitely generated free ℤ-module and Δ = conv(finite subset of M) ⊂ M_ℚ; related class: rational polyhedra with their lattice points
morphisms: affine lattice maps f: M → M' with f(Δ) ⊂ Δ'
kind: both-none
paired-with: chosen vertex matrices through lattice-polytopes.normal-form; convex-polyhedra through lattice-polytopes.forget-lattice
equality: as subsets; unimodular equivalence decided by normal forms
forgets-to: lattice-polytopes.forget-lattice lattice-polytopes.to-lattices
parallel-routes: both composites to sets of points agree: cell in lattice-polytopes.forget-lattice


### lattice-polytopes.from-points
kind: constructor
statement: Δ = conv(S), S ⊂ M finite; vertices, M_Δ = affine span ∩ M.
as-functor: Functor from finite subsets with affine maps.
why: none
origin: native
compute: Convex hull.
engines: Sage: LatticePolytope, LatticePolytopeClass.vertices (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/lattice_polytope.html); Macaulay2: convexHull (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html)
formal: mathlib Convexity.IsPolytope (convex hull of finitely many points), convexHull, Set.extremePoints, affineSpan ; new for the pair with the lattice M and for M_Δ
needs: convex-polyhedra.from-points
test: conv{0,e_1,e_2}. not: conv{0,½} is a lattice polytope in ℤ.
from: cap:discrete-geometry.lattice-polytopes

### lattice-polytopes.forget-lattice
kind: functor
statement: (M,Δ) ↦ (M_ℚ,Δ); and (M,Δ) ↦ M.
as-functor: Faithful; image: polytopes with rational vertices up to lattice choice.
why: none
origin: native
compute: Identity.
engines: none
formal: new (forgetful)
needs: lattice-polytopes.from-points rational-cones.to-lattices
test: Same triangle for ℤ² and a sublattice. not: conservative.
from:  ; category structure

### lattice-polytopes.lattice-points
kind: method
statement: Δ∩M, interior and boundary points, boundary per face; unbounded rational P: P∩M = finite set + monoid; for P without lines the generating function Σ_{m∈P∩M}x^m is rational (Brion).
as-functor: Covariant functor to finite sets.
why: finite set: compact P; no lines: Σ_{m∈ℤ}x^m converges nowhere
origin: native
compute: Normaliz, Barvinok (polynomial in fixed dimension).
engines: Sage: LatticePolytopeClass.points, LatticePolytopeClass.interior_points (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/lattice_polytope.html); Sage: Polyhedron_base2.integral_points, Polyhedron_base2.generating_function_of_integral_points (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedron/base2.html); Oscar: lattice_points, interior_lattice_points (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/Polyhedra/auxiliary.md); Macaulay2: latticePoints (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/LatticePolytopes/html/index.html)
formal: new (.from-points)
needs: lattice-polytopes.from-points rational-cones.to-monoids
test: Pick: A = i+b/2−1 in dimension 2. not: every lattice polytope with interior volume has an interior lattice point.
from: cap:discrete-geometry.lattice-polytopes cap:discrete-geometry.polyhedra

### lattice-polytopes.ehrhart
kind: method
statement: L_Δ(t) = |tΔ∩M|, t ∈ ℕ: polynomial of degree dim Δ, for Δ ≠ ∅, leading coefficient the volume normalized by aff(Δ)∩M, constant term 1; h^*-vector with nonnegative entries; reciprocity L_Δ(−t) = (−1)^d|int(tΔ)∩M|; rational P: quasi-polynomial.
as-functor: Valuation invariant under unimodular equivalence.
why: none
origin: native
compute: Interpolation or half-open decompositions.
engines: Sage: LatticePolytopeClass.ehrhart_polynomial (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/lattice_polytope.html); Oscar: ehrhart_polynomial, h_star_polynomial (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/Polyhedra/auxiliary.md); Macaulay2: ehrhart (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html)
formal: new (polynomiality by triangulation)
needs: lattice-polytopes.lattice-points convex-polyhedra.volume
test: Unit square: (t+1)². not: Ehrhart coefficients are nonnegative (Reeve tetrahedra).
from: cap:discrete-geometry.lattice-polytopes

### lattice-polytopes.reflexive
kind: decision
statement: Δ with 0 ∈ int Δ is reflexive iff Δ° is a lattice polytope iff all facets have lattice distance 1 from 0 (then 0 is the unique interior point); dual pairs; classification: 16 polygons, 4319 in dimension 3, 473800776 in dimension 4 (Kreuzer–Skarke).
as-functor: Involution Δ ↦ Δ° on isomorphism classes.
why: none
origin: native
compute: Facet distances.
engines: Sage: LatticePolytopeClass.is_reflexive, LatticePolytopeClass.polar, ReflexivePolytopes (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/lattice_polytope.html); Macaulay2: isReflexive (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html)
formal: new (.from-points and polar)
needs: convex-polyhedra.polar lattice-polytopes.lattice-points
test: conv(e_1,e_2,−e_1−e_2) and its dual with 10 points. not: one interior point implies reflexive in dimension 3.
from: cap:discrete-geometry.lattice-polytopes

### lattice-polytopes.normal-form
kind: decision
statement: Canonical vertex matrix under GL(M) (or affine group with translation): Δ ≅ Δ' iff equal; Aut(Δ) as finite group; linear and affine equivalence.
as-functor: Section of isomorphism classes on Core.
why: none
origin: native
compute: Kreuzer–Skarke via maximal vertex–facet pairing matrix.
engines: Sage: LatticePolytopeClass.normal_form, LatticePolytopeClass.automorphism_group (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/lattice_polytope.html)
formal: new (groupoid classification)
needs: lattice-polytopes.from-points
test: All unimodular triangles are equivalent. not: equal area implies equivalent (area 3/2 triangles).
from: cap:discrete-geometry.lattice-polytopes

### lattice-polytopes.integer-hull
kind: functor
statement: P_I = conv(P∩M) for a rational polyhedron P; polyhedron; P = P_I integrality test; Gomory–Chvátal closure; integer decomposition property (normality): (kΔ∩M) = k-fold sums of Δ∩M; smooth polytopes.
as-functor: Interior operator (idempotent, monotone).
why: rational: truth, {y ≤ √2x, x,y ≥ 0} has non-polyhedral hull
origin: native
compute: Hilbert basis of the cone over P.
engines: Macaulay2: isNormal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html); Oscar: is_normal (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/CommutativeAlgebra/affine_algebras.md)
formal: new (.lattice-points)
needs: lattice-polytopes.lattice-points rational-cones.to-monoids
test: Reeve tetrahedron is not normal. not: polygons can be non-normal.
from: cap:discrete-geometry.polyhedra

### lattice-polytopes.nef-partition
kind: method
statement: Reflexive Δ with vertices partitioned into parts so that Δ = ΣΔ_i, 0 ∈ Δ_i; dual partition ∇_j; Batyrev–Borisov complete intersection Calabi–Yau and its Hodge numbers; anticanonical hypersurface case one part.
as-functor: Involution (Δ_i) ↔ (∇_i) exchanging h^{p,q} ↔ h^{d−p,q}.
why: none
origin: native
compute: Enumerate partitions; stringy E-function.
engines: Sage: NefPartition, NefPartition.hodge_numbers, LatticePolytopeClass.nef_partitions (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/lattice_polytope.html)
formal: new (combinatorial definition)
needs: lattice-polytopes.reflexive convex-polyhedra.operations
test: Quartic K3 (generic Picard number 1) and its mirror family (19). not: every partition of vertices is nef.
from: cap:discrete-geometry.lattice-polytopes
