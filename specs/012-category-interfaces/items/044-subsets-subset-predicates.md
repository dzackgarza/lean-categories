# 044-subsets-subset-predicates: Subsets with a predicate on subsets
objects: a pair (S⊆X, Φ) with Φ:P(X)→Ω; the category of elements of the functor 042.subset-predicates.
morphisms: isomorphisms (a,b):(S⊆X)→(T⊆Y) of 042 with Ψ(b(A))=Φ(A) for all A⊆X.
kind: both-none
paired-with: none
equality: Φ=Ψ iff they agree on all subsets; decidable for finite X and decidable predicates (2^{|X|} tests).
forgets-to: 044.projection
parallel-routes: none

### 044.object
kind: constructor
statement: From S⊆X and Φ:P(X)→Ω the object (S⊆X,Φ); Φ is a family of subsets of X, e.g. {A : A=S}, {A : A⊆S}, {A : S⊆A}, {A : |A|=k}.
as-functor: objects of the category of elements of 042.subset-predicates.
why: none
origin: native
compute: Φ must be given on presentations of subsets and be independent of the presentation.
engines: none
formal: mathlib CategoryTheory.Functor.Elements ; lean-categories CasCatalogue.Foundation.Subsets.SubsetPredicatesExpr
needs: 042.subset-predicates
test: (∅⊂[2], |A|=1) has Φ true at 2 subsets. not: Φ must be true at S.
from: api:044-A01 leaf:044-r01 api:044-A02 leaf:044-r02 ; Mathlib.CategoryTheory.Elements

### 044.projection
kind: functor
statement: (S⊆X,Φ)↦(S⊆X); a discrete opfibration with fibre Hom(P(X),Ω).
as-functor: 044→042.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.Functor.Elements.π
needs: 044.object
test: the fibre over ∅⊂[1] has 4 objects. not: it has 2.
from: api:044-A01 leaf:044-r01 ; Mathlib.CategoryTheory.Elements

### 044.evaluate
kind: method
statement: For A⊆X the proposition Φ(A); for a morphism (a,b), Ψ(b(A))=Φ(A).
as-functor: a map P(X)→Ω natural for morphisms of 044.
why: none
origin: derived 001.evaluate 044.object
compute: running Φ on a presentation of A.
engines: none
formal: mathlib CategoryTheory.Functor.Elements.π
needs: 044.object 001.evaluate
test: Φ(A)=(A⊆2ℤ) is true at 6ℤ. not: at 3ℤ.
from: api:044-A01 leaf:044-r01 api:044-A05 leaf:044-r05 api:044-A06 leaf:044-r06 ; LeanCategories.Foundation.Subsets

### 044.transport
kind: method
statement: For b:X≅Y with b(S)=T the predicate Ψ(B)=Φ(b^{-1}(B)) on P(Y), the unique one making (b|_S,b) a morphism of 044.
as-functor: the action of 042.subset-predicates on morphisms.
why: none
origin: native
compute: total from b and Φ: b^{-1}(B) as a presentation.
engines: none
formal: mathlib CategoryTheory.NatTrans.mapElements
needs: 044.object 042.subset-predicates
test: b=swap of [2]: "A∋0" becomes "B∋1". not: transport changes the number of subsets satisfying the predicate.
from: api:044-A02 leaf:044-r02 api:044-A05 leaf:044-r05 ; Mathlib.CategoryTheory.Elements

### 044.equality-predicate
kind: method
statement: For S⊆X, Φ_=(A)=(A=S); its extent is {S}, one point of P(X).
as-functor: value of 042.set-eq; natural on 042.
why: none
origin: derived 042.set-eq 006.equal-subobjects
compute: as 006.equal-subobjects.
engines: none
formal: lean-categories CasCatalogue.Foundation.Subsets.equalsRealization
needs: 042.set-eq 006.equal-subobjects
test: for S=6ℤ it is true at 2ℤ∩3ℤ. not: at 12ℤ.
from: api:044-A03 leaf:044-r03 api:044-A06 leaf:044-r06 ; LeanCategories.Foundation.Subsets

### 044.inclusion-predicates
kind: method
statement: Φ_⊆(A)=(A⊆S) with extent P(S), and Φ_⊇(A)=(S⊆A) with extent the subsets containing S; Φ_⊆∧Φ_⊇=Φ_=.
as-functor: two further sections of 044.projection, functors 042→044.
why: none
origin: derived 006.inclusion 044.object
compute: as 006.inclusion.
engines: none
formal: mathlib Set.powerset, Set.Iic
needs: 044.object 006.inclusion 044.equality-predicate
test: for S={0}⊂[2]: Φ_⊆ holds at ∅,{0}; Φ_⊇ at {0},[2]. not: Φ_⊆ and Φ_⊇ have disjoint extents.
from: api:044-A04 leaf:044-r04 api:044-A06 leaf:044-r06 ; Mathlib.Data.Set.Lattice

### 044.quantifiers
kind: functor
statement: From p:X→Ω: (∀p)(A)=∀x∈A p(x)=(A⊆{p}) and (∃p)(A)=∃x∈A p(x)=(A∩{p}≠∅); (∃p)=¬(∀¬p).
as-functor: two functors 043→044 over 042.
why: A finite for computability: for A=ℕ, ∀x p(x) is undecidable from p (computability).
origin: derived 043.object 044.object 006.inclusion
compute: finite listed A: |A| tests; ∃p semi-decidable for listed A.
engines: Haskell universe: universe (https://hackage.haskell.org/package/universe-base-1.1.4/docs/Data-Universe-Helpers.html) ; GAP: ForAll ForAny (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd)
formal: mathlib Set.ofPred_forall, Finset.decidableDforallFinset
needs: 043.object 044.object 006.inclusion 006.disjoint
test: p="even" on ℤ: ∀p true at {2,4}, ∃p true at {1,2}. not: ∃p is true at ∅.
from: api:044-A01 leaf:044-r01 api:044-A04 leaf:044-r04 ; Mathlib.Data.Fintype.Basic

### 044.restrict-to-singletons
kind: functor
statement: Φ↦(x↦Φ({x})), from predicates on P(X) to predicates on X; for p on X, restrict(∀p)=restrict(∃p)=p.
as-functor: 044→043 over 042, precomposition with 001.singleton.
why: none
origin: derived 001.singleton 044.object 043.object
compute: total.
engines: none
formal: mathlib Set.singleton_injective
needs: 044.object 043.object 001.singleton
test: the predicate |A|=1 restricts to true. not: Φ is determined by its restriction.
from: api:044-A04 leaf:044-r04 ; Mathlib.Data.Set.Insert

### 044.boolean-operations
kind: method
statement: Pointwise ∧,∨,¬ of predicates on P(X); closed families: Φ is upward closed if A⊆B,Φ(A) imply Φ(B), a filter if also closed under ∩ and nonempty.
as-functor: natural Boolean algebra structure on 042.subset-predicates.
why: none
origin: native
compute: pointwise.
engines: none
formal: mathlib Filter, IsUpperSet
needs: 044.object 043.boolean-operations
test: "0∈A" is a filter on P([2]). not: "|A|=1" is upward closed.
from: api:044-A04 leaf:044-r04 ; Mathlib.Order.Filter.Defs
