# 043-subsets-point-predicates: Subsets with a point predicate
objects: a pair (S⊆X, p) with p:X→Ω; the category of elements of the functor 042.point-predicates.
morphisms: isomorphisms (a,b):(S⊆X)→(T⊆Y) of 042 with q∘b=p, so b(S)=T and b{x : p(x)}={y : q(y)}.
kind: both-none
paired-with: none
equality: p=q pointwise, decidable for finite X and decidable p,q; (S⊆X,p)≅(T⊆Y,q) iff the four cardinals |S∩A|,|S∖A|,|A∖S|,|X∖(S∪A)|, A={x : p(x)}, agree.
forgets-to: 043.projection, 043.extent
parallel-routes: 043.projection followed by 042.ambient and 043.extent followed by 042.ambient: `cell 043.ambient-comparison`

### 043.object
kind: constructor
statement: From S⊆X and p:X→Ω the object (S⊆X,p); it amounts to two subsets S and A={p} of X.
as-functor: objects of the category of elements of 042.point-predicates; the arrow for (a,b) from p has target q=p∘b^{-1}.
why: none
origin: native
compute: any predicate; decidable iff p is given by a terminating program.
engines: none
formal: mathlib CategoryTheory.Functor.Elements ; lean-categories CasCatalogue.Foundation.Subsets.PointPredicatesExpr
needs: 042.point-predicates
test: (2ℤ⊂ℤ, n>0) is an object. not: p must hold on S.
from: api:043-A01 leaf:043-r01 api:043-A02 leaf:043-r02 ; Mathlib.CategoryTheory.Elements

### 043.projection
kind: functor
statement: (S⊆X,p)↦(S⊆X); a discrete opfibration with fibre Hom(X,Ω).
as-functor: 043→042.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.Functor.Elements.π
needs: 043.object
test: the fibre over ∅⊂[2] has 4 objects. not: projection is injective on objects.
from: api:043-A01 leaf:043-r01 ; Mathlib.CategoryTheory.Elements

### 043.evaluate
kind: method
statement: For x∈X the proposition p(x)∈Ω; for (a,b):(S⊆X,p)→(T⊆Y,q), q(b(x))=p(x).
as-functor: a map X→Ω natural for the morphisms of 043: a transformation from 042.ambient∘043.projection to the constant functor Ω.
why: none
origin: derived 001.evaluate 043.object
compute: running p.
engines: none
formal: lean-categories CasCatalogue.Foundation.Subsets.member_extent_contains
needs: 043.object 001.evaluate
test: for p=(n>0): p(3) true. not: p(−3) true.
from: api:043-A01 leaf:043-r01 api:043-A05 leaf:043-r05 api:043-A06 leaf:043-r06 ; LeanCategories.Foundation.Subsets

### 043.transport
kind: method
statement: For b:X≅Y with b(S)=T and p on X, the predicate q=p∘b^{-1} on Y; q is the only predicate making (b|_S,b) a morphism of 043.
as-functor: the action of 042.point-predicates on morphisms; the cocartesian lift for 043.projection.
why: none
origin: native
compute: total from b^{-1}.
engines: none
formal: mathlib CategoryTheory.NatTrans.mapElements, CategoryTheory.Functor.Elements
needs: 043.object 042.point-predicates
test: b(n)=n+1 sends "n even" to "n odd". not: it sends it to "n even".
from: api:043-A02 leaf:043-r02 api:043-A05 leaf:043-r05 ; Mathlib.CategoryTheory.Elements

### 043.extent
kind: functor
statement: (S⊆X,p)↦({x : p(x)}⊆X), (a,b)↦(b restricted, b).
as-functor: 043→042.
why: none
origin: derived 006.from-predicate 043.object
compute: predicate form total; listing by search in X.
engines: Sage: ConditionSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/condition_set.py)
formal: mathlib Set, CategoryTheory.Subobject.Classifier
needs: 043.object 006.from-predicate
test: extent(S⊆X, x∈S)=S. not: extent(S⊆X,p)=S for every p.
from: api:043-A03 leaf:043-r03 api:043-A06 leaf:043-r06 ; Mathlib.CategoryTheory.Subobject.Classifier.Defs

### 043.ambient-comparison
kind: cell
statement: 042.ambient∘043.extent=042.ambient∘043.projection.
as-functor: identity components at X.
why: none
origin: derived 043.extent 043.projection 042.ambient
compute: identity.
engines: none
formal: new (definitional)
needs: 043.extent 043.projection
test: both give ℤ for (2ℤ⊂ℤ,n>0). not: 042.domain∘043.extent=042.domain∘043.projection.
from: api:043-A03 leaf:043-r03 ; LeanCategories.Foundation.Subsets

### 043.boolean-operations
kind: method
statement: On one X: (p∧q)(x)=p(x)∧q(x), similarly ∨, ¬, ⇒, true, false; extents are ∩, ∪, complement, X, ∅; ⋀_j p_j for any family.
as-functor: Hom(X,Ω) is a Boolean algebra object over 042: the operations are natural transformations PP×PP⇒PP.
why: ⋀ over infinite families: not computable from the programs p_j (computability).
origin: native
compute: pointwise for finite combinations of decidable predicates.
engines: SymPy: And Or Not (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/logic/boolalg.py)
formal: mathlib Pi.instBooleanAlgebra, Set.ofPred_and
needs: 043.object 006.meet 006.join 006.complement
test: (2|n)∧(3|n)=(6|n) on ℤ. not: (2|n)∨(3|n)=(6|n).
from: api:043-A04 leaf:043-r04 ; Mathlib.Order.BooleanAlgebra.Basic

### 043.point-lift
kind: method
statement: For x∈X with p(x), the unique point of {p} mapping to x; for f:Z→X with p∘f true everywhere the unique lift Z→{p}.
as-functor: universal property of the subobject classified by p: pullback of true:1→Ω along p.
why: p(x) must hold: −1 does not lift to {n>0} (truth).
origin: native
compute: total given the proof.
engines: CAP: LiftAlongMonomorphism (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/DerivedMethods.gi)
formal: mathlib CategoryTheory.Subobject.factorThru, Set.codRestrict
needs: 043.extent 001.factor-through-mono
test: 4 lifts to {n : 2|n}. not: 3 lifts.
from: api:043-A01 leaf:043-r01 api:043-A03 leaf:043-r03 ; Mathlib.Data.Set.Function
