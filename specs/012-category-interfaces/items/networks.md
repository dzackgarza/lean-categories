# networks: Weighted graphs and flow networks
objects: Graphs or digraphs with a function w: E → M into an ordered commutative monoid or group; flow networks (D, capacities c: A → [0,∞], sources and sinks).
morphisms: Graph maps that do not increase weights (enriched functors to the Lawvere type quantale [0,∞]); isomorphisms preserve weights.
kind: chosen
paired-with: the underlying graph
equality: Equality of graph and weights.
forgets-to: graphs.graph, digraphs.digraph
parallel-routes: categories enriched in ([0,∞],≥,+)

### networks.weighted-graph
kind: constructor
statement: A weight function on edges, weighted adjacency matrix, sum over parallel edges or minimum over them as chosen conventions, restriction to subgraphs, weight of a set of edges.
as-functor: Category of graphs with weights in a set W and graph maps preserving edge weights; change of weights along W → W'.
why: none
origin: native
compute: labels on edges
engines: Sage: sage.graphs.generic_graph GenericGraph.{weighted, weighted_adjacency_matrix, set_edge_label, edge_label} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html); GAP Digraphs: EdgeWeightedDigraph (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/weights.gd), EdgeWeights
formal: mathlib Quiver.Path.weight (weight of a path from weights of arrows, in a monoid) ; new for graphs with weights
needs: graphs.graph
test: weights identically one recover the graph metric; not: relabelling weights preserves isomorphism of weighted graphs.
from: cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.generic_graph GenericGraph.edge_labels

### networks.shortest-paths
kind: method
statement: Distances d(u,v) = inf of path weights: single source, all pairs, predecessors and path extraction; non-negative weights by Dijkstra, no negative cycle by Bellman–Ford, dense by Floyd–Warshall or Johnson; min-plus matrix closure.
as-functor: Free enriched category on a weighted digraph.
why: the infimum is attained for finite digraphs without negative cycles
origin: native
compute: Dijkstra, Bellman–Ford, Johnson, Floyd–Warshall
engines: Sage: sage.graphs.generic_graph GenericGraph.{shortest_path, shortest_paths, shortest_path_length, shortest_path_all_pairs} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.base.boost_graph {dijkstra_shortest_paths, bellman_ford_shortest_paths, floyd_warshall_shortest_paths, johnson_shortest_paths} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/base/boost_graph.html); Oscar: shortest_path_dijkstra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Graphs/functions.jl); GAP Digraphs: DigraphDijkstra (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/oper.gd), EdgeWeightedDigraphShortestPaths (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/weights.gd); Macaulay2: floydWarshall (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Graphs.m2)
formal: mathlib Quiver.Path.weight, SimpleGraph.edist (weights 1) ; new for weighted distances and the algorithms
needs: networks.weighted-graph digraphs.path-category
test: the triangle inequality d(u,w) ≤ d(u,v)+d(v,w) holds; not: Dijkstra's algorithm is correct for negative weights.
from: cap:graphs.shortest-path cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.distances_all_pairs floyd_warshall graphs.base.* *

### networks.minimum-spanning-tree
kind: method
statement: Spanning forest of least total weight; cut and cycle optimality conditions; unique when weights are pairwise distinct; greedy algorithm as matroid optimization.
as-functor: Natural for weight preserving isomorphisms when unique.
why: finite connected graphs; infinite weights need not attain an infimum
origin: native
compute: Kruskal, Prim, Borůvka
engines: Sage: sage.graphs.generic_graph GenericGraph.min_spanning_tree (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.spanning_tree {kruskal, boruvka, filter_kruskal} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/spanning_tree.html), sage.graphs.base.boost_graph min_spanning_tree (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/base/boost_graph.html); GAP Digraphs: EdgeWeightedDigraphMinimumSpanningTree (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/weights.gd); Macaulay2: kruskalSpanningForest (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Matroids.m2)
formal: mathlib SimpleGraph.Connected.exists_isTree_le (a spanning tree exists) ; new for least weight
needs: networks.weighted-graph graphs.trees matroids.weighted-basis
test: if exactly one edge has least weight and it is not a loop, it lies in every minimum spanning forest; not: a shortest path tree is a minimum spanning tree.
from: cap:graphs.minimum-spanning-tree cap:graphs.remaining-algorithms; Sage names of the same operation: graphs.spanning_tree *

### networks.maximum-flow
kind: method
statement: Flows with capacity and conservation constraints, value; if some cut has finite capacity, the maximum flow value equals the minimum cut capacity, and integer capacities admit an integral maximum flow (otherwise the value is unbounded); multicommodity flows; Gomory–Hu tree encoding all minimum cuts of an undirected graph.
as-functor: Natural for isomorphisms preserving capacities, source and sink; the value is monotone in the capacities.
why: finite networks; with infinite graphs the value may not be attained by simple augmentation
origin: native
compute: augmenting paths, push–relabel, linear programming
engines: Sage: sage.graphs.generic_graph GenericGraph.{flow, edge_cut, multicommodity_flow} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html), sage.graphs.graph Graph.gomory_hu_tree (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html); GAP Digraphs: DigraphMaximumFlow (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/weights.gd), DigraphMinimumCut
formal: new
needs: networks.weighted-graph digraphs.digraph
test: integral capacities have an integral maximum flow; not: the same holds for two-commodity flows.
from: cap:graphs.remaining-algorithms

### networks.group-flows
kind: decision
statement: Nowhere-zero flows with values in an abelian group: existence depends only on the order of a finite group (Tutte), k-flows, flow polynomial, 6-flow theorem for bridgeless graphs.
as-functor: H_1(G;A) minus coordinate hyperplanes, functorial for injective maps of A.
why: finite graph
origin: native
compute: integer program
engines: Sage: sage.graphs.generic_graph GenericGraph.nowhere_zero_flow (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html)
formal: new
needs: graphs.cycle-space
test: a graph with a bridge has no nowhere-zero flow; not: the Petersen graph has a nowhere-zero 4-flow.
from: cap:graphs.remaining-algorithms

### networks.steiner-tree
kind: method
statement: Least weight connected subgraph containing given terminals; minimum weight matching and postman tours; travelling salesman bound relations.
as-functor: Isomorphism invariants of weighted graphs with terminals.
why: finite graphs; NP-hard decision
origin: native
compute: integer program with connectivity constraints
engines: Sage: sage.graphs.generic_graph GenericGraph.{steiner_tree, traveling_salesman_problem} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html)
formal: new
needs: networks.minimum-spanning-tree
test: with two terminals the answer is a shortest path for positive weights; not: the minimum spanning tree restricted to terminals gives the answer.
from: cap:graphs.remaining-algorithms
