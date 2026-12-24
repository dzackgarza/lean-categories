# finite-posets: Finite posets
objects: a poset whose underlying set is finite; a property, with no chosen listing. A listing compatible with the order is the extra structure of linear-extensions.
morphisms: monotone maps; full subcategory of 008-partial-orders.
kind: existence
paired-with: linear-extensions
equality: as in 008-partial-orders; every test on given tables is decidable. Isomorphism has no known polynomial algorithm.
forgets-to: finite-posets.forget-to-partial-orders
parallel-routes: none

### finite-posets.is-finite
kind: decision
statement: Whether U(P) is finite, the constructor of the category. The finite posets are closed in PartOrd under subposets, finite products and coproducts, finite colimits, and hom-posets.
as-functor: isomorphism-invariant truth value: functor Core(PartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: the hypothesis itself.
origin: native
compute: depends on the presentation of U(P).
engines: none
formal: mathlib FinPartOrd ; new for closure under products, coproducts, finite colimits and hom-posets
needs: 008.poset 005.cardinality
test: divisors of 12. not: (ℕ,≤).
from: cat:finite_posets:FinitePosets m:orders:FinitePosets_n m:orders:cardinality

### finite-posets.forget-to-partial-orders
kind: functor
statement: Full inclusion FinPartOrd ⊂ PartOrd; it creates finite limits and colimits.
as-functor: fully faithful.
why: finite limits and colimits: truth, infinite products and coproducts leave the category.
origin: native
compute: immediate.
engines: none
formal: mathlib FinPartOrd.hasForgetToPartOrd ; new for the creation of finite limits and colimits
needs: finite-posets.is-finite
test: 2-chain × 2-chain is finite. not: every limit of finite posets is finite.
from: ; Mathlib Order/Category/FinPartOrd.lean

### finite-posets.finite-spaces
kind: comparison
statement: P ↦ the space on U(P) whose open sets are the upper sets; monotone maps = continuous maps. FinPartOrd ≅ finite T₀ spaces; the specialization order of the space returns P. For all posets the same gives Alexandrov-discrete T₀ spaces.
as-functor: isomorphism of categories, restriction of 082.alexandrov.
why: finiteness makes every topology Alexandrov: truth for the finite statement.
origin: derived 082.alexandrov finite-posets.forget-to-partial-orders
compute: immediate.
engines: none
formal: mathlib Topology.WithUpperSet, Topology.WithUpperSet.map, topToPreord, orderIsoSpecializationWithUpperSetTopology, homeoWithUpperSetTopologyorderIso (all preorders and Alexandrov-discrete spaces) ; new for the equivalence of categories and the finite T₀ case
needs: 082.alexandrov finite-posets.is-finite
test: the 2-chain ↔ Sierpiński space. not: a finite Hausdorff space corresponds to the 2-chain.
from: ; survey 2.8

### finite-posets.hasse-diagram
kind: functor
statement: The directed graph with vertices U(P) and an edge x → y for each cover x ⋖ y; it is acyclic without transitive edges, and ≤ is its reflexive transitive closure. Every finite acyclic graph without transitive edges arises.
as-functor: bijection on objects over a fixed set; functorial for isomorphisms.
why: finiteness: truth, covers need not generate ≤ in an infinite poset such as ℚ. Locally finite suffices.
origin: native
compute: transitive reduction.
engines: Sage: FinitePoset.hasse_diagram, cover_relations_graph (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::hasseDiagram (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html) ; Oscar: graph (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: mathlib CovBy, SimpleGraph.hasse (undirected), le_iff_reflTransGen_covBy ; new for the Digraph with adjacency CovBy and its characterization
needs: 008.covers finite-posets.is-finite
test: 2² has 4 edges. not: a triangle 0→1→2, 0→2 is a Hasse diagram.
from: m:orders:hasse_diagram m:orders:cover_relations_graph

### finite-posets.comparability-graph
kind: functor
statement: The graph with an edge {x,y} when x < y or y < x; the incomparability graph is its complement. Comparability graphs are perfect, and P and P^op have the same one.
as-functor: strictly monotone maps → graph maps.
why: none for the definition on any poset; perfection concerns finite subgraphs.
origin: native
compute: listed for finite P.
engines: Sage: FinitePoset.comparability_graph, incomparability_graph (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::comparabilityGraph, incomparabilityGraph (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html) ; Oscar: comparability_graph (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: new (SimpleGraph.fromRel applied to ≤; mathlib has the relations IncompRel and Relation.SymmGen; perfection is new)
needs: 008.lt
test: of a chain: complete graph. not: the 5-cycle is a comparability graph.
from: m:orders:comparability_graph m:orders:incomparability_graph

### finite-posets.chains-and-order-complex
kind: functor
statement: Δ(P): the simplicial complex with vertices U(P) and simplices the finite nonempty chains. The topology of Δ(P), and its homology, belong to simplicial categories. Finite chains suffice for any P, finite or not.
as-functor: PartOrd → simplicial complexes, x ↦ f(x), chains to chains.
why: only finite chains are simplices: definition.
origin: native
compute: finite P: enumerate chains.
engines: Sage: FinitePoset.order_complex, chains (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::orderComplex, chains (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib CategoryTheory.nerve, PartialOrder.mem_nerve_nonDegenerate_iff_strictMono (nondegenerate simplices are the strict chains) ; new for the simplicial complex of finite chains
needs: 008.is-chain
test: Δ(2-antichain) is two points. not: Δ(P) is contractible for every P.
from: m:orders:order_complex m:orders:chains

### finite-posets.antichains-as-ideals
kind: comparison
statement: For finite P: A ↦ ↓A is a bijection from antichains of P to lower sets, with inverse I ↦ max(I); A ↦ ↑A likewise with minimal elements. So the antichains carry two distributive lattice structures.
as-functor: isomorphism of functors on Core(FinPartOrd).
why: finiteness (ascending chain condition suffices): truth, ℕ is a lower set of ℕ without maximal elements.
origin: native
compute: immediate.
engines: Sage: FinitePosets.ParentMethods.antichains, order_ideal_generators, order_filter_generators (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html) ; Macaulay2: Posets::antichains (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib lowerClosure, upperClosure, IsAntichain.maximal_mem_lowerClosure_iff_mem, IsAntichain.minimal_mem_upperClosure_iff_mem (max(↓A) = A and min(↑A) = A) ; new for ↓max(I) = I in finite or well-founded orders and the bijection
needs: 008.generated-lower-set 008.maximal-elements 008.is-antichain
test: {4,6} ↔ ↓{4,6} in divisors of 12. not: divisors of 12 have 9 antichains (they have 10).
from: m:orders:antichains m:orders:antichains_iterator op:finite_posets:FinitePosets.ParentMethods.antichains op:finite_posets:FinitePosets.ParentMethods.order_ideal_generators op:finite_posets:FinitePosets.ParentMethods.order_filter_generators

### finite-posets.ideals-lattice
kind: functor
statement: J(P) = 008.lower-sets of a finite P as a finite distributive lattice; its members are enumerable, its join-irreducibles are the ↓x, and |J(P)| is the number of antichains.
as-functor: FinPartOrd^op ≃ FinBddDistLat, distributive-lattices.birkhoff-duality.
why: finiteness of P: truth for enumeration and counting; the lattice exists for every poset as 008.lower-sets.
origin: derived distributive-lattices.birkhoff-duality finite-posets.forget-to-partial-orders
compute: exponential output; counting is #P-complete.
engines: Sage: FinitePosets.ParentMethods.order_ideals_lattice, directed_subsets (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html) ; Macaulay2: Posets::distributiveLattice (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib LowerSet, OrderIso.supIrredLowerSet, LowerSet.supIrred_iff_of_finite, LowerSet.supIrred_Iic (join-irreducibles of J(P) are the ↓x) ; new for |J(P)| = number of antichains and the enumeration
needs: distributive-lattices.birkhoff-duality
test: |J(n-antichain)| = 2^n. not: |J(n-chain)| = n.
from: op:finite_posets:FinitePosets.ParentMethods.directed_subsets m:orders:random_order_ideal

### finite-posets.rowmotion
kind: map
statement: ρ(I) = ↓min(P∖I), a bijection of J(P). It equals the product of all toggles along a linear extension, from top to bottom, independent of the extension. Orbits partition J(P).
as-functor: automorphism of the functor J on Core(FinPartOrd); ℤ acts on J(P).
why: finiteness: every nonempty complement must have minimal elements generating it; truth, for P = ℤ, ρ(∅) = ∅ = ρ(ℤ).
origin: native
compute: linear in |P| per step.
engines: Sage: FinitePosets.ParentMethods.rowmotion, rowmotion_orbits, rowmotion_orbit_iter (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html)
formal: new rowmotion
needs: 008.toggle 008.lower-sets 008.maximal-elements
test: for P = 2-chain × 2-chain: orbits of sizes 2 and 4. not: ρ is monotone.
from: op:finite_posets:FinitePosets.ParentMethods.rowmotion op:finite_posets:FinitePosets.ParentMethods.rowmotion_orbits op:finite_posets:FinitePosets.ParentMethods.rowmotion_orbit_iter

### finite-posets.panyushev
kind: map
statement: 𝔛(A) = min(P ∖ ↓A) on antichains A; a bijection, conjugate to finite-posets.rowmotion under A ↦ ↓A. Its inverse sends A to max(P ∖ ↑A).
as-functor: automorphism of the functor of antichains on Core(FinPartOrd).
why: finiteness: as for finite-posets.rowmotion.
origin: derived finite-posets.rowmotion finite-posets.antichains-as-ideals
compute: linear per step.
engines: Sage: FinitePosets.ParentMethods.order_ideal_complement_generators, panyushev_orbits, panyushev_orbit_iter (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html)
formal: new Panyushev complement
needs: finite-posets.rowmotion finite-posets.antichains-as-ideals
test: on an n-antichain, 𝔛(A) = complement of A. not: 𝔛 has order 2 on every P.
from: op:finite_posets:FinitePosets.ParentMethods.order_ideal_complement_generators op:finite_posets:FinitePosets.ParentMethods.panyushev_orbits op:finite_posets:FinitePosets.ParentMethods.panyushev_orbit_iter

### finite-posets.toggle-orbits
kind: map
statement: For a list vs of elements of P, orbits of the composite 008.toggle τ_{vs} on J(P); the group generated by all toggles is the toggle group, the full symmetric or alternating group on J(P) for connected P.
as-functor: Core of pairs (P, list) → partitions of J(P).
why: finiteness: finite orbits; for infinite P an orbit can be infinite: totality.
origin: native
compute: iteration.
engines: Sage: FinitePosets.ParentMethods.toggling_orbits, toggling_orbit_iter (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html)
formal: new toggle group
needs: 008.toggle
test: toggling 0 then 1 in the 2-chain permutes the 3 ideals cyclically. not: toggles at a cover-related pair commute.
from: op:finite_posets:FinitePosets.ParentMethods.toggling_orbits op:finite_posets:FinitePosets.ParentMethods.toggling_orbit_iter

### finite-posets.birational-labelling
kind: constructor
statement: For a field K (or semifield) and finite P: K-labellings of P̂ = P with bounds added, functions f : P̂ → K. The generic labelling has independent indeterminates as values in the fraction field K(x_p : p ∈ P̂).
as-functor: P ↦ K^{P̂}; contravariant in P̂ by composition.
why: finitely many variables is not needed for the definition; the toggles below use finite sums over covers.
origin: native
compute: exact in K.
engines: Sage: FinitePosets.ParentMethods.birational_free_labelling (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html)
formal: new (functions on WithBot (WithTop P))
needs: bounded-posets.with-bounds 023.fraction-field 022.polynomial-ring
test: for a one-point P the generic labelling has 3 variables. not: labels are required to be monotone.
from: op:finite_posets:FinitePosets.ParentMethods.birational_free_labelling

### finite-posets.birational-toggle
kind: map
statement: T_v f agrees with f except at v ∈ P, where (T_v f)(v) = (1/f(v)) · (Σ_{u⋖v} f(u)) / (Σ_{w⋗v} 1/f(w)), covers taken in P̂. A rational involution, defined where the denominators are nonzero; T_v and T_w commute unless one covers the other.
as-functor: partial automorphism of K^{P̂}; tropicalizing gives piecewise-linear toggles.
why: covers must be finitely many for the sums: truth.
origin: native
compute: exact; undefined points are reported.
engines: Sage: FinitePosets.ParentMethods.birational_toggle, birational_toggles (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html)
formal: new birational toggles
needs: finite-posets.birational-labelling 008.covers
test: one-point P with labels a (0̂), x, b (1̂): x ↦ ab/x. not: x ↦ a/(bx).
from: op:finite_posets:FinitePosets.ParentMethods.birational_toggle op:finite_posets:FinitePosets.ParentMethods.birational_toggles

### finite-posets.birational-rowmotion
kind: map
statement: The composite of all T_v along a linear extension from top to bottom; independent of the extension. Over the tropical semifield it restricts to rowmotion on ideals.
as-functor: rational automorphism of K^{P̂}, natural for isomorphisms of P.
why: none
origin: derived finite-posets.birational-toggle linear-extensions.linear-extension
compute: exact; expression growth is exponential.
engines: Sage: FinitePosets.ParentMethods.birational_rowmotion (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html)
formal: new birational rowmotion
needs: finite-posets.birational-toggle finite-posets.rowmotion
test: order p+q on a product of a p-chain and a q-chain. not: it has finite order on every finite P.
from: op:finite_posets:FinitePosets.ParentMethods.birational_rowmotion

### finite-posets.width
kind: map
statement: The largest size of an antichain. Dilworth: it equals the least number of chains covering P, and a partition into that many chains exists. Mirsky (dual): the largest size of a chain equals the least number of antichains covering P.
as-functor: isomorphism-invariant value: functor Core(FinPartOrd) → ℕ (a discrete category); not functorial for other morphisms
why: finiteness only for totality; Dilworth holds for infinite P of finite width, and fails for infinite width.
origin: native
compute: bipartite matching, polynomial.
engines: Sage: FinitePoset.width, dilworth_decomposition (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::dilworthNumber (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new Dilworth and Mirsky theorems (no Mathlib declaration found)
needs: 008.is-antichain 008.is-chain
test: divisors of 12: width 2 with 2 chains. not: divisors of 12 are a union of one chain.
from: m:orders:width m:orders:dilworth_decomposition

### finite-posets.longest-chain
kind: map
statement: The number of elements of a longest chain, with such a chain as certificate; it is 008.height-of-element's supremum plus one. Level sets: L_0 = min P, L_{i+1} = min(P ∖ (L_0∪…∪L_i)); there are as many as the longest chain has elements.
as-functor: isomorphism-invariant value: functor Core(FinPartOrd) → ℕ (a discrete category); not functorial for other morphisms
why: totality: the value is in ℕ ∪ {∞} for infinite P.
origin: derived 008.height-of-element finite-posets.forget-to-partial-orders
compute: longest path, linear in the Hasse diagram.
engines: Sage: FinitePoset.height, maximal_chain_length, level_sets (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib Set.chainHeight (number of elements of a longest chain), LTSeries.longestOf (such a chain), Order.krullDim, Order.krullDim_eq_iSup_height (one less) ; new for the level sets and their number
needs: 008.height-of-element
test: divisors of 12: 4. not: divisors of 12: 3.
from: m:orders:height m:orders:maximal_chain_length m:orders:level_sets

### finite-posets.greene-shape
kind: map
statement: The partition λ(P) with λ_1+…+λ_k = largest size of a union of k chains; its conjugate gives the same for antichains (Greene–Kleitman). λ_1 = longest chain, number of parts = width.
as-functor: isomorphism-invariant value: functor Core(FinPartOrd) → partitions of |P| (a discrete category); not functorial for other morphisms
why: finiteness: a partition of |P|.
origin: native
compute: minimum cost flow in the network with 2|P|+2 vertices.
engines: Sage: FinitePoset.greene_shape, frank_network (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::greeneKleitmanPartition (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new Greene–Kleitman theorem
needs: finite-posets.width finite-posets.longest-chain
test: divisors of 12: (4,2). not: divisors of 12: (3,3).
from: m:orders:greene_shape m:orders:frank_network

### finite-posets.dimension
kind: map
statement: The least n with an order embedding of P in a product of n linear orders, equivalently the least n such that ≤ is an intersection of n linear extensions. dim ≤ 1 iff P is linear.
as-functor: isomorphism-invariant value: functor Core(PartOrd) → cardinals (a discrete category); not functorial for other morphisms, monotone under embeddings.
why: finiteness is used only by the algorithm; the definition holds for all P.
origin: native
compute: NP-hard for n ≥ 3; polynomial for dim ≤ 2.
engines: Sage: FinitePoset.dimension (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new Dushnik–Miller dimension
needs: linear-extensions.linear-extension 008.embedding 008.has-linear-extension
test: dim(2^n) = n. not: dim(3-antichain) = 3 (it is 2).
from: m:orders:dimension

### finite-posets.chain-free-tests
kind: decision
statement: (m+n)-free: no induced subposet isomorphic to a disjoint union of an m-chain and an n-chain. Interval orders are the (2+2)-free posets, semiorders the (2+2)- and (3+1)-free ones, weak orders the (1+2)-free ones.
as-functor: isomorphism-invariant truth value: functor Core(PartOrd) → Ω (Ω discrete); not functorial for other morphisms, closed under subposets.
why: m, n finite: definition of the pattern.
origin: native
compute: polynomial for fixed m, n.
engines: Sage: FinitePoset.is_incomparable_chain_free (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new forbidden subposets
needs: 008.embeds-in 008.coproduct
test: 2² is (2+2)-free. not: the 2-chain ⊔ 2-chain is an interval order.
from: m:orders:is_incomparable_chain_free

### finite-posets.series-parallel
kind: decision
statement: Whether finite P is obtained from points by disjoint union and ordinal sum; equivalently P has no induced subposet N (a<c, b<c, b<d only). The unique factorization of P into ordinal summands and components is the decomposition tree.
as-functor: isomorphism-invariant truth value: functor Core(FinPartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness: finitely many steps; truth of the N-free criterion.
origin: native
compute: linear time.
engines: Sage: FinitePoset.is_series_parallel, ordinal_summands (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new series-parallel posets
needs: 008.ordinal-sum 008.coproduct 008.embeds-in
test: 2² is series-parallel. not: divisors of 12.
from: m:orders:is_series_parallel m:orders:ordinal_summands

### finite-posets.skeleton-poset-counts
kind: map
statement: The degree polynomial Σ_{x∈P} s^{in(x)} t^{out(x)} with in and out the numbers of lower and upper covers of x; its value at s=t=1 is |P|, and its two derivatives there give the number of covers.
as-functor: isomorphism-invariant value: functor Core(FinPartOrd) → ℤ[s,t] (a discrete category); not functorial for other morphisms
why: finite sum: truth.
origin: native
compute: from the Hasse diagram.
engines: Sage: FinitePoset.degree_polynomial (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::degreePolynomial (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new degree polynomial of a digraph
needs: finite-posets.hasse-diagram 022.polynomial-ring
test: 2²: s² + 2st + t². not: 2²: 4st.
from: m:orders:degree_polynomial

### finite-posets.order-polynomial
kind: map
statement: Ω_P(m) = number of monotone maps P → {1<…<m}, a polynomial in m of degree |P| with leading coefficient e(P)/|P|!, e(P) the number of linear extensions. Strict maps give (−1)^{|P|} Ω_P(−m).
as-functor: isomorphism-invariant value: functor Core(FinPartOrd) → ℚ[m] (a discrete category); not functorial for other morphisms
why: finite P: truth, the count is infinite or not polynomial otherwise.
origin: native
compute: from J(P): Ω_P(m) = zeta polynomial of J(P).
engines: Sage: FinitePoset.order_polynomial (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new order polynomial
needs: finite-posets.ideals-lattice 008.monotone-map locally-finite-posets.zeta-polynomial
test: for the 2-antichain Ω = m². not: for the 2-chain Ω = m² (it is m(m+1)/2).
from: m:orders:order_polynomial

### finite-posets.p-partitions
kind: functor
statement: For finite P with a second total order ≺ on its elements: maps f : P → ℕ_{>0} with i <_P j ⇒ f(i) ≤ f(j), strictly if j ≺ i. The enumerator Σ_f ∏ x_{f(p)}^{w(p)} is a quasisymmetric function; it is the sum over linear extensions of fundamental ones when w = 1.
as-functor: Core of triples (P,≺,w) → quasisymmetric functions.
why: finiteness: monomials of finite degree.
origin: native
compute: sum over linear extensions.
engines: Sage: FinitePoset.p_partition_enumerator (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::pPartitionRing (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new P-partitions
needs: 008.monotone-map linear-extensions.linear-extensions-set
test: 2-chain, natural ≺: Σ_{i≤j} x_i x_j. not: 2-chain, reversed ≺: the same series.
from: m:orders:p_partition_enumerator

### finite-posets.order-polytope
kind: constructor
statement: O(P) = {t ∈ ℝ^P : 0 ≤ t_p ≤ 1, t_p ≤ t_q for p ≤ q}; vertices are indicators of upper sets, volume e(P)/|P|!, Ehrhart polynomial Ω_P(m+1). Chain polytope C(P) = {t ≥ 0 : Σ_{p∈C} t_p ≤ 1 for chains C} with vertices indicators of antichains and the same Ehrhart polynomial. The polytope belongs to the convex geometry category.
as-functor: O : FinPartOrd^op → polytopes, t ↦ t∘f; C on Core only.
why: finiteness: a polytope is finite-dimensional.
origin: native
compute: facet and vertex descriptions.
engines: Sage: FinitePoset.order_polytope, chain_polytope (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Oscar: order_polytope, chain_polytope (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: new Stanley's two poset polytopes
needs: 008.upper-sets finite-posets.order-polynomial linear-extensions.count
test: O(2-chain) is a triangle of area 1/2. not: O(2-chain) is a square.
from: m:orders:order_polytope m:orders:chain_polytope

### finite-posets.coxeter-transformation
kind: map
statement: With Z the ζ-matrix of finite P over ℤ, c_P = −Z^{-1}Z^{tr} (up to transposition by convention): the action of the Auslander–Reiten translate on K₀ of modules over the incidence algebra. Its characteristic polynomial and the invariant factors of x − c_P depend only on the conjugacy class; they are invariants of the derived category.
as-functor: Core(FinPartOrd) → conjugacy classes in GL(ℤ^P).
why: finiteness: matrix inversion and finite rank K₀.
origin: native
compute: exact integer linear algebra.
engines: Sage: FinitePoset.coxeter_transformation, coxeter_polynomial, coxeter_smith_form (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::coxeterPolynomial (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new (from mathlib IncidenceAlgebra.zeta and IncidenceAlgebra.mu)
needs: locally-finite-posets.zeta-function matrices-r.matrix matrices-r.smith-form
test: 3-chain: x³+x²+x+1. not: 3-chain: (x−1)³.
from: m:orders:coxeter_transformation m:orders:coxeter_polynomial m:orders:coxeter_smith_form

### finite-posets.is-d-complete
kind: decision
statement: Whether finite P satisfies Proctor's d-completeness conditions on double-tailed diamond intervals; forests, shapes and shifted shapes are examples. For such P the number of linear extensions is |P|!/∏ hook lengths.
as-functor: isomorphism-invariant truth value: functor Core(FinPartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness: hook lengths and |P|!.
origin: native
compute: local tests on intervals.
engines: Sage: FinitePoset.is_d_complete (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new d-complete posets
needs: 008.interval linear-extensions.count
test: rooted forests with the roots on top. not: an arbitrary finite poset has e(P) = |P|!/∏|↓x|.
from: m:orders:is_d_complete m:orders:LinearExtensionsOfPosetWithHooks

### finite-posets.jump-number
kind: map
statement: The least number of consecutive pairs (e_i, e_{i+1}) with e_i ≮ e_{i+1} over linear extensions of P. P is jump-critical if every proper subposet has smaller jump number.
as-functor: isomorphism-invariant value: functor Core(FinPartOrd) → ℕ (a discrete category); not functorial for other morphisms
why: finiteness: lists.
origin: native
compute: NP-hard; search.
engines: Sage: FinitePoset.jump_number, is_jump_critical (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new jump number
needs: linear-extensions.jumps
test: 3-antichain: 2, and it is jump-critical. not: jump number of 2² is 2 (it is 1).
from: m:orders:jump_number m:orders:is_jump_critical

### finite-posets.greedy-posets
kind: decision
statement: A linear extension is greedy if e_{i+1} is above e_i whenever some available element is; P is greedy if all greedy linear extensions have the same number of jumps.
as-functor: isomorphism-invariant truth value: functor Core(FinPartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness: lists.
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FinitePoset.is_greedy (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new greedy posets
needs: linear-extensions.is-greedy linear-extensions.jumps
test: every series-parallel poset. not: divisors of 12 (greedy extensions with 1 and with 2 jumps).
from: m:orders:is_greedy

### finite-posets.diamonds
kind: map
statement: The set of quadruples (w;{x,y};z) with w ⋖ x, y ⋖ z and x ≠ y, and whether every pair of upper covers x, y of w has exactly one common upper cover z.
as-functor: Core(PartOrd) → Sets × Ω.
why: none
origin: native
compute: finite P from covers.
engines: Sage: FinitePoset.diamonds (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new diamonds in Hasse diagrams
needs: 008.covers
test: 2² has one diamond. not: the pentagon has a diamond.
from: m:orders:diamonds

### finite-posets.antichain-lattice-of-maximum
kind: theorem
statement: The antichains of maximum size of a finite poset form a distributive lattice under A ≤ B iff ↓A ⊆ ↓B (Dilworth).
as-functor: Core(FinPartOrd) → finite distributive lattices.
why: finite width: truth.
origin: native
compute: matching plus closure.
engines: none
formal: new maximum antichains
needs: finite-posets.width 008.generated-lower-set distributive-lattices.is-distributive
test: 2 disjoint 2-chains: 2². not: 2 disjoint 2-chains have 2 maximum antichains.
from: ; Dilworth 1960

### finite-posets.random-elements
kind: constructor
statement: Finite probability spaces attached to P: the uniform measures on lower sets, on antichains, on maximal chains, on linear extensions. A sampler returns an element of the set with a stated law; Sage's random order ideal is uniform, its random maximal chain, maximal antichain and linear extension are not.
as-functor: Core(FinPartOrd) → finite sets with a probability measure.
why: finiteness: truth, a uniform measure needs a finite set.
origin: native
compute: coupling from the past for lower sets; Markov chain with certified bound for linear extensions.
engines: Sage: FinitePoset.random_order_ideal, random_linear_extension, random_maximal_chain, random_maximal_antichain, random_subposet (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib MeasureTheory.Measure.uniformOfFinset ; new for the samplers and their laws
needs: finite-posets.ideals-lattice 008.maximal-chains linear-extensions.linear-extensions-set
test: each of the 3 lower sets of the 2-chain has probability 1/3. not: choosing covers uniformly step by step from below gives the uniform law on maximal chains of every poset.
from: m:orders:random_order_ideal m:orders:random_linear_extension m:orders:random_maximal_chain m:orders:random_maximal_antichain m:orders:random_subposet

### finite-posets.standard-examples
kind: constructor
statement: Named finite posets: n-chain, n-antichain, 2^n, set partitions by refinement, partitions of n by dominance, noncrossing partitions, face posets of polytopes and complexes, flats of matroids. Each is a poset with stated relation; none is structure on the category.
as-functor: points 1 → Ob(FinPartOrd) indexed by parameters.
why: finite parameters.
origin: native
compute: listed; sizes grow as binomials, Bell or Catalan numbers.
engines: Macaulay2: Posets::chain, booleanLattice, partitionLattice, dominanceLattice, ncpLattice, facePoset, intersectionLattice, lcmLattice (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html) ; Sage: posets catalogue (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/poset_examples.html) ; Oscar: maximal_ranked_poset, face_poset (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: mathlib Finpartition.instPartialOrder (set partitions by refinement), Matroid.IsFlat (flats), Finset.instLattice (2^n) ; new for dominance order, noncrossing partitions and face posets of polytopes
needs: finite-posets.is-finite 008.poset
test: noncrossing partitions of a 4-set: 14 elements. not: set partitions of a 4-set: 14 elements (15).
from: op:posets:Posets.example
