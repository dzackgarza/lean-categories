# modular-lattices: Modular lattices
objects: a lattice L with x ≤ z ⇒ x ∨ (y ∧ z) = (x ∨ y) ∧ z for all y. No bounds or finite length required.
morphisms: lattice maps; full subcategory of order-lattices.
kind: both-none
paired-with: none
equality: as in order-lattices.
forgets-to: modular-lattices.forget-to-lattices
parallel-routes: none

### modular-lattices.is-modular
kind: decision
statement: Whether L is modular; equivalently L has no sublattice isomorphic to the pentagon N₅; equivalently for all a, b the maps of modular-lattices.diamond-isomorphism are inverse. This is the constructor of the category.
as-functor: isomorphism-invariant truth value: functor Core(Lat) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_modular (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) ; Macaulay2: Posets::isModular (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib IsModularLattice ; new for the pentagon criterion and the criterion by inverse maps between intervals
needs: order-lattices.lattice
test: subspaces of a vector space of any dimension. not: all subgroups of the dihedral group of order 8.
from: m:orders:is_modular

### modular-lattices.forget-to-lattices
kind: functor
statement: ModLat ⊂ Lat, full and reflective (subvariety), closed under sublattices, products, quotients and duals.
as-functor: fully faithful right adjoint; creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib IsModularLattice
needs: modular-lattices.is-modular
test: duals of modular lattices are modular. not: N₅ is in the image.
from: ; universal algebra

### modular-lattices.diamond-isomorphism
kind: theorem
statement: For a, b in a modular lattice, x ↦ x ∨ b is a lattice isomorphism [a∧b, a] → [b, a∨b] with inverse y ↦ y ∧ a.
as-functor: natural in lattice maps applied to (a,b).
why: none
origin: native
compute: evaluate.
engines: none
formal: mathlib infIccOrderIsoIccSup
needs: modular-lattices.is-modular 008.interval
test: for subgroups of ℤ: [⟨12⟩,⟨4⟩] ≅ [⟨6⟩,⟨2⟩]. not: it holds for every pair in N₅.
from: ; Mathlib Order/ModularLattice.lean

### modular-lattices.jordan-holder
kind: theorem
statement: In a modular lattice, any two finite maximal chains from a to b have the same length and, after a permutation, projective (perspective by modular-lattices.diamond-isomorphism steps) covering pairs. The length of [a,b] is then well defined.
as-functor: length : intervals → ℕ, additive on composable intervals.
why: finiteness of the chains: truth of the comparison; [a,b] may have none.
origin: native
compute: finite length intervals with computable covers.
engines: none
formal: mathlib CompositionSeries.jordan_holder with JordanHolderLattice.instOfIsWeakLowerModularLattice (instance for weakly lower modular, hence modular lattices), CompositionSeries.Equivalent.length_eq
needs: modular-lattices.diamond-isomorphism 008.maximal-chains
test: [⟨12⟩,ℤ] has length 3. not: all maximal chains of N₅ have equal length.
from: ; Mathlib Order/JordanHolder.lean

### modular-lattices.is-semimodular
kind: decision
statement: Upper semimodular: a ∧ b ⋖ a ⇒ b ⋖ a ∨ b. Lower semimodular: the dual. Modular implies both, for every lattice; in finite length, both together imply modular.
as-functor: isomorphism-invariant truth value: functor Core(Lat) → Ω (Ω discrete); not functorial for other morphisms
why: finite length in the converse: truth, a lattice without covers satisfies both conditions vacuously.
origin: native
compute: for finite posets by exhaustive check; for infinite posets no algorithm from a decidable relation alone, so a proof must be supplied
engines: Sage: FiniteLatticePoset.is_upper_semimodular, is_lower_semimodular (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) ; Macaulay2: Posets::isUpperSemimodular, isLowerSemimodular (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib IsUpperModularLattice, IsLowerModularLattice, IsModularLattice.to_isUpperModularLattice, IsModularLattice.to_isLowerModularLattice ; new for the converse in finite length
needs: modular-lattices.is-modular 008.covers
test: partitions of a 4-set are upper semimodular. not: partitions of a 4-set are lower semimodular.
from: m:orders:is_upper_semimodular m:orders:is_lower_semimodular

### modular-lattices.length-valuation
kind: theorem
statement: In a modular lattice of finite length with rank ρ: ρ(x) + ρ(y) = ρ(x∧y) + ρ(x∨y). Upper semimodular lattices of finite length satisfy ≥, and this inequality with a rank function characterizes them.
as-functor: valuation L → ℤ.
why: finite length: truth, ρ must be finite.
origin: native
compute: finite length.
engines: none
formal: new rank valuation of a modular lattice
needs: modular-lattices.jordan-holder modular-lattices.is-semimodular graded-posets.rank-function
test: dim(U+W) + dim(U∩W) = dim U + dim W. not: equality holds for partitions {12|34}, {13|24} of a 4-set.
from: ; Birkhoff

### modular-lattices.submodule-lattice
kind: functor
statement: For a ring R and R-module M, Sub(M) ordered by inclusion with N + N′ and N ∩ N′ is a complete modular lattice, for M of any size.
as-functor: Mod_R → complete modular lattices with join-preserving maps by image; contravariant by preimage.
why: none
origin: native
compute: as 028.submodule: effective for finitely presented modules over rings with solvable linear algebra.
engines: none
formal: mathlib Submodule.completeLattice, IsModularLattice (the instance for Submodule in Mathlib/LinearAlgebra/Span/Basic.lean)
needs: 028.submodule modular-lattices.is-modular complete-lattices.is-complete
test: Sub(ℤ) ≅ (ℕ,∣)^op. not: Sub(k²) is distributive for a field k.
from: ; Mathlib LinearAlgebra/Span; mathematics

### modular-lattices.free-modular
kind: functor
statement: FM(X) = F(X)/θ, F(X) the free lattice and θ the congruence generated by the pairs (x ∨ (y ∧ (x ∨ z)), (x ∨ y) ∧ (x ∨ z)), x,y,z ∈ F(X). Lattice maps from FM(X) to a modular L are functions X → U(L), uniquely. For every lattice L the same quotient is the modular reflection.
as-functor: Sets → ModLat, left adjoint to the forgetful functor; composite of order-lattices.free with the reflection Lat → ModLat.
why: none
origin: native
compute: |X| ≤ 3: finite, 1, 4, 28 elements for |X| = 1, 2, 3. |X| ≥ 4: infinite, equality of terms is undecidable (Freese for 5, Herrmann for 4 generators) and only semi-decidable.
engines: none
formal: new quotient of the free lattice by a generated congruence
needs: order-lattices.free order-lattices.congruence order-lattices.quotient modular-lattices.is-modular
test: FM(3 elements) has 28 elements. not: FM(3 elements) is distributive (the free distributive lattice on 3 elements has 18).
from: ; Dedekind 1900; Freese 1980; Herrmann 1983
