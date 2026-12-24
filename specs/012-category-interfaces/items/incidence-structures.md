# incidence-structures: Incidence structures and block designs
objects: Triples (P,B,I) with P, B sets and I ⊆ P×B; the design case has P, B finite and blocks identified with subsets of P with multiplicity.
morphisms: Pairs of maps (f: P → P', g: B → B') preserving incidence; isomorphisms of designs are bijective pairs with incidence preserved and reflected.
kind: existence
paired-with: orderings of points and blocks used for incidence matrices are chosen data
equality: Equality of incidence relations; isomorphism is a separate decision.
forgets-to: 001.map
parallel-routes: hypergraphs are the case of blocks as subsets, equivalently bipartite graphs with ordered sides

### incidence-structures.incidence-structure
kind: constructor
statement: From blocks, from an incidence matrix, from a relation; block sizes, point degrees, simplicity, uniformity, regularity, connectedness; the incidence matrix for chosen orders and the bipartite incidence graph.
as-functor: Fully faithful functor to graphs with a colouring of sides; k-uniform hypergraphs are complete, random or listed up to isomorphism.
why: the relation needs no finiteness; the matrix form is for finite P, B
origin: native
compute: direct
engines: Sage: sage.combinat.designs.incidence_structures IncidenceStructure (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/incidence_structures.html), sage.combinat.designs.incidence_structures IncidenceStructure.{ground_set, blocks, n_points, n_blocks, block_sizes, degrees, is_simple, is_uniform, is_regular, is_connected, incidence_matrix, incidence_graph}
formal: mathlib Configuration.lineCount, Configuration.pointCount (block sizes and point degrees; an incidence structure is a Membership instance) ; new for the bundled object, its constructors, the incidence matrix and the incidence graph
needs: 001.powerset
test: the incidence matrix M satisfies row sums = point degrees; not: two structures with equal degree sequences are isomorphic.
from: cap:combinatorics.enumeration-and-structures cap:graphs.remaining-algorithms; Sage names of the same operation: combinat.designs.incidence_structures * combinat.designs.ext_rep * graphs.hypergraph_generators *

### incidence-structures.duality
kind: functor
statement: Dual (B,P,I^op), complement of the incidence relation, induced substructure on points, trace of blocks on a subset, relabelling; the intersection graph of blocks.
as-functor: Duality is an involutive isomorphism of the category; complement is functorial for isomorphisms.
why: none
origin: native
compute: transpose or complement of the matrix
engines: Sage: sage.combinat.designs.incidence_structures IncidenceStructure.{dual, complement, induced_substructure, trace, relabel, intersection_graph} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/incidence_structures.html)
formal: mathlib Configuration.Dual ; new for complement, substructure, trace and the intersection graph
needs: incidence-structures.incidence-structure
test: dual of the dual is the original; not: duality preserves being a 2-design.
from: cap:combinatorics.enumeration-and-structures

### incidence-structures.isomorphism
kind: decision
statement: Automorphism group, canonical label, isomorphism test, enumeration of copies of one structure inside another.
as-functor: Decision on the groupoid of finite structures.
why: finite for the search to terminate
origin: native
compute: refinement and search on the coloured incidence graph
engines: Sage: sage.combinat.designs.incidence_structures IncidenceStructure.{automorphism_group, canonical_label, is_isomorphic, isomorphic_substructures_iterator} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/incidence_structures.html), sage.combinat.designs.subhypergraph_search SubHypergraphSearch (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/subhypergraph_search.html)
formal: lean-categories LeanCategories/Combinatorics/Configuration.lean (Automorphism, with refl, symm, trans) ; new for isomorphisms between two structures, canonical labels and copies
needs: incidence-structures.incidence-structure graphs.isomorphism
test: the Fano plane has 168 automorphisms; not: a 2-design always has a non-trivial automorphism.
from: cap:combinatorics.enumeration-and-structures

### incidence-structures.packing-and-coloring
kind: method
statement: Maximum sets of pairwise disjoint blocks, weak vertex colouring (no block monochromatic), edge colouring (disjoint blocks per class), Berge cyclicity.
as-functor: Numerical invariants of isomorphism classes.
why: minimum exists for finite structures
origin: native
compute: integer linear programming
engines: Sage: sage.combinat.designs.incidence_structures IncidenceStructure.{packing, coloring, edge_coloring, is_berge_cyclic} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/incidence_structures.html)
formal: new
needs: incidence-structures.incidence-structure
test: the Fano plane has weak chromatic number 3; not: every hypergraph has a weak colouring, since a block with one point admits none.
from: cap:combinatorics.enumeration-and-structures

### incidence-structures.t-designs
kind: decision
statement: t-(v,k,λ) design: v points, blocks of size k, every t-set in exactly λ blocks; derived, residual, supplementary parameters λ_i = λ C(v−i,t−i)/C(k−i,t−i); necessary integrality, Fisher's inequality v ≤ b for t = 2, λ ≥ 1 and 2 ≤ k < v; Steiner systems λ = 1.
as-functor: Property invariant under isomorphism.
why: finite: counting
origin: native
compute: count of t-subsets per block
engines: Sage: sage.combinat.designs.incidence_structures IncidenceStructure.is_t_design (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/incidence_structures.html), sage.combinat.designs.block_design {tdesign_params, WittDesign} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/block_design.html)
formal: mathlib Configuration.HasLines.card_le (v ≤ b if two points lie on exactly one block) ; new for t-designs, derived and residual designs, integrality and Fisher's inequality for λ > 1
needs: incidence-structures.incidence-structure
test: the Witt design S(5,8,24) has 759 blocks; not: integrality of all λ_i implies existence of a design.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.designs.block_design *

### incidence-structures.balanced-designs
kind: constructor
statement: Balanced incomplete block designs (v,k,λ), pairwise balanced designs with block sizes in K, Steiner triple systems (exist iff v ≡ 1,3 mod 6), quadruple systems (v ≡ 2,4 mod 6), biplanes; Bruck–Ryser–Chowla obstruction for symmetric designs; arcs and derived constructions.
as-functor: Objects with property in the category of incidence structures.
why: finite parameters
origin: native
compute: recursive constructions, difference families, stored small designs
engines: Sage: sage.combinat.designs.bibd {balanced_incomplete_block_design, PairwiseBalancedDesign, steiner_triple_system, biplane, BruckRyserChowla_check, BalancedIncompleteBlockDesign} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/bibd.html), sage.combinat.designs.steiner_quadruple_systems steiner_quadruple_system (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/steiner_quadruple_systems.html)
formal: new
needs: incidence-structures.t-designs
test: there is an STS(7), unique up to isomorphism; not: a symmetric (43,7,1) design exists.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.designs.bibd * combinat.designs.steiner_quadruple_systems * combinat.designs.database *

### incidence-structures.projective-planes
kind: constructor
statement: Projective and affine planes as incidence structures, designs of points and flats of projective and affine geometries over finite fields, Hughes planes; order n means n²+n+1 points; Desarguesian exactly when coordinatized by a division ring.
as-functor: From vector spaces and semilinear isomorphisms to incidence structures.
why: the geometry over any division ring is defined; the order count needs a finite one
origin: native
compute: enumerate one and two dimensional subspaces
engines: Sage: sage.combinat.designs.block_design {projective_plane, DesarguesianProjectivePlaneDesign, HughesPlane, ProjectiveGeometryDesign, AffineGeometryDesign, are_hyperplanes_in_projective_geometry_parameters} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/block_design.html), sage.combinat.designs.designs_pyx is_projective_plane (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/designs_pyx.html)
formal: mathlib Configuration.ProjectivePlane, Configuration.ProjectivePlane.order, Configuration.ProjectivePlane.card_points, Configuration.ProjectivePlane.card_lines, Configuration.ofField.instProjectivePlaneProjectivizationForallFinOfNatNatOfDecidableEq (plane over a field) ; new for affine planes, flats, Hughes planes and Desargues
needs: incidence-structures.incidence-structure 025.free
test: a plane of order 2 is the Fano plane; not: a projective plane of order 6 exists.
from: cap:combinatorics.enumeration-and-structures

### incidence-structures.resolvable
kind: decision
statement: A resolution is a partition of the blocks into parallel classes, each partitioning P; Kirkman triple systems (v ≡ 3 mod 6); affine planes are resolvable.
as-functor: Chosen resolutions form a category over resolvable designs.
why: finite search
origin: native
compute: exact cover on blocks and constructions
engines: Sage: sage.combinat.designs.incidence_structures IncidenceStructure.is_resolvable (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/incidence_structures.html), sage.combinat.designs.resolvable_bibd {kirkman_triple_system, resolvable_balanced_incomplete_block_design} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/resolvable_bibd.html)
formal: new
needs: incidence-structures.balanced-designs exact-covers.exact-cover
test: the affine plane of order 3 has 4 parallel classes; not: the Fano plane is resolvable.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.designs.resolvable_bibd *

### incidence-structures.group-divisible
kind: constructor
statement: Group divisible designs: points partitioned into groups, pairs in different groups in exactly one block and pairs in one group in none; transversal designs TD(k,n) as k groups of size n with blocks transversal.
as-functor: Incidence structures with a partition, functorial for bijections preserving both.
why: finite designs
origin: native
compute: verify pairs
engines: Sage: sage.combinat.designs.group_divisible_designs {GroupDivisibleDesign, group_divisible_design} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/group_divisible_designs.html), sage.combinat.designs.orthogonal_arrays {TransversalDesign, transversal_design, is_transversal_design} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/orthogonal_arrays.html), sage.combinat.designs.designs_pyx is_group_divisible_design (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/designs_pyx.html)
formal: new
needs: incidence-structures.incidence-structure
test: for n ≥ 2 a TD(n+1,n) is equivalent to a projective plane of order n; not: a TD(4,6) exists.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.designs.group_divisible_designs *

### incidence-structures.orthogonal-arrays
kind: constructor
statement: OA(k,n,t,λ): matrices with k columns over an n-set in which every choice of t columns shows each t-tuple exactly λ times; index one and strength two is TD(k,n) and k−2 mutually orthogonal Latin squares; incomplete arrays; recursive constructions of Wilson and Brouwer–van Rees type.
as-functor: Groupoid under permutation of rows, columns and symbols per column.
why: finite parameters
origin: native
compute: algebraic over finite fields and recursive constructions
engines: Sage: sage.combinat.designs.orthogonal_arrays {orthogonal_array, incomplete_orthogonal_array, wilson_construction, TD_product, largest_available_k} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/orthogonal_arrays.html), sage.combinat.designs.designs_pyx is_orthogonal_array (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/designs_pyx.html)
formal: new
needs: incidence-structures.group-divisible
test: for a prime power n ≥ 2 an OA(n+1,n) of strength two exists; not: k can exceed n+1 for strength two, index one and n ≥ 2.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.designs.orthogonal_arrays * combinat.designs.orthogonal_arrays_build_recursive * combinat.designs.orthogonal_arrays_find_recursive * combinat.designs.designs_pyx *

### incidence-structures.covering
kind: constructor
statement: Covering designs C(v,k,t): each t-set in at least one block, Schönheim lower bound ⌈v/k⌈(v−1)/(k−1)⌈…⌉⌉⌉; covering arrays CA(N;t,k,v) in which every t columns show all t-tuples, Kleitman–Spencer–Katona for t = v = 2.
as-functor: Upward closed under adding blocks.
why: minimum size exists for finite parameters
origin: native
compute: stored tables and constructions, verification by counting
engines: Sage: sage.combinat.designs.covering_design {CoveringDesign, schonheim, trivial_covering_design} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/covering_design.html), sage.combinat.designs.covering_array {covering_array, Kleitman_Spencer_Katona} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/covering_array.html), sage.combinat.designs.designs_pyx is_covering_array (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/designs_pyx.html)
formal: new
needs: incidence-structures.incidence-structure
test: C(7,3,2) = 7 by the Fano plane; not: the Schönheim bound is always attained.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.designs.covering_design * combinat.designs.covering_array *

### incidence-structures.difference-families
kind: constructor
statement: Families of subsets of a group G whose non-zero differences cover each non-identity element exactly λ times, difference sets, relative and supplementary difference sets, Singer sets; the development by translation is a design with G acting; (quasi) difference matrices.
as-functor: From groups with a family (morphisms isomorphisms of groups) to designs with G-action.
why: finite G for exact counting
origin: native
compute: counting quotients; constructions from finite fields
engines: Sage: sage.combinat.designs.difference_family {difference_family, is_difference_family, singer_difference_set, is_relative_difference_set, is_supplementary_difference_set, twin_prime_powers_difference_set} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/difference_family.html), sage.combinat.designs.difference_matrices difference_matrix (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/difference_matrices.html), sage.combinat.designs.designs_pyx {is_difference_matrix, is_quasi_difference_matrix} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/designs_pyx.html), sage.combinat.designs.evenly_distributed_sets EvenlyDistributedSetsBacktracker (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/evenly_distributed_sets.html)
formal: new
needs: incidence-structures.balanced-designs
test: {1,2,4} ⊂ Z/7 is a (7,3,1) difference set; not: {0,1,2} ⊂ Z/7 is a difference set.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.designs.difference_family * combinat.designs.difference_matrices * combinat.designs.evenly_distributed_sets *

### incidence-structures.generalized-quadrangles
kind: constructor
statement: GQ(s,t): lines of s+1 points, points on t+1 lines, for a point off a line a unique line through it meeting the line; ovoids, spreads, duality exchanges s and t; symplectic, Hermitian and orthogonal examples from polar spaces.
as-functor: Incidence structures with property; dual exchanges parameters.
why: existence of ovoids and spreads is a finite search in general
origin: native
compute: check the axiom from collinearity
engines: Sage: sage.combinat.designs.incidence_structures IncidenceStructure.{is_generalized_quadrangle, is_spread} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/incidence_structures.html), sage.combinat.designs.gen_quadrangles_with_spread {generalised_quadrangle_with_spread, dual_GQ_ovoid, is_GQ_with_spread} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/gen_quadrangles_with_spread.html)
formal: new
needs: incidence-structures.duality
test: a (s+1)×(s+1) grid is a GQ(s,1); not: W(3) of order (3,3) has an ovoid.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.designs.gen_quadrangles_with_spread *

### incidence-structures.two-graphs
kind: comparison
statement: A two-graph is a set of triples with every 4-set containing an even number of them; equivalently a switching class of graphs; regular two-graphs, descendants, Taylor's two-graph; regular means every pair is in the same number of triples.
as-functor: Equivalence of groupoids between two-graphs and switching classes.
why: none
origin: native
compute: parity of edges in triples
engines: Sage: sage.combinat.designs.twographs {TwoGraph, is_twograph, taylor_twograph, twograph_descendant} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/designs/twographs.html), sage.combinat.designs.twographs TwoGraph.{is_regular_twograph, descendant, complement}, sage.graphs.graph Graph.{twograph, seidel_switching} (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html)
formal: new
needs: incidence-structures.incidence-structure graphs.graph
test: the complement of a two-graph is a two-graph; not: switching preserves the number of edges.
from: cap:combinatorics.enumeration-and-structures cap:graphs.remaining-algorithms
