# geometric-lattices: Geometric lattices
objects: a lattice of finite length with least element 0 that is atomistic (every element is a join of atoms) and upper semimodular. Finitely many atoms are not required: subspaces of a finite-dimensional space over an infinite field qualify.
morphisms: isomorphisms, and strong maps: maps preserving all joins and sending atoms to atoms or 0. A map preserving ∧ as well is much rarer and is not required.
kind: both-none
paired-with: none
equality: as in order-lattices.
forgets-to: geometric-lattices.forget-to-semimodular-lattices geometric-lattices.to-matroids
parallel-routes: none

### geometric-lattices.is-geometric
kind: decision
statement: Whether a finite-length lattice with 0 is atomistic and satisfies a∧b ⋖ a ⇒ b ⋖ a∨b. This is the constructor of the category.
as-functor: isomorphism-invariant truth value: functor Core(Lat) → Ω (Ω discrete); not functorial for other morphisms
why: finite length is part of the definition: the matroid rank must be finite.
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_geometric (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) ; Macaulay2: Posets::isGeometric (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new ; mathlib IsAtomistic, IsUpperModularLattice (the two conditions separately)
needs: modular-lattices.is-semimodular bounded-posets.atoms
test: partitions of an n-set by refinement. not: the 3-chain (its top is not a join of atoms).
from: m:orders:is_geometric

### geometric-lattices.forget-to-semimodular-lattices
kind: functor
statement: inclusion as lattices with joins; strong maps are join-preserving, so the target category is join-semilattices with 0.
as-functor: faithful functor to join-semilattices.
why: none
origin: native
compute: immediate.
engines: none
formal: new forgetful functor on strong maps
needs: geometric-lattices.is-geometric join-semilattices.semilattice
test: restriction of an atom set. not: every strong map preserves ∧.
from: ; matroid theory

### geometric-lattices.to-matroids
kind: comparison
statement: L ↦ the simple matroid on At(L) with rank function r(S) = ρ(⋁S); inverse M ↦ lattice of flats of M ordered by inclusion. For any matroid M of finite rank the lattice of flats is that of its simplification.
as-functor: equivalence between geometric lattices with strong maps and simple matroids of finite rank with strong maps.
why: finite rank: truth, flats of an infinite-rank matroid need not form a lattice with maximal chains of one finite length.
origin: native
compute: finite: flats by closure of independent sets.
engines: Oscar: lattice_of_flats (https://docs.oscar-system.org/stable/Combinatorics/posets/) ; Sage: Matroid.lattice_of_flats (https://doc.sagemath.org/html/en/reference/matroids/sage/matroids/matroid.html)
formal: new lattice of flats ; mathlib Matroid.IsFlat, Matroid.IsFlat.iInter (flats and their intersections)
needs: geometric-lattices.is-geometric graded-posets.rank-function
test: Boolean lattice 2^n ↔ the matroid with every subset independent. not: matroids with a loop correspond to a distinct geometric lattice from the one without it.
from: ; survey 2.6

### geometric-lattices.relatively-complemented
kind: theorem
statement: Every interval of a geometric lattice is geometric, and every geometric lattice is relatively complemented; its rank function satisfies ρ(x)+ρ(y) ≥ ρ(x∧y)+ρ(x∨y).
as-functor: intervals: functor on pairs x ≤ y.
why: none
origin: native
compute: none needed.
engines: none
formal: new ; mathlib complementedLattice_of_isAtomistic (complete, modular, compactly generated case)
needs: geometric-lattices.is-geometric bounded-lattices.is-relatively-complemented modular-lattices.length-valuation
test: {1|2|3} ≤ {12|3} ≤ {123}: complements {13|2} and {1|23}. not: complements in a geometric lattice are unique.
from: ; Birkhoff, Crapo–Rota

### geometric-lattices.sign-of-moebius
kind: theorem
statement: In a finite geometric lattice (−1)^{ρ(y)−ρ(x)} μ(x,y) > 0 for x ≤ y (Rota); hence the coefficients of the characteristic polynomial alternate in sign and none in degrees 0,…,rank vanishes.
as-functor: statement on Core.
why: finiteness: truth, μ needs finite intervals.
origin: native
compute: from locally-finite-posets.moebius.
engines: none
formal: new Rota's sign theorem
needs: geometric-lattices.is-geometric locally-finite-posets.moebius graded-posets.characteristic-polynomial
test: partitions of a 4-set: q³−6q²+11q−6. not: the sign rule holds for divisors of 12, where μ(1,12) = 0.
from: ; Rota 1964

### geometric-lattices.building-set-ring
kind: constructor
statement: For a finite geometric (or any finite atomistic) lattice L, a building set G and a ring R: the ring R[h_g : g ∈ G] modulo h_a for atoms a ∈ G and ∏_{a∈A}(h_g − h_a) for antichains A ⊆ G with |A| ≥ 2 and join g ∈ G (Feichtner–Yuzvinsky). For the maximal building set it is the Chow ring of the matroid.
as-functor: functor on Core of pairs (L,G); the algebra itself belongs to commutative algebras.
why: finitely many generators; Chow ring of a finite matroid.
origin: native
compute: presented commutative algebra; Gröbner basis known.
engines: Sage: FiniteLatticePoset.feichtner_yuzvinsky_ring (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new Feichtner–Yuzvinsky ring
needs: geometric-lattices.is-geometric 035.free-commutative-algebra 022.quotient
test: for L of rank 1 it is R. not: h_a ≠ 0 for an atom a in this presentation.
from: m:orders:feichtner_yuzvinsky_ring

### geometric-lattices.moebius-algebra
kind: constructor
statement: For a finite join-semilattice L with 0 and a ring R, the monoid algebra R[L,∨], which is isomorphic to R^L by e_x ↦ Σ_{y ≥ x} δ_y; the idempotents are δ_x = Σ_{y≥x} μ(x,y) e_y. For graded L the quantum version over R[q^{±1}] has e_x e_y = Σ_{z ≥ a ≥ x∨y} μ(a,z) q^{crk a} e_z, crk the corank, and is the usual one at q = 1.
as-functor: L ↦ R[L]: join-semilattices with 0 → commutative R-algebras.
why: finiteness is needed for the idempotents δ_x: truth, the sums are infinite otherwise. The algebra R[L] itself exists for all L.
origin: native
compute: finite L.
engines: Sage: FiniteLatticePoset.moebius_algebra, quantum_moebius_algebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: mathlib MonoidAlgebra (the splitting by Möbius inversion is new)
needs: join-semilattices.forget-to-commutative-semigroups locally-finite-posets.moebius-inversion algebras-with-basis.incidence-algebra
test: for the 2-chain it is R×R. not: it is R[x]/(x²) for the 2-chain.
from: m:orders:moebius_algebra m:orders:quantum_moebius_algebra

### geometric-lattices.is-supersolvable
kind: decision
statement: Whether a finite graded lattice has a maximal chain of left modular elements; equivalently a maximal chain that generates a distributive sublattice together with any other chain (Stanley's M-chain). In a geometric lattice left modular and modular elements coincide, and the characteristic polynomial then factors as ∏(q − a_i) with a_i ∈ ℕ.
as-functor: isomorphism-invariant truth value: functor Core(Lat) → Ω (Ω discrete); not functorial for other morphisms
why: finite: a finite maximal chain is needed; graded: the pentagon has the left modular maximal chain 0̂ < a < b < 1̂ but no M-chain.
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_supersolvable (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new supersolvable lattices
needs: order-lattices.is-modular-element 008.maximal-chains
test: partitions of a 4-set: roots 1, 2, 3. not: the pentagon.
from: m:orders:is_supersolvable
