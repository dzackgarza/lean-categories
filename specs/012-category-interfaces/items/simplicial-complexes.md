# simplicial-complexes: Abstract simplicial complexes
objects: pairs K = (V,Δ) with V a set and Δ a set of finite subsets of V, closed under subsets, with ∅ ∈ Δ and {v} ∈ Δ for every v ∈ V; F ∈ Δ is a face of dimension |F|−1
morphisms: simplicial maps: functions f: V → V' with f(F) ∈ Δ' for all F ∈ Δ (a map may identify vertices)
kind: both-none
paired-with: complexes with a total order of the vertices, used by simplicial-complexes.ordered-product and simplicial-complexes.chains, forgetting the order
equality: of complexes on the same V as sets of faces; isomorphism is simplicial-complexes.is-isomorphic; homeomorphic realizations are a third, coarser relation
forgets-to: simplicial-complexes.to-vertices simplicial-complexes.faces simplicial-complexes.realization
parallel-routes: realization of the order complex of the face poset against realization: simplicial-complexes.barycentric


### simplicial-complexes.complex
kind: constructor
statement: For a family 𝓕 of finite subsets of V covering V: Δ(𝓕) = {G : G ⊂ F for some F ∈ 𝓕} ∪ {∅} is the least complex containing 𝓕; every complex arises (𝓕 = Δ). Repeated or nested members of 𝓕 do not change Δ(𝓕).
as-functor: Left adjoint of the inclusion of complexes on V into subsets of the set of finite subsets of V.
why: faces finite: definition, an infinite set all of whose finite subsets are faces is not itself a face; 𝓕 finite only for listing Δ
origin: native
compute: Store the maximal members; membership by subset test.
engines: Sage: SimplicialComplex, SimplicialComplex.add_face, SimplicialComplex.remove_face (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: simplicial_complex (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); Macaulay2: simplicialComplex (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html); GAP HAP: MaximalSimplicesToSimplicialComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib AbstractSimplicialComplex
needs: 001.finitely-supported-functions 008.poset
test: 𝓕 = {12,23}: faces ∅,1,2,3,12,23. not: {13} is a face of it.
from: cap:topology.finite-simplicial-complex cat:simplicial_complexes:SimplicialComplexes

### simplicial-complexes.to-vertices
kind: functor
statement: (V,Δ) ↦ V.
as-functor: Faithful functor to sets; left adjoint V ↦ (V, subsets of size ≤ 1); right adjoint V ↦ (V, all finite subsets).
why: none
origin: native
compute: Projection.
engines: Sage: SimplicialComplex.vertices (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Macaulay2: vertices (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html)
formal: new (forgetful functor)
needs: simplicial-complexes.complex
test: Boundary of a triangle ↦ 3 points. not: conservative: the discrete complex on 2 points maps bijectively on vertices to an edge without being isomorphic to it.
from:  ; category structure

### simplicial-complexes.is-isomorphic
kind: decision
statement: K ≅ K' iff a bijection V → V' carries Δ onto Δ'; it then carries facets to facets when every face lies in a facet. Aut(K) is a subgroup of Sym(V).
as-functor: Isomorphism relation of the category; Aut is functorial on isomorphisms.
why: finite V: algorithm; every face in a facet: truth of the facet form, automatic for finite-dimensional K
origin: native
compute: Graph isomorphism of the bipartite vertex–facet graph.
engines: Sage: SimplicialComplex.is_isomorphic, SimplicialComplex.automorphism_group (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: automorphism_group (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/matroids.md)
formal: new (isomorphism of complexes)
needs: simplicial-complexes.facets graphs.isomorphism
test: Two hexagon boundaries with different labels are isomorphic, Aut of order 12. not: complexes with equal f-vector are isomorphic.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.faces
kind: functor
statement: Face poset 𝓕(K) = Δ∖{∅} ordered by inclusion; faces of dimension d: F_d(K); a simplicial map gives the monotone map F ↦ f(F).
as-functor: Functor to posets; F_0 = V. Faithful, not full.
why: none
origin: native
compute: Generate subsets of facets by dimension, deduplicate.
engines: Sage: SimplicialComplex.faces, SimplicialComplex.n_faces, SimplicialComplex.face_iterator (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Sage: GenericCellComplex.face_poset (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html); Macaulay2: faces (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html); Oscar: face_poset (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/posets.md)
formal: mathlib AbstractSimplicialComplex (set of nonempty faces), PreAbstractSimplicialComplex.map (image complex) ; new for the functor to posets
needs: simplicial-complexes.complex 008.poset
test: Boundary of a 3-simplex: 4, 6, 4 faces in dimensions 0,1,2. not: a monotone map of face posets always comes from a simplicial map.
from: op:simplicial_complexes:SimplicialComplexes.ParentMethods.faces

### simplicial-complexes.facets
kind: method
statement: Facets = maximal faces. If dim K < ∞ every face lies in a facet and K = Δ(facets). Pure: all facets have the same dimension.
as-functor: Invariant under isomorphism only; simplicial maps need not send facets to facets.
why: finite-dimensional: truth, the complex of all finite subsets of ℕ has no facet
origin: native
compute: Remove dominated members of a generating family.
engines: Sage: SimplicialComplex.facets, SimplicialComplex.maximal_faces, SimplicialComplex.is_pure (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: facets (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); Macaulay2: facets (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html)
formal: mathlib Maximal, Geometry.SimplicialComplex.facets (geometric complexes) ; new for abstract complexes, generation by facets and purity
needs: simplicial-complexes.faces 008.maximal-elements
test: {12,23,4}: facets 12, 23, 4; not pure. not: every complex is generated by its facets.
from: op:simplicial_complexes:SimplicialComplexes.ParentMethods.facets

### simplicial-complexes.dimension
kind: method
statement: dim K = sup{|F|−1 : F ∈ Δ} ∈ {−1,0,1,…,∞}; dim({∅}) = −1. K is finite iff V is finite; a finite K has finite dimension.
as-functor: Monotone along injective simplicial maps.
why: finite: needed only for a maximum; the supremum exists always
origin: native
compute: Largest facet size minus one.
engines: Sage: SimplicialComplex.dimension (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: dim (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); Macaulay2: dim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html)
formal: new (supremum of cardinalities)
needs: simplicial-complexes.faces 005.cardinality
test: Boundary of a tetrahedron: 2. not: finite dimension implies finite.
from: op:simplicial_complexes:SimplicialComplexes.Finite.ParentMethods.dimension cat:simplicial_complexes:SimplicialComplexes.Finite

### simplicial-complexes.limits-colimits
kind: universal
statement: Product: vertex set V×W, faces the finite F with both projections faces. Equalizer: induced subcomplex. Coproduct: disjoint union. Colimit: colimit of vertex sets with images of faces.
as-functor: simplicial-complexes.to-vertices preserves all limits and colimits. Realization preserves coproducts but not products.
why: none
origin: native
compute: Compute on vertices, then generate faces.
engines: Sage: SimplicialComplex.disjoint_union (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html)
formal: new (topological category over sets)
needs: simplicial-complexes.to-vertices 001.limit 001.colimit
test: Product of two edges = full 3-simplex on 4 vertices, realization of dimension 3. not: |K×L| ≅ |K|×|L| for this product.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.ordered-product
kind: functor
statement: K, L with total orders on vertices: K ×_o L has faces the chains {(v_0,w_0) < … < (v_r,w_r)} for the product order with {v_i} ∈ K, {w_i} ∈ L.
as-functor: Functor on ordered complexes and maps weakly monotone on each face; |K ×_o L| → |K|×|L| is a homeomorphism if K and L are locally finite.
why: locally finite: truth of the homeomorphism for the product topology; without it use the compactly generated product
origin: native
compute: Shuffles of each pair of facets.
engines: Sage: SimplicialComplex.product (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: simplicial_product (https://github.com/oscar-system/Oscar.jl/blob/master/src/Combinatorics/SimplicialComplexes.jl); GAP HAP: DirectProductOfSimplicialComplexes (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: new (simplicial-set product of the ordered nerves)
needs: simplicial-complexes.limits-colimits simplicial-complexes.realization
test: Two edges: 2 triangles. not: independent of the vertex orders as a complex.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.subcomplexes
kind: method
statement: For F ∈ Δ: star = {G : G∪F ∈ Δ}; link = {G : G∩F = ∅, G∪F ∈ Δ}; deletion; induced K[W] = {G ∈ Δ : G ⊂ W}; d-skeleton. Subcomplexes form a complete distributive lattice.
as-functor: Skeleton is an endofunctor; link is functorial for simplicial maps that are injective on the star.
why: none
origin: native
compute: Filter faces; intersect facets.
engines: Sage: SimplicialComplex.star, SimplicialComplex.link, SimplicialComplex.n_skeleton, SimplicialComplex.generated_subcomplex, SimplicialComplex.intersection (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: link_subcomplex, star_subcomplex (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); Macaulay2: link, star, skeleton (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html)
formal: mathlib AbstractSimplicialComplex (complete lattice of complexes on a vertex type), Geometry.SimplicialComplex.ofSubcomplex ; new for star, link, deletion, induced subcomplex and skeleton
needs: simplicial-complexes.faces
test: Link of a vertex in the octahedron boundary: a 4-cycle. not: the link of F contains F for F ≠ ∅.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.join
kind: functor
statement: K * L on V ⊔ W with faces F ⊔ G. Cone CK = pt * K; suspension ΣK = S⁰ * K. |K*L| ≅ |K| * |L| for finite K, L.
as-functor: Symmetric monoidal structure, unit {∅}; bifunctor.
why: finite: truth of the homeomorphism for the quotient topology on joins; locally finite with compactly generated topology also suffices
origin: native
compute: Unions of pairs of facets.
engines: Sage: SimplicialComplex.join, SimplicialComplex.cone, SimplicialComplex.suspension, SimplicialComplex.wedge (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html)
formal: new (join of complexes)
needs: simplicial-complexes.complex
test: S⁰*S⁰*S⁰ = octahedron boundary. not: H̃_n(K*L) = ⊕ H̃_i(K)⊗H̃_{n−i}(L): the degree shift is n−1 and Tor terms occur.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.barycentric
kind: cell
statement: sd K = order complex of 𝓕(K): faces are chains F_0 ⊂ … ⊂ F_r of nonempty faces. |sd K| → |K|, vertex F ↦ barycentre of F, extended linearly, is a homeomorphism.
as-functor: Natural isomorphism of realizations as sets of points for injective simplicial maps; for general maps |sd f| and |f| are homotopic, not equal.
why: none
origin: native
compute: Chains of the face poset. Stellar subdivision at one face uses the same formula on its star.
engines: Sage: SimplicialComplex.barycentric_subdivision, SimplicialComplex.stellar_subdivision (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Macaulay2: barycentricSubdivision (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html)
formal: new ; mathlib SSet.sd (simplicial sets) ; lean-categories LeanCategories/Topology/BarycentricSubdivision.lean (flags and barycentres of the standard simplex)
needs: simplicial-complexes.faces simplicial-complexes.realization finite-posets.chains-and-order-complex
test: sd of a triangle has 6 triangles. not: sd K ≅ K for some K of dimension ≥ 1 with an edge and finitely many vertices.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.one-skeleton
kind: universal
statement: sk_1 K is a graph with a loop understood at every vertex; clique complex Cl(G) = finite sets of pairwise adjacent vertices. Hom(sk_1 K, G) = Hom(K, Cl(G)). K is flag iff K = Cl(sk_1 K).
as-functor: Cl is fully faithful and right adjoint to sk_1 (reflexive graphs).
why: none
origin: native
compute: Maximal cliques by Bron–Kerbosch; flag test by minimal nonfaces of size 2.
engines: Sage: SimplicialComplex.graph, SimplicialComplex.is_flag_complex, SimplicialComplex.minimal_nonfaces (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: minimal_nonfaces (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); Macaulay2: cliqueComplex (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/EdgeIdeals/html/index.html)
formal: new ; mathlib Geometry.SimplicialComplex.ofSimpleGraph (a graph as a geometric complex)
needs: simplicial-complexes.complex graphs.graph
test: Boundary of a triangle is not flag; 4-cycle is flag. not: every graph map of 1-skeleta extends to K for non-flag targets.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.realization
kind: functor
statement: |K| = {t: V → [0,1] : supp t ∈ Δ, Σ t(v) = 1} with the weak topology of its closed simplices; |f|(t)(w) = Σ_{f(v)=w} t(v). |K| is a CW complex, compact iff K is finite, connected iff K is.
as-functor: Functor to Hausdorff spaces; a contiguous pair of maps has homotopic realizations.
why: locally finite: only for equality of the weak topology and the metric topology
origin: native
compute: Coordinates t; no algorithm needed.
engines: none
formal: mathlib Geometry.SimplicialComplex.onFinsupp, Geometry.SimplicialComplex.space (the set of points) ; new for the weak topology, the CW structure and functoriality
needs: simplicial-complexes.complex 082.colimit
test: Full complex on 3 points: a closed triangle. not: the weak topology is metrizable for a vertex with infinitely many edges.
from: cap:topology.remaining-constructive

### simplicial-complexes.contiguity
kind: cell
statement: f, g: K → L contiguous: f(F) ∪ g(F) ∈ L for all F ∈ K. Contiguity classes = equivalence classes generated. For finite K every continuous |K| → |L| is homotopic to |φ| with φ: sd^n K → L simplicial for some n.
as-functor: 2-cells of simplicial complexes; realization sends them to homotopies.
why: finite K: truth of one uniform n (simplicial approximation)
origin: native
compute: Test on facets; approximation by vertex stars and Lebesgue number.
engines: Sage: SimplicialComplexMorphism.is_contiguous_to (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex_morphism.html)
formal: new (contiguity)
needs: simplicial-complexes.realization simplicial-complexes.barycentric 082.homotopy
test: Two constant maps to the ends of an edge are contiguous. not: homotopic realizations imply contiguous.
from: cap:topology.remaining-constructive

### simplicial-complexes.chains
kind: functor
statement: C_d(K;R) = free R-module on ordered faces [v_0,…,v_d] modulo [v_{σ0},…] = sgn(σ)[v_0,…], ∂[v_0,…,v_d] = Σ(−1)^i[…,v̂_i,…]; reduced version has C_{−1} = R. Relative: C(K,L) = C(K)/C(L), L a subcomplex.
as-functor: Functor to complexes of R-modules; a degenerate image goes to 0; C(K;R) = C(K;ℤ)⊗R.
why: none
origin: native
compute: Choose a vertex order; sparse signed incidence matrices.
engines: Sage: SimplicialComplex.chain_complex (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: chain_complex (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/CommutativeAlgebra/ModulesOverMultivariateRings/complexes.md); Macaulay2: boundaryMap (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html); GAP HAP: ChainComplexOfSimplicialComplex, ChainComplexOfSimplicialPair (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: new (AlgebraicTopology.alternatingFaceMapComplex of the ordered nerve)
needs: simplicial-complexes.faces 025.free 081.object
test: Edge: ∂[0,1] = [1]−[0]. not: ∂ is independent of the vertex order as a matrix.
from: cap:topology.simplicial-chain-complex

### simplicial-complexes.homology
kind: functor
statement: H_d(K;R) = H_d(C(K;R)); relative H_d(K,L;R) with its long exact sequence; reduced H̃; natural isomorphism with singular homology of |K|. Representatives are cycles.
as-functor: Functor to graded R-modules, equal on contiguous maps.
why: R = ℤ or a computable principal ideal domain or field, K finite: algorithm
origin: native
compute: Smith normal form after collapsing a discrete Morse matching.
engines: Sage: GenericCellComplex.homology, GenericCellComplex.betti, GenericCellComplex.cohomology, GenericCellComplex.is_acyclic (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html); Oscar: homology (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); Macaulay2: homology (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html); GAP HAP: ContractSimplicialComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: new ; mathlib AlgebraicTopology.singularHomologyFunctor (singular homology of spaces), SSet.homology (homology of simplicial sets)
needs: simplicial-complexes.chains 081.homology matrices-r.smith-form
test: 6-vertex ℝP²: H_1(ℤ) = ℤ/2, H_2(ℤ) = 0, H_2(𝔽_2) = 𝔽_2. not: H_d(K;R) = H_d(K;ℤ)⊗R.
from: cap:topology.simplicial-homology

### simplicial-complexes.cohomology-ring
kind: functor
statement: H^*(K;R) with (α∪β)[v_0…v_{p+q}] = α[v_0…v_p]β[v_p…v_{p+q}] for a vertex order; associative, graded commutative on cohomology; cap product; over 𝔽_p Steenrod operations.
as-functor: Contravariant functor to graded commutative R-algebras.
why: R commutative; field coefficients: for a basis and H^* = dual of H_*
origin: native
compute: Alexander–Whitney diagonal; chain contraction from an algebraic topological model.
engines: Sage: GenericCellComplex.cohomology_ring, GenericCellComplex.algebraic_topological_model, GenericCellComplex.alexander_whitney (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html); GAP HAP: CohomologyRingOfSimplicialComplex (https://github.com/gap-packages/hap/blob/master/lib/Manifolds/manifolds.gi)
formal: new ; lean-categories LeanCategories/Topology/CohomologyRingData.lean (front-face and back-face cup product of singular cochains), LeanCategories/Topology/SingularCapProduct.lean (cap product on singular chains)
needs: simplicial-complexes.homology dg-algebras.homology-algebra
test: Torus: product of the two degree 1 generators spans H². not: S²∨S¹∨S¹ has the same ring as the torus.
from: cap:topology.remaining-constructive

### simplicial-complexes.euler-characteristic
kind: method
statement: f_d = #F_d; χ(K) = Σ_{d≥0} (−1)^d f_d = Σ(−1)^d rk H_d(K;R) for any field R; f-polynomial; h-vector by Σ h_i x^{n−i} = Σ f_{i−1}(x−1)^{n−i}, n = dim K+1; g_i = h_i−h_{i−1}; refined f- and h-triangles.
as-functor: χ is additive on unions: χ(K∪L) = χ(K)+χ(L)−χ(K∩L); invariant under homotopy equivalence.
why: finite: definition of the numbers
origin: native
compute: Count faces by dimension.
engines: Sage: SimplicialComplex.f_vector, SimplicialComplex.h_vector, SimplicialComplex.g_vector, SimplicialComplex.h_triangle (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: euler_characteristic, f_vector, h_vector (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); Macaulay2: fVector (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html)
formal: new ; mathlib HomologicalComplex.eulerChar, HomologicalComplex.homologyEulerChar (chain complexes)
needs: simplicial-complexes.faces simplicial-complexes.homology 081.euler-characteristic
test: Octahedron: f = (6,12,8), h = (1,3,3,1), χ = 2. not: h_i ≥ 0 for every complex.
from: cap:topology.remaining-constructive

### simplicial-complexes.is-connected
kind: decision
statement: K connected: K ≠ {∅} and any two vertices are joined by an edge path; components of K correspond to components of |K|; H_0(K;ℤ) = free on components.
as-functor: Components: functor to sets, left adjoint of the discrete-complex functor.
why: finite: algorithm
origin: native
compute: Graph search on the 1-skeleton.
engines: Sage: GenericCellComplex.is_connected (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html); Sage: SimplicialComplex.connected_component (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: is_connected (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/matroids.md)
formal: mathlib SimpleGraph.Connected (edge paths in the graph sk_1 K) ; new for the components of |K| and H_0
needs: simplicial-complexes.one-skeleton graphs.connected-components
test: Edge plus isolated vertex: 2 components. not: connected complexes are closed under induced subcomplexes.
from: cat:simplicial_complexes:SimplicialComplexes.Connected op:simplicial_complexes:SimplicialComplexes.SubcategoryMethods.Connected

### simplicial-complexes.fundamental-group
kind: method
statement: For v ∈ V, K connected: π_1(|K|,v) = generators g_{ab} for edges, relations g_{ab} = 1 on a maximal tree, g_{ab}g_{ba} = 1, g_{ab}g_{bc} = g_{ac} for triangles. Every group is π_1 of some 2-dimensional complex.
as-functor: Functor on complexes with chosen vertex; the tree changes the presentation, not the group.
why: finite: finite presentation; without it generators are infinite
origin: native
compute: Spanning tree; Tietze simplification.
engines: Sage: SimplicialComplex.fundamental_group (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: fundamental_group (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); GAP HAP: FundamentalGroupSimplicialTwoComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: new (edge path group)
needs: simplicial-complexes.one-skeleton presented-groups.presentation topological-manifolds.fundamental-group
test: 6-vertex ℝP²: ℤ/2. not: triviality of π_1 is decidable for finite complexes.
from: cap:topology.remaining-constructive

### simplicial-complexes.alexander-dual
kind: method
statement: Δ on a finite ground set W, |W| = n, not all points required to be vertices, Δ ≠ 2^W: Δ^∨ = {W∖F : F ∉ Δ}; Δ^∨∨ = Δ; H̃_i(Δ^∨;R) ≅ H̃^{n−i−3}(Δ;R).
as-functor: Order-reversing involution on proper subcomplexes of 2^W.
why: W finite: definition and truth of the duality
origin: native
compute: Complements of minimal nonfaces are the facets of Δ^∨.
engines: Sage: SimplicialComplex.alexander_dual (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: alexander_dual (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); Macaulay2: dual (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html)
formal: new (Alexander duality)
needs: simplicial-complexes.homology
test: n = 3, Δ = three points: complements of the three edges are points, so Δ^∨ = Δ. not: Δ^∨ depends only on Δ and not on W.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.combinatorial-decision
kind: decision
statement: Pure K of dimension d. Shellable: facets ordered so that each F_j ∩ (F_1∪…∪F_{j−1}) is pure of dimension d−1. Cohen–Macaulay over k: H̃_i(lk F;k) = 0 for i < dim lk F, all F ∈ Δ. Pseudomanifold: every (d−1)-face in exactly 2 facets, dual graph connected. Partitionable: Δ = disjoint union of intervals [R_i,F_i].
as-functor: Properties invariant under isomorphism; shellable ⇒ Cohen–Macaulay over every k.
why: finite: definition of shelling
origin: native
compute: Links and homology; shelling by backtracking (NP-complete).
engines: Sage: SimplicialComplex.is_shellable, SimplicialComplex.is_shelling_order, SimplicialComplex.is_cohen_macaulay, SimplicialComplex.is_pseudomanifold, SimplicialComplex.is_partitionable, SimplicialComplex.is_balanced (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html)
formal: new (combinatorial properties)
needs: simplicial-complexes.subcomplexes simplicial-complexes.homology simplicial-complexes.facets
test: Dunce hat: Cohen–Macaulay, not shellable. not: 6-vertex ℝP² is Cohen–Macaulay over 𝔽_2.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.discrete-morse
kind: method
statement: Acyclic matching on the Hasse diagram of 𝓕(K) with critical faces c_d of dimension d: |K| ≃ CW complex with c_d cells of dimension d; c_d ≥ rk H_d(K;k). Elementary collapse removes a free face and the unique facet above it.
as-functor: Not functorial for all simplicial maps; natural for maps respecting matchings.
why: finite: algorithm; for infinite K a properness condition is needed for the homotopy equivalence
origin: native
compute: Greedy coreduction; optimal matching is NP-hard.
engines: Sage: algebraic_topological_model (https://doc.sagemath.org/html/en/reference/homology/sage/homology/algebraic_topological_model.html); GAP HAP: CriticalCellsOfRegularCWComplex, ContractedComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: new (acyclic matching)
needs: simplicial-complexes.faces simplicial-complexes.homology
test: Any triangulated disc with a shelling collapses to a point. not: contractible implies collapsible (dunce hat).
from: cap:topology.remaining-constructive

### simplicial-complexes.stanley-reisner
kind: functor
statement: k[K] = k[x_v : v ∈ V]/(∏_{v∈F}x_v : F ∉ Δ); Krull dimension dim K+1; Hilbert series h_K(t)/(1−t)^{dim K+1}; β_{i,W} = dim H̃_{|W|−i−1}(K[W];k).
as-functor: Contravariant functor: f ↦ (x_w ↦ Σ_{f(v)=w}x_v).
why: V finite: the sum and the dimension; k a field: graded Betti numbers
origin: native
compute: Minimal nonfaces generate the ideal; Hochster's formula for Betti numbers.
engines: Sage: SimplicialComplex.stanley_reisner_ring, SimplicialComplex.bigraded_betti_numbers, SimplicialComplex.is_golod (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Oscar: stanley_reisner_ring, stanley_reisner_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md); Macaulay2: ideal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/SimplicialComplexes/html/index.html)
formal: new (face ring)
needs: simplicial-complexes.one-skeleton simplicial-complexes.homology 035.free-commutative-algebra 022.quotient
test: Boundary of a triangle: k[x,y,z]/(xyz). not: Betti numbers are independent of k.
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.moment-angle
kind: functor
statement: Z_K = ⋃_{F∈Δ} (D²)^F × (S¹)^{V∖F} ⊂ (D²)^V with its (S¹)^V action; H^*(Z_K;k) ≅ Tor_{k[x_v]}(k[K],k); real version with (D¹,S⁰).
as-functor: Functor on injective simplicial maps.
why: V finite: compactness; the torus acts always
origin: native
compute: Cellular model by products of cubical or disc cells; Tor from Koszul complex.
engines: Sage: SimplicialComplex.moment_angle_complex (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html); Sage: MomentAngleComplex (https://doc.sagemath.org/html/en/reference/topology/sage/topology/moment_angle_complex.html)
formal: new (polyhedral product)
needs: simplicial-complexes.stanley-reisner cw-complexes.product
test: K = boundary of a triangle: Z_K = S⁵. not: Z_K is a manifold for every K.
from: cap:topology.remaining-constructive

### simplicial-complexes.persistence
kind: method
statement: A filtration K_0 ⊂ K_1 ⊂ … ⊂ K_m gives H_d(K_0;k) → … → H_d(K_m;k), a graded k[t]-module, isomorphic to a unique multiset of intervals [a,b) (b ≤ ∞).
as-functor: Functor from filtered complexes to k[t]-modules; the interval decomposition is unique up to order but not natural.
why: k a field, K finite: truth, over ℤ there is no interval decomposition
origin: native
compute: Column reduction of the filtered boundary matrix.
engines: Sage: FilteredSimplicialComplex, FilteredSimplicialComplex.persistence_intervals, FilteredSimplicialComplex.betti_number (https://doc.sagemath.org/html/en/reference/topology/sage/topology/filtered_simplicial_complex.html); GAP HAP: PersistentBettiNumbers, BarCodeOfFilteredPureCubicalComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: new (persistence modules)
needs: simplicial-complexes.homology 081.filtered-complex
test: Points at 0, joined at 1: H_0 intervals [0,∞),[0,1). not: the interval basis is canonical.
from: cap:topology.remaining-constructive

### simplicial-complexes.surgery
kind: method
statement: Connected sum: for facets F ⊂ K, F' ⊂ L of dimension d ≥ 1 and a bijection φ: F → F', glue along φ and delete the open facet; F, F' then are not faces. Bistellar flip: replace A*∂B by ∂A*B when lk A = ∂B, B ∉ Δ; combinatorially equivalent closed manifolds are joined by flips (Pachner).
as-functor: Not functorial; depends on (F,F',φ).
why: closed combinatorial manifolds: truth of the flip theorem
origin: native
compute: Rename vertices, take facets.
engines: Sage: SimplicialComplex.connected_sum (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex.html)
formal: new (gluing construction)
needs: simplicial-complexes.limits-colimits simplicial-complexes.subcomplexes
test: Two octahedra glued: 9 vertices, 14 triangles, a sphere. not: the homeomorphism type never depends on φ (ℂP²#ℂP² against ℂP²#−ℂP²).
from: cap:topology.finite-simplicial-complex

### simplicial-complexes.examples
kind: constructor
statement: Named complexes with stated vertex and facet counts: simplex, sphere ∂Δ^{n+1}, 7-vertex torus, 6-vertex ℝP², 9-vertex ℂP² (36 facets), 16-vertex K3 surface (288 facets), Poincaré sphere (16 vertices), dunce hat (8), Barnette sphere, Rudin and Ziegler balls, matching and chessboard complexes.
as-functor: Terminal-object points of the groupoid of complexes; the constructors only need the parameters.
why: none
origin: native
compute: Stored facets; check homology and counts.
engines: Sage: K3Surface, ComplexProjectivePlane, PoincareHomologyThreeSphere, DunceHat, BarnetteSphere, RudinBall, MatchingComplex, ChessboardComplex (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_complex_examples.html); Oscar: complex_projective_plane (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/simplicialcomplexes.md)
formal: new (tables)
needs: simplicial-complexes.complex simplicial-complexes.homology
test: K3: f = (16,120,560,720,288), χ = 24. not: the Poincaré sphere is simply connected.
from: cap:topology.finite-simplicial-complex
