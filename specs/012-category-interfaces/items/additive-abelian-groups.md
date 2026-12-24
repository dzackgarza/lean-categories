# additive-abelian-groups: Additive abelian groups
objects: additive groups with x+y=y+x
morphisms: additive maps
kind: both-none
paired-with: none; equivalent to 088-abelian-groups and to ℤ-modules
equality: as in 088-abelian-groups
forgets-to: additive-abelian-groups.forget-to-additive-groups additive-abelian-groups.forget-to-additive-commutative-monoids additive-abelian-groups.multiplicative additive-abelian-groups.integer-modules
parallel-routes: to additive monoids through additive groups and through additive commutative monoids: cell additive-abelian-groups.route-cell; to abelian groups of modules: cell additive-abelian-groups.integer-modules (natural isomorphism)

### additive-abelian-groups.additive-abelian-group
kind: constructor
statement: (X,+,0,−) commutative.
as-functor: object part.
why: none
origin: native
compute: all
engines: Sage: AdditiveAbelianGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/additive_abelian_group.py) ; Sage: CommutativeAdditiveGroups (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/commutative_additive_groups.py)
formal: mathlib AddCommGrpCat
needs: 017.additive-group 018.additive-commutative-monoid
test: (ℤ/2)[x]. not: S₃ written additively.
from: cat:commutative_additive_groups:CommutativeAdditiveGroups cat:commutative_additive_groups:CommutativeAdditiveGroups.CartesianProducts api:017-A05 leaf:017-r05

### additive-abelian-groups.forget-to-additive-groups
kind: functor
statement: full inclusion, reflective by abelianization.
as-functor: 088.forget-to-groups after additive-abelian-groups.multiplicative.
why: none
origin: derived additive-abelian-groups.multiplicative 088.forget-to-groups
compute: all
engines: none
formal: mathlib AddCommGrpCat.fullyFaithfulForget₂ToAddGrp ; new for the additive reflection (GrpCat.abelianize is the multiplicative one)
needs: additive-abelian-groups.additive-abelian-group additive-abelian-groups.multiplicative 088.forget-to-groups 017.additive-group
test: maps are the same. not: coproducts agree.
from: ; Mathlib/Algebra/Category/Grp/Basic.lean

### additive-abelian-groups.forget-to-additive-commutative-monoids
kind: functor
statement: full inclusion with left adjoint group completion and right adjoint negatable elements.
as-functor: 088.forget-to-commutative-monoids after additive-abelian-groups.multiplicative.
why: none
origin: derived additive-abelian-groups.multiplicative 088.forget-to-commutative-monoids
compute: all
engines: none
formal: mathlib Algebra.GrothendieckAddGroup, Algebra.GrothendieckAddGroup.lift (the group completion and its universal property) ; new for the functor and the right adjoint in additive form (CommGrpCat.forget₂CommMonAdj is the multiplicative one)
needs: additive-abelian-groups.additive-abelian-group additive-abelian-groups.multiplicative 088.forget-to-commutative-monoids 018.additive-commutative-monoid
test: ℕ completes to ℤ. not: each additive commutative monoid is cancellative.
from: ; route used by rings

### additive-abelian-groups.multiplicative
kind: functor
statement: A↦Mult(A).
as-functor: isomorphism of categories AddAb≅Ab.
why: none
origin: native
compute: identity on data
engines: Sage: GroupExp (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/group_exp.py)
formal: mathlib commGroupAddCommGroupEquivalence
needs: additive-abelian-groups.additive-abelian-group 088.abelian-group
test: Mult sends n·x to x^n. not: Mult of a ring's additive group is its unit group.
from: m:groups:GroupExp api:088-A01 leaf:088-r01

### additive-abelian-groups.route-cell
kind: cell
statement: AddAb→AddGrp→AddMon equals AddAb→AddCMon→AddMon.
as-functor: identity 2-cell.
why: none
origin: derived additive-abelian-groups.forget-to-additive-groups 017.forget-to-additive-monoids
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: additive-abelian-groups.forget-to-additive-groups additive-abelian-groups.forget-to-additive-commutative-monoids 017.forget-to-additive-monoids 018.forget-to-additive-monoids
test: equal on ℤ. not: they differ on torsion groups.
from: ; route comparison

### additive-abelian-groups.integer-modules
kind: functor
statement: A with n·a is a ℤ-module; inverse 025.forget-to-abelian-groups for R=ℤ; both composites are identities.
as-functor: isomorphism of categories AddAb≅ℤ-Mod.
why: none
origin: derived additive-abelian-groups.multiplicative 088.to-modules
compute: all
engines: none
formal: mathlib AddCommGroup.uniqueIntModule, ModuleCat.forget₂_addCommGrp_essSurj, ModuleCat.forget₂_addCommGroup_full
needs: additive-abelian-groups.additive-abelian-group 017.integer-multiple 025.forget-to-abelian-groups
test: a ring map ℤ→End(A) is unique. not: A has a unique ℤ[i]-module structure.
from: api:017-A05 leaf:017-r05

### additive-abelian-groups.derived-interface
kind: comparison
statement: Biproduct, kernel, cokernel, colimits, free ℤ^{(S)}, Hom, ⊗, torsion, divisible, characters: all of 088 and of 025 at R=ℤ; f−g is a homomorphism, eq(f,g)=ker(f−g).
as-functor: composition with additive-abelian-groups.multiplicative or additive-abelian-groups.integer-modules; the two transports agree by the identity x^n=n·x.
why: none
origin: derived additive-abelian-groups.multiplicative 088.biproduct
compute: as 088
engines: Sage: additive_order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/qmodnz_element.py)
formal: mathlib AddCommGrpCat.biprodIsoProd, AddCommGrpCat.instAbelian, AddCommGrpCat.kernelIsoKer, AddCommGrpCat.cokernelIsoQuotient, AddCommGrpCat.adj ; new for the agreement of the two transports
needs: additive-abelian-groups.multiplicative 088.biproduct 088.equalizer 088.coequalizer 088.free-abelian
test: order of (1,1) in ℤ/2⊕ℤ/3 is 6. not: additive maps ℚ→ℤ can be nonzero.
from: cap:groups.additive-abelian op:commutative_additive_groups:CommutativeAdditiveGroups.CartesianProducts.ElementMethods.additive_order
