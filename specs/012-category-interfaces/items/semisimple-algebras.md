# semisimple-algebras: semisimple algebras over a commutative ring R (usually a field k), central simple and Azumaya algebras, Brauer group
objects: associative unital algebras whose left module category is semisimple; dim may be infinite unless stated
morphisms: algebra maps
kind: existence
paired-with: none; a Wedderburn decomposition with matrix units is chosen data
equality: as in 075
forgets-to: semisimple-algebras.forget-to-algebras
parallel-routes: none

### semisimple-algebras.object
kind: decision
statement: A is semisimple iff _AA is semisimple iff every left module is semisimple (projective, injective) iff A≅ΠM_{n_i}(D_i) finite product; left-right symmetric. J(A)=0 and left Artinian. For dim_kA<∞: iff J(A)=0.
as-functor: full subcategory, closed under finite products, quotients, M_n, corners; not subalgebras or ⊗.
why: Artinian: ℤ, k[x] have J=0; dim finite for the short criterion
origin: native
compute: J(A)=0 by finite-dimensional-algebras.radical
engines: Sage: SemisimpleAlgebras, radical_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/semisimple_algebras.py) ; Hecke: is_semisimple (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl) ; GAP: RadicalOfAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: mathlib IsSemisimpleRing, IsSemisimpleRing.isSemisimpleModule, isSemisimpleRing_iff_pi_matrix_divisionRing, isSemisimpleRing_mulOpposite_iff, IsArtinianRing.isSemisimpleRing_iff_jacobson
needs: 020.semisimple-decomposition finite-dimensional-algebras.radical
test: ℚ[S₃] ; not: k[x] is semisimple since J=0
from: cat:semisimple_algebras:SemisimpleAlgebras cat:semisimple_algebras:SemisimpleAlgebras.FiniteDimensional op:algebras:Algebras.SubcategoryMethods.Semisimple op:semisimple_algebras:SemisimpleAlgebras.ParentMethods.radical_basis cat:finite_dimensional_semisimple_algebras_with_basis:FiniteDimensionalSemisimpleAlgebrasWithBasis op:finite_dimensional_semisimple_algebras_with_basis:FiniteDimensionalSemisimpleAlgebrasWithBasis.ParentMethods.radical_basis

### semisimple-algebras.forget-to-algebras
kind: functor
statement: Full inclusion into Ass_R.
as-functor: SemisimpleAlg_R→Ass_R.
why: none
origin: native
compute: identity
engines: none
formal: mathlib IsSemisimpleRing
needs: semisimple-algebras.object 075.hom
test: preserves finite products ; not: preserves ⊗ (𝔽_p(t^{1/p})⊗𝔽_p(t^{1/p}) over 𝔽_p(t))
from: survey

### semisimple-algebras.wedderburn-artin
kind: theorem
statement: A≅Π_{i=1}^rM_{n_i}(D_i), D_i=End_A(S_i)^{op}, n_i the multiplicity of S_i in A; r, n_i, D_i unique up to order and isomorphism. For k algebraically closed and dim_kA<∞, D_i=k and Σn_i²=dim A.
as-functor: on isomorphisms only; the isomorphism is a choice (inner automorphisms).
why: algebraically closed and finite dimension: for D_i=k as in 084.schur-lemma
origin: native
compute: split the center; find zero divisors in each simple factor (maximal orders over number fields; probabilistic over finite fields)
engines: Hecke: decompose, is_split, schur_index (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Ramification.jl) ; GAP: DirectSumDecomposition (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: mathlib IsSemisimpleRing.exists_algEquiv_pi_matrix_divisionRing, IsSemisimpleRing.exists_algEquiv_pi_matrix_of_isAlgClosed
needs: semisimple-algebras.object 020.semisimple-decomposition 025.schur-lemma
test: ℝ[Q₈]≅ℝ⁴×ℍ ; not: matrix units are canonical
from: cap:algebras.finite-dimensional; Mathlib/RingTheory/SimpleModule/WedderburnArtin.lean

### semisimple-algebras.central-idempotents
kind: method
statement: The primitive central idempotents e_i, Σe_i=1, Ae_i=M_{n_i}(D_i); canonical finite set, Z(A)=ΠZ(D_i). For any A-module M: M=⊕e_iM, e_iM the isotypic component of S_i. For A commutative: A=ΠK_i with K_i fields and the e_i form a basis iff all K_i=k.
as-functor: permuted by isomorphisms; for A→B, images are central in the image only.
why: finitely many factors since 1 is a finite sum
origin: native
compute: idempotents of Z(A) by factoring minimal polynomials of generators
engines: Sage: central_orthogonal_idempotents (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_semisimple_algebras_with_basis.py) ; Hecke: central_primitive_idempotents (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl) ; GAP: CentralIdempotentsOfAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: mathlib CompleteOrthogonalIdempotents, isotypicComponents ; new for the primitive central idempotents
needs: semisimple-algebras.wedderburn-artin 075.center 020.idempotents
test: ℚ[ℤ/3]=ℚ×ℚ(ω): two idempotents ; not: primitive idempotents of A are central
from: op:finite_dimensional_semisimple_algebras_with_basis:FiniteDimensionalSemisimpleAlgebrasWithBasis.ParentMethods.central_orthogonal_idempotents cat:finite_dimensional_semisimple_algebras_with_basis:FiniteDimensionalSemisimpleAlgebrasWithBasis.Commutative op:finite_dimensional_semisimple_algebras_with_basis:FiniteDimensionalSemisimpleAlgebrasWithBasis.Commutative.ParentMethods.central_orthogonal_idempotents

### semisimple-algebras.separable-algebra
kind: decision
statement: A/R is separable if A is a projective A⊗A^{op}-module, iff there is e=Σx_i⊗y_i with Σx_iy_i=1, ae=ea. Over a field: dim_kA<∞ and A⊗K semisimple for all K/k; iff ΠM_{n_i}(D_i) with Z(D_i)/k separable.
as-functor: stable under base change, products, ⊗, quotients.
why: all K: purely inseparable extensions are semisimple and not separable
origin: native
compute: linear system for e; trace form in characteristic 0
engines: Hecke: maximal_separable_subalgebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: mathlib Algebra.IsSeparable (commutative case, over a field) ; new for the separability idempotent
needs: semisimple-algebras.object 077.enveloping-ring
test: M_n(R): e=ΣE_{i1}⊗E_{1i} ; not: every semisimple algebra is separable
from: survey; DeMeyer–Ingraham

### semisimple-algebras.central-simple
kind: decision
statement: A over k with Z(A)=k, simple, dim_kA<∞. Equivalent: A⊗A^{op}→End_k(A) is an isomorphism; A⊗\bar k≅M_n(\bar k). dim A=n², deg A=n, A≅M_r(D), ind A=deg D, exponent of the class divides ind with the same prime factors.
as-functor: stable under ⊗, base change k→K, opposite; not under maps k←.
why: dim A<∞ for these equivalences: the Weyl algebra is central simple of infinite dimension
origin: native
compute: center and radical computations
engines: Hecke: is_simple, is_central (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl) ; GAP: IsSimpleAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: mathlib Algebra.IsCentral, IsSimpleRing
needs: semisimple-algebras.wedderburn-artin 075.center
test: ℍ/ℝ degree 2 ; not: ℂ is central simple over ℝ
from: cap:quaternions.scalar-membership

### semisimple-algebras.skolem-noether-centralizer
kind: theorem
statement: A central simple over k, B simple of finite dimension: any two maps f,g:B→A are conjugate by a unit of A. Double centralizer: for B⊆A simple, C(B) is simple, dim B·dim C(B)=dim A, C(C(B))=B; Z(B)=k ⇒ A=B⊗C(B). Automorphisms of A are inner.
as-functor: Aut_k(A)=A^×/k^×.
why: central simple: k×k has an outer automorphism; B simple
origin: native
compute: solve f(b)u=ug(b) linearly and pick a unit
engines: Hecke: skolem_noether_conjugator (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: new from IsSimpleModule over B⊗A^{op}
needs: semisimple-algebras.central-simple 077.tensor
test: two embeddings ℂ→ℍ ; not: maps k×k→M_3(k) are all conjugate (ranks differ)
from: survey

### semisimple-algebras.reduced-norm-trace
kind: method
statement: A central simple of degree n: Prd_a(x)∈k[x] monic of degree n, equal to the characteristic polynomial of a in a splitting M_n(K) and independent of it; Trd, Nrd coefficients. Prd^n=charpoly of L_a. (a,b)↦Trd(ab) nondegenerate. For A=ΠA_i over centers: componentwise; for Azumaya algebras over any R likewise by descent.
as-functor: Nrd:A^×→k^× homomorphism; compatible with base change, SK_1=ker/commutators.
why: splitting: Galois descent makes coefficients lie in k
origin: native
compute: from the regular representation by extracting an n-th root in k[x], or in a splitting field
engines: Hecke: normred, trred, reduced_charpoly (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgQuat.jl)
formal: lean-categories BrauerGroup/SplittingOfCSA.lean:183 (degree), :204 (splitting over an algebraic closure) ; new for Prd, Trd and Nrd (from Matrix.charpoly and descent)
needs: semisimple-algebras.central-simple 075.left-regular-representation
test: quaternions: x²−Trd x+Nrd ; not: Nrd is always surjective (ℍ: positive)
from: cap:quaternions.reduced-characteristic-polynomial

### semisimple-algebras.brauer-group
kind: functor
statement: Br(k): classes of central simple algebras, A~B iff M_m(A)≅M_n(B); product ⊗, inverse A^{op}. Br(k)≅H²(k,\bar k^{×}_{sep}); torsion. Br of ℝ: ℤ/2, finite field 0, local field ℚ/ℤ, number field 0→Br K→⊕Br K_v→ℚ/ℤ→0.
as-functor: Br:Fields→Ab, covariant by base change; Br:CRing→Ab by Azumaya algebras.
why: k a field here; over rings use semisimple-algebras.azumaya
origin: native
compute: local invariants over number fields
engines: Hecke: schur_index, is_split, ramified_infinite_places (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Ramification.jl)
formal: mathlib IsBrauerEquivalent, BrauerGroup (the set of classes) ; new for the group structure and the computed groups
needs: semisimple-algebras.central-simple 088.abelian-group
test: ℍ⊗ℍ≅M_4(ℝ) ; not: [A]=[B] implies A≅B without equal degrees
from: survey; Mathlib/Algebra/BrauerGroup/Defs.lean

### semisimple-algebras.azumaya
kind: decision
statement: A over commutative R, finitely generated projective faithful module, with A⊗A^{op}→End_R(A) an isomorphism; equivalently étale locally M_n(R); equivalently separable with center R. Ideals of A↔ideals of R.
as-functor: stable under base change and ⊗; fibres A⊗κ(𝔭) central simple.
why: finitely generated projective faithful: definition of invertibility in the Brauer bicategory
origin: native
compute: check on fibres at maximal ideals when finite free
engines: none
formal: mathlib IsAzumaya, AlgHom.mulLeftRight, Algebra.IsCentral.instIsAzumaya ; new for the étale local form, separability, ideals and base change
needs: semisimple-algebras.separable-algebra semisimple-algebras.central-simple 077.enveloping-ring
test: End_R(P), P finitely generated projective faithful ; not: ℤ-quaternions (−1,−1) are Azumaya over ℤ (fail at 2)
from: survey; Mathlib/Algebra/Azumaya/Defs.lean

### semisimple-algebras.crossed-product
kind: constructor
statement: L/k finite Galois with group G, c∈Z²(G,L^×): A=⊕_{σ}Lu_σ, u_σl=σ(l)u_σ, u_σu_τ=c(σ,τ)u_{στ}; central simple of degree |G|. Cyclic algebra (L/k,σ,a): u^n=a. Every class of Br(k) arises.
as-functor: H²(G,L^×)≅Br(L/k).
why: Galois finite: normal basis and centrality
origin: native
compute: structure constants over a basis of L
engines: Hecke: cyclic_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgCyc.jl)
formal: lean-categories BrauerGroup/Mathlib/Algebra/CrossProduct/CentralSimple.lean:71 (ring), :164 (u_σu_τ), :194 (central), :277 (simple), :287 (asCSA) ; new for cyclic algebras and H²(G,L^×) ≅ Br(L/k)
needs: semisimple-algebras.brauer-group 084.group-cohomology 076.module-algebra-smash
test: (ℂ/ℝ,conj,−1)=ℍ ; not: every division algebra is a crossed product
from: survey

### semisimple-algebras.involutions
kind: method
statement: Involution σ on central simple A: first kind (σ|_k=1): orthogonal or symplectic, adjoint to ε-hermitian forms; exists iff A⊗A splits. Second kind: unitary over a quadratic extension.
as-functor: bijection of involutions on End(V) with nondegenerate forms up to scalar.
why: char k≠2 for orthogonal/symplectic by dimension of symmetric elements
origin: native
compute: linear system
engines: none
formal: new from StarRing
needs: semisimple-algebras.brauer-group 075.involution
test: transpose on M_n ; not: an algebra of index 3 has an involution of the first kind
from: survey; Knus–Merkurjev–Rost–Tignol

### semisimple-algebras.maximal-orders
kind: constructor
statement: R a Dedekind domain with fraction field K, A separable over K: an order is a subring Λ, finitely generated over R, KΛ=A. Contained in a maximal order if A is separable; local-global: Λ maximal iff all Λ_𝔭 are. Discriminant ideal, left and right orders of lattices, class sets.
as-functor: lattices with KM=V over Λ.
why: A/K separable for finiteness of overorders: K[ε] has infinite chains R+a^{-1}Rε
origin: native
compute: p-maximal overorders by radical idealizers
engines: Hecke: maximal_order, discriminant, locally_free_class_group (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/SFC.jl)
formal: mathlib Submodule.IsLattice (lattices in K-spaces) ; new for orders, maximality, discriminants and class sets
needs: semisimple-algebras.reduced-norm-trace 035.normalization 057.projective-torsion-free
test: M_n(R)⊆M_n(K) ; not: maximal orders are unique
from: survey; Reiner
