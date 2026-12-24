# decomposed-abelian-groups: Abelian groups with chosen cyclic decomposition
objects: (A; I; (d_i)_{i∈I}; φ) with I a finite set, d_i≥0, and φ: ⊕_i ℤ/d_i≅A; equivalently independent generators a_i with orders d_i (0 for infinite); finite I is replaced by any set with ⊕ for groups that are sums of cyclic groups
morphisms: homomorphisms of the groups A, written as integer matrices modulo orders
kind: chosen
paired-with: fg-abelian-groups through decomposed-abelian-groups.forget-decomposition
equality: elements: exponent vectors modulo d_i; morphisms A→B: matrices (m_ji) modulo e_j in row j, e_j the order of the generator b_j of the target; isomorphism of the group, not of the decomposition
forgets-to: decomposed-abelian-groups.forget-decomposition decomposed-abelian-groups.forget-to-generated-groups
parallel-routes: to groups through abelian groups and through generated groups: cell decomposed-abelian-groups.group-cell (identity components)

### decomposed-abelian-groups.decomposition
kind: constructor
statement: Given orders (d_i) the group ⊕ℤ/d_i with e_i; or given A and independent a_i with ⟨a_i⟩=A.
as-functor: object part.
why: for a realization in a given group: the relation test ∏a_i^{n_i}=1⇒d_i|n_i needs orders (computability).
origin: native
compute: all lists of orders; A given by a presentation through Smith form with transformation matrices
engines: GAP: AbelianGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/basic.gd) ; GAP: IndependentGeneratorsOfAbelianGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: AbelianGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py) ; Sage: AdditiveAbelianGroup, cover_and_relations_from_invariants (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/additive_abelian_group.py) ; Sage: AbelianGroup_gap (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_gap.py) ; Hecke: abelian_group (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/EllCrv/Finite.jl)
formal: mathlib Module.Basis.SmithNormalForm
needs: 088.biproduct 017.residue-groups
test: (ℤ/7)^×=⟨3⟩ with d=6. not: (2,3) with orders (3,6) is independent there.
from: m:groups:AbelianGroup m:groups:AbelianGroup_class m:groups:AbelianGroup_gap m:groups:AbelianGroupGap m:groups:AdditiveAbelianGroup m:groups:AdditiveAbelianGroup_class m:groups:AdditiveAbelianGroup_fixed_gens m:groups:AbelianGroupElement m:groups:AbelianGroupElement_gap m:groups:AbelianGroupElement_polycyclic m:groups:AdditiveAbelianGroupElement m:groups:generator_orders m:groups:cover_and_relations_from_invariants cap:groups.additive-abelian cap:groups.abelian-gap-quotients cap:groups.finitely-generated-abelian

### decomposed-abelian-groups.forget-decomposition
kind: functor
statement: (A,φ)↦A; fully faithful and essentially surjective onto finitely generated abelian groups.
as-functor: equivalence; no canonical inverse.
why: none
origin: native
compute: all
engines: none
formal: mathlib AddCommGroup.equiv_free_prod_directSum_zmod (essentially surjective, with prime powers) ; new for the category and the functor
needs: decomposed-abelian-groups.decomposition fg-abelian-groups.structure
test: two decompositions of V₄ are isomorphic objects. not: Aut fixing the generators equals Aut(A).
from: cap:groups.finitely-generated-abelian

### decomposed-abelian-groups.forget-to-generated-groups
kind: functor
statement: (A;I;(d_i);φ)↦(A,I,a) with a_i=φ(e_i); on morphisms the identity.
as-functor: fully faithful functor to generated-groups, whose morphisms are all homomorphisms; not essentially surjective.
why: none
origin: native
compute: all
engines: GAP: GeneratorsOfGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd)
formal: new
needs: decomposed-abelian-groups.decomposition generated-groups.generated-group
test: ℤ/2×ℤ/2 goes to V₄ with two generators. not: every finite generating family of an abelian group arises this way ((2,3) in ℤ).
from: ; the header route to groups through generated groups

### decomposed-abelian-groups.group-cell
kind: cell
statement: The composites through abelian groups (088.forget-to-groups) and through decomposed-abelian-groups.forget-to-generated-groups followed by generated-groups.forget-to-groups agree by identities.
as-functor: invertible 2-cell.
why: none
origin: derived decomposed-abelian-groups.forget-decomposition 088.forget-to-groups decomposed-abelian-groups.forget-to-generated-groups generated-groups.forget-to-groups
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: decomposed-abelian-groups.forget-decomposition decomposed-abelian-groups.forget-to-generated-groups generated-groups.forget-to-groups 088.forget-to-groups
test: both give A. not: the matrix category is a third route.
from: ; route comparison

### decomposed-abelian-groups.exponent-vector
kind: method
statement: The coordinates φ^{-1}(a)∈⊕ℤ/d_i, representatives 0≤n_i<d_i if d_i>0 and n_i∈ℤ if d_i=0; a=∏a_i^{n_i}; multiplication is addition of vectors.
as-functor: natural for decomposition-preserving maps only.
why: a discrete logarithm algorithm in A when A is given abstractly (computability).
origin: native
compute: given φ: immediate; realized in finite groups by baby-step giant-step and Pohlig–Hellman
engines: GAP: IndependentGeneratorExponents (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: exponents (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_gap.py) ; Sage: discrete_exp, discrete_log (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/additive_abelian_wrapper.py) ; Hecke: disc_log (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/AlgAssAbsOrd/PicardGroup.jl)
formal: mathlib DirectSum.component, ZMod.val (the representative 0 ≤ n < d)
needs: decomposed-abelian-groups.decomposition 012.discrete-log
test: 5=3^5 in (ℤ/7)^×. not: exponents add without reduction mod d_i.
from: m:groups:exponents m:groups:word_problem m:groups:list m:groups:tuple

### decomposed-abelian-groups.values-map
kind: comparison
statement: A homomorphism v: A→T to an abelian group T (written multiplicatively) is the same as values t_i∈T with t_i^{d_i}=1; elements then carry their values. v is injective iff the t_i are independent and t_i has order exactly d_i (infinite for d_i=0).
as-functor: 088.free-abelian lift modulo d_i.
why: none
origin: native
compute: all
engines: Sage: AbelianGroupWithValues (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/values.py)
formal: mathlib DirectSum.toAddMonoid, ZMod.lift (homomorphisms out of ⊕ℤ/d_i are families of values killed by d_i) ; new for the criterion of injectivity
needs: decomposed-abelian-groups.decomposition 088.free-abelian
test: ℤ/2×ℤ→ℚ^×,(−1,5). not: values (2,4) embed ℤ².
from: cap:groups.abelian-values m:groups:AbelianGroupMap m:groups:AbelianGroupMorphism m:groups:AdditiveAbelianGroupWrapper m:groups:AdditiveAbelianGroupWrapperElement m:groups:UnwrappingMorphism m:groups:universe m:groups:element m:groups:basis_from_generators m:groups:expand_basis

### decomposed-abelian-groups.matrix-of-homomorphism
kind: method
statement: f: A→B ↔ integer matrix (m_ji) with e_j | m_ji d_i (e_j order of b_j), entries modulo e_j; composition is matrix product.
as-functor: equivalence of categories to matrices with this congruence.
why: chosen decompositions on both sides: a homomorphism alone has no matrix (truth).
origin: native
compute: all; kernel, image, cokernel, lift by Hermite and Smith forms
engines: Hecke: kernel (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/AssociativeAlgebraLattice/Map/Basics.jl) ; Hecke: image (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/AlgAss/AlgGrp.jl) ; Hecke: cokernel (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/GrpAb/Map.jl) ; Oscar: matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Cohomology.jl) ; Sage: kernel, image (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_morphism.py)
formal: mathlib LinearMap.toMatrix (free modules) ; new for cyclic summands and entries modulo e_j
needs: decomposed-abelian-groups.decomposition matrices-r.matrix 088.equalizer 088.coequalizer
test: ℤ/2→ℤ/4 is (2). not: (1) defines ℤ/2→ℤ/4.
from: m:groups:AbelianGroupMorphism cap:groups.finitely-generated-abelian

### decomposed-abelian-groups.canonical-decompositions
kind: method
statement: Convert any decomposition to invariant-factor form or primary form with the change isomorphism; basis from a generating family.
as-functor: endofunctor on objects; the change isomorphism depends on algorithm choices.
why: none
origin: native
compute: Smith form; prime factorization of d_i for the primary form
engines: Hecke: snf (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/examples/RelNeq.jl) ; GAP: IndependentGeneratorsOfAbelianGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: basis_from_generators (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/additive_abelian_wrapper.py)
formal: mathlib AddCommGroup.equiv_directSum_zmod_of_finite, AddCommGroup.equiv_free_prod_directSum_zmod (existence of the primary form) ; lean-categories LeanCategories/Algebra/FiniteAbelian.lean (invariant factors, elementary divisors and the conversions as lists of numbers, definitions) ; new for the invariant-factor isomorphism, uniqueness and the change isomorphism
needs: decomposed-abelian-groups.decomposition fg-abelian-groups.structure
test: (4,6)→(2,12). not: (2,2,3) is an invariant-factor list.
from: m:groups:as_AbelianGroup m:groups:elementary_divisors m:groups:basis_from_generators m:groups:minimal_generating_set

### decomposed-abelian-groups.subgroup-as-lattice
kind: method
statement: Subgroups of ⊕ℤ/d_i ↔ sublattices L of ℤ^I containing ⊕d_iℤ; canonical by Hermite form; intersection, sum, index, quotient A/H=ℤ^I/L, lift and retract between quotient and cover.
as-functor: isomorphism of posets Sub(A)≅{L}.
why: none
origin: native
compute: all
engines: Sage: AbelianGroup_subgroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py) ; Sage: AbelianGroupSubgroup_gap, AbelianGroupQuotient_gap (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_gap.py) ; Hecke: sub, intersect (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/AlgAssAbsOrd/Ideal.jl) ; Hecke: quo (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/AlgAss/Conversions.jl)
formal: mathlib Submodule.comapMkQRelIso (submodules of a quotient ↔ submodules above the kernel) ; new for the Hermite form and the algorithms
needs: decomposed-abelian-groups.decomposition 040.lattice
test: in ℤ/4 L=2ℤ gives 2ℤ/4. not: H inherits a subset of the generators.
from: m:groups:AbelianGroup_subgroup m:groups:AbelianGroupSubgroup_gap m:groups:AbelianGroupQuotient_gap m:groups:lift m:groups:retract m:groups:is_subgroup

### decomposed-abelian-groups.enumeration
kind: method
statement: Enumerate A by mixed radix when all d_i>0; for some d_i=0 by diagonal order on ℤ^r.
as-functor: 046.product-traversal transported by φ.
why: none
origin: derived decomposed-abelian-groups.forget-decomposition 046.product-traversal
compute: all
engines: Sage: list (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; GAP: Enumerator (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd)
formal: mathlib ZMod.fintype, finPiFinEquiv (mixed radix) ; new for the diagonal order
needs: 046.product-traversal decomposed-abelian-groups.exponent-vector
test: ℤ/2⊕ℤ/3 has 6 terms. not: the order of enumeration is additive.
from: m:groups:list

### decomposed-abelian-groups.automorphisms
kind: method
statement: Aut(A) as invertible congruence matrices, acting on elements and subgroups. For A=⊕_{i≤n}ℤ/p^{e_i}: the matrices (m_ji) with p^{e_j} | m_ji p^{e_i} form a subring R_p of M_n(ℤ), End(A) is its quotient ring by the matrices with p^{e_j} | m_ji, and a class is an automorphism iff its determinant is prime to p (Hillar–Rhea). A finite A is the sum of its p-parts and Aut(A)=∏_pAut(A_p).
as-functor: transport of 024.automorphism-group.
why: the primary form is needed for the determinant test mod p (truth); units of R_p alone do not suffice: 2 on ℤ/5 lifts to no unit of ℤ.
origin: derived decomposed-abelian-groups.forget-decomposition 024.automorphism-group
compute: finite A: generators; order formula; ℤ^n: elementary matrices and signs
engines: Sage: AbelianGroupAutomorphismGroup_gap, AbelianGroupAutomorphism (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_aut.py) ; Hecke: automorphism_group (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/EllCrv/Isomorphisms.jl)
formal: new
needs: 024.automorphism-group decomposed-abelian-groups.matrix-of-homomorphism
test: |Aut(ℤ/2⊕ℤ/4)|=8. not: Aut(A⊕B)=Aut(A)×Aut(B) in general.
from: cap:groups.abelian-dual-and-automorphisms
