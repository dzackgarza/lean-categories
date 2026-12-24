# 069-magmas-with-two-operations: Magmas with two operations
objects: a set X with two binary operations a, m : X×X→X, called additive and multiplicative. No law is assumed and no relation between a and m.
morphisms: maps f : X→Y with f(a(x,y)) = a(f x, f y) and f(m(x,y)) = m(f x, f y)
kind: both-none
paired-with: none
equality: elements: as in the underlying set. Morphisms: equal underlying maps, decidable when the source is finite with decidable equality in the target, or finitely generated for both operations. Subobjects: equality of subsets. Isomorphism of objects: decidable for finite objects by search.
forgets-to: 069.additive-magma 069.multiplicative-magma 069.forget-to-sets
parallel-routes: to magmas: two functors 069.additive-magma 069.multiplicative-magma, joined by no declared cell. To sets through either magma: cell 069.carrier-agreement (components identity maps).

### 069.hom
kind: constructor
statement: For objects X, Y a map f:X→Y with f∘a_X = a_Y∘(f×f) and f∘m_X = m_Y∘(f×f) is a morphism; identity and composite of morphisms are morphisms, so these form a category.
as-functor: The hom-functor Hom(−,−): C^op×C → Set, a subfunctor of 001.hom-set applied to the underlying sets.
why: none
origin: native
compute: The two squares are decidable when X is finite, or given by generators under both operations, and Y has decidable equality; check all pairs. Not computable in general: two maps ℕ→ℕ.
engines: GAP: IsRingHomomorphism (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib NonUnitalRingHom (the case with ring laws; the general case is new: two MulHom/AddHom conditions on one map)
needs: 001.map 010.hom
test: On ℤ with (+,·) the identity is a morphism; not: x ↦ 2x is a morphism of (ℤ,+,·).
from: api:069-A01 leaf:069-r01 cat:magmas_and_additive_magmas:MagmasAndAdditiveMagmas

### 069.additive-magma
kind: functor
statement: (X,a,m) ↦ (X,a), f ↦ f, into magmas (additive magmas are magmas written additively).
as-functor: Faithful functor from two-operation magmas to 014 AdditiveMagmas; acts as the identity on underlying maps.
why: none
origin: native
compute: computable whenever the object is given
engines: none
formal: new (projection of the pair of structures; for rings Mathlib's Add instance)
needs: none
test: The additive magma of (ℤ,+,·) sends (2,3) to 5; not: it sends (2,3) to 6.
from: api:069-A01 leaf:069-r01 ; the first of the two functors of the ambiguity

### 069.multiplicative-magma
kind: functor
statement: (X,a,m) ↦ (X,m), f ↦ f.
as-functor: Faithful functor to 010 Magmas, the identity on underlying maps. It is a different functor from 069.additive-magma; both are declared by name and neither is preferred.
why: none
origin: native
compute: computable whenever the object is given
engines: none
formal: new (projection of the pair of structures; for rings Mathlib's Mul instance)
needs: none
test: The multiplicative magma of (ℤ,+,·) sends (2,3) to 6; not: the identity map of ℤ is an isomorphism from (ℤ,+) to (ℤ,·).
from: api:069-A01 leaf:069-r01

### 069.forget-to-sets
kind: functor
statement: (X,a,m) ↦ X, f ↦ f.
as-functor: Faithful functor to 001 Sets, equal to forgetting either magma to its set.
why: none
origin: derived 069.additive-magma 010.forget-to-sets
compute: computable whenever the object is given
engines: none
formal: new (composite of projections)
needs: 069.additive-magma 010.forget-to-sets
test: The underlying set of (ℤ/3,+,·) has 3 elements; not: forget-to-sets is full, since x ↦ x+1 on ℤ/3 is no morphism.
from: api:069-A01 leaf:069-r01

### 069.carrier-agreement
kind: cell
statement: The natural isomorphism from (underlying set ∘ additive magma) to (underlying set ∘ multiplicative magma) whose component at (X,a,m) is id_X.
as-functor: Invertible 2-cell between two functors from two-operation magmas to Set.
why: none
origin: native
compute: identity map
engines: none
formal: new (reflexivity on carriers)
needs: 069.additive-magma 069.multiplicative-magma 069.forget-to-sets
test: Transporting an enumeration of ℤ/4 along either route lists the same elements; not: the cell lifts to an isomorphism of magmas (ℤ/4,+) ≅ (ℤ/4,·).
from: api:069-A01 leaf:069-r01

### 069.law-subcategories
kind: decision
statement: For each of the laws associative, commutative, unital (one two-sided unit) for a, and separately for m, the predicate on (X,a,m) that the law holds; the full subcategory of objects satisfying a chosen set of laws. For unital laws, morphisms are in addition required to preserve the unit.
as-functor: Full (for the unital laws: non-full) subcategory inclusions; the predicates are invariant under isomorphism.
why: unit preservation is a condition: n ↦ (n,0) from ℤ to ℤ×ℤ preserves both operations and not the unit (1,1)
origin: native
compute: decidable for finite X by checking triples and pairs, O(|X|^3); undecidable for finitely presented infinite X
engines: GAP: IsAssociative, IsCommutative (https://docs.gap-system.org/doc/ref/chap0.html)
formal: new (predicates Std.Associative, Std.Commutative on each operation)
needs: none
test: In (ℤ,−,·) the first operation is not associative and the second is; not: subtraction on ℤ is associative.
from: api:069-A02 leaf:069-r02 cat:distributive_magmas_and_additive_magmas:DistributiveMagmasAndAdditiveMagmas.AdditiveAssociative cat:distributive_magmas_and_additive_magmas:DistributiveMagmasAndAdditiveMagmas.AdditiveAssociative.AdditiveCommutative cat:distributive_magmas_and_additive_magmas:DistributiveMagmasAndAdditiveMagmas.AdditiveAssociative.AdditiveCommutative.AdditiveUnital

### 069.is-distributive
kind: decision
statement: Left distributive: m(x,a(y,z)) = a(m(x,y),m(x,z)); right distributive: m(a(x,y),z) = a(m(x,z),m(y,z)); distributive: both. The full subcategory of distributive objects is closed under products, subobjects and quotients.
as-functor: Inclusion of a full subcategory; the predicate is invariant under isomorphism and passes to products, subobjects and surjective images.
why: the two sides are independent: on the maps ℤ→ℤ with pointwise sum and composition, (f+g)∘h = f∘h+g∘h always holds and f∘(g+h) = f∘g+f∘h fails for f(x)=x²
origin: native
compute: decidable for finite X over all triples
engines: none
formal: mathlib Distrib (left and right laws in one class; LeftDistribClass and RightDistribClass separately)
needs: none
test: (max,+) on ℤ is distributive as (a,m); not: (a,m)=(+,max) on ℤ is distributive (x=1, y=z=0 gives max(1,0)=1 on the left and 1+1=2 on the right).
from: api:069-A02 leaf:069-r02 cat:distributive_magmas_and_additive_magmas:DistributiveMagmasAndAdditiveMagmas op:magmas_and_additive_magmas:MagmasAndAdditiveMagmas.SubcategoryMethods.Distributive

### 069.exchange
kind: functor
statement: (X,a,m) ↦ (X,m,a).
as-functor: Involutive automorphism of the category; it exchanges 069.additive-magma and 069.multiplicative-magma and does not preserve distributivity.
why: none
origin: native
compute: computable whenever the object is given
engines: none
formal: new
needs: 069.additive-magma 069.multiplicative-magma
test: Exchanging twice is the identity functor; not: the exchange of (ℤ,+,·) is distributive, since 1+(1·1)=2 and (1+1)·(1+1)=4.
from: needed to state that no law singles out a role

### 069.opposite
kind: functor
statement: (X,a,m) ↦ (X,a,m^op) with m^op(x,y)=m(y,x).
as-functor: Involutive automorphism of the category fixing 069.additive-magma; restricts to semirings and rings.
why: none
origin: native
compute: computable whenever the object is given
engines: none
formal: mathlib MulOpposite
needs: none
test: Left distributivity of X is right distributivity of its opposite; not: every X is isomorphic to its opposite.
from: Mathlib Algebra/Opposites

### 069.limit
kind: universal
statement: For a diagram D:J→C, J small, the limit is the limit of underlying sets with componentwise operations, with its projections; a cone of morphisms has a unique mediator. In particular products, terminal object (one point), equalizers {x: f x = g x} and pullbacks.
as-functor: Limit functor C^J→C, right adjoint of the constant-diagram functor; 069.forget-to-sets creates all limits, and both magma functors preserve them.
why: J small is the size condition of set limits (truth); no finiteness is used
origin: derived 069.forget-to-sets 001.limit
compute: componentwise operations are computable from those of the factors for finite J; equality in an infinite product is not decidable
engines: none
formal: new (created limits from the underlying sets)
needs: 069.forget-to-sets 001.limit
test: In (ℤ,+,·)² one has (1,2)·(3,4)=(3,8); not: (1,2)·(3,4)=11.
from: api:069-A02 leaf:069-r02 cat:magmas_and_additive_magmas:MagmasAndAdditiveMagmas.CartesianProducts cat:distributive_magmas_and_additive_magmas:DistributiveMagmasAndAdditiveMagmas.CartesianProducts

### 069.generated-subobject
kind: universal
statement: For S⊆X the smallest subset containing S and closed under a and m, with its inclusion: the image of the evaluation from the free object on S. A map of generating sets compatible with f:X→Y restricts f.
as-functor: Closure operator on the poset of subsets of X, left adjoint to including subobjects in subsets.
why: none
origin: native
compute: closure by saturation terminates when the closure is finite; membership is only semidecidable in general
engines: none
formal: new (as NonUnitalSubring.closure, without negation)
needs: 069.hom
test: In (ℤ/6,+,·) the subobject generated by 2 is {0,2,4}; not: it contains 1.
from: api:069-A02 leaf:069-r02

### 069.image
kind: universal
statement: f:X→Y factors as X ↠ im f ↪ Y with im f = f(X) a subobject; a factorisation of f through a subobject Z factors im f uniquely through Z.
as-functor: The (surjective, injective) factorisation functor on the arrow category.
why: none
origin: derived 069.forget-to-sets 001.image
compute: by listing for finite X; generated by the images of generators when X is finitely generated
engines: none
formal: new (as NonUnitalRingHom.srange)
needs: 069.forget-to-sets 001.image
test: The image of x↦x mod 2 from ℤ/4 to ℤ/2 has 2 elements; not: the image of (ℤ,+,·)→(ℤ/2,+,·) is infinite.
from: api:069-A02 leaf:069-r02

### 069.quotient
kind: universal
statement: For an equivalence relation ~ on X compatible with both operations, X/~ with the induced operations and the projection; a morphism f with x~y ⇒ f x=f y factors uniquely through X/~. The relation generated by pairs is the smallest compatible one containing them; coequalizers are quotients by {(f z,g z)}.
as-functor: Left adjoint of the functor sending an object to itself with equality as relation, from pairs (X,~) with relation-preserving morphisms.
why: none
origin: native
compute: congruence closure terminates for finite X; undecidable word problem for finitely presented infinite objects
engines: none
formal: mathlib RingCon.Quotient (stated there for any Add and Mul)
needs: 069.hom 001.quotient
test: The congruence on (ℤ,+,·) generated by 0~5 has 5 classes; not: it has 6 classes.
from: api:069-A02 leaf:069-r02

### 069.free-object
kind: universal
statement: For a set S the free object: binary trees with leaves in S and inner nodes labelled a or m, with S as one-leaf trees; every map S→X extends uniquely to a morphism.
as-functor: Left adjoint of 069.forget-to-sets; hence it preserves colimits.
why: none
origin: native
compute: normal forms are the terms themselves, so equality is decidable when it is in S
engines: none
formal: new (an inductive type of terms; FreeMagma for one operation)
needs: 069.hom 069.quotient
test: The free object on {x} has 1+2+8=11 terms with at most three leaves; not: it has 2 elements with exactly three leaves (there are 2 tree shapes times 4 labellings, 8).
from: universal algebra

### 069.colimit
kind: universal
statement: All small colimits exist. The coproduct of (X_i) is the free object on ∐X_i modulo the congruence generated by a(x,y) ~ a_i(x,y) and m(x,y) ~ m_i(x,y) for x, y in the same X_i; coequalizers are 069.quotient by the pairs (f z, g z). The initial object is ∅. For filtered diagrams the colimit of underlying sets carries the operations.
as-functor: Colimit functor C^J→C, left adjoint of the constant-diagram functor; 069.forget-to-sets preserves it for filtered J.
why: filtered for agreement with sets: the coproduct of two one-point objects is infinite (truth)
origin: derived 069.free-object 069.quotient
compute: coproducts: reduced terms (no node with two leaves from one X_i) are normal forms, so equality is decidable if it is in every X_i; coequalizers of infinite objects are only semidecidable
engines: none
formal: new (terms modulo the generated congruence)
needs: 069.free-object 069.quotient 001.colimit
test: the coproduct of (X,a,m) with ∅ is X. not: the underlying set of 1⊔1 has 2 elements (a(x,y) for the two points x, y is new).
from: ; survey 3.1

