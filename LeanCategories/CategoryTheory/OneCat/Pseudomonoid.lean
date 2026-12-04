/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.OperadicMatching
public import Mathlib.CategoryTheory.Monoidal.Category
public import Mathlib.CategoryTheory.Monoidal.Functor

@[expose] public section

/-!
# The categorical `E_1` case: pseudomonoids in `𝐂𝐚𝐭`

`FOUNDATIONS` `Example 11.3` takes `ℰ = 𝐂𝐚𝐭`. A binary operation is a bifunctor
`⊗ : 𝒜 × 𝒜 ⟶ 𝒜`; the two reassociation composites are not required to be equal, and an extension of
the associativity boundary is a **chosen natural isomorphism** — the associator is structure. Its
pentagon is a further property classifier, a unit object and the unitors are further structure, and
the triangle identity is a property. The operadic category obtained is the category of monoidal
categories with strong monoidal functors for the chosen morphism convention (`Rem. 65.2` fixes no
convention globally).

## Main declarations

* `catObject` — `𝐂𝐚𝐭` as an object of the ambient model `ObjCat.{u+1, u}`;
* `catSquare`, `catArity` — the arity functor `γ₂ : X ↦ (X × X, X)`;
* `binaryOpsOnCat`, `catStar`, `unitObjectOnCat` — the operation and unit classifiers as genuine
  categorical pullbacks along `γ₂` and `X ↦ (★, X)`;
* `Pseudomonoid C` — the fibre of that stack: bifunctor, unit object, associator, both unitors, with
  naturality, pentagon and triangle as data or as predicates of the chosen data;
* `Pseudomonoid.toMonoidal`, `Pseudomonoid.ofMonoidal`, and `pseudomonoidEquivMonoidal` — the
  equivalence of `Example 11.3`, with both round trips;
* `StrongMonoidalHom` with `strongMonoidalEpsIso`, `strongMonoidalMuIso` — the `1`-morphism class
  and its comparison 2-cells.
-/

namespace LeanCategories

open CategoryTheory

universe u v

/-! ## The ambient object `𝐂𝐚𝐭` and its classifiers

`ObjCat.{uObj, uHom}` is `Cat.{uHom, max uObj uHom}`. Functors between `Type u`-categories live in
`Type u`, while `Cat.{u, u}` itself is a category with objects in `Type (u+1)` and morphisms in
`Type u`, so the ambient object is `ObjCat.{u + 1, u}`. -/

/-- `𝐂𝐚𝐭` as an object of the ambient model `ObjCat.{u + 1, u}`. -/
noncomputable def catObject : ObjCat.{u + 1, u} :=
  ⟨CategoryTheory.Cat.{u, u}, inferInstance⟩

/-- The product-category morphism `(g, h)`, written with its endpoints so that a product-category
morphism is never confused with the pair of its objects. -/
abbrev prodMap {C : Type u} [Category.{v} C] {A B X Y : C} (g : A ⟶ B) (h : X ⟶ Y) :
    (A, X) ⟶ (B, Y) := (g, h)

/-- Every morphism of a product category is the pair of its components. -/
theorem prodMap_eta {C : Type u} [Category.{v} C] {P Q : C × C} (m : P ⟶ Q) :
    prodMap m.1 m.2 = m := Prod.hom_ext rfl rfl

/-- `prodMap` of two identities is an identity. -/
theorem prodMap_id {C : Type u} [Category.{v} C] (X Y : C) :
    prodMap (𝟙 X) (𝟙 Y) = 𝟙 (X, Y) := Prod.hom_ext rfl rfl

/-- `prodMap` composes componentwise. -/
theorem prodMap_comp {C : Type u} [Category.{v} C] {A B X Y A' X' : C}
    (g : A ⟶ B) (h : X ⟶ Y) (g' : B ⟶ A') (h' : Y ⟶ X') :
    prodMap g h ≫ prodMap g' h' = prodMap (g ≫ g') (h ≫ h') := Prod.hom_ext rfl rfl

/-- The square functor `X ↦ X × X` on `𝐂𝐚𝐭`. -/
noncomputable def catSquare : CategoryTheory.Cat.{u, u} ⥤ CategoryTheory.Cat.{u, u} where
  obj X := Cat.of (↥X × ↥X)
  map f := (CategoryTheory.Functor.prod f.toFunctor f.toFunctor).toCatHom
  map_id X := by
    apply CategoryTheory.Cat.ext
    refine CategoryTheory.Functor.ext (fun Y => rfl) ?_
    intro Y Z h
    simp
  map_comp f g := by
    apply CategoryTheory.Cat.ext
    refine CategoryTheory.Functor.ext (fun Y => rfl) ?_
    intro Y Z h
    simp

/-- **The arity functor `γ₂` of `Def. 8.1` at `ℰ = 𝐂𝐚𝐭`**: `X ↦ (X × X, X)`. -/
noncomputable def catArity : catObject ⟶ productObj catObject catObject :=
  (Functor.prod' catSquare (𝟭 CategoryTheory.Cat.{u, u})).toCatHom

/-- **`Op_2(𝐂𝐚𝐭)`**: the operation classifier of `Example 11.3`, the categorical pullback of the
arrow object of `𝐂𝐚𝐭` along `γ₂`. -/
noncomputable def binaryOpsOnCat : Classifier catObject :=
  (Classifier.reindex catArity (arrowClassifier catObject)).asClassifier

/-- The terminal category `★`. -/
noncomputable def catPoint : CategoryTheory.Cat.{u, u} :=
  Cat.of (CategoryTheory.Discrete PUnit)

/-- The constant functor at the terminal category, `X ↦ ★`. -/
noncomputable def catStar : CategoryTheory.Cat.{u, u} ⥤ CategoryTheory.Cat.{u, u} where
  obj _ := catPoint
  map _ := 𝟙 catPoint
  map_id _ := rfl
  map_comp _ _ := by simp

/-- **The unit-object classifier of `Example 11.3`**: the arrow object of `𝐂𝐚𝐭` reindexed along
`X ↦ (★, X)`, i.e. the classifier of an object of the category. -/
noncomputable def unitObjectOnCat : Classifier catObject :=
  (Classifier.reindex
    (Functor.prod' catStar (𝟭 CategoryTheory.Cat.{u, u})).toCatHom
    (arrowClassifier catObject)).asClassifier

/-! ## The pseudomonoid data of `Example 11.3` -/

/-- **The pseudomonoid data of `Example 11.3`** on a category: a bifunctor, a unit object, an
associator natural isomorphism, the two unitors, and the naturality, pentagon and triangle
conditions on them. -/
structure Pseudomonoid (C : Type u) [Category.{v} C] where
  /-- The binary operation, a bifunctor `𝒜 × 𝒜 ⟶ 𝒜`. -/
  tensor : C × C ⥤ C
  /-- The unit object. -/
  unit : C
  /-- The associator: a chosen natural isomorphism. -/
  associator : ∀ X Y Z : C,
    tensor.obj (tensor.obj (X, Y), Z) ≅ tensor.obj (X, tensor.obj (Y, Z))
  /-- The left unitor. -/
  leftUnitor : ∀ X : C, tensor.obj (unit, X) ≅ X
  /-- The right unitor. -/
  rightUnitor : ∀ X : C, tensor.obj (X, unit) ≅ X
  /-- Naturality of the associator. -/
  associator_naturality :
    ∀ {X₁ X₂ X₃ Y₁ Y₂ Y₃ : C} (f₁ : X₁ ⟶ Y₁) (f₂ : X₂ ⟶ Y₂) (f₃ : X₃ ⟶ Y₃),
      tensor.map (prodMap (tensor.map (prodMap f₁ f₂)) f₃) ≫ (associator Y₁ Y₂ Y₃).hom =
        (associator X₁ X₂ X₃).hom ≫ tensor.map (prodMap f₁ (tensor.map (prodMap f₂ f₃)))
  /-- Naturality of the left unitor. -/
  leftUnitor_naturality :
    ∀ {X Y : C} (f : X ⟶ Y),
      tensor.map (prodMap (𝟙 unit) f) ≫ (leftUnitor Y).hom = (leftUnitor X).hom ≫ f
  /-- Naturality of the right unitor: the commuting square whose first component is `f` and whose
  second is the identity of the unit object. -/
  rightUnitor_naturality :
    ∀ {X Y : C} (f : X ⟶ Y),
      tensor.map (prodMap f (𝟙 unit)) ≫ (rightUnitor Y).hom = (rightUnitor X).hom ≫ f
  /-- **The pentagon**: the two outer four-fold paths agree. -/
  pentagon : ∀ W X Y Z : C,
    tensor.map (prodMap (associator W X Y).hom (𝟙 Z)) ≫
        (associator W (tensor.obj (X, Y)) Z).hom ≫
        tensor.map (prodMap (𝟙 W) (associator X Y Z).hom) =
      (associator (tensor.obj (W, X)) Y Z).hom ≫ (associator W X (tensor.obj (Y, Z))).hom
  /-- **The triangle identity**, a property of the chosen unitors. -/
  triangle : ∀ X Y : C,
    (associator X unit Y).hom ≫ tensor.map (prodMap (𝟙 X) (leftUnitor Y).hom) =
      tensor.map (prodMap (rightUnitor X).hom (𝟙 Y))

/-- **The monoidal structure that a pseudomonoid defines**: the classifier data read as Mathlib's
monoidal structure, with the whiskerings taken from the bifunctor. -/
@[instance_reducible]
noncomputable def Pseudomonoid.toMonoidal {C : Type u} [Category.{v} C] (P : Pseudomonoid C) :
    MonoidalCategory C where
  tensorObj := fun X Y => P.tensor.obj (X, Y)
  whiskerLeft := fun (X : C) {Y₁ Y₂ : C} (f : Y₁ ⟶ Y₂) =>
    P.tensor.map (prodMap (𝟙 X) f)
  whiskerRight := fun {X₁ X₂ : C} (f : X₁ ⟶ X₂) (Y : C) =>
    P.tensor.map (prodMap f (𝟙 Y))
  tensorHom := fun {X₁ Y₁ X₂ Y₂ : C} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) =>
    P.tensor.map (prodMap f g)
  tensorUnit := P.unit
  associator := P.associator
  leftUnitor := P.leftUnitor
  rightUnitor := P.rightUnitor
  tensorHom_def := fun f g => by
    show P.tensor.map (prodMap f g) =
      P.tensor.map (prodMap f (𝟙 _)) ≫ P.tensor.map (prodMap (𝟙 _) g)
    rw [← P.tensor.map_comp, prodMap_comp, Category.comp_id, Category.id_comp]
  id_tensorHom_id := fun X₁ X₂ => by
    show P.tensor.map (prodMap (𝟙 X₁) (𝟙 X₂)) = 𝟙 _
    rw [prodMap_id]
    exact P.tensor.map_id _
  tensorHom_comp_tensorHom := fun f₁ f₂ g₁ g₂ => by
    show P.tensor.map (prodMap f₁ f₂) ≫ P.tensor.map (prodMap g₁ g₂) =
      P.tensor.map (prodMap (f₁ ≫ g₁) (f₂ ≫ g₂))
    rw [← P.tensor.map_comp]
    exact congrArg P.tensor.map (Prod.hom_ext rfl rfl)
  whiskerLeft_id := fun X Y => by
    show P.tensor.map (prodMap (𝟙 X) (𝟙 Y)) = 𝟙 _
    rw [prodMap_id]
    exact P.tensor.map_id _
  id_whiskerRight := fun X Y => by
    show P.tensor.map (prodMap (𝟙 X) (𝟙 Y)) = 𝟙 _
    rw [prodMap_id]
    exact P.tensor.map_id _
  associator_naturality := P.associator_naturality
  leftUnitor_naturality := P.leftUnitor_naturality
  rightUnitor_naturality := P.rightUnitor_naturality
  pentagon := fun W X Y Z => P.pentagon W X Y Z
  triangle := fun X Y => P.triangle X Y

/-- In a monoidal category the left whiskering is the tensor product with the identity on the
left. -/
theorem whiskerLeft_eq_tensorHom {C : Type u} [Category.{v} C] (M : MonoidalCategory C)
    (X : C) {Y₁ Y₂ : C} (f : Y₁ ⟶ Y₂) :
    M.whiskerLeft X f = M.tensorHom (𝟙 X) f := by
  rw [show M.tensorHom (𝟙 X) f = M.whiskerRight (𝟙 X) Y₁ ≫ M.whiskerLeft X f from
      M.tensorHom_def (𝟙 X) f,
    M.id_whiskerRight X Y₁]
  exact (Category.id_comp _).symm

/-- In a monoidal category the right whiskering is the tensor product with the identity on the
right. -/
theorem whiskerRight_eq_tensorHom {C : Type u} [Category.{v} C] (M : MonoidalCategory C)
    {X₁ X₂ : C} (f : X₁ ⟶ X₂) (Y : C) :
    M.whiskerRight f Y = M.tensorHom f (𝟙 Y) := by
  rw [show M.tensorHom f (𝟙 Y) = M.whiskerRight f Y ≫ M.whiskerLeft X₂ (𝟙 Y) from
      M.tensorHom_def f (𝟙 Y),
    M.whiskerLeft_id X₂ Y]
  exact (Category.comp_id _).symm

/-- **The pseudomonoid that a monoidal category defines**: the inverse construction. -/
noncomputable def Pseudomonoid.ofMonoidal {C : Type u} [Category.{v} C] (M : MonoidalCategory C) :
    Pseudomonoid C :=
  letI := M
  { tensor :=
      { obj := fun m : C × C => MonoidalCategoryStruct.tensorObj m.1 m.2
        map := fun {_ _} (f : _ ⟶ _) => MonoidalCategoryStruct.tensorHom f.1 f.2
        map_id := fun m => MonoidalCategory.id_tensorHom_id m.1 m.2
        map_comp := fun f g =>
          (MonoidalCategory.tensorHom_comp_tensorHom f.1 f.2 g.1 g.2).symm }
    unit := MonoidalCategoryStruct.tensorUnit C
    associator X Y Z := MonoidalCategoryStruct.associator X Y Z
    leftUnitor X := MonoidalCategoryStruct.leftUnitor X
    rightUnitor X := MonoidalCategoryStruct.rightUnitor X
    associator_naturality f₁ f₂ f₃ := MonoidalCategory.associator_naturality f₁ f₂ f₃
    leftUnitor_naturality f := by
      change MonoidalCategoryStruct.tensorHom (𝟙 (MonoidalCategoryStruct.tensorUnit C)) f ≫
        (MonoidalCategoryStruct.leftUnitor _).hom = _
      rw [← whiskerLeft_eq_tensorHom M]
      exact MonoidalCategory.leftUnitor_naturality f
    rightUnitor_naturality f := by
      change MonoidalCategoryStruct.tensorHom f (𝟙 (MonoidalCategoryStruct.tensorUnit C)) ≫
        (MonoidalCategoryStruct.rightUnitor _).hom = _
      rw [← whiskerRight_eq_tensorHom M]
      exact MonoidalCategory.rightUnitor_naturality f
    pentagon W X Y Z := by
      change MonoidalCategoryStruct.tensorHom
          (MonoidalCategoryStruct.associator W X Y).hom (𝟙 Z) ≫
        (MonoidalCategoryStruct.associator W
          (MonoidalCategoryStruct.tensorObj X Y) Z).hom ≫
          MonoidalCategoryStruct.tensorHom (𝟙 W)
            (MonoidalCategoryStruct.associator X Y Z).hom =
        (MonoidalCategoryStruct.associator
          (MonoidalCategoryStruct.tensorObj W X) Y Z).hom ≫
          (MonoidalCategoryStruct.associator W X
            (MonoidalCategoryStruct.tensorObj Y Z)).hom
      rw [← whiskerRight_eq_tensorHom M, ← whiskerLeft_eq_tensorHom M]
      exact MonoidalCategory.pentagon W X Y Z
    triangle X Y := by
      change (MonoidalCategoryStruct.associator X (MonoidalCategoryStruct.tensorUnit C) Y).hom ≫
        MonoidalCategoryStruct.tensorHom (𝟙 X)
          (MonoidalCategoryStruct.leftUnitor Y).hom =
        MonoidalCategoryStruct.tensorHom (MonoidalCategoryStruct.rightUnitor X).hom (𝟙 Y)
      rw [← whiskerLeft_eq_tensorHom M, ← whiskerRight_eq_tensorHom M]
      exact MonoidalCategory.triangle X Y }

/-! ## The two round trips -/

/-- Extensionality for pseudomonoid data: the five non-propositional fields determine it. Their
types depend on the tensor functor, so the associator and unitors are compared with `HEq`. -/
theorem Pseudomonoid.ext {C : Type u} [Category.{v} C] {P Q : Pseudomonoid C}
    (htensor : P.tensor = Q.tensor) (hunit : P.unit = Q.unit)
    (hassoc : ∀ X Y Z, HEq (P.associator X Y Z) (Q.associator X Y Z))
    (hlu : ∀ X, HEq (P.leftUnitor X) (Q.leftUnitor X))
    (hru : ∀ X, HEq (P.rightUnitor X) (Q.rightUnitor X)) : P = Q := by
  cases P with
  | mk tensor unit assoc lu ru an ln rn pent tri =>
    cases Q with
    | mk tensor' unit' assoc' lu' ru' an' ln' rn' pent' tri' =>
      subst htensor
      subst hunit
      have ha : assoc = assoc' := by
        funext X Y Z
        exact eq_of_heq (hassoc X Y Z)
      subst ha
      have hl : lu = lu' := by
        funext X
        exact eq_of_heq (hlu X)
      subst hl
      have hr : ru = ru' := by
        funext X
        exact eq_of_heq (hru X)
      subst hr
      rfl

/-- Extensionality for a monoidal structure: the tensor product on objects, its action on morphisms,
the unit object, the associator and both unitors determine the structure. Dependent fields are
compared with `HEq`, and recovered as equalities after substituting `hObj` and `hUnit`. -/
theorem monoidalCategory_ext {C : Type u} [Category.{v} C] {M N : MonoidalCategory C}
    (hObj : M.tensorObj = N.tensorObj)
    (hwL : ∀ (X : C) {Y₁ Y₂ : C} (f : Y₁ ⟶ Y₂),
      HEq (M.whiskerLeft X f) (N.whiskerLeft X f))
    (hwR : ∀ {X₁ X₂ : C} (f : X₁ ⟶ X₂) (Y : C),
      HEq (M.whiskerRight f Y) (N.whiskerRight f Y))
    (hHom : ∀ {X₁ Y₁ X₂ Y₂ : C} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂),
      HEq (M.tensorHom f g) (N.tensorHom f g))
    (hUnit : M.tensorUnit = N.tensorUnit)
    (hAssoc : ∀ X Y Z, HEq (M.associator X Y Z) (N.associator X Y Z))
    (hlu : ∀ X, HEq (M.leftUnitor X) (N.leftUnitor X))
    (hru : ∀ X, HEq (M.rightUnitor X) (N.rightUnitor X)) : M = N := by
  cases M
  rename_i sM a₁ a₂ a₃ a₄ a₅ a₆ a₇ a₈ a₉ a₁₀
  cases N
  rename_i sN b₁ b₂ b₃ b₄ b₅ b₆ b₇ b₈ b₉ b₁₀
  cases sM with
  | mk tObjM wLM wRM tHomM tUnitM assocM luM ruM =>
    cases sN with
    | mk tObjN wLN wRN tHomN tUnitN assocN luN ruN =>
      subst hObj
      subst hUnit
      congr
      · funext X Y₁ Y₂ f
        exact eq_of_heq (hwL X f)
      · funext X₁ X₂ f Y
        exact eq_of_heq (hwR f Y)
      · funext X₁ Y₁ X₂ Y₂ f g
        exact eq_of_heq (hHom f g)
      · funext X Y Z
        exact eq_of_heq (hAssoc X Y Z)
      · funext X
        exact eq_of_heq (hlu X)
      · funext X
        exact eq_of_heq (hru X)
set_option backward.isDefEq.respectTransparency false in
/-- **The round trip on the pseudomonoid side**. -/
theorem Pseudomonoid.ofMonoidal_toMonoidal {C : Type u} [Category.{v} C]
    (P : Pseudomonoid C) :
    Pseudomonoid.ofMonoidal (Pseudomonoid.toMonoidal P) = P := by
  apply Pseudomonoid.ext
  · refine CategoryTheory.Functor.ext (fun m => ?_) ?_
    · obtain ⟨a, b⟩ := m
      rfl
    · intro X Y f
      dsimp [Pseudomonoid.ofMonoidal, Pseudomonoid.toMonoidal]
      simp only [Category.id_comp, Category.comp_id]
      change P.tensor.map (prodMap f.1 f.2) = P.tensor.map f
      rw [prodMap_eta f]
  · rfl
  · intro X Y Z
    rfl
  · intro X
    rfl
  · intro X
    rfl

set_option backward.isDefEq.respectTransparency false in
/-- **The round trip on the monoidal side**. -/
theorem Pseudomonoid.toMonoidal_ofMonoidal {C : Type u} [Category.{v} C]
    (M : MonoidalCategory C) :
    Pseudomonoid.toMonoidal (Pseudomonoid.ofMonoidal M) = M := by
  apply monoidalCategory_ext
  · rfl
  · intro X Y₁ Y₂ f
    exact heq_of_eq (whiskerLeft_eq_tensorHom M X f).symm
  · intro X₁ X₂ f Y
    exact heq_of_eq (whiskerRight_eq_tensorHom M f Y).symm
  · intro X₁ Y₁ X₂ Y₂ f g
    rfl
  · rfl
  · intro X Y Z
    rfl
  · intro X
    rfl
  · intro X
    rfl

/-- **`Example 11.3`'s equivalence**: pseudomonoid data on a category is the monoidal structure on
it, by two explicit constructions that are inverse to each other. -/
noncomputable def pseudomonoidEquivMonoidal (C : Type u) [Category.{v} C] :
    Pseudomonoid C ≃ MonoidalCategory C where
  toFun := Pseudomonoid.toMonoidal
  invFun := Pseudomonoid.ofMonoidal
  left_inv P := Pseudomonoid.ofMonoidal_toMonoidal P
  right_inv M := Pseudomonoid.toMonoidal_ofMonoidal M

/-! ## The `1`-morphisms and their comparison 2-cells -/

/-- **The `1`-morphism class of `Ex. 11.3` and `Rem. 65.2`**: a functor carrying the comparison
isomorphisms of a strong monoidal functor. -/
abbrev StrongMonoidalHom {C : Type u} {D : Type u} [Category.{v} C] [Category.{v} D]
    [MonoidalCategory C] [MonoidalCategory D] (F : C ⥤ D) := Functor.Monoidal F

/-- The unit comparison 2-cell of a strong monoidal `1`-morphism: `𝟙_ D ≅ F.obj (𝟙_ C)`. -/
noncomputable def strongMonoidalEpsIso {C D : Type u} [Category.{v} C] [Category.{v} D]
    [MonoidalCategory C] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal] :
    MonoidalCategoryStruct.tensorUnit D ≅
      F.obj (MonoidalCategoryStruct.tensorUnit C) :=
  Functor.Monoidal.εIso F

/-- The tensor comparison 2-cell of a strong monoidal `1`-morphism:
`F.obj X ⊗ F.obj Y ≅ F.obj (X ⊗ Y)`. -/
noncomputable def strongMonoidalMuIso {C D : Type u} [Category.{v} C] [Category.{v} D]
    [MonoidalCategory C] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal] (X Y : C) :
    MonoidalCategoryStruct.tensorObj (F.obj X) (F.obj Y) ≅
      F.obj (MonoidalCategoryStruct.tensorObj X Y) :=
  Functor.Monoidal.μIso F X Y

/-- The unit comparison's hom is the owner's `Functor.LaxMonoidal.ε`. -/
theorem strongMonoidalEpsIso_hom {C D : Type u} [Category.{v} C] [Category.{v} D]
    [MonoidalCategory C] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal] :
    (strongMonoidalEpsIso F).hom = Functor.LaxMonoidal.ε F := rfl

/-- The unit comparison's inverse is the owner's `Functor.OplaxMonoidal.η`. -/
theorem strongMonoidalEpsIso_inv {C D : Type u} [Category.{v} C] [Category.{v} D]
    [MonoidalCategory C] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal] :
    (strongMonoidalEpsIso F).inv = Functor.OplaxMonoidal.η F := rfl

/-- The tensor comparison's inverse is the owner's `Functor.OplaxMonoidal.δ`. -/
theorem strongMonoidalMuIso_inv {C D : Type u} [Category.{v} C] [Category.{v} D]
    [MonoidalCategory C] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal] (X Y : C) :
    (strongMonoidalMuIso F X Y).inv = Functor.OplaxMonoidal.δ F X Y := rfl

/-- The tensor comparison 2-cell's hom is the lax comparison `μ`. -/
theorem strongMonoidalMuIso_hom {C D : Type u} [Category.{v} C] [Category.{v} D]
    [MonoidalCategory C] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal] (X Y : C) :
    (strongMonoidalMuIso F X Y).hom = Functor.LaxMonoidal.μ F X Y := rfl

/-- The identity functor is a strong monoidal `1`-morphism. -/
@[instance_reducible]
noncomputable def strongMonoidal_id {C : Type u} [Category.{v} C] [MonoidalCategory C] :
    (𝟭 C).Monoidal := inferInstance

/-- Strong monoidal `1`-morphisms are closed under composition. -/
@[instance_reducible]
noncomputable def strongMonoidal_comp {C D E : Type u} [Category.{v} C] [Category.{v} D]
    [Category.{v} E] [MonoidalCategory C] [MonoidalCategory D] [MonoidalCategory E]
    (F : C ⥤ D) (G : D ⥤ E) [F.Monoidal] [G.Monoidal] : (F ⋙ G).Monoidal := inferInstance

end LeanCategories
