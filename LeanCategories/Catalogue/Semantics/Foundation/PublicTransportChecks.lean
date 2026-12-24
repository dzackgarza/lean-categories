/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Foundation.PublicTransport

@[expose] public section

/-!
# Checks of the public inputs of functorial transport (feature 010)

Each check is a theorem whose type is a structure in `Prop` with one field for each statement
of its task record in `specs/010-public-api-functorial-transport/records/v1.3.md`.
-/

namespace CasCatalogue.Foundation.PublicTransportChecks

open CategoryTheory CategoryTheory.Limits
export LeanCategories.Foundation.Mathlib (Sets)
open CasCatalogue.Foundation.Objects (fin)
open CasCatalogue.Algebra.Automorphisms.Registration
  (pointedSetsCategory pointedSetsProjectionDeclaration)
open CasCatalogue.Catalogue.ConstructorRegistration (coreSetsCategory)
open CasCatalogue.Foundation.Cardinality (cardinalsCategory setsCardinality)
open CasCatalogue.Foundation.PublicTransport

universe u v

/-! ## T001 -/

/-- The finite set and map inputs, cardinality and arrows (T001). -/
structure PublicFiniteInputs : Prop where
  identity_apply : ∀ (X : Sets.{0}) (x : X), identity X x = x
  compose_apply : ∀ {X Y Z : Sets.{0}} (f : X ⟶ Y) (g : Y ⟶ Z) (x : X), compose f g x = g (f x)
  map_ext : ∀ {X Y : Sets.{0}} (f g : X ⟶ Y), f = g ↔ ∀ x : X, f x = g x
  map_equal : ∀ {X Y : Sets.{0}} [Fintype X] [DecidableEq Y] (f g : X ⟶ Y),
    mapEqual f g (0 : Fin 1) = true ↔ f = g
  singleton : ∀ x : fin 1, x = (0 : Fin 1)
  empty : IsEmpty (fin 0)
  singleton_identity : identity (fin 1) (0 : Fin 1) = (0 : Fin 1)
  core_left : ∀ {X Y : coreSetsCategory.{0}} (e : X ⟶ Y),
    coreForward e ≫ coreBackward e = 𝟙 X.of
  core_right : ∀ {X Y : coreSetsCategory.{0}} (e : X ⟶ Y),
    coreBackward e ≫ coreForward e = 𝟙 Y.of
  core_id : ∀ X : coreSetsCategory.{0}, coreForward (𝟙 X) = 𝟙 X.of
  core_comp : ∀ {X Y Z : coreSetsCategory.{0}} (e : X ⟶ Y) (e' : Y ⟶ Z),
    coreForward (e ≫ e') = coreForward e ≫ coreForward e'
  cardinality_obj : ∀ X : coreFiniteSetsCategory.{0},
    (finiteCardinality.obj X).as = Cardinal.mk X.of.obj
  cardinality_id : ∀ X : coreFiniteSetsCategory.{0},
    finiteCardinality.map (𝟙 X) = 𝟙 (finiteCardinality.obj X)
  cardinality_comp : ∀ {X Y Z : coreFiniteSetsCategory.{0}} (e : X ⟶ Y) (e' : Y ⟶ Z),
    finiteCardinality.map (e ≫ e') = finiteCardinality.map e ≫ finiteCardinality.map e'
  cardinality_fin : ∀ n : ℕ, Cardinal.mk (Fin n) = n
  cardinal_symm : ∀ n : ℕ, (finiteCardinalEquiv.{0}.symm n : Cardinal.{0}) = n
  cardinal_equiv : ∀ n : ℕ, finiteCardinalEquiv.{0} (finiteCardinalEquiv.symm n) = n
  arrow_source : ∀ {C : Type u} [Category.{v} C] {X Y : C} (f : X ⟶ Y),
    arrowSource (arrowMk f) = X
  arrow_target : ∀ {C : Type u} [Category.{v} C] {X Y : C} (f : X ⟶ Y),
    arrowTarget (arrowMk f) = Y
  arrow_map : ∀ {C : Type u} [Category.{v} C] {X Y : C} (f : X ⟶ Y),
    arrowDefiningMap (arrowMk f) = f
  square_left : ∀ {C : Type u} [Category.{v} C] (a b : Arrow C) (l : a.left ⟶ b.left)
    (r : a.right ⟶ b.right) (h : l ≫ b.hom = a.hom ≫ r), arrowLeft (arrowMap a b l r h) = l
  square_right : ∀ {C : Type u} [Category.{v} C] (a b : Arrow C) (l : a.left ⟶ b.left)
    (r : a.right ⟶ b.right) (h : l ≫ b.hom = a.hom ≫ r), arrowRight (arrowMap a b l r h) = r
  square_id : ∀ {C : Type u} [Category.{v} C] (a : Arrow C),
    arrowLeft (𝟙 a) = 𝟙 a.left ∧ arrowRight (𝟙 a) = 𝟙 a.right
  square_comp : ∀ {C : Type u} [Category.{v} C] {a b c : Arrow C} (s : a ⟶ b) (t : b ⟶ c),
    arrowLeft (s ≫ t) = arrowLeft s ≫ arrowLeft t ∧
      arrowRight (s ≫ t) = arrowRight s ≫ arrowRight t
  square_ext : ∀ {C : Type u} [Category.{v} C] {a b : Arrow C} (s t : a ⟶ b),
    arrowLeft s = arrowLeft t → arrowRight s = arrowRight t → s = t
  from_empty : ∀ (X : Sets.{0}) (f g : fin 0 ⟶ X), f = g
  separate : (𝟙 (fin 2) : fin 2 ⟶ fin 2) ≠ TypeCat.ofHom fun _ => 0

theorem publicFiniteInputs : PublicFiniteInputs.{u, v} where
  identity_apply _ _ := rfl
  compose_apply _ _ _ := rfl
  map_ext := map_ext_iff
  map_equal := mapEqual_eq_true_iff
  singleton := singleton_unique
  empty := no_element_of_empty
  singleton_identity := rfl
  core_left := coreForward_backward
  core_right := coreBackward_forward
  core_id _ := rfl
  core_comp _ _ := rfl
  cardinality_obj _ := rfl
  cardinality_id := finiteCardinality.map_id
  cardinality_comp := finiteCardinality.map_comp
  cardinality_fin := mk_fin
  cardinal_symm := finiteCardinalEquiv_symm
  cardinal_equiv n := finiteCardinalEquiv.apply_symm_apply n
  arrow_source _ := rfl
  arrow_target _ := rfl
  arrow_map _ := rfl
  square_left _ _ _ _ _ := rfl
  square_right _ _ _ _ _ := rfl
  square_id _ := ⟨rfl, rfl⟩
  square_comp _ _ := ⟨rfl, rfl⟩
  square_ext _ _ := Arrow.hom_ext _ _
  from_empty _ _ _ := (map_ext_iff _ _).2 fun x => Fin.elim0 x
  separate h := absurd ((map_ext_iff _ _).1 h (1 : Fin 2)) (by change ¬ (1 : Fin 2) = 0; decide)

/-! ## T002 -/

/-- The universal property of the chosen sum and its action on maps (T002). -/
structure ChosenCoproductLaws : Prop where
  left : ∀ {X Y Z : Sets.{u}} (f : X ⟶ Z) (g : Y ⟶ Z), sumInl X Y ≫ copair f g = f
  right : ∀ {X Y Z : Sets.{u}} (f : X ⟶ Z) (g : Y ⟶ Z), sumInr X Y ≫ copair f g = g
  unique : ∀ {X Y Z : Sets.{u}} (f : X ⟶ Z) (g : Y ⟶ Z) (h : sumObj X Y ⟶ Z),
    sumInl X Y ≫ h = f → sumInr X Y ≫ h = g → h = copair f g
  empty_left : ∀ {Y Z : Sets.{0}} (f : fin 0 ⟶ Z) (g : Y ⟶ Z),
    sumInl (fin 0) Y ≫ copair f g = f ∧ sumInr (fin 0) Y ≫ copair f g = g ∧
      ∀ h : sumObj (fin 0) Y ⟶ Z, sumInl _ _ ≫ h = f → sumInr _ _ ≫ h = g → h = copair f g
  empty_right : ∀ {X Z : Sets.{0}} (f : X ⟶ Z) (g : fin 0 ⟶ Z),
    sumInl X (fin 0) ≫ copair f g = f ∧ sumInr X (fin 0) ≫ copair f g = g ∧
      ∀ h : sumObj X (fin 0) ⟶ Z, sumInl _ _ ≫ h = f → sumInr _ _ ≫ h = g → h = copair f g
  empty_both : ∀ {Z : Sets.{0}} (f g : fin 0 ⟶ Z),
    sumInl (fin 0) (fin 0) ≫ copair f g = f ∧ sumInr (fin 0) (fin 0) ≫ copair f g = g ∧
      ∀ h : sumObj (fin 0) (fin 0) ⟶ Z,
        sumInl _ _ ≫ h = f → sumInr _ _ ≫ h = g → h = copair f g
  map_left : ∀ {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y'),
    sumInl X Y ≫ sumMap f g = f ≫ sumInl X' Y'
  map_right : ∀ {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y'),
    sumInr X Y ≫ sumMap f g = g ≫ sumInr X' Y'
  map_id : ∀ X Y : Sets.{u}, sumMap (𝟙 X) (𝟙 Y) = 𝟙 (sumObj X Y)
  map_comp : ∀ {X X' X'' Y Y' Y'' : Sets.{u}} (f : X ⟶ X') (f' : X' ⟶ X'') (g : Y ⟶ Y')
    (g' : Y' ⟶ Y''), sumMap (f ≫ f') (g ≫ g') = sumMap f g ≫ sumMap f' g'
  finite : ∀ (X Y : Sets.{u}) [Finite X] [Finite Y], Finite (sumObj X Y)
  plan : @sumMapPlan.{u} sumInl sumInr copair compose = @sumMap.{u}

theorem chosenCoproductLaws : ChosenCoproductLaws.{u} where
  left := sumInl_copair
  right := sumInr_copair
  unique := copair_unique
  empty_left f g := ⟨sumInl_copair f g, sumInr_copair f g, copair_unique f g⟩
  empty_right f g := ⟨sumInl_copair f g, sumInr_copair f g, copair_unique f g⟩
  empty_both f g := ⟨sumInl_copair f g, sumInr_copair f g, copair_unique f g⟩
  map_left _ _ := rfl
  map_right _ _ := rfl
  map_id := sumMap_id
  map_comp := sumMap_comp
  finite X Y := sumObj_finite X Y
  plan := sumMapPlan_correct

/-! ## T003 -/

/-- Points, pointed sets, their maps and the comparison with `Pointed` (T003). -/
structure PointedConstructors : Prop where
  element : ∀ (X : Sets.{0}) (a : X), pointEquiv X (constantPoint a) = a
  map : ∀ (X : Sets.{0}) (x : fin 1 ⟶ X), constantPoint (pointEquiv X x) = x
  natural : ∀ {X Y : Sets.{0}} (f : X ⟶ Y) (x : fin 1 ⟶ X),
    pointEquiv Y (x ≫ f) = f (pointEquiv X x)
  natural_inverse : ∀ {X Y : Sets.{0}} (f : X ⟶ Y) (a : X),
    constantPoint a ≫ f = constantPoint (f a)
  carrier : ∀ (X : Sets.{0}) (x : fin 1 ⟶ X), (pointed X x).obj = X
  point : ∀ (X : Sets.{0}) (x : fin 1 ⟶ X), selectedPoint (pointed X x) = x
  eta : ∀ P : pointedSetsCategory.{0}, pointed P.obj (selectedPoint P) = P
  underlying : ∀ (P Q : pointedSetsCategory.{0}) (f : P.obj ⟶ Q.obj)
    (h : selectedPoint P ≫ f = selectedPoint Q), (pointedMap P Q f h).hom = f
  underlying_id : ∀ P : pointedSetsCategory.{0}, Functor.Elements.Hom.hom (𝟙 P) = 𝟙 P.obj
  underlying_comp : ∀ {P Q R : pointedSetsCategory.{0}} (f : P ⟶ Q) (g : Q ⟶ R),
    (f ≫ g).hom = f.hom ≫ g.hom
  hom_equiv : ∀ (P Q : pointedSetsCategory.{0}) (f : P ⟶ Q),
    (pointedHomEquiv P Q f).val = f.hom
  hom_equiv_symm : ∀ (P Q : pointedSetsCategory.{0})
    (f : {f : P.obj ⟶ Q.obj // selectedPoint P ≫ f = selectedPoint Q}),
    ((pointedHomEquiv P Q).symm f).hom = f.val
  separate : ∀ f : pointed (fin 2) (constantPoint 0) ⟶ pointed (fin 2) (constantPoint 1),
    f.hom ≠ 𝟙 (fin 2)
  equiv_obj : ∀ P : pointedSetsCategory.{0},
    (pointedEquivalence.functor.obj P).X = P.obj ∧
      (pointedEquivalence.functor.obj P).point ≍ P.val
  equiv_map : ∀ {P Q : pointedSetsCategory.{0}} (f : P ⟶ Q) (x : P.obj),
    (pointedEquivalence.functor.map f).toFun x = f.hom x
  unit : ∀ P : pointedSetsCategory.{0}, (pointedEquivalence.unitIso.hom.app P).hom = 𝟙 P.obj
  counit : ∀ P : Pointed.{0}, (pointedEquivalence.counitIso.hom.app P).toFun = id

theorem pointedConstructors : PointedConstructors where
  element _ _ := rfl
  map X := (pointEquiv X).left_inv
  natural := pointEquiv_naturality
  natural_inverse _ _ := rfl
  carrier _ _ := rfl
  point := selectedPoint_pointed
  eta _ := rfl
  underlying _ _ _ _ := rfl
  underlying_id _ := rfl
  underlying_comp := pointedMap_comp
  hom_equiv _ _ _ := rfl
  hom_equiv_symm _ _ _ := rfl
  separate f h := by
    have h₁ : f.hom (0 : Fin 2) = (1 : Fin 2) := f.map_val
    rw [h] at h₁
    exact absurd h₁ (by change ¬ (0 : Fin 2) = 1; decide)
  equiv_obj _ := ⟨rfl, HEq.rfl⟩
  equiv_map _ _ := rfl
  unit _ := rfl
  counit _ := rfl

/-! ## T004 -/

/-- The constant map `fin 2 ⟶ fin 1`, which is not injective. -/
def collapse : fin 2 ⟶ fin 1 := TypeCat.ofHom fun _ => 0

/-- Free pointing and its laws (T004). -/
structure FreePointingLaws : Prop where
  obj : ∀ X : Sets.{0}, freePointing.obj X = pointed (sumObj X (fin 1)) (sumInr X (fin 1))
  map : ∀ {X Y : Sets.{0}} (f : X ⟶ Y), (freePointing.map f).hom = sumMap f (𝟙 (fin 1))
  map_id : ∀ X : Sets.{0}, freePointing.map (𝟙 X) = 𝟙 (freePointing.obj X)
  map_comp : ∀ {X Y Z : Sets.{0}} (f : X ⟶ Y) (g : Y ⟶ Z),
    freePointing.map (f ≫ g) = freePointing.map f ≫ freePointing.map g
  pointed_map : ∀ {X Y : Sets.{0}} (f : X ⟶ Y),
    sumInr X (fin 1) ≫ sumMap f (𝟙 (fin 1)) = sumInr Y (fin 1)
  option_left : ∀ (X : Sets.{0}) (x : X), (optionIso X).hom (sumInl X (fin 1) x) = some x
  option_point : ∀ X : Sets.{0},
    (optionIso X).hom (selectedPoint (freePointing.obj X) (0 : Fin 1)) = none
  option_natural : ∀ {X Y : Sets.{0}} (f : X ⟶ Y),
    (freePointing ⋙ pointedEquivalence.functor).map f ≫ freePointingIsoOption.hom.app Y =
      freePointingIsoOption.hom.app X ≫ typeToPointed.map f
  option_component : ∀ (X : Sets.{0}) (x : sumObj X (fin 1)),
    (freePointingIsoOption.hom.app X).toFun x = (optionIso X).hom x
  finite_component : ∀ X : FintypeCat.{0},
    (finiteFreePointingIso.hom.app X).hom = 𝟙 (sumObj X.obj (fin 1))
  empty : Nat.card (freePointing.obj (fin 0)).obj = 1
  collapse_left : (freePointing.map collapse).hom (sumInl (fin 2) (fin 1) 0) =
    (freePointing.map collapse).hom (sumInl (fin 2) (fin 1) 1)
  collapse_point : (freePointing.map collapse).hom (sumInl (fin 2) (fin 1) 0) ≠
    selectedPoint (freePointing.obj (fin 1)) (0 : Fin 1)
  plan : freePointingPlan = freePointing

theorem freePointingLaws : FreePointingLaws where
  obj _ := rfl
  map _ := rfl
  map_id := freePointing.map_id
  map_comp := freePointing.map_comp
  pointed_map _ := sumInr_copair _ _
  option_left _ _ := rfl
  option_point _ := rfl
  option_natural f := freePointingIsoOption.hom.naturality f
  option_component _ _ := rfl
  finite_component _ := rfl
  empty := by
    change Nat.card (Fin 0 ⊕ Fin 1) = 1
    simp
  collapse_left := rfl
  collapse_point := Sum.inl_ne_inr
  plan := freePointingPlan_correct

/-! ## T005 -/

/-- The carrier functor and its composite with free pointing (T005). -/
structure ForgettingCompositeLaws : Prop where
  carrier_obj : ∀ P : pointedSetsCategory.{0}, pointedSetsProjectionDeclaration.obj P = P.obj
  carrier_map : ∀ {P Q : pointedSetsCategory.{0}} (f : P ⟶ Q),
    pointedSetsProjectionDeclaration.map f = f.hom
  carrier_id : ∀ P : pointedSetsCategory.{0},
    pointedSetsProjectionDeclaration.map (𝟙 P) = 𝟙 (pointedSetsProjectionDeclaration.obj P)
  carrier_comp : ∀ {P Q R : pointedSetsCategory.{0}} (f : P ⟶ Q) (g : Q ⟶ R),
    pointedSetsProjectionDeclaration.map (f ≫ g) =
      pointedSetsProjectionDeclaration.map f ≫ pointedSetsProjectionDeclaration.map g
  carrier_instance : pointedSetsProjectionDeclaration.obj (pointed (fin 3) (constantPoint 1)) =
    fin 3
  composite_obj : ∀ X : Sets.{0}, freePointingCarrier.obj X = sumObj X (fin 1)
  composite_map : ∀ {X Y : Sets.{0}} (f : X ⟶ Y),
    freePointingCarrier.map f = sumMap f (𝟙 (fin 1))
  composite_id : ∀ X : Sets.{0}, freePointingCarrier.map (𝟙 X) = 𝟙 (freePointingCarrier.obj X)
  composite_comp : ∀ {X Y Z : Sets.{0}} (f : X ⟶ Y) (g : Y ⟶ Z),
    freePointingCarrier.map (f ≫ g) = freePointingCarrier.map f ≫ freePointingCarrier.map g
  composite_empty : Nat.card (freePointingCarrier.obj (fin 0)) = 1
  plan : freePointingCarrierPlan freePointing pointedSetsProjectionDeclaration =
    freePointingCarrier

theorem forgettingCompositeLaws : ForgettingCompositeLaws where
  carrier_obj _ := rfl
  carrier_map _ := rfl
  carrier_id := pointedSetsProjectionDeclaration.map_id
  carrier_comp := pointedSetsProjectionDeclaration.map_comp
  carrier_instance := rfl
  composite_obj := freePointingCarrier_obj
  composite_map := freePointingCarrier_map
  composite_id := freePointingCarrier.map_id
  composite_comp := freePointingCarrier.map_comp
  composite_empty := freePointingLaws.empty
  plan := freePointingCarrierPlan_correct

/-! ## T006 -/

/-- The chosen product, the product of pointed sets and their bodies (T006). -/
structure ChosenProductLaws : Prop where
  pair_fst : ∀ {X Y Z : Sets.{u}} (f : Z ⟶ X) (g : Z ⟶ Y), pair f g ≫ prodFst X Y = f
  pair_snd : ∀ {X Y Z : Sets.{u}} (f : Z ⟶ X) (g : Z ⟶ Y), pair f g ≫ prodSnd X Y = g
  pair_unique : ∀ {X Y Z : Sets.{u}} (f : Z ⟶ X) (g : Z ⟶ Y) (h : Z ⟶ prodObj X Y),
    h ≫ prodFst X Y = f → h ≫ prodSnd X Y = g → h = pair f g
  map_fst : ∀ {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y'),
    prodMap f g ≫ prodFst X' Y' = prodFst X Y ≫ f
  map_snd : ∀ {X X' Y Y' : Sets.{u}} (f : X ⟶ X') (g : Y ⟶ Y'),
    prodMap f g ≫ prodSnd X' Y' = prodSnd X Y ≫ g
  map_id : ∀ X Y : Sets.{u}, prodMap (𝟙 X) (𝟙 Y) = 𝟙 (prodObj X Y)
  map_comp : ∀ {X X' X'' Y Y' Y'' : Sets.{u}} (f : X ⟶ X') (f' : X' ⟶ X'') (g : Y ⟶ Y')
    (g' : Y' ⟶ Y''), prodMap (f ≫ f') (g ≫ g') = prodMap f g ≫ prodMap f' g'
  finite : ∀ (X Y : Sets.{u}) [Finite X] [Finite Y], Finite (prodObj X Y)
  point_fst : ∀ P Q : pointedSetsCategory.{0},
    selectedPoint (pointedProduct P Q) ≫ prodFst P.obj Q.obj = selectedPoint P
  point_snd : ∀ P Q : pointedSetsCategory.{0},
    selectedPoint (pointedProduct P Q) ≫ prodSnd P.obj Q.obj = selectedPoint Q
  pointed_fst : ∀ P Q : pointedSetsCategory.{0}, (pointedFst P Q).hom = prodFst P.obj Q.obj
  pointed_snd : ∀ P Q : pointedSetsCategory.{0}, (pointedSnd P Q).hom = prodSnd P.obj Q.obj
  pointed_pair : ∀ {R P Q : pointedSetsCategory.{0}} (f : R ⟶ P) (g : R ⟶ Q),
    (pointedPair f g).hom = pair f.hom g.hom
  pointed_pair_fst : ∀ {R P Q : pointedSetsCategory.{0}} (f : R ⟶ P) (g : R ⟶ Q),
    pointedPair f g ≫ pointedFst P Q = f
  pointed_pair_snd : ∀ {R P Q : pointedSetsCategory.{0}} (f : R ⟶ P) (g : R ⟶ Q),
    pointedPair f g ≫ pointedSnd P Q = g
  pointed_pair_unique : ∀ {R P Q : pointedSetsCategory.{0}} (f : R ⟶ P) (g : R ⟶ Q)
    (h : R ⟶ pointedProduct P Q), h ≫ pointedFst P Q = f → h ≫ pointedSnd P Q = g →
      h = pointedPair f g
  pointed_map : ∀ {P P' Q Q' : pointedSetsCategory.{0}} (f : P ⟶ P') (g : Q ⟶ Q'),
    (pointedProductMap f g).hom = prodMap f.hom g.hom
  pointed_map_id : ∀ P Q : pointedSetsCategory.{0},
    pointedProductMap (𝟙 P) (𝟙 Q) = 𝟙 (pointedProduct P Q)
  pointed_map_comp : ∀ {P P' P'' Q Q' Q'' : pointedSetsCategory.{0}} (f : P ⟶ P')
    (f' : P' ⟶ P'') (g : Q ⟶ Q') (g' : Q' ⟶ Q''),
    pointedProductMap (f ≫ f') (g ≫ g') = pointedProductMap f g ≫ pointedProductMap f' g'
  separate_carrier :
    (pointedProduct (pointed (fin 2) (constantPoint 0)) (pointed (fin 2) (constantPoint 0))).obj =
      (pointedProduct (pointed (fin 2) (constantPoint 0)) (pointed (fin 2) (constantPoint 1))).obj
  separate_point :
    (pointedProduct (pointed (fin 2) (constantPoint 0)) (pointed (fin 2) (constantPoint 0))).val ≠
      (pointedProduct (pointed (fin 2) (constantPoint 0)) (pointed (fin 2) (constantPoint 1))).val
  plan_map : @prodMapPlan.{u} prodFst prodSnd pair compose = @prodMap.{u}
  plan_pointed : pointedProductPlan pair selectedPoint = pointedProduct
  plan_pointed_map : @pointedProductMapPlan = @pointedProductMap

theorem chosenProductLaws : ChosenProductLaws.{u} where
  pair_fst := pair_fst
  pair_snd := pair_snd
  pair_unique := pair_unique
  map_fst _ _ := rfl
  map_snd _ _ := rfl
  map_id := prodMap_id
  map_comp := prodMap_comp
  finite := prodObj_finite
  point_fst _ _ := rfl
  point_snd _ _ := rfl
  pointed_fst _ _ := rfl
  pointed_snd _ _ := rfl
  pointed_pair _ _ := rfl
  pointed_pair_fst _ _ := rfl
  pointed_pair_snd _ _ := rfl
  pointed_pair_unique f g h h₁ h₂ := Functor.Elements.Hom.ext
    (pair_unique f.hom g.hom h.hom (congrArg (·.hom) h₁) (congrArg (·.hom) h₂))
  pointed_map _ _ := rfl
  pointed_map_id _ _ := rfl
  pointed_map_comp _ _ _ _ := rfl
  separate_carrier := rfl
  separate_point h := by
    have h₂ := congrArg Prod.snd h
    exact absurd h₂ (by change ¬ (0 : Fin 2) = 1; decide)
  plan_map := prodMapPlan_correct
  plan_pointed := pointedProductPlan_correct
  plan_pointed_map := pointedProductMapPlan_correct

end CasCatalogue.Foundation.PublicTransportChecks
