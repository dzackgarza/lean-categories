# 016-additive-monoids: Additive monoids
objects: additive semigroups with an element 0, 0+x=x=x+0
morphisms: maps preserving + and 0
kind: both-none
paired-with: none; equivalent to 012-monoids
equality: as in 012-monoids
forgets-to: 016.forget-to-additive-semigroups 016.multiplicative
parallel-routes: to semigroups through additive semigroups and through monoids: cell 016.route-cell (identity components)

### 016.additive-monoid
kind: constructor
statement: (X,+,0); 0 is determined by +. Example A^S with pointwise + for a set S.
as-functor: object part.
why: none
origin: native
compute: finite tables
engines: Sage: AdditiveMonoids (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_monoids.py) ; GAP: AdditiveMagmaWithZeroByGenerators (https://github.com/gap-system/gap/blob/v4.14.0/lib/addmagma.gd)
formal: mathlib AddMonCat
needs: 015.additive-semigroup 012.monoid
test: (ℕ,+,0). not: (ℕ,+,1).
from: api:016-A01 leaf:016-r01 cat:additive_monoids:AdditiveMonoids

### 016.forget-to-additive-semigroups
kind: functor
statement: forget 0; with composite functors to additive magmas and sets.
as-functor: faithful, not full.
why: none
origin: derived 016.multiplicative 012.forget-to-semigroups
compute: all
engines: none
formal: mathlib MonCat.hasForgetToSemigroup (additive version by to_additive)
needs: 016.additive-monoid 016.multiplicative 012.forget-to-semigroups 015.additive-semigroup
test: creates limits. not: a map preserving + between additive monoids preserves 0.
from: api:016-A02 leaf:016-r02

### 016.multiplicative
kind: functor
statement: (X,+,0)↦(X,·,1), 1=0.
as-functor: isomorphism of categories AddMon≅Mon with inverse Additive.
why: none
origin: native
compute: identity on data
engines: Sage: GroupExp (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/group_exp.py)
formal: mathlib AddMonCat.equivalence
needs: 016.additive-monoid 012.monoid
test: 1 of Mult(ℕ,+) is 0. not: it sends (ℕ,+) to (ℕ,·).
from: api:016-A06 leaf:016-r06 api:016-A02 leaf:016-r02

### 016.route-cell
kind: cell
statement: Mult∘(AddMon→AddSemigrp)=(Mon→Semigrp)∘Mult.
as-functor: identity 2-cell.
why: none
origin: derived 016.multiplicative 012.forget-to-semigroups
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: 016.multiplicative 016.forget-to-additive-semigroups 015.multiplicative 012.forget-to-semigroups
test: both forget the unit. not: they differ by a sign.
from: ; route comparison

### 016.zero
kind: method
statement: 0_A∈U(A), preserved by homomorphisms.
as-functor: 012.one after 016.multiplicative; lift to pointed sets.
why: none
origin: derived 016.multiplicative 012.one
compute: all
engines: GAP: Zero (https://github.com/gap-system/gap/blob/v4.14.0/lib/addmagma.gd) ; Sage: zero (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_magmas.py)
formal: mathlib AddMonoidHom.map_zero
needs: 012.one 016.multiplicative
test: 0 of A×B is (0,0). not: 0 is absorbing for +.
from: api:016-A02 leaf:016-r02

### 016.sum
kind: method
statement: x_1+⋯+x_n for a list, 0 for the empty list; n·x for n∈ℕ with 0·x=0, (m+n)x=mx+nx.
as-functor: 012.fold and 012.power after 016.multiplicative.
why: finite list (truth).
origin: derived 016.multiplicative 012.fold
compute: n−1 additions; O(log n) for multiples
engines: GAP: Sum (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; Sage: sum (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_monoids.py) ; Sage: multiple (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/generic.py)
formal: mathlib multiplesHom
needs: 012.fold 012.power 016.multiplicative
test: 5·2=10. not: n(x+y)=nx+ny in each additive monoid.
from: api:016-A04 leaf:016-r04 api:016-A03 leaf:016-r03 op:additive_monoids:AdditiveMonoids.ParentMethods.sum

### 016.progression
kind: map
statement: For an additive monoid M and a,d∈M the progression is the sequence ℕ→M, k↦a+kd; its finite section of length n is the restriction to [n]. In an additive group the first two terms determine it, with d=−x_0+x_1 (equal to x_1−x_0 if M is commutative); there it extends to ℤ→M. For a semiring the notation with one written term a uses d=1. A homomorphism f maps the progression (a,d) to (f(a),f(d)); multiplication by an integer c≥0 in a commutative M maps (a,d) to (ca,cd). The set of values is the image of the sequence, and the sequence need not be injective.
as-functor: M×M→Hom(ℕ,M), natural in M.
why: a group for d=−x_0+x_1: in a general monoid x_0+d=x_1 can have no solution or several.
origin: derived 016.sum
compute: k repeated additions or a multiple by doubling; for M=ℤ membership is a congruence and an inequality
engines: Sage: srange (https://github.com/sagemath/sage/blob/10.9/src/sage/arith/srange.pyx)
formal: new multiplesHom
needs: 016.sum 016.additive-monoid 001.map
test: 2,5,8,… has the value 302 at k=100, and 0,2,4,… in ℤ/6 has 3 different values. not: 1,2,4 are the first three terms of a progression in ℤ.
from: ; lean-categories #199 lean-categories #262

### 016.derived-interface
kind: comparison
statement: All items of 012-monoids transported: free additive monoid (lists), adjunctions, products, equalizers, coproducts, submonoids, congruences, localization, negatable elements (additive units), endomorphisms.
as-functor: composition with 016.multiplicative.
why: none
origin: derived 016.multiplicative 012.free-adjunction
compute: as 012
engines: none
formal: mathlib FreeAddMonoid.lift, AddSubmonoid, AddCon.lift, AddLocalization, AddUnits, AddMonoid.End (additive versions by to_additive of the declarations cited in 012)
needs: 016.multiplicative 012.free-adjunction 012.limit 012.coproduct 012.units 012.submonoid
test: a+b and b+a are different in the free additive monoid on {a,b}. not: the free additive monoid on 2 letters is ℕ².
from: api:016-A05 leaf:016-r05 api:016-A06 leaf:016-r06
