# join-semilattices: Join-semilattices
objects: a poset P in which every two elements x, y have a supremum x ∨ y. No least element is required, and the empty poset is allowed. Meet-semilattices are the duals: P with P^op here.
morphisms: maps f with f(x ∨ y) = f(x) ∨ f(y); they are monotone. Monotone maps between the same posets need not qualify.
kind: both-none
paired-with: none
equality: as in 008-partial-orders; x ∨ y is unique, so the operation is a property of the order.
forgets-to: join-semilattices.forget-to-partial-orders join-semilattices.forget-to-commutative-semigroups
parallel-routes: (join-semilattices.forget-to-partial-orders then 008.forget-to-sets) and (join-semilattices.forget-to-commutative-semigroups then its forgetful functor to sets): cell join-semilattices.carrier-comparison

### join-semilattices.semilattice
kind: constructor
statement: From a poset P with a supremum for each pair, or from a set X with an associative, commutative, idempotent operation ∨; the constructor refuses when a pair has no supremum or a law fails.
as-functor: object of JoinSemilat over PartOrd or over Sets.
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: JoinSemilattice, FiniteJoinSemilattice, MeetSemilattice, FiniteMeetSemilattice (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib SemilatticeSup, SemilatticeSup.mk' (from the operation), SupHom (morphisms) ; SemilatSupCat is the category with a least element ; new for the category without bottom
needs: 008.is-semilattice-or-lattice
test: finite nonempty subsets of ℕ under union. not: {2,3,12,18} under divisibility.
from: m:orders:JoinSemilattice m:orders:FiniteJoinSemilattice m:orders:MeetSemilattice m:orders:FiniteMeetSemilattice

### join-semilattices.join
kind: map
statement: ∨ : U(P)² → U(P), x ∨ y = sup{x,y}; the join of a nonempty finite family is its iterate and does not depend on order or bracketing. Meets in a meet-semilattice are joins of P^op.
as-functor: natural transformation U² ⇒ U on JoinSemilat.
why: finite families: definition; infinite joins need not exist.
origin: native
compute: whenever suprema are computable from the presentation; finite: lookup.
engines: Sage: LatticePosets methods join, meet (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lattice_posets.html) ; Sage: FiniteLatticePoset.join_matrix, meet_matrix (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) ; Macaulay2: Posets::posetJoin, posetMeet, joinExists, meetExists (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib SemilatticeSup
needs: join-semilattices.semilattice 008.supremum
test: lcm(4,6) = 12 in divisibility on ℕ_{>0}. not: 4 ∨ 6 = 24 there.
from: op:lattice_posets:LatticePosets.ParentMethods.join op:lattice_posets:LatticePosets.ParentMethods.meet m:orders:join m:orders:meet m:orders:join_matrix m:orders:meet_matrix

### join-semilattices.forget-to-partial-orders
kind: functor
statement: P ↦ the order x ≤ y ⇔ x ∨ y = y, f ↦ f. Faithful, not full; right adjoint to join-semilattices.free.
as-functor: JoinSemilat → PartOrd; creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: new the forgetful functor of SemilatticeSup without a bottom
needs: join-semilattices.join 008.poset
test: f : 2-antichain with top → {0<1}, both minimal elements to 0 and top to 1, is monotone. not: that f preserves joins.
from: ; Mathlib Order/Category/Semilat.lean

### join-semilattices.forget-to-commutative-semigroups
kind: functor
statement: P ↦ (U(P), ∨). Fully faithful onto commutative semigroups in which x·x = x; there the order is recovered by x ≤ y ⇔ x·y = y. With a least element: idempotent commutative monoids. Reading the same semigroup as a meet operation gives the dual order.
as-functor: isomorphism of categories JoinSemilat ≅ {idempotent commutative semigroups}.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib SemilatticeSup.mk' (semilattice from an idempotent commutative semigroup operation) ; new for the functor and the monoid case
needs: join-semilattices.join
test: ({0,1}, max) is idempotent. not: (ℕ,+) comes from a semilattice.
from: ; mathematics

### join-semilattices.carrier-comparison
kind: cell
statement: Both forgetful routes from JoinSemilat to Sets return U(P) and the same map; the comparison is the identity.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: new identity 2-cell
needs: join-semilattices.forget-to-partial-orders join-semilattices.forget-to-commutative-semigroups
test: component at a 2-chain is the identity. not: the component exchanges the two elements of the 2-chain.
from: ; owner of the diamond through orders and semigroups

### join-semilattices.dual-equivalence
kind: functor
statement: (−)^op identifies join-semilattices with join-preserving maps and meet-semilattices with meet-preserving maps. Meet-semilattice operations are defined by this transport and are not separate leaf work.
as-functor: isomorphism JoinSemilat ≅ MeetSemilat over 008.dual.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib SemilatSupCatEquivSemilatInfCat (semilattices with a least, respectively greatest, element) ; new without these elements
needs: 008.dual join-semilattices.join
test: in (ℕ_{>0},∣) the meet is gcd. not: x ∧ y = x ∨ y for all x, y in a 2-chain.
from: ; Mathlib Order/Category/Semilat.lean

### join-semilattices.free
kind: functor
statement: For a poset P, the finite nonempty antichains of P, equivalently finitely generated nonempty lower sets, with union. Join-preserving maps out are monotone maps from P, uniquely. For a set X with discrete order: finite nonempty subsets of X with ∪.
as-functor: PartOrd → JoinSemilat, left adjoint to join-semilattices.forget-to-partial-orders.
why: "finite" is truth: only finite joins exist in a semilattice.
origin: native
compute: any P with decidable ≤.
engines: none
formal: mathlib Finset.sup', Finset.apply_sup'_eq_sup'_comp (join-preserving maps commute with finite nonempty joins) ; new for the universal property and for posets
needs: join-semilattices.forget-to-partial-orders 008.generated-lower-set
test: free on 2 discrete elements has 3 elements. not: free on 2 discrete elements has 4 elements.
from: ; universal algebra

### join-semilattices.limit
kind: universal
statement: Limits are created by the forgetful functor to sets: products with componentwise joins, equalizers as subsemilattices {x : f(x)=g(x)}, with unique join-preserving mediators.
as-functor: right adjoint to constant diagrams; join-semilattices.forget-to-partial-orders preserves them.
why: none
origin: derived 008.limit join-semilattices.forget-to-partial-orders
compute: as 008.limit.
engines: none
formal: new limits of semilattices
needs: 008.limit join-semilattices.join
test: in the square of the 2-chain, (0,1) ∨ (1,0) = (1,1). not: the equalizer of two join-preserving maps can fail to be closed under ∨.
from: ; survey 2.3

### join-semilattices.subsemilattice
kind: constructor
statement: A subset closed under ∨, with inclusion; the closure of any S ⊆ P is the set of joins of finite nonempty subsets of S. Dually for ∧.
as-functor: subobjects in JoinSemilat; closure is left adjoint to the inclusion into 2^{U P}.
why: finite subsets: definition of the closure under a binary operation; S and P are any size.
origin: native
compute: finite S gives a finite closure.
engines: Sage: FiniteLatticePoset.subjoinsemilattice, submeetsemilattice (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib SupClosed, supClosure (joins of finite nonempty subsets)
needs: join-semilattices.join
test: closure of {2,3} in divisors of 12 under lcm is {2,3,6}. not: {2,3} is closed under lcm.
from: m:orders:subjoinsemilattice m:orders:submeetsemilattice

### join-semilattices.quotient
kind: universal
statement: For a congruence θ (equivalence relation with x θ x′ ⇒ x∨y θ x′∨y), the semilattice P/θ; join-preserving maps constant on classes factor uniquely. Every surjective join-preserving map is of this kind.
as-functor: coequalizers of kernel pairs in JoinSemilat; exact category.
why: none
origin: native
compute: finite P: closure of a relation to a congruence by iteration.
engines: none
formal: new congruences of SemilatticeSup
needs: join-semilattices.join 001.quotient
test: collapsing an upper set {x ≥ a} to a point is a congruence. not: on the subsets of {0,1} under ∪, the partition {∅}, {{0},{1}}, {{0,1}} is a congruence.
from: ; universal algebra

### join-semilattices.colimit
kind: universal
statement: Coproduct of P and Q: the set P ⊔ Q ⊔ (P×Q) with (p,q) the join of p and q; general colimits are quotients of coproducts. Join-preserving mediators are unique. The forgetful functor to sets does not preserve them.
as-functor: left adjoint to constant diagrams.
why: none
origin: native
compute: finite presentations: finite and computable, because finitely generated semilattices are finite.
engines: none
formal: new coproduct of semilattices without bottom
needs: join-semilattices.quotient join-semilattices.free
test: 1 ⊔ 1 in JoinSemilat has 3 elements. not: it has 2 elements.
from: ; universal algebra
