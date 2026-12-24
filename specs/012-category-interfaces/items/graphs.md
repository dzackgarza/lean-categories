# graphs: Graphs
objects: Undirected graphs G = (V,E,ends) with ends: E → Sym²(V); simple graphs are those with ends injective and avoiding the diagonal, equivalently a symmetric irreflexive relation on V; V may be infinite.
morphisms: Homomorphisms: pairs V → V', E → E' commuting with ends (for simple graphs, maps of vertices preserving adjacency); isomorphisms, embeddings and minors are further relations.
kind: existence
paired-with: graphs with an ordering of the vertices (adjacency matrices), with an embedding, with a weighting (networks)
equality: Equality of vertex and edge sets with incidence; isomorphism is a separate decision.
forgets-to: 001.map (vertices)
parallel-routes: none

### graphs.graph
kind: constructor
statement: From vertices and edges, an adjacency relation or matrix, an incidence matrix, lists of neighbours; loops and multiple edges allowed or not; vertex and edge sets, order, size, adjacency test, neighbours, density; labels are functions on V and E.
as-functor: Graphs with edge maps are the comma category (id_Set ↓ Sym²). Not a presheaf category: functors on the walking edge with involution have two arcs per loop, or half-edges, and more automorphisms at loops.
why: the relation form needs no finiteness; order and size are cardinals
origin: native
compute: adjacency lists
engines: Sage: sage.graphs.graph Graph (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.generic_graph GenericGraph.{vertices, edges, order, size, neighbors, has_edge, has_vertex, edge_boundary, vertex_boundary, adjacency_matrix, incidence_matrix, density, loops, to_dictionary} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph_input {from_adjacency_matrix, from_incidence_matrix} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_input.html); Macaulay2: graph (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), adjacencyMatrix, neighbors; GAP Digraphs: Digraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/digraph.gd), DigraphNrEdges (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd)
formal: mathlib SimpleGraph, Graph (vertices, edges and incidence as a relation, loops and multiple edges allowed), SimpleGraph.edgeSet, SimpleGraph.adjMatrix, SimpleGraph.incMatrix, Graph.toSimpleGraph ; new for the category of graphs with edge maps
needs: 001.map
test: K_n has n(n−1)/2 edges; not: a simple graph is determined by its degree sequence.
from: op:graphs:Graphs.ParentMethods.vertices op:graphs:Graphs.ParentMethods.edges cat:graphs:Graphs op:graphs:Graphs.ParentMethods.dimension op:graphs:Graphs.ParentMethods.faces op:graphs:Graphs.ParentMethods.facets cap:graphs.finite-construction cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.graph Graph.{convexity_properties, graph6_string, sparse6_string, to_undirected, write_to_eps} graphs.graph_input * graphs.views EdgesView graphs.graph_list *

### graphs.simplicial-complex
kind: functor
statement: A simple graph as a simplicial complex of dimension at most one: faces are the empty set, vertices and edges, facets the edges and isolated vertices; the clique complex and its complement version, the independence complex; homology of the clique complex.
as-functor: Fully faithful for injective maps; clique complex is functorial for reflexive homomorphisms.
why: none
origin: native
compute: cliques by extension
engines: Sage: sage.graphs.graph Graph.clique_complex (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html); Macaulay2: cliqueComplex (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), independenceComplex
formal: mathlib Geometry.AbstractSimplicialComplex.ofSimpleGraph (vertices and edges as faces) ; new for clique and independence complexes and functoriality
needs: graphs.graph
test: the clique complex of a 4-cycle is a circle; not: the clique complex of a triangle is a circle.
from: cap:graphs.remaining-algorithms

### graphs.homomorphisms
kind: decision
statement: Existence, enumeration and counting of maps preserving adjacency; embeddings as induced subgraphs, monomorphisms as subgraphs; cores and retracts; G → K_n is an n-colouring; homeomorphism (common subdivision).
as-functor: Hom functor of the category; exponential graph gives cartesian closure for reflexive or digraph versions.
why: finite graphs for enumeration; the compactness theorem transfers colourings by K_n to infinite graphs
origin: native
compute: backtracking or integer programming
engines: Sage: sage.graphs.generic_graph GenericGraph.{subgraph_search, subgraph_search_count, subgraph_search_iterator, is_subgraph} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.morphisms {has_homomorphism_to, is_homeomorphic, reduced_homeomorphic_graph} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/morphisms.html); GAP Digraphs: HomomorphismsDigraphs (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/grahom.gd), DigraphCore (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), EmbeddingsDigraphs
formal: mathlib SimpleGraph.Hom, SimpleGraph.Embedding, SimpleGraph.Copy, SimpleGraph.IsContained, SimpleGraph.Coloring (homomorphisms to the complete graph) ; new for cores, retracts and common subdivisions
needs: graphs.graph
test: a homomorphism C_5 → K_3 exists; not: a homomorphism K_3 → C_5 exists.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.generic_graph_pyx {SubgraphSearch, SubgraphSearch.*}

### graphs.isomorphism
kind: decision
statement: Isomorphism test, one isomorphism, automorphism group with orbits, canonical label, coarsest equitable refinement of a vertex partition; vertex-, edge-, arc-transitivity, half-transitive and semi-symmetric graphs; self-complementarity; Cayley and circulant recognition.
as-functor: Groupoid of finite graphs, optionally with colours on vertices and edges.
why: finite vertex set for the search
origin: native
compute: individualization and refinement
engines: Sage: sage.graphs.generic_graph GenericGraph.{is_isomorphic, automorphism_group, canonical_label, coarsest_equitable_refinement, is_vertex_transitive, is_cayley, is_circulant, is_self_complementary, relabel} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph Graph.{is_edge_transitive, is_arc_transitive, is_half_transitive, is_semi_symmetric} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html); GAP Digraphs: AutomorphismGroup (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/isomorph.gd), IsomorphismDigraphs, BlissCanonicalLabelling; GAP GRAPE: AutGroupGraph (https://github.com/gap-packages/grape/blob/570059292f131380873e4fbe8f5ff5f5b0ec8d3a/lib/grape.g), IsIsomorphicGraph
formal: mathlib SimpleGraph.Iso (the isomorphisms, also the group G ≃g G) ; new for canonical labels, refinement and transitivity conditions
needs: graphs.graph permutations.group-action
test: the Petersen graph has automorphism group S_5; not: every vertex-transitive graph is a Cayley graph, since the Petersen graph is not one.
from: cap:graphs.isomorphism cap:graphs.remaining-algorithms cap:groups.partition-refinement; Sage names of the same operation: graphs.bliss * groups.perm_gps.partn_ref.refinement_graphs * graphs.generic_graph graph_isom_equivalent_non_edge_labeled_graph

### graphs.subgraphs
kind: method
statement: Subgraph, induced subgraph on a vertex set, spanning subgraph, deletion of vertices and edges, subdivision, edge decompositions into copies of a graph.
as-functor: Subobject lattices; restriction along inclusion of vertex sets.
why: none
origin: native
compute: direct
engines: Sage: sage.graphs.generic_graph GenericGraph.{subgraph, delete_vertex, delete_edge, subdivide_edge, subgraph_decompositions, add_edge, add_vertex} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html); Macaulay2: inducedSubgraph (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), deleteEdges
formal: mathlib SimpleGraph.Subgraph, SimpleGraph.induce, SimpleGraph.Subgraph.deleteVerts, SimpleGraph.deleteEdges ; new for subdivision and edge decompositions
needs: graphs.graph
test: the induced subgraph of K_n on k vertices is K_k; not: every subgraph is induced.
from: cap:graphs.finite-construction cap:graphs.remaining-algorithms

### graphs.minors
kind: decision
statement: Edge contraction, merging of vertices, minors and topological minors with models as disjoint connected branch sets; well-quasi-order of finite graphs under minors (Robertson–Seymour), so minor-closed classes have finitely many excluded minors.
as-functor: Preorder on finite graphs; contraction is a quotient map of multigraphs.
why: the finiteness of obstruction sets is a theorem about finite graphs
origin: native
compute: integer linear program for a fixed pattern
engines: Sage: sage.graphs.generic_graph GenericGraph.{contract_edge, contract_edges, merge_vertices} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph Graph.{minor, topological_minor, is_apex, apex_vertices} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html)
formal: new
needs: graphs.subgraphs
test: the Petersen graph has a K_5 minor; not: the Petersen graph has a topological K_5 minor.
from: cap:graphs.remaining-algorithms

### graphs.operations
kind: functor
statement: Disjoint union and join, complement, Cartesian, tensor (categorical), strong, lexicographic, disjunctive and rooted products, powers by distance, line graph, Mycielskian, bipartite double, folded graph.
as-functor: Union is the coproduct, tensor the product; complement is functorial for induced embeddings and isomorphisms, not for homomorphisms; line graph functorial for injective maps.
why: none
origin: native
compute: products of vertex sets
engines: Sage: sage.graphs.generic_graph GenericGraph.{disjoint_union, union, complement, cartesian_product, tensor_product, strong_product, lexicographic_product, disjunctive_product, power} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph Graph.{join, bipartite_double, folded_graph} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.line_graph {line_graph, is_line_graph, root_graph} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/line_graph.html), sage.graphs.graph_decompositions.graph_products {is_cartesian_product, rooted_product} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_decompositions/graph_products.html); GAP Digraphs: DigraphHomomorphicProduct (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/oper.gd), DigraphMycielskian (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), LineUndirectedDigraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/constructors.gd); Macaulay2: lineGraph (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), tensorProduct
formal: mathlib SimpleGraph.sum (disjoint union), SimpleGraph.boxProd (Cartesian product), SimpleGraph.lineGraph, SimpleGraph.bipartiteDoubleCover ; new for join, tensor, strong, lexicographic products, powers and Mycielskian
needs: graphs.graph
test: K_2 □ K_2 = C_4; not: a connected graph on at least 3 vertices has line graph determining it, since K_3 and K_{1,3} have the same line graph.
from: cap:graphs.remaining-algorithms

### graphs.connected-components
kind: functor
statement: π_0 of a graph as the coequalizer of the two ends of edges; connectedness, components with their subgraphs and sizes, component of a vertex, walks and reachability.
as-functor: Left adjoint of the discrete graph functor Set → Graphs with loops at each vertex.
why: none of the definitions needs finiteness; the search is for locally finite or finite graphs
origin: native
compute: union–find or search
engines: Sage: sage.graphs.connectivity {connected_components, number_of_connected_components, connected_component_containing_vertex, is_connected, connected_components_subgraphs} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/connectivity.html); Oscar: connected_components (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Methods.jl), is_connected (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Properties.jl); GAP Digraphs: DigraphConnectedComponents (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd); Macaulay2: isConnected (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: mathlib SimpleGraph.ConnectedComponent, SimpleGraph.ConnectedComponent.lift (the universal property on sets), SimpleGraph.Reachable, SimpleGraph.Connected ; new for the adjunction with discrete graphs
needs: graphs.graph 001.quotient
test: a cycle has one component; not: a graph with n vertices and n−1 edges is connected.
from: cap:graphs.connected-components cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.connectivity connected_components_sizes

### graphs.connectivity
kind: method
statement: Vertex and edge connectivity, cut vertices, bridges, vertex and edge cuts, minimal separators, blocks and the block-cut tree, triconnected components with the SPQR tree; Menger's theorem equating maximal disjoint paths and minimal cuts.
as-functor: Invariants of isomorphism classes; the block–cut tree is natural for isomorphisms.
why: finite graphs, where maximum equals minimum by Menger; infinite versions need Aharoni–Berger
origin: native
compute: maximum flow, depth-first search
engines: Sage: sage.graphs.connectivity {vertex_connectivity, edge_connectivity, bridges, blocks_and_cut_vertices, blocks_and_cuts_tree, biconnected_components, is_triconnected, spqr_tree, minimal_separators, is_vertex_cut, is_edge_cut} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/connectivity.html), sage.graphs.generic_graph GenericGraph.{edge_cut, vertex_cut, vertex_disjoint_paths, edge_disjoint_paths} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.edge_connectivity GabowEdgeConnectivity (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/edge_connectivity.html); Macaulay2: vertexConnectivity (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), edgeCuts; GAP Digraphs: ArticulationPoints (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), Bridges
formal: mathlib SimpleGraph.IsBridge, SimpleGraph.IsEdgeConnected, Graph.edgeCut, Graph.IsBond ; new for vertex connectivity, blocks, SPQR trees and Menger's theorem
needs: graphs.connected-components
test: κ(G) ≤ λ(G) ≤ δ(G); not: κ(G) = λ(G) for all connected graphs.
from: cap:graphs.connected-components cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.connectivity * graphs.edge_connectivity *

### graphs.trees
kind: decision
statement: Forests and trees (acyclic; unique paths), leaves, rooted orientation, spanning trees and their enumeration, matrix-tree theorem, random spanning trees; arboricity max ⌈|E(H)|/(|V(H)|−1)⌉ and edge-disjoint spanning trees (Nash-Williams, Tutte).
as-functor: Spanning trees are the bases of the graphic matroid.
why: a spanning tree exists in every connected graph by Zorn; counting requires finite graphs
origin: native
compute: determinants of the reduced Laplacian; matroid partition
engines: Sage: sage.graphs.graph Graph.{is_tree, is_forest, arboricity, is_cactus, is_block_graph} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.generic_graph GenericGraph.{spanning_trees_count, edge_disjoint_spanning_trees} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.spanning_tree {random_spanning_tree, spanning_trees, edge_disjoint_spanning_trees} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/spanning_tree.html); GAP Digraphs: NrSpanningTrees (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd); Macaulay2: spanningForest (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: mathlib SimpleGraph.IsTree | mathlib SimpleGraph.IsAcyclic | mathlib SimpleGraph.lapMatrix
needs: graphs.connected-components
test: K_n has n^{n−2} spanning trees; not: every graph has a spanning tree.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.generators.trees * graphs.generic_graph GenericGraph.number_of_spanning_trees graphs.generic_graph GenericGraph.is_gallai_tree

### graphs.cycle-space
kind: functor
statement: H_1 of the graph over a ring, cycle space over F_2, cut space as its orthogonal complement, cycle bases, minimum cycle bases, simple cycles and their enumeration, girth and odd girth, triangle count.
as-functor: Homology functor from graphs to modules; covariant.
why: dimension |E| − |V| + c for finite graphs
origin: native
compute: spanning tree; Horton or de Pina for minimum weight bases
engines: Sage: sage.graphs.generic_graph GenericGraph.{cycle_basis, minimum_cycle_basis, girth, odd_girth, triangles_count, is_cycle} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.cycle_enumeration {all_simple_cycles, all_cycles_iterator} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/cycle_enumeration.html); GAP Digraphs: DigraphCycleBasis (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/oper.gd), DigraphUndirectedGirth (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd); Macaulay2: girth (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: mathlib SimpleGraph.girth, SimpleGraph.Walk.IsCycle ; new for H_1, the cycle and cut spaces and cycle bases
needs: graphs.trees 025.kernel
test: the Petersen graph has girth 5 and cycle rank 6; not: every cycle basis is the set of fundamental cycles of a spanning tree.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.cycle_enumeration *

### graphs.distances
kind: method
statement: Graph metric d: V×V → ℕ ∪ {∞}, shortest paths, eccentricity, radius, diameter, centre, periphery, Wiener and Szeged index, antipodal graph, distance graphs, hyperbolicity, partial cubes, geodetic closure and hull number.
as-functor: Enriched functor: graphs with non-expansive maps to extended metric spaces.
why: definition needs none; diameters may be infinite
origin: native
compute: breadth-first search from each vertex
engines: Sage: sage.graphs.generic_graph GenericGraph.{distance, distance_all_pairs, shortest_path, shortest_path_lengths, wiener_index, distance_matrix, average_distance} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph Graph.{eccentricity, diameter, radius, center, periphery, distance_graph, is_antipodal} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.distances_all_pairs {distances_all_pairs, szeged_index, antipodal_graph, distances_distribution} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/distances_all_pairs.html), sage.graphs.hyperbolicity hyperbolicity (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/hyperbolicity.html), sage.graphs.convexity_properties {ConvexityProperties, geodetic_closure} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/convexity_properties.html), sage.graphs.partial_cube is_partial_cube (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/partial_cube.html); GAP Digraphs: DigraphDiameter (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), DigraphShortestDistances; Macaulay2: distance (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: mathlib SimpleGraph.edist (values in ℕ∞), SimpleGraph.dist, SimpleGraph.eccent, SimpleGraph.ediam, SimpleGraph.radius, SimpleGraph.center ; new for the indices, distance graphs, hyperbolicity and geodetic closure
needs: graphs.connected-components
test: rad ≤ diam ≤ 2 rad for connected finite graphs; not: diam = 2 rad always.
from: cat:graphs:Graphs.Connected cap:graphs.remaining-algorithms cap:graphs.shortest-path; Sage names of the same operation: graphs.distances_all_pairs * graphs.hyperbolicity * graphs.convexity_properties * graphs.partial_cube * graphs.generic_graph GenericGraph.shortest_path*

### graphs.paths
kind: method
statement: Enumeration of all simple paths, the k shortest simple paths, longest path and longest cycle, Hamiltonian path and cycle, routing of prescribed pairs by disjoint paths, travelling salesman tour.
as-functor: Sets of walks form the free category on the graph seen as a symmetric digraph.
why: finite graphs; longest path, Hamiltonicity, routing and the tour are NP-hard
origin: native
compute: Yen's algorithm, integer programs, backtracking
engines: Sage: sage.graphs.path_enumeration {all_paths, shortest_simple_paths, yen_k_shortest_simple_paths} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/path_enumeration.html), sage.graphs.generic_graph GenericGraph.{longest_path, longest_cycle, hamiltonian_path, hamiltonian_cycle, is_hamiltonian, traveling_salesman_problem, disjoint_routed_paths} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html); GAP Digraphs: HamiltonianPath (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), IteratorOfPaths (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/oper.gd); Macaulay2: findPaths (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: mathlib SimpleGraph.Path | mathlib SimpleGraph.IsHamiltonian | mathlib SimpleGraph.Walk
needs: graphs.graph
test: K_n is Hamiltonian for n ≥ 3; not: the Petersen graph is Hamiltonian.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.path_enumeration * graphs.generic_graph_pyx find_hamiltonian

### graphs.eulerian
kind: decision
statement: A finite connected graph has a closed walk using each edge once iff all degrees are even; construction of a circuit; Eulerian orientation with balanced degrees.
as-functor: Decision invariant under isomorphism.
why: finite graphs; infinite graphs have a separate criterion with two-way infinite trails
origin: native
compute: Hierholzer
engines: Sage: sage.graphs.generic_graph GenericGraph.{is_eulerian, eulerian_circuit} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.orientations eulerian_orientation (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/orientations.html); Macaulay2: isEulerian (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), hasEulerianTrail
formal: mathlib SimpleGraph.IsEulerian, SimpleGraph.isEulerian_iff, SimpleGraph.IsEulerian.even_degree (only: Eulerian implies even degrees) ; new for the converse and Eulerian orientations
needs: graphs.connected-components
test: K_5 is Eulerian; not: K_4 is Eulerian.
from: cap:graphs.remaining-algorithms

### graphs.searches
kind: method
statement: Breadth-first and depth-first orders, lexicographic BFS, DFS, UP and DOWN, maximum cardinality search, minimal elimination orderings by LexM and MCS-M with fill-in; slice decomposition.
as-functor: Depend on a chosen ordering of vertices and neighbours; no functor without it.
why: locally finite graph for a well-defined exploration order
origin: native
compute: queue, stack, partition refinement
engines: Sage: sage.graphs.generic_graph GenericGraph.{breadth_first_search, depth_first_search} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.traversals {lex_BFS, lex_DFS, lex_M, maximum_cardinality_search, is_valid_lex_M_order} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/traversals.html), sage.graphs.graph_decompositions.slice_decomposition slice_decomposition (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_decompositions/slice_decomposition.html); Macaulay2: BFS (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), DFS
formal: new
needs: graphs.graph 009.linear-order
test: reverse LexBFS of a chordal graph is a perfect elimination ordering; not: every DFS order is one.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.traversals * graphs.graph_decompositions.slice_decomposition *

### graphs.colorings
kind: decision
statement: Proper vertex colourings, chromatic number, all n-colourings, edge colourings and chromatic index (Δ or Δ+1 for simple graphs by Vizing), acyclic edge colouring, linear arboricity, fractional versions, b- and Grundy colourings; degree and clique bounds.
as-functor: Colourings with colours C: contravariant hom functor Hom(−,K_C).
why: the de Bruijn–Erdős theorem: a graph is k-colourable iff its finite subgraphs are, for finite k
origin: native
compute: integer programming, exact cover, SAT
engines: Sage: sage.graphs.graph Graph.{chromatic_number, coloring, chromatic_index, fractional_clique_number, is_overfull} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.graph_coloring {all_graph_colorings, vertex_coloring, edge_coloring, acyclic_edge_coloring, linear_arboricity, fractional_chromatic_number, fractional_chromatic_index, grundy_coloring, b_coloring, number_of_n_colorings, round_robin} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_coloring.html); GAP Digraphs: ChromaticNumber (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), DigraphColouring (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/grahom.gd); Macaulay2: chromaticNumber (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: mathlib SimpleGraph.Coloring, SimpleGraph.chromaticNumber ; new for edge colourings and the other variants
needs: graphs.homomorphisms
test: the Petersen graph has chromatic number 3 and chromatic index 4; not: χ(G) = ω(G) for all graphs.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.graph_coloring *

### graphs.cliques-and-independent-sets
kind: method
statement: Maximal and maximum cliques, clique number, polynomial counting cliques, independent sets, vertex covers with α + τ = |V|, representatives of families, clique graph and clique–vertex bipartite graph.
as-functor: Cliques of G are independent sets of the complement; simplices of the clique complex.
why: maxima exist for finite graphs
origin: native
compute: Bron–Kerbosch, branch and bound
engines: Sage: sage.graphs.graph Graph.{clique_maximum, cliques_maximal, clique_number, clique_polynomial, independent_set, vertex_cover, cliques_get_max_clique_graph, cliques_get_clique_bipartite, independent_set_of_representatives} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.generic_graph GenericGraph.{is_clique, is_independent_set} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.independent_sets IndependentSets (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/independent_sets.html); GAP Digraphs: DigraphMaximalCliques (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/cliques.gd), CliqueNumber; Macaulay2: independenceNumber (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), vertexCovers
formal: mathlib SimpleGraph.IsClique, SimpleGraph.cliqueNum, SimpleGraph.IsIndepSet, SimpleGraph.indepNum, SimpleGraph.isIndepSet_compl, SimpleGraph.isVertexCover_compl, SimpleGraph.vertexCoverNum ; new for α + τ = |V|, the clique polynomial and the clique graph
needs: graphs.graph
test: α(C_5) = 2; not: every maximal clique is maximum.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.cliquer * graphs.mcqd * graphs.independent_sets * graphs.graph Graph.clique* graphs.graph Graph.cores graphs.graph Graph.common_neighbors_matrix graphs.graph Graph.most_common_neighbors

### graphs.matchings
kind: method
statement: Maximum matching, perfect matchings and their enumeration, Tutte–Berge formula, factor-critical and bicritical graphs, matching covered graphs with canonical partition, barriers, bricks and braces, 2-factors, degree constrained subgraphs.
as-functor: Matchings are independent sets of the line graph.
why: finite graphs for the maximum; Tutte's theorem extends to locally finite graphs
origin: native
compute: blossom algorithm
engines: Sage: sage.graphs.matching {matching, perfect_matchings, has_perfect_matching, is_factor_critical, is_bicritical, is_matching_covered} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/matching.html), sage.graphs.matching_covered_graph MatchingCoveredGraph (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/matching_covered_graph.html), sage.graphs.matching_covered_graph MatchingCoveredGraph.{is_brick, is_brace, maximal_barrier, canonical_partition}, sage.graphs.graph Graph.{two_factor_petersen, degree_constrained_subgraph} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html); GAP Digraphs: DigraphMaximumMatching (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd)
formal: mathlib SimpleGraph.Subgraph.IsPerfectMatching | mathlib SimpleGraph.IsTutteViolator
needs: graphs.graph
test: a bridgeless cubic graph has a perfect matching; not: every cubic graph has one.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.matching * graphs.matching_covered_graph *

### graphs.dominating-sets
kind: method
statement: Dominating sets, minimal ones and their enumeration, private neighbours, connected domination and maximum leaf number of spanning trees, feedback vertex sets, maximum cut, multiway cut, isoperimetric numbers.
as-functor: Isomorphism invariants.
why: minimum over finite graphs
origin: native
compute: integer programs
engines: Sage: sage.graphs.domination {dominating_set, minimal_dominating_sets, maximum_leaf_number, is_dominating} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/domination.html), sage.graphs.generic_graph GenericGraph.{feedback_vertex_set, max_cut, multiway_cut} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.isoperimetric_inequalities {cheeger_constant, edge_isoperimetric_number, vertex_isoperimetric_number} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/isoperimetric_inequalities.html); GAP Digraphs: DigraphGreedyOutDominatingSet (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd)
formal: new
needs: graphs.graph
test: a maximal independent set is dominating; not: every dominating set is independent.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.domination * graphs.isoperimetric_inequalities *

### graphs.bipartite
kind: decision
statement: Two-colourability, the chosen bipartition, reduced adjacency matrix, projections to each side, König's theorem ν = τ, matchings by augmenting paths, chordal bipartite graphs.
as-functor: Slice category over K_2; choosing a bipartition is a map to K_2.
why: König's theorem for infinite graphs is Aharoni's theorem; the algorithm is finite
origin: native
compute: two-colour by search
engines: Sage: sage.graphs.generic_graph GenericGraph.is_bipartite (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph Graph.{bipartite_sets, bipartite_color, is_chordal_bipartite} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.bipartite_graph BipartiteGraph (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/bipartite_graph.html), sage.graphs.bipartite_graph BipartiteGraph.{bipartition, project_left, project_right, reduced_adjacency_matrix, matching, vertex_cover}; Oscar: is_bipartite (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Graphs/functions.jl); Macaulay2: isBipartite (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: mathlib SimpleGraph.IsBipartite, SimpleGraph.IsBipartiteWith (the chosen bipartition), SimpleGraph.isBipartite_iff_exists_isBipartiteWith ; new for König's theorem and chordal bipartite graphs
needs: graphs.colorings
test: a graph is bipartite iff it has no odd cycle; not: the bipartition of a disconnected bipartite graph is unique up to swapping.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.bipartite_graph *

### graphs.planarity
kind: decision
statement: A finite graph is planar iff it embeds in S², iff it has no subdivision of K_5 or K_{3,3} as a subgraph. The answer is a rotation system with V−E+F=1+c or such a subdivision. Here c is the number of components and F the number of faces of the drawing; on each component the orbits of the face permutation satisfy V−E+F=2, where an isolated vertex has one face.
as-functor: Property of isomorphism classes of finite graphs, closed under minors; the rotation system is a choice.
why: finite graph: an infinite graph can have more than continuum many vertices and no such subdivision, for example a set without edges.
origin: native
compute: Boyer–Myrvold
engines: Sage: sage.graphs.generic_graph GenericGraph.{is_planar, get_embedding, layout_planar} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html); GAP Digraphs: PlanarEmbedding, KuratowskiPlanarSubdigraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/planar.gd)
formal: new
needs: graphs.minors
test: V − E + F = 1 + c for a plane graph with c components; not: K_{3,3} is planar.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.planarity * graphs.generic_graph GenericGraph.{set_embedding, is_drawn_free_of_edge_crossings, layout_tutte}

### graphs.embedded-dual
kind: method
statement: For a finite graph with a rotation system, a face is an orbit of the face permutation on darts, together with one face for each isolated vertex. The dual graph has the faces as vertices, and each edge e gives an edge e* between the faces on its two sides (a loop if they are equal). For a connected graph embedded in the sphere the dual is again embedded in the sphere, V*=F, E*=E, F*=V, and the dual of the dual is the graph with its embedding.
as-functor: Core(connected finite graphs with an embedding in the sphere)→itself, an involution up to natural isomorphism; on graphs without isolated vertices it is ribbon-graphs.duality.
why: connected: the dual of a plane drawing is always connected, so two disjoint edges are not the dual of their dual.
origin: derived graphs.planarity ribbon-graphs.duality
compute: orbits of a permutation of 2E darts
engines: Sage: sage.graphs.generic_graph GenericGraph.{faces, n_faces, planar_dual} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html); GAP Digraphs: DualPlanarGraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/planar.gd)
formal: mathlib SimpleGraph.Dart, Equiv.Perm.cycleFactorsFinset (as ingredients) ; new for rotation systems, faces and the dual
needs: graphs.planarity ribbon-graphs.duality graphs.connected-components
test: the dual of the cube graph is the octahedron graph, and the dual of one edge is a loop. not: the dual depends only on the graph and not on the embedding.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.generic_graph GenericGraph.{faces, n_faces, planar_dual}

### graphs.outerplanar
kind: decision
statement: A finite graph G is outerplanar if it has an embedding in S² with all vertices on one face; equivalently G with one new vertex joined to all vertices is planar; equivalently G has no minor K_4 or K_{2,3}. Relative form for B⊆V(G): an embedding with B on one face exists iff G with a new vertex joined to all of B is planar.
as-functor: Property of isomorphism classes of finite graphs, closed under minors.
why: finite graph, as in graphs.planarity.
origin: derived graphs.planarity
compute: one planarity test of the graph with the added vertex
engines: Sage: sage.graphs.generic_graph GenericGraph.is_circular_planar (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html); GAP Digraphs: IsOuterPlanarDigraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/planar.gd)
formal: new from SimpleGraph
needs: graphs.planarity graphs.minors
test: every cycle and every finite tree is outerplanar. not: every planar graph is outerplanar (K_4 and K_{2,3}).
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.generic_graph GenericGraph.is_circular_planar

### graphs.schnyder-woods
kind: constructor
statement: Let G be a finite simple plane graph with n≥3 vertices, all faces triangles, and outer triangle (a_1,a_2,a_3) counterclockwise. A Schnyder wood is an orientation and a colouring with 1,2,3 of the interior edges such that every interior vertex has exactly one outgoing edge of each colour, the counterclockwise order around it is: out 1, in 3, out 2, in 1, out 3, in 2 (each "in" group possibly empty), and all interior edges at a_i enter a_i with colour i. One exists. The edges of colour i form a tree with root a_i that contains all interior vertices. Counting the interior triangles in the three regions of a vertex gives coordinates of sum 2n−5 and a drawing with straight edges and without crossings.
as-functor: Core(plane triangulations with a marked outer triangle)→finite nonempty sets.
why: triangulation: the 3(n−3) interior edges are exactly the outgoing edges of the n−3 interior vertices; a plane graph with fewer edges is completed to a triangulation first, with a choice.
origin: native
compute: contraction of edges at a_1 and expansion in the opposite order, linear time
engines: Sage: sage.graphs.schnyder minimal_schnyder_wood (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/schnyder.html)
formal: new from SimpleGraph
needs: graphs.planarity graphs.embedded-dual graphs.orientations graphs.trees
test: K_4 with outer triangle (a_1,a_2,a_3) has exactly one Schnyder wood: the interior vertex sends the edge of colour i to a_i. not: every plane triangulation has exactly one.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.schnyder *

### graphs.projective-planarity
kind: decision
statement: Does a finite graph G embed in the real projective plane? Equivalently G has none of the 35 minor-minimal graphs without such an embedding as a minor (Archdeacon). For an embedding of a connected graph with all faces discs V−E+F=1. Every planar graph embeds.
as-functor: Property of isomorphism classes of finite graphs, closed under minors.
why: finite graph: the list of 35 excluded minors is a theorem about finite graphs.
origin: native
compute: search for each of the 35 minors, or an embedding algorithm on signed rotation systems, which also gives the embedding
engines: Sage: sage.graphs.graph Graph.is_projective_planar (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html)
formal: new from SimpleGraph
needs: graphs.minors graphs.planarity
test: K_5, K_{3,3} and K_6 embed in the projective plane. not: K_7 does (E=21 is larger than 3V−3=18).
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.graph Graph.is_projective_planar

### graphs.polyhedral
kind: decision
statement: A finite simple graph is the graph of vertices and edges of a 3-dimensional convex polytope iff it is planar and 3-connected (Steinitz); 3-connected includes at least 4 vertices. Its embedding in S² is unique up to homeomorphisms of S² (Whitney), so its faces and its dual graph are determined by the graph, and the dual graph is polyhedral.
as-functor: Full subcategory of the core of finite simple graphs; graphs.embedded-dual restricts to it without a choice of embedding.
why: 3-connected: a planar graph with a 2-vertex cut, such as K_{2,3} with its two vertices of degree 3 joined, is not the graph of a polytope, and in general has several embeddings.
origin: derived graphs.planarity graphs.connectivity
compute: a planarity test and a vertex connectivity test
engines: Sage: sage.graphs.graph Graph.is_polyhedral (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html)
formal: new from SimpleGraph
needs: graphs.planarity graphs.connectivity graphs.embedded-dual convex-polyhedra.face-lattice
test: the cube graph is polyhedral. not: every planar connected graph is polyhedral (the cycle with 4 vertices).
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.graph Graph.is_polyhedral

### graphs.inscribable
kind: decision
statement: A polyhedral graph is inscribable if it is the graph of a convex 3-polytope with all vertices on a sphere, and circumscribable if it is the graph of one with all faces tangent to a sphere. G is inscribable iff there are weights w(e) of the edges with 0<w(e)<1/2, sum 1 over the edges at each vertex, and sum >1 over each cutset that is not the set of edges at one vertex (Rivin). G is circumscribable iff its dual graph is inscribable.
as-functor: Two properties of isomorphism classes of polyhedral graphs, exchanged by graphs.embedded-dual.
why: polyhedral: for other graphs there is no polytope.
origin: derived graphs.polyhedral
compute: feasibility of linear inequalities over ℚ; inequalities of cutsets are added when a solution violates them
engines: Sage: sage.graphs.graph Graph.{is_inscribable, is_circumscribable} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html)
formal: new from SimpleGraph
needs: graphs.polyhedral graphs.embedded-dual graphs.connectivity
test: the cube graph is inscribable, with all weights 1/3. not: every polyhedral graph is inscribable (K_4 with a new vertex of degree 3 in each of its 4 faces: the 4 new vertices use the whole weight 8/2=4, and nothing is left for the edges of K_4).
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.graph Graph.{is_inscribable, is_circumscribable}

### graphs.crossing-number
kind: method
statement: cr(G) is the least number of crossings in a drawing of the finite graph G in the plane in which no three edges cross in one point and no edge passes through a vertex. cr(G)=0 iff G is planar. For a simple graph with V≥3, cr(G)≥E−3V+6.
as-functor: Core(finite graphs)→ℕ; monotone under subgraphs.
why: finite graph: the minimum is taken over drawings with finitely many crossings; V≥3 and simple for the bound: one edge has E−3V+6=1 and no crossing.
origin: derived graphs.planarity
compute: for k=0,1,2,… replace k crossings of pairs of edges by new vertices in all ways and test planarity; the decision problem is NP-complete
engines: Sage: sage.graphs.generic_graph GenericGraph.crossing_number (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html)
formal: new from SimpleGraph
needs: graphs.planarity graphs.subgraphs
test: cr(K_5)=cr(K_{3,3})=1 and cr(K_6)=3. not: cr(G) is always reached by a drawing with straight edges (for K_8 the numbers are 18 and 19).
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.generic_graph GenericGraph.crossing_number

### graphs.genus
kind: method
statement: Genus of a rotation system from faces, minimal orientable genus of a graph, additivity over blocks.
as-functor: Isomorphism invariant, monotone under minors.
why: finite graph: minimum over finitely many rotation systems
origin: native
compute: exhaustive search over rotation systems
engines: Sage: sage.graphs.generic_graph GenericGraph.genus (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.genus simple_connected_graph_genus (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/genus.html)
formal: new
needs: graphs.planarity
test: K_7 has genus 1; not: genus is additive under one-edge amalgamations in general.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.genus *

### graphs.spectral
kind: method
statement: Adjacency, Laplacian (Kirchhoff), normalized, signless and Seidel matrices, characteristic polynomial, spectrum with eigenspaces, effective resistance, Lovász theta, Ihara zeta function, magnitude, cospectral graphs.
as-functor: Matrices are defined after ordering V; the operators on functions V → R are canonical.
why: finite V for a spectrum as roots; locally finite graphs give operators
origin: native
compute: exact characteristic polynomial; semidefinite program for theta
engines: Sage: sage.graphs.generic_graph GenericGraph.{spectrum, characteristic_polynomial, eigenspaces, kirchhoff_matrix} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph Graph.{seidel_adjacency_matrix, effective_resistance, effective_resistance_matrix, ihara_zeta_function_inverse, magnitude_function} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.lovasz_theta lovasz_theta (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/lovasz_theta.html); Macaulay2: spectrum (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), laplacianMatrix
formal: mathlib SimpleGraph.lapMatrix | mathlib SimpleGraph.adjMatrix
needs: graphs.graph matrices-r.matrix
test: the multiplicity of 0 of the Laplacian is the number of components; not: cospectral graphs are isomorphic, as K_{1,4} and C_4 ⊔ K_1 show.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.generic_graph GenericGraph.eigenvectors graphs.graph Graph.least_effective_resistance graphs.lovasz_theta *

### graphs.polynomials
kind: method
statement: Tutte polynomial by deletion–contraction, chromatic polynomial, flow and reliability specializations, matching polynomial, Kirchhoff–Symanzik polynomial, chromatic (quasi)symmetric functions, Tutte symmetric function, extended chromatic functions.
as-functor: Invariants of isomorphism classes; multiplicative on disjoint unions.
why: finite graphs
origin: native
compute: deletion–contraction with isomorphism cache
engines: Sage: sage.graphs.tutte_polynomial tutte_polynomial (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/tutte_polynomial.html), sage.graphs.chrompoly chromatic_polynomial (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/chrompoly.html), sage.graphs.matchpoly matching_polynomial (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/matchpoly.html), sage.graphs.graph Graph.{kirchhoff_symanzik_polynomial, chromatic_symmetric_function, chromatic_quasisymmetric_function, tutte_symmetric_function} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html); Macaulay2: chromaticPolynomial (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2)
formal: new
needs: graphs.minors 022.polynomial-ring
test: T(K_3;x,y) = x² + x + y; not: the chromatic polynomial determines the graph.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.tutte_polynomial * graphs.chrompoly * graphs.matchpoly *

### graphs.chordal-and-perfect
kind: decision
statement: Chordal, weakly chordal, interval, split, comparability and permutation graphs, cographs with cotrees, perfect graphs (no odd hole or antihole), asteroidal triple freeness, even-hole freeness, the inclusion database of classes with forbidden subgraphs.
as-functor: Hereditary full subcategories for induced embeddings.
why: finite graphs for recognition; chordality is defined for all
origin: native
compute: lexicographic searches, PQ-trees
engines: Sage: sage.graphs.generic_graph GenericGraph.{is_chordal, is_interval} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph Graph.{is_split, is_perfect, is_cograph, is_odd_hole_free, is_even_hole_free, is_triangle_free} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.weakly_chordal is_weakly_chordal (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/weakly_chordal.html), sage.graphs.comparability {is_comparability, is_permutation} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/comparability.html), sage.graphs.asteroidal_triples is_asteroidal_triple_free (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/asteroidal_triples.html), sage.graphs.isgci {GraphClass, GraphClasses} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/isgci.html), sage.graphs.pq_trees reorder_sets (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/pq_trees.html); Macaulay2: isChordal (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), isPerfect
formal: new
needs: graphs.cliques-and-independent-sets graphs.colorings
test: the complement of a perfect graph is perfect; not: C_5 is perfect.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.weakly_chordal * graphs.comparability * graphs.pq_trees * graphs.isgci * graphs.cographs * graphs.graph_decompositions.clique_separators *

### graphs.decompositions
kind: method
statement: Modules and modular decomposition with prime, series, parallel nodes; atoms by clique separators; tree decompositions with width, length and nice form; path decomposition as vertex separation; bandwidth, cutwidth; rank decompositions.
as-functor: Tree decompositions are chosen data over a graph; the widths are minimum invariants.
why: minimum widths exist for finite graphs
origin: native
compute: partition refinement; dynamic programming over vertex subsets
engines: Sage: sage.graphs.graph Graph.{modular_decomposition, is_prime, is_module} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.graph_decompositions.tree_decomposition {treewidth, treelength, make_nice_tree_decomposition, width_of_tree_decomposition, is_valid_tree_decomposition} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_decompositions/tree_decomposition.html), sage.graphs.graph_decompositions.vertex_separation {pathwidth, vertex_separation, path_decomposition} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_decompositions/vertex_separation.html), sage.graphs.graph_decompositions.bandwidth bandwidth (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_decompositions/bandwidth.html), sage.graphs.graph_decompositions.cutwidth cutwidth (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_decompositions/cutwidth.html), sage.graphs.graph_decompositions.rankwidth rank_decomposition (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_decompositions/rankwidth.html), sage.graphs.graph_decompositions.clique_separators atoms_and_clique_separators (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_decompositions/clique_separators.html)
formal: new
needs: graphs.minors
test: treewidth of a tree with an edge is 1 and of K_n is n−1; not: treewidth equals pathwidth.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.graph_decompositions.* *

### graphs.regularity
kind: decision
statement: Degree sequence, k-regular, distance-regular with intersection array, strongly regular (v,k,λ,μ) with eigenvalue multiplicities and feasibility conditions, Seidel switching.
as-functor: Isomorphism invariants.
why: finite graphs for the counting identities
origin: native
compute: counts; identity k(k−λ−1) = (v−k−1)μ
engines: Sage: sage.graphs.generic_graph GenericGraph.{is_regular, degree_sequence, degree_histogram, average_degree} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.distances_all_pairs {is_distance_regular} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/distances_all_pairs.html), sage.graphs.strongly_regular_db {strongly_regular_graph, apparently_feasible_parameters, eigenmatrix} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/strongly_regular_db.html), sage.graphs.graph Graph.{seidel_switching, maximum_average_degree} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html); GAP GRAPE: IsDistanceRegular (https://github.com/gap-packages/grape/blob/570059292f131380873e4fbe8f5ff5f5b0ec8d3a/lib/grape.g); GAP Digraphs: IsDistanceRegularDigraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/prop.gd)
formal: mathlib SimpleGraph.IsRegularOfDegree, SimpleGraph.IsSRGWith, SimpleGraph.IsSRGWith.param_eq, SimpleGraph.IsSRGWith.matrix_eq ; new for distance-regular graphs, eigenvalue multiplicities and Seidel switching
needs: graphs.graph
test: the Petersen graph is strongly regular (10,3,0,1); not: every pair of vertices of a regular graph has the same number of common neighbours.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.strongly_regular_db * graphs.generic_graph GenericGraph.degree* graphs.generic_graph GenericGraph.is_equitable graphs.graph Graph.is_*

### graphs.centrality
kind: method
statement: Degree, betweenness, closeness, Katz centrality and PageRank, clustering coefficient and transitivity.
as-functor: Functions on V natural under isomorphisms.
why: finite graphs; Katz needs α below the reciprocal of the spectral radius
origin: native
compute: Brandes; linear solve
engines: Sage: sage.graphs.generic_graph GenericGraph.{centrality_betweenness, centrality_closeness, katz_centrality, pagerank, clustering_coeff, clustering_average, cluster_transitivity} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph Graph.centrality_degree (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html); Macaulay2: clusteringCoefficient (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: new
needs: graphs.distances
test: betweenness of the centre of a star is maximal; not: the vertex of largest degree always has the largest betweenness.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.centrality * graphs.generic_graph GenericGraph.{katz_matrix, cluster_triangles}

### graphs.random-graphs
kind: constructor
statement: Probability measures on graphs: G(n,p), G(n,m), random regular graphs, preferential attachment, random trees, random planar triangulations, unit disk graphs, with sampling.
as-functor: Measures invariant under relabelling for the exchangeable models.
why: finite vertex set for a finite probability space
origin: native
compute: pseudo-random bits
engines: Sage: sage.graphs.generators.random {RandomGNP, RandomGNM, RandomRegular, RandomBarabasiAlbert, RandomTriangulation} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/random.html), sage.graphs.generic_graph GenericGraph.random_subgraph (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html); Macaulay2: generateRandomGraphs (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/NautyGraphs.m2)
formal: mathlib SimpleGraph.binomialRandom (G(n,p)) ; new for the other models
needs: graphs.graph probability.random-variable
test: the expected number of edges of G(n,p) is p·n(n−1)/2; not: G(n,p) and G(n,m) have the same distribution for m = p·n(n−1)/2.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.generators.random * graphs.graph_generators_pyx * graphs.generic_graph GenericGraph.random_*

### graphs.families
kind: constructor
statement: Named families: complete, multipartite, cycles, paths, stars, wheels, cubes, Kneser, Johnson, Hamming, Paley, circulant, chessboard, polar and Grassmann graphs, intersection graphs, forbidden minors sets, named small graphs; realizations of a degree sequence; permutation and interval graphs.
as-functor: Functorial in the defining sets where they exist: Kneser and Johnson graphs in the ground set under injections.
why: parameters finite; complete graphs on any set are defined
origin: native
compute: direct
engines: Sage: sage.graphs.generators.basic {CompleteGraph, CycleGraph, PathGraph, CompleteBipartiteGraph} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/basic.html), sage.graphs.generators.families {KneserGraph, JohnsonGraph, HammingGraph, PaleyGraph, CubeGraph, CirculantGraph} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/families.html), sage.graphs.generators.smallgraphs PetersenGraph (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/smallgraphs.html), sage.graphs.generators.degree_sequence DegreeSequence (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/degree_sequence.html), sage.graphs.generators.intersection {IntersectionGraph, IntervalGraph, PermutationGraph} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/intersection.html), sage.graphs.generators.distance_regular distance_regular_graph (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/distance_regular.html); Oscar: complete_graph (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Graphs/functions.jl); Macaulay2: kneserGraph (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2); GAP Digraphs: JohnsonDigraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/examples.gd)
formal: mathlib SimpleGraph.completeGraph, SimpleGraph.completeMultipartiteGraph, SimpleGraph.cycleGraph, SimpleGraph.pathGraph, SimpleGraph.starGraph, SimpleGraph.circulantGraph, SimpleGraph.turanGraph, SimpleGraph.mulCayley ; new for wheels, Kneser, Johnson, Hamming, Paley and the other families
needs: graphs.graph
test: KG(5,2) is the Petersen graph; not: every graphical degree sequence has a unique realization.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.generators.* *

### graphs.enumeration
kind: method
statement: One representative per isomorphism class of graphs with given order, size and property, trees, planar triangulations and quadrangulations, fullerenes, by orderly generation; a counted number of classes.
as-functor: Section of the quotient by isomorphism.
why: finitely many classes for bounded order
origin: native
compute: canonical augmentation
engines: Sage: sage.graphs.graph_generators GraphGenerators (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph_generators.html), sage.graphs.graph_generators GraphGenerators.{nauty_geng, triangulations, quadrangulations, fullerenes, cospectral_graphs}, sage.graphs.generators.trees trees (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/trees.html); Macaulay2: generateGraphs (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/NautyGraphs.m2)
formal: new
needs: graphs.isomorphism
test: there are 11 graphs on 4 vertices up to isomorphism; not: that number is 2^6.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.graph_generators * graphs.graph_database * graphs.generic_graph_pyx *

### graphs.weights-to-polytopes
kind: functor
statement: Edge polytope conv(e_u+e_v), symmetric edge polytope, and edge ideal ⟨x_u x_v⟩ as functors to polytopes and monomial ideals; Cohen–Macaulay and chordal characterizations (Fröberg: linear resolution iff the complement is chordal).
as-functor: Covariant for injective homomorphisms.
why: finite V for polytopes in finite dimension and Noetherian rings
origin: native
compute: direct
engines: Sage: sage.graphs.generic_graph GenericGraph.{edge_polytope, symmetric_edge_polytope} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html); Macaulay2: edgeIdeal (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/EdgeIdeals.m2), isCM, coverIdeal (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: new
needs: graphs.graph 047.ideal
test: the edge ideal of C_5 has height 3; not: the edge ideal of C_4 is Cohen–Macaulay.
from: cap:graphs.remaining-algorithms

### graphs.orientations
kind: method
statement: All orientations, acyclic orientations (counted by |χ_G(−1)|), strong orientations (exist iff connected and bridgeless), orientations of minimum or bounded outdegree, ear decomposition.
as-functor: Orientations are sections of the double cover of edges.
why: finite graphs for counts
origin: native
compute: recursive, flow for outdegree bounds
engines: Sage: sage.graphs.orientations {orientations, acyclic_orientations, strong_orientation, strong_orientations_iterator, bounded_outdegree_orientation, minimum_outdegree_orientation} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/orientations.html), sage.graphs.graph Graph.ear_decomposition (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html); GAP Digraphs: StrongOrientation (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd)
formal: mathlib Digraph.toSimpleGraphStrict, Digraph.toSimpleGraphInclusive (the graph underlying a digraph) ; new for orientations of a graph and their counts
needs: graphs.graph digraphs.digraph
test: a tree with m edges has 2^m acyclic orientations; not: every connected graph has a strong orientation.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.orientations *

### graphs.layouts
kind: method
statement: Coordinates of vertices: circular, spring (minimal energy), Tutte barycentric with a chosen outer face, tree and planar straight-line layouts on a grid.
as-functor: Chosen maps V → R^d; only the circular and barycentric ones have a mathematical characterization.
why: the barycentric system is invertible for a connected finite graph with non-empty fixed set
origin: native
compute: solve the Laplace system; iterative minimization
engines: Sage: sage.graphs.generic_graph GenericGraph.{layout, layout_circular, layout_spring, layout_tutte, layout_planar, layout_tree} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html)
formal: new
needs: graphs.graph graphs.planarity
test: Tutte's embedding of a 3-connected planar graph with convex outer face is crossing free; not: a spring layout of a planar graph is always crossing free.
from: cap:graphs.finite-construction cap:graphs.isomorphism cap:graphs.minimum-spanning-tree cap:graphs.remaining-algorithms cap:graphs.shortest-path; Sage names of the same operation: graphs.graph_plot * graphs.graph_plot_js * graphs.graph_latex * graphs.print_graphs * graphs.dot2tex_utils * graphs.graph_editor * graphs.generic_graph tachyon_vertex_plot graphs.generic_graph GenericGraph.*
