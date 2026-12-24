# subquotients-sets: Subquotients of sets
objects: a span X ←i– S –q→ Q with i injective and q surjective: Q is a quotient of the subset S of X. Equivalently a partial equivalence relation on X (symmetric and transitive) with Q identified with its classes.
morphisms: triples (a:X→Y, b:S→T, c:Q→P) with a∘i=j∘b and c∘q=r∘b. b is determined by a, and c by b.
kind: existence (no splitting is part of the object)
paired-with: retracts-sets (Q as a retract of X with chosen maps), by retracts-sets.to-subquotient
equality: two subquotients of one X are equal iff they define the same partial equivalence relation; isomorphic in the category iff related by a bijection of X carrying one relation to the other.
forgets-to: subquotients-sets.ambient, subquotients-sets.stage-and-quotient, subquotients-sets.from-quotient, subquotients-sets.from-subobject
parallel-routes: retracts-sets→Sets through subquotients or directly by the quotient set: `cell retracts-sets.subquotient-triangle`

### subquotients-sets.presentation
kind: constructor
statement: From a subset S⊆X and an equivalence relation ~ on S: (X⊇S→S/~). From a partial equivalence relation R on X: S={x : xRx}. Both are inverse up to unique isomorphism of Q.
as-functor: from pairs (X,R) with maps a satisfying xRx'⇒a(x)R'a(x'); an equivalence of categories.
why: none
origin: native
compute: a decidable R gives equality in Q; listed finite X gives a listing of Q by first members.
engines: Sage: Subquotients (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py)
formal: mathlib Setoid, Quotient (applied to the subtype of S), Partition.Rel (the partial equivalence relation on X of a partition of S) ; new for the passage from a partial equivalence relation to S and for the inverse statement
needs: 001.quotient 006.from-predicate
test: X=ℤ×ℤ, S={b≠0}, ad'=a'd gives Q≅ℚ. not: every subquotient has S=X.
from: api:073-A04 leaf:073-r04 con:Subquotients cat:finite_sets:FiniteSets.Subquotients op:sets_cat:Sets.SubcategoryMethods.Subquotients cat:sets_cat:Sets.Subquotients cat:sets_cat:Sets.Subquotients.ParentMethods cat:sets_cat:Sets.Subquotients.ElementMethods ; survey 1.9

### subquotients-sets.ambient
kind: functor
statement: (X←S→Q)↦X, (a,b,c)↦a; faithful.
as-functor: functor on all morphisms; an isomorphism of presentations has a, b, c bijective.
why: none
origin: native
compute: identity on data.
engines: Sage: ambient (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py)
formal: mathlib Set.InjOn
needs: subquotients-sets.presentation
test: a=(×2) on ℤ with S=ℤ, Q=ℤ/2, P=ℤ/4 has c:ℤ/2→ℤ/4, 1↦2. not: every a:X→Y extends to a morphism.
from: none ; survey 1.9

### subquotients-sets.stage-and-quotient
kind: functor
statement: (X←S→Q)↦(S→Q)∈073 and ↦(S→X)∈006, and ↦Q∈Sets.
as-functor: three functors on all morphisms, (b,c), (a,b), c. Q is a functor by uniqueness of c.
why: none
origin: native
compute: projections.
engines: none
formal: mathlib Quotient.mk (the map S → Q), Function.Embedding (the inclusion S → X) ; new for the three functors
needs: subquotients-sets.presentation 073.from-surjection 006.from-mono
test: the category is the pullback of 006 and 073 over Sets along S. not: (X←S→Q)↦Q is faithful.
from: none ; survey 1.9

### subquotients-sets.descend-along-a-subquotient
kind: universal
statement: Given (X←S→Q), (Y←T→P) and a:X→Y: b exists iff a(S)⊆T, and then c exists iff s~s'⇒a(s)~a(s'); both are unique.
as-functor: (a)↦(b,c) is inverse to subquotients-sets.ambient on its image.
why: none
origin: native
compute: finite S: two finite checks; c is evaluated on representatives.
engines: none
formal: mathlib Set.MapsTo, Set.MapsTo.restrict (b), Quotient.map (c from s~s' ⇒ a(s)~a(s')) ; new for the converse and the uniqueness
needs: subquotients-sets.presentation 001.factor-through-mono 073.descend
test: a(m,n)=(n,m) on ℤ×ℤ with Q=ℚ fails at S (n=0). not: c exists whenever a(S)⊆T.
from: none ; leaf spec 073 row 4

### subquotients-sets.from-quotient
kind: functor
statement: 073→subquotients, (X→Q)↦(X=X→Q); and 006→subquotients, (S⊆X)↦(X←S=S), named subquotients-sets.from-subobject.
as-functor: fully faithful.
why: none
origin: native
compute: identity on data.
engines: none
formal: new subobject and quotient structures of subquotients-sets.presentation
needs: 073.from-surjection subquotients-sets.presentation
test: X→X/~ is a subquotient with S=X. not: from-quotient is essentially surjective.
from: none ; survey 1.9

### subquotients-sets.from-subobject
kind: functor
statement: 006→subquotients, (S⊆X)↦(X←S=S), Q=S; fully faithful with image the presentations with q bijective.
as-functor: functor on all morphisms of subobjects.
why: none
origin: native
compute: identity on data.
engines: none
formal: new subobject and quotient structures of subquotients-sets.presentation
needs: 006.from-mono subquotients-sets.presentation
test: 2ℤ⊆ℤ gives Q=2ℤ. not: Q always receives a surjection from X (S=∅, X≠∅).
from: none ; survey 1.9

### subquotients-sets.compose
kind: method
statement: A subquotient (Q←T→P) of a subquotient (X←S→Q) of X is a subquotient of X: stage q^{-1}(T)⊆S, quotient q^{-1}(T)→T→P.
as-functor: composition of spans; associative up to unique isomorphism; a morphism of both layers gives one of the composite.
why: none
origin: native
compute: total from the parts.
engines: none
formal: new pullback of a monomorphism along an epimorphism and composition
needs: subquotients-sets.presentation 001.pullback
test: X=S=ℤ, Q=ℤ/6, T=P={0,2,4}: the stage of the composite is 2ℤ. not: the stage of the composite is T.
from: none ; survey 1.9

### subquotients-sets.order-and-cardinality
kind: method
statement: For partial equivalence relations on X: R⊆R' gives a map Q_R→Q_{R'}; they form a complete lattice, meet the intersection, join the transitive closure of the union. |Q|≤|S|≤|X|.
as-functor: from the lattice of relations to Sets, R↦Q_R.
why: finite X for a computed join (computability); |Q|≤|S| uses a section, choice for general S (truth).
origin: native
compute: listed finite X by union-find on S.
engines: none
formal: mathlib Setoid.completeLattice, Setoid.map_of_le, Setoid.inf_def, Setoid.sup_eq_eqvGen (all for equivalence relations on the whole of X), Cardinal.mk_quotient_le, Cardinal.mk_set_le ; new for partial equivalence relations
needs: subquotients-sets.presentation 001.section
test: on [3] with S={0,1}, 0~1: |Q|=1. not: R⊆R' implies |Q_R|≤|Q_{R'}| (identity on X against the total relation).
from: none ; survey 1.9
