# set-partition-algebras: Sub-bialgebras and Hopf algebras on set partitions
objects: NCSym over a commutative ring R: symmetric functions in non-commuting variables, i.e. bounded-degree series in R<<x_1,x_2,…>> invariant under finite permutations of variables, with bases indexed by set partitions of [n]; graded dual NCSym*. Chosen data: none beyond R; bases are chosen data.
morphisms: Graded Hopf algebra homomorphisms.
kind: existence
paired-with: the same with one of its bases
equality: Coordinates in the monomial basis.
forgets-to: set-partition-algebras.forget-to-hopf-algebras
parallel-routes: none

### set-partition-algebras.forget-to-hopf-algebras
kind: functor
statement: Graded connected cocommutative, non-commutative Hopf algebra; the rank in degree n is the Bell number B(n), and the algebra is free on atomic set partitions.
as-functor: Functor in R (base change).
why: none
origin: native
compute: none
engines: Sage: sage.combinat.ncsym.ncsym SymmetricFunctionsNonCommutingVariables (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsym/ncsym.html)
formal: new from Nat.bell (ranks)
needs: 075.free-algebra set-partitions.set-partition
test: degree 3 has rank 5; not: it is commutative.
from: cap:combinatorics.enumeration-and-structures

### set-partition-algebras.bases
kind: constructor
statement: over every R: m_π (monomial), p_π = Σ_{σ≥π}m_σ, x_π, coarse power sums; over R in which 1,…,n−1 are units in degree n: e_π = Σ_{σ≤π}μ(0̂,σ)p_σ and h_π = Σ_{σ≤π}|μ(0̂,σ)|p_σ; for q ∈ R^×: deformed coarse power sums and the supercharacter basis χ (q a prime power: unitriangular groups over F_q); changes of basis by the partition lattice or non-nesting refinement.
as-functor: Isomorphisms with the free module on set partitions, natural in R where the basis is defined.
why: (b−1)! units for e and h: in degree 3 the coefficient of p_{123} in e_{123} is 2, so over ℤ the e_π span a proper sublattice; q unit: the change of basis has determinant ± a power of q
origin: native
compute: Möbius functions
engines: Sage: sage.combinat.ncsym.ncsym SymmetricFunctionsNonCommutingVariables.{elementary, homogeneous, powersum, coarse_powersum, deformed_coarse_powersum, supercharacter, x_basis} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsym/ncsym.html), sage.combinat.ncsym.ncsym {matchings, nesting}
formal: new from Finpartition.instPartialOrder and IncidenceAlgebra.mu (refinement order and Möbius function of an incidence algebra)
needs: set-partitions.refinement-order
test: p_π p_σ = p_{π|σ}; not: m_πm_σ = m_{π|σ}.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.ncsym.ncsym * combinat.ncsym.bases *

### set-partition-algebras.coproducts
kind: method
statement: Δm_π = Σ_{S⊆blocks of π}m_{st(S)}⊗m_{st(S^c)} (st: relabel order-preservingly by [k]) and the same formula for p_π; so p_π with one block is primitive; internal coproduct p_π ↦ p_π⊗p_π; antipode; primitive elements.
as-functor: Second coalgebra structure natural in R.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.ncsym.bases NCSymBases.ElementMethods.internal_coproduct (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsym/bases.html), sage.combinat.ncsym.bases NCSymBases.ParentMethods.{internal_coproduct, internal_coproduct_on_basis, primitive}, sage.combinat.ncsym.ncsym SymmetricFunctionsNonCommutingVariables.powersum.primitive (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsym/ncsym.html)
formal: new
needs: set-partition-algebras.bases
test: Δm_{12} = m_{12}⊗1+1⊗m_{12}; not: p_{13|2} is primitive because it is atomic (Δ contains p_{12}⊗p_1).
from: cap:combinatorics.enumeration-and-structures

### set-partition-algebras.to-symmetric-functions
kind: functor
statement: Hopf map NCSym → Sym letting variables commute, surjective iff ℚ ⊆ R; p_π ↦ p_{type π}, m_π ↦ (Πmult_i!)m_{type}; lifting by averaging over Q; inclusion of NCSym in WQSym.
as-functor: Natural in R.
why: R ⊇ ℚ for surjectivity and the averaging section: over ℤ the image in degree 2 is ⟨m_2,2m_{11}⟩
origin: native
compute: direct
engines: Sage: sage.combinat.ncsym.bases NCSymBases.ElementMethods.{to_symmetric_function, to_wqsym, omega, expand} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsym/bases.html), sage.combinat.ncsym.bases NCSymBases.ParentMethods.from_symmetric_function
formal: new
needs: set-partition-algebras.bases symmetric-functions.ring
test: m_{1|2} ↦ 2m_{11}; not: the map is injective in degree 3.
from: cap:combinatorics.enumeration-and-structures

### set-partition-algebras.dual
kind: functor
statement: NCSym*: commutative Hopf algebra with basis w_π dual to m_π, product Σ over shuffles of blocks; transpose of the map to Sym: Hopf map Sym → NCSym*, h_λ ↦ (Πmult_i!)Σ_{type π=λ}w_π, injective if R has no ℤ-torsion; pairing.
as-functor: Contravariant duality on degreewise finite free modules.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.ncsym.dual SymmetricFunctionsNonCommutingVariablesDual (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsym/dual.html), sage.combinat.ncsym.bases NCSymOrNCSymDualBases.ElementMethods.duality_pairing (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsym/bases.html)
formal: new
needs: set-partition-algebras.coproducts 025.dual
test: <w_π,m_σ> = δ_{πσ}; not: NCSym* is non-commutative.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.ncsym.dual *
