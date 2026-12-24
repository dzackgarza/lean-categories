# semidistributive-lattices: Semidistributive lattices
objects: a lattice L with (SD∨) x∨y = x∨z ⇒ x∨y = x∨(y∧z) and (SD∧) x∧y = x∧z ⇒ x∧y = x∧(y∨z). Free lattices are examples, so finiteness is not required.
morphisms: lattice maps; full subcategory of order-lattices.
kind: both-none
paired-with: none
equality: as in order-lattices.
forgets-to: semidistributive-lattices.forget-to-lattices
parallel-routes: none

### semidistributive-lattices.is-semidistributive
kind: decision
statement: Whether L satisfies both (SD∨) and (SD∧); each one separately is join- or meet-semidistributivity, and L is meet-semidistributive iff L^op is join-semidistributive. Distributive implies both.
as-functor: isomorphism-invariant truth value: functor Core(Lat) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_semidistributive, is_join_semidistributive, is_meet_semidistributive (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: lean-categories CasCatalogue.ClassifierIdentity.IsSemidistributive, CasCatalogue.ClassifierIdentity.IsJoinSemidistributive, CasCatalogue.ClassifierIdentity.IsMeetSemidistributive ; new for the duality and the distributive case
needs: order-lattices.lattice order-lattices.dual
test: the pentagon. not: M₃.
from: m:orders:is_semidistributive m:orders:is_join_semidistributive m:orders:is_meet_semidistributive cat:lattice_posets:LatticePosets.Semidistributive op:lattice_posets:LatticePosets.SubcategoryMethods.Semidistributive op:lattice_posets:LatticePosets.Semidistributive.ParentMethods.is_semidistributive

### semidistributive-lattices.forget-to-lattices
kind: functor
statement: full inclusion SDLat ⊂ Lat; closed under sublattices and products, not under quotients.
as-functor: fully faithful; creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: lean-categories CasCatalogue.ClassifierIdentity.semidistributive (full subcategory of finite bounded lattices) ; new for all lattices and for the closure properties
needs: semidistributive-lattices.is-semidistributive
test: sublattices of free lattices are in the image. not: every quotient of a semidistributive lattice is semidistributive.
from: ; Freese, Ježek, Nation

### semidistributive-lattices.canonical-join-representation
kind: map
statement: For e ∈ L, the canonical joinands: the antichain S with ⋁S = e such that every finite S′ with ⋁S′ = e refines S from above (each s ∈ S is ≤ some s′ ∈ S′). It is unique if it exists; its members are join-irreducible. In a finite lattice it exists for all e iff (SD∨). Canonical meetands: the same in L^op.
as-functor: Core(finite SD∨ lattices): U(L) → antichains of join-irreducibles, injective.
why: finiteness is for existence: truth, infinite semidistributive lattices can lack it. Uniqueness needs none.
origin: native
compute: finite L: from lower covers of e: joinands correspond to lower covers of e.
engines: Sage: FiniteLatticePoset.canonical_joinands, canonical_meetands (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new canonical join representations
needs: semidistributive-lattices.is-semidistributive order-lattices.join-irreducible
test: top of the pentagon 0<a<1, 0<b<c<1: {a, b}. not: the top of M₃ has canonical joinands.
from: m:orders:canonical_joinands m:orders:canonical_meetands

### semidistributive-lattices.kappa
kind: map
statement: For finite semidistributive L and join-irreducible j with lower cover j_*: κ(j) = max{x : x ≥ j_*, x ≱ j}. κ is a bijection from join-irreducibles to meet-irreducibles, with inverse m ↦ κ*(m) = min{x : x ≤ m^*, x ≰ m}, m^* the upper cover of m.
as-functor: isomorphism of functors J ≅ M on Core(finite semidistributive lattices).
why: finiteness: truth, j_* and the maximum must exist.
origin: native
compute: finite L.
engines: Sage: LatticePosets methods kappa, kappa_dual (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lattice_posets.html)
formal: new the bijection κ
needs: semidistributive-lattices.is-semidistributive order-lattices.join-irreducible
test: in 2^n, κ({i}) = complement of {i}. not: the maximum exists for each atom of M₃.
from: op:lattice_posets:LatticePosets.Semidistributive.ParentMethods.kappa op:lattice_posets:LatticePosets.Semidistributive.ParentMethods.kappa_dual

### semidistributive-lattices.semidistributive-rowmotion
kind: map
statement: For finite semidistributive L: row(a) = ⋁{κ*(m) : m a canonical meetand of a}, the element whose canonical joinands correspond under κ to the canonical meetands of a. A bijection U(L) → U(L); on distributive L(P) it agrees with finite-posets.rowmotion or its inverse, according to convention.
as-functor: automorphism of the set-valued functor U on Core(finite semidistributive lattices).
why: finiteness: truth, inherited from semidistributive-lattices.kappa.
origin: native
compute: finite L.
engines: Sage: LatticePosets methods rowmotion_semidistributive (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lattice_posets.html)
formal: new rowmotion on semidistributive lattices
needs: semidistributive-lattices.kappa semidistributive-lattices.canonical-join-representation
test: on the 2-chain it swaps 0 and 1. not: row is monotone on the 2-chain.
from: op:lattice_posets:LatticePosets.Semidistributive.ParentMethods.rowmotion_semidistributive

### semidistributive-lattices.spine
kind: map
statement: For finite L, the subposet on the union of all chains of maximal length. For extremal semidistributive (trim) L it is a distributive sublattice; Sage defines it on semidistributive lattices.
as-functor: Core(finite lattices) → posets.
why: finiteness: a longest chain must exist.
origin: native
compute: finite L: longest paths.
engines: Sage: LatticePosets methods spine (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lattice_posets.html)
formal: new spine of a lattice
needs: 008.height-of-element semidistributive-lattices.is-semidistributive
test: spine of the pentagon is its 4-chain. not: spine of the pentagon has 5 elements.
from: op:lattice_posets:LatticePosets.Semidistributive.ParentMethods.spine
