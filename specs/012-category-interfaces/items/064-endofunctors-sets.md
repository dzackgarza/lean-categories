# 064-endofunctors-sets: Endofunctors of sets
objects: a functor F:Sets→Sets; no accessibility is assumed (the covariant power set functor is an object and is not accessible). For accessible F the transformations F⇒G form a set; for general F they form a class, so the category is locally small only on the full subcategory of accessible functors.
morphisms: natural transformations F⇒G. The category is also strict monoidal under composition, with unit id_Sets.
kind: both-none
paired-with: none
equality: equality of functors (on objects and maps) is not a useful notion; natural isomorphism is. Transformations are equal iff all components are; for a representable or polynomial source finitely many component values decide it (064.yoneda-polynomial).
forgets-to: 064.evaluate
parallel-routes: ev_X(G∘F) and ev_{F(X)}(G): `cell 064.evaluate-composite`; the two orders of vertical and horizontal composition: `cell 064.interchange`

### 064.functor
kind: constructor
statement: F with F(f):F(X)→F(Y) for f:X→Y, F(id)=id, F(gf)=F(g)F(f).
as-functor: an object of categories.functor-category for Sets,Sets.
why: none
origin: native
compute: F(f)(t) for computable f and t∈F(X), for functors given by terms (064.polynomial, lists, finite subsets, compositions, products, coproducts).
engines: CAP: CapFunctor (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.Functor
needs: 001.map categories.functor
test: X↦X×X with f×f. not: X↦X^X extends to a functor on all maps by f↦(h↦fhf).
from: api:064-A01 leaf:064-r01 ; Mathlib.CategoryTheory.Functor.Basic

### 064.transformation
kind: constructor
statement: η=(η_X:F(X)→G(X)) with G(f)∘η_X=η_Y∘F(f) for all f:X→Y; for families of functions the naturality is an equation to be proved.
as-functor: morphisms of the category.
why: none
origin: native
compute: components at a given X; naturality itself quantifies over all sets and is proved, not tested.
engines: CAP: NaturalTransformation (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.NatTrans
needs: 064.functor
test: x↦(x,x):X→X×X. not: a natural transformation X×X→X exists besides the two projections.
from: api:064-A01 leaf:064-r01 cat:sets_cat:Sets.MorphismMethods ; Mathlib.CategoryTheory.NatTrans

### 064.evaluate
kind: method
statement: ev_X(F)=F(X), ev_X(η)=η_X; ev(F,f)=F(f).
as-functor: End(Sets)×Sets→Sets; ev_X preserves limits and colimits; jointly over X they reflect isomorphisms.
why: none
origin: native
compute: as 064.functor.
engines: CAP: ApplyFunctor ApplyNaturalTransformation (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.evaluation
needs: 064.functor 064.transformation
test: ev_{[2]}(List) contains (0,1,1). not: ev_{[1]} is faithful.
from: api:064-A01 leaf:064-r01 api:064-A05 leaf:064-r05 ; Mathlib.CategoryTheory.Products.Basic

### 064.compose
kind: method
statement: (G∘F)(X)=G(F(X)), (G∘F)(f)=G(F(f)); strictly associative and unital.
as-functor: End(Sets)×End(Sets)→End(Sets), the tensor product.
why: none
origin: native
compute: from components.
engines: CAP: PreCompose (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.Functor.comp, CategoryTheory.endofunctorMonoidalCategory
needs: 064.functor
test: List∘(−×[2]) sends [1] to lists over [2]. not: composition is commutative up to isomorphism.
from: api:064-A01 leaf:064-r01 api:064-A05 leaf:064-r05 ; Mathlib.CategoryTheory.Functor.Basic

### 064.evaluate-composite
kind: cell
statement: ev_X(G∘F)=ev_{F(X)}(G).
as-functor: equality natural in F and G.
why: none
origin: derived 064.evaluate 064.compose
compute: identity.
engines: none
formal: mathlib CategoryTheory.Functor.comp
needs: 064.evaluate 064.compose
test: X=[2], F=G=(X↦X²): 16 points. not: ev_X(G∘F)≅ev_X(G)×ev_X(F) for F=G=(X↦1⊔X), X=[2] (4 and 9 points).
from: api:064-A01 leaf:064-r01 ; Mathlib.CategoryTheory.Functor.Basic

### 064.vertical-composite
kind: method
statement: (θ∘η)_X=θ_X∘η_X for F⇒G⇒H; id_F; η is invertible iff every η_X is bijective, with inverse components η_X^{-1}.
as-functor: composition of the category.
why: none
origin: native
compute: componentwise.
engines: CAP: NaturalTransformation (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.NatTrans.vcomp, CategoryTheory.NatIso.ofComponents
needs: 064.transformation
test: reversal∘reversal=id on List. not: a transformation with injective components has a natural retraction.
from: api:064-A02 leaf:064-r02 ; Mathlib.CategoryTheory.NatTrans

### 064.horizontal-composite
kind: method
statement: For η:F⇒G, θ:H⇒K: (θ*η)_X=θ_{G(X)}∘H(η_X)=K(η_X)∘θ_{F(X)}:HF(X)→KG(X). Whiskerings: Hη=(H(η_X)), θF=(θ_{F(X)}).
as-functor: the composition functor on morphisms.
why: none
origin: native
compute: componentwise from the functor actions.
engines: CAP: HorizontalPreComposeNaturalTransformationWithFunctor HorizontalPreComposeFunctorWithNaturalTransformation (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.NatTrans.hcomp, CategoryTheory.Functor.whiskerLeft, CategoryTheory.Functor.whiskerRight
needs: 064.compose 064.vertical-composite
test: η=(x↦(x,x)), H=List: (0,1)↦((0,0),(1,1)). not: (Hη)_X=η_{H(X)}: the latter sends (0,1) to ((0,1),(0,1)).
from: api:064-A02 leaf:064-r02 api:064-A05 leaf:064-r05 ; Mathlib.CategoryTheory.Whiskering

### 064.interchange
kind: cell
statement: (θ'∘θ)*(η'∘η)=(θ'*η')∘(θ*η).
as-functor: for η:F⇒F', η':F'⇒F'', θ:H⇒H', θ':H'⇒H'' an equality of transformations HF⇒H''F''; it says that 064.compose is a functor.
why: none
origin: derived 064.horizontal-composite 064.vertical-composite
compute: identity.
engines: none
formal: mathlib CategoryTheory.NatTrans.exchange
needs: 064.horizontal-composite 064.vertical-composite
test: whiskering before or after composing gives equal maps on List. not: θ*η=η*θ.
from: api:064-A02 leaf:064-r02 ; Mathlib.CategoryTheory.NatTrans

### 064.limits-and-colimits
kind: universal
statement: (lim F_j)(X)=lim F_j(X), (colim F_j)(X)=colim F_j(X), with componentwise structure maps and mediators; empty product: constant 1, empty coproduct: constant ∅.
as-functor: created by the evaluations jointly; 064.compose preserves both in its left variable: (lim G_j)∘F=lim(G_j∘F).
why: none
origin: derived 001.limit-map categories.evaluation
compute: componentwise as 001.limit and 001.colimit.
engines: none
formal: mathlib CategoryTheory.Limits.evaluationJointlyReflectsLimits, CategoryTheory.Limits.combinedIsLimit
needs: 064.evaluate 001.limit 001.colimit 001.limit-map categories.evaluation
test: (F×G)(X)=F(X)×G(X). not: G∘(F⊔F')=GF⊔GF' for G=X↦X².
from: api:064-A02 leaf:064-r02 ; Mathlib.CategoryTheory.Limits.FunctorCategory.Basic

### 064.representable
kind: constructor
statement: For a set A, y_A(X)=X^A=Hom(A,X), f↦f∘−; natural in A contravariantly. y_1≅id, y_∅≅1, y_{A⊔B}≅y_A×y_B, y_B∘y_A≅y_{A×B}.
as-functor: Sets^op→End(Sets), A↦y_A, full and faithful.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.coyoneda, CategoryTheory.Coyoneda.fullyFaithful ; new for the isomorphisms with products and composites
needs: 064.functor 001.hom-set
test: y_{[2]}(X)=X². not: List is representable.
from: api:064-A04 leaf:064-r04 ; Mathlib.CategoryTheory.Yoneda

### 064.product-exponential-adjunction
kind: cell
statement: (−×A)⊣(−)^A: unit η_X(x)=(a↦(x,a)), counit ε_Y(h,a)=h(a), transposes f↦(x↦(a↦f(x,a))) and g↦((x,a)↦g(x)(a)); triangle identities. The joint functor (−)^(−):Sets^op×Sets→Sets is (u,v)↦(h↦v∘h∘u).
as-functor: adjunction between two objects of End(Sets), natural in A∈Sets^op.
why: none
origin: native
compute: total on programs.
engines: CAP: CartesianLeftEvaluationMorphism CartesianLeftCoevaluationMorphism (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib CategoryTheory.Adjunction, CategoryTheory.MonoidalClosed.curry
needs: 064.transformation 001.hom-set 001.curry
test: ε(h,a) for h=(n↦n²), a=3 is 9. not: (−×A) is right adjoint to (−)^A for |A|=2.
from: api:064-A03 leaf:064-r03 api:064-A04 leaf:064-r04 ; Mathlib.CategoryTheory.Monoidal.Closed.Types

### 064.polynomial
kind: constructor
statement: For p:E→S, F_p(X)=∐_{s∈S}X^{E_s}: elements (s,E_s→X), f acts by composition. Closed under products, coproducts, composition; F_p preserves connected limits. Examples: id, A×X+B, X², List (S=ℕ, E_n=[n]).
as-functor: from families (S,E) to End(Sets); F_p=Σ_S∘Π_p∘E^*.
why: connected limits only: List does not preserve the terminal object (truth).
origin: native
compute: elements are pairs of a shape and a table; enumerated if S and X are enumerated and the E_s finite.
engines: CAP: ExponentialOnObjects (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib PFunctor, PFunctor.Obj, PFunctor.map, PFunctor.comp ; new for products, coproducts and connected limits
needs: 064.representable 064.limits-and-colimits 060.dependent-product
test: S=[2] with E_0=∅,E_1=[2]: X↦1⊔X², on [3] 10 points. not: P_fin is polynomial (it does not preserve pullbacks).
from: api:064-A04 leaf:064-r04 ; Mathlib.Data.PFunctor.Univariate.Basic

### 064.yoneda-polynomial
kind: theorem
statement: Nat(X^A,G)≅G(A) by η↦η_A(id_A); hence Nat(F_p,G)≅∏_{s∈S}G(E_s), and Nat(F_p,F_q)≅∏_s∐_tE_s^{E'_t}.
as-functor: natural in A,G.
why: none
origin: native
compute: for finite S,E and computable G: a transformation is a table (G(E_s)-values), equality of transformations is decidable if equality in G(E_s) is.
engines: none
formal: mathlib CategoryTheory.coyonedaEquiv, CategoryTheory.coyonedaLemma (naturality in A and G) ; new for transformations between polynomial functors
needs: 064.representable 064.polynomial 064.transformation
test: Nat(X²,X²) has 4 elements. not: Nat(List,List) has only identity and reversal.
from: api:064-A04 leaf:064-r04 ; Mathlib.CategoryTheory.Yoneda

### 064.list-functor
kind: functor
statement: List(X)=X*, List(f)=f letterwise; unit x↦(x), multiplication: concatenation of a list of lists; a monad.
as-functor: polynomial functor with S=ℕ; monad with algebras the monoids.
why: none
origin: native
compute: total.
engines: GAP: Concatenation (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd) ; Sage: FiniteWords (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/words/words.py)
formal: lean-categories LeanCategories.Foundation.listFunctor ; mathlib CategoryTheory.ofTypeMonad
needs: 001.lists 064.monad
test: μ(((0),(1,1)))=(0,1,1). not: μ is injective.
from: api:064-A05 leaf:064-r05 ; LeanCategories.Foundation.ListFunctor

### 064.list-reversal
kind: cell
statement: rev_X:X*→X*, (x_1,…,x_n)↦(x_n,…,x_1), a natural isomorphism List⇒List with rev∘rev=id. rev∘η=η and rev_X∘μ_X=μ_X∘rev_{List X}∘List(rev_X)=μ_X∘(rev*rev)_X, so rev is an automorphism of the monad List; on algebras it induces M↦M^op on monoids. The components rev_X are antihomomorphisms, not homomorphisms, of the monoids X*.
as-functor: an automorphism of order 2 of the object List and of the monad (List,η,μ).
why: none
origin: native
compute: total.
engines: GAP: Reversed (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: lean-categories CasCatalogue.Foundation.Lists.listReverseCell ; mathlib List.reverse
needs: 064.list-functor 064.transformation
test: rev(0,1,1)=(1,1,0). not: rev(uv)=rev(u)rev(v) for u=(0),v=(1).
from: api:064-A05 leaf:064-r05 ; LeanCategories.Foundation.ListFunctor

### 064.powerset-functors
kind: functor
statement: Covariant P with P(f)=f(−) direct image; submonad P_fin. Unit x↦{x}, multiplication 𝒜↦⋃𝒜. Contravariant P with P(f)=f^{-1}(−) is a functor Sets^op→Sets, self-adjoint on the right: Hom(X,P(Y))≅Hom(Y,P(X)).
as-functor: monads on Sets; algebras: complete join-semilattices for P, join-semilattices with least element for P_fin.
why: covariant and contravariant are two functors; no isomorphism between their actions exists since they have different variance (truth).
origin: native
compute: P_fin total with equality tests; P on programs for predicates only for preimages.
engines: Sage: Subsets (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/subset.py) ; Haskell containers: powerSet unions map (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html) ; SymPy: PowerSet (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/powerset.py)
formal: mathlib Set.image_iUnion, CategoryTheory.ofTypeFunctor, Finset.functor
needs: 001.powerset 001.finite-subsets 006.direct-image 006.preimage
test: μ({{0,1},{1,2}})={0,1,2}. not: x↦{x} is natural for the contravariant action.
from: api:064-A04 leaf:064-r04 ; Mathlib.Data.Finset.Functor

### 064.monad
kind: constructor
statement: (T,η:id⇒T,μ:TT⇒T) with μ∘Tη=μ∘ηT=id_T, μ∘Tμ=μ∘μT; a monoid object of (End(Sets),∘). Equivalent data: η and extensions (f:X→TY)↦(f^*:TX→TY), f^*=μ∘T(f).
as-functor: every adjunction L⊣R:C→Sets gives T=RL. Morphisms of monads: transformations compatible with η and μ.
why: none
origin: native
compute: from programs; the laws are proofs.
engines: CAP: NaturalTransformation (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.Monad, CategoryTheory.Adjunction.toMonad, CategoryTheory.ofTypeMonad
needs: 064.transformation 064.horizontal-composite categories.adjunction
test: X↦X⊔1 is a monad (from Sets_*). not: P with unit x↦{x} and multiplication 𝒜↦⋂𝒜 is a monad.
from: api:064-A05 leaf:064-r05 ; Mathlib.CategoryTheory.Monad.Basic

### 064.algebras
kind: constructor
statement: For a monad T: sets X with a:TX→X, a∘η=id, a∘Ta=a∘μ; morphisms f with f∘a=b∘Tf. Forgetful functor to Sets creates limits, is right adjoint of X↦(TX,μ_X); all colimits exist.
as-functor: the category Sets^T over Sets; universal: a functor over Sets from any adjunction inducing T.
why: the existence of all colimits uses choice: surjections of sets split, so T preserves them (choice).
origin: native
compute: finite X and finitary T given by finitely many operations.
engines: none
formal: mathlib CategoryTheory.Monad.Algebra, CategoryTheory.Monad.adj, CategoryTheory.Monad.forgetCreatesLimits, CategoryTheory.Monad.comparison ; new for colimits of algebras of a monad on Sets
needs: 064.monad
test: algebras of X↦X⊔1 are pointed sets, of List monoids. not: every algebra is free.
from: api:064-A05 leaf:064-r05 ; Mathlib.CategoryTheory.Monad.Algebra

### 064.kleisli
kind: constructor
statement: Sets_T: objects sets, maps X→Y the functions X→TY, composition g^*∘f. Equivalent to the full subcategory of free algebras.
as-functor: left adjoint Sets→Sets_T, f↦η∘f; right adjoint Y↦TY.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Kleisli, CategoryTheory.Kleisli.Adjunction.toKleisli, CategoryTheory.Kleisli.Adjunction.fromKleisli, CategoryTheory.Kleisli.Adjunction.adj ; new for the equivalence with the free algebras
needs: 064.monad 064.algebras
test: T=X⊔1: partial maps; T=P: relations. not: composition in Sets_T is composition of functions.
from: api:064-A05 leaf:064-r05 ; Mathlib.CategoryTheory.Monad.Kleisli

### 064.distributive-law
kind: constructor
statement: For monads S,T a transformation λ:ST⇒TS compatible with both units and multiplications; then TS is a monad with multiplication TSTS→TTSS→TS given by TλS followed by μ^T*μ^S, and T lifts to S-algebras.
as-functor: distributive laws of S over T correspond to lifts of T to Sets^S.
why: existence is a condition: there is no distributive law of P over P (truth).
origin: native
compute: from programs.
engines: none
formal: new (from CategoryTheory.Monad and CategoryTheory.NatTrans.hcomp)
needs: 064.monad 064.algebras 064.horizontal-composite
test: S=List, T=finitely supported ℕ-combinations: a list of sums goes to the sum of lists; TS gives free semirings. not: the composite of two monads is always a monad.
from: api:064-A05 leaf:064-r05 ; survey 1.12

### 064.initial-algebra
kind: universal
statement: For F preserving colimits of ω-chains the algebra μF=colim(∅→F∅→F²∅→…) with F(μF)≅μF is initial: for a:F(X)→X a unique h:μF→X with h∘in=a∘F(h) (iteration). F=1⊔X: ℕ; F=1⊔A×X: A*; F=1⊔X²: binary trees.
as-functor: initial object of the category of F-algebras; functorial in F.
why: ω-chain colimits preserved: P has no initial algebra, since F(μF)≅μF contradicts 001.cantor (truth).
origin: native
compute: elements are finite trees for polynomial F with finite E_s; h by structural recursion.
engines: none
formal: mathlib CategoryTheory.Endofunctor.Algebra, CategoryTheory.Endofunctor.Algebra.Initial.str_isIso, PFunctor.W
needs: 064.functor 064.limits-and-colimits 001.filtered-colimit
test: length A*→ℕ is the map given by a(∗)=0,a(x,n)=n+1. not: every endofunctor of Sets has an initial algebra.
from: api:001-A28 leaf:001-r28 ; Mathlib.CategoryTheory.Endofunctor.Algebra

### 064.final-coalgebra
kind: universal
statement: For F preserving limits of ω^op-chains νF=lim(1←F1←F²1←…) with νF≅F(νF) is final: for c:X→F(X) a unique h:X→νF with out∘h=F(h)∘c. F=A×X: sequences A^ℕ; F=1⊔X: ℕ∪{∞}; F=[2]×X^A: languages P(A*).
as-functor: terminal object of the category of F-coalgebras.
why: ω^op-limits preserved: P has no final coalgebra (001.cantor) (truth). Equality in νF is not decidable, e.g. in A^ℕ (computability).
origin: native
compute: elements are programs producing finite approximations; h by corecursion.
engines: none
formal: mathlib CategoryTheory.Endofunctor.Coalgebra, CategoryTheory.Endofunctor.Coalgebra.Terminal.str_isIso (a final coalgebra is a fixed point), PFunctor.M, PFunctor.M.corec, PFunctor.M.corec_unique (F polynomial) ; new for the limit of the chain 1←F1←F²1
needs: 064.functor 064.limits-and-colimits
test: the coalgebra n↦(n,n+1) on ℕ gives from 3 the sequence 3,4,5,…. not: the canonical map μF→νF is surjective for F=1⊔X.
from: api:001-A28 leaf:001-r28 ; Mathlib.CategoryTheory.Endofunctor.Algebra

### 064.finitary
kind: theorem
statement: F preserves filtered colimits iff every t∈F(X) is F(i)(t') for a finite A⊆X, t'∈F(A), and equality in F(X) of F(i)(t'),F(i)(t'') holds already in some finite B⊇A. Such F are the left Kan extensions of their restriction to finite sets.
as-functor: equivalence of finitary endofunctors with functors FiniteSets→Sets (005.finitary-extension).
why: X^ℕ is not finitary: the identity sequence of ℕ uses infinitely many points (truth).
origin: native
compute: a finitary F is determined by data on finite sets.
engines: none
formal: mathlib CategoryTheory.Functor.IsFinitelyAccessible, CategoryTheory.Limits.PreservesFilteredColimits
needs: 005.finitary-extension 064.functor
test: List, P_fin, X×A are finitary. not: P is finitary.
from: api:064-A05 leaf:064-r05 ; Mathlib.CategoryTheory.Presentable.Finite

### 064.strength
kind: map
statement: Every endofunctor F has the canonical transformation st_{X,Y}:X×F(Y)→F(X×Y), (x,t)↦F(y↦(x,y))(t), natural in X,Y and compatible with associativity and unit; every monad on Sets is strong.
as-functor: enrichment of F over Sets: Y^X→F(Y)^{F(X)}.
why: none
origin: native
compute: total from F on maps.
engines: none
formal: mathlib CategoryTheory.enrichedFunctorTypeEquivFunctor (functors are the functors enriched over Sets) ; new for the transformation st and its laws
needs: 064.functor 064.transformation
test: F=List: (x,(1,2))↦((x,1),(x,2)). not: st is a bijection for F=List.
from: api:064-A04 leaf:064-r04 ; survey 1.12
