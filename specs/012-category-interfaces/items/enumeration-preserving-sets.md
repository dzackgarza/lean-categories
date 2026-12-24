# enumeration-preserving-sets: Enumerated sets with enumeration-preserving maps
objects: the objects (X,N,e) of 046-enumerated-sets.
morphisms: maps f:X→Y with |X|≤|Y| and f(e_X(n))=e_Y(n) for all n<|X|; so f is injective and identifies X with the initial segment of Y of length |X|.
kind: chosen
paired-with: none (the condition on maps has no counterpart in 045; see 045.no-canonical-enumeration)
equality: any two parallel maps are equal (enumeration-preserving-sets.thin). Objects are isomorphic iff |X|=|Y|, and then by a unique isomorphism.
forgets-to: enumeration-preserving-sets.to-monotone, enumeration-preserving-sets.to-enumerated
parallel-routes: enumeration-preserving→067→046 and enumeration-preserving-sets.to-enumerated: `cell enumeration-preserving-sets.inclusion-triangle` (identity components)

### enumeration-preserving-sets.thin
kind: theorem
statement: Hom(X,Y) has one element if |X|≤|Y| and is empty otherwise. X↦|X| is an equivalence of categories onto the totally ordered set {0<1<2<…<∞}; composition and identities are those of functions.
as-functor: the equivalence |−| has the inverse n↦[n], ∞↦ℕ.
why: none
origin: native
compute: total: compare |X|,|Y|∈ℕ∪{∞}; the map is e_Y∘r_X.
engines: none
formal: mathlib Quiver.IsThin (the property that Hom has at most one element), ENat (the total order as target) ; new for the category, for its thinness and for the equivalence
needs: 046.enumeration
test: Hom(ℤ,ℕ) has one element, sending 0,−1,1,−2 to 0,1,2,3. not: Hom([3],[2]) is nonempty.
from: api:046-A06 leaf:046-r06 ; survey 1.2

### enumeration-preserving-sets.to-monotone
kind: functor
statement: The identity on objects and maps, into 067-enumerated-monotone-sets: an enumeration-preserving map is monotone.
as-functor: faithful, not full: [1]→[2], 0↦1 is monotone and does not preserve e_0.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib Fin.castLEOrderEmb (the inclusion of finite initial segments is an order embedding) ; lean-categories LeanCategories.Foundation.EnumeratedMonotoneSetCat (the target) ; new for the source category and the functor
needs: enumeration-preserving-sets.thin 067.monotone-map
test: [2]⊂ℕ goes to a monotone map. not: the functor is full.
from: api:067-A01 leaf:067-r01 ; survey 1.2

### enumeration-preserving-sets.to-enumerated
kind: functor
statement: The identity on objects and maps into 046, composite of enumeration-preserving-sets.to-monotone and 067.to-enumerated.
as-functor: faithful, not full.
why: none
origin: derived enumeration-preserving-sets.to-monotone 067.to-enumerated
compute: identity.
engines: none
formal: lean-categories LeanCategories.Foundation.enumeratedMonotoneInclusion (the second factor, 067 into 046) ; new for the first factor and the composite
needs: enumeration-preserving-sets.to-monotone 067.to-enumerated
test: the image of Hom([2],[2]) has 1 of the 4 functions. not: isomorphic objects of 046 are non-isomorphic here (|X|=|Y| in both).
from: api:067-A02 leaf:067-r02 ; survey 1.2

### enumeration-preserving-sets.inclusion-triangle
kind: cell
statement: The route through 067 equals the direct inclusion into 046.
as-functor: identity components.
why: none
origin: derived enumeration-preserving-sets.to-monotone 067.to-enumerated enumeration-preserving-sets.to-enumerated
compute: identity.
engines: none
formal: new (definitional)
needs: enumeration-preserving-sets.to-enumerated
test: component at ℕ is id_ℕ. not: the two routes differ on morphisms.
from: api:067-A02 leaf:067-r02 ; survey 1.2

### enumeration-preserving-sets.nth-iso
kind: cell
statement: Let U:EnumPres→Sets, X↦X, and L:EnumPres→Sets, X↦{n∈ℕ : n<|X|}, with L(f) the inclusion {n<|X|}⊆{n<|Y|}. The maps e_X:L(X)→X form a natural isomorphism L⇒U; naturality is f(e_X(n))=e_Y(n).
as-functor: natural isomorphism; on elements categories it is the functor (X,n)↦(X,e_n), the form of 046.nth for all n at once.
why: enumeration-preserving maps: for a general function f:X→Y the square fails, and L is not even defined on f when |X|>|Y| (truth).
origin: native
compute: evaluate e_X; inverse r_X.
engines: none
formal: lean-categories LeanCategories.Foundation.EnumeratedSetCat.nthMap_indexMap, LeanCategories.Foundation.EnumeratedSetCat.nthMap (for one object: the n-th element at realised positions, and that it undoes the index map) ; new for L as a functor and for naturality
needs: enumeration-preserving-sets.thin 046.nth 046.rank
test: for [2]⊂ℕ both ways round the square send 1 to 1. not: X↦e_X is natural for the constant maps of 046.
from: api:046-A02 leaf:046-r02 ; survey 1.2

### enumeration-preserving-sets.finite-extension
kind: theorem
statement: Let i:EnumPres_fin→EnumPres be the inclusion of the finite objects. Every X is the filtered colimit of the finite initial segments X_{<m}, m≤|X| finite, and U is the pointwise left Kan extension of U∘i along i. Hence a natural transformation out of U is determined by its components at finite objects; for n fixed the point e_n of an infinite X is the image of e_n∈X_{<m} for any m>n.
as-functor: Lan_i(U∘i)⇒U is an isomorphism; the same holds for every functor EnumPres→C preserving colimits of chains.
why: preserving chain colimits: X↦[2]^X (contravariant data) or X↦P(X) by direct image fails, since P(ℕ)≠⋃P([m]) (truth).
origin: native
compute: the extended value needs a map m↦X_{<m} producing finite initial segments; an algorithm for finite enumerated sets then serves the infinite case unchanged. The extension is a theorem, not an implementation.
engines: none
formal: mathlib CategoryTheory.Functor.leftKanExtension, CategoryTheory.Functor.LeftExtension.IsPointwiseLeftKanExtension (the notions) ; new for the theorem that U is the pointwise extension from the finite objects
needs: enumeration-preserving-sets.thin 001.filtered-colimit diagrams-sets.left-kan-extension
test: nth(ℕ×ℕ box order,5) computed in [3]² is (1,2). not: the functor X↦P(X) is the left Kan extension of its restriction to finite objects.
from: api:005-A05 leaf:005-r05 api:046-A06 leaf:046-r06 ; Mathlib.CategoryTheory.Functor.KanExtension.Pointwise

### enumeration-preserving-sets.colimits
kind: universal
statement: EnumPres has all small colimits: |colim X_j|=sup|X_j| (an ordinal ≤ω); initial object ∅. U preserves filtered colimits and the initial object, not coproducts.
as-functor: via |−| the join in {0<1<…<∞}.
why: filtered for U: the coproduct of [2] and [3] here is [3], in Sets it has 5 points (truth).
origin: native
compute: for a finite diagram the largest object; for a chain 046.increasing-union-traversal.
engines: none
formal: mathlib ENat, CategoryTheory.Limits.CompleteLattice.colimitCocone
needs: enumeration-preserving-sets.thin 046.increasing-union-traversal
test: colim [n]=ℕ. not: U([2]⊔[3]) has 5 elements.
from: api:046-A06 leaf:046-r06 ; survey 1.2

### enumeration-preserving-sets.limits
kind: universal
statement: EnumPres has all small limits: |lim X_j|=min|X_j|, and the terminal object is ℕ (any infinite object). U preserves limits of nonempty connected diagrams, e.g. pullbacks, not products or the terminal object.
as-functor: via |−| the meet in {0<1<…<∞}.
why: connected for U: the product of [2],[3] here is [2], in Sets it has 6 points (truth).
origin: native
compute: smallest object of the diagram; for infinitely many objects the minimum is attained but not computable from a program j↦|X_j|.
engines: none
formal: mathlib ENat, CategoryTheory.Limits.CompleteLattice.limitCone, CategoryTheory.Limits.CompleteLattice.hasLimits_of_completeLattice (limits in the complete lattice ENat are infima) ; new for EnumPres and for what U preserves
needs: enumeration-preserving-sets.thin
test: the pullback of [2]⊂ℕ⊃[3] is [2]. not: [1] is terminal.
from: api:046-A06 leaf:046-r06 ; survey 1.2
