# finite-dimensional-algebras: algebras A over a field k with dim_kA<∞ (Artin algebras and algebras finite over R where stated)
objects: the full subcategory of 075 over a field k on A with dim_kA<∞; a basis is not part of the data
morphisms: algebra maps
kind: existence
paired-with: algebras-with-basis (chosen finite basis)
equality: as in 075
forgets-to: finite-dimensional-algebras.forget-to-algebras
parallel-routes: FdAlg→Ass_k→Mod_k and FdAlg→fdVect_k→Mod_k: cell finite-dimensional-algebras.module-cell (identities)

### finite-dimensional-algebras.forget-to-algebras
kind: functor
statement: Full inclusion; closed under subalgebras, quotients, finite products, ⊗, opposite, corners eAe, matrix algebras; not infinite products or free algebras.
as-functor: fully faithful FdAlg_k→Ass_k.
why: finite products: k^ℕ is infinite dimensional
origin: native
compute: choose a basis: algebras-with-basis.from-structure-constants
engines: Sage: FiniteDimensionalAlgebrasWithBasis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py) ; Hecke: structure_constant_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgCyc.jl) ; GAP: AlgebraByStructureConstants (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: mathlib FiniteDimensional (the property that defines the full subcategory) ; new for the subcategory of algebras
needs: 075.hom 059.finite-free
test: M_n(k), k[G] for finite G ; not: k[x] is an object
from: cat:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis cap:algebras.finite-dimensional

### finite-dimensional-algebras.module-cell
kind: cell
statement: The underlying module of A taken in Ass_k or in finite dimensional spaces is the same object; identity components.
as-functor: natural isomorphism.
why: the field and dimension condition are those of the category
origin: native
compute: identity
engines: none
formal: new from the common carrier
needs: finite-dimensional-algebras.forget-to-algebras 075.forget-to-modules
test: dim M_2(k)=4 on both routes ; not: a basis is transported canonically
from: survey

### finite-dimensional-algebras.minimal-polynomial-of-element
kind: method
statement: For a∈A the map k[x]→A, x↦a has nonzero kernel (m_a); a is a unit iff m_a(0)≠0 iff a is a left (right) nonzero divisor; a^{-1}∈k[a]. One-sided inverses are two-sided. Jordan–Chevalley: a=s+n, s semisimple, n nilpotent in k[a], unique, if m_a's irreducible factors are separable.
as-functor: natural in A: m_{f(a)}∣m_a.
why: dim A<∞: x∈k[x]; separable: over 𝔽_p(t), a with m_a=(x^p−t)² need not split
origin: native
compute: linear dependence of powers
engines: Hecke: minpoly, jordan_chevalley_decomposition (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl) ; Sage: minimal_polynomial (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra_element.pyx)
formal: mathlib minpoly, Module.End.exists_isNilpotent_isSemisimple
needs: finite-dimensional-algebras.forget-to-algebras
test: a=[[1,1],[0,1]]: m=(x−1)² ; not: m_a is irreducible
from: cap:algebras.finite-dimensional

### finite-dimensional-algebras.radical
kind: functor
statement: J=J(A): the largest nilpotent two-sided ideal=intersection of maximal left ideals. J(A/J)=0; J^n=0 for some n≤dim A. In characteristic 0: J={a:tr(L_{ab})=0 ∀b}. J(A×B)=J×J; J(A⊗K)=J(A)⊗K for K/k separable.
as-functor: functorial for surjections: f(J_A)=J_B.
why: surjective: inclusions k[ε]→M_2(k) do not map J into J=0; characteristic 0 (or p>dim A) for the trace form: M_p(𝔽_p) has J=0 and zero regular trace form
origin: derived finite-dimensional-algebras.forget-to-algebras 020.jacobson-radical
compute: kernel of the trace form in characteristic 0; Rónyai's iterated forms over finite fields
engines: Sage: radical, radical_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py) ; GAP: RadicalOfAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Hecke: radical (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/radical.jl) ; QPA: RadicalSeriesOfAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/algebra.gd)
formal: mathlib Ring.jacobson, Ring.jacobson_quotient_jacobson, IsSemiprimaryRing.isNilpotent (with IsArtinianRing.instIsSemiprimaryRing) ; new for the trace criterion, products and separable base change
needs: finite-dimensional-algebras.forget-to-algebras 020.jacobson-radical
test: upper triangular matrices: strictly upper ; not: J contains every nilpotent element (E_{12}∈M_2)
from: op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.radical op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.radical_basis cap:algebras.finite-dimensional

### finite-dimensional-algebras.semisimple-quotient
kind: functor
statement: A→A/J, universal among surjections to semisimple algebras; with module lift: A and A/J have the same simple modules.
as-functor: reflector for surjective maps FdAlg^{surj}→SemisimpleAlg^{surj}.
why: surjective, as in finite-dimensional-algebras.radical
origin: native
compute: quotient structure constants; a based retraction (lift) is a choice of linear section
engines: Sage: semisimple_quotient (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py) ; Hecke: radical, quo (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Ideal.jl)
formal: mathlib IsSemiprimaryRing.isSemisimpleRing (A/J is semisimple), IsArtinianRing.isSemisimpleRing_iff_jacobson ; new for the universal property and the lift of simple modules
needs: finite-dimensional-algebras.radical 075.quotient semisimple-algebras.object
test: T_n(k)/J=k^n ; not: A→A/J splits as algebras for all k (see finite-dimensional-algebras.wedderburn-malcev)
from: op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.semisimple_quotient

### finite-dimensional-algebras.wedderburn-malcev
kind: theorem
statement: If A/J is separable over k there is a subalgebra S⊆A with A=S⊕J, S≅A/J; any two are conjugate by 1+j, j∈J.
as-functor: the set of complements is a torsor-like orbit of 1+J; not canonical.
why: separable: for k=𝔽_p(t), A=k[x]/((x^p−t)²) has no such S
origin: native
compute: solve for a section modulo J^i successively
engines: GAP: LeviMalcevDecomposition (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Hecke: maximal_separable_subalgebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: new from Algebra.FormallySmooth-type lifting
needs: finite-dimensional-algebras.radical finite-dimensional-algebras.semisimple-quotient 077.derivations-and-hochschild
test: T_n(k): S=diagonal matrices ; not: S is unique
from: cap:algebras.finite-dimensional

### finite-dimensional-algebras.idempotent-lifting
kind: method
statement: For a nil two-sided ideal I⊆A (any ring): idempotents of A/I lift; e with ē²=ē: iterate x↦3x²−2x³. Countable orthogonal families lift to orthogonal families; two lifts are conjugate by a unit in 1+I. Complete finite families lift to complete families.
as-functor: Idem(A)→Idem(A/I) surjective, natural.
why: nil: ℤ→ℤ/6 does not lift 3
origin: native
compute: finitely many iterations, bounded by log of the nilpotency index
engines: Sage: idempotent_lift, is_identity_decomposition_into_orthogonal_idempotents (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py) ; QPA: LiftIdempotents (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd)
formal: mathlib exists_isIdempotentElem_eq_of_ker_isNilpotent, OrthogonalIdempotents.lift_of_isNilpotent_ker, CompleteOrthogonalIdempotents.lift_of_isNilpotent_ker (finite families) ; new for countable families and conjugacy of two lifts
needs: 020.idempotents finite-dimensional-algebras.radical
test: A=ℤ/12, I=(6): 4 lifts the idempotent 4 of ℤ/6 ; not: a lift is unique for noncommutative A (E_{11}+cE_{12} in T_2(k))
from: op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.idempotent_lift op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.is_identity_decomposition_into_orthogonal_idempotents; Mathlib/RingTheory/Idempotents.lean

### finite-dimensional-algebras.orthogonal-idempotents
kind: method
statement: 1=Σe_i with e_i orthogonal, e_i lifting the primitive central idempotents of A/J (central modulo J); refining each to primitive ones e_{ij} with Ae_{ij}≅Ae_{ij'}. The first family is unique up to conjugation by 1+J.
as-functor: choices permuted by the unit group 1+J.
why: none
origin: native
compute: central idempotents of A/J, then finite-dimensional-algebras.idempotent-lifting
engines: Sage: orthogonal_idempotents_central_mod_radical (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py) ; Hecke: central_primitive_idempotents (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl) ; GAP: CentralIdempotentsOfAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: mathlib CompleteOrthogonalIdempotents (the notion) ; new for lifting and uniqueness
needs: finite-dimensional-algebras.idempotent-lifting finite-dimensional-algebras.semisimple-quotient semisimple-algebras.central-idempotents
test: T_2(k): E_{11},E_{22} ; not: these e_i are central in A
from: op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.orthogonal_idempotents_central_mod_radical

### finite-dimensional-algebras.peirce
kind: functor
statement: For orthogonal idempotents (e_i)_{i∈I} with Σe_i=1 (finite): A=⊕_{i,j}e_iAe_j, (e_iAe_j)(e_kAe_l)⊆δ_{jk}e_iAe_l; A is the category algebra of the R-linear category with objects I, Hom(j,i)=e_iAe_j.
as-functor: (rings with finite complete orthogonal families)≅small preadditive categories with finitely many objects.
why: finite I for a unit
origin: native
compute: span of e_ib_se_j over a basis b_s
engines: Sage: peirce_decomposition, peirce_summand (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py)
formal: mathlib CompleteOrthogonalIdempotents, IsIdempotentElem.Corner (the corner of one idempotent), CompleteOrthogonalIdempotents.ringEquivOfIsMulCentral (central case) ; new for the decomposition into the spaces e_i A e_j and the category algebra
needs: finite-dimensional-algebras.orthogonal-idempotents 075.corner-algebra
test: M_2(k) with E_{11},E_{22}: four lines ; not: e_iAe_j is a subalgebra for i≠j with unit of A
from: op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.peirce_decomposition op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.peirce_summand

### finite-dimensional-algebras.projective-indecomposables
kind: constructor
statement: P_i=Ae_i for primitive e_i; P_i/JP_i=S_i simple, i↦S_i bijection between classes of indecomposable projectives and simples. Isotypic projective Ae_i for e_i central mod J. Every finitely generated M has a projective cover P(M)→M; injective hulls by duality.
as-functor: projective cover not functorial.
why: finitely generated only for the finite dimensional cover; covers of all modules exist since J is nilpotent
origin: native
compute: as cyclic submodules generated by idempotents
engines: Sage: isotypic_projective_modules (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py) ; QPA: IndecProjectiveModules, ProjectiveCover, IndecInjectiveModules, InjectiveEnvelope (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gi)
formal: new from IsIdempotentElem and Module.Projective
needs: finite-dimensional-algebras.orthogonal-idempotents 025.projective-cover
test: k[ε]: P=A, S=k ; not: every simple module is projective
from: op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.isotypic_projective_modules

### finite-dimensional-algebras.cartan-matrix
kind: method
statement: c_{ij}=[P_j:S_i] composition multiplicity=dim_ke_iAe_j/dim_kEnd(S_i), e_i primitive, indexed by simple modules. It is the map K_0(proj A)→K_0(mod A) in the bases (P_j),(S_i). For the e_i central mod J the dims are multiplied by the sizes n_i,n_j of simple blocks.
as-functor: invariant under Morita equivalence, up to simultaneous permutation.
why: none
origin: native
compute: dimensions of Peirce pieces
engines: Sage: cartan_invariants_matrix (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py) ; QPA: CartanMatrix (https://github.com/gap-packages/qpa/blob/master/lib/pathalg.gi) ; GAP: DecompositionMatrix (https://github.com/gap-system/gap/blob/master/lib/ctbl.gd)
formal: new from Module.length of the spaces e_i A e_j
needs: finite-dimensional-algebras.projective-indecomposables finite-dimensional-algebras.peirce
test: T_2(k): one off-diagonal 1, ones on the diagonal ; not: C is symmetric for every A
from: op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.cartan_invariants_matrix

### finite-dimensional-algebras.blocks
kind: method
statement: A=ΠA_b, unique finest decomposition into indecomposable two-sided ideals ↔ primitive idempotents of Z(A). Mod_A=ΠMod_{A_b}. Blocks=connected components of the graph on simples with edges where Ext^1≠0 (or c_{ij}≠0).
as-functor: decomposition natural for isomorphisms.
why: finite dimensional (or Noetherian): infinite products k^ℕ have no finest finite decomposition
origin: native
compute: primitive idempotents of the commutative algebra Z(A)
engines: GAP: DirectSumDecomposition (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Hecke: decompose (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgGrp.jl) ; QPA: BlocksOfAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/algebra.gd)
formal: lean-categories LeanCategories.Algebra.blockSubmodule_isInternal (decomposition of a module by central orthogonal idempotents) ; new primitive central idempotents and the linkage graph
needs: 075.center finite-dimensional-algebras.orthogonal-idempotents 035.idempotents-decomposition
test: k[S₃], char k=3: one block ; not: blocks correspond to simple modules
from: cap:algebras.finite-dimensional

### finite-dimensional-algebras.modules-finite-length
kind: theorem
statement: Finitely generated A-modules are the finite dimensional ones; finite length, Krull–Schmidt, D=Hom_k(−,k):mod A≃(mod A^{op})^{op}. Every module (any dimension) has simple submodules, JM≠M for M≠0, and projective covers exist for all modules.
as-functor: D exact contravariant.
why: dim A<∞: k[x] has modules without simple submodules
origin: native
compute: linear algebra
engines: QPA: DualOfModule (https://github.com/gap-packages/qpa/blob/master/lib/functors.gd) ; Hecke: composition_factors, meataxe (https://github.com/thofma/Hecke.jl/blob/master/src/ModAlgAss/MeatAxe.jl)
formal: mathlib isFiniteLength_iff_isNoetherian_isArtinian, IsArtinianRing (finitely generated modules are artinian), Submodule.FG.jacobson_smul_lt (Nakayama, finitely generated) ; new for Krull–Schmidt, the duality D and projective covers
needs: finite-dimensional-algebras.radical 025.krull-schmidt 025.length
test: A as module has length ≤dim A ; not: every A-module is finitely generated
from: survey

### finite-dimensional-algebras.frobenius-symmetric
kind: decision
statement: Frobenius: a form λ:A→k with (a,b)↦λ(ab) nondegenerate; symmetric: λ(ab)=λ(ba) possible; selfinjective: A injective. The form is data for the paired chosen category (Frobenius algebras); Nakayama automorphism ν: λ(ab)=λ(bν(a)).
as-functor: Frobenius algebras with form: groupoid; existence is a property.
why: none
origin: native
compute: a generic linear form has nonzero Gram determinant
engines: QPA: IsSymmetricAlgebra, NakayamaAutomorphism, FrobeniusForm (https://github.com/gap-packages/qpa/blob/master/lib/pathalg.gd)
formal: new from LinearMap.BilinForm.Nondegenerate ; mathlib Coalgebra.IsFrobenius (the Frobenius equation for a coalgebra with an algebra structure)
needs: finite-dimensional-algebras.forget-to-algebras 076.integrals
test: M_n(k) with trace, k[G] with coefficient of 1 ; not: T_2(k) is Frobenius
from: cap:algebras.finite-dimensional

### finite-dimensional-algebras.generators-automorphisms
kind: method
statement: Subalgebra generated by a finite set, ideals generated, centralizers, commutator space, unit group scheme, Aut(A) as a closed subgroup of GL(A), Der(A) its Lie algebra in characteristic 0. Isomorphism test A≅B: a system of polynomial equations.
as-functor: representable functors on commutative k-algebras.
why: characteristic 0: in characteristic p the group scheme Aut(A) may be nonreduced
origin: native
compute: spinning; Aut by Gröbner bases in small dimension
engines: GAP: Subalgebra, Centralizer (https://github.com/gap-system/gap/blob/master/lib/algebra.gi) ; Hecke: subalgebra, center (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: mathlib Algebra.adjoin, Subalgebra.centralizer, TwoSidedIdeal.span ; new for the commutator space, the group schemes, Der(A) and the isomorphism test
needs: finite-dimensional-algebras.forget-to-algebras 075.subalgebra 075.center
test: Aut(M_n(k))=PGL_n(k) ; not: isomorphism over the algebraic closure implies isomorphism over k (ℍ, M_2(ℝ))
from: cap:algebras.finite-dimensional

### finite-dimensional-algebras.commutative-case
kind: theorem
statement: A commutative: A=ΠA_𝔪 over its finitely many maximal ideals, A_𝔪 local with residue field finite over k; A reduced iff a product of fields; étale iff separable iff trace form nondegenerate.
as-functor: A↦Spec A finite discrete.
why: dim A<∞: k[x]
origin: derived finite-dimensional-algebras.forget-to-algebras 035.idempotents-decomposition
compute: primary decomposition by factoring minimal polynomials
engines: Sage: maximal_ideals, primary_decomposition (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra.py) ; Hecke: decompose, is_etale (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: mathlib MaximalSpectrum.toPiLocalizationEquiv (product of the localizations), IsArtinianRing.equivPi (reduced: product of fields), Algebra.Etale.iff_exists_algEquiv_prod (étale: product of separable extensions) ; new for the trace form criterion
needs: finite-dimensional-algebras.blocks 035.idempotents-decomposition 035.trace-form-discriminant
test: k[x]/(x²(x−1))=k[ε]×k ; not: reduced implies étale (𝔽_p(t^{1/p}))
from: cap:algebras.finite-dimensional

### finite-dimensional-algebras.trace-form
kind: method
statement: Regular trace tr_A(a)=tr(L_a), form (a,b)↦tr(L_aL_b), symmetric; its radical contains J, with equality in characteristic 0. Discriminant of a basis; for A over R finite free likewise.
as-functor: invariant under isomorphisms; base change stable.
why: characteristic 0 for equality: M_p(𝔽_p)
origin: native
compute: Gram matrix of structure constants
engines: Hecke: trace_matrix (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: mathlib Algebra.trace, LinearMap.trace
needs: finite-dimensional-algebras.radical 075.left-regular-representation
test: M_2: tr_A(a)=2tr(a) ; not: left and right regular traces agree for every A (T_2(k): E_{11}↦2 or 1)
from: cap:algebras.finite-dimensional

### finite-dimensional-algebras.filtered-graded-fd
kind: method
statement: Radical filtration A⊇J⊇J²…, gr_J(A) graded, generated in degrees 0,1; Ext-quiver: vertices simples, arrows i→j numbering dim e_j(J/J²)e_i when A/J=Πk (basic split).
as-functor: gr_J functorial for surjections.
why: basic split: otherwise species with bimodules replace arrows
origin: native
compute: powers of J
engines: QPA: RadicalSeriesOfAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/algebra.gd) ; QPA: LoewyLength (https://github.com/gap-packages/qpa/blob/master/lib/module.gd)
formal: new from Module.jacobson and filtered-algebras.associated-graded-algebra
needs: finite-dimensional-algebras.radical filtered-algebras.associated-graded-algebra
test: k[x]/(x^n): one loop ; not: gr_J(A)≅A
from: cap:quivers.ar-and-algebra
