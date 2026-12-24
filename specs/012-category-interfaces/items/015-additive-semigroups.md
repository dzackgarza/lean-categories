# 015-additive-semigroups: Additive semigroups
objects: additive magmas with (x+y)+z=x+(y+z)
morphisms: maps preserving +
kind: both-none
paired-with: none; equivalent to 011-semigroups
equality: as in 011-semigroups
forgets-to: 015.forget-to-additive-magmas 015.multiplicative
parallel-routes: to magmas through additive magmas and through semigroups: cell 015.route-cell (identity components)

### 015.additive-semigroup
kind: constructor
statement: (X,+) with + associative.
as-functor: object part, full subcategory of additive magmas.
why: none
origin: native
compute: finite tables checked
engines: Sage: AdditiveSemigroups (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_semigroups.py)
formal: mathlib AddSemigrp
needs: 014.additive-magma 011.semigroup
test: (ℤ_{>0},+). not: (ℤ,−).
from: api:015-A01 leaf:015-r01 cat:additive_semigroups:AdditiveSemigroups

### 015.forget-to-additive-magmas
kind: functor
statement: inclusion in additive magmas; fully faithful, replete, reflective.
as-functor: preimage of 011.forget-to-magmas.
why: none
origin: derived 015.multiplicative 011.forget-to-magmas
compute: all
engines: none
formal: mathlib AddSemigrp
needs: 015.additive-semigroup 011.forget-to-magmas 015.multiplicative
test: it keeps +. not: it preserves coproducts.
from: api:015-A02 leaf:015-r02

### 015.multiplicative
kind: functor
statement: (X,+)↦(X,·), x·y=x+y.
as-functor: isomorphism of categories AddSemigrp≅Semigrp, restriction of 014.multiplicative.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib Multiplicative.semigroup
needs: 015.additive-semigroup 014.multiplicative
test: inverse is Additive. not: it reverses products.
from: api:015-A05 leaf:015-r05

### 015.route-cell
kind: cell
statement: Mult∘(AddSemigrp→AddMag)=(Semigrp→Mag)∘Mult.
as-functor: identity 2-cell of functors AddSemigrp→Mag.
why: none
origin: derived 015.multiplicative 011.forget-to-magmas
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: 015.multiplicative 015.forget-to-additive-magmas 014.multiplicative 011.forget-to-magmas
test: both give (X,·). not: a semiring gives a third route from its product.
from: ; route comparison

### 015.fold
kind: method
statement: x_1+⋯+x_n for a nonempty list; positive multiples n·x.
as-functor: counit of the free additive semigroup adjunction, 011.fold after 015.multiplicative.
why: nonempty list: there is no zero (truth).
origin: derived 015.multiplicative 011.fold
compute: all
engines: GAP: Sum (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd)
formal: mathlib FreeAddSemigroup.lift
needs: 011.fold 015.multiplicative
test: 3·2=6. not: the empty sum exists in (ℤ_{>0},+).
from: api:015-A03 leaf:015-r03

### 015.derived-interface
kind: comparison
statement: All items of 011-semigroups transported: free additive semigroup of nonempty words, products, equalizers, sub-semigroups, ideals, congruences, quotients, colimits, Green's relations.
as-functor: composition with an isomorphism of categories.
why: none
origin: derived 015.multiplicative 011.free-adjunction
compute: as 011
engines: none
formal: mathlib FreeAddSemigroup, FreeAddSemigroup.lift, Pi.addSemigroup, AddHom.eqLocus, AddSubsemigroup, AddCon.Quotient (the additive forms that to_additive generates) ; new, by transport along 015.multiplicative or its counterpart, for colimits, Green's relations and everything that is new in 011
needs: 015.multiplicative 011.free-adjunction 011.limit 011.colimit 011.green-relations
test: the free additive semigroup on {x} is (ℤ_{>0},+). not: the free one on {x,y} is commutative.
from: api:015-A04 leaf:015-r04 api:015-A05 leaf:015-r05 cat:additive_semigroups:AdditiveSemigroups.CartesianProducts
