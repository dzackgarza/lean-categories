# subword-complexes: Subword complexes and brick polytopes
objects: Triples (W,Q,w) with (W,S) a Coxeter system, Q a word in S and w ∈ W such that Q contains a reduced word of w; the associated simplicial complex SC(Q,w).
morphisms: Isomorphisms of simplicial complexes induced by commutation moves of Q and diagram automorphisms; inclusion of links and deletions.
kind: chosen
paired-with: the complex up to isomorphism forgets Q
equality: Equality of data (Q,w); isomorphism of the complexes is weaker and is a comparison.
forgets-to: none
parallel-routes: none

### subword-complexes.subword-complex
kind: constructor
statement: Vertices are the positions of Q; a set of positions is a face when its complement still contains a reduced word of w; facets are complements of reduced words of w; dimension |Q| − ℓ(w) − 1; the lexicographically first and last facets are the greedy ones.
as-functor: On the groupoid of words under commutation and diagram automorphism; to simplicial complexes.
why: W may be infinite; Q is a finite word so the complex is finite
origin: native
compute: backtracking over reduced subwords using the exchange condition
engines: Sage: sage.combinat.subword_complex SubwordComplex (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subword_complex.html), sage.combinat.subword_complex SubwordComplex.{facets, greedy_facet, group, word, pi}, sage.combinat.subword_complex SubwordComplexFacet
formal: new simplicial complex on Fin n attached to a word and an element
needs: coxeter-systems.reduced-words
test: for A_2, Q = s1 s2 s1 s2 s1 and w = s1s2s1 the complex is a pentagon; not: every word Q gives a non-empty complex for every w.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.subword_complex *

### subword-complexes.topology
kind: theorem
statement: SC(Q,w) is vertex decomposable, hence shellable; it is a sphere when the Demazure product of Q equals w and a ball otherwise (Knutson–Miller); each codimension-one face lies in one or two facets.
as-functor: Invariant under isomorphism of (Q,w).
why: none
origin: native
compute: compute the Demazure product and compare with w
engines: Sage: sage.combinat.subword_complex SubwordComplex.{is_sphere, is_ball} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subword_complex.html)
formal: new
needs: subword-complexes.subword-complex coxeter-systems.demazure-product
test: SC(s1 s1, s1) is two points, a 0-sphere; not: SC(Q,w) is always a sphere.
from: cap:combinatorics.enumeration-and-structures

### subword-complexes.flips
kind: method
statement: Root function r(I,k) = Π Q_{[k−1]∖I}(α_{q_k}) and weight function; the flip of a facet I at i ∈ I replaces i by the unique j with r(I,j) = ±r(I,i), increasing when j > i; the increasing flip graph is acyclic and its transitive closure is the flip poset.
as-functor: Facets to a directed graph, natural for isomorphisms of words with their order.
why: unique j exists in the sphere case or when the position is flippable
origin: native
compute: update the root function by a reflection between i and j
engines: Sage: sage.combinat.subword_complex SubwordComplex.{increasing_flip_graph, increasing_flip_poset} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subword_complex.html), sage.combinat.subword_complex SubwordComplexFacet.{flip, root_configuration, weight_configuration, extended_root_configuration, extended_weight_configuration, upper_root_configuration}
formal: new
needs: subword-complexes.subword-complex based-root-systems.positive-roots 008.poset
test: in the pentagon each facet has two flips; not: in a ball every position of every facet is flippable.
from: cap:combinatorics.enumeration-and-structures

### subword-complexes.brick-polytope
kind: method
statement: Brick vector b(I) = −Σ_k w(I,k), brick polytope conv{b(I)}, its normal fan as a coarsening of the Coxeter fan; root-independent complexes are realized as boundary of the polar of the brick polytope.
as-functor: From spherical (Q,w) with finite W to polytopes, equivariant under diagram automorphisms.
why: finite W is needed for the weight and brick vectors to give a polytope with the Coxeter normal fan
origin: native
compute: sum of weight function values over facets
engines: Sage: sage.combinat.subword_complex SubwordComplex.{brick_polytope, brick_fan, brick_vectors, minkowski_summand, is_root_independent} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subword_complex.html), sage.combinat.subword_complex SubwordComplexFacet.brick_vector
formal: new
needs: subword-complexes.flips root-systems.weight-lattice
test: for Q = c w0(c) the brick polytope is a generalized associahedron; not: the brick polytope of a complex that is not root-independent realizes the complex.
from: cap:combinatorics.enumeration-and-structures

### subword-complexes.cluster-complex
kind: comparison
statement: For a Coxeter element c with sorting word c of c and w_0(c) of w_0, SC(c·w_0(c), w_0) is isomorphic to the c-cluster complex, facets corresponding to c-clusters and to sortable elements, and to triangulations in type A.
as-functor: Isomorphism of complexes, natural in diagram automorphisms preserving c.
why: finite W, since w_0 must exist
origin: native
compute: map a facet to the negative-simple and positive roots r(I,i)
engines: Sage: sage.combinat.subword_complex SubwordComplex.{cover_relations, greedy_facet} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subword_complex.html), sage.combinat.cluster_complex {ClusterComplex, ClusterComplexFacet} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/cluster_complex.html)
formal: new
needs: subword-complexes.subword-complex
test: A_n gives the boundary complex of the dual associahedron with Catalan(n+1) facets; not: the complex depends on c up to isomorphism.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.cluster_complex *

### subword-complexes.kappa
kind: map
statement: The map κ: W → facets sending an element to the facet whose root configuration lies in w(Φ⁺); it is onto the facets with pointed root cone, and its fibres are convex in the weak order; for c-sorting words the fibres are intervals and κ is a lattice quotient onto the increasing flip poset (Cambrian lattice).
as-functor: Surjection from the weak order for realizing words.
why: finite W because every facet cone is a union of chambers
origin: native
compute: greedy sweep of Q with inversions of w
engines: Sage: sage.combinat.subword_complex SubwordComplex.kappa_preimages (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/subword_complex.html), sage.combinat.subword_complex SubwordComplexFacet.kappa_preimage
formal: new
needs: subword-complexes.flips 009.linear-order
test: in type A for c-sorting words the fibres have cardinality counting permutations with the same Cambrian tree; not: κ is injective.
from: cap:combinatorics.enumeration-and-structures
