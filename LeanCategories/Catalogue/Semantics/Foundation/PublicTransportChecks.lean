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

end CasCatalogue.Foundation.PublicTransportChecks
