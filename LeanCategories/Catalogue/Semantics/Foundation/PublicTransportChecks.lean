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

/-! ## T007 -/

/-- The three routes from the coslice under `K` to sets (T007). -/
structure ParallelRouteComparisons : Prop where
  mk_structure : ∀ {X : Sets.{0}} (q : two ⟶ X), cosliceStructure (cosliceMk q) = q
  mk_right : ∀ {X : Sets.{0}} (q : two ⟶ X), (cosliceMk q).right = X
  map_right : ∀ (c c' : cosliceTwo) (u : c.right ⟶ c'.right) (t : c.hom ≫ u = c'.hom),
    (cosliceMap c c' u t).right = u
  triangle : ∀ {c c' : cosliceTwo} (u : c ⟶ c'),
    cosliceStructure c ≫ u.right = cosliceStructure c'
  forget_obj : ∀ c : cosliceTwo, cosliceForget.obj c = c.right
  forget_map : ∀ {c c' : cosliceTwo} (u : c ⟶ c'), cosliceForget.map u = u.right
  forget_id : ∀ c : cosliceTwo, cosliceForget.map (𝟙 c) = 𝟙 c.right
  forget_comp : ∀ {c c' c'' : cosliceTwo} (u : c ⟶ c') (v : c' ⟶ c''),
    cosliceForget.map (u ≫ v) = cosliceForget.map u ≫ cosliceForget.map v
  select_obj : ∀ (j : Fin 2) (c : cosliceTwo),
    (selectPoint j).obj c = pointed c.right (twoPoint j ≫ cosliceStructure c)
  select_map : ∀ (j : Fin 2) {c c' : cosliceTwo} (u : c ⟶ c'), ((selectPoint j).map u).hom = u.right
  select_id : ∀ (j : Fin 2) (c : cosliceTwo), (selectPoint j).map (𝟙 c) = 𝟙 _
  select_comp : ∀ (j : Fin 2) {c c' c'' : cosliceTwo} (u : c ⟶ c') (v : c' ⟶ c''),
    (selectPoint j).map (u ≫ v) = (selectPoint j).map u ≫ (selectPoint j).map v
  point_zero : twoPoint 0 = sumInl (fin 1) (fin 1)
  point_one : twoPoint 1 = sumInr (fin 1) (fin 1)
  routes : ∀ j : Fin 2, selectPoint j ⋙ pointedSetsProjectionDeclaration = cosliceForget
  cell0_app : ∀ c : cosliceTwo, cosliceCell0.hom.app c = 𝟙 c.right
  cell1_app : ∀ c : cosliceTwo, cosliceCell1.hom.app c = 𝟙 c.right
  cell01_app : ∀ c : cosliceTwo, cosliceCell01.hom.app c = 𝟙 c.right
  cell0_natural : ∀ {c c' : cosliceTwo} (u : c ⟶ c'),
    cosliceForget.map u ≫ cosliceCell0.hom.app c' =
      cosliceCell0.hom.app c ≫ (selectPoint0 ⋙ pointedSetsProjectionDeclaration).map u
  cell1_natural : ∀ {c c' : cosliceTwo} (u : c ⟶ c'),
    cosliceForget.map u ≫ cosliceCell1.hom.app c' =
      cosliceCell1.hom.app c ≫ (selectPoint1 ⋙ pointedSetsProjectionDeclaration).map u
  cell01_natural : ∀ {c c' : cosliceTwo} (u : c ⟶ c'),
    (selectPoint0 ⋙ pointedSetsProjectionDeclaration).map u ≫ cosliceCell01.hom.app c' =
      cosliceCell01.hom.app c ≫ (selectPoint1 ⋙ pointedSetsProjectionDeclaration).map u
  cell0_invertible : cosliceCell0.hom ≫ cosliceCell0.inv = 𝟙 _ ∧
    cosliceCell0.inv ≫ cosliceCell0.hom = 𝟙 _
  cell1_invertible : cosliceCell1.hom ≫ cosliceCell1.inv = 𝟙 _ ∧
    cosliceCell1.inv ≫ cosliceCell1.hom = 𝟙 _
  cell01_invertible : cosliceCell01.hom ≫ cosliceCell01.inv = 𝟙 _ ∧
    cosliceCell01.inv ≫ cosliceCell01.hom = 𝟙 _
  coherent : cosliceCell0 ≪≫ cosliceCell01 = cosliceCell1
  points_differ :
    selectedPoint (selectPoint0.obj (cosliceMk (𝟙 two))) ≠
      selectedPoint (selectPoint1.obj (cosliceMk (𝟙 two)))
  select_ne : selectPoint0 ≠ selectPoint1
  selectPoint_not_iso : IsEmpty (selectPoint0 ≅ selectPoint1)
  finite_selectPoint_not_iso :
    IsEmpty (ObjectProperty.ι _ ⋙ selectPoint0 ≅
      (ObjectProperty.ι _ : FiniteCosliceTwo ⥤ cosliceTwo) ⋙ selectPoint1)
  components : (∀ c, cosliceComponent0 c = 𝟙 c.right) ∧ (∀ c, cosliceComponent1 c = 𝟙 c.right) ∧
    ∀ c, cosliceComponent01 c = 𝟙 c.right
  plan_point_0 : selectPoint0Plan = selectPoint0
  plan_point_1 : selectPoint1Plan = selectPoint1
  plan_component_0 : cosliceComponent0Plan identity = cosliceComponent0
  plan_component_1 : cosliceComponent1Plan identity = cosliceComponent1
  plan_component_01 : cosliceComponent01Plan identity = cosliceComponent01

theorem parallelRouteComparisons : ParallelRouteComparisons where
  mk_structure _ := rfl
  mk_right _ := rfl
  map_right _ _ _ _ := rfl
  triangle u := Under.w u
  forget_obj _ := rfl
  forget_map _ := rfl
  forget_id c := cosliceForget.map_id c
  forget_comp u v := cosliceForget.map_comp u v
  select_obj _ _ := rfl
  select_map _ _ _ _ := rfl
  select_id j c := (selectPoint j).map_id c
  select_comp j _ _ _ u v := (selectPoint j).map_comp u v
  point_zero := rfl
  point_one := rfl
  routes := selectPoint_forget
  cell0_app _ := rfl
  cell1_app _ := rfl
  cell01_app _ := rfl
  cell0_natural u := cosliceCell0.hom.naturality u
  cell1_natural u := cosliceCell1.hom.naturality u
  cell01_natural u := cosliceCell01.hom.naturality u
  cell0_invertible := ⟨cosliceCell0.hom_inv_id, cosliceCell0.inv_hom_id⟩
  cell1_invertible := ⟨cosliceCell1.hom_inv_id, cosliceCell1.inv_hom_id⟩
  cell01_invertible := ⟨cosliceCell01.hom_inv_id, cosliceCell01.inv_hom_id⟩
  coherent := cosliceCell_coherent
  points_differ h := by
    have h₂ := congrArg (fun f => f (0 : Fin 1)) h
    change (Sum.inl 0 : Fin 1 ⊕ Fin 1) = Sum.inr 0 at h₂
    exact Sum.inl_ne_inr h₂
  select_ne := selectPoint_ne
  selectPoint_not_iso := selectPoint_not_iso
  finite_selectPoint_not_iso := finiteSelectPoint_not_iso
  components := ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl⟩
  plan_point_0 := selectPoint0Plan_correct
  plan_point_1 := selectPoint1Plan_correct
  plan_component_0 := cosliceComponent0Plan_correct
  plan_component_1 := cosliceComponent1Plan_correct
  plan_component_01 := cosliceComponent01Plan_correct

/-! ## T008 -/

/-- The constant map `0` of `Fin 2`. -/
def constantZero : fin 2 ⟶ fin 2 := TypeCat.ofHom fun _ => 0

/-- The set `X = S(K,1)` of the example of T007. -/
abbrev exampleSet : Sets.{0} := sumObj two (fin 1)

/-- The map `q = i_L : K ⟶ X`. -/
abbrev exampleMap : two ⟶ exampleSet := sumInl two (fin 1)

/-- The point `z = i_R` of `X`. -/
abbrev examplePoint : fin 1 ⟶ exampleSet := sumInr two (fin 1)

/-- The endomorphism `e = [q, q ∘ k₀]` of `X`. -/
abbrev exampleEndo : exampleSet ⟶ exampleSet := copair exampleMap (twoPoint 0 ≫ exampleMap)

/-- Missing inputs and equal endpoints (T008). -/
structure DomainAndIdentityControls : Prop where
  no_point_of_every_finite_set : IsEmpty (∀ X : FintypeCat.{0}, FintypeCat.of (Fin 1) ⟶ X)
  no_pointing_of_sets :
    IsEmpty {F : Sets.{0} ⥤ pointedSetsCategory.{0} //
      F ⋙ pointedSetsProjectionDeclaration = 𝟭 Sets.{0}}
  selected_point_supplies : ∀ P : pointedSetsCategory.{0}, pointed P.obj (selectedPoint P) = P
  points_differ :
    selectedPoint (pointed (fin 2) (constantPoint 0)) ≠
      selectedPoint (pointed (fin 2) (constantPoint 1))
  not_pointed : ∀ g : pointed (fin 2) (constantPoint 0) ⟶ pointed (fin 2) (constantPoint 1),
    g.hom ≠ identity (fin 2)
  equal_source :
    setsArrowSource (setsArrowMk (identity (fin 2))) = setsArrowSource (setsArrowMk constantZero)
  equal_target :
    setsArrowTarget (setsArrowMk (identity (fin 2))) = setsArrowTarget (setsArrowMk constantZero)
  identity_ne_constant : identity (fin 2) ≠ constantZero
  example_points_01 : twoPoint 0 ≫ exampleMap ≠ twoPoint 1 ≫ exampleMap
  example_points_0z : twoPoint 0 ≫ exampleMap ≠ examplePoint
  example_points_1z : twoPoint 1 ≫ exampleMap ≠ examplePoint
  example_fix : exampleMap ≫ exampleEndo = exampleMap
  example_move : examplePoint ≫ exampleEndo = twoPoint 0 ≫ exampleMap
  incl_full : FintypeCat.incl.{0}.Full
  incl_faithful : FintypeCat.incl.{0}.Faithful
  numbering : ∀ n : ℕ, List.ofFn (fun i : fin n => (i : ℕ)) = List.range n
  plan_cardinality : finiteCardinalityPlan.{u} setsCardinality = finiteCardinality

theorem domainAndIdentityControls : DomainAndIdentityControls.{u} where
  no_point_of_every_finite_set := no_point_of_every_finite_set
  no_pointing_of_sets := ⟨fun ⟨F, h⟩ => by
    have e : (F.obj (fin 0)).obj = fin 0 := Functor.congr_obj h (fin 0)
    exact (cast e (F.obj (fin 0)).val : Fin 0).elim0⟩
  selected_point_supplies _ := rfl
  points_differ h := by
    have h₂ := congrArg (fun f => f (0 : Fin 1)) h
    exact absurd h₂ (by change ¬ (0 : Fin 2) = 1; decide)
  not_pointed g h := by
    have v := g.map_val
    rw [h] at v
    exact absurd v (by change ¬ (0 : Fin 2) = 1; decide)
  equal_source := rfl
  equal_target := rfl
  identity_ne_constant h := by
    have h₂ := congrArg (fun f => f (1 : Fin 2)) h
    exact absurd h₂ (by change ¬ (1 : Fin 2) = 0; decide)
  example_points_01 h := by
    have h₂ := congrArg (fun f => f (0 : Fin 1)) h
    change (Sum.inl (Sum.inl 0) : (Fin 1 ⊕ Fin 1) ⊕ Fin 1) = Sum.inl (Sum.inr 0) at h₂
    simp at h₂
  example_points_0z h := by
    have h₂ := congrArg (fun f => f (0 : Fin 1)) h
    change (Sum.inl (Sum.inl 0) : (Fin 1 ⊕ Fin 1) ⊕ Fin 1) = Sum.inr 0 at h₂
    simp at h₂
  example_points_1z h := by
    have h₂ := congrArg (fun f => f (0 : Fin 1)) h
    change (Sum.inl (Sum.inr 0) : (Fin 1 ⊕ Fin 1) ⊕ Fin 1) = Sum.inr 0 at h₂
    simp at h₂
  example_fix := rfl
  example_move := rfl
  incl_full := inferInstance
  incl_faithful := inferInstance
  numbering n := List.ext_get (by simp) (by simp)
  plan_cardinality := finiteCardinalityPlan_correct

/-! ## T025 -/

/-- The exchange of `0` and `1` on `Fin 2`. -/
def exchange : fin 2 ⟶ fin 2 := TypeCat.ofHom (Equiv.swap 0 1)

theorem exchange_exchange : exchange ≫ exchange = 𝟙 (fin 2) := by
  ext x
  fin_cases x <;> rfl

/-- The exchange, with itself as inverse, as a morphism of `Core(Sets)`. -/
def exchangeCore : Core.mk (fin 2) ⟶ Core.mk (fin 2) :=
  coreMk (fin 2) (fin 2) exchange exchange exchange_exchange exchange_exchange

/-- The exchange as a morphism of `Core(FiniteSets)`. -/
def exchangeFinite : (Core.mk (FintypeCat.of (Fin 2)) : coreFiniteSetsCategory.{0}) ⟶
    Core.mk (FintypeCat.of (Fin 2)) :=
  CoreHom.mk (FintypeCat.equivEquivIso (Equiv.swap 0 1))

/-- The map from the empty set to the one-element set. -/
def emptyMap : fin 0 ⟶ fin 1 := TypeCat.ofHom Fin.elim0

/-- Isomorphisms of sets given by two maps, and their cardinality law (T025). -/
structure CoreMaps : Prop where
  forward_mk : ∀ (A B : Sets.{u}) (f : A ⟶ B) (g : B ⟶ A) (left : f ≫ g = 𝟙 A)
    (right : g ≫ f = 𝟙 B), coreForward (coreMk A B f g left right) = f
  backward_mk : ∀ (A B : Sets.{u}) (f : A ⟶ B) (g : B ⟶ A) (left : f ≫ g = 𝟙 A)
    (right : g ≫ f = 𝟙 B), coreBackward (coreMk A B f g left right) = g
  eta : ∀ {A B : Sets.{u}} (e : Core.mk A ⟶ Core.mk B),
    e = coreMk A B (coreForward e) (coreBackward e) (coreForward_backward e)
      (coreBackward_forward e)
  ext : ∀ {A B : Sets.{u}} (e e' : Core.mk A ⟶ Core.mk B), coreForward e = coreForward e' → e = e'
  comp_forward : ∀ {A B C : Sets.{u}} (f : A ⟶ B) (g : B ⟶ A) (left : f ≫ g = 𝟙 A)
    (right : g ≫ f = 𝟙 B) (f' : B ⟶ C) (g' : C ⟶ B) (left' : f' ≫ g' = 𝟙 B)
    (right' : g' ≫ f' = 𝟙 C),
    coreForward (coreMk A B f g left right ≫ coreMk B C f' g' left' right') = f ≫ f'
  comp_backward : ∀ {A B C : Sets.{u}} (f : A ⟶ B) (g : B ⟶ A) (left : f ≫ g = 𝟙 A)
    (right : g ≫ f = 𝟙 B) (f' : B ⟶ C) (g' : C ⟶ B) (left' : f' ≫ g' = 𝟙 B)
    (right' : g' ≫ f' = 𝟙 C),
    coreBackward (coreMk A B f g left right ≫ coreMk B C f' g' left' right') = g' ≫ g
  inverse : ∀ (A B : Sets.{u}) (f : A ⟶ B) (g : B ⟶ A) (left : f ≫ g = 𝟙 A)
    (right : g ≫ f = 𝟙 B), Groupoid.inv (coreMk A B f g left right) = coreMk B A g f right left
  cardinal_eq : ∀ {A B : Sets.{u}}, (Core.mk A ⟶ Core.mk B) → Cardinal.mk A = Cardinal.mk B
  cardinality_map : ∀ {A B : Sets.{u}} (e : Core.mk A ⟶ Core.mk B),
    setsCardinality.map e = eqToHom (congrArg Discrete.mk (cardinal_eq_of_coreHom e))
  exchange_ne_identity : exchangeCore ≠ 𝟙 (Core.mk (fin 2))
  exchange_finite : coreForward ((Constructors.coreMap FintypeCat.incl).map exchangeFinite) =
    coreForward exchangeCore
  exchange_cardinality : finiteCardinality.map exchangeFinite = 𝟙 _
  constant_not_forward : ∀ e : Core.mk (fin 2) ⟶ Core.mk (fin 2), coreForward e ≠ constantZero
  empty_map_cardinals : Cardinal.mk (fin 0) ≠ Cardinal.mk (fin 1)
  no_cardinality_on_maps : ∀ F : Sets.{0} ⥤ cardinalsCategory.{0},
    (∀ X : Sets.{0}, F.obj X = ⟨Cardinal.mk X⟩) → False

theorem coreMaps : CoreMaps.{u} where
  forward_mk _ _ _ _ _ _ := rfl
  backward_mk _ _ _ _ _ _ := rfl
  eta _ := rfl
  ext _ _ h := Core.hom_ext h
  comp_forward _ _ _ _ _ _ _ _ := rfl
  comp_backward _ _ _ _ _ _ _ _ := rfl
  inverse _ _ _ _ _ _ := rfl
  cardinal_eq e := cardinal_eq_of_coreHom e
  cardinality_map _ := rfl
  exchange_ne_identity h := by
    have h₂ := congrArg (fun e => coreForward e (0 : Fin 2)) h
    exact absurd h₂ (by change ¬ (1 : Fin 2) = 0; decide)
  exchange_finite := rfl
  exchange_cardinality := rfl
  constant_not_forward e h := by
    have h₀ := congrArg (fun φ => φ (0 : Fin 2)) (coreForward_backward e)
    have h₁ := congrArg (fun φ => φ (1 : Fin 2)) (coreForward_backward e)
    change coreBackward e (coreForward e 0) = 0 at h₀
    change coreBackward e (coreForward e 1) = 1 at h₁
    rw [h] at h₀ h₁
    exact absurd (h₀.symm.trans h₁) (by change ¬ (0 : Fin 2) = 1; decide)
  empty_map_cardinals h := by
    rw [mk_fin, mk_fin] at h
    exact absurd (Nat.cast_injective h) (by decide)
  no_cardinality_on_maps F hF := by
    have h := Discrete.eq_of_hom (F.map emptyMap)
    rw [hF, hF] at h
    change Cardinal.mk (Fin 0) = Cardinal.mk (Fin 1) at h
    rw [mk_fin, mk_fin] at h
    exact absurd (Nat.cast_injective h) (by decide)

/-! ## T011 -/

/-- The initial publication of feature 010: the eight checks of T001 to T008, the check of
`coreMaps`, and the equation `plan = target` of each of the twelve published bodies.

Some statements of these checks assert only existence or impossibility, not an operation
that can be computed: `finiteCardinalEquiv` is an equivalence whose existence is a law,
`selectPoint_not_iso` says that the two point functors of `cosliceTwo` are not naturally
isomorphic, and `no_point_of_every_finite_set` says that no choice of a point is natural in
every finite set. They are laws, and a consumer reads them as such. -/
structure InitialPublication : Prop where
  publicFiniteInputs : PublicFiniteInputs.{u, v}
  chosenCoproductLaws : ChosenCoproductLaws.{u}
  pointedConstructors : PointedConstructors
  freePointingLaws : FreePointingLaws
  forgettingCompositeLaws : ForgettingCompositeLaws
  chosenProductLaws : ChosenProductLaws.{u}
  parallelRouteComparisons : ParallelRouteComparisons
  domainAndIdentityControls : DomainAndIdentityControls.{u}
  coreMaps : CoreMaps.{u}
  sumMap_plan : @sumMapPlan.{u} sumInl sumInr copair compose = @sumMap.{u}
  freePointing_plan : freePointingPlan = freePointing
  freePointingCarrier_plan :
    freePointingCarrierPlan freePointing pointedSetsProjectionDeclaration = freePointingCarrier
  prodMap_plan : @prodMapPlan.{u} prodFst prodSnd pair compose = @prodMap.{u}
  pointedProduct_plan : pointedProductPlan pair selectedPoint = pointedProduct
  pointedProductMap_plan : @pointedProductMapPlan = @pointedProductMap
  selectPoint0_plan : selectPoint0Plan = selectPoint0
  selectPoint1_plan : selectPoint1Plan = selectPoint1
  cosliceComponent0_plan : cosliceComponent0Plan identity = cosliceComponent0
  cosliceComponent1_plan : cosliceComponent1Plan identity = cosliceComponent1
  cosliceComponent01_plan : cosliceComponent01Plan identity = cosliceComponent01
  finiteCardinality_plan : finiteCardinalityPlan.{u} setsCardinality = finiteCardinality

theorem initialPublication : InitialPublication.{u, v} where
  publicFiniteInputs := publicFiniteInputs
  chosenCoproductLaws := chosenCoproductLaws
  pointedConstructors := pointedConstructors
  freePointingLaws := freePointingLaws
  forgettingCompositeLaws := forgettingCompositeLaws
  chosenProductLaws := chosenProductLaws
  parallelRouteComparisons := parallelRouteComparisons
  domainAndIdentityControls := domainAndIdentityControls
  coreMaps := coreMaps
  sumMap_plan := sumMapPlan_correct
  freePointing_plan := freePointingPlan_correct
  freePointingCarrier_plan := freePointingCarrierPlan_correct
  prodMap_plan := prodMapPlan_correct
  pointedProduct_plan := pointedProductPlan_correct
  pointedProductMap_plan := pointedProductMapPlan_correct
  selectPoint0_plan := selectPoint0Plan_correct
  selectPoint1_plan := selectPoint1Plan_correct
  cosliceComponent0_plan := cosliceComponent0Plan_correct
  cosliceComponent1_plan := cosliceComponent1Plan_correct
  cosliceComponent01_plan := cosliceComponent01Plan_correct
  finiteCardinality_plan := finiteCardinalityPlan_correct

end CasCatalogue.Foundation.PublicTransportChecks
