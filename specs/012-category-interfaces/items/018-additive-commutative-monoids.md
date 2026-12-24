# 018-additive-commutative-monoids: Additive commutative monoids
objects: additive monoids with x+y=y+x
morphisms: maps preserving + and 0
kind: both-none
paired-with: none; equivalent to 021-commutative-monoids
equality: as in 021-commutative-monoids
forgets-to: 018.forget-to-additive-monoids 018.multiplicative
parallel-routes: to monoids through additive monoids and through commutative monoids: cell 018.route-cell (identity components)

### 018.additive-commutative-monoid
kind: constructor
statement: (X,+,0) with commutative +; the same as a module over the semiring ℕ.
as-functor: object part, full subcategory of additive monoids.
why: none
origin: native
compute: finite tables
engines: Sage: CommutativeAdditiveMonoids (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/commutative_additive_monoids.py)
formal: mathlib AddCommMonCat
needs: 016.additive-monoid 021.commutative-monoid
test: (ℕ∪{∞},+). not: words under concatenation on 2 letters.
from: api:018-A01 leaf:018-r01 cat:commutative_additive_monoids:CommutativeAdditiveMonoids cat:commutative_additive_semigroups:CommutativeAdditiveSemigroups

### 018.forget-to-additive-monoids
kind: functor
statement: inclusion; fully faithful, reflective.
as-functor: 021.forget-to-monoids after 018.multiplicative.
why: none
origin: derived 018.multiplicative 021.forget-to-monoids
compute: all
engines: none
formal: mathlib AddCommMonCat.hasForgetToAddMonCat
needs: 018.additive-commutative-monoid 018.multiplicative 021.forget-to-monoids
test: + and 0 are kept. not: it preserves coproducts.
from: api:018-A01 leaf:018-r01

### 018.multiplicative
kind: functor
statement: (X,+,0)↦(X,·,1).
as-functor: isomorphism of categories onto CMon.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib AddCommMonCat.equivalence
needs: 018.additive-commutative-monoid 021.commutative-monoid
test: F: (ℕ^{(P)},+)→(ℕ_{>0},·) is an isomorphism after Mult. not: Mult(ℕ,+)≅(ℕ_{>0},·).
from: api:018-A05 leaf:018-r05

### 018.route-cell
kind: cell
statement: Mult∘(AddCMon→AddMon)=(CMon→Mon)∘Mult.
as-functor: identity 2-cell.
why: none
origin: derived 018.multiplicative 021.forget-to-monoids
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: 018.multiplicative 018.forget-to-additive-monoids 016.multiplicative 021.forget-to-monoids
test: equal on objects and maps. not: a semiring gives one commutative monoid only.
from: ; route comparison

### 018.finite-sum
kind: method
statement: Σ_{i∈I}x_i for finite I and x: I→U(A); Σ over a finite subset S of X of a function X→U(A); Σ_∅=0; f(Σx_i)=Σf(x_i); Σ_iΣ_j=Σ_{(i,j)}; Σ over fibres of a map. For infinite I defined for finitely supported x.
as-functor: natural maps P_fin(X)×U(A)^X→U(A) and U(A)^{(I)}→U(A).
why: finite support: Σ_ℕ1 has no value in ℕ (truth); commutativity for independence of order (truth).
origin: derived 018.multiplicative 021.unordered-product
compute: all
engines: GAP: Sum (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; Sage: sum (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_monoids.py)
formal: mathlib Finset.sum, Finset.sum_comm, map_sum, Finset.sum_fiberwise
needs: 021.unordered-product 018.multiplicative 001.finitely-supported-functions
test: Σ_{d|6}d=12. not: the sum over a multiset ignores multiplicity.
from: api:018-A02 leaf:018-r02 api:018-A03 leaf:018-r03 api:016-A03 leaf:016-r03

### 018.derived-interface
kind: comparison
statement: All items of 021 transported: free object ℕ^{(S)}, biproducts, Hom and ⊗, group completion, localization, factorization.
as-functor: composition with 018.multiplicative.
why: none
origin: derived 018.multiplicative 021.free-adjunction
compute: as 021
engines: none
formal: mathlib Finsupp.liftAddHom (the free object, with M:=ℕ), DirectSum.toAddMonoid (biproducts), TensorProduct.lift (R:=ℕ), Algebra.GrothendieckAddGroup.lift, AddSubmonoid.LocalizationMap.lift ; new for factorization
needs: 018.multiplicative 021.free-adjunction 021.biproduct 021.grothendieck-group
test: free on 2 letters is ℕ². not: the group completion of (ℕ∪{∞},+) is ℤ.
from: api:018-A04 leaf:018-r04 api:018-A05 leaf:018-r05
