# 060-slice-sets: Slice of sets over B
objects: for a fixed set B, a map p:X→B; equivalently a family of sets (X_b)_{b∈B}, or a set X with a grade in B for each point.
morphisms: f:X→Y with q∘f=p; equivalently a family of maps f_b:X_b→Y_b.
kind: both-none
paired-with: none
equality: objects over B are isomorphic iff |p^{-1}(b)|=|q^{-1}(b)| for all b; maps over B are equal iff equal as maps X→Y.
forgets-to: 060.domain, 060.fibre
parallel-routes: Sets/A→Sets/B→Sets and Sets/A→Sets for h:A→B: `cell 060.sum-domain`; h_! and Π_h: `two functors 060.sum 060.dependent-product`

### 060.object
kind: constructor
statement: p:X→B as an object of Sets/B; Sets/1≅Sets, Sets/∅≅1, Sets/[2]≃Sets×Sets.
as-functor: fibre of 041.codomain over B.
why: none
origin: native
compute: from any map.
engines: Sage: SetsWithGrading (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_with_grading.py)
formal: mathlib CategoryTheory.Over
needs: 041.arrow
test: n↦n mod 3 makes ℤ an object over ℤ/3. not: X alone determines the object.
from: api:060-A01 leaf:060-r01 cat:sets_with_grading:SetsWithGrading op:sets_with_grading:SetsWithGrading.ParentMethods.grading_set ; Mathlib.CategoryTheory.Comma.Over.Basic

### 060.iterated-slice
kind: comparison
statement: For p:X→B the category (Sets/B)/p of maps over B into X is isomorphic to Sets/X: (f:(Y,q)→(X,p))↦(f:Y→X), inverse f↦((Y,p∘f),f). Subobjects of p in Sets/B are the subsets of X.
as-functor: isomorphism of categories, identity on maps; the forgetful functor (Sets/B)/p→Sets/B becomes p_!:Sets/X→Sets/B.
why: none
origin: native
compute: identity on data.
engines: none
formal: mathlib CategoryTheory.Over.iteratedSliceEquiv (as an equivalence of categories), Types.monoOverEquivalenceSet (subobjects of a set)
needs: 060.object 060.morphism
test: for B=1 it is the identity of Sets/X. not: (Sets/B)/p≅Sets/B for every p.
from: ; Mathlib/CategoryTheory/Comma/Over/Basic.lean

### 060.morphism
kind: constructor
statement: f:X→Y with q(f(x))=p(x) for all x.
as-functor: composition as in Sets; f is an isomorphism, mono or epi over B iff it is in Sets.
why: none
origin: native
compute: condition decidable for finite X and equality test on B.
engines: none
formal: mathlib CategoryTheory.Over.homMk, CategoryTheory.Over.isoMk
needs: 060.object
test: x↦−x is a map over |·|:ℤ→ℕ. not: x↦x+1 is.
from: api:060-A01 leaf:060-r01 ; Mathlib.CategoryTheory.Comma.Over.Basic

### 060.domain
kind: functor
statement: Σ_B:Sets/B→Sets, (p:X→B)↦X. It is faithful, creates colimits and connected limits, and is left adjoint to B^*:Z↦(Z×B→B).
as-functor: Hom(X,Z)≅Hom_B(p, Z×B→B), g↦(g,p).
why: connected: the terminal object id_B goes to B, not to 1 (truth).
origin: native
compute: identity on data.
engines: none
formal: mathlib CategoryTheory.Over.forget, CategoryTheory.Over.forgetAdjStar
needs: 060.morphism 001.product
test: Σ_B(id_B)=B. not: Σ_B preserves binary products.
from: api:060-A01 leaf:060-r01 ; Mathlib.CategoryTheory.Comma.Over.Basic

### 060.fibre
kind: method
statement: X_b=p^{-1}(b)={x : p(x)=b}, the pullback along b:1→B; in graded language the component of grade b; p(x) is the grade of x.
as-functor: for fixed b a functor Sets/B→Sets, f↦f_b, preserving limits and colimits.
why: equality test on B for membership (computability).
origin: derived 001.fibre 060.base-change
compute: predicate p(x)=b; listed by search; finite list only if a bound on X_b is known.
engines: Sage: graded_component grading (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_with_grading.py) ; CAP: Preimage (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib Set.preimage, Equiv.sigmaFiberEquiv
needs: 060.object 001.fibre 060.base-change
test: words over [2] graded by length: X_3 has 8 elements. not: every fibre is nonempty.
from: op:sets_with_grading:SetsWithGrading.ParentMethods.graded_component op:sets_with_grading:SetsWithGrading.ParentMethods.grading op:sets_with_grading:SetsWithGrading.ParentMethods.subset ; Sage sets_with_grading

### 060.to-families
kind: comparison
statement: Fib:Sets/B→Sets^B, (p)↦(p^{-1}(b))_b and Tot:(X_b)_b↦(∐X_b→B) are inverse equivalences: x↦(p(x),x) is a bijection X→∐p^{-1}(b) over B.
as-functor: equivalence of categories, natural in B: base change along h:A→B corresponds to reindexing (X_b)↦(X_{h(a)}).
why: none
origin: native
compute: Tot total; Fib by predicates.
engines: none
formal: mathlib Equiv.sigmaFiberEquiv (the bijection on objects) ; new for the equivalence of categories
needs: 060.object 060.fibre 001.indexed-pairs
test: families over [2] are pairs of sets. not: Tot is an isomorphism of categories (fibres are replaced by labelled copies).
from: api:060-A01 leaf:060-r01 con:Graded ; Mathlib.Logic.Equiv.Basic

### 060.base-change
kind: functor
statement: For h:A→B, h^*:Sets/B→Sets/A, (X→B)↦(A×_B X→A), (h^*X)_a=X_{h(a)}. Coherent isomorphisms (hk)^*≅k^*h^*, id^*≅id.
as-functor: functor on maps over B; preserves all limits and colimits.
why: none
origin: native
compute: total from h; listed X: 046.fibre-traversal.
engines: CAP: FiberProduct (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd) ; Catlab: pullback (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/setcat/Limits.jl)
formal: mathlib CategoryTheory.Over.pullback
needs: 060.object 001.pullback
test: along [1]→[2], 0↦1, a pair (X_0,X_1) goes to X_1. not: h^* is full for every h.
from: api:060-A02 leaf:060-r02 ; Mathlib.CategoryTheory.Comma.Over.Pullback

### 060.sum
kind: functor
statement: For h:A→B, h_!:Sets/A→Sets/B, (p:X→A)↦(h∘p); (h_!X)_b=∐_{h(a)=b}X_a. h_!⊣h^* with unit X→A×_B X, x↦(p(x),x), counit the projection A×_B Y→Y.
as-functor: functor on maps over A; preserves colimits and connected limits.
why: none
origin: derived 001.compose 060.base-change
compute: total.
engines: none
formal: mathlib CategoryTheory.Over.map, CategoryTheory.Over.mapPullbackAdj
needs: 060.base-change 001.compose
test: h:[2]→[1]: (X_0,X_1)↦X_0⊔X_1. not: h_! preserves the terminal object for every h.
from: api:060-A02 leaf:060-r02 ; Mathlib.CategoryTheory.Comma.Over.Pullback

### 060.sum-domain
kind: cell
statement: Σ_B∘h_!=Σ_A for h:A→B; h_!k_!=(hk)_!.
as-functor: identity components.
why: none
origin: derived 060.sum 060.domain
compute: identity.
engines: none
formal: mathlib CategoryTheory.Over.mapForget, CategoryTheory.Over.mapComp
needs: 060.sum 060.domain
test: both send p:X→A to X. not: Σ_A∘h^*=Σ_B.
from: api:060-A02 leaf:060-r02 ; Mathlib.CategoryTheory.Comma.Over.Basic

### 060.dependent-product
kind: functor
statement: For h:A→B, Π_h:Sets/A→Sets/B with (Π_hX)_b=∏_{h(a)=b}X_a, the set of sections of X over h^{-1}(b). h^*⊣Π_h.
as-functor: right adjoint of 060.base-change; for B=1 the set of sections of p:X→A.
why: fibres of h finite for enumerability: over a fibre ℕ with X_a=[2] the product is uncountable (truth).
origin: native
compute: finite fibres of h given as lists and enumerated X_a: 046.product-traversal.
engines: CAP: ExponentialOnObjects case A→1 constant family (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; GAP: Cartesian (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: mathlib CategoryTheory.Over.sections, CategoryTheory.Over.toOverSectionsAdj (case B = 1) ; new for a general map h
needs: 060.base-change 060.to-families 001.product
test: h:[2]→[1]: (X_0,X_1)↦X_0×X_1. not: Π_h preserves coproducts for every h.
from: api:060-A02 leaf:060-r02 ; Mathlib.CategoryTheory.LocallyCartesianClosed.Sections

### 060.beck-chevalley
kind: theorem
statement: For a pullback square with k:C→B, h:A→B, h':D→C, k':D→A: k^*h_!≅h'_!k'^* and k^*Π_h≅Π_{h'}k'^*.
as-functor: invertible mates between functors Sets/A→Sets/C.
why: pullback square: D=∅ with A=B=C=1 gives X on the left and ∅ on the right (truth).
origin: native
compute: components are reindexings of the fibres.
engines: none
formal: new from CategoryTheory.Over.mapPullbackAdj and CategoryTheory.mateEquiv
needs: 060.sum 060.dependent-product 060.base-change
test: (k^*h_!X)_c=∐_{h(a)=k(c)}X_a=(h'_!k'^*X)_c. not: it holds for every commutative square.
from: api:060-A02 leaf:060-r02 ; Mathlib.CategoryTheory.Adjunction.Mates

### 060.limits
kind: universal
statement: Sets/B has all limits, fibrewise: terminal id_B, product X×_B Y, equalizer as in Sets, (lim X_j)_b=lim (X_j)_b.
as-functor: limit of a diagram D in Sets/B= limit in Sets of D augmented by B.
why: none
origin: derived 001.limit 001.pullback
compute: as 001.limit.
engines: CAP: FiberProduct (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd) ; Catlab: limit (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/setcat/Limits.jl)
formal: mathlib CategoryTheory.Limits.Types.pullbackLimitCone (binary products over B) ; new for the fibrewise description
needs: 060.object 001.limit 001.pullback
test: the product of ℤ→ℤ/2 with itself is {(m,n) : m≡n mod 2}. not: it is ℤ×ℤ.
from: api:060-A03 leaf:060-r03 ; Mathlib.CategoryTheory.Limits.Constructions.Over.Basic

### 060.colimits
kind: universal
statement: Sets/B has all colimits, created by Σ_B: initial ∅→B, coproduct (p,q):X⊔Y→B, colimits fibrewise.
as-functor: colim of a diagram in Sets with its induced map to B.
why: none
origin: derived 001.colimit 060.domain
compute: as 001.colimit.
engines: CAP: Coproduct (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd) ; Catlab: colimit (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/setcat/Colimits.jl)
formal: mathlib CategoryTheory.Over.createsColimitsOfSize
needs: 060.domain 001.colimit
test: (X⊔Y)_b=X_b⊔Y_b. not: the initial object is id_B for B≠∅.
from: api:060-A03 leaf:060-r03 ; Mathlib.CategoryTheory.Limits.Over

### 060.exponential
kind: universal
statement: For X,Y over B the object Y^X over B with (Y^X)_b=Hom(X_b,Y_b); Hom_B(Z×_B X,Y)≅Hom_B(Z,Y^X). Sets/B is cartesian closed with subobject classifier Ω×B→B, a topos.
as-functor: Y^X=Π_p p^*Y; right adjoint to −×_B X.
why: fibres X_b finite for enumerability (truth: [2]^ℕ).
origin: derived 060.dependent-product 060.base-change
compute: finite listed X_b.
engines: none
formal: new for mathlib CategoryTheory.Over, by CategoryTheory.MonoidalClosed
needs: 060.dependent-product 060.limits
test: |(Y^X)_b|=|Y_b|^{|X_b|}. not: Σ_B(Y^X)=Hom(X,Y).
from: api:060-A03 leaf:060-r03 ; survey 1.8

### 060.sections
kind: method
statement: Γ(p)={s:B→X : p∘s=id_B}=Hom_B(id_B,p)=∏_b X_b; nonempty if all X_b are nonempty.
as-functor: Sets/B→Sets, right adjoint of Z↦(Z×B→B).
why: nonemptiness for infinite B is the axiom of choice (choice).
origin: derived 060.dependent-product 001.section
compute: finite B and enumerated fibres.
engines: none
formal: mathlib CategoryTheory.Over.sections, CategoryTheory.SplitEpi
needs: 060.dependent-product 001.section
test: q:[4]→[2] with fibres of size 2 has 4 sections. not: ℕ→ℕ,n↦2n has a section.
from: api:060-A02 leaf:060-r02 ; Mathlib.CategoryTheory.LocallyCartesianClosed.Sections

### 060.descent
kind: theorem
statement: For a surjection h:A→B, h^* is an equivalence of Sets/B with sets Y→A equipped with isomorphisms φ_{a,a'}:Y_a→Y_{a'} for h(a)=h(a'), with φ_{a',a''}φ_{a,a'}=φ_{a,a''}.
as-functor: h^* followed by the canonical descent datum; inverse: quotient of Y by y~φ(y).
why: surjective: for ∅→1 the target category is trivial and Sets/1 is not (truth).
origin: native
compute: quotient by a decidable relation.
engines: none
formal: new from CategoryTheory.Pseudofunctor.DescentData and CategoryTheory.Pseudofunctor.isEquivalence_toDescentData, which need that Sets/(−) is a stack for the surjections
needs: 060.base-change 001.quotient 073.from-relation
test: over [2]→[1], (X_0,X_1,φ:X_0≅X_1) descends to X_0. not: every family over A descends.
from: api:060-A02 leaf:060-r02 ; Mathlib.CategoryTheory.EffectiveEpi.Basic

### 060.classification
kind: theorem
statement: X≅Y over B iff |X_b|=|Y_b| for all b; Aut_B(X)=∏_b Perm(X_b).
as-functor: isomorphism classes of objects of Sets/B are functions B→Cardinals.
why: choice of a bijection for each b (choice).
origin: native
compute: finite fibres over finite B.
engines: none
formal: mathlib CategoryTheory.Over.isoMk, Cardinal.eq
needs: 060.to-families 002.exists-isomorphism
test: over [2] sizes (2,1) and (1,2) are not isomorphic. not: |X|=|Y| implies X≅Y over B.
from: api:060-A01 leaf:060-r01 ; Mathlib.CategoryTheory.Comma.Over.Basic

### 060.monoid-graded-product
kind: constructor
statement: For a monoid (I,+,0) and X,Y over I the graded product X⊗Y=X×Y with grade p(x)+q(y): (X⊗Y)_n=∐_{i+j=n}X_i×Y_j, unit 1→I at 0. It differs from the product X×_I Y of Sets/I.
as-functor: Sets/I×Sets/I→Sets/I, the composite of external product with (+)_!; monoidal, symmetric if I is commutative.
why: a monoid structure on I: needed for the associativity and unit isomorphisms (truth).
origin: derived 001.product 060.sum
compute: finite components if {(i,j) : i+j=n} is finite and listed, as for I=ℕ.
engines: Sage: FiniteWords length grading (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/words/words.py)
formal: mathlib CategoryTheory.GradedObject.Monoidal.tensorObj, Finset.antidiagonal
needs: 060.sum 001.product 012.monoid
test: for words over 2 letters graded by length, (A*⊗A*)_3 has 4·8=32 points. not: (X⊗Y)_n=X_n×Y_n.
from: op:sets_with_grading:SetsWithGrading.ParentMethods.generating_series ; Mathlib.CategoryTheory.GradedObject.Monoidal

### 060.generating-series
kind: method
statement: For X→ℕ with finite fibres the power series Σ_n|X_n|t^n∈ℤ[[t]]; coproduct ↦ sum, graded product ↦ product.
as-functor: isomorphism classes of finite-fibred objects of Sets/ℕ, a semiring homomorphism to ℕ[[t]]; for grades in ℕ^k k variables.
why: finite fibres: ℤ→{0} has no coefficient (truth). ℕ-grading (locally finite addition): over ℤ the product series need not exist (truth).
origin: native
compute: coefficientwise if each |X_n| is computable; closed form only with extra structure.
engines: Sage: generating_series (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_with_grading.py)
formal: mathlib PowerSeries.mk, Finset.HasAntidiagonal.antidiagonal
needs: 060.fibre 060.monoid-graded-product 005.cardinality
test: words on 2 letters by length: 1/(1−2t). not: the series of X×_ℕ Y is the product of the series.
from: op:sets_with_grading:SetsWithGrading.ParentMethods.generating_series ; Sage sets_with_grading
