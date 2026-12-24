# 088-abelian-groups: Abelian groups
objects: groups with xy=yx
morphisms: group homomorphisms
kind: both-none
paired-with: none; chosen cyclic decompositions form decomposed-abelian-groups
equality: elements: equality of the set; morphisms: on generators; isomorphism: decidable for finitely presented objects by invariant factors
forgets-to: 088.forget-to-groups 088.forget-to-commutative-monoids 088.to-modules
parallel-routes: to monoids through groups and through commutative monoids: cell 088.monoid-cell (identity components); to sets by any route: cell 088.monoid-cell

### 088.abelian-group
kind: constructor
statement: A group with commutative product; multiplicative notation; the additive copy is additive-abelian-groups.
as-functor: abelian group objects of Set; full subcategory of Grp.
why: none
origin: native
compute: all
engines: GAP: AbelianGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/basic.gd) ; Sage: AbelianGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py) ; Oscar: abelian_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/abelian_aut.jl)
formal: mathlib CommGrpCat.of
needs: 013.group 013.is-abelian
test: (ℚ_{>0},·). not: GL₂(ℚ).
from: api:088-A01 leaf:088-r01 cat:groups:Groups.Commutative m:groups:is_multiplicative

### 088.forget-to-groups
kind: functor
statement: Ab→Grp fully faithful with left adjoint 013.abelianization.
as-functor: creates limits and filtered colimits; closed under subgroups and quotients.
why: none
origin: native
compute: all
engines: none
formal: mathlib CommGrpCat.fullyFaithfulForget₂ToGrp, GrpCat.abelianizeAdj
needs: 088.abelian-group 013.group
test: unit at an abelian group is invertible. not: coproducts are preserved.
from: api:088-A01 leaf:088-r01 api:088-A03 leaf:088-r03

### 088.forget-to-commutative-monoids
kind: functor
statement: Ab→CMon fully faithful; left adjoint 021.grothendieck-group, right adjoint M↦M^×.
as-functor: creates limits and colimits.
why: none
origin: native
compute: all
engines: none
formal: mathlib CommGrpCat.forget₂CommMonAdj (the right adjoint, units), Algebra.GrothendieckAddGroup (values of the left adjoint)
needs: 088.abelian-group 021.commutative-monoid
test: units of (ℤ/8,·) as right adjoint. not: submonoids of abelian groups are groups.
from: api:088-A01 leaf:088-r01

### 088.monoid-cell
kind: cell
statement: Ab→Grp→Mon and Ab→CMon→Mon agree by identities.
as-functor: invertible 2-cell.
why: none
origin: derived 088.forget-to-groups 013.forget-to-monoids
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: 088.forget-to-groups 088.forget-to-commutative-monoids 013.forget-to-monoids 021.forget-to-monoids
test: both give the same unit. not: ring multiplication gives a third route.
from: ; route comparison

### 088.forget-to-sets
kind: functor
statement: U: Ab→Set; monadic, represented by ℤ.
as-functor: 013.forget-to-sets∘088.forget-to-groups.
why: none
origin: derived 088.forget-to-groups 013.forget-to-sets
compute: all
engines: none
formal: mathlib CommGrpCat.coyonedaObjIsoForget, CommGrpCat.forget_preservesLimits; new monadicity
needs: 013.forget-to-sets 088.forget-to-groups
test: U(A×B)=U(A)×U(B). not: U is additive.
from: api:088-A01 leaf:088-r01

### 088.to-modules
kind: functor
statement: A is a ℤ-module by n·x=x^n in a unique way; homomorphisms are ℤ-linear.
as-functor: isomorphism of categories Ab≅ℤ-Mod over Set.
why: none
origin: native
compute: all; matrices over ℤ for finitely generated
engines: none
formal: mathlib ModuleCat.forget₂AddCommGroupIsEquivalence, AddCommGroup.uniqueIntModule
needs: 088.abelian-group 013.zpow 025.forget-to-abelian-groups
test: tensor, Hom, exactness of 025 apply. not: additive maps of ℚ[i]-modules are ℚ[i]-linear.
from: api:088-A01 leaf:088-r01 api:014-A01 leaf:014-r01

### 088.biproduct
kind: universal
statement: Finite products with injections are coproducts; ⊕A_i⊆∏A_i finitely supported for any index set; mediator (a_i)↦∏h_i(a_i).
as-functor: Ab is additive with exact filtered colimits.
why: finitely many factors for ⊕=∏ (truth).
origin: derived 088.forget-to-commutative-monoids 021.biproduct
compute: all
engines: GAP: DirectProduct (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd) ; Oscar: direct_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Cohomology.jl)
formal: mathlib AddCommGrpCat.biprodIsoProd (two summands), DirectSum.toAddMonoid (any family)
needs: 021.biproduct 088.to-modules 088.forget-to-commutative-monoids
test: ℤ/2⊕ℤ/3≅ℤ/6. not: it is the coproduct in Grp.
from: api:088-A02 leaf:088-r02 api:013-A05 leaf:013-r05

### 088.equalizer
kind: universal
statement: eq(f,g)=ker(fg^{-1}), i.e. ker(f−g).
as-functor: right adjoint of constants; fg^{-1} is a homomorphism by commutativity.
why: finitely generated source, target with presentation for generators (computability).
origin: derived 088.forget-to-groups 013.limit
compute: integer kernel by Hermite form
engines: Hecke: kernel (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/AssociativeAlgebraLattice/Map/Basics.jl) ; Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Cohomology.jl)
formal: mathlib AddCommGrpCat.kernelIsLimit (the kernel of one map; the equalizer of f and g is the kernel of f − g)
needs: 013.limit 088.hom-group 088.forget-to-groups
test: eq(1,−1 on ℤ)=0. not: fg^{-1} is a homomorphism in all groups.
from: api:088-A05 leaf:088-r05

### 088.coequalizer
kind: universal
statement: coeq(f,g)=B/im(fg^{-1}); cokernel B/im f; Ab is abelian: im=coim, monos are kernels.
as-functor: left adjoint of constants.
why: finitely presented for normal forms (computability).
origin: derived 088.forget-to-groups 013.colimit
compute: Smith form of the relation matrix
engines: Hecke: cokernel (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/GrpAb/Map.jl) ; Oscar: quo (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Brueckner.jl)
formal: mathlib AddCommGrpCat.cokernelIsColimit
needs: 013.colimit 088.hom-group 088.forget-to-groups
test: coeq(3,1: ℤ→ℤ)=ℤ/2. not: coker preserves monomorphisms.
from: api:088-A04 leaf:088-r04

### 088.colimit
kind: theorem
statement: colim A_i=⊕A_i/⟨a−A(u)a⟩; filtered colimits exact; tensor preserves colimits.
as-functor: left adjoint of the diagonal.
why: none
origin: native
compute: finite diagrams of finitely presented groups; filtered by stages
engines: none
formal: mathlib AddCommGrpCat.Colimits.colimitCoconeIsColimit
needs: 088.biproduct 088.coequalizer
test: colim(ℤ→^2ℤ→^2⋯)=ℤ[1/2]. not: infinite limits are exact.
from: api:088-A04 leaf:088-r04

### 088.free-abelian
kind: functor
statement: F_Ab(S)=ℤ^{(S)}; unit s↦e_s; extension a: v↦∏a(s)^{v(s)}; F_Ab=F_Grp^{ab}=(F_CMon)^{gp}.
as-functor: left adjoint of 088.forget-to-sets.
why: none
origin: derived 088.forget-to-groups 013.free-adjunction
compute: all S with decidable equality, sparse vectors
engines: GAP: FreeAbelianGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/basic.gd) ; Oscar: free_abelian_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/group_constructors.jl)
formal: mathlib AddCommGrpCat.adj ; FreeAddCommGroup.lift
needs: 013.free-group 013.abelianization 001.finitely-supported-functions 088.forget-to-groups
test: ℤ^{(P)}≅(ℚ_{>0},·) for P the primes. not: ℤ^S is free for infinite S.
from: api:088-A03 leaf:088-r03 op:groups:Groups.Commutative.free op:groups:Groups.free

### 088.hom-group
kind: functor
statement: Hom(A,B) with pointwise product; bilinear composition; End(A) a ring.
as-functor: Ab^op×Ab→Ab, closed structure with ⊗ of 025.
why: none
origin: derived 088.forget-to-commutative-monoids 021.hom-monoid
compute: finitely generated A: matrices of images modulo relations
engines: Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Cohomology.jl) ; Hecke: hom (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/AlgAss/AlgCyc.jl)
formal: mathlib MonoidHom.mul_apply
needs: 021.hom-monoid 088.forget-to-commutative-monoids
test: Hom(ℤ/m,ℤ/n)≅ℤ/gcd(m,n). not: Hom(ℚ/ℤ,ℤ)≠0.
from: ; Mathlib AddMonoidHom.instAddCommGroup

### 088.torsion-subgroup
kind: functor
statement: Tors(A)={a: a^n=1 for some n≥1}=⊕_pA[p^∞]; A[n]=ker(n); A/Tors(A) torsion-free.
as-functor: right adjoint of the inclusion of torsion groups; subfunctor of id.
why: finitely generated for splitting: ∏_pℤ/p has nonsplit torsion (truth); presentation for computation (computability).
origin: native
compute: finitely generated by Smith form
engines: GAP: Omega (https://github.com/gap-system/gap/blob/v4.14.0/grp/classic.gd) ; GAP polycyclic: TorsionSubgroup (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/pcpgrp/torsion.gd) ; Sage: torsion_subgroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py) ; Hecke: torsion_subgroup, primary_part (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/GrpAb/GrpAbFinGen.jl)
formal: mathlib CommGroup.torsion
needs: 088.abelian-group 013.torsion
test: Tors(ℚ/ℤ)=ℚ/ℤ. not: A≅Tors(A)⊕A/Tors(A) always.
from: m:groups:torsion_subgroup

### 088.divisible
kind: decision
statement: A is divisible iff A→^nA is surjective for n≥1, iff injective in Ab (Baer); structure ℚ^{(I)}⊕⊕_p ℤ[p^∞]^{(I_p)}; each A embeds in a divisible group.
as-functor: injective objects.
why: none
origin: native
compute: finitely generated: only 0
engines: none
formal: mathlib AddCommGrpCat.injective_of_isDivisibleBy
needs: 088.abelian-group 088.torsion-subgroup
test: ℚ/ℤ is divisible. not: ℤ is.
from: ; Mathlib/Algebra/Category/Grp/Injective.lean

### 088.characters
kind: functor
statement: A^∨=Hom(A,ℂ^×); exact; for finite A: A≅A^{∨∨} naturally and A≅A^∨ non-naturally; annihilators H^⊥, (A/H)^∨=H^⊥. Values are in roots of unity for torsion A; the group ℚ/ℤ may replace ℂ^×.
as-functor: Ab^op→Ab.
why: finite A for the double dual: ℤ^∨=ℂ^× and Hom(ℂ^×,ℂ^×) is uncountable; Pontryagin duality for infinite A uses S¹ and continuous characters (truth).
origin: native
compute: finite: exponent vectors with ζ_e
engines: Sage: dual_group (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py) ; Hecke: dual (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/GrpAb/Dual.jl) ; GAP: CharacterTable (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd)
formal: mathlib AddChar.doubleDualEquiv
needs: 088.hom-group 088.roots-of-unity
test: (ℤ/n)^∨≅μ_n. not: A^∨≅A canonically.
from: m:groups:dual_group m:groups:gens_orders cap:groups.abelian-dual-and-automorphisms

### 088.roots-of-unity
kind: constructor
statement: S¹={z: |z|=1}≅ℝ/ℤ by t↦e^{2πit}; μ_∞≅ℚ/ℤ, μ_n≅ℤ/n by choice of generator; {±1}; the additive group iB of purely imaginary elements for an ordered base B, iB≅B.
as-functor: subgroups of units functors; μ_n: CRing→Ab, R↦{x^n=1}.
why: exact representation of the argument t in ℚ or a field with decidable equality for computation (computability).
origin: native
compute: μ_∞ with t∈ℚ/ℤ; S¹ over computable real fields as pairs
engines: Sage: UnitCircleGroup, RootsOfUnityGroup, SignGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/misc_gps/argument_groups.py) ; Sage: ImaginaryGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/misc_gps/imaginary_groups.py)
formal: mathlib Circle ; rootsOfUnity
needs: 012.units 088.abelian-group
test: e(1/2)e(1/3)=e(5/6). not: μ_n(ℚ) has order n for n=3.
from: cap:groups.argument-and-imaginary

### 088.tensor-and-ext
kind: comparison
statement: ⊗, Hom, Tor, Ext of ℤ-modules transported by 088.to-modules; Ext^1(C,A) classifies abelian extensions; Ext^i=Tor_i=0 for i≥2.
as-functor: 025 applied to R=ℤ.
why: none
origin: derived 088.to-modules 025.tensor
compute: finitely generated
engines: Hecke: tensor_product (https://github.com/thofma/Hecke.jl/blob/5b51e916e012/src/GrpAb/ChainComplex.jl) ; Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/group_characters.jl)
formal: mathlib TensorProduct, CategoryTheory.Tor, CategoryTheory.Abelian.Ext (for modules over ℤ); new the vanishing for i ≥ 2 and the classification of extensions
needs: 088.to-modules 025.tensor
test: ℤ/4⊗ℤ/6=ℤ/2. not: ℚ/ℤ⊗ℚ/ℤ≠0.
from: ; owner is 025-modules-r

### 088.rationals-mod-n
kind: constructor
statement: For n ∈ ℚ, n ≥ 0, the group ℚ/nℤ, written additively. n = 0: ℚ. For n > 0: each class has exactly one representative in [0,n); the class of r has order the denominator of r/n; for m ≥ 1 the equation my = x has exactly the m solutions (r+nj)/m, 0 ≤ j < m; x ↦ x/n is an isomorphism ℚ/nℤ ≅ ℚ/ℤ = ⊕_pℤ[1/p]/ℤ, the torsion subgroup of ℝ/ℤ and an injective cogenerator of Ab. For n/m ∈ ℤ, m > 0, the projection ℚ/nℤ → ℚ/mℤ has kernel cyclic of order n/m for n > 0.
as-functor: Functor from ℚ_{≥0} ordered by n → m iff n ∈ ℤm to Ab; value group of bilinear forms (n = 1) and of quadratic forms (n = 2) on finite abelian groups.
why: n rational: for irrational n, nℤ is not contained in ℚ; m solutions need n > 0, for n = 0 there is one
origin: native
compute: exact arithmetic of rationals; for n > 0 enumeration by order and then by numerator
engines: Sage: QmodnZ, QmodnZ_Element.{lift, additive_order, division_by} (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/qmodnz.py)
formal: mathlib AddCircle, AddCircle.equivIco, AddCircle.addOrderOf_div_of_gcd_eq_one, AddCircle.equivAddCircle (for the field ℚ and period n)
needs: 088.torsion-subgroup 088.divisible 088.roots-of-unity
test: the class of 1/3 has order 6 in ℚ/2ℤ. not: it has order 3 there.
from: m:groups:rationals_mod_n
