# Interface: finite sets, sums, products, pointed sets and the fixed coslice

This file lists the declarations and registry rows that tasks T001 to T008, T011, T024 and T025 publish. The signatures, rows and bodies of the extensions, tasks T009, T010 and T608, are in [records/v1.17.md](records/v1.17.md). The mathematical statements are in [core-obligations.md](core-obligations.md) and the purpose is in [spec.md](spec.md); this file gives each statement one Lean signature, one registry identifier and, where the language spells it, one surface name.

What is binding for a consumer: the registry identifier, the surface name, the mathematical type and the equations. A consumer resolves a row by its identifier and reads the declaration from the row. The Lean names printed here are the names the tasks use; if a proof engineer has to rename a helper, the identifier, the type and the equations stay.

Status words in the tables: "present" means that the row or declaration is in the repository before this feature; "T002" and the like name the task that writes it.

## Conventions

- `Sets.{u}` is `LeanCategories.Foundation.Mathlib.Sets.{u}`, the category of types in universe `u`. A morphism `f : X ⟶ Y` of `Sets` is built from a function by `TypeCat.ofHom` and is applied to an element as `f x`. `f ≫ g` is "first `f`, then `g`", which the text writes `g ∘ f`.
- `FinSet` is `FintypeCat.{u}`, the full subcategory of `Sets` on the finite sets, with all functions as morphisms, `FintypeCat.homMk` as constructor of morphisms and `FintypeCat.incl : FintypeCat ⥤ Type u` as inclusion.
- `fin n` is `CasCatalogue.Foundation.Objects.fin n : Sets.{0}`, the set `Fin n`. The chosen one-element set `1` is `fin 1`, the chosen empty set `0` is `fin 0`. Because `fin 1` lives in universe 0, every declaration that uses a point is stated in universe 0. The sums and products themselves are stated in every universe.
- A point of `X` is a morphism `fin 1 ⟶ X`. An element of `X` is a term of the type `X`. The two are related by `pointEquiv` below and are not identified.
- Pointed sets are the objects of the registered category `cat.pointed_sets`, which is the category of elements of the identity functor of `Sets`: an object `P` has a carrier `P.obj` and an element `P.val`, and a morphism is a function that carries the element to the element. Mathlib's category `Pointed` is a different type. The equivalence between the two is a published declaration, not an equality.
- The general definition comes first. The finite versions are restrictions of it, each with a comparison isomorphism. No statement for general sets assumes finiteness.
- All declarations below are in the namespace `CasCatalogue.Foundation.PublicTransport` in the module `LeanCategories/Catalogue/Semantics/Foundation/PublicTransport.lean` unless another owner is named. Their checks are in the namespace `CasCatalogue.Foundation.PublicTransportChecks` in `LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
- Definitions that produce a set, a function or a point are computable: `#eval` of their value at `Fin n` reduces. For the pointed sets this requires that `pointed` builds its object from `𝟭 (Type 0)`, as in section 5. The category structure of `cat.pointed_sets` is not computable. Equivalences, natural isomorphisms, limit cones and functors that are composed with `fun.pointed_sets.projection` are therefore `noncomputable`, as marked below, and a composite `f ≫ g` of pointed maps cannot be printed. A program prints the composite of the underlying maps, `f.hom ≫ g.hom`, which is equal to it by `pointedMap_comp`. Statements about cardinals are not computable and are propositions or existing functors.

The signatures below assume, inside the namespace,

```lean
open CategoryTheory CategoryTheory.Limits
export LeanCategories.Foundation.Mathlib (Sets)
open CasCatalogue.Foundation.Objects (fin)
open CasCatalogue.Limits.Registration (setsCoproduct setsProduct)
open CasCatalogue.Algebra.Automorphisms.Registration
  (pointedSetsCategory pointedSetsProjectionDeclaration)
open CasCatalogue.Catalogue.ConstructorRegistration (coreSetsCategory cosliceSetsCategory)
open CasCatalogue.Foundation.Cardinality (cardinalsCategory setsCardinality)
universe u v
```

`Sets` is exported into the namespace and not only opened, because `CasCatalogue.Foundation.Sets` is a present constant, the category expression of `cat.sets`. Inside every namespace below `CasCatalogue.Foundation` that constant is found before an opened name. The namespaces `PublicTransportChecks` and `PublicTransportExtensions` need the same line.

The files are modules (`module`, `public import`, `@[expose] public section`). They import `Semantics/Foundation/Cardinality`, `Semantics/Foundation/FiniteObjects`, `Semantics/Foundation/CoreIsomorphisms`, `Semantics/Limits/Registration`, `Semantics/Algebra/Automorphisms`, `Mathlib.CategoryTheory.Category.Pointed` and `Mathlib.CategoryTheory.FintypeCat`.

## 1. Sets and maps (T001)

```lean
def identity (X : Sets.{u}) : X ⟶ X := 𝟙 X
def compose {X Y Z : Sets.{u}} (f : X ⟶ Y) (g : Y ⟶ Z) : X ⟶ Z := f ≫ g
def applyPoint {X Y : Sets.{0}} (f : X ⟶ Y) (x : fin 1 ⟶ X) : fin 1 ⟶ Y := x ≫ f
theorem map_ext_iff {X Y : Sets.{u}} (f g : X ⟶ Y) : f = g ↔ ∀ x : X, f x = g x
instance mapDecidableEq {X Y : Sets.{u}} [Fintype X] [DecidableEq Y] : DecidableEq (X ⟶ Y)
def mapEqual {X Y : Sets.{0}} [Fintype X] [DecidableEq Y] (f g : X ⟶ Y) :
    fin 1 ⟶ (Bool : Sets.{0}) := TypeCat.ofHom fun _ => decide (f = g)
theorem mapEqual_eq_true_iff {X Y : Sets.{0}} [Fintype X] [DecidableEq Y] (f g : X ⟶ Y) :
    mapEqual f g (0 : Fin 1) = true ↔ f = g
theorem singleton_unique (x : Fin 1) : x = 0
theorem no_element_of_empty : IsEmpty (Fin 0)
```

`map_ext_iff` holds for all sets. Its decision `mapEqual` needs a finite source, because it compares the two values at every element, and decidable equality of the target. A set without these two instances has no `mapEqual`.

A map given by its graph is the present row `graph.sets`, declaration `CasCatalogue.Foundation.Morphisms.ofGraph (l : List (X × Y)) (total) (_nodup) : X ⟶ Y`: `total` states that every element of `X` is a first entry of `l`, `_nodup` that no first entry occurs twice.

## 2. Isomorphisms and cardinality (T001, T025)

```lean
def coreForward {X Y : coreSetsCategory.{u}} (e : X ⟶ Y) : X.of ⟶ Y.of := e.iso.hom
def coreBackward {X Y : coreSetsCategory.{u}} (e : X ⟶ Y) : Y.of ⟶ X.of := e.iso.inv
theorem coreForward_backward {X Y : coreSetsCategory.{u}} (e : X ⟶ Y) :
    coreForward e ≫ coreBackward e = 𝟙 X.of
theorem coreBackward_forward {X Y : coreSetsCategory.{u}} (e : X ⟶ Y) :
    coreBackward e ≫ coreForward e = 𝟙 Y.of
-- T025
def coreMk (A B : Sets.{u}) (f : A ⟶ B) (g : B ⟶ A) (left : f ≫ g = 𝟙 A) (right : g ≫ f = 𝟙 B) :
    Core.mk A ⟶ Core.mk B := CoreHom.mk ⟨f, g, left, right⟩
theorem cardinal_eq_of_coreHom {A B : Sets.{u}} (e : Core.mk A ⟶ Core.mk B) :
    Cardinal.mk A = Cardinal.mk B
```

The cardinality functor is the present `CasCatalogue.Foundation.Cardinality.setsCardinality : coreSetsCategory.{u} ⥤ cardinalsCategory.{u}`, whose target is the discrete category on `Cardinal.{u}`. It is defined on isomorphisms only. Its restriction and the count of a finite set are

```lean
def coreFiniteSetsCategory := Constructors.core LeanCategories.Foundation.Mathlib.FiniteSets.{u}
def finiteCardinality : coreFiniteSetsCategory.{u} ⥤ cardinalsCategory.{u} :=
  Constructors.coreMap FintypeCat.incl ⋙ setsCardinality
theorem mk_fin (n : ℕ) : Cardinal.mk (Fin n) = n                      -- Mathlib Cardinal.mk_fin
noncomputable def finiteCardinalEquiv : {κ : Cardinal.{u} // κ < Cardinal.aleph0} ≃ ℕ
theorem finiteCardinalEquiv_symm (n : ℕ) : (finiteCardinalEquiv.symm n : Cardinal.{u}) = n
```

`coreFiniteSetsCategory` is a named constant for two reasons: the row `cat.core_finite_sets`, which is the source of the functor row, needs a declaration, and the universe of `Constructors.core (Cat.of FintypeCat.{u})` written in the type of `finiteCardinality` is not determined.

`finiteCardinalEquiv` has the finite cardinals as source. There is no function of this kind on all cardinals in the interface.

## 3. Arrows of a category (T001)

For every category `C` the arrow category is Mathlib's `Arrow C`, registered through the constructor `ctor.arrow`; the row for sets is `cat.arrows_sets` (present).

```lean
def arrowMk {C : Type u} [Category.{v} C] {X Y : C} (f : X ⟶ Y) : Arrow C := Arrow.mk f
def arrowMap {C : Type u} [Category.{v} C] (a b : Arrow C) (l : a.left ⟶ b.left)
    (r : a.right ⟶ b.right) (square : l ≫ b.hom = a.hom ≫ r) : a ⟶ b := Arrow.homMk l r square
def arrowSource {C : Type u} [Category.{v} C] (a : Arrow C) : C := a.left
def arrowTarget {C : Type u} [Category.{v} C] (a : Arrow C) : C := a.right
def arrowDefiningMap {C : Type u} [Category.{v} C] (a : Arrow C) : a.left ⟶ a.right := a.hom
def arrowLeft {C : Type u} [Category.{v} C] {a b : Arrow C} (s : a ⟶ b) : a.left ⟶ b.left := s.left
def arrowRight {C : Type u} [Category.{v} C] {a b : Arrow C} (s : a ⟶ b) : a.right ⟶ b.right := s.right
```

The registry rows name constants, so each of the seven definitions has its value at the category of sets as a named, reducible definition:

```lean
abbrev setsArrowMk {X Y : Sets.{u}} (f : X ⟶ Y) : Arrow Sets.{u} := arrowMk f
abbrev setsArrowMap (a b : Arrow Sets.{u}) (l : a.left ⟶ b.left) (r : a.right ⟶ b.right)
    (square : l ≫ b.hom = a.hom ≫ r) : a ⟶ b := arrowMap a b l r square
abbrev setsArrowSource (a : Arrow Sets.{u}) : Sets.{u} := arrowSource a
abbrev setsArrowTarget (a : Arrow Sets.{u}) : Sets.{u} := arrowTarget a
abbrev setsArrowDefiningMap (a : Arrow Sets.{u}) : a.left ⟶ a.right := arrowDefiningMap a
abbrev setsArrowLeft {a b : Arrow Sets.{u}} (s : a ⟶ b) : a.left ⟶ b.left := arrowLeft s
abbrev setsArrowRight {a b : Arrow Sets.{u}} (s : a ⟶ b) : a.right ⟶ b.right := arrowRight s
```
 "`arrowMk` at `Sets`" in section 9 means `setsArrowMk`, and so on.

The seven rows of T001 belong to `cat.arrows_sets`. At another category the general definitions are the declaration of no row. Pointed sets get constants and rows of their own from T010 ([records/v1.17.md](records/v1.17.md)), with bodies that make and take apart the structure `Comma` of Mathlib.

Two squares with equal left and equal right components are equal. Source and target are the object maps of `Arrow.leftFunc` and `Arrow.rightFunc`.

## 4. The chosen sum (T002)

`S(X,Y)` is the apex of the present chosen cocone `setsCoproduct X Y` (row `colim.sets.coproduct`), which is the disjoint union `X ⊕ Y`.

```lean
variable {X X' X'' Y Y' Y'' Z : Sets.{u}}
def sumObj (X Y : Sets.{u}) : Sets.{u} := (setsCoproduct X Y).cocone.pt
def sumInl (X Y : Sets.{u}) : X ⟶ sumObj X Y          -- the leg at `left`,  x ↦ Sum.inl x
def sumInr (X Y : Sets.{u}) : Y ⟶ sumObj X Y          -- the leg at `right`, y ↦ Sum.inr y
def copair {X Y Z : Sets.{u}} (f : X ⟶ Z) (g : Y ⟶ Z) : sumObj X Y ⟶ Z
theorem sumInl_copair (f : X ⟶ Z) (g : Y ⟶ Z) : sumInl X Y ≫ copair f g = f
theorem sumInr_copair (f : X ⟶ Z) (g : Y ⟶ Z) : sumInr X Y ≫ copair f g = g
theorem copair_unique (f : X ⟶ Z) (g : Y ⟶ Z) (h : sumObj X Y ⟶ Z)
    (hl : sumInl X Y ≫ h = f) (hr : sumInr X Y ≫ h = g) : h = copair f g
def sumMap {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y') : sumObj X Y ⟶ sumObj X' Y' :=
  copair (f ≫ sumInl X' Y') (g ≫ sumInr X' Y')
theorem sumMap_id (X Y : Sets.{u}) : sumMap (𝟙 X) (𝟙 Y) = 𝟙 (sumObj X Y)
theorem sumMap_comp (f : X ⟶ X') (f' : X' ⟶ X'') (g : Y ⟶ Y') (g' : Y' ⟶ Y'') :
    sumMap (f ≫ f') (g ≫ g') = sumMap f g ≫ sumMap f' g'
theorem sumObj_finite (X Y : Sets.{u}) [Finite X] [Finite Y] : Finite (sumObj X Y)
```

Positions. For `X = Fin m` and `Y = Fin n` the elements of the sum are numbered by Mathlib's `finSumFinEquiv : Fin m ⊕ Fin n ≃ Fin (m + n)`: `Sum.inl i` has number `i` and `Sum.inr j` has number `m + j`.

## 5. Points and pointed sets (T003)

```lean
def constantPoint {X : Sets.{0}} (a : X) : fin 1 ⟶ X := TypeCat.ofHom fun _ => a
def pointEquiv (X : Sets.{0}) : (fin 1 ⟶ X) ≃ X          -- x ↦ x 0, inverse constantPoint
theorem pointEquiv_naturality {X Y : Sets.{0}} (f : X ⟶ Y) (x : fin 1 ⟶ X) :
    pointEquiv Y (x ≫ f) = f (pointEquiv X x)

def pointed (X : Sets.{0}) (x : fin 1 ⟶ X) : pointedSetsCategory.{0} :=  -- carrier X, element x 0
  Functor.elementsMk (𝟭 (Type 0)) X (x (0 : Fin 1))
def selectedPoint (P : pointedSetsCategory.{0}) : fin 1 ⟶ P.obj         -- the constant map at P.val
theorem selectedPoint_pointed (X : Sets.{0}) (x : fin 1 ⟶ X) : selectedPoint (pointed X x) = x
def pointedMap (P Q : pointedSetsCategory.{0}) (f : P.obj ⟶ Q.obj)
    (preserves : selectedPoint P ≫ f = selectedPoint Q) : P ⟶ Q
def pointedHomEquiv (P Q : pointedSetsCategory.{0}) :
    (P ⟶ Q) ≃ {f : P.obj ⟶ Q.obj // selectedPoint P ≫ f = selectedPoint Q}
theorem pointedMap_id (P : pointedSetsCategory.{0}) :
    pointedMap P P (𝟙 P.obj) (Category.comp_id _) = 𝟙 P
theorem pointedMap_comp {P Q R : pointedSetsCategory.{0}} (f : P ⟶ Q) (g : Q ⟶ R) :
    (f ≫ g).hom = f.hom ≫ g.hom

noncomputable def pointedEquivalence : pointedSetsCategory.{0} ≌ Pointed.{0}
noncomputable def pointedEquivalenceForget :
    pointedEquivalence.functor ⋙ forget Pointed ≅ pointedSetsProjectionDeclaration.{0}

abbrev FinitePointed := ObjectProperty.FullSubcategory
  (fun P : pointedSetsCategory.{0} => Finite P.obj)
noncomputable def finitePointedEquivalence :
    FinitePointed ≌ ObjectProperty.FullSubcategory (fun P : Pointed.{0} => Finite P)
```

The forgetful functor `U` is the present row `fun.pointed_sets.projection`, declaration `pointedSetsProjectionDeclaration`, `U(P) = P.obj`, `U(f) = f.hom`.

The form `Pointed.make(X, a)` with an element `a : X` is `pointed X (constantPoint a)`. It is not a second constructor and has no row.

## 6. Free pointing and forgetting (T004, T005)

```lean
def freePointing : Sets.{0} ⥤ pointedSetsCategory.{0} where
  obj X := pointed (sumObj X (fin 1)) (sumInr X (fin 1))
  map f := pointedMap _ _ (sumMap f (𝟙 (fin 1))) (by
    rw [selectedPoint_pointed, selectedPoint_pointed]; exact sumInr_copair _ _)
  map_id X := Functor.Elements.Hom.ext (sumMap_id X (fin 1))
  map_comp f g := Functor.Elements.Hom.ext (sumMap_comp f g (𝟙 _) (𝟙 _))
def optionIso (X : Sets.{0}) : sumObj X (fin 1) ≅ (Option X : Sets.{0})   -- inl x ↦ some x, inr 0 ↦ none
noncomputable def freePointingIsoOption : freePointing ⋙ pointedEquivalence.functor ≅ typeToPointed.{0}
noncomputable def finiteFreePointing : FintypeCat.{0} ⥤ FinitePointed
noncomputable def finiteFreePointingIso :
    finiteFreePointing ⋙ ObjectProperty.ι _ ≅ FintypeCat.incl.{0} ⋙ freePointing
-- T005
noncomputable def freePointingCarrier : Sets.{0} ⥤ Sets.{0} :=
  freePointing ⋙ pointedSetsProjectionDeclaration
theorem freePointingCarrier_obj (X : Sets.{0}) : freePointingCarrier.obj X = sumObj X (fin 1)
theorem freePointingCarrier_map {X Y : Sets.{0}} (f : X ⟶ Y) :
    freePointingCarrier.map f = sumMap f (𝟙 (fin 1))
```

`freePointingCarrier` is not the identity functor: its value at `fin 0` has one element.

## 7. The chosen product and the product of pointed sets (T006)

`P(X,Y)` is the apex of the present chosen cone `setsProduct X Y` (row `lim.sets.product`), which is `X × Y`.

```lean
variable {X X' X'' Y Y' Y'' Z : Sets.{u}}
def prodObj (X Y : Sets.{u}) : Sets.{u} := (setsProduct X Y).cone.pt
def prodFst (X Y : Sets.{u}) : prodObj X Y ⟶ X
def prodSnd (X Y : Sets.{u}) : prodObj X Y ⟶ Y
def pair {X Y Z : Sets.{u}} (f : Z ⟶ X) (g : Z ⟶ Y) : Z ⟶ prodObj X Y
theorem pair_fst (f : Z ⟶ X) (g : Z ⟶ Y) : pair f g ≫ prodFst X Y = f
theorem pair_snd (f : Z ⟶ X) (g : Z ⟶ Y) : pair f g ≫ prodSnd X Y = g
theorem pair_unique (f : Z ⟶ X) (g : Z ⟶ Y) (h : Z ⟶ prodObj X Y)
    (h₁ : h ≫ prodFst X Y = f) (h₂ : h ≫ prodSnd X Y = g) : h = pair f g
def prodMap (f : X ⟶ X') (g : Y ⟶ Y') : prodObj X Y ⟶ prodObj X' Y' :=
  pair (prodFst X Y ≫ f) (prodSnd X Y ≫ g)
theorem prodMap_id (X Y : Sets.{u}) : prodMap (𝟙 X) (𝟙 Y) = 𝟙 (prodObj X Y)
theorem prodMap_comp (f : X ⟶ X') (f' : X' ⟶ X'') (g : Y ⟶ Y') (g' : Y' ⟶ Y'') :
    prodMap (f ≫ f') (g ≫ g') = prodMap f g ≫ prodMap f' g'
theorem prodObj_finite (X Y : Sets.{u}) [Finite X] [Finite Y] : Finite (prodObj X Y)

def pointedProduct (P Q : pointedSetsCategory.{0}) : pointedSetsCategory.{0} :=
  pointed (prodObj P.obj Q.obj) (pair (selectedPoint P) (selectedPoint Q))
def pointedFst (P Q : pointedSetsCategory.{0}) : pointedProduct P Q ⟶ P
def pointedSnd (P Q : pointedSetsCategory.{0}) : pointedProduct P Q ⟶ Q
def pointedPair {R P Q : pointedSetsCategory.{0}} (f : R ⟶ P) (g : R ⟶ Q) : R ⟶ pointedProduct P Q
def pointedProductMap {P P' Q Q' : pointedSetsCategory.{0}} (f : P ⟶ P') (g : Q ⟶ Q') :
    pointedProduct P Q ⟶ pointedProduct P' Q'
noncomputable def pointedProductLimit (P Q : pointedSetsCategory.{0}) :
    LimitCone (Limits.pair P Q)
```

The underlying maps of `pointedFst`, `pointedSnd`, `pointedPair f g` and `pointedProductMap f g` are `prodFst`, `prodSnd`, `pair` and `prodMap` of the underlying maps.

Positions. For `X = Fin m` and `Y = Fin n` the elements of the product are numbered by Mathlib's `finProdFinEquiv : Fin m × Fin n ≃ Fin (m * n)`: `(i, j)` has number `i * n + j`.

## 8. The coslice under the chosen two-element set (T007, T008)

```lean
def two : Sets.{0} := sumObj (fin 1) (fin 1)
def twoPoint (j : Fin 2) : fin 1 ⟶ two := if j = 0 then sumInl (fin 1) (fin 1) else sumInr (fin 1) (fin 1)
def cosliceTwo := cosliceSetsCategory.{0} two                       -- Under two
def cosliceMk {X : Sets.{0}} (q : two ⟶ X) : cosliceTwo := Under.mk q
def cosliceMap (c c' : cosliceTwo) (u : c.right ⟶ c'.right) (triangle : c.hom ≫ u = c'.hom) :
    c ⟶ c' := Under.homMk u triangle
def cosliceStructure (c : cosliceTwo) : two ⟶ c.right := c.hom
def cosliceForget : cosliceTwo ⥤ Sets.{0} := Under.forget two
def selectPoint (j : Fin 2) : cosliceTwo ⥤ pointedSetsCategory.{0} where
  obj c := pointed c.right (twoPoint j ≫ c.hom)
  map u := pointedMap _ _ u.right (by
    rw [selectedPoint_pointed, selectedPoint_pointed]
    exact congrArg (twoPoint j ≫ ·) (Under.w u))
  map_id _ := rfl
  map_comp _ _ := rfl
def selectPoint0 := selectPoint 0
def selectPoint1 := selectPoint 1

theorem selectPoint_forget (j : Fin 2) :
    selectPoint j ⋙ pointedSetsProjectionDeclaration = cosliceForget
noncomputable def cosliceCell0 : cosliceForget ≅ selectPoint0 ⋙ pointedSetsProjectionDeclaration
noncomputable def cosliceCell1 : cosliceForget ≅ selectPoint1 ⋙ pointedSetsProjectionDeclaration
noncomputable def cosliceCell01 : selectPoint0 ⋙ pointedSetsProjectionDeclaration ≅
    selectPoint1 ⋙ pointedSetsProjectionDeclaration
theorem cosliceCell_coherent : cosliceCell0 ≪≫ cosliceCell01 = cosliceCell1
noncomputable def cosliceComponent0 (c : cosliceTwo) :
    cosliceForget.obj c ⟶ (selectPoint0 ⋙ pointedSetsProjectionDeclaration).obj c :=
  cosliceCell0.hom.app c
noncomputable def cosliceComponent1 (c : cosliceTwo) :
    cosliceForget.obj c ⟶ (selectPoint1 ⋙ pointedSetsProjectionDeclaration).obj c :=
  cosliceCell1.hom.app c
noncomputable def cosliceComponent01 (c : cosliceTwo) :
    (selectPoint0 ⋙ pointedSetsProjectionDeclaration).obj c ⟶
      (selectPoint1 ⋙ pointedSetsProjectionDeclaration).obj c := cosliceCell01.hom.app c

abbrev FiniteCosliceTwo := ObjectProperty.FullSubcategory (fun c : cosliceTwo => Finite c.right)
theorem finiteSelectPoint_not_iso :
    IsEmpty (ObjectProperty.ι _ ⋙ selectPoint0 ≅
      (ObjectProperty.ι _ : FiniteCosliceTwo ⥤ cosliceTwo) ⋙ selectPoint1)
theorem selectPoint_not_iso : IsEmpty (selectPoint0 ≅ selectPoint1)
theorem selectPoint_ne : selectPoint0 ≠ selectPoint1
theorem no_point_of_every_finite_set :
    IsEmpty (∀ X : FintypeCat.{0}, FintypeCat.of (Fin 1) ⟶ X)
```

The three negative statements are written with `IsEmpty`, which is equivalent to `¬ Nonempty` by Mathlib's `not_nonempty_iff`; the declaration audit of this repository refuses a declaration whose type contains `Nonempty`.

The three comparison isomorphisms have the identity of `c.right` as component at every `c`. The theorem on the finite coslice is the stronger one: a natural isomorphism on all of `cosliceTwo` restricts to the finite part.

## 9. Registry rows

Every category row and every functor row has the fields `expression` and `realization`, as the rows in `Semantics/Algebra/Automorphisms.lean`. The registry refuses a functor whose source or target category has no registered realization.

Category rows. `cat.core_finite_sets` has the expression `.construct ConstructorId.core #[.category (.classifierTotal ClassifierId.setsFinite)]`, which is `Core` applied to the expression of `cat.finite_sets`. `cat.coslice_two` has the expression `.construct ConstructorId.coslice #[.category Foundation.Sets, .object ParameterId.k]` with the new `ParameterId.k := ⟨"K"⟩`; its parameter name keeps it apart from the present `cat.coslice_sets`, whose base is a variable `X`.

| Identifier | Declaration | Surface name | Written by |
| --- | --- | --- | --- |
| `cat.sets` | `LeanCategories.Foundation.Mathlib.Sets` | `Sets` | present |
| `cat.finite_sets` | `LeanCategories.Foundation.Mathlib.FiniteSets` | `FiniteSets` | present |
| `cat.core_sets` | `coreSetsCategory` | none, written `Core(Sets)` | present |
| `cat.core_finite_sets` | `coreFiniteSetsCategory` | none, written `Core(FiniteSets)` | T001 |
| `cat.arrows_sets` | `arrowsSetsCategory` | none, written `Arrows(Sets)` | present |
| `cat.cardinals` | `cardinalsCategory` | `Card` | present |
| `cat.pointed_sets` | `pointedSetsCategory` | `PointedSets` | row present, name T024 |
| `cat.coslice_two` | `cosliceTwo` | none | T007 |

Object rows. The rows whose surface name is "internal" need a nonempty name because the registry requires one; the language does not use it.

| Identifier | Category | Declaration | Name | Written by |
| --- | --- | --- | --- | --- |
| `obj.sets.fin` | `cat.sets` | `Objects.fin` | `Fin` | present |
| `obj.finite_sets.fin` | `cat.finite_sets` | `FiniteObjects.finiteFin` | `Fin` | present |
| `obj.arrows_sets.make` | `cat.arrows_sets` | `arrowMk` at `Sets` | `ArrowObject` (internal) | T001 |
| `obj.sets.arrow_source` | `cat.sets` | `arrowSource` at `Sets` | `arrow_source` (internal) | T001 |
| `obj.sets.arrow_target` | `cat.sets` | `arrowTarget` at `Sets` | `arrow_target` (internal) | T001 |
| `obj.sets.coproduct` | `cat.sets` | `sumObj` | `coproduct_object` (internal) | T002 |
| `obj.pointed_sets.make` | `cat.pointed_sets` | `pointed` | `PointedSet` | T003 |
| `obj.sets.product` | `cat.sets` | `prodObj` | `product_object` (internal) | T006 |
| `obj.pointed_sets.product` | `cat.pointed_sets` | `pointedProduct` | `pointed_product` (internal) | T006 |
| `obj.coslice_two.make` | `cat.coslice_two` | `cosliceMk` | `CosliceOb` | T007 |

Morphism rows. The category column is the category in which the declaration is a family of morphisms.

| Identifier | Category | Declaration | Name | Written by |
| --- | --- | --- | --- | --- |
| `graph.sets` (graph row) | `cat.sets` | `Morphisms.ofGraph` | map literal | present |
| `mor.sets.id` | `cat.sets` | `identity` | `identity` (language: `id(X)`) | T001 |
| `mor.sets.compose` | `cat.sets` | `compose` | `compose` (language: `g ∘ f`) | T001 |
| `mor.sets.apply` | `cat.sets` | `applyPoint` | `apply` (language: `f(x)`) | T001 |
| `mor.sets.map_eq` | `cat.sets` | `mapEqual` | `map_equal` (language: `f = g`) | T001 |
| `mor.arrows_sets.make` | `cat.arrows_sets` | `arrowMap` at `Sets` | `ArrowMap` | T001 |
| `mor.sets.arrow_map` | `cat.sets` | `arrowDefiningMap` at `Sets` | `arrow_map` (internal) | T001 |
| `mor.sets.arrow_left` | `cat.sets` | `arrowLeft` at `Sets` | `arrow_left` (internal) | T001 |
| `mor.sets.arrow_right` | `cat.sets` | `arrowRight` at `Sets` | `arrow_right` (internal) | T001 |
| `mor.sets.core_forward` | `cat.sets` | `coreForward` | `core_forward` (language: `.forward()`) | T001 |
| `mor.sets.core_backward` | `cat.sets` | `coreBackward` | `core_backward` (language: `.backward()`) | T001 |
| `mor.core_sets.specified_iso` | `cat.core_sets` | `CoreIsomorphisms.setsIso` | `core_iso` | present |
| `mor.core_sets.make` | `cat.core_sets` | `coreMk` | `CoreMap` | T025 |
| `mor.sets.coproduct_left` | `cat.sets` | `sumInl` | `coproduct_left` (internal) | T002 |
| `mor.sets.coproduct_right` | `cat.sets` | `sumInr` | `coproduct_right` (internal) | T002 |
| `mor.sets.copair` | `cat.sets` | `copair` | `copair` (internal) | T002 |
| `mor.sets.coproduct_map` | `cat.sets` | `sumMap` | `coproduct_map` (internal) | T002 |
| `mor.sets.selected_point` | `cat.sets` | `selectedPoint` | `selected_point` (language: `.structure()` of a pointed set) | T003 |
| `mor.pointed_sets.make` | `cat.pointed_sets` | `pointedMap` | `PointedMap` | T003 |
| `mor.sets.product_left` | `cat.sets` | `prodFst` | `product_left` (internal) | T006 |
| `mor.sets.product_right` | `cat.sets` | `prodSnd` | `product_right` (internal) | T006 |
| `mor.sets.pair` | `cat.sets` | `pair` | `pair` (internal) | T006 |
| `mor.sets.product_map` | `cat.sets` | `prodMap` | `product_map` (internal) | T006 |
| `mor.pointed_sets.product_map` | `cat.pointed_sets` | `pointedProductMap` | `pointed_product_map` (internal) | T006 |
| `mor.coslice_two.make` | `cat.coslice_two` | `cosliceMap` | `CosliceMap` | T007 |
| `mor.sets.coslice_two_structure` | `cat.sets` | `cosliceStructure` | `coslice_structure` (language: `.structure()` of a coslice object) | T007 |
| `mor.sets.coslice_two_component_0` | `cat.sets` | `cosliceComponent0` | `coslice_component_0` (internal) | T007 |
| `mor.sets.coslice_two_component_1` | `cat.sets` | `cosliceComponent1` | `coslice_component_1` (internal) | T007 |
| `mor.sets.coslice_two_component_01` | `cat.sets` | `cosliceComponent01` | `coslice_component_01` (internal) | T007 |

Functor rows. A structural functor sends an object to its underlying object; the registry inherits methods along structural functors only. Free pointing is a construction and is not structural.

| Identifier | Source and target | Declaration | Structural | Surface name (T024) | Written by |
| --- | --- | --- | --- | --- | --- |
| `fun.sets.cardinality` | `Core(Sets)` to `cat.cardinals` | `Cardinality.setsCardinality` | no | none | present |
| `fun.core_finite_sets.cardinality` | `cat.core_finite_sets` to `cat.cardinals` | `finiteCardinality` | no | none | T001 |
| `fun.pointed_sets.projection` | `cat.pointed_sets` to `cat.sets` | `pointedSetsProjectionDeclaration` | yes | `PointedProjection` | present |
| `fun.sets.free_pointing` | `cat.sets` to `cat.pointed_sets` | `freePointing` | no | `FreePointing` | T004 |
| `fun.sets.free_pointing_carrier` | `cat.sets` to `cat.sets` | `freePointingCarrier` | no | none | T005 |
| `fun.coslice_two.forget` | `cat.coslice_two` to `cat.sets` | `cosliceForget` | yes | `CosliceForget` | T007 |
| `fun.coslice_two.select_point_0` | `cat.coslice_two` to `cat.pointed_sets` | `selectPoint0` | yes | `SelectPoint(0)` | T007 |
| `fun.coslice_two.select_point_1` | `cat.coslice_two` to `cat.pointed_sets` | `selectPoint1` | yes | `SelectPoint(1)` | T007 |

`fun.coslice_two.forget` is registered before the two point functors. The registry refuses a structural functor that is definitionally an existing structural composite, and `cosliceForget` is definitionally `selectPoint0 ⋙ U`; registered first, it is accepted, and the three cells below state the agreement of the routes.

Limit, method and cell rows.

| Identifier | Content | Written by |
| --- | --- | --- |
| `colim.sets.coproduct` | `setsCoproduct`; legs `left`, `right`; language `Coproduct(X,Y)`, `.obj()`, `.leg(0)`, `.leg(1)`, `.factor(f,g)` | present |
| `lim.sets.product` | `setsProduct`; legs `left`, `right`; language `Product(X,Y)` | present |
| `lim.pointed_sets.product` | `pointedProductLimit`; legs `left`, `right`; language `Product(P,Q)` at pointed sets | T006 |
| `meth.cardinality` | owner `cat.sets`, functor `fun.sets.cardinality`; language `\|X\|` | present |
| `cell.coslice_two.forget_point_0` | `cosliceCell0`, left route `fun.coslice_two.forget`, right route `fun.coslice_two.select_point_0` then `fun.pointed_sets.projection` | T007 |
| `cell.coslice_two.forget_point_1` | `cosliceCell1`, the same with `select_point_1` | T007 |
| `cell.coslice_two.point_0_point_1` | `cosliceCell01`, between the two composites | T007 |

There is no cell between `fun.coslice_two.select_point_0` and `fun.coslice_two.select_point_1`, because `selectPoint_not_iso` proves that no natural isomorphism exists. A request that needs one of the two without naming it is ambiguous.

## 10. Published bodies

A body is a transparent Lean term together with a proof, for all parameters at once, that it equals the target family. It is published by `normalized_computation_derivation` and read by `checkedComputationDerivations`. A body names public families in two ways:

- as a *slot*: a first argument of the body, listed in `prerequisites` and addressed by its registry identifier. A slot is an arbitrary value of the family's complete type inside the body. It can be used where the body needs no law of the family.
- as a *head*: the declaration of a registered row, applied inside the term. It is used where a law of the family enters a proof in the body, which is the case for every functor (`map_id`, `map_comp`) and for every preservation proof, and where the type of a slot already names it (the type of `mor.sets.copair` names `sumObj`).

A body can also use the constructor and the fields of a structure, if its data are objects and maps of registered categories. These are no rows and no requests: the consumer keeps the data that are put together and returns one of them (cas-dsl 001 T509). The bodies below use this for the structure `Functor`, and the body of `fun.core_finite_sets.cardinality` also for `Core`, `CoreHom` and `Iso`; the bodies of T010 also use it for `Comma` and `CommaMorphism`. Every other constant of a body is unfolded, and a constant that remains and is not the declaration of exactly one row is an error. `BodyHeads.checkBodies` of T009 checks this.

A body takes the carrier of a pointed set by the functor `fun.pointed_sets.projection`. The field `P.obj` occurs in the types of slots and in proofs, and in no computational part of a body: a provider of pointed sets supplies the functor, and it has no obligation to store a carrier as a field.

A head stands for its row only when the row is the unique owner of that declaration. `CasCatalogue.Foundation.Cardinality.setsCardinality` is the declaration of both `fun.sets.cardinality` and `meth.cardinality`; a body that uses it therefore takes it as the slot `.method ⟨"meth.cardinality"⟩`.

| Derivation | Target | Slots, in order | Heads | Written by |
| --- | --- | --- | --- | --- |
| `derive.sets.coproduct_map` | `mor.sets.coproduct_map` | `mor.sets.coproduct_left`, `mor.sets.coproduct_right`, `mor.sets.copair`, `mor.sets.compose` | `obj.sets.coproduct` | T002 |
| `derive.sets.free_pointing` | `fun.sets.free_pointing` | none | `obj.pointed_sets.make`, `mor.pointed_sets.make`, `obj.sets.coproduct`, `mor.sets.coproduct_right`, `mor.sets.coproduct_map`, `mor.sets.id`, `obj.sets.fin` | T004 |
| `derive.sets.free_pointing_carrier` | `fun.sets.free_pointing_carrier` | `fun.sets.free_pointing`, `fun.pointed_sets.projection` | none | T005 |
| `derive.sets.product_map` | `mor.sets.product_map` | `mor.sets.product_left`, `mor.sets.product_right`, `mor.sets.pair`, `mor.sets.compose` | `obj.sets.product` | T006 |
| `derive.pointed_sets.product` | `obj.pointed_sets.product` | `mor.sets.pair`, `mor.sets.selected_point` | `obj.pointed_sets.make`, `obj.sets.product`, `fun.pointed_sets.projection` | T006 |
| `derive.pointed_sets.product_map` | `mor.pointed_sets.product_map` | none | `mor.pointed_sets.make`, `obj.pointed_sets.product`, `mor.sets.product_map`, `fun.pointed_sets.projection` | T006 |
| `derive.coslice_two.select_point_0` | `fun.coslice_two.select_point_0` | none | `obj.pointed_sets.make`, `mor.pointed_sets.make`, `mor.sets.coslice_two_structure`, `fun.coslice_two.forget`, `mor.sets.coproduct_left`, `mor.sets.compose`, `obj.sets.fin` | T007 |
| `derive.coslice_two.select_point_1` | `fun.coslice_two.select_point_1` | none | the same with `mor.sets.coproduct_right` | T007 |
| `derive.coslice_two.component_0` | `mor.sets.coslice_two_component_0` | `mor.sets.id` | `fun.coslice_two.forget` | T007 |
| `derive.coslice_two.component_1` | `mor.sets.coslice_two_component_1` | `mor.sets.id` | `fun.coslice_two.forget` | T007 |
| `derive.coslice_two.component_01` | `mor.sets.coslice_two_component_01` | `mor.sets.id` | `fun.coslice_two.forget` | T007 |
| `derive.core_finite_sets.cardinality` | `fun.core_finite_sets.cardinality` | `.method ⟨"meth.cardinality"⟩` | `Core` applied to the inclusion of `cat.finite_sets` in `cat.sets` | T008 |

Every body is a definition of its own, whose name is the name of the target with `Plan` appended. This holds also for a body without slots. It is written out with the heads of the table and does not name its target. `correctness` is then a theorem between two different names, proved by `rfl`; a theorem `freePointing = freePointing` is refused by the linter `synTaut`, which the library audit runs. For example:

```lean
def freePointingPlan : Sets.{0} ⥤ pointedSetsCategory.{0} where
  obj X := pointed (sumObj X (fin 1)) (sumInr X (fin 1))
  map f := pointedMap _ _ (sumMap f (identity (fin 1))) (by
    rw [selectedPoint_pointed, selectedPoint_pointed]; exact sumInr_copair _ _)
  map_id X := Functor.Elements.Hom.ext (sumMap_id X (fin 1))
  map_comp f g := Functor.Elements.Hom.ext (sumMap_comp f g (𝟙 _) (𝟙 _))
theorem freePointingPlan_correct : freePointingPlan = freePointing := rfl
def selectPoint0Plan : cosliceTwo ⥤ pointedSetsCategory.{0} where
  obj c := pointed (cosliceForget.obj c) (compose (sumInl (fin 1) (fin 1)) (cosliceStructure c))
  map u := pointedMap _ _ (cosliceForget.map u) (by
    rw [selectedPoint_pointed, selectedPoint_pointed]
    exact congrArg (twoPoint 0 ≫ ·) (Under.w u))
noncomputable def pointedProductMapPlan {P P' Q Q' : pointedSetsCategory.{0}}
    (f : P ⟶ P') (g : Q ⟶ Q') : pointedProduct P Q ⟶ pointedProduct P' Q' :=
  pointedMap _ _
    (prodMap (pointedSetsProjectionDeclaration.map f) (pointedSetsProjectionDeclaration.map g))
    (by ext i; exact Prod.ext f.map_val g.map_val)
noncomputable def cosliceComponent0Plan (i : ∀ X : Sets.{0}, X ⟶ X) (c : cosliceTwo) :
    cosliceForget.obj c ⟶ (selectPoint0 ⋙ pointedSetsProjectionDeclaration).obj c :=
  i (cosliceForget.obj c)
```

A definition that mentions a noncomputable functor is `noncomputable`.

The other bodies with slots are:

```lean
def sumMapPlan (inl : ∀ X Y : Sets.{u}, X ⟶ sumObj X Y) (inr : ∀ X Y : Sets.{u}, Y ⟶ sumObj X Y)
    (cop : ∀ {X Y Z : Sets.{u}}, (X ⟶ Z) → (Y ⟶ Z) → (sumObj X Y ⟶ Z))
    (comp : ∀ {X Y Z : Sets.{u}}, (X ⟶ Y) → (Y ⟶ Z) → (X ⟶ Z))
    {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y') : sumObj X Y ⟶ sumObj X' Y' :=
  cop (comp f (inl X' Y')) (comp g (inr X' Y'))
def prodMapPlan (fst : ∀ X Y : Sets.{u}, prodObj X Y ⟶ X) (snd : ∀ X Y : Sets.{u}, prodObj X Y ⟶ Y)
    (pr : ∀ {X Y Z : Sets.{u}}, (Z ⟶ X) → (Z ⟶ Y) → (Z ⟶ prodObj X Y))
    (comp : ∀ {X Y Z : Sets.{u}}, (X ⟶ Y) → (Y ⟶ Z) → (X ⟶ Z))
    {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y') : prodObj X Y ⟶ prodObj X' Y' :=
  pr (comp (fst X Y) f) (comp (snd X Y) g)
noncomputable def freePointingCarrierPlan (F : Sets.{0} ⥤ pointedSetsCategory.{0})
    (U : pointedSetsCategory.{0} ⥤ Sets.{0}) : Sets.{0} ⥤ Sets.{0} := F ⋙ U
noncomputable def pointedProductPlan
    (pr : ∀ {X Y Z : Sets.{0}}, (Z ⟶ X) → (Z ⟶ Y) → (Z ⟶ prodObj X Y))
    (point : ∀ P : pointedSetsCategory.{0}, fin 1 ⟶ P.obj) (P Q : pointedSetsCategory.{0}) :
    pointedSetsCategory.{0} :=
  pointed (prodObj (pointedSetsProjectionDeclaration.obj P) (pointedSetsProjectionDeclaration.obj Q))
    (pr (point P) (point Q))
def finiteCardinalityPlan (card : coreSetsCategory.{u} ⥤ cardinalsCategory.{u}) :
    coreFiniteSetsCategory.{u} ⥤ cardinalsCategory.{u} :=
  Constructors.coreMap FintypeCat.incl ⋙ card
```

The type of a slot is the type of its declaration with all its arguments. The validator infers the universe of each prerequisite from the slot, so a body stated in universe 0 takes the polymorphic family `mor.sets.pair` at universe 0. Every slot must occur in the computational part of the body; a slot that occurs only in a proof, or only in the type of a bound variable, is refused. The value of an object slot at the category of sets is itself a type; its occurrence as the value of the body counts.
