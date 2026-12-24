# categories: Categories, functors and natural transformations
objects: a category C: a class (for small categories a set) of objects, hom-sets C(x,y), composition C(y,z)×C(x,y)→C(x,z) and identities, associative and unital. The named categories of this catalogue are objects of the 2-category CAT of locally small categories; small ones form Cat.
morphisms: functors F:C→D (object map and maps of hom-sets preserving composition and identities); 2-morphisms are natural transformations.
kind: both-none
paired-with: none
equality: objects of a category: equality of data is available but isomorphism is the relevant notion; morphisms: equality in the hom-set. Functors: equality on objects and morphisms, and natural isomorphism, which is the relevant notion and weaker. Categories: isomorphism and, weaker, equivalence. Decidable for finite C and D with decidable equality of morphisms.
forgets-to: categories.objects, categories.arrow, categories.core, categories.opposite, categories.connected-components, categories.underlying-quiver
parallel-routes: Cat→Sets by categories.objects and by categories.connected-components: `two functors categories.objects categories.connected-components` (they differ on the category 0→1); Core(C^op) and Core(C)^op: `cell categories.core-opposite` (components identities)

### categories.category
kind: constructor
statement: C from: a set of objects O, sets C(x,y), units and composition satisfying f∘id=f=id∘f and (h∘g)∘f=h∘(g∘f). A preorder is a category with at most one morphism x→y; a monoid is a category with one object.
as-functor: object of the 2-category CAT.
why: none
origin: native
compute: finite categories given by a composition table: the axioms are decidable. An infinite category is given by programs for composition and identity.
engines: CAP: CreateCapCategory CapCategory (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CAP.gd) ; SymPy: Category Diagram (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/categories/baseclasses.py)
formal: mathlib CategoryTheory.Category, CategoryTheory.Cat, CategoryTheory.SmallCategory, Preorder.smallCategory (preorders), CategoryTheory.SingleObj.category (monoids)
needs: none
test: the category with objects 0,1 and one non-identity morphism 0→1 has 3 morphisms. not: a set with a partial composition without units is a category.
from: cat:objects:Objects.ParentMethods cat:objects:Objects.SubcategoryMethods ; survey 1.7, Mathlib.CategoryTheory.Category.Cat

### categories.functor
kind: constructor
statement: F:C→D from maps F:Ob C→Ob D and F_{x,y}:C(x,y)→D(Fx,Fy) with F(id_x)=id_{Fx} and F(g∘f)=F(g)∘F(f).
as-functor: 1-morphism of CAT. An operation declared by a leaf on a category is such data; an operation natural only for isomorphisms is a functor out of categories.core, and one natural only for a class of maps is a functor out of a wide subcategory (categories.wide-subcategory).
why: none
origin: native
compute: value on objects and morphisms by the given programs; the two laws are decidable for finite C and proved otherwise.
engines: Sage: Functor (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/functor.pyx) ; CAP: CapFunctor AddObjectFunction AddMorphismFunction (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.Functor
needs: categories.category
test: X↦P(X) with direct image is a functor Sets→Sets. not: G↦Z(G) (centre) extends to a functor on all group maps with Z(f)=f|: ℤ/2→S_3 sends the centre outside the centre.
from: op:functor:ForgetfulFunctor ; survey 1.7, Mathlib.CategoryTheory.Functor.Basic

### categories.functor-value
kind: method
statement: For F:C→D: F(x) for an object x and F(f):F(x)→F(y) for f:x→y; source C and target D of F.
as-functor: (F,x)↦F(x) is categories.evaluation; f↦F(f) is a map of hom-sets.
why: none
origin: native
compute: evaluation of the programs of F.
engines: Sage: __call__ _apply_functor _apply_functor_to_morphism domain codomain (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/functor.pyx) ; CAP: ApplyFunctor SourceOfFunctor RangeOfFunctor (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.Functor.obj, CategoryTheory.Functor.map (source and target are type parameters of CategoryTheory.Functor)
needs: categories.functor
test: P_direct(k↦k+1:[2]→[3])({0,1})={1,2}. not: F(f) determines f for every F (constant functors).
from: none ; survey 1.7

### categories.identity-and-composite
kind: method
statement: id_C:C→C, and for F:C→D, G:D→E the functor GF with (GF)(x)=G(F(x)), (GF)(f)=G(F(f)). Strictly associative and unital.
as-functor: makes categories and functors a category; with 2-cells a strict 2-category.
why: none
origin: native
compute: composition of programs.
engines: Sage: IdentityFunctor (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/functor.pyx) ; CAP: PreCompose IdentityFunctor (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.Functor.comp, CategoryTheory.Functor.id
needs: categories.functor
test: P∘(−×[2]) sends [1] to a set of 4 elements. not: GF=FG for all endofunctors of Sets: P([2]×[2]) has 16 elements but doubling after P gives P([2])×[2] with 8.
from: none ; survey 1.7

### categories.natural-transformation
kind: constructor
statement: η:F⇒G for F,G:C→D: components η_x:F(x)→G(x) with G(f)∘η_x=η_y∘F(f) for f:x→y. η is an isomorphism iff every η_x is.
as-functor: morphism of categories.functor-category; 2-morphism of CAT.
why: none
origin: native
compute: a component at each object; the naturality squares are decidable for finite C with decidable equality in D and proved otherwise.
engines: CAP: NaturalTransformation AddNaturalTransformationFunction ApplyNaturalTransformation (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.NatTrans, CategoryTheory.NatIso.ofComponents, CategoryTheory.NatIso.isIso_of_isIso_app
needs: categories.functor
test: x↦{x} is natural id⇒P_direct. not: x↦X∖{x} is natural id⇒P_direct (for [2]→[1]: the image of {1} is {0}, but [1]∖{0}=∅).
from: none ; Mathlib.CategoryTheory.NatTrans

### categories.vertical-and-horizontal-composition
kind: method
statement: (θ·η)_x=θ_x∘η_x for F⇒G⇒H; for η:F⇒F' and θ:G⇒G' the horizontal composite θ*η:GF⇒G'F' with (θ*η)_x=θ_{F'x}∘G(η_x)=G'(η_x)∘θ_{Fx}. Whiskerings are the cases id*η, θ*id. Interchange: (θ'·θ)*(η'·η)=(θ'*η')·(θ*η).
as-functor: composition functor Fun(D,E)×Fun(C,D)→Fun(C,E).
why: none
origin: native
compute: componentwise.
engines: CAP: HorizontalPreComposeFunctorWithNaturalTransformation HorizontalPreComposeNaturalTransformationWithFunctor (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoriesCategory.gd)
formal: mathlib CategoryTheory.NatTrans.vcomp, CategoryTheory.NatTrans.hcomp, CategoryTheory.NatTrans.exchange (interchange), CategoryTheory.Functor.whiskerLeft, CategoryTheory.Functor.whiskerRight
needs: categories.natural-transformation
test: both formulas for (θ*η)_x agree. not: (θ*η)_x=θ_x∘η_x (the types do not match).
from: none ; survey 1.7

### categories.opposite
kind: functor
statement: C^op with the same objects, C^op(x,y)=C(y,x) and reversed composition; F^op:C^op→D^op; η:F⇒G gives η^op:G^op⇒F^op. (C^op)^op=C.
as-functor: involution Cat→Cat, covariant on functors and reversing 2-cells. A contravariant functor on C is a functor on C^op.
why: none
origin: native
compute: total.
engines: Sage: reversed (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/homset.py) ; CAP: Opposite (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/OppositeCategory.gd)
formal: mathlib CategoryTheory.Category.opposite, CategoryTheory.Functor.op, CategoryTheory.NatTrans.op, CategoryTheory.Cat.opFunctor, CategoryTheory.opOpEquivalence ((C^op)^op≌C)
needs: categories.category categories.functor
test: Sets^op has initial object 1. not: C^op≅C for C=Sets: maps into ∅ in Sets come only from ∅, while in Sets^op the initial object 1 receives several maps.
from: api:001-A36 leaf:001-r36 op:homset:Homset.reversed ; Mathlib.CategoryTheory.Opposites

### categories.core-opposite
kind: cell
statement: Core(C^op)=Core(C)^op with the same objects, and f↦f^{-1} is an isomorphism Core(C)→Core(C)^op, identity on objects.
as-functor: natural in C.
why: none
origin: native
compute: inverse of a stored isomorphism.
engines: none
formal: mathlib CategoryTheory.Groupoid.invEquivalence (f↦f⁻¹ for the groupoid Core C) ; new for Core(C^op)=Core(C)^op, from CategoryTheory.Core and CategoryTheory.Iso.op
needs: categories.opposite categories.core
test: for a one-object groupoid G it is g↦g^{-1}:G→G^op. not: the identity on morphisms is a functor G→G^op for non-abelian G.
from: none ; Mathlib.CategoryTheory.Core

### categories.product
kind: universal
statement: C×D with objects (c,d), morphisms (f,g), projections; functors E→C×D are pairs of functors. Terminal category 1. Arbitrary small products of categories.
as-functor: Cat×Cat→Cat; symmetric up to the swap isomorphism.
why: none
origin: native
compute: total.
engines: CAP: IsCapProductCategory (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/ProductCategory.gd)
formal: mathlib CategoryTheory.prod, CategoryTheory.Prod.fst, CategoryTheory.Prod.snd, CategoryTheory.Functor.prod', CategoryTheory.functorProdFunctorEquiv (pairs of functors), CategoryTheory.Cat.chosenTerminalIsTerminal, CategoryTheory.pi, CategoryTheory.Functor.pi' (arbitrary products)
needs: categories.category
test: 2×2 for 2={0→1} has 9 morphisms. not: a functor out of C×D is determined by its restrictions to {c}×D and C×{d} for one c and one d.
from: op:cartesian_product:CartesianProductsCategory.base_ring ; Mathlib.CategoryTheory.Products.Basic

### categories.coproduct
kind: universal
statement: C⊔D: disjoint union of objects, no morphisms between the parts; functors out of it are pairs of functors.
as-functor: Cat×Cat→Cat, left adjoint of the diagonal.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Sum.inl_, CategoryTheory.Discrete
needs: categories.category
test: 1⊔1 is the discrete category on 2 objects. not: in the coproduct of two one-object categories the two objects are isomorphic.
from: none ; Mathlib.CategoryTheory.Sums.Basic

### categories.discrete
kind: functor
statement: A set X gives the category disc(X) with objects X and only identities. A functor disc(X)→C is a family (c_x)_{x∈X}; a functor 1→disc(X) is an element of X.
as-functor: disc:Sets→Cat, fully faithful, left adjoint of categories.objects and right adjoint of categories.connected-components. An element-valued operation x∈X is thus a functor from the terminal category into disc(X), and a family of elements natural in X is a natural transformation 1⇒disc∘U.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.typeToCat, CategoryTheory.Discrete.functor, CategoryTheory.Cat.typeToCatObjectsAdj
needs: categories.category 001.map
test: functors 1→disc([3]) number 3. not: every functor from disc(X) to disc(Y) is constant.
from: none ; Mathlib.CategoryTheory.Discrete.Basic

### categories.codiscrete
kind: functor
statement: codisc(X): objects X, exactly one morphism between any two. It is equivalent to 1 for X≠∅ and right adjoint to categories.objects.
as-functor: Sets→Cat, fully faithful.
why: X≠∅: codisc(∅)=∅ is not equivalent to 1.
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Codiscrete, CategoryTheory.Codiscrete.functorToCat, CategoryTheory.Codiscrete.adj
needs: categories.objects
test: codisc([2]) has 4 morphisms and all are isomorphisms. not: codisc([2])≅1.
from: none ; Mathlib.CategoryTheory.CodiscreteCategory

### categories.objects
kind: functor
statement: Ob:Cat→Sets, C↦ set of objects, F↦ object map; middle of the chain π_0 ⊣ disc ⊣ Ob ⊣ codisc.
as-functor: functor on Cat. It does not send isomorphic functors to equal maps, so it is not invariant under equivalence.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Cat.objects, CategoryTheory.Cat.connectedComponentsTypeToCatAdj, CategoryTheory.Cat.typeToCatObjectsAdj, CategoryTheory.Codiscrete.adj
needs: categories.functor
test: Ob(2)={0,1}. not: equivalent categories have isomorphic object sets (codisc([2])≃1).
from: none ; Mathlib.CategoryTheory.Category.Cat

### categories.connected-components
kind: functor
statement: π_0(C)=Ob(C)/~ for the equivalence relation generated by x~y if C(x,y)≠∅. It is the colimit of the constant functor 1:C→Sets, and Cat(C,disc(X))≅Sets(π_0(C),X).
as-functor: π_0:Cat→Sets, left adjoint of disc; natural transformations F⇒G give π_0(F)=π_0(G), so it is invariant under equivalence.
why: finite presentation of generating arrows for computing: for infinite C connectivity is only semi-decidable (computability).
origin: native
compute: finite C by union-find along generating morphisms.
engines: none
formal: mathlib CategoryTheory.ConnectedComponents, CategoryTheory.Zigzag, CategoryTheory.IsConnected
needs: categories.discrete 001.quotient
test: π_0(1⊔2)≅[2]. not: x~y implies C(x,y)≠∅ or C(y,x)≠∅ (cospan category).
from: none ; Mathlib.CategoryTheory.ConnectedComponents

### categories.hom-functor
kind: functor
statement: C(−,−):C^op×C→Sets, C(f,g)(h)=g∘h∘f; and the representable functors C(x,−), C(−,y). End(x)=C(x,x) is a monoid and Aut(x) its group of units.
as-functor: functor on C^op×C; F:C→D induces the transformation C(−,−)⇒D(F−,F−).
why: finiteness for a listing of C(x,y): sets of maps between finite sets are finite, C(ℕ,ℕ) in Sets is uncountable.
origin: native
compute: value on morphisms by composition; listing for finite hom-sets.
engines: Sage: Homset Hom End domain codomain (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/homset.py) ; CAP: HomomorphismStructureOnMorphisms (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/DerivedMethods.gi)
formal: mathlib CategoryTheory.Functor.hom, CategoryTheory.End, CategoryTheory.Aut, CategoryTheory.coyoneda
needs: categories.opposite categories.product 001.hom-set
test: Sets([2],[3]) has 9 elements. not: x↦End(x) is a functor on C (it is one on Core(C)).
from: op:homset:Homset.homset_category cat:homsets:Homsets op:homsets:Homsets.Endset.ParentMethods.is_endomorphism_set op:homsets:Homsets.Endset.extra_super_categories op:homsets:Homsets.ParentMethods.is_endomorphism_set op:homsets:Homsets.SubcategoryMethods.Endset op:homsets:Homsets.super_categories op:homsets:HomsetsCategory.base op:homsets:HomsetsCategory.default_super_categories op:homsets:HomsetsOf.super_categories op:objects:Objects.SubcategoryMethods.Homsets con:Homsets api:001-A51 leaf:001-r51 ; Mathlib.CategoryTheory.Types.Basic

### categories.arrow
kind: functor
statement: Arr(C): objects morphisms f:x→y, morphisms commutative squares (a,b) with b∘f=f'∘a. dom, cod:Arr(C)→C, id:C→Arr(C), and a transformation dom⇒cod with component f. Arr(C)=Fun(2,C).
as-functor: Cat→Cat, F↦(f↦F(f)).
why: none
origin: native
compute: total; validity of a square by one equality test in C.
engines: none
formal: mathlib CategoryTheory.Arrow, CategoryTheory.Arrow.leftFunc, CategoryTheory.Arrow.rightFunc, CategoryTheory.Arrow.leftToRight (dom⇒cod), CategoryTheory.Functor.mapArrow ; new for id:C→Arr(C) as a functor and Arr(C)≌Fun(2,C)
needs: categories.functor-category
test: Arr(2) has 3 objects and is the chain 0<1<2. not: dom:Arr(C)→C is faithful.
from: none ; survey 1.7, 041-arrows-sets, Mathlib.CategoryTheory.Comma.Arrow

### categories.core
kind: functor
statement: Core(C): the objects of C and its isomorphisms; inclusion ι:Core(C)→C. A functor G→C from a groupoid G factors uniquely through ι.
as-functor: right adjoint of the inclusion Grpd→Cat; F↦F restricted to isomorphisms.
why: none
origin: native
compute: isomorphisms are stored with inverses; deciding whether f is one depends on C.
engines: none
formal: mathlib CategoryTheory.Core, CategoryTheory.Core.inclusion, CategoryTheory.Core.functorToCore (functors from a groupoid factor)
needs: categories.groupoid
test: Core(2) is discrete on 2 objects. not: ι is full for C=2.
from: con:IsomorphicObjects ; survey 1.7, 002-core-sets, Mathlib.CategoryTheory.Core

### categories.slice
kind: functor
statement: C/x: objects f:a→x, morphisms a→b over x; forgetful functor Σ_x:C/x→C; u:x→y gives u∘−:C/x→C/y, with right adjoint u^* when C has pullbacks.
as-functor: C→Cat, x↦C/x by post-composition; terminal object id_x of C/x.
why: pullbacks for u^*: in the cospan category a→c←b the maps a→c and b→c have no pullback, so u^* for u:a→c is undefined at b→c (truth).
origin: native
compute: total when composition and equality in C are.
engines: none
formal: mathlib CategoryTheory.Over, CategoryTheory.Over.map, CategoryTheory.Over.pullback, CategoryTheory.Over.forget, CategoryTheory.Over.mapPullbackAdj
needs: categories.category
test: Sets/[2]≃Sets×Sets. not: Σ_x:C/x→C is full.
from: none ; survey 1.7, 060-slice-sets, Mathlib.CategoryTheory.Comma.Over.Basic

### categories.coslice
kind: functor
statement: x/C: objects f:x→a, morphisms g with g∘f=f'; (x/C)≅(C^op/x)^op. u:x→y gives y/C→x/C by precomposition.
as-functor: C^op→Cat, x↦x/C.
why: none
origin: native
compute: as categories.slice.
engines: none
formal: mathlib CategoryTheory.Under, CategoryTheory.Under.map, CategoryTheory.Under.opEquivOpOver (the equivalence with the slice of C^op)
needs: categories.slice categories.opposite
test: 1/Sets≅Sets_*. not: 1/Sets≅Sets/1.
from: none ; 061-coslice-sets, Mathlib.CategoryTheory.Comma.Over.Basic

### categories.comma
kind: universal
statement: For F:A→C, G:B→C: (F↓G) with objects (a,b,u:F(a)→G(b)), morphisms pairs (f,g) with G(g)∘u=u'∘F(f); projections to A and B and the transformation F p⇒G q. Universal: functors E→(F↓G) are triples (P:E→A, Q:E→B, FP⇒GQ).
as-functor: functorial in (A,B,C,F,G) for transformations F'⇒F, G⇒G'.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Comma, CategoryTheory.Comma.fst, CategoryTheory.Comma.snd, CategoryTheory.Comma.natTrans ; new for the universal property
needs: categories.natural-transformation
test: F=G=id_C gives Arr(C); F=id_C, G=x:1→C gives C/x. not: (F↓G)≅(G↓F).
from: none ; survey 1.7, Mathlib.CategoryTheory.Comma.Basic

### categories.iso-comma
kind: universal
statement: The full subcategory of (F↓G) on the (a,b,u) with u invertible; it is the pullback of categories invariant under equivalence. The strict pullback A×_C B (F(a)=G(b), F(f)=G(g)) embeds fully faithfully in it, and is equivalent to it if F is an isofibration.
as-functor: invariant: equivalences of the three categories commuting up to isomorphism induce an equivalence.
why: isofibration: for the two points 1→codisc([2]) the strict pullback is empty and the iso-comma category is 1.
origin: native
compute: total with decidable isomorphisms of C.
engines: none
formal: mathlib CategoryTheory.Limits.CategoricalPullback, CategoryTheory.Limits.CategoricalPullback.functorEquiv (its universal property), CategoryTheory.CatCommSq ; lean-categories CasCatalogue.IsIsoFibration, CasCatalogue.strict_and_isoComma_differ ; new for the comparison with the strict pullback
needs: categories.comma
test: for the inclusions 0,1:1→codisc([2]) it has one object. not: the strict pullback is always equivalent to it.
from: none ; survey 1.7

### categories.functor-category
kind: constructor
statement: Fun(C,D): functors C→D and natural transformations. If D has limits (colimits) of shape J, then Fun(C,D) has them, computed objectwise.
as-functor: Cat^op×Cat→Cat, by pre- and post-composition.
why: none
origin: native
compute: C finite: a functor is a finite table, transformations are listed as families of components satisfying the finitely many squares of generating morphisms.
engines: none
formal: mathlib CategoryTheory.Functor.category, CategoryTheory.Limits.functorCategoryHasLimitsOfShape, CategoryTheory.Limits.functorCategoryHasColimitsOfShape, CategoryTheory.Limits.evaluationJointlyReflectsLimits
needs: categories.natural-transformation
test: Fun(2,[n] as a poset) has n(n+1)/2 objects. not: limits in Fun(C,D) exist only when D has all limits.
from: none ; survey 1.7, Mathlib.CategoryTheory.Functor.Category

### categories.evaluation
kind: functor
statement: ev:C×Fun(C,D)→D, (x,F)↦F(x), (f,η)↦η_y∘F(f)=G(f)∘η_x. ev_x:Fun(C,D)→D preserves the limits and colimits that exist objectwise; the ev_x together detect isomorphisms.
as-functor: functor in both arguments; counit of categories.currying.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.evaluation, CategoryTheory.evaluationUncurried
needs: categories.functor-category
test: ev_1 on Fun(2,Sets)=Arr(Sets) is the codomain functor. not: one ev_x detects isomorphisms.
from: none ; Mathlib.CategoryTheory.Products.Basic

### categories.currying
kind: universal
statement: Fun(B×C,D)≅Fun(B,Fun(C,D)), F↦(b↦F(b,−)), an isomorphism of categories; Cat is cartesian closed.
as-functor: natural in B, C, D.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.curry, CategoryTheory.Functor.currying (equivalence), CategoryTheory.Functor.curry_obj_uncurry_obj, CategoryTheory.Functor.uncurry_obj_curry_obj, CategoryTheory.Cat.cartesianClosed
needs: categories.functor-category categories.product
test: a functor 2×2→D is a commutative square. not: Fun(B×C,D)≅Fun(B,D)×Fun(C,D).
from: none ; survey 1.7

### categories.elements
kind: constructor
statement: For F:C→Sets, ∫F: objects (x,a) with a∈F(x), morphisms f:x→y with F(f)(a)=b; projection π:∫F→C. A section s of π is a compatible choice of points: families a_x∈F(x) with F(f)(a_x)=a_y, that is transformations 1⇒F, elements of lim F.
as-functor: Fun(C,Sets)→Cat/C; ∫F is the comma category (1↓F). F is representable iff ∫F has an initial object, and π_0(∫F)≅colim F.
why: none
origin: native
compute: finite C with listed values: total. The lift formulation of an element-valued operation is a functor into ∫F over C.
engines: none
formal: mathlib CategoryTheory.Functor.Elements, CategoryTheory.Functor.Elements.π, CategoryTheory.Functor.sections
needs: categories.comma 001.map
test: ∫U for U=id:Sets→Sets is Sets_*. not: π is full.
from: none ; survey 1.7, 062-pointed-sets, Mathlib.CategoryTheory.Elements

### categories.grothendieck
kind: constructor
statement: For a (pseudo)functor F:C→Cat, ∫F: objects (x,a∈F(x)), morphisms (f:x→y, φ:F(f)(a)→b); composition (g,ψ)(f,φ)=(gf, ψ∘F(g)(φ)) up to the structure isomorphisms; π:∫F→C is a cocartesian fibration.
as-functor: from Fun(C,Cat) to Cat/C; for set-valued F it is categories.elements.
why: none
origin: native
compute: total for finite presentations.
engines: none
formal: mathlib CategoryTheory.Pseudofunctor.Grothendieck, CategoryTheory.Grothendieck (strict functors) ; lean-categories CategoryTheory.Pseudofunctor.Grothendieck.isCofibered_forget, CategoryTheory.Grothendieck.isCofibered_forget
needs: categories.elements
test: F:G→Cat for a group G acting on the one-object category H gives the one-object category H⋊G. not: every fibre π^{-1}(x) is a groupoid (it is F(x)).
from: none ; survey 1.7, Mathlib.CategoryTheory.Grothendieck

### categories.full-subcategory
kind: constructor
statement: For a property P of objects of C, C_P has these objects and all morphisms between them; inclusion ι_P fully faithful. If P is closed under isomorphism, a functor F:D→C factors through ι_P iff every F(d) has P, uniquely.
as-functor: from properties ordered by implication to full subcategories of C ordered by inclusion.
why: none
origin: native
compute: membership is a decision of P. A partial claim "F is implemented on C_P" is a functor on C_P together with the identification with the restriction F∘ι_P.
engines: Sage: is_full_subcategory full_super_categories (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/category.py)
formal: mathlib CategoryTheory.ObjectProperty.FullSubcategory, CategoryTheory.ObjectProperty.ι, CategoryTheory.ObjectProperty.fullyFaithfulι, CategoryTheory.ObjectProperty.lift
needs: categories.functor
test: finite sets and countable sets are full in Sets, and the first is contained in the second. not: groups are a full subcategory of sets.
from: op:category:Category.is_full_subcategory op:category:Category.full_super_categories op:finite_sets:FiniteSets.SubcategoryMethods.Infinite op:sets_cat:Sets.SubcategoryMethods.Infinite cat:sets_cat:Sets.SubcategoryMethods cat:finite_sets:FiniteSets.SubcategoryMethods ; Mathlib.CategoryTheory.ObjectProperty.FullSubcategory

### categories.wide-subcategory
kind: constructor
statement: For a class W of morphisms containing identities and closed under composition: the category with the objects of C and the morphisms in W; inclusion faithful, bijective on objects.
as-functor: from multiplicative classes ordered by inclusion to wide subcategories.
why: none
origin: native
compute: membership of a morphism in W.
engines: none
formal: mathlib CategoryTheory.WideSubcategory, CategoryTheory.wideSubcategoryInclusion, CategoryTheory.MorphismProperty.IsMultiplicative
needs: categories.functor
test: Core(C) is the wide subcategory of isomorphisms. not: the non-injective maps form a wide subcategory of Sets.
from: none ; Mathlib.CategoryTheory.Widesubcategory

### categories.subcategory-order
kind: method
statement: Subcategories of C (objects O'⊆Ob C, morphisms closed under composition and identities) are ordered by inclusion: a complete lattice with meet the intersection and join the subcategory generated by the union. Among full subcategories meet and join are given by the properties P∧Q and P∨Q; the join P∨Q contains, and may be larger than, the subcategory generated by the two. For structured objects over a common base B, the pullback C×_B D is the category with both structures.
as-functor: P,Q↦P∧Q is the fibre product of ι_P and ι_Q over C.
why: none
origin: native
compute: finite C. For properties: conjunction and disjunction.
engines: Sage: is_subcategory join meet (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/category.py)
formal: mathlib CategoryTheory.ObjectProperty (full subcategories: the lattice of predicates), CategoryTheory.MorphismProperty.multiplicativeClosure (the generated wide subcategory) ; new for general subcategories and their complete lattice ; CategoryTheory.Subgroupoid is the case of groupoids
needs: categories.full-subcategory categories.wide-subcategory
test: finite∧infinite sets is the empty category. not: the subcategory generated by two full subcategories is full: {0} and {1} in 0→1 generate the discrete category.
from: op:category:Category.is_subcategory op:category:Category.join op:category:Category.meet op:category:JoinCategory.is_subcategory op:category:Category.or_subcategory ; survey 1.7

### categories.quotient
kind: universal
statement: For a congruence ~ on C (equivalence relations on hom-sets compatible with composition), C/~ has the objects of C and classes of morphisms. A functor F with f~g⇒F(f)=F(g) factors uniquely through q:C→C/~. A relation generates a smallest congruence.
as-functor: a universal functor out of C; q is full and bijective on objects.
why: decidable congruence for computing: equality in a finitely presented monoid (one object) is undecidable.
origin: native
compute: finite C, by closure.
engines: none
formal: mathlib CategoryTheory.Quotient, CategoryTheory.Quotient.functor, CategoryTheory.Quotient.lift, CategoryTheory.Quotient.lift_unique (any relation on hom-sets), CategoryTheory.Congruence, CategoryTheory.Quotient.functor_map_eq_iff
needs: categories.functor 001.quotient
test: one-object category ℕ with 2~0 gives ℤ/2. not: q reflects isomorphisms (1∈ℕ is not invertible).
from: none ; Mathlib.CategoryTheory.Quotient

### categories.localization
kind: universal
statement: For a class W of morphisms, C→C[W^{-1}] is universal among functors sending W to isomorphisms: Fun(C[W^{-1}],D)≅{F∈Fun(C,D) : F(W) invertible}. Morphisms are zigzags modulo relations.
as-functor: functorial for functors C→C' sending W into W'.
why: smallness: for a large C the zigzag hom-sets can be proper classes (truth).
origin: native
compute: normal forms exist under Ore conditions; in general equality of zigzags is undecidable (one object: word problem of groups).
engines: none
formal: mathlib CategoryTheory.MorphismProperty.Localization, CategoryTheory.Localization.Construction.lift, CategoryTheory.Localization.Construction.uniq, CategoryTheory.Functor.IsLocalization, CategoryTheory.Localization.functorEquivalence
needs: categories.functor
test: 2 localized at its arrow is equivalent to 1. not: C→C[W^{-1}] is always faithful: the one-object category {1,e}, e²=e, inverts e to the trivial category.
from: none ; Mathlib.CategoryTheory.Localization.Construction

### categories.delooping
kind: functor
statement: A monoid M gives the category BM with one object and End=M; functors BM→BN are monoid maps, natural transformations f⇒g are n∈N with n·f(m)=g(m)·n. Functors BM→Sets are left M-sets.
as-functor: Mon→Cat, fully faithful; for groups it lands in groupoids.
why: none
origin: native
compute: total.
engines: Sage: Groupoid declaration only (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/groupoid.py)
formal: mathlib CategoryTheory.SingleObj, CategoryTheory.SingleObj.mapHom, Action.functorCategoryEquivalence (functors BM→C as actions) ; new for natural transformations of functors BM→BN
needs: categories.category 012.monoid
test: natural automorphisms of id_{BM} are the invertible central elements. not: isomorphic functors BM→BN come from equal monoid maps (conjugate group maps are isomorphic).
from: none ; Mathlib.CategoryTheory.SingleObj

### categories.groupoid
kind: constructor
statement: A category in which every morphism is invertible. Examples: Core(C), BG, codisc(X), the action groupoid of G on X (objects X, morphisms g:x→gx). A groupoid is equivalent to ⊔_{i∈π_0}BAut(x_i).
as-functor: Grpd→Cat full inclusion with left adjoint C↦C[C^{-1}] and right adjoint Core.
why: the decomposition needs a chosen x_i in each component (choice).
origin: native
compute: finite groupoids: components and automorphism groups by orbit search.
engines: Sage: Groupoid (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/groupoid.py)
formal: mathlib CategoryTheory.Groupoid, CategoryTheory.IsGroupoid, CategoryTheory.Groupoid.ofIsIso, CategoryTheory.ActionCategory ; new for the decomposition ⊔BAut(x_i), from CategoryTheory.decomposedEquiv
needs: categories.delooping categories.connected-components
test: the action groupoid of S_3 on [3] is equivalent to B(ℤ/2). not: a groupoid is determined up to equivalence by π_0.
from: cat:groupoid:Groupoid ; Mathlib.CategoryTheory.Groupoid

### categories.full-faithful-essentially-surjective
kind: decision
statement: F:C→D is faithful (full, fully faithful) iff all C(x,y)→D(Fx,Fy) are injective (surjective, bijective); essentially surjective iff every d is isomorphic to some F(c). A fully faithful F reflects isomorphisms.
as-functor: properties of F invariant under natural isomorphism.
why: finiteness for decision: for infinite C injectivity on hom-sets has no terminating test (computability).
origin: native
compute: finite C and D.
engines: none
formal: mathlib CategoryTheory.Functor.Full, CategoryTheory.Functor.Faithful, CategoryTheory.Functor.EssSurj, CategoryTheory.Functor.FullyFaithful, CategoryTheory.reflectsIsomorphisms_of_full_and_faithful
needs: categories.functor
test: Sets_*→Sets is faithful and not full. not: a faithful functor is injective on objects.
from: none ; Mathlib.CategoryTheory.Functor.FullyFaithful

### categories.equivalence
kind: comparison
statement: (F,G,η:id≅GF,ε:FG≅id). F is part of an equivalence iff it is fully faithful and essentially surjective.
as-functor: equivalences form the isomorphisms of the category of categories and isomorphism classes of functors.
why: the converse direction chooses for each d a pair (c,F(c)≅d): choice (truth without choice fails).
origin: native
compute: from chosen preimages: G(d)=c_d, G(g) the preimage of the conjugate.
engines: none
formal: mathlib CategoryTheory.Equivalence, CategoryTheory.Functor.IsEquivalence (defined as fully faithful and essentially surjective), CategoryTheory.Functor.asEquivalence
needs: categories.full-faithful-essentially-surjective categories.natural-transformation
test: matrices over a field K with objects ℕ are equivalent to finite-dimensional K-vector spaces. not: equivalent categories are isomorphic.
from: none ; Mathlib.CategoryTheory.Equivalence

### categories.skeleton
kind: constructor
statement: A full subcategory containing exactly one object of each isomorphism class; its inclusion is an equivalence. Two skeletons are isomorphic.
as-functor: not a functor of C on the nose: it depends on choices; on equivalence classes it is the identity.
why: choice of representatives and isomorphisms (truth); for finite sets the choice is given by n↦[n] but isomorphisms X≅[|X|] are choices of listings.
origin: native
compute: categories with a computable normal form, for instance finite sets with listings.
engines: CAP: CategoryOfSkeletalFinSets (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/SkeletalFinSets.gd) ; CAP: IsSkeletalCategory (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CAP.gd)
formal: mathlib CategoryTheory.Skeleton, CategoryTheory.fromSkeleton, CategoryTheory.IsSkeletonOf
needs: categories.equivalence
test: the skeleton of finite sets has objects [n], n∈ℕ. not: the inclusion of the skeleton is an isomorphism.
from: none ; Mathlib.CategoryTheory.Skeletal

### categories.adjunction
kind: constructor
statement: L⊣R for L:C→D, R:D→C: a bijection D(Lc,d)≅C(c,Rd) natural in c and d; equivalently η:id⇒RL, ε:LR⇒id with ε_L∘Lη=id, Rε∘η_R=id. Left adjoints preserve colimits, right adjoints limits. Adjoints are unique up to unique isomorphism; adjunctions compose.
as-functor: transposition is an isomorphism of functors C^op×D→Sets.
why: none
origin: native
compute: from η and R (or ε and L): f↦R(f)∘η_c and g↦ε_d∘L(g).
engines: none
formal: mathlib CategoryTheory.Adjunction, CategoryTheory.Adjunction.mkOfHomEquiv, CategoryTheory.Adjunction.comp, CategoryTheory.Adjunction.leftAdjointUniq, CategoryTheory.Adjunction.rightAdjoint_preservesLimits, CategoryTheory.Adjunction.leftAdjoint_preservesColimits
needs: categories.natural-transformation categories.hom-functor
test: 062.add-point ⊣ 062.forget. not: every functor preserving limits has a left adjoint without a size condition.
from: none ; survey 1.7, Mathlib.CategoryTheory.Adjunction.Basic

### categories.adjunction-monad
kind: functor
statement: L⊣R gives the monad (RL,η,RεL) on C, and a comparison K:D→Alg(RL), d↦(Rd,Rε_d), with U∘K=R; R is monadic iff K is an equivalence.
as-functor: from adjunctions with right adjoint out of D to monads on C.
why: none
origin: native
compute: total from unit and counit.
engines: none
formal: mathlib CategoryTheory.Adjunction.toMonad, CategoryTheory.Monad.comparison, CategoryTheory.Monad.comparisonForget, CategoryTheory.MonadicRightAdjoint
needs: categories.adjunction 064.monad
test: free monoid ⊣ forget gives the list monad and K is an equivalence. not: K is an equivalence for disc ⊣ (points:Top→Sets).
from: none ; Mathlib.CategoryTheory.Monad.Adjunction

### categories.idempotent-completion
kind: universal
statement: Kar(C): objects (x,e) with e²=e:x→x, morphisms f with e'fe=f; C→Kar(C), x↦(x,id), is fully faithful, and universal among functors to categories in which idempotents split.
as-functor: 2-functor Cat→Cat; C→Kar(C) is an equivalence iff idempotents of C split.
why: none
origin: native
compute: total with decidable equality of morphisms.
engines: none
formal: mathlib CategoryTheory.Idempotents.Karoubi, CategoryTheory.Idempotents.toKaroubi, CategoryTheory.IsIdempotentComplete, CategoryTheory.Idempotents.karoubiUniversal
needs: categories.functor-category
test: for C=Sets it is an equivalence, e splitting through its image. not: Kar(C)≃C for the one-object category {1,e}, e²=e≠1: Kar has two non-isomorphic objects.
from: none ; Mathlib.CategoryTheory.Idempotents.Karoubi

### categories.underlying-quiver
kind: functor
statement: U:Cat→Quiv with left adjoint Q↦Paths(Q): objects the vertices, morphisms finite paths, composition concatenation. A functor Paths(Q)→C is a choice of an object for each vertex and a morphism for each edge.
as-functor: Paths⊣U; hence functors and transformations on Paths(Q) need checking only on edges.
why: finite paths: infinite paths have no composite with a further edge.
origin: native
compute: total; paths are lists.
engines: SymPy: Diagram composites of named morphisms (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/categories/baseclasses.py)
formal: mathlib CategoryTheory.Paths, CategoryTheory.Paths.lift, CategoryTheory.Quiv, CategoryTheory.Quiv.forget, CategoryTheory.Quiv.adj
needs: categories.category categories.adjunction
test: Paths of one vertex with one loop is Bℕ. not: every category is free on a quiver (Bℤ/2).
from: none ; Mathlib.CategoryTheory.PathCategory.Basic

### categories.limit-of-a-diagram
kind: universal
statement: For D:J→C a cone is (c,λ:const_c⇒D); a limit is a terminal object of the category of cones: each cone (c,μ) has a unique u:c→lim D with λ_j∘u=μ_j. Colimits are limits in C^op. Unique up to unique isomorphism of cones.
as-functor: where limits of shape J exist, lim:Fun(J,C)→C is right adjoint to const.
why: existence is a property of (C,J): finite sets have no product of infinitely many copies of [2].
origin: native
compute: decided for finite C by search; in Sets by 001.limits.
engines: CAP: DirectProduct Equalizer FiberProduct Coproduct (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd)
formal: mathlib CategoryTheory.Limits.Cone, CategoryTheory.Limits.IsLimit, CategoryTheory.Limits.constLimAdj, CategoryTheory.Functor.const
needs: categories.natural-transformation categories.comma
test: the limit over J=∅ is a terminal object. not: a limit of D is unique as an object on the nose.
from: none ; survey 1.7, Mathlib.CategoryTheory.Limits.Cones

### categories.preserve-reflect-create-limits
kind: decision
statement: For F:C→D and a diagram X:J→C. F preserves limits of X if it sends each limit cone to a limit cone; reflects them if a cone on X with limit image is a limit cone; creates them if it reflects them and each limit cone of F∘X lifts, up to isomorphism of cones, to a cone on X. If F creates limits of X and F∘X has a limit, then X has one and F preserves it. Right adjoints preserve limits; fully faithful functors reflect them; if X has a limit and F is conservative and preserves it, F reflects it. Dually for colimits.
as-functor: each property is closed under composition of functors and invariant under natural isomorphism of F.
why: conservative: truth, the functor Preord→Sets preserves limits and does not reflect binary products (the discrete order on [2]×[2] over two chains [2])
origin: native
compute: not computable for arbitrary functors; for finite presented J, C, D by checking every cone.
engines: none
formal: mathlib CategoryTheory.Limits.PreservesLimit, CategoryTheory.Limits.ReflectsLimit, CategoryTheory.CreatesLimit, CategoryTheory.hasLimit_of_created, CategoryTheory.preservesLimit_of_createsLimit_and_hasLimit, CategoryTheory.Adjunction.rightAdjoint_preservesLimits, CategoryTheory.Limits.fullyFaithful_reflectsLimits, CategoryTheory.Limits.reflectsLimit_of_reflectsIsomorphisms
needs: categories.limit-of-a-diagram categories.adjunction categories.monomorphism-epimorphism-isomorphism
test: the forgetful functor Groups→Sets creates limits. not: it preserves coproducts.
from: Mathlib CategoryTheory/Limits/Preserves/Basic.lean ; Mathlib CategoryTheory/Limits/Creates.lean

### categories.final-functor
kind: decision
statement: u:I→J between small categories is final if for every j the comma category j↓u is nonempty and connected. Equivalently, for every D:J→Sets the canonical map colim_I D∘u→colim_J D is bijective; then the same holds for every D:J→C, one colimit existing iff the other does. Dually u is initial if every u↓j is nonempty and connected, and then lim_J D≅lim_I D∘u.
as-functor: final functors contain the equivalences and are closed under composition; u is final iff the left Kan extension of the constant 1 along u^op is constant 1.
why: nonempty: truth, ∅→1; connected: truth, 1⊔1→1 has colim D∘u=D⊔D
origin: native
compute: for finite J and I by connectivity of each comma category; for a full subposet of a directed poset it is cofinality.
engines: none
formal: mathlib CategoryTheory.Functor.Final, CategoryTheory.Functor.Initial, CategoryTheory.Functor.Final.colimitIso, CategoryTheory.Functor.Initial.limitIso, CategoryTheory.Functor.final_iff_isIso_colimit_pre (small categories in one universe)
needs: categories.comma categories.connected-components categories.limit-of-a-diagram
test: the inclusion of a terminal object is final, and so are the even numbers in (ℕ,≤). not: {0}→(ℕ,≤) is final.
from: Mathlib CategoryTheory/Limits/Final.lean

### categories.monoidal-structure
kind: constructor
statement: On a category C: a functor ⊗:C×C→C, an object 1 and natural isomorphisms (x⊗y)⊗z≅x⊗(y⊗z), 1⊗x≅x≅x⊗1 satisfying the pentagon and triangle identities; then every formal diagram built from these isomorphisms commutes (Mac Lane). A braiding is a natural isomorphism x⊗y≅y⊗x with the two hexagon identities; it is symmetric if its square is the identity. Closed: each −⊗y has a right adjoint. If finite products exist, a choice of them gives a symmetric structure (×,1).
as-functor: structure on C, transported along equivalences; not a property of C.
why: finite products: truth, only for the structure (×,1)
origin: native
compute: the identities are decidable for finite C and otherwise proved.
engines: CAP: TensorProductOnObjects AssociatorLeftToRight LeftUnitor Braiding (https://github.com/homalg-project/CAP_project/tree/master/MonoidalCategories/gap)
formal: mathlib CategoryTheory.MonoidalCategory, CategoryTheory.BraidedCategory, CategoryTheory.SymmetricCategory, CategoryTheory.MonoidalClosed, CategoryTheory.FreeMonoidalCategory.subsingleton_hom (coherence), CategoryTheory.CartesianMonoidalCategory
needs: categories.product categories.natural-transformation categories.adjunction
test: Sets carries (×,1) and (⊔,∅), both symmetric. not: both are closed (−⊔Y does not preserve the initial object ∅ for Y≠∅).
from: Mathlib CategoryTheory/Monoidal/Category.lean ; CAP MonoidalCategories

### categories.monoidal-functor
kind: constructor
statement: For monoidal C, D: a lax monoidal functor is F:C→D with natural maps Fx⊗Fy→F(x⊗y) and 1→F1 compatible with the associators and unitors; oplax with the arrows reversed; strong if these are isomorphisms; braided if compatible with braidings. A lax F sends monoids of C to monoids of D, an oplax F comonoids to comonoids. For L⊣R, oplax structures on L correspond bijectively to lax structures on R.
as-functor: monoidal categories with lax (oplax, strong) monoidal functors and monoidal transformations form 2-categories over CAT.
why: lax direction for monoids: truth, the multiplication is Fx⊗Fx→F(x⊗x)→Fx
origin: native
compute: the coherence identities are decidable for finite C.
engines: none
formal: mathlib CategoryTheory.Functor.LaxMonoidal, CategoryTheory.Functor.OplaxMonoidal, CategoryTheory.Functor.Monoidal, CategoryTheory.Functor.Braided, CategoryTheory.Functor.mapMon, CategoryTheory.Functor.mapComon, CategoryTheory.Adjunction.laxMonoidalEquivOplaxMonoidal
needs: categories.monoidal-structure categories.functor
test: X↦R^{(X)} is strong monoidal from (Sets,×) to (Mod_R,⊗), R commutative, and Mod_R→Sets is lax. not: Mod_R→Sets is strong monoidal for (⊗,×).
from: Mathlib CategoryTheory/Monoidal/Functor.lean

### categories.monomorphism-epimorphism-isomorphism
kind: method
statement: f:x→y is a monomorphism iff C(t,f) is injective for all t, an epimorphism iff C(f,t) is injective for all t, an isomorphism iff it has a two-sided inverse. Isomorphisms are both; functors preserve isomorphisms and split monomorphisms and epimorphisms.
as-functor: f↦f^{-1} is the isomorphism of categories.core-opposite.
why: none
origin: native
compute: finite C, or by the characterization in the given category (001.injective-surjective in Sets).
engines: CAP: IsMonomorphism IsEpimorphism IsIsomorphism (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/DerivedMethods.gi)
formal: mathlib CategoryTheory.Mono, CategoryTheory.Epi, CategoryTheory.IsIso, CategoryTheory.Iso, CategoryTheory.Functor.mapIso, CategoryTheory.SplitMono.map, CategoryTheory.SplitEpi.map
needs: categories.hom-functor
test: ℤ→ℚ is an epimorphism of rings. not: a morphism that is mono and epi is an isomorphism.
from: none ; survey 1.7

### categories.well-powered
kind: decision
statement: C is well-powered if for every object X the isomorphism classes of monomorphisms into X form a set Sub(X). Then Sub(X) is a partially ordered set; if C has pullbacks, X↦Sub(X) is a functor C^{op}→Posets. Sets (Sub(X)=P(X)) and R-modules (Sub(M)=submodules) are well-powered, and so is every locally small category with finite limits and a small strong generating family.
as-functor: Sub: C^{op}→Posets for C with pullbacks.
why: smallness: in the opposite of the ordered class of ordinals every arrow is a monomorphism and the subobjects of 0 form a proper class.
origin: derived categories.monomorphism-epimorphism-isomorphism
compute: not computable: a property of the size of C; for finite sets and finite modules the sets Sub(X) are finite and are enumerated
engines: none
formal: mathlib CategoryTheory.WellPowered, ModuleCat.wellPowered_moduleCat, Types.subobjectEquivSet
needs: categories.monomorphism-epimorphism-isomorphism 008.poset
test: Sub(𝔽_2²) has 5 elements and is not distributive. not: every locally small category is well-powered.
from: ; lean-categories #262

### categories.abelian
kind: decision
statement: C is abelian iff it is enriched in abelian groups, has a zero object, binary biproducts, kernels and cokernels, every monomorphism is a kernel and every epimorphism a cokernel.
as-functor: a property of C (the enrichment is unique when it exists), invariant under equivalence.
why: none
origin: native
compute: a proved property of each named category, not a run-time test.
engines: Sage: is_abelian (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/category.py) ; CAP: IsAbelianCategory (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/DerivedMethods.gi)
formal: mathlib CategoryTheory.Abelian, CategoryTheory.Preadditive
needs: categories.limit-of-a-diagram categories.monomorphism-epimorphism-isomorphism
test: modules over a ring are abelian. not: finitely generated free abelian groups are abelian: 2:ℤ→ℤ is mono and epi but not an isomorphism.
from: op:category:Category.is_abelian op:category_types:AbelianCategory.is_abelian ; Mathlib.CategoryTheory.Abelian.Basic

### categories.pasting-of-pullback-squares
kind: theorem
statement: In two adjacent commutative squares with right square a pullback, the left square is a pullback iff the outer rectangle is. Dually for pushouts.
as-functor: compatibility of base change with composition: (v∘u)^*≅u^*∘v^*.
why: none
origin: native
compute: the comparison map is built from the mediators.
engines: none
formal: mathlib CategoryTheory.IsPullback.paste_horiz_iff, CategoryTheory.IsPullback.paste_vert_iff, CategoryTheory.IsPushout.paste_horiz_iff, CategoryTheory.IsPushout.paste_vert_iff
needs: categories.limit-of-a-diagram
test: preimage of a preimage is the preimage along the composite. not: if left and outer are pullbacks then the right one is: take the left column ∅→∅ and the right square [1]→[1] over [2]→[1], which is not a pullback.
from: none ; Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Basic

### categories.declared-route-comparison
kind: cell
statement: For two composites P,Q:C→E of declared functors, a natural isomorphism α:P≅Q; for three composites the triangle of the three chosen isomorphisms must commute. If no such isomorphism is natural, one route is preferred or both are kept as separate functors.
as-functor: 2-morphism of CAT; the coherence condition is an equality of 2-morphisms.
why: none
origin: native
compute: components at each object, checked on generating morphisms.
engines: none
formal: mathlib CategoryTheory.CatCommSq (one square with its chosen isomorphism) ; new for the condition on three routes
needs: categories.natural-transformation
test: the two routes ordered sets→sets through 046 and 067 agree with identity components. not: any two parallel functors are naturally isomorphic (categories.objects and categories.connected-components are not).
from: none ; survey 1.7
