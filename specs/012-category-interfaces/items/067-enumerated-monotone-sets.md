# 067-enumerated-monotone-sets: Enumerated sets with monotone maps
objects: the objects (X,N,e) of 046-enumerated-sets, with the induced order x≤_e y iff r(x)≤r(y).
morphisms: functions f:X→Y with x≤_e x' ⇒ f(x)≤_e f(x').
kind: chosen
paired-with: none; the underlying orders form the full subcategory of 009-linear-orders on orders in which every element has finitely many predecessors, with which this category is equivalent (067.order-equivalence)
equality: elements decidable by ranks; morphisms decidable for finite source; isomorphic iff |X|=|Y|, by a unique isomorphism.
forgets-to: 067.to-enumerated, 067.to-linear-orders
parallel-routes: 067→046→Sets and 067→009→Sets: `cell 067.order-route`; enumeration-preserving-sets→067→046 and the direct inclusion: `cell enumeration-preserving-sets.inclusion-triangle`

### 067.monotone-map
kind: constructor
statement: A function f:X→Y between enumerated sets such that the induced map of ranks n↦r_Y(f(e_X(n))) is non-decreasing on {n<|X|}. It suffices to test consecutive n,n+1.
as-functor: identities and composites of monotone maps are monotone; this defines a wide subcategory of 046.
why: consecutive test uses that ranks are consecutive integers (truth).
origin: native
compute: given f and its proof; for finite X the condition is decided by |X|−1 comparisons, for infinite X it is undecidable from a program.
engines: none
formal: lean-categories LeanCategories.Foundation.EnumeratedMonotoneSetCat ; mathlib OrderHom, Monotone
needs: 046.induced-order 001.map
test: n↦⌊n/2⌋ on ℕ is monotone. not: x↦−x on ℤ with 0,−1,1,… is monotone.
from: api:067-A01 leaf:067-r01 ; LeanCategories.Foundation.EnumeratedMonotone

### 067.to-enumerated
kind: functor
statement: The inclusion EnumMono→EnumSets, identity on objects and functions; wide and faithful, not full.
as-functor: functor on monotone maps.
why: none
origin: native
compute: identity.
engines: none
formal: lean-categories CasCatalogue.FunctorId.enumeratedMonotoneInclusion
needs: 067.monotone-map 046.enumeration
test: of the 4 maps [2]→[2] three are in the image. not: every isomorphism of 046 is in the image.
from: api:067-A02 leaf:067-r02 ; LeanCategories.Foundation.EnumeratedMonotone

### 067.to-linear-orders
kind: functor
statement: (X,N,e)↦(X,≤_e), f↦f, into linear orders; full and faithful. The order is a well-order of type |X|≤ω, so it factors through well-ordered sets with monotone maps.
as-functor: functor on monotone maps; image: linear orders with finite initial segments {y : y<x}.
why: none
origin: native
compute: total.
engines: none
formal: lean-categories CasCatalogue.FunctorId.enumeratedMonotoneToWellOrdered
needs: 067.monotone-map 009.linear-order 046.induced-order
test: ℤ with 0,−1,1,… goes to an order isomorphic to ℕ. not: the image contains (ℤ,≤) with its usual order.
from: api:067-A02 leaf:067-r02 ; LeanCategories.Foundation.WellOrderedSets

### 067.order-route
kind: cell
statement: The two composites 067→046→Sets and 067→009→Sets are equal: both send (X,N,e) to X.
as-functor: natural isomorphism with identity components.
why: none
origin: derived 067.to-enumerated 046.forget-to-sets 067.to-linear-orders 009.forget-to-sets
compute: identity.
engines: none
formal: lean-categories LeanCategories.Foundation.enumeratedMonotoneToSetsComparison
needs: 067.to-enumerated 067.to-linear-orders 046.forget-to-sets 009.forget-to-sets
test: component at [3] is id. not: the comparison exchanges the first and last element.
from: api:067-A02 leaf:067-r02 ; LeanCategories.Foundation.EnumeratedMonotone

### 067.order-equivalence
kind: theorem
statement: 067.to-linear-orders is an equivalence onto the full subcategory of linear orders L in which {y : y<x} is finite for every x; the inverse sends L to r(x)=#{y<x}, N=|L|, on monotone maps the identity.
as-functor: equivalence of categories, in fact an isomorphism on hom-sets and a bijection between enumerations and such orders on a fixed X.
why: finite {y<x}: (ℤ,≤) and ω+1 are countable linear orders without this property and have no enumeration inducing them (truth).
origin: native
compute: r(x) needs a finite list of the predecessors of x, not only a comparison program.
engines: none
formal: mathlib Nat.Subtype.orderIsoOfNat (infinite sets of naturals) ; new for the equivalence of categories
needs: 067.to-linear-orders
test: (ℕ,≤) corresponds to the identity enumeration. not: every countable well-order arises.
from: api:067-A01 leaf:067-r01 ; LeanCategories.Foundation.WellOrderedSets

### 067.rigid
kind: theorem
statement: The only automorphism of an object is the identity, and |X|=|Y| implies a unique isomorphism X→Y, namely e_Y∘r_X. The groupoid Core(EnumMono) is equivalent to the discrete category ℕ∪{∞}.
as-functor: Core(EnumMono)=Core(EnumPres).
why: none
origin: native
compute: total.
engines: none
formal: mathlib Fin.castOrderIso, OrderIso
needs: 067.monotone-map enumeration-preserving-sets.thin
test: Aut([5])=1 here, of order 120 in 046. not: Aut(ℕ) is infinite here.
from: api:067-A02 leaf:067-r02 ; Mathlib.Order.Fin.Basic

### 067.count-monotone-maps
kind: method
statement: For finite X,Y with m and n points, |Hom(X,Y)|=C(m+n−1,m) (monotone words), with value 1 for m=0 and 0 for n=0<m; the hom-set is enumerated lexicographically by the words of ranks.
as-functor: Hom:EnumMono^op×EnumMono→Sets composed with cardinality on isomorphisms.
why: X finite: Hom(ℕ,[2]) is countably infinite and Hom(ℕ,ℕ) uncountable (truth).
origin: native
compute: total.
engines: Sage: IntegerVectors (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/integer_vector.py) ; GAP: UnorderedTuples NrUnorderedTuples (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: mathlib Sym.card_sym_eq_choose, OrderHom
needs: 067.monotone-map 005.cardinality
test: |Hom([2],[3])|=6. not: |Hom([2],[3])|=9.
from: api:067-A02 leaf:067-r02 ; Mathlib.Data.Sym.Card

### 067.simplex-category
kind: comparison
statement: The full subcategory of 067 on finite nonempty objects is equivalent to the simplex category Δ by [n]↦[n−1]_Δ; including ∅ gives the augmented simplex category Δ_+. Every map of finite objects factors uniquely as a surjection (composite of degeneracies) followed by an injection (composite of faces).
as-functor: equivalence of categories, identity on monotone maps after transport by ranks.
why: finite: ℕ is not isomorphic to any object of Δ_+ (truth).
origin: native
compute: total: sort the image and the fibres.
engines: none
formal: mathlib SimplexCategory.skeletalEquivalence (Δ and the finite nonempty linear orders), AugmentedSimplexCategory, SimplexCategory.image_ι_eq (the factorization) ; new for the equivalence with the finite objects of 067
needs: 067.monotone-map 067.rigid
test: the map [3]→[3] with values 0,2,2 is a degeneracy followed by the face omitting 1. not: the factorization exists with an injection followed by a surjection uniquely.
from: api:067-A01 leaf:067-r01 ; Mathlib.AlgebraicTopology.SimplexCategory.Basic
