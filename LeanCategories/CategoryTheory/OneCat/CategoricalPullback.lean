/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.Classifier
public import Mathlib.CategoryTheory.Equivalence
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
public import Mathlib.CategoryTheory.CatCommSq

@[expose] public section

/-!
# Categorical pullback coercions for `Cat`

Category files must never see `Cat.Hom` ↔ functor coercions. All reindexing
goes through `Classifier.reindex` here.

Mathlib path: `CategoryTheory.Limits.CategoricalPullback`.
-/

namespace LeanCategories

open CategoryTheory CategoryTheory.Limits

universe uObj uHom u v

/-- Generated data of reindexing a classifier along `F : D ⟶ C`. -/
structure Reindexed {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C) (A : Classifier C) where
  total : ObjCat.{uObj, uHom}
  baseProjection : total ⟶ D
  axiomProjection : total ⟶ A.total
  /-- Underlying 2-commutative square on functors. -/
  square :
    CatCommSq
      baseProjection.toFunctor
      axiomProjection.toFunctor
      F.toFunctor
      A.forget.toFunctor

/-- View a reindexing as a classifier on the domain. -/
def Reindexed.asClassifier {C D : ObjCat.{uObj, uHom}} {F : D ⟶ C} {A : Classifier C}
    (R : Reindexed F A) : Classifier D :=
  ⟨R.total, R.baseProjection⟩

/-- Uniform reindex: `F^* A := D ×_C C.A → D`, via Mathlib's categorical pullback. -/
noncomputable def Classifier.reindex {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C)
    (A : Classifier C) : Reindexed F A :=
  let P := CategoricalPullback F.toFunctor A.forget.toFunctor
  { total := Cat.of P
    baseProjection := (CategoricalPullback.π₁ F.toFunctor A.forget.toFunctor).toCatHom
    axiomProjection := (CategoricalPullback.π₂ F.toFunctor A.forget.toFunctor).toCatHom
    square := CategoricalPullback.catCommSq F.toFunctor A.forget.toFunctor }

/-! ## Squares of classifiers

`data-model.md`'s `ClassifierSquare`: a square of classifying 1-morphisms together with its 2-cell.
The 2-cell is the record's own data (`FR-003`, `Def. 7.1`, `Conv. 64.2`); a proposition that some
comparison exists is not a comparison and is not a field here. -/

/-- A square of classifiers: `A'` over `D` is compared with `A` over `C` by a functor on the hosts
and a functor on the classifying totals, together with the 2-cell
`total ⋙ forget = forget' ⋙ base`. -/
structure ClassifierSquare {C D : ObjCat.{uObj, uHom}} (A : Classifier C) (A' : Classifier D) where
  /-- The functor on the hosts. -/
  base : D ⟶ C
  /-- The functor on the classifying totals. -/
  total : A'.total ⟶ A.total
  /-- The 2-cell of the square: `total ⋙ forget ≅ forget' ⋙ base`. -/
  iso : CatCommSq total.toFunctor A'.forget.toFunctor A.forget.toFunctor base.toFunctor

namespace ClassifierSquare

variable {B C D : ObjCat.{uObj, uHom}}

/-- The 2-cell that a square carries: `total ⋙ forget ≅ forget' ⋙ base`. -/
abbrev twoCell {A : Classifier C} {A' : Classifier D} (S : ClassifierSquare A A') :
    S.total.toFunctor ⋙ A.forget.toFunctor ≅ A'.forget.toFunctor ⋙ S.base.toFunctor :=
  S.iso.iso

/-- The identity square of a classifier. -/
def id (A : Classifier C) : ClassifierSquare A A where
  base := 𝟙 C
  total := 𝟙 A.total
  iso := CatCommSq.hId (L := A.forget.toFunctor)

/-- The pasted 2-cell of two squares: the second square's 2-cell whiskered on the left, then the
first's whiskered on the right, with the associators that make the composite natural. -/
def pastingHom {A : Classifier B} {A' : Classifier C} {A'' : Classifier D}
    (S₁ : ClassifierSquare A A') (S₂ : ClassifierSquare A' A'') :
    ((S₂.total.toFunctor ⋙ S₁.total.toFunctor) ⋙ A.forget.toFunctor) ⟶
      (A''.forget.toFunctor ⋙ (S₂.base.toFunctor ⋙ S₁.base.toFunctor)) :=
  (Functor.associator _ _ _).hom ≫
    Functor.whiskerLeft S₂.total.toFunctor S₁.twoCell.hom ≫
    (Functor.associator _ _ _).inv ≫
    Functor.whiskerRight S₂.twoCell.hom S₁.base.toFunctor ≫
    (Functor.associator _ _ _).hom

/-- Composition of squares, over the composite base, with the pasted 2-cell. -/
def comp {A : Classifier B} {A' : Classifier C} {A'' : Classifier D}
    (S₁ : ClassifierSquare A A') (S₂ : ClassifierSquare A' A'') : ClassifierSquare A A'' where
  base := S₂.base ≫ S₁.base
  total := S₂.total ≫ S₁.total
  iso := CatCommSq.hComp' S₂.iso S₁.iso

/-- The composite square's 2-cell is the pasting of its two 2-cells. -/
theorem comp_iso_hom {A : Classifier B} {A' : Classifier C} {A'' : Classifier D}
    (S₁ : ClassifierSquare A A') (S₂ : ClassifierSquare A' A'') :
    (S₁.comp S₂).twoCell.hom = pastingHom S₁ S₂ := rfl

/-- At an object, the pasted 2-cell is the two 2-cells composed. -/
theorem comp_iso_hom_app {A : Classifier B} {A' : Classifier C} {A'' : Classifier D}
    (S₁ : ClassifierSquare A A') (S₂ : ClassifierSquare A' A'') (x : A''.total) :
    (S₁.comp S₂).twoCell.hom.app x =
      S₁.twoCell.hom.app (S₂.total.toFunctor.obj x) ≫
        S₁.base.toFunctor.map (S₂.twoCell.hom.app x) := by
  rw [comp_iso_hom]
  simp only [pastingHom, NatTrans.comp_app, Functor.comp_obj, Functor.associator_hom_app,
    Functor.associator_inv_app, Functor.whiskerLeft_app, Functor.whiskerRight_app,
    Category.id_comp, Category.comp_id]
  rfl
end ClassifierSquare

namespace Reindexed

variable {C D : ObjCat.{uObj, uHom}} {F : D ⟶ C} {A : Classifier C}

/-- The square of a reindexing, as a square of classifiers. -/
def asSquare (R : Reindexed F A) : ClassifierSquare A R.asClassifier where
  base := F
  total := R.axiomProjection
  iso := ⟨R.square.iso.symm⟩

end Reindexed

/-! ## The universal property of reindexing -/

/-- **The universal property of reindexing** (`Def. 7.1`, `Conv. 64.5`), from Mathlib's
`CategoricalPullback.functorEquiv`: for every category `X`, functors `X ⥤ (reindex F A).total` are
the 2-commutative squares with apex `X` over the cospan `D --F--> C <--forget-- A.total`, with the
natural isomorphisms themselves as the 2-cells. -/
noncomputable def Classifier.reindex_universal {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C)
    (A : Classifier C) (X : Type (max uObj uHom)) [Category.{uHom} X] :
    (X ⥤ ((Classifier.reindex F A).total : Type (max uObj uHom))) ≌
      CategoricalPullback.CatCommSqOver F.toFunctor A.forget.toFunctor X :=
  CategoricalPullback.functorEquiv F.toFunctor A.forget.toFunctor X

/-- Under the universal property, a functor to the reindexed total is presented by its composites
with the two projections. -/
theorem Classifier.reindex_universal_fst {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C) (A : Classifier C)
    (X : Type (max uObj uHom)) [Category.{uHom} X]
    (J : X ⥤ ((Classifier.reindex F A).total : Type (max uObj uHom))) :
    ((Classifier.reindex_universal F A X).functor.obj J).fst =
      J ⋙ (Classifier.reindex F A).baseProjection.toFunctor := rfl

/-! ## The identity and composition equivalences of the categorical pullback

Mathlib's `CategoricalPullback` is the pseudo-pullback: its functors out of a cone are the
2-commutative squares (`functorEquiv` above). These are the two coherences of that construction —
`(𝟙)^* ≌ id` and `(G ≫ F)^* ≌ G^* F^*` — proved as equivalences of categories. They were the
content of `ForMathlib/CategoricalPullback.lean`; they live here, at the owner of the construction,
because the classifier-level theorems of `Reindex.lean` are stated in terms of them.
-/

/-- Section of `π₂` along the identity cospan. -/
@[simps!]
noncomputable def pullbackIdSection {A : Type u} {B : Type u} [Category.{v} A] [Category.{v} B]
    (G : B ⥤ A) : B ⥤ CategoricalPullback (𝟭 A) G where
  obj b := ⟨G.obj b, b, Iso.refl _⟩
  map f := ⟨G.map f, f, by cat_disch⟩

/-- Unit isomorphism for identity reindexing. -/
noncomputable def pullbackIdUnit {A : Type u} {B : Type u} [Category.{v} A] [Category.{v} B]
    (G : B ⥤ A) :
    𝟭 (CategoricalPullback (𝟭 A) G) ≅
      CategoricalPullback.π₂ (𝟭 A) G ⋙ pullbackIdSection G :=
  NatIso.ofComponents
    (fun P => CategoricalPullback.mkIso P.iso (Iso.refl _) (by
      change P.iso.hom ≫ 𝟙 _ = P.iso.hom ≫ G.map (𝟙 _)
      simp))
    (fun {P Q} f => by
      refine CategoricalPullback.hom_ext ?_ ?_
      · change f.fst ≫ Q.iso.hom = P.iso.hom ≫ G.map f.snd
        exact f.w
      · change f.snd ≫ 𝟙 _ = 𝟙 _ ≫ f.snd
        simp)

/-- Pullback along the identity ≃ domain of the second leg. -/
noncomputable def pullbackIdEquiv {A : Type u} {B : Type u} [Category.{v} A] [Category.{v} B]
    (G : B ⥤ A) : CategoricalPullback (𝟭 A) G ≌ B :=
  CategoryTheory.Equivalence.mk
    (CategoricalPullback.π₂ (𝟭 A) G)
    (pullbackIdSection G)
    (pullbackIdUnit G)
    (Iso.refl (𝟭 B))

/-- Forward pasting functor. -/
@[simps!]
noncomputable def pullbackCompFwd {A B C E : Type u}
    [Category.{v} A] [Category.{v} B] [Category.{v} C] [Category.{v} E]
    (F : B ⥤ A) (G : C ⥤ B) (H : E ⥤ A) :
    CategoricalPullback (G ⋙ F) H ⥤ CategoricalPullback G (CategoricalPullback.π₁ F H) where
  obj P := ⟨P.fst, ⟨G.obj P.fst, P.snd, P.iso⟩, Iso.refl _⟩
  map f := ⟨f.fst, ⟨G.map f.fst, f.snd, f.w⟩, by
    change G.map f.fst ≫ 𝟙 _ = 𝟙 _ ≫ G.map f.fst
    simp⟩

/-- Compatibility of backward pasting on morphisms. -/
theorem pullbackCompBwd_w {A B C E : Type u}
    [Category.{v} A] [Category.{v} B] [Category.{v} C] [Category.{v} E]
    (F : B ⥤ A) (G : C ⥤ B) (H : E ⥤ A)
    {X Y : CategoricalPullback G (CategoricalPullback.π₁ F H)} (f : X ⟶ Y) :
    (G ⋙ F).map f.fst ≫ (F.mapIso Y.iso ≪≫ Y.snd.iso).hom =
      (F.mapIso X.iso ≪≫ X.snd.iso).hom ≫ H.map f.snd.snd := by
  have w₁F : (G ⋙ F).map f.fst ≫ F.map Y.iso.hom =
      F.map X.iso.hom ≫ F.map ((CategoricalPullback.π₁ F H).map f.snd) := by
    have := congrArg F.map f.w
    simp only [Functor.map_comp, Functor.comp_map] at this ⊢
    exact this
  have w₂ := f.snd.w
  calc
    (G ⋙ F).map f.fst ≫ (F.mapIso Y.iso ≪≫ Y.snd.iso).hom
        = (G ⋙ F).map f.fst ≫ F.map Y.iso.hom ≫ Y.snd.iso.hom := rfl
    _ = ((G ⋙ F).map f.fst ≫ F.map Y.iso.hom) ≫ Y.snd.iso.hom := (Category.assoc _ _ _).symm
    _ = (F.map X.iso.hom ≫ F.map ((CategoricalPullback.π₁ F H).map f.snd)) ≫ Y.snd.iso.hom :=
          congrArg (· ≫ Y.snd.iso.hom) w₁F
    _ = F.map X.iso.hom ≫ F.map ((CategoricalPullback.π₁ F H).map f.snd) ≫ Y.snd.iso.hom :=
          Category.assoc _ _ _
    _ = F.map X.iso.hom ≫ X.snd.iso.hom ≫ H.map f.snd.snd :=
          congrArg (F.map X.iso.hom ≫ ·) w₂
    _ = (F.map X.iso.hom ≫ X.snd.iso.hom) ≫ H.map f.snd.snd := (Category.assoc _ _ _).symm
    _ = (F.mapIso X.iso ≪≫ X.snd.iso).hom ≫ H.map f.snd.snd := rfl

/-- Backward pasting functor. -/
@[simps!]
noncomputable def pullbackCompBwd {A B C E : Type u}
    [Category.{v} A] [Category.{v} B] [Category.{v} C] [Category.{v} E]
    (F : B ⥤ A) (G : C ⥤ B) (H : E ⥤ A) :
    CategoricalPullback G (CategoricalPullback.π₁ F H) ⥤ CategoricalPullback (G ⋙ F) H where
  obj Q := ⟨Q.fst, Q.snd.snd, F.mapIso Q.iso ≪≫ Q.snd.iso⟩
  map f := ⟨f.fst, f.snd.snd, pullbackCompBwd_w F G H f⟩

/-- Unit for pasting equivalence. -/
noncomputable def pullbackCompUnit {A B C E : Type u}
    [Category.{v} A] [Category.{v} B] [Category.{v} C] [Category.{v} E]
    (F : B ⥤ A) (G : C ⥤ B) (H : E ⥤ A) :
    𝟭 (CategoricalPullback (G ⋙ F) H) ≅
      pullbackCompFwd F G H ⋙ pullbackCompBwd F G H :=
  NatIso.ofComponents
    (fun P => CategoricalPullback.mkIso (Iso.refl _) (Iso.refl _) (by
      change F.map (G.map (𝟙 P.fst)) ≫ F.map (𝟙 (G.obj P.fst)) ≫ P.iso.hom =
        P.iso.hom ≫ H.map (𝟙 P.snd)
      simp only [Functor.map_id, Category.id_comp, Category.comp_id]))
    (fun {P Q} f => by
      refine CategoricalPullback.hom_ext ?_ ?_
      · change f.fst ≫ 𝟙 _ = 𝟙 _ ≫ f.fst; simp
      · change f.snd ≫ 𝟙 _ = 𝟙 _ ≫ f.snd; simp)

/-- Counit for pasting equivalence. -/
noncomputable def pullbackCompCounit {A B C E : Type u}
    [Category.{v} A] [Category.{v} B] [Category.{v} C] [Category.{v} E]
    (F : B ⥤ A) (G : C ⥤ B) (H : E ⥤ A) :
    pullbackCompBwd F G H ⋙ pullbackCompFwd F G H ≅
      𝟭 (CategoricalPullback G (CategoricalPullback.π₁ F H)) :=
  NatIso.ofComponents
    (fun Q =>
      CategoricalPullback.mkIso (Iso.refl _)
        (CategoricalPullback.mkIso Q.iso (Iso.refl _) (by
          change F.map Q.iso.hom ≫ Q.snd.iso.hom =
            (F.map Q.iso.hom ≫ Q.snd.iso.hom) ≫ H.map (𝟙 _)
          simp))
        (by
          change G.map (𝟙 _) ≫ Q.iso.hom = 𝟙 _ ≫ Q.iso.hom
          simp))
    (fun {Q Q'} f => by
      refine CategoricalPullback.hom_ext ?_ ?_
      · change f.fst ≫ 𝟙 _ = 𝟙 _ ≫ f.fst; simp
      · refine CategoricalPullback.hom_ext ?_ ?_
        · change G.map f.fst ≫ Q'.iso.hom = Q.iso.hom ≫ f.snd.fst
          exact f.w
        · change f.snd.snd ≫ 𝟙 _ = 𝟙 _ ≫ f.snd.snd; simp)

/-- Pasting equivalence for composite base maps. -/
noncomputable def pullbackCompEquiv {A B C E : Type u}
    [Category.{v} A] [Category.{v} B] [Category.{v} C] [Category.{v} E]
    (F : B ⥤ A) (G : C ⥤ B) (H : E ⥤ A) :
    CategoricalPullback (G ⋙ F) H ≌
      CategoricalPullback G (CategoricalPullback.π₁ F H) :=
  CategoryTheory.Equivalence.mk
    (pullbackCompFwd F G H) (pullbackCompBwd F G H)
    (pullbackCompUnit F G H) (pullbackCompCounit F G H)

end LeanCategories
