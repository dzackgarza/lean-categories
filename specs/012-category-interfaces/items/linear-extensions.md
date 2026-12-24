# linear-extensions: Posets with a chosen linear extension
objects: a poset P with a linear order ⊑ on the same set and x ≤ y ⇒ x ⊑ y. For finite P: a listing e₁,…,e_n of P with e_i < e_j ⇒ i < j. The listing is data and need not come from how P was entered.
morphisms: maps monotone for ≤ and for ⊑.
kind: chosen
paired-with: 008-partial-orders (linear-extensions.forget-to-partial-orders)
equality: as posets, with equal linear orders.
forgets-to: linear-extensions.forget-to-partial-orders linear-extensions.forget-to-linear-orders
parallel-routes: (linear-extensions.forget-to-partial-orders then to sets) and (linear-extensions.forget-to-linear-orders then to sets): cell linear-extensions.carrier-comparison

### linear-extensions.linear-extension
kind: constructor
statement: From P and a linear order ⊑ (or a finite list of all elements); refuses unless ⊑ contains ≤.
as-functor: object over PartOrd; the fibre over P is linear-extensions.linear-extensions-set.
why: a list is available only for finite P: totality of that input format; the constructor from ⊑ needs no finiteness.
origin: native
compute: finite: check covers against positions.
engines: Sage: FinitePoset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Sage: FinitePoset.linear_extension, is_linear_extension (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Sage: LinearExtensionOfPoset.poset, to_poset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/linear_extensions.html) ; Macaulay2: Posets::indexLabeling (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib LinearExtension (a type synonym of P carrying one extension selected by choice) ; new structure with a given order ⊑ containing ≤ and the listing of a finite P
needs: 008.poset 009.linear-order
test: 1,2,3,6 for divisors of 6. not: 1,6,2,3 for divisors of 6.
from: m:orders:LinearExtensionOfPoset m:orders:linear_extension m:orders:is_linear_extension m:orders:with_linear_extension m:orders:poset m:orders:to_poset

### linear-extensions.forget-to-partial-orders
kind: functor
statement: (P,⊑) ↦ P; surjective on objects by Szpilrajn's theorem, with no natural section.
as-functor: faithful functor to PartOrd.
why: choice: surjectivity on objects for infinite P is Szpilrajn's theorem, which is not provable in ZF; for finite P none.
origin: native
compute: immediate.
engines: none
formal: mathlib extend_partialOrder (Szpilrajn: every partial order is contained in a linear one), toLinearExtension (the monotone identity map P → LinearExtension P) ; new the functor
needs: linear-extensions.linear-extension 008.has-linear-extension
test: two extensions of the 2-antichain have the same image. not: the functor is an equivalence.
from: ; choice of a compatible listing is structure

### linear-extensions.forget-to-linear-orders
kind: functor
statement: (P,⊑) ↦ (U(P),⊑).
as-functor: faithful functor to LinOrd.
why: none
origin: native
compute: immediate.
engines: none
formal: new projection to the linear order
needs: linear-extensions.linear-extension 009.linear-order
test: finite P with n elements ↦ n-chain. not: the functor is full.
from: ; mathematics

### linear-extensions.carrier-comparison
kind: cell
statement: Both routes to Sets return U(P) with the same function; identity comparison.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: new identity 2-cell
needs: linear-extensions.forget-to-partial-orders linear-extensions.forget-to-linear-orders
test: identity on {1,2,3,6}. not: the component reverses the list.
from: ; owner of the diamond

### linear-extensions.linear-extensions-set
kind: functor
statement: 𝓛(P): all linear orders containing ≤. Nonempty for every P. For finite P this is a finite set in bijection with maximal chains of J(P).
as-functor: Core(PartOrd) → Sets; also contravariant for bijective monotone maps P → P′: 𝓛(P′) → 𝓛(P).
why: choice for nonempty at infinite P (Szpilrajn); none for the set itself; the bijection with maximal chains is stated for finite P since for infinite P maximal chains of J(P) need not be indexed by positions.
origin: native
compute: finite P: enumeration with constant amortized time (Pruesse–Ruskey).
engines: Sage: FinitePoset.linear_extensions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Sage: LinearExtensionsOfPoset.LinearExtensionsOfPoset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/linear_extensions.html) ; Macaulay2: Posets::linearExtensions (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib extend_partialOrder (nonempty for every P), LinearExtension (one element of the set) ; new the set 𝓛(P), its finiteness and the bijection with maximal chains of J(P)
needs: linear-extensions.linear-extension 008.isomorphism
test: 2² has 2 linear extensions. not: divisors of 12 have 4 linear extensions (5).
from: m:orders:linear_extensions m:orders:LinearExtensionsOfPoset

### linear-extensions.count
kind: map
statement: e(P) = |𝓛(P)| for finite P. e(P ⊔ Q) = binom(|P|+|Q|,|P|) e(P) e(Q), e(P ⊕ Q) = e(P) e(Q). For forests with roots on top, e(P) = |P|!/∏_x |↓x|; similar product or determinant formulas for d-complete posets and mobiles.
as-functor: isomorphism-invariant value: functor Core(FinPartOrd) → ℕ (a discrete category); not functorial for other morphisms
why: finiteness: a finite count.
origin: native
compute: #P-complete in general; polynomial for forests, mobiles, d-complete posets.
engines: Sage: LinearExtensionsOfPoset.cardinality (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/linear_extensions.html) ; Sage: LinearExtensionsOfPoset.cardinality (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/linear_extensions.html) with classes LinearExtensionsOfForest, LinearExtensionsOfPosetWithHooks, LinearExtensionsOfMobile
formal: new number of linear extensions
needs: linear-extensions.linear-extensions-set 008.ordinal-sum
test: 2³ has 48. not: e(2 disjoint 2-chains) = 4 (6).
from: m:orders:LinearExtensionsOfForest m:orders:LinearExtensionsOfMobile m:orders:LinearExtensionsOfPosetWithHooks

### linear-extensions.position-spectrum
kind: map
statement: For finite P and a ∈ P, the sequence (s_1,…,s_n), s_i = number of linear extensions with a in position i; Σ s_i = e(P). For P whose Hasse diagram is a forest there is a polynomial algorithm (Atkinson).
as-functor: Core of pointed finite posets → ℕ^n.
why: finiteness: positions in a list.
origin: native
compute: from enumeration; polynomial for forests.
engines: Sage: FinitePoset.spectrum, atkinson (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new position spectrum
needs: linear-extensions.count
test: atom of 2²: (0,1,1,0). not: 4 in divisors of 12: (0,0,2,1,2,0).
from: m:orders:spectrum m:orders:atkinson

### linear-extensions.tau
kind: map
statement: τ_i exchanges e_i and e_{i+1} in a finite linear extension if they are incomparable in P and otherwise does nothing; τ_i² = 1 and τ_i τ_j = τ_j τ_i for |i−j| ≥ 2.
as-functor: action of ∗_{n−1} ℤ/2 on 𝓛(P), natural for isomorphisms.
why: adjacent positions: a listing of type n or ℕ.
origin: native
compute: constant time.
engines: Sage: LinearExtensionOfPoset.tau (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/linear_extensions.html)
formal: new Bender–Knuth type involutions
needs: linear-extensions.linear-extensions-set
test: 1,2,3,6 ↦ 1,3,2,6 under τ₂. not: τ₁ changes 1,2,3,6.
from: m:orders:tau

### linear-extensions.promotion
kind: map
statement: ∂ = τ_1 then τ_2 … then τ_{n−1}, and ∂_i starts at i; evacuation is the composite of promotions on successively shorter initial segments. ∂ is a bijection of 𝓛(P) and evacuation is an involution, evac∘∂∘evac = ∂^{-1}.
as-functor: automorphisms of 𝓛 on Core(FinPartOrd).
why: finiteness: finite products of τ_i.
origin: derived linear-extensions.tau linear-extensions.tau
compute: O(n) and O(n²).
engines: Sage: LinearExtensionOfPoset.promotion, evacuation (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/linear_extensions.html)
formal: new promotion and evacuation
needs: linear-extensions.tau
test: on an n-antichain ∂ has order n. not: ∂ is trivial on the 2-antichain.
from: m:orders:promotion m:orders:evacuation

### linear-extensions.jumps
kind: map
statement: The number of i with e_i ≮ e_{i+1}, equivalently e_{i+1} does not cover e_i: a comparable consecutive pair of a linear extension is always a cover.
as-functor: 𝓛(P) → ℕ.
why: finite list.
origin: native
compute: linear.
engines: Sage: LinearExtensionOfPoset.jump_count (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/linear_extensions.html)
formal: new jumps of a linear extension
needs: linear-extensions.linear-extension 008.covers
test: 1,2,3,6 for divisors of 6 has 1 jump. not: 1,2,3,6 has 0 jumps.
from: m:orders:jump_count

### linear-extensions.is-greedy
kind: decision
statement: Greedy: whenever some minimal element of P ∖ {e_1,…,e_i} is greater than e_i, then e_{i+1} > e_i. Supergreedy: e_{i+1} is above the last e_j (j ≤ i) that has an available element above it.
as-functor: subsets of 𝓛(P), functorial for isomorphisms.
why: finite list.
origin: native
compute: linear scan.
engines: Sage: LinearExtensionOfPoset.is_greedy, is_supergreedy (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/linear_extensions.html)
formal: new greedy linear extensions
needs: linear-extensions.linear-extension
test: any extension of a chain. not: 1,2,3,4,6,12 for divisors of 12 is greedy (after 2 it leaves 4).
from: m:orders:is_supergreedy

### linear-extensions.extension-graph
kind: constructor
statement: The graph on 𝓛(P) with an edge between extensions that differ by exchanging one adjacent incomparable pair; connected for finite P. Edges are the nontrivial τ_i.
as-functor: Core(FinPartOrd) → graphs.
why: finiteness: connectedness is by finitely many exchanges; truth.
origin: native
compute: size e(P).
engines: Sage: FinitePoset.linear_extensions_graph (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new linear extension graph
needs: linear-extensions.tau
test: for 2²: one edge. not: for divisors of 12 it has 4 edges (5).
from: m:orders:linear_extensions_graph

### linear-extensions.markov-chain
kind: constructor
statement: On 𝓛(P), P finite with n elements, using one family of operators (τ_i)_{i<n} or (∂_i)_{i≤n}: from the listing e the i-th operator is applied at rate x_i (index labelling) or x_{e_i} (labelling by the element in position i). Data: the labelled digraph and the generator matrix over ℤ[x] whose diagonal makes the sums out of each state 0; for rates ≥0 with sum 1 it becomes a transition matrix. The matrix presents, in an order of 𝓛(P), a linear map of the free module on 𝓛(P).
as-functor: Core(FinPartOrd) → endomorphisms of ℤ[x]^{(𝓛(P))}; the labelling by elements uses the variables x_p, p∈P, moved by isomorphisms.
why: finite P: truth (finite sums; 𝓛(P) of an infinite antichain is not a finite state space).
origin: native
compute: size e(P)².
engines: Sage: LinearExtensionsOfPoset.markov_chain_digraph, markov_chain_transition_matrix (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/linear_extensions.html)
formal: new promotion Markov chains (Ayyer–Klee–Schilling)
needs: linear-extensions.promotion linear-extensions.tau 025.free matrices-r.matrix
test: with index rates every τ_i and ∂_i is a bijection, so the uniform law is stationary. not: with rates x_{e_i} the ∂-chain has uniform stationary law (2-antichain {a,b}: the weights of ab and ba are as x_b to x_a).
from: m:orders:markov_chain_digraph m:orders:markov_chain_transition_matrix
