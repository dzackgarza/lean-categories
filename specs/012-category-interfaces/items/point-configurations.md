# point-configurations: Point configurations, triangulations and secondary fans
objects: A = (a_i)_{i∈I}, I finite, a_i ∈ an affine space V over an ordered field (or lattice M), points may repeat; labels are chosen data
morphisms: affine maps f and maps of labels u with f(a_i) = b_{u(i)}
kind: chosen
paired-with: convex-polyhedra by convex hull (point-configurations.hull); lattice-polytopes with all lattice points
equality: as labelled families; affine equivalence; oriented matroid equality
forgets-to: point-configurations.hull
parallel-routes: none


### point-configurations.hull
kind: functor
statement: A ↦ conv{a_i}.
as-functor: Functor to convex polyhedra.
why: none
origin: native
compute: Convex hull.
engines: Sage: PointConfiguration, PointConfiguration.convex_hull (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/triangulation/all.html)
formal: mathlib convexHull, AffineMap.image_convexHull (functoriality)
needs: convex-polyhedra.from-points
test: 4 corners and the centre ↦ square. not: injective on configurations.
from: cap:discrete-geometry.triangulations

### point-configurations.circuits
kind: method
statement: Affine dependences, minimal ones with sign (Z⁺,Z⁻); oriented matroid / chirotope χ(B) = sign det; Gale dual configuration.
as-functor: Isomorphism invariants; Gale duality is an involution on spanning vector configurations up to linear equivalence.
why: none
origin: native
compute: Determinants, kernels.
engines: Sage: PointConfiguration.circuits, PointConfiguration.Gale_transform (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/triangulation/point_configuration.html); Macaulay2: orientedCircuits, chirotope (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Topcom/html/index.html)
formal: mathlib affineIndependent_iff (independence as absence of affine dependences), Convex.radon_partition (a dependent family has disjoint parts with meeting hulls) ; new signed circuits and chirotope and Gale dual
needs: point-configurations.hull 025.kernel
test: Square: one circuit ({1,3},{2,4}). not: chirotope determines A up to affine maps.
from: cap:discrete-geometry.triangulations

### point-configurations.triangulations
kind: method
statement: Sets of maximal-dimensional label simplices covering conv A, meeting in common faces; polyhedral subdivisions poset (Baues); fine (all labels), regular, star, unimodular; placing and pushing triangulation; bistellar flips and flip graph.
as-functor: Finite set functor on isomorphisms.
why: none
origin: native
compute: Flip search from a placing triangulation; exhaustive by chirotope.
engines: Sage: PointConfiguration.triangulations_list, PointConfiguration.placing_triangulation, Triangulation.adjacency_graph (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/triangulation/point_configuration.html); Macaulay2: allTriangulations, flipGraph (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Triangulations/html/index.html); Oscar: all_triangulations (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/Polyhedra/auxiliary.md)
formal: new (.circuits)
needs: point-configurations.circuits simplicial-complexes.complex
test: Convex n-gon: Catalan number C_{n−2}. not: the flip graph is connected for every A.
from: cap:discrete-geometry.triangulations

### point-configurations.regular
kind: decision
statement: A subdivision is regular iff it is the lower hull projection of heights ω ∈ K^I; certificate ω or infeasibility vector.
as-functor: ω ↦ S(ω) constant on relative interiors of secondary cones.
why: none
origin: native
compute: Linear programming on local folding conditions.
engines: Macaulay2: isRegularTriangulation, regularTriangulationWeights (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Triangulations/html/index.html) ; Oscar: is_regular (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/matroids.md)
formal: new (linear inequalities)
needs: point-configurations.triangulations convex-polyhedra.optimize
test: All triangulations of polygons. not: every triangulation of two nested triangles is regular.
from: cap:discrete-geometry.triangulations

### point-configurations.secondary-fan
kind: constructor
statement: Complete fan in K^I with lineality = affine functions on A (dim+1), cones = closures of {ω: S(ω) = S}; maximal cones ↔ regular triangulations; equals normal fan (up to sign) of the secondary polytope conv{GKZ(T)}, GKZ(T)_i = Σ_{σ∋i}vol σ, dimension |I|−dim−1.
as-functor: Functor of A on isomorphisms.
why: A spanning: truth of dimension
origin: native
compute: Enumerate regular triangulations through flips.
engines: Sage: PointConfiguration.secondary_polytope, Triangulation.gkz_phi (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/triangulation/point_configuration.html); Macaulay2: secondaryFan, gkzVector (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Triangulations/html/index.html); Oscar: secondary_polytope, secondary_cone (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/Polyhedra/auxiliary.md)
formal: new (.regular)
needs: point-configurations.regular polyhedral-fans.fan convex-polyhedra.volume
test: n-gon: associahedron of dimension n−3. not: nonregular triangulations are vertices.
from: cap:discrete-geometry.triangulations ; spec 007 toric pairs
