# 041-arrows-sets: Arrows of sets
objects: a map f:X→Y of sets.
morphisms: a commutative square (a,b):f→f', a:X→X', b:Y→Y' with f'∘a=b∘f.
kind: both-none
paired-with: none
equality: equality of arrows as maps (same source and target, 001.equal-maps); isomorphism of arrows: a square with a,b bijective, equivalently equal numbers |{y : |f^{-1}(y)|=κ}| for every cardinal κ.
forgets-to: 041.domain, 041.codomain
parallel-routes: domain and codomain: `two functors 041.domain 041.codomain`, related by the transformation 041.arrow-map; Sets→041 through 006: `cell 041.whole-comparison`

### 041.arrow
kind: constructor
statement: f:X→Y as an object. Equivalently a functor from the category {0→1} to Sets, or a family of sets (f^{-1}(y))_{y∈Y} indexed by Y, or a set X with a Y-valued label.
as-functor: the functor category Sets^{·→·}.
why: none
origin: native
compute: from any map.
engines: CAP: MapOfFinSets (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gd)
formal: mathlib CategoryTheory.Arrow, CategoryTheory.Arrow.mk
needs: 001.map
test: n↦n mod 2 on [4] is an object with two fibres of 2 points. not: an object of 041 is determined by its source and target.
from: api:041-A01 leaf:041-r01 ; Mathlib.CategoryTheory.Comma.Arrow

### 041.square
kind: constructor
statement: For f:X→Y, f':X'→Y', a:X→X', b:Y→Y' with f'∘a=b∘f the morphism (a,b). If f is surjective b is determined by a; if f' is injective a is determined by b.
as-functor: composition by pasting squares side by side; vertical pasting gives composition of arrows: a square f→f' and g→g' over the same middle map paste to gf→g'f'.
why: surjective f: for f:∅→[1], b is not determined by a (truth).
origin: native
compute: the equation is decidable for finite X and an equality test in Y', undecidable for X=ℕ.
engines: Catlab: as spans (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/setcat/Limits.jl)
formal: mathlib CategoryTheory.Arrow.homMk, CategoryTheory.CommSq
needs: 041.arrow 001.compose
test: (n↦2n,n↦2n) is a square from id_ℤ to id_ℤ. not: (n↦n+1,id) is.
from: api:041-A01 leaf:041-r01 api:041-A04 leaf:041-r04 ; Mathlib.CategoryTheory.CommSq

### 041.domain
kind: functor
statement: dom(f:X→Y)=X, dom(a,b)=a.
as-functor: evaluation at 0; preserves limits and colimits; left adjoint X↦id_X, right adjoint X↦(X→1).
why: none
origin: native
compute: identity on data.
engines: none
formal: mathlib CategoryTheory.Arrow.leftFunc
needs: 041.square
test: dom(ℤ→ℤ/5)=ℤ. not: dom is full.
from: op:functor:Functor.domain op:poor_man_map:PoorManMap.domain m:sets:domain ; Mathlib.CategoryTheory.Comma.Arrow

### 041.codomain
kind: functor
statement: cod(f:X→Y)=Y, cod(a,b)=b; its fibre over Y is the slice Sets/Y, and it is a bifibration: cartesian lifts are pullback squares, cocartesian lifts composites.
as-functor: evaluation at 1; adjoints Y↦(∅→Y) on the left and Y↦id_Y on the right.
why: none
origin: native
compute: identity on data.
engines: none
formal: mathlib CategoryTheory.Arrow.rightFunc, CategoryTheory.Over ; new for the bifibration
needs: 041.square 001.pullback
test: cod(ℤ→ℤ/5)=ℤ/5. not: the fibre of cod over [2] is Sets.
from: op:functor:Functor.codomain op:poor_man_map:PoorManMap.codomain m:sets:codomain ; Mathlib.CategoryTheory.Comma.Arrow

### 041.arrow-map
kind: map
statement: At f:X→Y the component f:dom(f)→cod(f).
as-functor: natural transformation 041.domain⇒041.codomain, universal: functors C→041 correspond to natural transformations between functors C→Sets.
why: none
origin: native
compute: evaluation of f.
engines: none
formal: mathlib CategoryTheory.Arrow.mk
needs: 041.domain 041.codomain
test: at id_X the component is id_X. not: every component is injective.
from: api:041-A01 leaf:041-r01 ; Mathlib.CategoryTheory.Comma.Arrow

### 041.identity-functor
kind: functor
statement: X↦id_X, h↦(h,h); full and faithful, with cod⊣(X↦id_X)⊣dom.
as-functor: Hom(f:X→Y, id_Z)=Hom(Y,Z) and Hom(id_Z,f:X→Y)=Hom(Z,X).
why: none
origin: native
compute: identity.
engines: none
formal: mathlib CategoryTheory.Arrow.mk (on objects) ; new for the functor and the two adjunctions
needs: 041.arrow 041.domain 041.codomain
test: Hom(id_[2],[3]→[1]) has 9 elements. not: it has 8.
from: api:041-A01 leaf:041-r01 ; Mathlib.CategoryTheory.Comma.Arrow

### 041.whole-comparison
kind: cell
statement: 006.inclusion-to-arrows∘006.whole=041.identity-functor as functors Sets→041.
as-functor: identity components at every set X.
why: none
origin: derived 006.whole 006.inclusion-to-arrows 041.identity-functor
compute: identity.
engines: none
formal: new (definitional)
needs: 006.whole 006.inclusion-to-arrows 041.identity-functor
test: both send ℤ to id_ℤ. not: both send ℤ to ℤ→1.
from: api:001-A09 leaf:001-r09 ; LeanCategories.Foundation.Subsets

### 041.hom-set
kind: method
statement: Hom(f,f')={(a,b)∈Hom(X,X')×Hom(Y,Y') : f'a=bf}, the pullback of f'∘−:Hom(X,X')→Hom(X,Y') and −∘f:Hom(Y,Y')→Hom(X,Y'). For finite sets its size is Σ_{b:Y→Y'}∏_{y}|f'^{-1}(b(y))|^{|f^{-1}(y)|}.
as-functor: 041^op×041→Sets.
why: finite for the count (truth).
origin: derived 001.hom-set 001.pullback
compute: enumerated for finite X,Y,X',Y'.
engines: none
formal: mathlib CategoryTheory.CommaMorphism, CategoryTheory.CommSq
needs: 041.square 001.hom-set 001.pullback
test: Hom([2]→[1],[3]→[1]) has 9 elements. not: it has |[3]|^{|[2]|}·2 elements.
from: api:041-A03 leaf:041-r03 ; Mathlib.CategoryTheory.Comma.Arrow

### 041.isomorphism
kind: method
statement: (a,b) is an isomorphism iff a and b are bijective; its inverse is (a^{-1},b^{-1}). f≅f' iff for every cardinal κ the sets {y : |f^{-1}(y)|=κ} and {y' : |f'^{-1}(y')|=κ} have equal cardinality.
as-functor: isomorphisms of the functor category are pointwise.
why: choosing bijections of all fibres uses choice for infinite Y (choice).
origin: native
compute: for finite sets: sort fibre sizes, then match.
engines: none
formal: mathlib CategoryTheory.Arrow.isoMk
needs: 041.square 002.iso 001.fibre
test: maps [3]→[2] with fibre sizes (2,1) and (1,2) are isomorphic. not: |X|=|X'| and |Y|=|Y'| imply f≅f'.
from: api:041-A03 leaf:041-r03 api:041-A05 leaf:041-r05 ; Mathlib.CategoryTheory.Comma.Arrow

### 041.limits-and-colimits
kind: universal
statement: All limits and colimits exist and are computed on domains and codomains separately; the comparison map is induced. Terminal id_1, initial id_∅.
as-functor: dom and cod jointly create them.
why: none
origin: derived 001.limit-map
compute: as 001.limit and 001.colimit.
engines: CAP: DirectProductFunctorial CoproductFunctorial (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd)
formal: mathlib CategoryTheory.Arrow.hasLimits, CategoryTheory.Arrow.hasColimits, CategoryTheory.Comma.coneOfPreservesIsLimit, CategoryTheory.Comma.coconeOfPreservesIsColimit (componentwise)
needs: 041.arrow 001.limit 001.colimit 001.limit-map
test: (f×g)(x,y)=(f(x),g(y)). not: the product of f and g is the map X×X'→Y⊔Y'.
from: op:cartesian_product:CartesianProductsCategory.CartesianProducts api:041-A04 leaf:041-r04 ; Mathlib.CategoryTheory.Limits.FunctorCategory.Basic

### 041.image-factorization
kind: functor
statement: f:X→Y factors as X→im f→Y, surjection followed by injection; a square (a,b) induces im f→im f', y↦b(y).
as-functor: 041→041×_{Sets}041 (epi arrow, mono arrow with common middle object); the middle object is the functor im:041→Sets.
why: none
origin: derived 001.image 001.mono-epi-factorisation
compute: as 001.image.
engines: CAP: CoastrictionToImage ImageEmbedding (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; GAP: ImagesSource (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.Limits.Types.monoFactorisation, CategoryTheory.Limits.image.map
needs: 041.square 001.image 001.mono-epi-factorisation
test: n↦n² on {−1,0,1} factors through {0,1}. not: im f is the codomain of f for every f.
from: api:041-A04 leaf:041-r04 ; Mathlib.CategoryTheory.Limits.Shapes.Images

### 041.graph
kind: functor
statement: Γ_f={(x,f(x))}⊆X×Y, the subobject given by (id_X,f):X→X×Y; x↦(x,f(x)) is a bijection X→Γ_f.
as-functor: 041→006-subobjects-sets, (a,b)↦(a,a×b).
why: none
origin: derived 001.product 006.from-mono
compute: decidable when Y has an equality test; listed when X is.
engines: GAP: UnderlyingRelation (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib Function.graph, Set.graphOn
needs: 006.from-mono 001.product 041.square
test: (3,9) lies in the graph of n↦n². not: every subset of X×Y is a graph.
from: api:041-A04 leaf:041-r04 ; Mathlib.Data.Set.Prod

### 041.functor-action
kind: functor
statement: For F:Sets→D the functor Arr(F):041→Arr(D), f↦F(f), (a,b)↦(F(a),F(b)); Arr(GF)=Arr(G)Arr(F), Arr(id)=id; a transformation F⇒G gives the square with sides F(f),G(f).
as-functor: 2-functor Arr=Fun({0→1},−) applied to F.
why: none
origin: native
compute: whenever F is computable on maps.
engines: none
formal: mathlib CategoryTheory.Functor.mapArrow, CategoryTheory.Functor.mapArrowFunctor (action on transformations)
needs: 041.square categories.functor
test: Arr(P) sends f to the direct image map P(X)→P(Y). not: Arr(F) preserves injections for every F.
from: api:041-A02 leaf:041-r02 ; Mathlib.CategoryTheory.Comma.Arrow

### 041.fibres-family
kind: comparison
statement: f:X→Y ↦ (f^{-1}(y))_{y∈Y} and (X_y)_{y}↦(∐X_y→Y) are mutually inverse up to isomorphism; a square corresponds to b:Y→Y' and maps f^{-1}(y)→f'^{-1}(b(y)).
as-functor: equivalence of 041 with the category of families of sets (Grothendieck construction of Y↦Sets^Y), over Sets by cod.
why: none
origin: native
compute: total; needs fibres, by search for infinite X.
engines: none
formal: mathlib Equiv.sigmaFiberEquiv (the bijection on objects) ; new for the equivalence
needs: 041.arrow 001.fibre 001.indexed-pairs 060.to-families
test: the family (1,2,0) over [3] corresponds to a map [3]→[3]. not: the family determines X as a subset of a fixed set.
from: api:001-A64 leaf:001-r64 ; Mathlib.Logic.Equiv.Basic

### 041.element-family
kind: constructor
statement: A family (y_i)_{i∈I} of points of Y is the map I→Y, i↦y_i; I is its set of keys, its image the set of values; a family of sets is the case Y=set of sets of a universe.
as-functor: the object I→Y of 041; reindexing by h:J→I is composition y∘h, mapping by g:Y→Z is g∘y.
why: none
origin: native
compute: total from a program or a finite table.
engines: Sage: Family FiniteFamily LazyFamily TrivialFamily (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/family.pyx)
formal: mathlib CategoryTheory.Discrete.functor, Set.range
needs: 041.arrow
test: (n²)_{n∈[3]} has values {0,1,4}. not: a family with keys I has |I| different values.
from: m:sets:AbstractFamily m:sets:Family m:sets:FiniteFamily m:sets:FiniteFamilyWithHiddenKeys m:sets:LazyFamily m:sets:TrivialFamily m:sets:EnumeratedFamily m:sets:keys m:sets:values m:sets:map m:sets:has_key m:sets:hidden_keys ; Sage sets/family

### 041.zip-families
kind: method
statement: For families y:I→Y, z:I→Z with the same keys and g:Y×Z→W the family i↦g(y_i,z_i); the family of pairs i↦(i,y_i) is the list of items.
as-functor: composition of (y,z):I→Y×Z with g.
why: same keys: outside the common keys one factor has no value (truth).
origin: derived 001.product 001.compose
compute: total.
engines: Sage: zip items (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/family.pyx)
formal: mathlib Function.comp, List.map
needs: 041.element-family 001.product
test: (1,2,3) and (4,5,6) with + give (5,7,9). not: zipping needs no agreement of the keys.
from: m:sets:zip m:sets:items ; Sage sets/family

### 041.inverse-family
kind: method
statement: For an injective family y:I→Y the map im y→I sending y_i to i.
as-functor: the inverse in Core(Sets) of the coastriction I→im y.
why: injective: (a,a) has no inverse (truth).
origin: derived 001.factor-through-mono 002.iso
compute: table inversion for finite I with equality test on Y; search for listed I.
engines: Sage: inverse_family (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/family.pyx)
formal: mathlib Equiv.ofInjective, Function.invFun
needs: 041.element-family 002.iso
test: (3↦a,5↦b) inverts to (a↦3,b↦5). not: it exists for constant families with 2 keys.
from: api:041-A05 leaf:041-r05 ; Sage sets/family
