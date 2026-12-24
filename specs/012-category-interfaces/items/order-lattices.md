# order-lattices: Lattices (order-theoretic)
objects: a poset L in which every two elements have a supremum x ∨ y and an infimum x ∧ y. No bounds are required (ℤ is a lattice) and ∅ is allowed. This is unrelated to lattices with a bilinear form.
morphisms: maps preserving ∨ and ∧. Monotone maps, and maps preserving only one operation, are arrows of 008-partial-orders and join-semilattices.
kind: both-none
paired-with: none
equality: as in 008-partial-orders. Equality of lattice terms in free lattices is decidable (order-lattices.free).
forgets-to: order-lattices.forget-to-join-semilattices order-lattices.forget-to-meet-semilattices
parallel-routes: (order-lattices.forget-to-join-semilattices then join-semilattices.forget-to-partial-orders) and (order-lattices.forget-to-meet-semilattices then the dual functor to posets): cell order-lattices.order-comparison

### order-lattices.lattice
kind: constructor
statement: From a poset with all pairwise suprema and infima, or from a set with two associative, commutative operations satisfying x ∨ (x ∧ y) = x = x ∧ (x ∨ y); the two forms determine each other. Refuses otherwise.
as-functor: object of Lat; full on objects of PartOrd satisfying the property, not full on arrows.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: LatticePoset, FiniteLatticePoset (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) ; Macaulay2: Posets::isLattice (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib Lattice, Lattice.mk' (from two operations with absorption), Lat (category)
needs: 008.is-semilattice-or-lattice join-semilattices.semilattice
test: (ℤ,≤) with max and min. not: {2,3,12,18} ∪ {1,36} under divisibility (2 and 3 have two minimal upper bounds).
from: m:orders:LatticePoset m:orders:FiniteLatticePoset cat:lattice_posets:LatticePosets cat:finite_lattice_posets:FiniteLatticePosets

### order-lattices.forget-to-join-semilattices
kind: functor
statement: (L,∨,∧) ↦ (L,∨), f ↦ f. Faithful, not full.
as-functor: Lat → JoinSemilat; creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib LatticeHomClass.toSupHomClass (on arrows), Lat ; new for the functor (SemilatSupCat has a bottom element)
needs: order-lattices.lattice join-semilattices.semilattice
test: a join-preserving bijection of lattices also preserves ∧. not: every join-preserving map preserves ∧.
from: ; Mathlib Order/Category/Lat.lean

### order-lattices.forget-to-meet-semilattices
kind: functor
statement: (L,∨,∧) ↦ (L,∧): the composite of order-lattices.dual, order-lattices.forget-to-join-semilattices and join-semilattices.dual-equivalence.
as-functor: Lat → MeetSemilat.
why: none
origin: derived order-lattices.dual order-lattices.forget-to-join-semilattices order-lattices.order-comparison
compute: immediate.
engines: none
formal: new composite functor
needs: order-lattices.forget-to-join-semilattices order-lattices.dual join-semilattices.dual-equivalence
test: on (ℕ_{>0},∣) the operation is gcd. not: on (ℕ_{>0},∣) the operation is lcm.
from: ; mathematics

### order-lattices.order-comparison
kind: cell
statement: The orders x∨y = y and x∧y = x agree by absorption, so the two routes Lat → PartOrd are equal; the comparison has identity components.
as-functor: invertible 2-cell between functors Lat → PartOrd.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib sup_eq_right, inf_eq_left (both orders agree) ; new for the identity 2-cell
needs: order-lattices.lattice
test: 2 ≤ 6 by either rule in divisibility. not: on ℤ with ∨ = max the rule x ∧ y = x gives the reversed order.
from: ; owner of the diamond

### order-lattices.dual
kind: functor
statement: L^op with ∨ and ∧ exchanged. A property is self-dual when L has it iff L^op has it (modularity, distributivity, semidistributivity are; upper semimodularity is not).
as-functor: (−)^op : Lat → Lat, involutive.
why: none
origin: derived 008.dual 008.dual
compute: immediate.
engines: none
formal: mathlib Lat.dualEquiv
needs: 008.dual order-lattices.lattice
test: the pentagon is self-dual. not: upper semimodularity is self-dual.
from: ; Mathlib Order/Category/Lat.lean

### order-lattices.is-lattice-morphism
kind: decision
statement: Whether a map f : L → M preserves ∨ and ∧. Preserving them on pairs implies it for nonempty finite families; bounds and infinite joins need separate conditions.
as-functor: property of arrows of PartOrd; closed under composition.
why: finite families: truth, preservation of pairs says nothing about infinite joins.
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePosets.ParentMethods.is_lattice_morphism (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_lattice_posets.html)
formal: mathlib LatticeHom
needs: order-lattices.lattice 008.monotone-map
test: d ↦ gcd(d,4) from divisors of 12 to divisors of 4. not: the monotone bijection from the Boolean lattice on 2 atoms to a 4-chain.
from: op:finite_lattice_posets:FiniteLatticePosets.ParentMethods.is_lattice_morphism

### order-lattices.limit
kind: universal
statement: Limits have the set limit with componentwise operations; projections and unique mediators are lattice maps. Equalizer = sublattice of agreement; terminal object = one point; product over any set.
as-functor: right adjoint to constant diagrams; created by the functor to Sets.
why: none
origin: derived 008.limit order-lattices.forget-to-join-semilattices
compute: as 008.limit.
engines: none
formal: new limits in Lat
needs: 008.limit order-lattices.lattice
test: 2-chain² is the Boolean lattice on 2 atoms. not: the product of two chains with at least 2 elements is a chain.
from: ; survey 2.3

### order-lattices.sublattice
kind: constructor
statement: A subset closed under ∨ and ∧; Sub(L) ordered by inclusion with ∅ is an algebraic complete lattice; the sublattice generated by S is the set of values of lattice terms on S.
as-functor: subobjects of L in Lat; closure left adjoint to Sub(L) ⊆ 2^{U L}.
why: none
origin: native
compute: finite L: closure by iteration. A 3-element S may generate an infinite sublattice.
engines: Sage: FiniteLatticePoset.sublattice, is_sublattice, sublattices (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib Sublattice, latticeClosure (generated sublattice as a set), Sublattice.instCompleteLattice ; new for algebraicity and the description by terms
needs: order-lattices.lattice
test: generated by {4,6} in divisors of 12: {2,4,6,12}. not: {1,2,3,12} is a sublattice of divisors of 12.
from: m:orders:sublattice m:orders:is_sublattice m:orders:sublattices

### order-lattices.sublattices-lattice
kind: functor
statement: Sub(L): sublattices of L, including ∅, ordered by inclusion, with intersection as meet and generated sublattice as join.
as-functor: covariant by image and contravariant by preimage; f(−) ⊣ f⁻¹.
why: none
origin: native
compute: finite L: up to 2^|L| members.
engines: Sage: FiniteLatticePoset.sublattices_lattice (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib Sublattice.instCompleteLattice
needs: order-lattices.sublattice
test: Sub(2-chain) has 4 elements. not: Sub(2-chain) has 3 elements.
from: m:orders:sublattices_lattice

### order-lattices.embeds-lattice
kind: decision
statement: The set of injective lattice maps K → L, or of sublattices of L isomorphic to K. Containing the pentagon as sublattice is equivalent to non-modularity, whereas containing it as subposet is weaker.
as-functor: Emb(K,L) on lattices with injective lattice maps.
why: none
origin: native
compute: finite K, L: backtracking search.
engines: Sage: FiniteLatticePoset.isomorphic_sublattices_iterator (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new embeddings in Lat
needs: order-lattices.sublattice 008.embeds-in
test: the Boolean lattice on 2 atoms embeds in divisors of 12. not: the pentagon embeds as a sublattice in divisors of 12.
from: m:orders:isomorphic_sublattices_iterator

### order-lattices.congruence
kind: map
statement: A congruence of L is an equivalence relation compatible with ∨ and ∧; its classes are convex sublattices. The congruence generated by pairs is the least one containing them.
as-functor: generated congruence: 2^{L×L} → Con(L), left adjoint to the inclusion.
why: none
origin: native
compute: finite L: iterate on covering pairs. Finitely presented infinite L: semidecidable.
engines: Sage: FiniteLatticePoset.congruence (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib LatticeCon ; new for convexity of classes and the generated congruence
needs: order-lattices.lattice 001.quotient
test: collapsing one edge at the short side of the pentagon collapses edges on the long side. not: in the diamond M₃, some proper nontrivial congruence exists.
from: m:orders:congruence

### order-lattices.quotient
kind: universal
statement: L/θ with induced operations; a lattice map constant on θ-classes factors through exactly one lattice map L/θ → M. Every surjective lattice map is a quotient by its kernel.
as-functor: coequalizer of the kernel pair; Lat is exact (Barr).
why: none
origin: native
compute: finite L: choose class representatives.
engines: Sage: FiniteLatticePoset.quotient (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib LatticeCon.ker (only the kernel congruence of a lattice map) ; new for the quotient lattice and its universal property
needs: order-lattices.congruence
test: divisors of 12 modulo ker gcd(−,4) is a 3-chain. not: L/θ is always a sublattice of L by choice of class minima.
from: m:orders:quotient

### order-lattices.congruence-lattice
kind: functor
statement: Con(L) ordered by inclusion: a complete algebraic lattice that is always distributive (Funayama–Nakayama), with least element equality and greatest the full relation.
as-functor: Lat^op → complete lattices by preimage; on surjections also covariant by generated image.
why: none
origin: native
compute: finite L: finite distributive, given by its join-irreducibles, the congruences collapsing one covering pair.
engines: Sage: FiniteLatticePoset.congruences_lattice (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new Con(L) and its distributivity
needs: order-lattices.congruence
test: Con(M₃) has 2 elements. not: Con(3-chain) has 2 elements (it has 4).
from: m:orders:congruences_lattice

### order-lattices.free
kind: functor
statement: F(X): lattice terms on X modulo the lattice identities. Whitman: s ≤ t is decided by recursion, where for s = s₁∧s₂, t = t₁∨t₂ it holds iff some s_i ≤ t or s ≤ some t_j. F(X) is infinite for |X| ≥ 3. Lattice maps F(X) → L are functions X → U(L), uniquely.
as-functor: Sets → Lat, left adjoint to the forgetful functor.
why: none
origin: native
compute: word problem decidable in polynomial time for every X with decidable equality.
engines: none
formal: new free lattice and Whitman's algorithm
needs: order-lattices.lattice 001.map
test: F({x,y}) has 4 elements. not: (x∧y)∨(x∧z) = x∧(y∨z) in F({x,y,z}).
from: ; Whitman 1941; universal algebra

### order-lattices.colimit
kind: universal
statement: Coproducts are free products of lattices and coequalizers quotients by generated congruences; unique lattice mediators. Not preserved by the functors to posets or sets.
as-functor: left adjoint to constant diagrams (Lat is a variety).
why: none
origin: native
compute: presentations; the word problem for finitely presented lattices is decidable (Skolem) for one lattice, but colimits of infinite diagrams are only semidecidable.
engines: none
formal: new colimits in Lat
needs: order-lattices.free order-lattices.quotient
test: 1 ⊔ 1 = F({x,y}) has 4 elements. not: 1 ⊔ 1 has 2 elements in Lat.
from: ; survey 2.4

### order-lattices.ideals
kind: functor
statement: Ideals: nonempty lower sets closed under ∨ (the directed ideals of 008.directed-ideals). Idl(L) is a lattice under inclusion in which I ∨ J = ↓{i∨j}, and L → Idl(L), x ↦ ↓x, is a lattice embedding. Filters are ideals of L^op. If L has a least element, Idl(L) is complete and algebraic.
as-functor: Idl : Lat → Lat; unit is a natural embedding.
why: none
origin: derived 008.directed-ideals 008.directed-ideals
compute: finite L: every ideal is principal. Infinite: generated ideals have decidable membership.
engines: none
formal: mathlib Order.Ideal, Order.Ideal.instLattice, Order.Ideal.mem_sup, Order.Ideal.instCompleteLattice (with bottom), Order.Ideal.principal, Order.PFilter ; new for algebraicity and for the embedding x ↦ ↓x as a lattice map
needs: 008.directed-ideals order-lattices.lattice
test: {1,2,4} is an ideal of divisors of 12. not: {1,2,3} is an ideal of divisors of 12.
from: ; Mathlib Order/Ideal.lean

### order-lattices.is-prime-ideal
kind: decision
statement: Whether a proper ideal I satisfies x ∧ y ∈ I ⇒ x ∈ I or y ∈ I; equivalently L ∖ I is a filter; equivalently I = f⁻¹(0) for a surjective lattice map L → {0<1}. The prime filters are the complements.
as-functor: subset of Idl(L), pulled back along lattice maps when the preimage is nonempty and proper.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: none
formal: mathlib Order.Ideal.IsPrime (complement is a filter), Order.Ideal.IsPrime.mem_or_mem, Order.Ideal.IsPrime.of_mem_or_mem, Order.PFilter.IsPrime ; new for the maps to {0<1}
needs: order-lattices.ideals
test: {1,2,4} in divisors of 12. not: {1} in divisors of 12 (3 ∧ 4 = 1).
from: ; Mathlib Order/PrimeIdeal.lean

### order-lattices.join-irreducible
kind: decision
statement: Whether x is not a least element and x = a ∨ b implies x = a or x = b. In a finite lattice: x has exactly one lower cover. Meet-irreducible is the same in L^op; doubly irreducible is both. Join-prime: x ≤ a ∨ b implies x ≤ a or x ≤ b, for x not least; join-prime implies join-irreducible.
as-functor: subsets of U(L), functorial for isomorphisms.
why: none for the definition; the criterion by lower covers needs finiteness, since x in a dense chain has no lower cover.
origin: native
compute: finite L: count lower covers.
engines: Sage: FiniteLatticePosets.ParentMethods.join_irreducibles, meet_irreducibles (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_lattice_posets.html) ; Sage: FiniteLatticePoset.double_irreducibles, join_primes, meet_primes (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) ; Macaulay2: Posets::joinIrreducibles, meetIrreducibles (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib SupIrred, SupPrime, InfIrred, InfPrime, SupPrime.supIrred ; new for the criterion by lower covers
needs: order-lattices.lattice 008.covers
test: 4 is join-irreducible in divisors of 12. not: an atom of M₃ is join-prime.
from: op:finite_lattice_posets:FiniteLatticePosets.ParentMethods.join_irreducibles op:finite_lattice_posets:FiniteLatticePosets.ParentMethods.meet_irreducibles m:orders:double_irreducibles m:orders:join_primes m:orders:meet_primes

### order-lattices.is-modular-element
kind: decision
statement: x is left modular if for all y ≤ z: y ∨ (x ∧ z) = (y ∨ x) ∧ z; right modular if for all y and all z ≥ x: (x ∨ y) ∧ z = x ∨ (y ∧ z); modular if both. L is modular iff every element is right modular.
as-functor: subsets of U(L), functorial for isomorphisms.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_modular_element (right modularity only), is_left_modular_element (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: lean-categories CasCatalogue.ClassifierIdentity.IsLeftModular (left modular elements) ; new for right modular elements and the criterion for L
needs: order-lattices.lattice
test: 0̂ and 1̂ are modular. not: every element of the pentagon is left modular.
from: m:orders:is_modular_element m:orders:is_left_modular_element

### order-lattices.neutral-elements
kind: map
statement: x is neutral if for all y, z the sublattice generated by {x,y,z} is distributive; equivalently (x∧y)∨(y∧z)∨(z∧x) = (x∨y)∧(y∨z)∧(z∨x). Neutral elements form a distributive sublattice Neu(L).
as-functor: Core(Lat) → distributive lattices.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.neutral_elements (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new neutral elements of a lattice
needs: order-lattices.lattice
test: every element of divisors of 12 is neutral. not: an atom of M₃ is neutral.
from: m:orders:neutral_elements

### order-lattices.is-simple
kind: decision
statement: L is simple if |L| ≥ 2 and Con(L) has two elements; subdirectly irreducible if |L| ≥ 2 and Con(L) has a least nonzero congruence; every simple lattice is.
as-functor: isomorphism-invariant truth value: functor Core(Lat) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: finite L from order-lattices.congruence-lattice.
engines: Sage: FiniteLatticePoset.is_simple, is_subdirectly_reducible (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new simplicity of a lattice
needs: order-lattices.congruence-lattice
test: M₃ is simple. not: the 3-chain is subdirectly irreducible.
from: m:orders:is_simple m:orders:is_subdirectly_reducible

### order-lattices.congruence-shape
kind: decision
statement: Regular: a congruence is determined by any one of its classes. Uniform: in every congruence all classes have the same size. Isoform: all classes of a congruence are isomorphic lattices. Isoform ⇒ uniform ⇒ regular for finite L.
as-functor: isomorphism-invariant truth value: functor Core(Lat) → Ω (Ω discrete); not functorial for other morphisms
why: the implications are the Grätzer–Schmidt theorems for finite lattices; nothing is claimed for infinite ones.
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_regular, is_uniform, is_isoform (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new conditions on LatticeCon classes
needs: order-lattices.congruence-lattice
test: Boolean lattices are isoform. not: the 3-chain is uniform.
from: m:orders:is_regular m:orders:is_uniform m:orders:is_isoform

### order-lattices.subdirect-decomposition
kind: map
statement: A family of surjections L → L_i with L_i subdirectly irreducible and L → ∏L_i injective, from congruences θ_i that are completely meet-irreducible with ∩θ_i = equality (Birkhoff). Minimal families are unique for finite L because Con(L) is distributive.
as-functor: Core(Lat) → multisets of surjections; not natural in L.
why: choice: Zorn gives completely meet-irreducible congruences for infinite L; existence holds for every L; finiteness only for uniqueness of the minimal family.
origin: native
compute: finite L.
engines: Sage: FiniteLatticePoset.subdirect_decomposition (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new subdirect representation
needs: order-lattices.quotient order-lattices.limit order-lattices.is-simple
test: the 3-chain embeds in 2-chain². not: M₃ has a nontrivial subdirect decomposition.
from: m:orders:subdirect_decomposition

### order-lattices.is-self-dual
kind: decision
statement: Whether L ≅ L^op, by an antiautomorphism. It need not have order two. Defined for any poset; for lattices any order antiisomorphism exchanges ∨ and ∧.
as-functor: isomorphism-invariant truth value: functor Core(PartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: derived 008.dual 008.isomorphism
compute: finite: isomorphism test.
engines: Sage: FinitePosets.ParentMethods.is_self_dual (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_posets.html)
formal: new Nonempty (P ≃o Pᵒᵈ)
needs: 008.dual 008.isomorphism
test: divisors of n for every n ≥ 1. not: the 3-element poset with two maximal elements.
from: op:finite_posets:FinitePosets.ParentMethods.is_self_dual
