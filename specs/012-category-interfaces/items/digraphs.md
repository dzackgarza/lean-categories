# digraphs: Directed graphs
objects: Quivers with parallel arrows and loops, D = (V,A,s,t); simple digraphs are binary relations on V.
morphisms: Pairs of maps commuting with source and target, equivalently natural transformations of functors on the category ⇉.
kind: existence
paired-with: orderings of vertices and arrows for matrices
equality: Equality of (V,A,s,t); isomorphism is a separate decision.
forgets-to: digraphs.symmetrization (underlying multigraph), 001.map (vertices, arrows)
parallel-routes: D ↦ underlying graph ↦ vertex set against D ↦ vertex set: preferred 001.map, the two agree by identity

### digraphs.digraph
kind: constructor
statement: From arrows, a relation, an adjacency matrix, successor lists; in- and out-neighbours, in- and out-degrees, incoming and outgoing arrows, sources and sinks, loops, set-like views.
as-functor: Presheaf category on two parallel arrows, so all limits and colimits exist pointwise.
why: no finiteness; degrees are cardinals
origin: native
compute: adjacency lists
engines: Sage: sage.graphs.digraph DiGraph (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph.html), sage.graphs.digraph DiGraph.{neighbors_in, neighbors_out, in_degree, out_degree, incoming_edges, outgoing_edges, sources, sinks, in_degree_sequence, out_degree_sequence}; GAP Digraphs: Digraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/digraph.gd), OutNeighbours (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gi), InNeighbours (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), DigraphSources; Macaulay2: digraph (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), sinks
formal: mathlib Quiver, Digraph ; new for neighbour sets, degrees, sources and sinks
needs: 001.map
test: Σ in-degrees = Σ out-degrees = |A| for finite D; not: in-degree equals out-degree at each vertex.
from: cap:graphs.finite-construction cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.digraph DiGraph.* graphs.graph_decompositions.fast_digraph *

### digraphs.symmetrization
kind: functor
statement: Reverse digraph, underlying undirected graph, and the symmetric digraph of a graph with two arrows per edge.
as-functor: Reverse is an involution; the symmetric inclusion is right adjoint to symmetric closure for relations.
why: none
origin: native
compute: direct
engines: Sage: sage.graphs.digraph DiGraph.{reverse, to_undirected} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph.html), sage.graphs.graph Graph.to_directed (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html); GAP Digraphs: DigraphReverse (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), DigraphSymmetricClosure; Macaulay2: underlyingGraph (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2), digraphTranspose
formal: mathlib Quiver.Symmetrify, Quiver.opposite (reversal), Digraph.toSimpleGraphInclusive (underlying simple graph) ; new for the symmetric digraph of a graph
needs: digraphs.digraph graphs.graph
test: reversing twice is the identity; not: D is always isomorphic to its reverse.
from: cap:graphs.remaining-algorithms

### digraphs.strong-components
kind: method
statement: Mutual reachability classes, condensation as an acyclic digraph, strong connectedness, strong articulation points, period and aperiodicity.
as-functor: Condensation is the reflector from digraphs to posets on the preorder of reachability.
why: the equivalence relation is defined always; the linear algorithm needs a finite digraph
origin: native
compute: Tarjan
engines: Sage: sage.graphs.connectivity {strongly_connected_components_digraph, is_strongly_connected, strong_articulation_points} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/connectivity.html), sage.graphs.digraph DiGraph.{period, is_aperiodic} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph.html); Oscar: strongly_connected_components (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Graphs/functions.jl); GAP Digraphs: DigraphStronglyConnectedComponents (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), QuotientDigraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/oper.gd)
formal: mathlib Quiver.StronglyConnectedComponent | mathlib Quiver.IsStronglyConnected
needs: digraphs.digraph 001.quotient
test: a directed cycle of length n has period n; not: weak connectedness implies strong connectedness.
from: cap:graphs.remaining-algorithms

### digraphs.acyclic
kind: decision
statement: Acyclicity, topological sorts and their enumeration, level sets, longest path in an acyclic digraph; certificate by a directed cycle.
as-functor: Acyclic digraphs map to posets by reachability; topological sorts are linear extensions.
why: an infinite acyclic digraph has a linear extension by Szpilrajn; the algorithm is finite
origin: native
compute: indegree elimination
engines: Sage: sage.graphs.digraph DiGraph.{is_directed_acyclic, topological_sort, topological_sort_generator, level_sets, longest_dag_path} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph.html); GAP Digraphs: IsAcyclicDigraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/prop.gd), DigraphTopologicalSort (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd); Macaulay2: topologicalSort (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: new
needs: digraphs.digraph 008.poset
test: a nonempty finite acyclic digraph has a source; not: every nonempty acyclic digraph has a source.
from: cap:graphs.remaining-algorithms

### digraphs.transitive-closure
kind: functor
statement: Reflexive or transitive closure, transitive reduction (unique for acyclic finite digraphs), transitivity test, comparability with the Hasse diagram.
as-functor: Closure is left adjoint to the inclusion of transitive relations.
why: uniqueness of the reduction needs finite acyclic digraphs
origin: native
compute: boolean matrix closure
engines: Sage: sage.graphs.generic_graph GenericGraph.{transitive_closure, transitive_reduction, is_transitively_reduced, antisymmetric} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.generic_graph_pyx transitive_reduction_acyclic (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph_pyx.html); GAP Digraphs: DigraphTransitiveClosure (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), DigraphTransitiveReduction
formal: mathlib Relation.ReflTransGen (reflexive transitive closure of a relation), le_iff_reflTransGen_covBy (a locally finite partial order is generated by its covering relation) ; new for the transitive reduction of an acyclic digraph
needs: digraphs.digraph
test: the reduction of a finite chain relation is its successor relation; not: every digraph has a unique transitive reduction.
from: cap:graphs.remaining-algorithms

### digraphs.branchings
kind: method
statement: Spanning out- and in-branchings from a root, enumeration, count as a minor of the directed Laplacian, dominator trees, edge-disjoint branchings (Edmonds).
as-functor: Isomorphism invariant of (D, root).
why: finite digraphs for the determinant
origin: native
compute: determinant
engines: Sage: sage.graphs.digraph DiGraph.{out_branchings, in_branchings} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph.html); GAP Digraphs: DominatorTree (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/oper.gd)
formal: mathlib Quiver.Arborescence (out-branching), Quiver.geodesicArborescence (existence in a rooted connected quiver) ; new for enumeration, the matrix-tree count, dominators and Edmonds' theorem
needs: digraphs.digraph graphs.trees
test: the number from root r in the complete symmetric digraph on n vertices is n^{n−2}; not: a weakly connected digraph has a branching from every root.
from: cap:graphs.remaining-algorithms

### digraphs.feedback
kind: method
statement: Minimum feedback arc set and vertex set, minimum outdegree conditions, packing of directed cycles, planar duality with dijoins (Lucchesi–Younger).
as-functor: Isomorphism invariants.
why: minimum over a finite digraph
origin: native
compute: integer program with cycle constraints
engines: Sage: sage.graphs.digraph DiGraph.feedback_edge_set (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph.html), sage.graphs.generic_graph GenericGraph.feedback_vertex_set (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html)
formal: new
needs: digraphs.acyclic
test: a tournament on 3 vertices that is cyclic needs one arc removed; not: the minimum equals the maximum number of arc-disjoint directed cycles in all digraphs.
from: cap:graphs.remaining-algorithms

### digraphs.tournaments
kind: decision
statement: Orientations of complete graphs, score sequences (Landau's condition), transitive tournaments, kings, Hamiltonian path existence (Rédei), enumeration up to isomorphism.
as-functor: Full subcategory of digraphs.
why: Rédei's theorem and scores for finite tournaments
origin: native
compute: insertion
engines: Sage: sage.graphs.digraph DiGraph.is_tournament (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph.html), sage.graphs.digraph_generators DiGraphGenerators.{TransitiveTournament, RandomTournament, tournaments_nauty} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph_generators.html); GAP Digraphs: IsTournament (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/prop.gd), DigraphKings (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/oper.gd)
formal: new
needs: digraphs.digraph
test: every nonempty finite tournament has a Hamiltonian path; not: every one has a Hamiltonian cycle.
from: cap:graphs.remaining-algorithms

### digraphs.families
kind: constructor
statement: Complete, circuit, circulant, De Bruijn, Kautz, Imase–Itoh, butterfly and Paley digraphs, random models, one representative per class of digraphs of given order.
as-functor: De Bruijn digraph B(k,n) is functorial in the alphabet.
why: finite parameters
origin: native
compute: direct, nauty
engines: Sage: sage.graphs.digraph_generators DiGraphGenerators (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph_generators.html), sage.graphs.digraph_generators DiGraphGenerators.{DeBruijn, Kautz, Circulant, Paley, nauty_directg, ImaseItoh}
formal: new
needs: digraphs.digraph
test: the line digraph of B(k,n) is B(k,n+1); not: Kautz digraphs have loops.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.digraph_generators *

### digraphs.path-category
kind: functor
statement: Directed paths with concatenation: free category on D, path semigroup with zero, sets of paths from given sources to given targets, counting by powers of the adjacency matrix.
as-functor: Left adjoint to the forgetful functor from categories to quivers.
why: the set of all paths is finite exactly when D is finite and acyclic
origin: native
compute: enumeration by length
engines: Sage: sage.graphs.digraph DiGraph.path_semigroup (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph.html), sage.combinat.graph_path GraphPaths (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/graph_path.html), sage.combinat.graph_path GraphPaths_common.{paths, paths_from_source_to_target}, sage.graphs.generic_graph GenericGraph.all_paths (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html)
formal: mathlib CategoryTheory.Paths | mathlib Quiver.Path
needs: digraphs.digraph
test: the free category on one loop is ℕ; not: the free category functor preserves products.
from: cap:combinatorics.enumeration-and-structures cap:graphs.remaining-algorithms cap:quivers.representations-and-morphisms; Sage names of the same operation: combinat.graph_path * quivers.path_semigroup PathSemigroup

### digraphs.eulerian-counts
kind: theorem
statement: A connected finite digraph with in-degree = out-degree = deg(v) at each v has ec(D) = t_w(D) Π(deg(v)−1)! Eulerian circuits (BEST), independent of the root w.
as-functor: Isomorphism invariant.
why: finite digraph
origin: native
compute: determinant and factorials
engines: Sage: sage.graphs.generic_graph GenericGraph.eulerian_circuit (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html)
formal: new
needs: digraphs.branchings graphs.eulerian
test: the De Bruijn digraph B(2,n) with 2^n vertices has 2^{2^n − n − 1} circuits; not: every strongly connected digraph is Eulerian.
from: cap:graphs.remaining-algorithms

### digraphs.auslander-reiten
kind: method
statement: Auslander–Reiten quiver of the path algebra of a Dynkin quiver, with translation, as a digraph on indecomposable representations; flow polytope of a digraph with sources and sinks.
as-functor: Depends on the representation category; invariant under equivalences.
why: Dynkin type makes the number of indecomposables finite by Gabriel's theorem
origin: native
compute: knitting algorithm
engines: Sage: sage.graphs.digraph DiGraph.{auslander_reiten_quiver, flow_polytope} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/digraph.html)
formal: new
needs: digraphs.digraph
test: for type A_n there are n(n+1)/2 vertices; not: the quiver is finite for the Kronecker quiver.
from: cap:graphs.remaining-algorithms
