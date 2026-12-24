# sandpiles: Abelian sandpiles and chip firing
objects: Pairs (G,s): a finite weighted directed multigraph with a sink reachable from every vertex; without a sink: finite graphs with the divisor group Div(G) = Z^V.
morphisms: Graph isomorphisms preserving the sink; harmonic morphisms induce maps of Jacobians.
kind: chosen
paired-with: the graph without sink
equality: Equality of configurations as functions; linear equivalence is weaker.
forgets-to: digraphs.digraph
parallel-routes: cokernels of Laplacians

### sandpiles.laplacian
kind: method
statement: Laplacian L = D − A and reduced Laplacian at s, L_vv = outdegree and −L_vw = number of arcs v → w (loops cancel), firing scripts f ∈ Z^V acting by c ↦ c − Lᵀf, linear equivalence as equality modulo the image of Lᵀ, sandpile group coker of the transposed reduced Laplacian with invariant factors, order as number of spanning trees into s.
as-functor: Functor from sink preserving isomorphisms to finite abelian groups.
why: reachability of the sink makes the reduced Laplacian invertible over Q, so the group is finite
origin: native
compute: Smith normal form
engines: Sage: sage.sandpiles.sandpile Sandpile (https://github.com/sagemath/sage/tree/10.9/src/sage/sandpiles), sage.sandpiles.sandpile Sandpile.{laplacian, reduced_laplacian, group_order, invariant_factors, group_generators, smith_form, sink}
formal: mathlib SimpleGraph.lapMatrix | new sandpile group
needs: digraphs.digraph matrices-r.smith-form
test: the sandpile group of C_n is Z/n; not: isomorphic groups imply isomorphic graphs.
from: cap:dynamics.sandpiles; Sage names of the same operation: sandpiles.sandpile {firing_graph, parallel_firing_graph, glue_graphs, partition_sandpile, admissible_partitions, min_cycles, wilmes_algorithm, triangle_sandpile, aztec_sandpile, sandlib} sandpiles.examples *

### sandpiles.stabilization
kind: method
statement: Configurations c: V∖s → ℕ, topple unstable vertices until stable; independence of the order (abelian property), firing vector, stable addition ⊕ as a commutative monoid, burst size, random addition as a Markov chain.
as-functor: Monoid homomorphism from ℕ^{V∖s} to stable configurations.
why: termination because grains leave through the reachable sink
origin: native
compute: queue of unstable vertices
engines: Sage: sage.sandpiles.sandpile SandpileConfig (https://github.com/sagemath/sage/tree/10.9/src/sage/sandpiles), sage.sandpiles.sandpile SandpileConfig.{stabilize, fire_vertex, fire_script, unstable, is_stable}, sage.sandpiles.sandpile Sandpile.{stable_configs, markov_chain, max_stable}
formal: new from SimpleGraph.lapMatrix (the Laplacian matrix of a simple graph)
needs: sandpiles.laplacian
test: the final configuration is independent of the order; not: every stable configuration is recurrent.
from: cap:dynamics.sandpiles; Sage names of the same operation: sandpiles.sandpile SandpileConfig.*

### sandpiles.recurrents-and-superstables
kind: method
statement: Recurrent configurations are the minimal ideal of the stable monoid and one per class; burning script test; superstable (G-parking) configurations dual by c_max − c; identity element; minimal recurrents; avalanche polynomial.
as-functor: Bijection of recurrents with the sandpile group.
why: finite monoid has a unique minimal ideal, a group here
origin: native
compute: burning algorithm
engines: Sage: sage.sandpiles.sandpile Sandpile.{recurrents, superstables, identity, burning_config, burning_script, max_superstables, min_recurrents, avalanche_polynomial, stationary_density} (https://github.com/sagemath/sage/tree/10.9/src/sage/sandpiles), sage.sandpiles.sandpile SandpileConfig.{is_recurrent, equivalent_recurrent, equivalent_superstable, is_superstable, dualize}
formal: new
needs: sandpiles.stabilization
test: for undirected G the number of recurrents equals the number of spanning trees; not: the zero configuration is recurrent whenever it is stable.
from: cap:dynamics.sandpiles

### sandpiles.divisors-and-riemann-roch
kind: method
statement: Div(G), degree, effective divisors in a class, rank r(D), canonical divisor K = Σ(deg v − 2)v, r(D) − r(K−D) = deg D + 1 − g (Baker–Norine) for undirected graphs, q-reduced form, Weierstrass points, polytope of |D|, Picard and Jacobian groups, Dhar threshold simulation.
as-functor: Pic functorial for harmonic morphisms.
why: finite connected undirected multigraph without loops
origin: native
compute: Dhar's algorithm for q-reduced divisors
engines: Sage: sage.sandpiles.sandpile SandpileDivisor (https://github.com/sagemath/sage/tree/10.9/src/sage/sandpiles), sage.sandpiles.sandpile SandpileDivisor.{rank, effective_div, q_reduced, is_linearly_equivalent, weierstrass_pts, polytope, Dcomplex}, sage.sandpiles.sandpile Sandpile.{canonical_divisor, genus, jacobian_representatives, picard_representatives, nonspecial_divisors}
formal: new
needs: sandpiles.laplacian
test: on a tree every degree 0 divisor is principal; not: r(D) = deg D − g for all D of degree g.
from: cap:dynamics.sandpiles; Sage names of the same operation: sandpiles.sandpile SandpileDivisor.*

### sandpiles.toppling-ideal
kind: functor
statement: Lattice ideal of the Laplacian lattice in the polynomial ring on V: homogeneous toppling ideal, Gröbner basis from the sink order, resolution with Betti numbers related to connected partitions, Hilbert function, zeros as characters of the group.
as-functor: On isomorphisms of sandpile graphs with sink, to graded polynomial rings with ideals.
why: finite variables; coordinate ring has Krull dimension one
origin: native
compute: binomial Gröbner basis
engines: Sage: sage.sandpiles.sandpile Sandpile.{ideal, groebner, resolution, betti, hilbert_function, h_vector, postulation, points, solve, unsaturated_ideal, tutte_polynomial} (https://github.com/sagemath/sage/tree/10.9/src/sage/sandpiles)
formal: new
needs: sandpiles.recurrents-and-superstables 047.ideal
test: h-vector for undirected G is given by T(1,y) coefficients (Merino); not: the ideal generated by the vertex binomials alone is always saturated.
from: cap:dynamics.sandpiles; Sage names of the same operation: sandpiles.sandpile Sandpile.*
