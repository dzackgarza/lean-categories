# topological-manifolds: Topological manifolds
objects: Hausdorff second countable spaces M in which every point has an open neighbourhood homeomorphic to an open subset of k^d, for a nondiscrete topological field k (k = ℝ if not said otherwise) and some d ≥ 0
morphisms: continuous maps
kind: existence
paired-with: manifolds with a chosen atlas topological-manifolds.atlas, forgetting the atlas; the two categories are equivalent
equality: of spaces; homeomorphism is isomorphism; homotopy equivalence is coarser
forgets-to: topological-manifolds.forget
parallel-routes: opens and products computed as manifolds or as spaces agree


### topological-manifolds.atlas
kind: constructor
statement: An atlas: open cover (U_i) with homeomorphisms φ_i: U_i → φ_i(U_i) ⊂ k^{d} open; transition maps φ_jφ_i^{−1} on φ_i(U_i∩U_j). Gluing: opens V_i ⊂ k^d, homeomorphisms g_{ij}: V_{ij} → V_{ji} with g_{ii} = id, g_{jk}g_{ij} = g_{ik} give a space ⊔V_i/~, a manifold iff Hausdorff and second countable.
as-functor: Colimit of the gluing diagram; a manifold is the quotient of its atlas groupoid.
why: second countable: definition; Hausdorff: not implied by gluing (line with two origins)
origin: native
compute: Symbolic transition functions with domain conditions.
engines: Sage: TopologicalManifold, TopologicalManifold.chart, TopologicalManifold.atlas (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/manifold.html); Sage: Chart.transition_map, CoordChange (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/chart.html)
formal: mathlib ChartedSpace, ChartedSpaceCore, TopCat.GlueData (atlas; a space from charts; gluing along open sets)
needs: 082.topological-space 082.colimit
test: S^n: two stereographic charts, transition x ↦ x/|x|². not: every gluing of two lines along a common open subset is Hausdorff.
from: cat:manifolds:Manifolds cap:manifolds.topological-manifolds

### topological-manifolds.forget
kind: functor
statement: M ↦ underlying topological space; being a manifold is a property of the space.
as-functor: Fully faithful to topological spaces; image closed under open subspaces, finite products and countable disjoint unions, not under quotients or closed subspaces.
why: none
origin: native
compute: Identity on data.
engines: Sage: ManifoldSubset (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/subset.html)
formal: mathlib ChartedSpace
needs: topological-manifolds.atlas
test: Union of the coordinate axes in ℝ² is not in the image. not: closed subsets of manifolds are manifolds.
from:  ; category structure

### topological-manifolds.dimension
kind: method
statement: dim_x M = d with x ∈ U ≅ open in ℝ^d; well defined for M ≠ ∅ by invariance of domain; locally constant; dim M = d if constant. In terms of homology: H_i(M,M∖x;ℤ) = ℤ for i = d and 0 otherwise.
as-functor: Homeomorphism invariant; additive on products.
why: k = ℝ or ℂ or a local field: truth for ℝ and ℂ; over ℚ_p open balls of ℚ_p and ℚ_p² are homeomorphic and d belongs to the analytic atlas only
origin: native
compute: Read from a chart.
engines: Sage: TopologicalManifold.dimension, TopologicalManifold.dim (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/manifold.html)
formal: new (invariance of domain)
needs: topological-manifolds.atlas
test: S²×S¹: 3. not: for k = ℚ_p the homeomorphism type determines d.
from: op:manifolds:Manifolds.ParentMethods.dimension cat:manifolds:Manifolds.FiniteDimensional op:manifolds:Manifolds.SubcategoryMethods.FiniteDimensional

### topological-manifolds.is-connected
kind: decision
statement: M connected ⟺ path connected (k = ℝ). Components are open and closed, countably many, each a connected manifold.
as-functor: π_0: functor to countable sets; full subcategory of connected manifolds.
why: k = ℝ or ℂ: truth of path connectedness; over ℚ_p a nonempty positive-dimensional manifold is totally disconnected
origin: native
compute: Finite atlas with connected charts: connectivity of the intersection graph.
engines: none
formal: mathlib ConnectedSpace ; new for manifolds
needs: topological-manifolds.atlas 082.is-connected
test: S⁰ has 2 components. not: O(n) is connected.
from: cat:manifolds:Manifolds.Connected op:manifolds:Manifolds.SubcategoryMethods.Connected

### topological-manifolds.functions
kind: functor
statement: C(M,k) with pointwise operations; in a chart a function is φ_i-coordinates expression f∘φ_i^{−1}, glued on overlaps. Sheaf U ↦ C(U). Continuous maps M → N in charts: ψ_jfφ_i^{−1}.
as-functor: Contravariant functor to k-algebras; for compact M (k = ℝ) M ≅ maximal spectrum of C(M,ℝ).
why: compact: truth of the spectrum statement
origin: native
compute: Symbolic expressions with equality subject to simplification, so zero testing is only semi-decidable for elementary functions.
engines: Sage: ScalarField, ScalarField.expr, ScalarField.restrict (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/scalarfield.html); Sage: ContinuousMap, ContinuousMap.expression (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/continuous_map.html); Sage: TopologicalManifold.scalar_field_algebra (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/manifold.html)
formal: mathlib ContinuousMap, ContinuousMap.instCommRingOfIsTopologicalRing
needs: topological-manifolds.atlas compact-hausdorff-spaces.gelfand-duality
test: x²+y²+z² = 1 on S² as a scalar field. not: C(M) is a domain for connected M of positive dimension.
from: cap:manifolds.topological-manifolds

### topological-manifolds.constructions
kind: functor
statement: Open subsets; M×N with product charts; connected sum M#N along embedded closed d-balls of oriented connected manifolds with orientation reversing gluing; quotient M/G for a free properly discontinuous action, M → M/G a covering.
as-functor: Product is categorical. # makes oriented homeomorphism classes of connected d-manifolds a commutative monoid with unit S^d.
why: free and properly discontinuous: truth, ℝ/⟨−1⟩ is not a manifold without boundary; oriented: dependence of # on orientations
origin: native
compute: Product of atlases; fundamental domain charts.
engines: Sage: TopologicalManifold.open_subset (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/manifold.html); Sage: Torus, RealProjectiveSpace (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/catalog.html)
formal: mathlib TopologicalSpace.Opens.instChartedSpace, prodChartedSpace, MulAction.instChartedSpaceQuotient, isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul (opens, products, quotients by free properly discontinuous actions) ; new for the connected sum
needs: topological-manifolds.atlas 082.limit
test: T²#ℝP² ≅ ℝP²#ℝP²#ℝP². not: # is cancellative.
from: cap:manifolds.topological-manifolds

### topological-manifolds.fundamental-group
kind: method
statement: For a space X and x ∈ X: π_1(X,x) = loops at x modulo homotopy fixing ends, product = concatenation, first loop first. Change of base point along a path is conjugation. Van Kampen: pushout for a cover by path connected opens with path connected intersection containing x. For manifolds π_1 is countable; for compact manifolds finitely presented.
as-functor: Functor from pointed spaces to groups, homotopy invariant, preserves products.
why: path connected intersection: truth, otherwise S¹ = two arcs gives the trivial group
origin: native
compute: From a triangulation or CW structure, by cw-complexes.fundamental-group.
engines: Sage: SimplicialComplex.fundamental_group (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); GAP HAP: FundamentalGroup (https://github.com/gap-packages/hap/blob/master/lib/hap.gd); SnapPy: fundamental_group (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/orbifold.pyx)
formal: mathlib FundamentalGroup, FundamentalGroup.map, FundamentalGroup.fundamentalGroupMulEquivOfPath (the group and change of base point) ; new for van Kampen and the finiteness statements
needs: 082.homotopy 013.group 062.point
test: π_1(S¹) = ℤ, π_1(T²) = ℤ². not: π_1(X∨Y) = π_1(X)×π_1(Y).
from: cap:topology.remaining-constructive

### topological-manifolds.coverings
kind: cell
statement: X connected, locally path connected, semilocally simply connected: coverings of X ≃ π_1(X,x)-sets by the fibre at x; universal cover X̃ with deck group π_1; connected covers ↔ conjugacy classes of subgroups; Galois ↔ normal.
as-functor: Equivalence of categories, pullback along f: Y → X corresponds to restriction along π_1(f).
why: semilocally simply connected: truth, the Hawaiian earring has no universal cover; manifolds satisfy all three
origin: native
compute: Permutation representations of a presentation.
engines: SnapPy: cover, covers (https://github.com/3-manifolds/SnapPy/blob/master/dev/homology_test/hard_homology.py); GAP HAP: UniversalCover (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib IsCoveringMap, IsCoveringMap.monodromyFunctor, deck (the action on fibres and the deck group) ; lean-categories LeanCategories.Topology.IsUniversalCover, LeanCategories.Topology.SemilocallySimplyConnected (definitions) ; new for the equivalence and the existence of the universal cover
needs: topological-manifolds.fundamental-group 074.g-set
test: S¹: n-sheeted connected cover for each n ≥ 1. not: every covering is Galois.
from: cap:manifolds.topological-manifolds

### topological-manifolds.orientation
kind: method
statement: R-orientation: section of the local system x ↦ H_d(M,M∖x;R) by generators. ℤ-orientation exists iff w_1 = 0: π_1(M) → {±1}; orientations form a torsor under H⁰(M;±1). Orientation double cover M̃ → M.
as-functor: Oriented manifolds with local homeomorphisms of degree 1; the double cover is functorial for local homeomorphisms.
why: simply connected: sufficient; k = ℝ
origin: native
compute: Signs of transition Jacobians or of degrees on overlaps.
engines: Sage: TopologicalManifold.orientation, TopologicalManifold.set_orientation, TopologicalManifold.has_orientation (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/manifold.html)
formal: lean-categories LeanCategories.Topology.ROrientationData, LeanCategories.Topology.IsROrientableData (definitions) ; new for w_1, the torsor and the orientation cover
needs: topological-manifolds.dimension topological-manifolds.coverings
test: ℝP² has double cover S². not: ℝP³ is nonorientable.
from: cap:manifolds.topological-manifolds

### topological-manifolds.poincare-duality
kind: theorem
statement: M closed of dimension d, R-oriented with class [M] ∈ H_d(M;R): H^i(M;R) → H_{d−i}(M;R), α ↦ [M]∩α, is an isomorphism; for noncompact M use H_c^i. Degree: f_*[M] = deg(f)[N].
as-functor: Natural for degree 1 maps up to the projection formula f_*(f^*α∩x) = α∩f_*x.
why: closed and oriented: truth, ℤ-duality fails for ℝP²
origin: native
compute: Cap product on a triangulation.
engines: none
formal: lean-categories LeanCategories.Topology.singularCapProductChainMap (cap product on singular chains) ; new for the fundamental class and the theorem
needs: topological-manifolds.orientation simplicial-complexes.cohomology-ring
test: χ(M) = 0 for closed odd-dimensional M. not: H_i(M;ℤ) ≅ H_{d−i}(M;ℤ).
from: cap:manifolds.topological-manifolds

### topological-manifolds.intersection-form
kind: functor
statement: M closed oriented of dimension 4m: λ_M on H^{2m}(M;ℤ)/torsion, λ(a,b) = ⟨a∪b,[M]⟩, unimodular symmetric; signature σ(M). Dimension 4m+2: symplectic unimodular. Dimension 4, simply connected: λ and the Kirby–Siebenmann invariant classify M (Freedman); λ even forces ks = σ/8 mod 2.
as-functor: Contravariant functor on orientation preserving homotopy equivalences to unimodular lattices; λ_{M#N} = λ_M ⊥ λ_N, σ is a bordism invariant.
why: simply connected: truth of the classification
origin: native
compute: Cup products on middle cocycles.
engines: none
formal: lean-categories LeanCategories/Topology/FourManifoldIntersectionData.lean (the file does not compile with the pinned Mathlib; dimension 4, definitions relative to a supplied evaluation on [M]) ; new for general dimension, unimodularity and Freedman's theorem
needs: topological-manifolds.poincare-duality 034.lattice 034.signature 031.formed
test: K3 surface: U³⊥E_8(−1)². not: every unimodular lattice is the form of a smooth closed simply connected 4-manifold (E_8, by Rokhlin).
from: cap:manifolds.topological-manifolds

### topological-manifolds.surface-classification
kind: theorem
statement: Closed connected surfaces: Σ_g (χ = 2−2g, orientable, g ≥ 0) or N_h = #^hℝP² (χ = 2−h, h ≥ 1). With b boundary circles subtract b from χ. Complete invariants: orientability, χ, b.
as-functor: Classification of isomorphism classes of the groupoid of compact connected surfaces.
why: compact: truth, noncompact surfaces need the space of ends
origin: native
compute: Normalize an edge word; or compute χ and orientability of a triangulation.
engines: Sage: SurfaceOfGenus (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex_examples.html); Oscar: is_manifold (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md)
formal: new (classification)
needs: topological-manifolds.orientation topological-manifolds.constructions simplicial-complexes.euler-characteristic
test: Klein bottle = N_2. not: torus and Klein bottle are distinguished by χ.
from: cap:topology.remaining-constructive

### topological-manifolds.submanifold
kind: decision
statement: Subset S ⊂ M locally flat of codimension c: charts of M around points of S carrying S to k^{d−c}×0. Topological embeddings of compact manifolds: injective continuous maps.
as-functor: Pairs (M,S) with maps of pairs; intersection with opens.
why: locally flat: definition; the Alexander horned sphere is embedded in S³ but not locally flat
origin: native
compute: From a chart in which S is a coordinate slice.
engines: Sage: TopologicalSubmanifold, TopologicalSubmanifold.set_immersion, TopologicalSubmanifold.adapted_chart (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/topological_submanifold.html)
formal: mathlib Topology.IsEmbedding, Continuous.isClosedEmbedding (topological embeddings; injective continuous maps from a compact to a Hausdorff space) ; new for locally flat subsets
needs: topological-manifolds.atlas
test: Equator in S². not: an injective continuous map from a noncompact manifold is an embedding.
from: cap:manifolds.topological-manifolds

### topological-manifolds.with-boundary
kind: constructor
statement: Spaces locally open in ℝ^{d−1}×[0,∞); ∂M = points mapped to the hyperplane, a (d−1)-manifold without boundary, independent of charts; collar ∂M×[0,1) ⊂ M; double M∪_{∂M}M. Bordism: M ~ N iff M⊔−N = ∂W, W compact oriented.
as-functor: Interior and boundary are functors on homeomorphisms; bordism classes form a graded ring.
why: second countable: collar theorem
origin: native
compute: Boundary faces of a triangulation: (d−1)-simplices in one facet.
engines: GAP HAP: BoundaryOfPureRegularCWComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd); SnapPy: Triangulation (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/__init__.py)
formal: mathlib ModelWithCorners.boundary, ModelWithCorners.interior_union_boundary_eq_univ (the boundary for a chosen model) ; new for the independence of charts, collars, the double and bordism
needs: topological-manifolds.atlas topological-manifolds.orientation
test: ∂(Möbius band) = S¹. not: ℂP² bounds a compact oriented 5-manifold (σ = 1).
from: cap:manifolds.topological-manifolds
