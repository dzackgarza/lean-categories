# link-diagrams: Link diagrams
objects: 4-regular graphs D embedded in the oriented sphere S², possibly with circles without vertices, with a choice of lower strand at each vertex and an orientation of each strand component; up to orientation preserving homeomorphism of S²
morphisms: isomorphisms of diagrams; Reidemeister moves as generators of a second relation
kind: chosen
paired-with: oriented links in S³, functor link-diagrams.to-links
equality: planar isomorphism; diagram equivalence by moves is link equivalence
forgets-to: link-diagrams.to-links
parallel-routes: PD, Gauss and DT data describe the same diagram: link-diagrams.codes


### link-diagrams.pd-code
kind: constructor
statement: Arcs numbered 1..2n along the components; crossing (a,b,c,d) = arcs met counterclockwise from the incoming lower arc a. Valid iff each number occurs twice, a and c are successive on one component, b and d likewise, and the surface glued from faces is a union of spheres, one for each connected part. The code determines a diagram on S² if the projection is connected; the relative position of split parts and circles without crossings are extra data.
as-functor: Presentation of an object; relabelling and cyclic shifts of labels are isomorphisms.
why: finite: definition; planarity is a condition, failing data describe virtual links
origin: native
compute: Face tracing and Euler characteristic.
engines: Sage: Link, Link.pd_code, Link.regions (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Spherogram: Link, PD_code (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/links_base.py)
formal: new (planar diagram code)
needs: ribbon-graphs.ribbon-graph
test: Trefoil: 3 crossings, 6 arcs, 5 regions. not: every 4-valent code is planar.
from: cap:knots.invariants

### link-diagrams.codes
kind: comparison
statement: Signed oriented Gauss code: for each component the cyclic sequence of ±crossing labels with crossing signs; DT code: for a knot numbering 1..2n pairs odd i with even a(i), sign for over/under. PD ↔ signed Gauss is bijective on diagrams with a crossing on every component; DT determines a prime knot diagram up to reflection of S².
as-functor: Isomorphisms of the groupoids of codes modulo relabelling.
why: prime: truth for DT codes, composite diagrams are ambiguous
origin: native
compute: Realize by planarity testing.
engines: Sage: Link.gauss_code, Link.oriented_gauss_code, Link.dowker_notation (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Sage: Knot.dt_code, Knots.from_gauss_code, Knots.from_dowker_code (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knot.html); Spherogram: DT_code (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/links_base.py); GAP HAP: GaussCodeKnot (https://github.com/gap-packages/hap/blob/master/lib/Quandles/quandleKnots.gi)
formal: new (code translations)
needs: link-diagrams.pd-code
test: DT 4 6 2: trefoil. not: the unsigned Gauss code determines chirality.
from: cap:knots.invariants

### link-diagrams.to-links
kind: functor
statement: D ↦ L ⊂ S³ by pushing lower strands into the lower ball. Every tame link arises. D, D' give isotopic links iff related by Reidemeister moves R1, R2, R3 and planar isotopy.
as-functor: Essentially surjective functor to oriented links; induces a bijection on diagrams modulo moves.
why: tame: truth, wild knots have no finite diagram
origin: native
compute: Search over moves; a computable bound on their number makes it a decision procedure (Coward–Lackenby).
engines: Spherogram: Link, simplify (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/links_base.py); Sage: Link (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html)
formal: new (Reidemeister theorem)
needs: link-diagrams.pd-code knots-links.link
test: A loop with one crossing ↦ unknot. not: equal crossing number and components imply isotopic.
from: cap:knots.invariants

### link-diagrams.crossing-data
kind: method
statement: n(D); sign ε(c) = ±1 (right-handed +1); writhe w(D) = Σε; linking number of components = half the sum of mixed signs; Seifert circles s(D) from orientation-respecting smoothing; Kauffman states; A- and B-adequacy; alternating: over and under alternate along every component.
as-functor: Invariants of diagrams; w changes by ±1 under R1 and not under R2, R3.
why: none
origin: native
compute: Count over crossings.
engines: Sage: Link.writhe, Link.orientation, Link.seifert_circles, Link.is_alternating (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Spherogram: linking_number, seifert_circles (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/links_base.py)
formal: new (diagram statistics)
needs: link-diagrams.pd-code
test: Standard right trefoil: n = 3, w = 3, s = 2. not: w is a link invariant.
from: cap:knots.invariants

### link-diagrams.operations
kind: functor
statement: Mirror D^*: switch all crossings; reversal of all or chosen components; connected sum at chosen arcs of chosen components; disjoint union; cables with blackboard framing; simplification by moves that do not increase n.
as-functor: Mirror and reversal are commuting involutions compatible with link-diagrams.to-links; connected sum is well defined for oriented knots.
why: knots: # independent of arcs; for links the components matter
origin: native
compute: Edit codes.
engines: Sage: Link.mirror_image, Link.reverse, Link.remove_loops (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Sage: Knot.connected_sum (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knot.html); Spherogram: simplify, mirror (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/links_base.py)
formal: new (diagram operations)
needs: link-diagrams.pd-code link-diagrams.to-links
test: Mirror of right trefoil: w = −3. not: K#K' depends only on unoriented knots.
from: cap:knots.invariants

### link-diagrams.braid-closure
kind: functor
statement: β ∈ B_n ↦ closure β̂, oriented diagram with n(β) crossings and s = n. Alexander: every oriented link is a closure (Vogel, Yamada: with s(D) strands). Markov: closures are isotopic iff the braids are related by conjugation and β ↔ βσ_n^{±1}.
as-functor: Functor on the disjoint union of the B_n with conjugation; components = cycles of the permutation of β.
why: oriented: all strands run in one direction
origin: native
compute: Vogel moves until Seifert circles are nested coherently.
engines: Sage: Link.braid (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Spherogram: braid_word (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/invariants.py); Sage: Braid (https://doc.sagemath.org/html/en/reference/groups/sage/groups/braid.html)
formal: new (braid closure)
needs: link-diagrams.crossing-data artin-groups.braid-group link-diagrams.to-links
test: σ_1³ ∈ B_2: a trefoil, n = 3, s = 2. not: conjugate braids and isotopic closures are the same relation.
from: cap:knots.invariants

### link-diagrams.seifert-matrix
kind: method
statement: Seifert surface F from s(D) discs and n(D) bands, connected after joining; V_{ij} = lk(a_i,a_j^+) on H_1(F); V−V^T = intersection form of F. Another surface: V changes by unimodular congruence and enlargement [[V,x,0],[0,0,1],[0,0,0]] or its transpose (S-equivalence).
as-functor: Diagram with choices ↦ bilinear module over ℤ; S-equivalence class is a link invariant.
why: connected F: rank 2g+μ−1, μ components
origin: native
compute: Cycle basis of the Seifert graph.
engines: Sage: Link.seifert_matrix (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Spherogram: seifert_matrix (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/invariants.py)
formal: new (Seifert form)
needs: link-diagrams.crossing-data 032.form matrices-r.matrix
test: Trefoil: [[−1,1],[0,−1]] for the right-handed one. not: V is determined by the link up to congruence.
from: cap:knots.invariants

### link-diagrams.goeritz
kind: method
statement: Checkerboard surface of D: graph on white regions, crossing incidence ±1; Goeritz matrix G = Laplacian minus one row and column: a symmetric integral form (Gordon–Litherland). |det G| = det L; σ(L) = sign G − correction by type II crossings. Reduced alternating D: ±G definite.
as-functor: Depends on the coloring; two colorings give stably related forms.
why: alternating: definiteness
origin: native
compute: Signed graph Laplacian.
engines: Spherogram: goeritz_matrix, white_graph (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/invariants.py)
formal: mathlib SimpleGraph.lapMatrix (Laplacian of a simple graph, no signs) ; new for the checkerboard graph and the Goeritz form
needs: link-diagrams.crossing-data graphs.spectral 034.lattice
test: Trefoil: G = (3) or [[2,−1],[−1,2]]. not: G is unimodular for all knots.
from: cap:knots.invariants ; lattice of a link diagram

### link-diagrams.colorings
kind: method
statement: Fox n-colorings: arcs → ℤ/n with 2·over = sum of the two under arcs; group Col_n(L) ≅ ℤ/n ⊕ Hom(H_1(Σ_2),ℤ/n), Σ_2 double branched cover. General quandle X: Hom(Q(L),X), Q(L) fundamental quandle, a complete invariant of knots up to orientation reversal of the pair.
as-functor: Invariant under Reidemeister moves; covariant in X.
why: n = p prime: a nonconstant coloring exists iff p | det L
origin: native
compute: Linear algebra mod n.
engines: Sage: Link.is_colorable, Link.colorings, Link.coloring_maps (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); GAP HAP: KnotGroup (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib Quandle
needs: link-diagrams.pd-code matrices-r.smith-form
test: Trefoil: 9 colorings mod 3. not: figure eight is 3-colorable.
from: cap:knots.invariants

### link-diagrams.table
kind: constructor
statement: Tables: Rolfsen names up to 10 crossings, HTW prime knots up to 16 crossings, Thistlethwaite links, with reference diagrams; torus link T(p,q) = closure of (σ_1…σ_{p−1})^q; two-bridge links from p/q; pretzel links. Prime knots, mirror images identified: 1,1,2,3,7,21,49,165 for 3..10 crossings.
as-functor: Points of the groupoid of diagrams; table names carry no choice of mirror image unless stated.
why: none
origin: native
compute: Lookup, then verify by hyperbolic isometry or polynomials.
engines: Sage: Knots.from_table (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knot.html); Sage: KnotInfo, KnotInfoSeries (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knotinfo.html); Spherogram: RationalTangle (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/tangles.py); SnapPy: ManifoldTable (https://github.com/3-manifolds/SnapPy/blob/master/dev/lookup.py)
formal: new (tables)
needs: link-diagrams.codes link-diagrams.braid-closure
test: T(2,3) = 3_1. not: the table lists both mirror images separately.
from: cap:knots.invariants
