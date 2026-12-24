/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Foundation.Cardinality
public import LeanCategories.Catalogue.Semantics.Foundation.FiniteObjects
public import LeanCategories.Catalogue.Semantics.Foundation.CoreIsomorphisms
public import LeanCategories.Catalogue.Semantics.Limits.Registration
public import LeanCategories.Catalogue.Semantics.Limits.Lifts
public import LeanCategories.Catalogue.Semantics.Algebra.Automorphisms
public import Mathlib.CategoryTheory.Category.Pointed
public import Mathlib.CategoryTheory.FintypeCat
public meta import LeanCategories.Catalogue.Registry.Semantic
public meta import LeanCategories.Catalogue.Registry.Computation
public meta import LeanCategories.Catalogue.Semantics.ConstructorCatalogue
public meta import LeanCategories.Catalogue.Semantics.Algebra.Automorphisms

@[expose] public section

/-!
# Public inputs of functorial transport (feature 010)

The declarations of `specs/010-public-api-functorial-transport/interface.md` with their
registry rows. Each declaration is a restriction or a named value of an existing owner:

* sets and their maps are `LeanCategories.Foundation.Mathlib.Sets`; finite sets are Mathlib's
  `FintypeCat`;
* isomorphisms of sets are the arrows of `Core(Sets)`, and cardinality is the present functor
  `fun.sets.cardinality`, restricted to `Core(FiniteSets)` along the inclusion;
* arrows and squares of a category are Mathlib's `Arrow`;
* the chosen sum `S(X,Y)` is the apex of the present chosen cocone `colim.sets.coproduct`,
  and its action on maps is derived from its injections and copairing;
* pointed sets are the objects of `cat.pointed_sets`, the category of elements of the identity
  functor of sets, with the published equivalence to Mathlib's `Pointed`.

A point of a set `X` is a map `fin 1 ⟶ X`; an element of `X` is a term of `X`. The two are
related by `pointEquiv` and are not identified. `g ∘ f` of the text is `f ≫ g`.
-/

namespace CasCatalogue

namespace CategoryId
/-- `Core(FiniteSets)`. -/
def coreFiniteSets : CategoryId := ⟨"cat.core_finite_sets"⟩
/-- The coslice of sets under the chosen two-element set `K = S(1,1)`. -/
def cosliceTwo : CategoryId := ⟨"cat.coslice_two"⟩
end CategoryId

namespace FunctorId
/-- The cardinality of finite sets on `Core(FiniteSets)`. -/
def coreFiniteSetsCardinality : FunctorId := ⟨"fun.core_finite_sets.cardinality"⟩
/-- Free pointing `X ↦ (S(X,1), i_R)`. -/
def setsFreePointing : FunctorId := ⟨"fun.sets.free_pointing"⟩
/-- The carrier of free pointing, `X ↦ S(X,1)`. -/
def setsFreePointingCarrier : FunctorId := ⟨"fun.sets.free_pointing_carrier"⟩
/-- The forgetful functor of the coslice under `K = S(1,1)`. -/
def cosliceTwoForget : FunctorId := ⟨"fun.coslice_two.forget"⟩
/-- The pointed set `(X, q ∘ k₀)` of `q : K ⟶ X`. -/
def cosliceTwoSelectPoint0 : FunctorId := ⟨"fun.coslice_two.select_point_0"⟩
/-- The pointed set `(X, q ∘ k₁)` of `q : K ⟶ X`. -/
def cosliceTwoSelectPoint1 : FunctorId := ⟨"fun.coslice_two.select_point_1"⟩
end FunctorId

end CasCatalogue

namespace CasCatalogue.Foundation.PublicTransport

open CategoryTheory CategoryTheory.Limits
export LeanCategories.Foundation.Mathlib (Sets)
open CasCatalogue.Foundation.Objects (fin)
open CasCatalogue.Limits.Registration (setsCoproduct setsProduct)
open CasCatalogue.Algebra.Automorphisms.Registration
  (pointedSetsCategory pointedSetsProjectionDeclaration)
open CasCatalogue.Catalogue.ConstructorRegistration (coreSetsCategory cosliceSetsCategory)
open CasCatalogue.Foundation.Cardinality (cardinalsCategory setsCardinality)

universe u v

/-! ## 1. Sets and maps (T001) -/

/-- The identity map of a set. -/
def identity (X : Sets.{u}) : X ⟶ X := 𝟙 X

/-- The composite `g ∘ f`, first `f`, then `g`. -/
def compose {X Y Z : Sets.{u}} (f : X ⟶ Y) (g : Y ⟶ Z) : X ⟶ Z := f ≫ g

/-- The value `f(x)` of a map at a point `x : 1 ⟶ X`. -/
def applyPoint {X Y : Sets.{0}} (f : X ⟶ Y) (x : fin 1 ⟶ X) : fin 1 ⟶ Y := x ≫ f

theorem map_ext_iff {X Y : Sets.{u}} (f g : X ⟶ Y) : f = g ↔ ∀ x : X, f x = g x :=
  ⟨fun h _ => h ▸ rfl, fun h => by ext x; exact h x⟩

/-- Maps out of a finite set into a set with decidable equality have decidable equality. -/
instance mapDecidableEq {X Y : Sets.{u}} [Fintype X] [DecidableEq Y] : DecidableEq (X ⟶ Y) :=
  fun f g => decidable_of_iff (∀ x : X, f x = g x) (map_ext_iff f g).symm

/-- The decision `f = g`, as a point of the booleans. -/
def mapEqual {X Y : Sets.{0}} [Fintype X] [DecidableEq Y] (f g : X ⟶ Y) :
    fin 1 ⟶ (Bool : Sets.{0}) := TypeCat.ofHom fun _ => decide (f = g)

theorem mapEqual_eq_true_iff {X Y : Sets.{0}} [Fintype X] [DecidableEq Y] (f g : X ⟶ Y) :
    mapEqual f g (0 : Fin 1) = true ↔ f = g := by
  simp [mapEqual]

theorem singleton_unique (x : Fin 1) : x = 0 := Subsingleton.elim _ _

theorem no_element_of_empty : IsEmpty (Fin 0) := inferInstance

/-! ## 2. Isomorphisms and cardinality (T001) -/

/-- The forward map of an isomorphism of sets. -/
def coreForward {X Y : coreSetsCategory.{u}} (e : X ⟶ Y) : X.of ⟶ Y.of := e.iso.hom

/-- The backward map of an isomorphism of sets. -/
def coreBackward {X Y : coreSetsCategory.{u}} (e : X ⟶ Y) : Y.of ⟶ X.of := e.iso.inv

theorem coreForward_backward {X Y : coreSetsCategory.{u}} (e : X ⟶ Y) :
    coreForward e ≫ coreBackward e = 𝟙 X.of := e.iso.hom_inv_id

theorem coreBackward_forward {X Y : coreSetsCategory.{u}} (e : X ⟶ Y) :
    coreBackward e ≫ coreForward e = 𝟙 Y.of := e.iso.inv_hom_id

/-- The isomorphism of sets with forward map `f` and backward map `g`. Both inverse equations are
inputs: a pair of maps without them is no input of this constructor. -/
def coreMk (A B : Sets.{u}) (f : A ⟶ B) (g : B ⟶ A) (left : f ≫ g = 𝟙 A)
    (right : g ≫ f = 𝟙 B) : Core.mk A ⟶ Core.mk B :=
  CoreHom.mk ⟨f, g, left, right⟩

/-- Isomorphic sets have the same cardinal. -/
theorem cardinal_eq_of_coreHom {A B : Sets.{u}} (e : Core.mk A ⟶ Core.mk B) :
    Cardinal.mk A = Cardinal.mk B :=
  Cardinal.mk_congr e.iso.toEquiv

/-- `Core(FiniteSets)`. -/
def coreFiniteSetsCategory := Constructors.core LeanCategories.Foundation.Mathlib.FiniteSets.{u}

/-- `Core(FiniteSets)` is `Core` applied to the expression of `cat.finite_sets`. -/
def CoreFiniteSets : CategoryExpr :=
  .construct ConstructorId.core #[.category (.classifierTotal ClassifierId.setsFinite)]

/-- Its realization. -/
noncomputable def coreFiniteSetsRealization :
    CategoryRealization CoreFiniteSets coreFiniteSetsCategory.{u} := {}

/-- Cardinality on `Core(FiniteSets)`: the restriction of `fun.sets.cardinality` along the
inclusion of finite sets. -/
def finiteCardinality : coreFiniteSetsCategory.{u} ⥤ cardinalsCategory.{u} :=
  Constructors.coreMap FintypeCat.incl ⋙ setsCardinality

/-- The atomic expression of `fun.core_finite_sets.cardinality`. -/
def FiniteCardinalityExpr : FunctorExpr CoreFiniteSets Foundation.Cardinality.Cardinals :=
  .atomic FunctorId.coreFiniteSetsCardinality

/-- Its realization. -/
noncomputable def finiteCardinalityRealization :
    FunctorRealization FiniteCardinalityExpr coreFiniteSetsCategory.{u} cardinalsCategory.{u}
      finiteCardinality :=
  { sourceRealization := coreFiniteSetsRealization
    targetRealization := Foundation.Cardinality.cardinalsRealization }

theorem mk_fin (n : ℕ) : Cardinal.mk (Fin n) = n := Cardinal.mk_fin n

/-- The finite cardinals are the natural numbers. -/
noncomputable def finiteCardinalEquiv : {κ : Cardinal.{u} // κ < Cardinal.aleph0} ≃ ℕ :=
  (Equiv.ofBijective (fun n : ℕ => ⟨(n : Cardinal.{u}), Cardinal.natCast_lt_aleph0⟩)
    ⟨fun _ _ h => Nat.cast_injective (congrArg Subtype.val h),
     fun κ => by
      obtain ⟨n, hn⟩ := Cardinal.lt_aleph0.mp κ.property
      exact ⟨n, Subtype.ext hn.symm⟩⟩).symm

theorem finiteCardinalEquiv_symm (n : ℕ) :
    (finiteCardinalEquiv.symm n : Cardinal.{u}) = n := rfl

/-! ## 3. Arrows of a category (T001) -/

/-- The arrow given by a map. -/
def arrowMk {C : Type u} [Category.{v} C] {X Y : C} (f : X ⟶ Y) : Arrow C := Arrow.mk f

/-- The square given by its two components. -/
def arrowMap {C : Type u} [Category.{v} C] (a b : Arrow C) (l : a.left ⟶ b.left)
    (r : a.right ⟶ b.right) (square : l ≫ b.hom = a.hom ≫ r) : a ⟶ b :=
  Arrow.homMk l r square

/-- The source of an arrow. -/
def arrowSource {C : Type u} [Category.{v} C] (a : Arrow C) : C := a.left

/-- The target of an arrow. -/
def arrowTarget {C : Type u} [Category.{v} C] (a : Arrow C) : C := a.right

/-- The defining map of an arrow. -/
def arrowDefiningMap {C : Type u} [Category.{v} C] (a : Arrow C) : a.left ⟶ a.right := a.hom

/-- The left component of a square. -/
def arrowLeft {C : Type u} [Category.{v} C] {a b : Arrow C} (s : a ⟶ b) : a.left ⟶ b.left :=
  s.left

/-- The right component of a square. -/
def arrowRight {C : Type u} [Category.{v} C] {a b : Arrow C} (s : a ⟶ b) :
    a.right ⟶ b.right := s.right

/-- `arrowMk` at `Sets`. -/
abbrev setsArrowMk {X Y : Sets.{u}} (f : X ⟶ Y) : Arrow Sets.{u} := arrowMk f

/-- `arrowMap` at `Sets`. -/
abbrev setsArrowMap (a b : Arrow Sets.{u}) (l : a.left ⟶ b.left) (r : a.right ⟶ b.right)
    (square : l ≫ b.hom = a.hom ≫ r) : a ⟶ b := arrowMap a b l r square

/-- `arrowSource` at `Sets`. -/
abbrev setsArrowSource (a : Arrow Sets.{u}) : Sets.{u} := arrowSource a

/-- `arrowTarget` at `Sets`. -/
abbrev setsArrowTarget (a : Arrow Sets.{u}) : Sets.{u} := arrowTarget a

/-- `arrowDefiningMap` at `Sets`. -/
abbrev setsArrowDefiningMap (a : Arrow Sets.{u}) : a.left ⟶ a.right := arrowDefiningMap a

/-- `arrowLeft` at `Sets`. -/
abbrev setsArrowLeft {a b : Arrow Sets.{u}} (s : a ⟶ b) : a.left ⟶ b.left := arrowLeft s

/-- `arrowRight` at `Sets`. -/
abbrev setsArrowRight {a b : Arrow Sets.{u}} (s : a ⟶ b) : a.right ⟶ b.right := arrowRight s

/-! ## 4. The chosen sum (T002) -/

section Sum

variable {X X' X'' Y Y' Y'' Z : Sets.{u}}

/-- `S(X,Y)`, the apex of the chosen cocone `setsCoproduct X Y`. -/
def sumObj (X Y : Sets.{u}) : Sets.{u} := (setsCoproduct X Y).cocone.pt

/-- The leg at `left`, `x ↦ Sum.inl x`. -/
def sumInl (X Y : Sets.{u}) : X ⟶ sumObj X Y := (setsCoproduct X Y).cocone.ι.app ⟨.left⟩

/-- The leg at `right`, `y ↦ Sum.inr y`. -/
def sumInr (X Y : Sets.{u}) : Y ⟶ sumObj X Y := (setsCoproduct X Y).cocone.ι.app ⟨.right⟩

/-- The copairing `[f,g]`, the mediating map of the chosen cocone. -/
def copair {X Y Z : Sets.{u}} (f : X ⟶ Z) (g : Y ⟶ Z) : sumObj X Y ⟶ Z :=
  (setsCoproduct X Y).isColimit.desc (BinaryCofan.mk f g)

theorem sumInl_copair (f : X ⟶ Z) (g : Y ⟶ Z) : sumInl X Y ≫ copair f g = f := rfl

theorem sumInr_copair (f : X ⟶ Z) (g : Y ⟶ Z) : sumInr X Y ≫ copair f g = g := rfl

theorem copair_unique (f : X ⟶ Z) (g : Y ⟶ Z) (h : sumObj X Y ⟶ Z)
    (hl : sumInl X Y ≫ h = f) (hr : sumInr X Y ≫ h = g) : h = copair f g := by
  subst hl hr
  ext (x | y) <;> rfl

/-- `S(f,g) = [i_L ∘ f, i_R ∘ g]`. -/
def sumMap {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y') : sumObj X Y ⟶ sumObj X' Y' :=
  copair (f ≫ sumInl X' Y') (g ≫ sumInr X' Y')

theorem sumMap_id (X Y : Sets.{u}) : sumMap (𝟙 X) (𝟙 Y) = 𝟙 (sumObj X Y) := by
  symm; apply copair_unique <;> rfl

theorem sumMap_comp (f : X ⟶ X') (f' : X' ⟶ X'') (g : Y ⟶ Y') (g' : Y' ⟶ Y'') :
    sumMap (f ≫ f') (g ≫ g') = sumMap f g ≫ sumMap f' g' := by
  symm; apply copair_unique <;> rfl

theorem sumObj_finite (X Y : Sets.{u}) [Finite X] [Finite Y] : Finite (sumObj X Y) :=
  inferInstanceAs (Finite (X ⊕ Y))

/-- The published body of `mor.sets.coproduct_map`, over the injections, the copairing and
composition. -/
def sumMapPlan (inl : ∀ X Y : Sets.{u}, X ⟶ sumObj X Y)
    (inr : ∀ X Y : Sets.{u}, Y ⟶ sumObj X Y)
    (cop : ∀ {X Y Z : Sets.{u}}, (X ⟶ Z) → (Y ⟶ Z) → (sumObj X Y ⟶ Z))
    (comp : ∀ {X Y Z : Sets.{u}}, (X ⟶ Y) → (Y ⟶ Z) → (X ⟶ Z))
    {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y') : sumObj X Y ⟶ sumObj X' Y' :=
  cop (comp f (inl X' Y')) (comp g (inr X' Y'))

theorem sumMapPlan_correct :
    @sumMapPlan.{u} sumInl sumInr copair compose = @sumMap.{u} := rfl

end Sum

/-! ## 5. Points and pointed sets (T003) -/

/-- The constant point at an element. -/
def constantPoint {X : Sets.{0}} (a : X) : fin 1 ⟶ X := TypeCat.ofHom fun _ => a

/-- Points `fin 1 ⟶ X` and elements of `X`: `x ↦ x 0`, with inverse `constantPoint`. -/
def pointEquiv (X : Sets.{0}) : (fin 1 ⟶ X) ≃ X where
  toFun x := x (0 : Fin 1)
  invFun := constantPoint
  left_inv x := by ext i; exact congrArg x (Subsingleton.elim _ i)
  right_inv _ := rfl

theorem pointEquiv_naturality {X Y : Sets.{0}} (f : X ⟶ Y) (x : fin 1 ⟶ X) :
    pointEquiv Y (x ≫ f) = f (pointEquiv X x) := rfl

/-- The pointed set with carrier `X` and element `x 0`. -/
def pointed (X : Sets.{0}) (x : fin 1 ⟶ X) : pointedSetsCategory.{0} :=
  Functor.elementsMk (𝟭 (Type 0)) X (x (0 : Fin 1))

/-- The selected point of a pointed set: the constant map at its element. -/
def selectedPoint (P : pointedSetsCategory.{0}) : fin 1 ⟶ P.obj := constantPoint P.val

theorem selectedPoint_pointed (X : Sets.{0}) (x : fin 1 ⟶ X) :
    selectedPoint (pointed X x) = x :=
  (pointEquiv X).left_inv x

/-- The pointed map given by a map that preserves the selected points. -/
def pointedMap (P Q : pointedSetsCategory.{0}) (f : P.obj ⟶ Q.obj)
    (preserves : selectedPoint P ≫ f = selectedPoint Q) : P ⟶ Q :=
  ⟨f, ConcreteCategory.congr_hom preserves (0 : Fin 1)⟩

/-- Pointed maps are the maps that preserve the selected points. -/
def pointedHomEquiv (P Q : pointedSetsCategory.{0}) :
    (P ⟶ Q) ≃ {f : P.obj ⟶ Q.obj // selectedPoint P ≫ f = selectedPoint Q} where
  toFun φ := ⟨φ.hom, by ext; exact φ.map_val⟩
  invFun f := pointedMap P Q f.val f.property
  left_inv _ := rfl
  right_inv _ := rfl

theorem pointedMap_id (P : pointedSetsCategory.{0}) :
    pointedMap P P (𝟙 P.obj) (Category.comp_id _) = 𝟙 P := rfl

theorem pointedMap_comp {P Q R : pointedSetsCategory.{0}} (f : P ⟶ Q) (g : Q ⟶ R) :
    (f ≫ g).hom = f.hom ≫ g.hom := rfl

/-- The comparison of `cat.pointed_sets` with Mathlib's `Pointed`. -/
noncomputable def pointedEquivalence : pointedSetsCategory.{0} ≌ Pointed.{0} where
  functor :=
    { obj P := ⟨P.obj, P.val⟩
      map f := ⟨f.hom, f.map_val⟩ }
  inverse :=
    { obj P := Functor.elementsMk (𝟭 (Type 0)) P.X P.point
      map f := ⟨TypeCat.ofHom f.toFun, f.map_point⟩ }
  unitIso := NatIso.ofComponents (fun _ => Iso.refl _) (fun _ => rfl)
  counitIso := NatIso.ofComponents (fun _ => Iso.refl _) (fun _ => rfl)

/-- The comparison is compatible with the two forgetful functors. -/
noncomputable def pointedEquivalenceForget :
    pointedEquivalence.functor ⋙ forget Pointed ≅ pointedSetsProjectionDeclaration.{0} :=
  NatIso.ofComponents (fun _ => Iso.refl _) (fun _ => rfl)

/-- Finite pointed sets: the pointed sets with a finite carrier. -/
abbrev FinitePointed := ObjectProperty.FullSubcategory
  (fun P : pointedSetsCategory.{0} => Finite P.obj)

/-- The comparison restricted to finite carriers. -/
noncomputable def finitePointedEquivalence :
    FinitePointed ≌ ObjectProperty.FullSubcategory (fun P : Pointed.{0} => Finite P) :=
  have : ObjectProperty.IsClosedUnderIsomorphisms (fun P : Pointed.{0} => Finite P) :=
    ⟨fun e h => by
      have := h; exact Finite.of_equiv _ ((forget Pointed).mapIso e).toEquiv⟩
  pointedEquivalence.congrFullSubcategory rfl

/-! ## 6. Free pointing (T004) -/

/-- Free pointing: `F(X) = (S(X,1), i_R)` and `F(f) = S(f, 1_1)`. The action on a map takes the
two sets from the source and target of the map. -/
def freePointing : Sets.{0} ⥤ pointedSetsCategory.{0} where
  obj X := pointed (sumObj X (fin 1)) (sumInr X (fin 1))
  map f := pointedMap _ _ (sumMap f (𝟙 (fin 1))) (by
    rw [selectedPoint_pointed, selectedPoint_pointed]; exact sumInr_copair _ _)
  map_id X := Functor.Elements.Hom.ext (sumMap_id X (fin 1))
  map_comp f g := Functor.Elements.Hom.ext (sumMap_comp f g (𝟙 _) (𝟙 _))

/-- `S(X,1) ≅ Option X`: `i_L(x) ↦ some x` and the selected point `↦ none`. -/
def optionIso (X : Sets.{0}) : sumObj X (fin 1) ≅ (Option X : Sets.{0}) :=
  Equiv.toIso
    { toFun := Sum.elim some fun _ => none
      invFun := fun o => o.elim (.inr 0) .inl
      left_inv := by rintro (x | i); exacts [rfl, congrArg Sum.inr (Subsingleton.elim _ _)]
      right_inv := by rintro (_ | x) <;> rfl }

/-- Free pointing followed by the comparison with `Pointed` is Mathlib's `typeToPointed`, up to
the isomorphisms `optionIso`. -/
noncomputable def freePointingIsoOption :
    freePointing ⋙ pointedEquivalence.functor ≅ typeToPointed.{0} :=
  NatIso.ofComponents
    (fun X =>
      { hom := ⟨(optionIso X).hom, rfl⟩
        inv := ⟨(optionIso X).inv, rfl⟩
        hom_inv_id := Pointed.Hom.ext
          (funext fun x => ConcreteCategory.congr_hom (optionIso X).hom_inv_id x)
        inv_hom_id := Pointed.Hom.ext
          (funext fun x => ConcreteCategory.congr_hom (optionIso X).inv_hom_id x) })
    (fun f => Pointed.Hom.ext (funext fun x => by rcases x with x | i <;> rfl))

/-- Free pointing of finite sets. -/
noncomputable def finiteFreePointing : FintypeCat.{0} ⥤ FinitePointed :=
  ObjectProperty.lift _ (FintypeCat.incl ⋙ freePointing)
    (fun X => inferInstanceAs (Finite (X.obj ⊕ Fin 1)))

/-- The finite version agrees with free pointing on the inclusion, by identity components. -/
noncomputable def finiteFreePointingIso :
    finiteFreePointing ⋙ ObjectProperty.ι _ ≅ FintypeCat.incl.{0} ⋙ freePointing := Iso.refl _

/-- The body of `fun.sets.free_pointing`, written with the public heads. -/
def freePointingPlan : Sets.{0} ⥤ pointedSetsCategory.{0} where
  obj X := pointed (sumObj X (fin 1)) (sumInr X (fin 1))
  map f := pointedMap _ _ (sumMap f (identity (fin 1))) (by
    rw [selectedPoint_pointed, selectedPoint_pointed]; exact sumInr_copair _ _)
  map_id X := Functor.Elements.Hom.ext (sumMap_id X (fin 1))
  map_comp f g := Functor.Elements.Hom.ext (sumMap_comp f g (𝟙 _) (𝟙 _))

theorem freePointingPlan_correct : freePointingPlan = freePointing := rfl

/-- The atomic expression of `fun.sets.free_pointing`. -/
def FreePointingExpr :
    FunctorExpr Foundation.Sets CasCatalogue.Algebra.Automorphisms.Registration.PointedSets :=
  .atomic FunctorId.setsFreePointing

/-- Its realization. -/
noncomputable def freePointingRealization :
    FunctorRealization FreePointingExpr Sets.{0} pointedSetsCategory.{0} freePointing :=
  { sourceRealization := CasCatalogue.Foundation.CatalogueRegistration.setsRealization
    targetRealization := CasCatalogue.Algebra.Automorphisms.Registration.pointedSetsRealization }

/-! ## 6. Forgetting the point of a free pointing (T005) -/

/-- The composite `U ∘ F`: free pointing followed by the carrier functor. -/
noncomputable def freePointingCarrier : Sets.{0} ⥤ Sets.{0} :=
  freePointing ⋙ pointedSetsProjectionDeclaration

theorem freePointingCarrier_obj (X : Sets.{0}) : freePointingCarrier.obj X = sumObj X (fin 1) :=
  rfl

theorem freePointingCarrier_map {X Y : Sets.{0}} (f : X ⟶ Y) :
    freePointingCarrier.map f = sumMap f (𝟙 (fin 1)) := rfl

/-- The body of `fun.sets.free_pointing_carrier`: the composite of its two slots. -/
noncomputable def freePointingCarrierPlan (F : Sets.{0} ⥤ pointedSetsCategory.{0})
    (U : pointedSetsCategory.{0} ⥤ Sets.{0}) : Sets.{0} ⥤ Sets.{0} := F ⋙ U

theorem freePointingCarrierPlan_correct :
    freePointingCarrierPlan freePointing pointedSetsProjectionDeclaration = freePointingCarrier :=
  rfl

/-- The atomic expression of `fun.sets.free_pointing_carrier`. -/
def FreePointingCarrierExpr : FunctorExpr Foundation.Sets Foundation.Sets :=
  .atomic FunctorId.setsFreePointingCarrier

/-- Its realization. -/
noncomputable def freePointingCarrierRealization :
    FunctorRealization FreePointingCarrierExpr Sets.{0} Sets.{0} freePointingCarrier :=
  { sourceRealization := CasCatalogue.Foundation.CatalogueRegistration.setsRealization
    targetRealization := CasCatalogue.Foundation.CatalogueRegistration.setsRealization }

/-! ## 7. The chosen product and the product of pointed sets (T006) -/

section Product

variable {X X' X'' Y Y' Y'' Z : Sets.{u}}

/-- The chosen product `P(X,Y)`: the apex of the present chosen cone `lim.sets.product`. -/
def prodObj (X Y : Sets.{u}) : Sets.{u} := (setsProduct X Y).cone.pt

/-- The first projection `p₁ : P(X,Y) ⟶ X`. -/
def prodFst (X Y : Sets.{u}) : prodObj X Y ⟶ X := (setsProduct X Y).cone.π.app ⟨.left⟩

/-- The second projection `p₂ : P(X,Y) ⟶ Y`. -/
def prodSnd (X Y : Sets.{u}) : prodObj X Y ⟶ Y := (setsProduct X Y).cone.π.app ⟨.right⟩

/-- The pairing `⟨f, g⟩ : Z ⟶ P(X,Y)`. -/
def pair {X Y Z : Sets.{u}} (f : Z ⟶ X) (g : Z ⟶ Y) : Z ⟶ prodObj X Y :=
  (setsProduct X Y).isLimit.lift (BinaryFan.mk f g)

theorem pair_fst (f : Z ⟶ X) (g : Z ⟶ Y) : pair f g ≫ prodFst X Y = f := rfl

theorem pair_snd (f : Z ⟶ X) (g : Z ⟶ Y) : pair f g ≫ prodSnd X Y = g := rfl

theorem pair_unique (f : Z ⟶ X) (g : Z ⟶ Y) (h : Z ⟶ prodObj X Y)
    (h₁ : h ≫ prodFst X Y = f) (h₂ : h ≫ prodSnd X Y = g) : h = pair f g := by
  subst h₁ h₂; rfl

/-- The action of the product on maps, `P(f,g) = ⟨f ∘ p₁, g ∘ p₂⟩`. -/
def prodMap (f : X ⟶ X') (g : Y ⟶ Y') : prodObj X Y ⟶ prodObj X' Y' :=
  pair (prodFst X Y ≫ f) (prodSnd X Y ≫ g)

theorem prodMap_id (X Y : Sets.{u}) : prodMap (𝟙 X) (𝟙 Y) = 𝟙 (prodObj X Y) := rfl

theorem prodMap_comp (f : X ⟶ X') (f' : X' ⟶ X'') (g : Y ⟶ Y') (g' : Y' ⟶ Y'') :
    prodMap (f ≫ f') (g ≫ g') = prodMap f g ≫ prodMap f' g' := rfl

theorem prodObj_finite (X Y : Sets.{u}) [Finite X] [Finite Y] : Finite (prodObj X Y) :=
  inferInstanceAs (Finite (X × Y))

/-- The body of `mor.sets.product_map`. -/
def prodMapPlan (fst : ∀ X Y : Sets.{u}, prodObj X Y ⟶ X)
    (snd : ∀ X Y : Sets.{u}, prodObj X Y ⟶ Y)
    (pr : ∀ {X Y Z : Sets.{u}}, (Z ⟶ X) → (Z ⟶ Y) → (Z ⟶ prodObj X Y))
    (comp : ∀ {X Y Z : Sets.{u}}, (X ⟶ Y) → (Y ⟶ Z) → (X ⟶ Z))
    {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y') : prodObj X Y ⟶ prodObj X' Y' :=
  pr (comp (fst X Y) f) (comp (snd X Y) g)

theorem prodMapPlan_correct :
    @prodMapPlan.{u} prodFst prodSnd pair compose = @prodMap.{u} := rfl

end Product

/-- The product of pointed sets, `(X,x) × (Y,y) = (P(X,Y), ⟨x,y⟩)`. -/
def pointedProduct (P Q : pointedSetsCategory.{0}) : pointedSetsCategory.{0} :=
  pointed (prodObj P.obj Q.obj) (pair (selectedPoint P) (selectedPoint Q))

/-- The first pointed projection. -/
def pointedFst (P Q : pointedSetsCategory.{0}) : pointedProduct P Q ⟶ P :=
  pointedMap _ _ (prodFst P.obj Q.obj) rfl

/-- The second pointed projection. -/
def pointedSnd (P Q : pointedSetsCategory.{0}) : pointedProduct P Q ⟶ Q :=
  pointedMap _ _ (prodSnd P.obj Q.obj) rfl

/-- The pointed pairing. -/
def pointedPair {R P Q : pointedSetsCategory.{0}} (f : R ⟶ P) (g : R ⟶ Q) :
    R ⟶ pointedProduct P Q :=
  pointedMap _ _ (pair f.hom g.hom) (by ext i; exact Prod.ext f.map_val g.map_val)

/-- The action of the pointed product on pointed maps. -/
def pointedProductMap {P P' Q Q' : pointedSetsCategory.{0}} (f : P ⟶ P') (g : Q ⟶ Q') :
    pointedProduct P Q ⟶ pointedProduct P' Q' :=
  pointedMap _ _ (prodMap f.hom g.hom) (by ext i; exact Prod.ext f.map_val g.map_val)

/-- The pointed product is a product in `cat.pointed_sets`. -/
noncomputable def pointedProductLimit (P Q : pointedSetsCategory.{0}) :
    LimitCone (Limits.pair P Q) where
  cone := BinaryFan.mk (pointedFst P Q) (pointedSnd P Q)
  isLimit := BinaryFan.isLimitMk (fun s => pointedPair s.fst s.snd) (fun _ => rfl) (fun _ => rfl)
    (fun _ m h₁ h₂ => Functor.Elements.Hom.ext
      (pair_unique _ _ m.hom (congrArg (·.hom) h₁) (congrArg (·.hom) h₂)))

/-- The body of `obj.pointed_sets.product`. -/
def pointedProductPlan (pr : ∀ {X Y Z : Sets.{0}}, (Z ⟶ X) → (Z ⟶ Y) → (Z ⟶ prodObj X Y))
    (point : ∀ P : pointedSetsCategory.{0}, fin 1 ⟶ P.obj) (P Q : pointedSetsCategory.{0}) :
    pointedSetsCategory.{0} :=
  pointed
    (prodObj (pointedSetsProjectionDeclaration.obj P) (pointedSetsProjectionDeclaration.obj Q))
    (pr (point P) (point Q))

theorem pointedProductPlan_correct : pointedProductPlan pair selectedPoint = pointedProduct := rfl

/-- The body of `mor.pointed_sets.product_map`. -/
noncomputable def pointedProductMapPlan {P P' Q Q' : pointedSetsCategory.{0}}
    (f : P ⟶ P') (g : Q ⟶ Q') : pointedProduct P Q ⟶ pointedProduct P' Q' :=
  pointedMap _ _
    (prodMap (pointedSetsProjectionDeclaration.map f) (pointedSetsProjectionDeclaration.map g))
    (by ext i; exact Prod.ext f.map_val g.map_val)

theorem pointedProductMapPlan_correct :
    @pointedProductMapPlan = @pointedProductMap := rfl

/-! ## 8. The coslice under the chosen two-element set (T007) -/

/-- The chosen two-element set `K = S(1,1)`. -/
def two : Sets.{0} := sumObj (fin 1) (fin 1)

/-- The two points `k₀ = i_L` and `k₁ = i_R` of `K`. -/
def twoPoint (j : Fin 2) : fin 1 ⟶ two :=
  if j = 0 then sumInl (fin 1) (fin 1) else sumInr (fin 1) (fin 1)

/-- The category of maps out of `K`. -/
def cosliceTwo := cosliceSetsCategory.{0} two

/-- The object `q : K ⟶ X` of the coslice. -/
def cosliceMk {X : Sets.{0}} (q : two ⟶ X) : cosliceTwo := Under.mk q

/-- The morphism of the coslice given by `u` with `u ∘ q = q'`. -/
def cosliceMap (c c' : cosliceTwo) (u : c.right ⟶ c'.right) (triangle : c.hom ≫ u = c'.hom) :
    c ⟶ c' := Under.homMk u triangle

/-- The structure map `q : K ⟶ X` of an object of the coslice. -/
def cosliceStructure (c : cosliceTwo) : two ⟶ c.right := c.hom

/-- `H(q) = X`, `H(u) = u`. -/
def cosliceForget : cosliceTwo ⥤ Sets.{0} := Under.forget two

/-- `E_j(q) = (X, q ∘ k_j)`, `E_j(u) = u`. -/
def selectPoint (j : Fin 2) : cosliceTwo ⥤ pointedSetsCategory.{0} where
  obj c := pointed c.right (twoPoint j ≫ c.hom)
  map u := pointedMap _ _ u.right (by
    rw [selectedPoint_pointed, selectedPoint_pointed]
    exact congrArg (twoPoint j ≫ ·) (Under.w u))
  map_id _ := rfl
  map_comp _ _ := rfl

/-- `E₀`. -/
def selectPoint0 := selectPoint 0

/-- `E₁`. -/
def selectPoint1 := selectPoint 1

theorem selectPoint_forget (j : Fin 2) :
    selectPoint j ⋙ pointedSetsProjectionDeclaration = cosliceForget := rfl

/-- The comparison of `H` with `U ∘ E₀`; its component at `q : K ⟶ X` is the identity of `X`. -/
noncomputable def cosliceCell0 :
    cosliceForget ≅ selectPoint0 ⋙ pointedSetsProjectionDeclaration :=
  Iso.refl _

/-- The comparison of `H` with `U ∘ E₁`; its component at `q : K ⟶ X` is the identity of `X`. -/
noncomputable def cosliceCell1 :
    cosliceForget ≅ selectPoint1 ⋙ pointedSetsProjectionDeclaration :=
  Iso.refl _

/-- The comparison of `U ∘ E₀` with `U ∘ E₁`; its component at `q : K ⟶ X` is the identity of
`X`. -/
noncomputable def cosliceCell01 : selectPoint0 ⋙ pointedSetsProjectionDeclaration ≅
    selectPoint1 ⋙ pointedSetsProjectionDeclaration := Iso.refl _

theorem cosliceCell_coherent : cosliceCell0 ≪≫ cosliceCell01 = cosliceCell1 := rfl

/-- The components of the cell `cell.coslice_two.forget_point_0`. -/
noncomputable def cosliceComponent0 (c : cosliceTwo) :
    cosliceForget.obj c ⟶ (selectPoint0 ⋙ pointedSetsProjectionDeclaration).obj c :=
  cosliceCell0.hom.app c

/-- The components of the cell `cell.coslice_two.forget_point_1`. -/
noncomputable def cosliceComponent1 (c : cosliceTwo) :
    cosliceForget.obj c ⟶ (selectPoint1 ⋙ pointedSetsProjectionDeclaration).obj c :=
  cosliceCell1.hom.app c

/-- The components of the cell `cell.coslice_two.point_0_point_1`. -/
noncomputable def cosliceComponent01 (c : cosliceTwo) :
    (selectPoint0 ⋙ pointedSetsProjectionDeclaration).obj c ⟶
      (selectPoint1 ⋙ pointedSetsProjectionDeclaration).obj c := cosliceCell01.hom.app c

/-- The coslice objects with a finite target. -/
abbrev FiniteCosliceTwo := ObjectProperty.FullSubcategory (fun c : cosliceTwo => Finite c.right)

theorem pointed_hom_congr {P Q : pointedSetsCategory.{0}} {f g : P ⟶ Q} (h : f = g)
    (x : P.obj) : f.hom x = g.hom x := h ▸ rfl

/-- No natural isomorphism `E₀ ≅ E₁` exists on the finite coslice. With `X = S(K,1)`,
`q = i_L`, `z = i_R` and `e = [q, q ∘ k₀]`: naturality along `1_K ⟶ q` makes the component at
`q` exchange `q(k₀)` and `q(k₁)`, so it fixes `z`; naturality along `e` then gives
`q(k₀) = q(k₁)`. -/
theorem finiteSelectPoint_not_iso :
    IsEmpty (ObjectProperty.ι _ ⋙ selectPoint0 ≅
      (ObjectProperty.ι _ : FiniteCosliceTwo ⥤ cosliceTwo) ⋙ selectPoint1) := by
  refine ⟨fun e => ?_⟩
  let q : two ⟶ sumObj two (fin 1) := sumInl two (fin 1)
  let a : FiniteCosliceTwo := ⟨cosliceMk (𝟙 two), inferInstanceAs (Finite (Fin 1 ⊕ Fin 1))⟩
  let b : FiniteCosliceTwo := ⟨cosliceMk q, inferInstanceAs (Finite ((Fin 1 ⊕ Fin 1) ⊕ Fin 1))⟩
  let u : a ⟶ b := ObjectProperty.homMk (cosliceMap a.obj b.obj q rfl)
  let r : sumObj two (fin 1) ⟶ sumObj two (fin 1) :=
    copair q (constantPoint (q (Sum.inl (0 : Fin 1))))
  let w : b ⟶ b := ObjectProperty.homMk (cosliceMap b.obj b.obj r rfl)
  let φa : Fin 1 ⊕ Fin 1 → Fin 1 ⊕ Fin 1 := fun x => (e.hom.app a).hom x
  let φb : (Fin 1 ⊕ Fin 1) ⊕ Fin 1 → (Fin 1 ⊕ Fin 1) ⊕ Fin 1 := fun x => (e.hom.app b).hom x
  have inj : Function.Injective φb := by
    apply Function.LeftInverse.injective (g := fun x => (e.inv.app b).hom x)
    intro x
    exact pointed_hom_congr (e.hom_inv_id_app b) x
  have nu : ∀ k, φb (.inl k) = .inl (φa k) := fun k =>
    pointed_hom_congr (e.hom.naturality u) k
  have nw : ∀ x, φb (r x) = r (φb x) := fun x =>
    pointed_hom_congr (e.hom.naturality w) x
  have p0 : φb (.inl (.inl 0)) = .inl (.inr 0) := (e.hom.app b).map_val
  have p1 : φb (.inl (.inr 0)) = .inl (.inl 0) := by
    rw [nu]
    rcases h : φa (.inr 0) with i | i
    · rw [Subsingleton.elim i 0]
    · rw [Subsingleton.elim i 0] at h
      have := inj ((nu (.inr 0)).trans ((congrArg Sum.inl h).trans p0.symm))
      simp at this
  have pz : φb (.inr 0) = .inr 0 := by
    rcases h : φb (.inr 0) with (i | i) | i
    · rw [Subsingleton.elim i 0] at h
      have := inj (h.trans p1.symm); simp at this
    · rw [Subsingleton.elim i 0] at h
      have := inj (h.trans p0.symm); simp at this
    · rw [Subsingleton.elim i 0]
  have := (nw (.inr 0)).trans (congrArg (fun x => r x) pz)
  exact absurd (p0.symm.trans this) (by
    change ¬ ((Sum.inl (Sum.inr 0) : (Fin 1 ⊕ Fin 1) ⊕ Fin 1) = Sum.inl (Sum.inl 0)); simp)

/-- No natural isomorphism `E₀ ≅ E₁` exists; it would restrict to the finite coslice. -/
theorem selectPoint_not_iso : IsEmpty (selectPoint0 ≅ selectPoint1) :=
  ⟨fun e => finiteSelectPoint_not_iso.false (Functor.isoWhiskerLeft _ e)⟩

theorem selectPoint_ne : selectPoint0 ≠ selectPoint1 :=
  fun h => selectPoint_not_iso.false (eqToIso h)

/-- The body of `fun.coslice_two.select_point_0`. -/
def selectPoint0Plan : cosliceTwo ⥤ pointedSetsCategory.{0} where
  obj c := pointed (cosliceForget.obj c) (compose (sumInl (fin 1) (fin 1)) (cosliceStructure c))
  map u := pointedMap _ _ (cosliceForget.map u) (by
    rw [selectedPoint_pointed, selectedPoint_pointed]
    exact congrArg (twoPoint 0 ≫ ·) (Under.w u))
  map_id _ := rfl
  map_comp _ _ := rfl

theorem selectPoint0Plan_correct : selectPoint0Plan = selectPoint0 := rfl

/-- The body of `fun.coslice_two.select_point_1`. -/
def selectPoint1Plan : cosliceTwo ⥤ pointedSetsCategory.{0} where
  obj c := pointed (cosliceForget.obj c) (compose (sumInr (fin 1) (fin 1)) (cosliceStructure c))
  map u := pointedMap _ _ (cosliceForget.map u) (by
    rw [selectedPoint_pointed, selectedPoint_pointed]
    exact congrArg (twoPoint 1 ≫ ·) (Under.w u))
  map_id _ := rfl
  map_comp _ _ := rfl

theorem selectPoint1Plan_correct : selectPoint1Plan = selectPoint1 := rfl

/-- The body of `mor.sets.coslice_two_component_0`. -/
noncomputable def cosliceComponent0Plan (i : ∀ X : Sets.{0}, X ⟶ X) (c : cosliceTwo) :
    cosliceForget.obj c ⟶ (selectPoint0 ⋙ pointedSetsProjectionDeclaration).obj c :=
  i (cosliceForget.obj c)

theorem cosliceComponent0Plan_correct :
    cosliceComponent0Plan identity = cosliceComponent0 := rfl

/-- The body of `mor.sets.coslice_two_component_1`. -/
noncomputable def cosliceComponent1Plan (i : ∀ X : Sets.{0}, X ⟶ X) (c : cosliceTwo) :
    cosliceForget.obj c ⟶ (selectPoint1 ⋙ pointedSetsProjectionDeclaration).obj c :=
  i (cosliceForget.obj c)

theorem cosliceComponent1Plan_correct :
    cosliceComponent1Plan identity = cosliceComponent1 := rfl

/-- The body of `mor.sets.coslice_two_component_01`. -/
noncomputable def cosliceComponent01Plan (i : ∀ X : Sets.{0}, X ⟶ X) (c : cosliceTwo) :
    (selectPoint0 ⋙ pointedSetsProjectionDeclaration).obj c ⟶
      (selectPoint1 ⋙ pointedSetsProjectionDeclaration).obj c :=
  i (cosliceForget.obj c)

theorem cosliceComponent01Plan_correct :
    cosliceComponent01Plan identity = cosliceComponent01 := rfl

/-- `cat.coslice_two`: the coslice constructor at sets and the parameter `K`. -/
def CosliceTwoExpr : CategoryExpr :=
  .construct ConstructorId.coslice #[.category Foundation.Sets, .object ParameterId.k]

def cosliceTwoRealization : CategoryRealization CosliceTwoExpr cosliceTwo := {}

def CosliceForgetExpr : FunctorExpr CosliceTwoExpr Foundation.Sets :=
  .atomic FunctorId.cosliceTwoForget

def SelectPoint0Expr :
    FunctorExpr CosliceTwoExpr CasCatalogue.Algebra.Automorphisms.Registration.PointedSets :=
  .atomic FunctorId.cosliceTwoSelectPoint0

def SelectPoint1Expr :
    FunctorExpr CosliceTwoExpr CasCatalogue.Algebra.Automorphisms.Registration.PointedSets :=
  .atomic FunctorId.cosliceTwoSelectPoint1

noncomputable def cosliceForgetRealization :
    FunctorRealization CosliceForgetExpr cosliceTwo Sets.{0} cosliceForget :=
  { sourceRealization := cosliceTwoRealization
    targetRealization := CasCatalogue.Foundation.CatalogueRegistration.setsRealization }

noncomputable def selectPoint0Realization :
    FunctorRealization SelectPoint0Expr cosliceTwo pointedSetsCategory.{0} selectPoint0 :=
  { sourceRealization := cosliceTwoRealization
    targetRealization := CasCatalogue.Algebra.Automorphisms.Registration.pointedSetsRealization }

noncomputable def selectPoint1Realization :
    FunctorRealization SelectPoint1Expr cosliceTwo pointedSetsCategory.{0} selectPoint1 :=
  { sourceRealization := cosliceTwoRealization
    targetRealization := CasCatalogue.Algebra.Automorphisms.Registration.pointedSetsRealization }

/-! ## 9. Missing inputs and the two references of cardinality (T008) -/

/-- No family gives every finite set a point: its value at the empty set would be an element of
`Fin 0`. -/
theorem no_point_of_every_finite_set :
    IsEmpty (∀ X : FintypeCat.{0}, FintypeCat.of (Fin 1) ⟶ X) :=
  ⟨fun h => (h (FintypeCat.of (Fin 0)) (0 : Fin 1)).elim0⟩

/-- The body of `fun.core_finite_sets.cardinality`. Cardinality enters as the slot
`.method ⟨"meth.cardinality"⟩`, because its declaration `setsCardinality` is the declaration of
both `fun.sets.cardinality` and `meth.cardinality` and so is no head. -/
def finiteCardinalityPlan (card : coreSetsCategory.{u} ⥤ cardinalsCategory.{u}) :
    coreFiniteSetsCategory.{u} ⥤ cardinalsCategory.{u} :=
  Constructors.coreMap FintypeCat.incl ⋙ card

theorem finiteCardinalityPlan_correct :
    finiteCardinalityPlan.{u} setsCardinality = finiteCardinality := rfl

/-! Source for the audit of a consumer. None of these is registered. -/
namespace Controls

/-- `finiteCardinality` with `setsCardinality` applied as a head. A consumer refuses this body:
its head `setsCardinality` is the declaration of the two rows `fun.sets.cardinality` and
`meth.cardinality`, so it names no unique row. -/
def finiteCardinalityByHead : coreFiniteSetsCategory.{u} ⥤ cardinalsCategory.{u} :=
  Constructors.coreMap FintypeCat.incl ⋙ setsCardinality

/-- A body that calls `Fin.rev`, a function that is no row. A consumer refuses it: its head has
no row. -/
def unregisteredHelper : fin 2 ⟶ fin 2 := TypeCat.ofHom Fin.rev

/-- A point of every set, an operation that the category of sets does not have. A consumer
refuses a request for it: no row supplies the point, and none can, by
`no_point_of_every_finite_set`. -/
def pointFromNothing : Type 1 := ∀ X : Sets.{0}, fin 1 ⟶ X

/-- Operation `cardinality` with one argument, at pointed sets. A request for `cardinality` with
two arguments meets this operation first on the path through pointed sets; its arguments do not
match, so that path has no candidate. -/
noncomputable def cardinalityWithArityOne (P : pointedSetsCategory.{0}) : Cardinal.{0} :=
  Cardinal.mk P.obj

/-- Operation `cardinality` with two arguments, at sets. It is not reached from pointed sets by a
request with two arguments, because the path through pointed sets stops at
`cardinalityWithArityOne`. -/
noncomputable def cardinalityWithArityTwo (X Y : Sets.{0}) : Cardinal.{0} :=
  Cardinal.mk (prodObj X Y)

end Controls

end CasCatalogue.Foundation.PublicTransport

namespace CasCatalogue

/-! ## Registry rows (T001) -/

normalized_registry .category
  { id := CategoryId.coreFiniteSets
    declaration := `CasCatalogue.Foundation.PublicTransport.coreFiniteSetsCategory
    expression := Foundation.PublicTransport.CoreFiniteSets
    realization := `CasCatalogue.Foundation.PublicTransport.coreFiniteSetsRealization }

normalized_registry .functor
  { id := FunctorId.coreFiniteSetsCardinality, source := Foundation.PublicTransport.CoreFiniteSets
    target := Foundation.Cardinality.Cardinals
    declaration := `CasCatalogue.Foundation.PublicTransport.finiteCardinality
    realization := `CasCatalogue.Foundation.PublicTransport.finiteCardinalityRealization
    expression := Foundation.PublicTransport.FiniteCardinalityExpr }

normalized_registry .object
  { id := ⟨"obj.arrows_sets.make"⟩, category := CategoryId.arrowsSets, name := "ArrowObject"
    declaration := `CasCatalogue.Foundation.PublicTransport.setsArrowMk }

normalized_registry .object
  { id := ⟨"obj.sets.arrow_source"⟩, category := CategoryId.sets, name := "arrow_source"
    declaration := `CasCatalogue.Foundation.PublicTransport.setsArrowSource }

normalized_registry .object
  { id := ⟨"obj.sets.arrow_target"⟩, category := CategoryId.sets, name := "arrow_target"
    declaration := `CasCatalogue.Foundation.PublicTransport.setsArrowTarget }

normalized_registry .morphism
  { id := ⟨"mor.sets.id"⟩, category := CategoryId.sets, name := "identity"
    declaration := `CasCatalogue.Foundation.PublicTransport.identity }

normalized_registry .morphism
  { id := ⟨"mor.sets.compose"⟩, category := CategoryId.sets, name := "compose"
    declaration := `CasCatalogue.Foundation.PublicTransport.compose }

normalized_registry .morphism
  { id := ⟨"mor.sets.apply"⟩, category := CategoryId.sets, name := "apply"
    declaration := `CasCatalogue.Foundation.PublicTransport.applyPoint }

normalized_registry .morphism
  { id := ⟨"mor.sets.map_eq"⟩, category := CategoryId.sets, name := "map_equal"
    declaration := `CasCatalogue.Foundation.PublicTransport.mapEqual }

normalized_registry .morphism
  { id := ⟨"mor.arrows_sets.make"⟩, category := CategoryId.arrowsSets, name := "ArrowMap"
    declaration := `CasCatalogue.Foundation.PublicTransport.setsArrowMap }

normalized_registry .morphism
  { id := ⟨"mor.sets.arrow_map"⟩, category := CategoryId.sets, name := "arrow_map"
    declaration := `CasCatalogue.Foundation.PublicTransport.setsArrowDefiningMap }

normalized_registry .morphism
  { id := ⟨"mor.sets.arrow_left"⟩, category := CategoryId.sets, name := "arrow_left"
    declaration := `CasCatalogue.Foundation.PublicTransport.setsArrowLeft }

normalized_registry .morphism
  { id := ⟨"mor.sets.arrow_right"⟩, category := CategoryId.sets, name := "arrow_right"
    declaration := `CasCatalogue.Foundation.PublicTransport.setsArrowRight }

normalized_registry .morphism
  { id := ⟨"mor.sets.core_forward"⟩, category := CategoryId.sets, name := "core_forward"
    declaration := `CasCatalogue.Foundation.PublicTransport.coreForward }

normalized_registry .morphism
  { id := ⟨"mor.sets.core_backward"⟩, category := CategoryId.sets, name := "core_backward"
    declaration := `CasCatalogue.Foundation.PublicTransport.coreBackward }

/-! ## Registry rows and body (T002) -/

normalized_registry .object
  { id := ⟨"obj.sets.coproduct"⟩, category := CategoryId.sets, name := "coproduct_object"
    declaration := `CasCatalogue.Foundation.PublicTransport.sumObj }

normalized_registry .morphism
  { id := ⟨"mor.sets.coproduct_left"⟩, category := CategoryId.sets, name := "coproduct_left"
    declaration := `CasCatalogue.Foundation.PublicTransport.sumInl }

normalized_registry .morphism
  { id := ⟨"mor.sets.coproduct_right"⟩, category := CategoryId.sets, name := "coproduct_right"
    declaration := `CasCatalogue.Foundation.PublicTransport.sumInr }

normalized_registry .morphism
  { id := ⟨"mor.sets.copair"⟩, category := CategoryId.sets, name := "copair"
    declaration := `CasCatalogue.Foundation.PublicTransport.copair }

normalized_registry .morphism
  { id := ⟨"mor.sets.coproduct_map"⟩, category := CategoryId.sets, name := "coproduct_map"
    declaration := `CasCatalogue.Foundation.PublicTransport.sumMap }

normalized_computation_derivation
  { id := ⟨"derive.sets.coproduct_map"⟩
    target := .morphism ⟨"mor.sets.coproduct_map"⟩
    prerequisites := #[.morphism ⟨"mor.sets.coproduct_left"⟩,
      .morphism ⟨"mor.sets.coproduct_right"⟩, .morphism ⟨"mor.sets.copair"⟩,
      .morphism ⟨"mor.sets.compose"⟩]
    plan := `CasCatalogue.Foundation.PublicTransport.sumMapPlan
    correctness := `CasCatalogue.Foundation.PublicTransport.sumMapPlan_correct }

/-! ## Registry rows (T003) -/

normalized_registry .object
  { id := ⟨"obj.pointed_sets.make"⟩, category := CategoryId.pointedSets, name := "PointedSet"
    declaration := `CasCatalogue.Foundation.PublicTransport.pointed }

normalized_registry .morphism
  { id := ⟨"mor.sets.selected_point"⟩, category := CategoryId.sets, name := "selected_point"
    declaration := `CasCatalogue.Foundation.PublicTransport.selectedPoint }

normalized_registry .morphism
  { id := ⟨"mor.pointed_sets.make"⟩, category := CategoryId.pointedSets, name := "PointedMap"
    declaration := `CasCatalogue.Foundation.PublicTransport.pointedMap }

/-! ## Registry rows and body (T004) -/

normalized_registry .functor
  { id := FunctorId.setsFreePointing, source := Foundation.Sets
    target := CasCatalogue.Algebra.Automorphisms.Registration.PointedSets
    declaration := `CasCatalogue.Foundation.PublicTransport.freePointing
    realization := `CasCatalogue.Foundation.PublicTransport.freePointingRealization
    expression := Foundation.PublicTransport.FreePointingExpr
    name := "FreePointing" }

normalized_computation_derivation
  { id := ⟨"derive.sets.free_pointing"⟩
    target := .functor FunctorId.setsFreePointing
    prerequisites := #[]
    plan := `CasCatalogue.Foundation.PublicTransport.freePointingPlan
    correctness := `CasCatalogue.Foundation.PublicTransport.freePointingPlan_correct }

/-! ## Registry rows and body (T005) -/

normalized_registry .functor
  { id := FunctorId.setsFreePointingCarrier, source := Foundation.Sets, target := Foundation.Sets
    declaration := `CasCatalogue.Foundation.PublicTransport.freePointingCarrier
    realization := `CasCatalogue.Foundation.PublicTransport.freePointingCarrierRealization
    expression := Foundation.PublicTransport.FreePointingCarrierExpr }

normalized_computation_derivation
  { id := ⟨"derive.sets.free_pointing_carrier"⟩
    target := .functor FunctorId.setsFreePointingCarrier
    prerequisites := #[.functor FunctorId.setsFreePointing,
      .functor FunctorId.pointedSetsProjection]
    plan := `CasCatalogue.Foundation.PublicTransport.freePointingCarrierPlan
    correctness := `CasCatalogue.Foundation.PublicTransport.freePointingCarrierPlan_correct }

/-! ## Registry rows and bodies (T006) -/

normalized_registry .object
  { id := ⟨"obj.sets.product"⟩, category := CategoryId.sets, name := "product_object"
    declaration := `CasCatalogue.Foundation.PublicTransport.prodObj }

normalized_registry .object
  { id := ⟨"obj.pointed_sets.product"⟩, category := CategoryId.pointedSets
    name := "pointed_product"
    declaration := `CasCatalogue.Foundation.PublicTransport.pointedProduct }

normalized_registry .morphism
  { id := ⟨"mor.sets.product_left"⟩, category := CategoryId.sets, name := "product_left"
    declaration := `CasCatalogue.Foundation.PublicTransport.prodFst }

normalized_registry .morphism
  { id := ⟨"mor.sets.product_right"⟩, category := CategoryId.sets, name := "product_right"
    declaration := `CasCatalogue.Foundation.PublicTransport.prodSnd }

normalized_registry .morphism
  { id := ⟨"mor.sets.pair"⟩, category := CategoryId.sets, name := "pair"
    declaration := `CasCatalogue.Foundation.PublicTransport.pair }

normalized_registry .morphism
  { id := ⟨"mor.sets.product_map"⟩, category := CategoryId.sets, name := "product_map"
    declaration := `CasCatalogue.Foundation.PublicTransport.prodMap }

normalized_registry .morphism
  { id := ⟨"mor.pointed_sets.product_map"⟩, category := CategoryId.pointedSets
    name := "pointed_product_map"
    declaration := `CasCatalogue.Foundation.PublicTransport.pointedProductMap }

normalized_registry .limit
  { id := ⟨"lim.pointed_sets.product"⟩, category := CategoryId.pointedSets, shape := "product"
    declaration := `CasCatalogue.Foundation.PublicTransport.pointedProductLimit
    objectNames := #[
      ("left", `CategoryTheory.Limits.WalkingPair.left),
      ("right", `CategoryTheory.Limits.WalkingPair.right)]
    standardization := some `CategoryTheory.Limits.diagramIsoPair
    dataConstructor := some `CategoryTheory.Limits.BinaryFan.mk }

normalized_computation_derivation
  { id := ⟨"derive.sets.product_map"⟩
    target := .morphism ⟨"mor.sets.product_map"⟩
    prerequisites := #[.morphism ⟨"mor.sets.product_left"⟩,
      .morphism ⟨"mor.sets.product_right"⟩, .morphism ⟨"mor.sets.pair"⟩,
      .morphism ⟨"mor.sets.compose"⟩]
    plan := `CasCatalogue.Foundation.PublicTransport.prodMapPlan
    correctness := `CasCatalogue.Foundation.PublicTransport.prodMapPlan_correct }

normalized_computation_derivation
  { id := ⟨"derive.pointed_sets.product"⟩
    target := .object ⟨"obj.pointed_sets.product"⟩
    prerequisites := #[.morphism ⟨"mor.sets.pair"⟩, .morphism ⟨"mor.sets.selected_point"⟩]
    plan := `CasCatalogue.Foundation.PublicTransport.pointedProductPlan
    correctness := `CasCatalogue.Foundation.PublicTransport.pointedProductPlan_correct }

normalized_computation_derivation
  { id := ⟨"derive.pointed_sets.product_map"⟩
    target := .morphism ⟨"mor.pointed_sets.product_map"⟩
    prerequisites := #[]
    plan := `CasCatalogue.Foundation.PublicTransport.pointedProductMapPlan
    correctness := `CasCatalogue.Foundation.PublicTransport.pointedProductMapPlan_correct }

/-! ## Registry rows and bodies (T007) -/

normalized_registry .category
  { id := CategoryId.cosliceTwo
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceTwo
    expression := Foundation.PublicTransport.CosliceTwoExpr
    realization := `CasCatalogue.Foundation.PublicTransport.cosliceTwoRealization }

normalized_registry .object
  { id := ⟨"obj.coslice_two.make"⟩, category := CategoryId.cosliceTwo, name := "CosliceOb"
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceMk }

normalized_registry .morphism
  { id := ⟨"mor.coslice_two.make"⟩, category := CategoryId.cosliceTwo, name := "CosliceMap"
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceMap }

normalized_registry .morphism
  { id := ⟨"mor.sets.coslice_two_structure"⟩, category := CategoryId.sets
    name := "coslice_structure"
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceStructure }

normalized_registry .functor
  { id := FunctorId.cosliceTwoForget, source := Foundation.PublicTransport.CosliceTwoExpr
    target := Foundation.Sets
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceForget
    realization := `CasCatalogue.Foundation.PublicTransport.cosliceForgetRealization
    expression := Foundation.PublicTransport.CosliceForgetExpr
    structural := true
    name := "CosliceForget" }

normalized_registry .functor
  { id := FunctorId.cosliceTwoSelectPoint0, source := Foundation.PublicTransport.CosliceTwoExpr
    target := CasCatalogue.Algebra.Automorphisms.Registration.PointedSets
    declaration := `CasCatalogue.Foundation.PublicTransport.selectPoint0
    realization := `CasCatalogue.Foundation.PublicTransport.selectPoint0Realization
    expression := Foundation.PublicTransport.SelectPoint0Expr
    structural := true
    name := "SelectPoint(0)" }

normalized_registry .functor
  { id := FunctorId.cosliceTwoSelectPoint1, source := Foundation.PublicTransport.CosliceTwoExpr
    target := CasCatalogue.Algebra.Automorphisms.Registration.PointedSets
    declaration := `CasCatalogue.Foundation.PublicTransport.selectPoint1
    realization := `CasCatalogue.Foundation.PublicTransport.selectPoint1Realization
    expression := Foundation.PublicTransport.SelectPoint1Expr
    structural := true
    name := "SelectPoint(1)" }

normalized_registry .cell
  { id := ⟨"cell.coslice_two.forget_point_0"⟩
    source := Foundation.PublicTransport.CosliceTwoExpr, target := Foundation.Sets
    left := #[.functor FunctorId.cosliceTwoForget]
    right := #[.functor FunctorId.cosliceTwoSelectPoint0,
      .functor FunctorId.pointedSetsProjection]
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceCell0
    invertible := true }

normalized_registry .cell
  { id := ⟨"cell.coslice_two.forget_point_1"⟩
    source := Foundation.PublicTransport.CosliceTwoExpr, target := Foundation.Sets
    left := #[.functor FunctorId.cosliceTwoForget]
    right := #[.functor FunctorId.cosliceTwoSelectPoint1,
      .functor FunctorId.pointedSetsProjection]
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceCell1
    invertible := true }

normalized_registry .cell
  { id := ⟨"cell.coslice_two.point_0_point_1"⟩
    source := Foundation.PublicTransport.CosliceTwoExpr, target := Foundation.Sets
    left := #[.functor FunctorId.cosliceTwoSelectPoint0,
      .functor FunctorId.pointedSetsProjection]
    right := #[.functor FunctorId.cosliceTwoSelectPoint1,
      .functor FunctorId.pointedSetsProjection]
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceCell01
    invertible := true }

normalized_registry .morphism
  { id := ⟨"mor.sets.coslice_two_component_0"⟩, category := CategoryId.sets
    name := "coslice_component_0"
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceComponent0 }

normalized_registry .morphism
  { id := ⟨"mor.sets.coslice_two_component_1"⟩, category := CategoryId.sets
    name := "coslice_component_1"
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceComponent1 }

normalized_registry .morphism
  { id := ⟨"mor.sets.coslice_two_component_01"⟩, category := CategoryId.sets
    name := "coslice_component_01"
    declaration := `CasCatalogue.Foundation.PublicTransport.cosliceComponent01 }

normalized_computation_derivation
  { id := ⟨"derive.coslice_two.select_point_0"⟩
    target := .functor FunctorId.cosliceTwoSelectPoint0
    prerequisites := #[]
    plan := `CasCatalogue.Foundation.PublicTransport.selectPoint0Plan
    correctness := `CasCatalogue.Foundation.PublicTransport.selectPoint0Plan_correct }

normalized_computation_derivation
  { id := ⟨"derive.coslice_two.select_point_1"⟩
    target := .functor FunctorId.cosliceTwoSelectPoint1
    prerequisites := #[]
    plan := `CasCatalogue.Foundation.PublicTransport.selectPoint1Plan
    correctness := `CasCatalogue.Foundation.PublicTransport.selectPoint1Plan_correct }

normalized_computation_derivation
  { id := ⟨"derive.coslice_two.component_0"⟩
    target := .morphism ⟨"mor.sets.coslice_two_component_0"⟩
    prerequisites := #[.morphism ⟨"mor.sets.id"⟩]
    plan := `CasCatalogue.Foundation.PublicTransport.cosliceComponent0Plan
    correctness := `CasCatalogue.Foundation.PublicTransport.cosliceComponent0Plan_correct }

normalized_computation_derivation
  { id := ⟨"derive.coslice_two.component_1"⟩
    target := .morphism ⟨"mor.sets.coslice_two_component_1"⟩
    prerequisites := #[.morphism ⟨"mor.sets.id"⟩]
    plan := `CasCatalogue.Foundation.PublicTransport.cosliceComponent1Plan
    correctness := `CasCatalogue.Foundation.PublicTransport.cosliceComponent1Plan_correct }

normalized_computation_derivation
  { id := ⟨"derive.coslice_two.component_01"⟩
    target := .morphism ⟨"mor.sets.coslice_two_component_01"⟩
    prerequisites := #[.morphism ⟨"mor.sets.id"⟩]
    plan := `CasCatalogue.Foundation.PublicTransport.cosliceComponent01Plan
    correctness := `CasCatalogue.Foundation.PublicTransport.cosliceComponent01Plan_correct }

/-! ## Registry rows and body (T008) -/

normalized_computation_derivation
  { id := ⟨"derive.core_finite_sets.cardinality"⟩
    target := .functor FunctorId.coreFiniteSetsCardinality
    prerequisites := #[.method ⟨"meth.cardinality"⟩]
    plan := `CasCatalogue.Foundation.PublicTransport.finiteCardinalityPlan
    correctness := `CasCatalogue.Foundation.PublicTransport.finiteCardinalityPlan_correct }

/-! ## Registry rows (T025) -/

normalized_registry .morphism
  { id := ⟨"mor.core_sets.make"⟩, category := CategoryId.coreSets, name := "CoreMap"
    declaration := `CasCatalogue.Foundation.PublicTransport.coreMk }

end CasCatalogue
