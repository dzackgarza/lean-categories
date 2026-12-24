# schur-and-hall-algebras: Schur algebras, Hall algebras, Q-systems and splitting algebras
objects: Four families attached to chosen data: Schur algebra S_R(n,r); Hall algebra of a finitary abelian category with chosen isomorphism classes as basis; Q-system ring of a Cartan type and level; universal splitting algebra of a monic polynomial.
morphisms: Algebra homomorphisms induced by maps of data as stated in each entry.
kind: chosen
paired-with: none
equality: Coordinates in the distinguished basis of each family.
forgets-to: 075.forget-to-modules
parallel-routes: none

### schur-and-hall-algebras.schur-algebra
kind: constructor
statement: S_R(n,r) = End_{R[S_r]}((R^n)^{⊗r}), basis ξ_{i,j} indexed by orbits of pairs of multi-indices; rank binom(n²+r-1,r); dual of degree r polynomial functions on M_n; category ≅ homogeneous polynomial GL_n-representations of degree r.
as-functor: Functor in R (base change stable); tensor module as bimodule.
why: none
origin: native
compute: direct
engines: Sage: sage.algebras.schur_algebra {SchurAlgebra, SchurTensorModule, schur_representative_from_index, schur_representative_indices} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/schur_algebra.html)
formal: new
needs: 025.tensor symmetric-group-representations.permutation-modules
test: S(2,2) has rank 10; not: it is semisimple over F_2 for n = r = 2.
from: cap:algebras.hall-qsystem-schur cap:algebras.schur-algebra; Sage names of the same operation: algebras.schur_algebra *

### schur-and-hall-algebras.irreducible-characters
kind: method
statement: Over a field K, simple S(n,r)-modules L(μ), μ partition of r with ≤ n parts, formal characters as Schur polynomials combinations; Weyl modules Δ(λ) with character s_λ; contravariant form.
as-functor: Isomorphism of the Grothendieck group with symmetric polynomials of degree r in n variables.
why: field
origin: native
compute: through the Gram matrix of the form
engines: Sage: sage.algebras.schur_algebra GL_irreducible_character (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/schur_algebra.html)
formal: new
needs: schur-and-hall-algebras.schur-algebra symmetric-functions.schur-basis
test: characteristic 2: n = 2: ch L(2) = x_1²+x_2²; not: ch L(λ) = s_λ in every characteristic.
from: cap:algebras.hall-qsystem-schur cap:algebras.schur-algebra

### schur-and-hall-algebras.schur-functor
kind: functor
statement: For n ≥ r the idempotent e with eS(n,r)e ≅ R[S_r]: V ↦ eV, exact, ∇(λ) ↦ Specht module S^λ, Δ(λ) ↦ its dual S_λ, V^{⊗r} ↦ R[S_r]; left adjoint S(n,r)e⊗−, right adjoint Hom(eS(n,r),−).
as-functor: Exact functor of module categories.
why: n ≥ r: the weight (1^r) exists
origin: native
compute: linear algebra
engines: none
formal: new
needs: schur-and-hall-algebras.schur-algebra
test: V^{⊗r} ↦ regular module; not: equivalence of categories for every field.
from: none

### schur-and-hall-algebras.hall-algebra
kind: constructor
statement: Basis isomorphism classes, product I_μI_ν = Σ g^λ_{μν}(q)I_λ, g the number of subobjects of type ν with quotient μ; for nilpotent F_q[t]-modules (or finite p-groups) commutative and ≅ Sym[q^±] by I_λ ↦ q^{-n(λ)}P_λ(x;q^-1); Hall polynomials; coproduct and scalar product; for a hereditary category Green's theorem makes the coproduct multiplicative for the Euler-form-twisted product.
as-functor: Functor on exact embeddings closed under extensions; dual comultiplication.
why: finitary: Hom and Ext^1 finite sets, else counts are infinite; hereditary: Green's formula fails in global dimension ≥ 2
origin: native
compute: exact polynomials
engines: Sage: sage.algebras.hall_algebra {HallAlgebra, HallAlgebraMonomials} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/hall_algebra.html), sage.combinat.hall_polynomial hall_polynomial (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/hall_polynomial.html)
formal: new
needs: symmetric-functions.hall-littlewood integer-partitions.partition
test: I_1² = I_2+(q+1)I_11; not: Hall algebras of all quivers are commutative.
from: cap:algebras.hall-algebra cap:algebras.hall-qsystem-schur cap:combinatorics.enumeration-and-structures; Sage names of the same operation: algebras.hall_algebra * combinat.hall_polynomial *

### schur-and-hall-algebras.ringel-hall
kind: constructor
statement: Twisted Ringel-Hall algebra of representations of an acyclic quiver Q over F_q: <M,N> Euler form twist; composition subalgebra ≅ U_v^+(g_Q), v² = q.
as-functor: Functor in quiver embeddings; invariant under orientation change through Fourier transform.
why: finite field; acyclic for simple objects at vertices
origin: native
compute: Dynkin case with Hall polynomials
engines: Sage: sage.algebras.hall_algebra HallAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/hall_algebra.html)
formal: new
needs: schur-and-hall-algebras.hall-algebra quantum-groups.generators-and-triangular
test: A_2: S_1S_2 - vS_2S_1 is a root vector up to scale; not: composition algebra is everything for the Kronecker quiver.
from: cap:algebras.hall-algebra cap:algebras.hall-qsystem-schur

### schur-and-hall-algebras.q-system
kind: constructor
statement: Commutative ring on Q^{(a)}_m: in simply laced type (Q_m^{(a)})² = Q_{m+1}^{(a)}Q_{m-1}^{(a)}+Π_{b adjacent to a}Q_m^{(b)}, Q_0 = 1, and with the indices m rescaled by root lengths in the other types; polynomial ring on Q_1^{(a)}; level ℓ restriction with Q_{t_aℓ}^{(a)} = 1; Q_m^{(a)} specialize to characters of KR modules; twisted and tamely laced types.
as-functor: Homomorphism to the character ring.
why: tamely laced for the stated product rule
origin: native
compute: recursion
engines: Sage: sage.algebras.q_system {QSystem, is_tamely_laced} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/q_system.html), sage.algebras.q_system QSystem.{Q, level}
formal: new
needs: cartan-types.cartan-matrix weyl-characters.weight-ring
test: A_1: Q_1² = Q_2+1; not: Q_2 = Q_1² in type A_1.
from: cap:algebras.hall-qsystem-schur cap:algebras.q-system; Sage names of the same operation: algebras.q_system *

### schur-and-hall-algebras.splitting-algebra
kind: universal
statement: For monic f of degree n over a commutative ring R: R_f = R[x_1..x_n]/(e_i(x) = (-1)^i a_i), universal with f = Π(t-x_i); free of rank n!; S_n acts, R_f^{S_n} = R if disc f or 2 is a nonzerodivisor of R; partial splitting of a factor at a time; cyclotomic root special case; lifting of homomorphisms.
as-functor: Representable functor S ↦ factorizations of f in S; functor under base change.
why: disc f or 2 a nonzerodivisor (invariants only): for R = F_2, f = t² the group acts trivially on R_f = F_2[x]/x²
origin: native
compute: direct towers
engines: Sage: sage.algebras.splitting_algebra {SplittingAlgebra, solve_with_extension} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/splitting_algebra.html), sage.algebras.splitting_algebra SplittingAlgebra.{splitting_roots, is_completely_split, lifting_map, defining_polynomial}
formal: mathlib Polynomial.UniversalFactorizationRing, Polynomial.UniversalFactorizationRing.homEquiv (the universal factorization of a monic f into two monic factors of degrees m and k), MvPolynomial.esymmAlgEquiv (the symmetric polynomials) ; new for the full splitting algebra, its rank n!, the action of S_n and the invariants
needs: 022.quotient 022.polynomial-ring
test: f = t²-a: rank 2; not: R_f is a field whenever R is a field and f irreducible.
from: cap:algebras.specialized-noncommutative cap:algebras.splitting-algebra; Sage names of the same operation: algebras.splitting_algebra *
