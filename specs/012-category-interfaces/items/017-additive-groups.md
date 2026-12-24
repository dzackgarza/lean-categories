# 017-additive-groups: Additive groups
objects: additive monoids with −x such that x+(−x)=0=(−x)+x; commutativity is not assumed
morphisms: maps preserving +; they preserve 0 and −
kind: both-none
paired-with: none; equivalent to 013-groups; the commutative ones are additive-abelian-groups
equality: as in 013-groups
forgets-to: 017.forget-to-additive-monoids 017.multiplicative
parallel-routes: to monoids through additive monoids and through groups: cell 017.route-cell; to sets by either route: cell 017.carrier-cell (identity components)

### 017.additive-group
kind: constructor
statement: (X,+,0,−); 0 and − are determined by +.
as-functor: object part.
why: none
origin: native
compute: finite tables
engines: Sage: AdditiveGroups (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_groups.py)
formal: mathlib AddGrpCat
needs: 016.additive-monoid 013.group
test: (ℝ[x],+). not: (ℕ,+).
from: api:017-A01 leaf:017-r01 cat:additive_groups:AdditiveGroups cat:additive_groups:AdditiveGroups.Finite

### 017.forget-to-additive-monoids
kind: functor
statement: (X,+,0,−)↦(X,+,0); fully faithful.
as-functor: AddGrp→AddMon with left adjoint group completion and right adjoint negatable elements.
why: none
origin: derived 017.multiplicative 013.forget-to-monoids
compute: all
engines: none
formal: mathlib AddGrpCat.hasForgetToAddMonCat
needs: 017.additive-group 017.multiplicative 013.forget-to-monoids 016.additive-monoid
test: an additive monoid map between additive groups preserves −. not: it is essentially surjective.
from: api:017-A02 leaf:017-r02

### 017.multiplicative
kind: functor
statement: A↦Mult(A) with xy=x+y, x^{-1}=−x.
as-functor: isomorphism of categories AddGrp≅Grp, inverse Additive.
why: none
origin: native
compute: identity on data
engines: Sage: GroupExp (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/group_exp.py)
formal: mathlib groupAddGroupEquivalence
needs: 017.additive-group 013.group
test: Mult(ℤ)=F_Grp(1). not: Mult(ℝ,+)=(ℝ^×,·).
from: api:017-A02 leaf:017-r02 api:017-A07 leaf:017-r07

### 017.route-cell
kind: cell
statement: Mult∘(AddGrp→AddMon)=(Grp→Mon)∘Mult.
as-functor: identity 2-cell of functors AddGrp→Mon.
why: none
origin: derived 017.multiplicative 013.forget-to-monoids
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: 017.multiplicative 017.forget-to-additive-monoids 016.multiplicative 013.forget-to-monoids
test: units agree. not: for a ring the multiplicative monoid is this composite.
from: api:017-A03 leaf:017-r03

### 017.carrier-cell
kind: cell
statement: The two functors AddGrp→Set, through additive monoids and through groups, with component U(A)→U(Mult A), x↦x, an isomorphism of sets natural in A.
as-functor: invertible 2-cell; pasting of 017.route-cell with 014.carrier-cell.
why: none
origin: derived 017.multiplicative 013.forget-to-sets
compute: all
engines: none
formal: mathlib Multiplicative.ofAdd
needs: 017.multiplicative 017.route-cell 013.forget-to-sets 014.carrier-cell
test: component at ℤ/3 sends 2 to 2. not: the family x↦−x is this cell (it is a different automorphism of the functor).
from: api:017-A03 leaf:017-r03

### 017.neg
kind: method
statement: −: U(A)→U(A); x−y=x+(−y).
as-functor: 013.inverse after 017.multiplicative.
why: none
origin: derived 017.multiplicative 013.inverse
compute: all
engines: GAP: AdditiveInverse (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd)
formal: mathlib toMul_neg
needs: 013.inverse 017.multiplicative
test: −(x+y)=−y−x. not: − is a homomorphism for noncommutative A.
from: api:017-A02 leaf:017-r02

### 017.integer-multiple
kind: method
statement: n·x for n∈ℤ; ℤ→A, 1↦x the unique homomorphism.
as-functor: 013.zpow after 017.multiplicative.
why: none
origin: derived 017.multiplicative 013.zpow
compute: all
engines: Sage: multiple (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/generic.py)
formal: mathlib zmultiplesHom
needs: 013.zpow 017.multiplicative
test: (−2)·3=−6 in ℤ. not: n(x+y)=nx+ny without commutativity.
from: api:017-A04 leaf:017-r04

### 017.residue-groups
kind: constructor
statement: (ℤ/n,+) for n≥0 as cokernel of n: ℤ→ℤ; ℤ/0=ℤ; projection ℤ→ℤ/n; maps ℤ/n→ℤ/m by 1↦a with m|na.
as-functor: from (ℕ, divisibility)^op→ quotients of ℤ.
why: none
origin: native
compute: all
engines: Sage: AdditiveAbelianGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/additive_abelian_group.py) ; GAP: ZmodnZ (https://github.com/gap-system/gap/blob/v4.14.0/lib/zmodnz.gd)
formal: mathlib Int.quotientZMultiplesNatEquivZMod
needs: 013.quotient 017.multiplicative
test: |ℤ/12|=12. not: ℤ/4→ℤ/6 by 1↦1 is defined.
from: api:017-A05 leaf:017-r05 api:013-A06 leaf:013-r06

### 017.derived-interface
kind: comparison
statement: All items of 013-groups and 040-subobjects-groups transported: products, kernels, quotients by normal subgroups, free additive group, abelianization, cosets x+H, order, additive order of elements.
as-functor: composition with 017.multiplicative.
why: none
origin: derived 017.multiplicative 013.free-adjunction
compute: as 013
engines: Sage: additive_order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/additive_abelian/qmodnz_element.py)
formal: mathlib FreeAddGroup.lift, QuotientAddGroup.lift, AddMonoidHom.ker, Group.Abelianization (additive forms of the declarations cited in 013 and 040)
needs: 017.multiplicative 013.free-adjunction 013.limit 013.quotient 040.cosets
test: additive order of 4 in ℤ/6 is 3. not: the free additive group on 2 letters is ℤ².
from: api:017-A06 leaf:017-r06 api:017-A07 leaf:017-r07
