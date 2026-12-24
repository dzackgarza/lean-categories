# fg-abelian-groups: Finitely generated abelian groups
objects: abelian groups with some finite generating set
morphisms: homomorphisms
kind: existence
paired-with: decomposed-abelian-groups by decomposed-abelian-groups.forget-decomposition; the isomorphism with ℤ^r⊕⊕ℤ/d_i exists and is not natural
equality: elements: decidable from a presentation; isomorphism: decidable by fg-abelian-groups.invariants
forgets-to: fg-abelian-groups.forget-to-abelian-groups
parallel-routes: none

### fg-abelian-groups.forget-to-abelian-groups
kind: functor
statement: full subcategory of Ab closed under subgroups, quotients, extensions, finite sums; the Noetherian objects.
as-functor: replete inclusion, exact.
why: none
origin: native
compute: all
engines: none
formal: mathlib AddGroup.FG, AddGroup.fg_of_surjective, CategoryTheory.ObjectProperty.ι, CategoryTheory.IsNoetherianObject (the property, quotients, the inclusion, Noetherian objects) ; new for the full subcategory, for extensions and for the comparison with Noetherian objects
needs: 088.abelian-group 010.finitely-generated
test: subgroups of ℤ^n are in it. not: ℚ is.
from: cap:groups.finitely-generated-abelian

### fg-abelian-groups.structure
kind: theorem
statement: A≅ℤ^r⊕ℤ/d_1⊕⋯⊕ℤ/d_k with 1<d_1|⋯|d_k; r and the d_i are unique; equivalently prime powers.
as-functor: a bijection between isomorphism classes and tuples; no functorial choice of the isomorphism.
why: finitely generated: ℚ and ∏ℤ have no such form (truth).
origin: native
compute: Smith form of any presentation
engines: GAP: AbelianInvariants (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; Hecke: snf (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/examples/RelNeq.jl) ; Sage: AdditiveAbelianGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/additive_abelian_group.py)
formal: mathlib AddCommGroup.equiv_free_prod_directSum_zmod (existence of the prime power form) ; lean-categories LeanCategories/Algebra/FiniteAbelian.lean:29 (FiniteAbelianType and toElementaryDivisors: invariant factors as data for finite groups and their conversion) ; new for uniqueness and for existence of the invariant factor form
needs: fg-abelian-groups.forget-to-abelian-groups matrices-r.smith-form
test: ℤ²/⟨(2,0),(0,3)⟩≅ℤ/6. not: A splits canonically off its torsion.
from: m:groups:invariants

### fg-abelian-groups.invariants
kind: method
statement: rank r(A)=dim A⊗ℚ, invariant factors, elementary divisors, exponent, order ∏d_i if r=0; rank and minimal number of generators d(A)=r+k.
as-functor: Core→ℕ, multisets; d(A)=max_p dim A/pA.
why: none
origin: native
compute: from any presentation
engines: GAP: AbelianInvariants (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; GAP: AbelianRank (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: invariants, elementary_divisors (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py) ; Hecke: elementary_divisors (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/FiniteRings/Ring.jl)
formal: mathlib Module.finrank
needs: fg-abelian-groups.structure
test: ℤ/2⊕ℤ/4: factors (2,4). not: d(A) is additive on exact sequences.
from: m:groups:invariants m:groups:elementary_divisors

### fg-abelian-groups.isomorphism-decision
kind: decision
statement: A≅B iff the invariants agree; the isomorphism is then given by two decompositions.
as-functor: Core.
why: none
origin: native
compute: all presentations
engines: Sage: is_isomorphic (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Hecke: is_isomorphic (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/AlgAss/AlgCyc.jl)
formal: new
needs: fg-abelian-groups.invariants
test: ℤ/2⊕ℤ/6≅ℤ/2⊕ℤ/2⊕ℤ/3. not: ℤ/4≅V₄.
from: ; consequence of .structure

### fg-abelian-groups.subgroup-counts
kind: method
statement: For finite A: the number of subgroups with given type and cotype (Hall polynomials, prime by prime), the total number of subgroups, and |Aut(A)|.
as-functor: invariants on Core of finite objects.
why: finite A (truth: ℤ has infinitely many subgroups).
origin: native
compute: formulas by primes; enumeration by Hermite forms
engines: Sage: number_of_subgroups (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py) ; Hecke: subgroups (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/Grp/GenGrp.jl) ; GAP: SubgroupsSolvableGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppclat.gd)
formal: new
needs: fg-abelian-groups.invariants 040.subgroup-classes
test: (ℤ/2)² has 5 subgroups. not: ℤ/p² has p+1 subgroups of order p.
from: m:groups:number_of_subgroups m:groups:subgroup_reduced

### fg-abelian-groups.elementary-decisions
kind: decision
statement: Is A finite, cyclic, elementary abelian (pA=0 for a prime p), a p-group, torsion-free, trivial.
as-functor: read from fg-abelian-groups.invariants.
why: none
origin: native
compute: all
engines: GAP: IsElementaryAbelian (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; Sage: is_elementary_abelian, is_cyclic (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Hecke: is_cyclic (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/examples/Miho.jl)
formal: mathlib IsCyclic
needs: fg-abelian-groups.invariants
test: (ℤ/3)² is elementary abelian. not: ℤ/9 is.
from: m:groups:is_elementary_abelian

### fg-abelian-groups.hopfian
kind: theorem
statement: Surjective endomorphisms of A are automorphisms; ascending chains of subgroups stop; Hom(A,B) is finitely generated; d(B)≤d(A) for subgroups B.
as-functor: properties of the subcategory.
why: finitely generated: multiplication by 2 on ℚ/ℤ is surjective and not injective (truth).
origin: native
compute: none needed
engines: none
formal: mathlib OrzechProperty.injective_of_surjective_endomorphism, monotone_stabilizes_iff_noetherian, isNoetherian_linearMap (over any commutative Noetherian ring, used for ℤ) ; new for the bound d(B) ≤ d(A)
needs: fg-abelian-groups.structure
test: a surjection ℤ²→ℤ² is invertible. not: injective endomorphisms are (2 on ℤ).
from: ; Noetherian modules
