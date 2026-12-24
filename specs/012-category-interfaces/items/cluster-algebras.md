# cluster-algebras: Cluster algebras
objects: Chosen initial seed: a rank n skew-symmetrizable exchange matrix B (m×n extended, m ≥ n), and a transcendence basis x_1..x_m of a field F over Q; the algebra A generated over Z[frozen^{±1}] by all cluster variables obtained by mutation. Seeds related by mutation define the same A.
morphisms: Rooted cluster morphisms, or isomorphisms carrying clusters to clusters; mutation gives identity of A.
kind: chosen
paired-with: cluster algebras without a distinguished seed (seed pattern on the n-regular tree)
equality: Elements as Laurent polynomials in the initial seed (Laurent phenomenon).
forgets-to: 035.forget-to-commutative-rings
parallel-routes: none

### cluster-algebras.exchange-matrix-mutation
kind: map
statement: μ_k(B)_ij = -b_ij if k ∈ {i,j}, else b_ij + ([b_ik]_+[b_kj]_+ - [-b_ik]_+[-b_kj]_+); preserves the skew-symmetrizer; μ_k² = id. For quivers without 2-cycles: reverse arrows at k, add shortcuts, cancel 2-cycles.
as-functor: Involution on the set of matrices for each k; equivariant for permutations of indices.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.cluster_algebra_quiver.quiver ClusterQuiver (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/quiver.html), sage.combinat.cluster_algebra_quiver.quiver ClusterQuiver.{mutate, b_matrix, digraph, mutation_sequence, first_sink, first_source, sinks, sources, is_acyclic, is_bipartite}
formal: new from matrices-r.matrix
needs: matrices-r.matrix
test: A_2: μ_1 reverses the arrow; not: mutation preserves the number of arrows.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.cluster_algebra_quiver.quiver * combinat.cluster_algebra_quiver.interact *

### cluster-algebras.seed-mutation
kind: map
statement: x_kx_k' = Π_{b_ik>0}x_i^{b_ik} + Π_{b_ik<0}x_i^{-b_ik}; coefficient mutation in a semifield version for y-variables.
as-functor: Involution on seeds; generates the exchange graph.
why: none
origin: native
compute: rational functions
engines: Sage: sage.combinat.cluster_algebra_quiver.cluster_seed {ClusterSeed, ClusterVariable} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/cluster_seed.html), sage.combinat.cluster_algebra_quiver.cluster_seed ClusterSeed.{mutate, cluster, cluster_variable, x, y, mutation_sequence}, sage.algebras.cluster_algebra {ClusterAlgebra, ClusterAlgebraSeed} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/cluster_algebra.html), sage.algebras.cluster_algebra ClusterAlgebra.{cluster_variables, contains_seed}
formal: new from cluster-algebras.exchange-matrix-mutation and 023.fraction-field
needs: cluster-algebras.exchange-matrix-mutation 023.fraction-field
test: A_2 has 5 cluster variables; not: mutations at different k commute always.
from: cap:algebras.cluster-algebras cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.cluster_algebra_quiver.cluster_seed * algebras.cluster_algebra *

### cluster-algebras.laurent-phenomenon
kind: theorem
statement: Every cluster variable is a Laurent polynomial over Z[frozen] in each cluster, with non-negative coefficients (skew-symmetrizable case: Gross-Hacking-Keel-Kontsevich).
as-functor: Embedding of A into the Laurent ring of each seed.
why: none
origin: native
compute: exact division
engines: Sage: sage.algebras.cluster_algebra ClusterAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/cluster_algebra.html)
formal: new from cluster-algebras.seed-mutation
needs: cluster-algebras.seed-mutation
test: x_3 = (1+x_2)/x_1 in A_2; not: cluster variables are polynomials in the initial cluster.
from: cap:algebras.cluster-algebras

### cluster-algebras.g-c-d-vectors-f-polynomials
kind: method
statement: For a seed with principal coefficients: C-matrix (coefficients), G-matrix (degrees), F-polynomials F(y) with x = x^gF(y^), d-vectors (denominators). C sign-coherent; tropical duality D^{-1}G^TDC = 1 for a skew-symmetrizer D of B; conversions by separation of additions.
as-functor: Functions on seeds relative to the initial seed; piecewise linear under change of initial seed.
why: none
origin: native
compute: recursion along mutations
engines: Sage: sage.combinat.cluster_algebra_quiver.cluster_seed ClusterSeed.{c_matrix, g_matrix, d_matrix, f_polynomial, f_polynomials, c_vector, g_vector, d_vector} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/cluster_seed.html), sage.algebras.cluster_algebra ClusterAlgebra.{F_polynomial, g_vectors, find_g_vector, d_vector_to_g_vector, g_vector_to_d_vector} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/cluster_algebra.html)
formal: new from cluster-algebras.laurent-phenomenon
needs: cluster-algebras.laurent-phenomenon
test: F has constant term 1; not: g-vectors have non-negative entries.
from: cap:algebras.cluster-algebras cap:combinatorics.enumeration-and-structures

### cluster-algebras.mutation-class
kind: method
statement: All matrices or seeds up to isomorphism reachable by mutation; oriented and unoriented exchange graphs; bounded depth exploration in the infinite case; canonical label.
as-functor: Orbits of the groupoid generated by mutations and permutations.
why: none
origin: native
compute: complete when finite; otherwise to a chosen depth
engines: Sage: sage.combinat.cluster_algebra_quiver.quiver ClusterQuiver.{mutation_class, mutation_class_iter, canonical_label} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/quiver.html), sage.combinat.cluster_algebra_quiver.cluster_seed ClusterSeed.{b_matrix_class, cluster_class, variable_class, oriented_exchange_graph} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/cluster_seed.html), sage.algebras.cluster_algebra ClusterAlgebra.explore_to_depth (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/cluster_algebra.html)
formal: new from cluster-algebras.exchange-matrix-mutation
needs: cluster-algebras.exchange-matrix-mutation
test: class of A_3 quivers up to isomorphism has 4 elements; not: the Kronecker quiver has finitely many clusters.
from: cap:algebras.cluster-algebras cap:combinatorics.enumeration-and-structures

### cluster-algebras.finite-type-classification
kind: theorem
statement: A has finitely many seeds iff some seed has B with Cartan counterpart (2 on the diagonal, -|b_ij| off) of finite type; cluster variables ↔ almost positive roots by d-vectors; count of clusters Π(e_i+h+1)/(e_i+1).
as-functor: Bijection of types with strong isomorphism classes (trivial coefficients).
why: finiteness of the set of seeds is the property classified
origin: native
compute: decided through 2-finiteness: |b_ijb_ji| ≤ 3 on the whole class
engines: Sage: sage.combinat.cluster_algebra_quiver.quiver_mutation_type {QuiverMutationTypeFactory, QuiverMutationType_Irreducible} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/quiver_mutation_type.html), sage.combinat.cluster_algebra_quiver.cluster_seed ClusterSeed.is_finite (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/cluster_seed.html), sage.combinat.cluster_algebra_quiver.cluster_seed ClusterVariable.almost_positive_root
formal: new from cluster-algebras.mutation-class and cartan-types.cartan-matrix
needs: cluster-algebras.mutation-class cartan-types.cartan-matrix
test: A_3 has 14 clusters and 9 variables; not: every acyclic quiver has finite type.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.cluster_algebra_quiver.quiver_mutation_type *

### cluster-algebras.mutation-type
kind: decision
statement: Recognize mutation-finite matrices: rank ≤ 2, surface type, or exceptional (E, affine and elliptic E, X_6, X_7, and unfoldings), and name classical, affine, elliptic types; is-mutation-finite test.
as-functor: Invariant of the mutation class.
why: the test enumerates a mutation class, which ends when the class is finite; in a connected diagram of rank at least 3 a pair with |b_ij·b_ji| > 4 proves that it is infinite
origin: native
compute: Felikson-Shapiro-Tumarkin criterion
engines: Sage: sage.combinat.cluster_algebra_quiver.mutation_type is_mutation_finite (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/mutation_type.html), sage.combinat.cluster_algebra_quiver.quiver ClusterQuiver.{mutation_type, is_mutation_finite, is_finite} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/quiver.html)
formal: new from cluster-algebras.mutation-class
needs: cluster-algebras.mutation-class
test: X_7 is mutation finite; not: the quiver 1⇒2⇒3 with double arrows is mutation finite.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.cluster_algebra_quiver.mutation_type *

### cluster-algebras.coefficients
kind: constructor
statement: Principal extension (B over identity), universal coefficients in finite type (coefficient rows from g-vectors of B^T), framed quivers, frozen vertices, homogenization; specialization of coefficients.
as-functor: Functor from coefficient semifields; principal coefficients are the universal case through separation of additions.
why: principal coefficients exist for every B; universal coefficients are stated for finite type, where the set of g-vectors is finite
origin: native
compute: direct
engines: Sage: sage.combinat.cluster_algebra_quiver.cluster_seed ClusterSeed.{principal_extension, universal_extension, frozen_vertices} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/cluster_seed.html), sage.combinat.cluster_algebra_quiver.quiver ClusterQuiver.{principal_extension, exchangeable_part} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/quiver.html)
formal: new from cluster-algebras.g-c-d-vectors-f-polynomials
needs: cluster-algebras.g-c-d-vectors-f-polynomials
test: the principal extension of B has full rank n; not: universal coefficients are finite in number for the Kronecker quiver.
from: cap:combinatorics.enumeration-and-structures

### cluster-algebras.upper-cluster-algebra
kind: constructor
statement: U = intersection of Laurent rings of all clusters; A ⊆ U, equal for acyclic seeds; upper bound = intersection over the initial seed and its neighbours; equals U when every seed of the mutation class is coprime (its exchange polynomials pairwise coprime), e.g. when the extended exchange matrix has full rank (Berenstein–Fomin–Zelevinsky).
as-functor: Invariant of the mutation class; a ring of global functions on a union of tori.
why: coprime: truth, without it the upper bound can depend on the seed
origin: native
compute: for an extended exchange matrix of full rank, elements tested in n+1 Laurent rings
engines: Sage: sage.combinat.cluster_algebra_quiver.cluster_seed ClusterSeed.{find_upper_bound, get_upper_cluster_algebra_element, LLM_gen_set} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/cluster_seed.html)
formal: new from cluster-algebras.laurent-phenomenon
needs: cluster-algebras.laurent-phenomenon
test: A = U for A_n; not: A = U for the Markov quiver.
from: cap:combinatorics.enumeration-and-structures

### cluster-algebras.bases-greedy-theta
kind: method
statement: Cluster monomials are linearly independent; rank 2 greedy basis indexed by d-vectors; theta functions (GHKK), a basis of U when the full Fock–Goncharov conjecture holds, e.g. in the acyclic case with frozen variables of full rank; bipartite and generic bases as separate choices.
as-functor: Bases indexed by the tropical points; positivity of structure constants for theta.
why: the full Fock–Goncharov condition: in general theta functions can be infinite sums and span only a subalgebra between A and U
origin: native
compute: rank 2 greedy recursion
engines: Sage: sage.algebras.cluster_algebra ClusterAlgebra.{greedy_element, theta_basis_element, theta_basis_F_polynomial} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/cluster_algebra.html), sage.combinat.cluster_algebra_quiver.cluster_seed ClusterSeed.greedy (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/cluster_seed.html)
formal: new from cluster-algebras.laurent-phenomenon
needs: cluster-algebras.laurent-phenomenon
test: greedy element of a cluster variable's d-vector is that variable; not: cluster monomials span A for every Kronecker type.
from: cap:algebras.cluster-algebras cap:combinatorics.enumeration-and-structures

### cluster-algebras.cluster-complex
kind: constructor
statement: Simplicial complex with vertices cluster variables, facets clusters; in finite type the generalized associahedron of (W,c), realized by almost positive roots and c-compatibility, with Fomin-Reading k-version; d-vector and g-vector fans; cyclic rotation.
as-functor: Functor on mutation classes; flag complex in finite type.
why: the complex is defined for every seed; the model by almost positive roots needs finite type
origin: native
compute: finite type
engines: Sage: sage.combinat.cluster_complex {ClusterComplex, ClusterComplexFacet} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_complex.html), sage.algebras.cluster_algebra ClusterAlgebra.cluster_fan (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/cluster_algebra.html), sage.combinat.cluster_algebra_quiver.quiver ClusterQuiver.{d_vector_fan, g_vector_fan} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/quiver.html)
formal: new from cluster-algebras.finite-type-classification and subword-complexes.subword-complex
needs: cluster-algebras.finite-type-classification subword-complexes.subword-complex
test: for A_2 it is a pentagon; not: for A_3 it has 9 facets.
from: cap:algebras.cluster-algebras cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.cluster_complex *

### cluster-algebras.green-mutations
kind: method
statement: Vertex k green if its c-vector is non-negative; maximal green sequences end with all red; their existence, lengths, reddening sequences.
as-functor: Paths in the oriented exchange graph, functorial for induced subquivers (restriction).
why: none
origin: native
compute: search in the framed quiver
engines: Sage: sage.combinat.cluster_algebra_quiver.cluster_seed ClusterSeed.{green_vertices, red_vertices, first_green_vertex, first_red_vertex} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/cluster_seed.html), sage.combinat.cluster_algebra_quiver.cluster_seed {get_green_vertices, get_red_vertices}
formal: new from cluster-algebras.g-c-d-vectors-f-polynomials
needs: cluster-algebras.g-c-d-vectors-f-polynomials
test: A_2 has maximal green sequences of lengths 2 and 3; not: the Markov quiver has a maximal green sequence.
from: cap:combinatorics.enumeration-and-structures

### cluster-algebras.from-geometry
kind: constructor
statement: Seeds from triangulated marked surfaces (flips = mutations), from reduced words (double Bruhat cells), Grassmannians Gr(k,n) by Plücker coordinates.
as-functor: Functor from triangulations and flips to seeds and mutations.
why: triangulation without self-folded triangles for the plain quiver rule
origin: native
compute: direct
engines: Sage: sage.combinat.cluster_algebra_quiver.quiver ClusterQuiver (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_algebra_quiver/quiver.html)
formal: new from cluster-algebras.seed-mutation
needs: cluster-algebras.seed-mutation
test: Gr(2,6) has type A_3; not: Gr(3,9) has finite type.
from: cap:combinatorics.enumeration-and-structures
