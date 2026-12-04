/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.CategoricalPullback
public import LeanCategories.Tools.Linters

@[expose] public section

/-!
# Classifier reindexing

Reindexing a classifier is the categorical pullback
`F^* A := D ×_C C.A → D` (`FOUNDATIONS` Def. 7.1): the classifier of the `A`-structures on the
objects of `D`, pulled back along `F : D → C`.

Its coherences are proved here, not stored: `(𝟙)^* A ≌ A` (`reindexIdEquiv`), and
`(G ≫ F)^* A ≌ G^* (F^* A)` (`reindexCompEquiv`). Reindexing a *property* classifier is the
property classifier of the pulled-back property (`reindexOfPropertyEquiv`), which is Prop. 7.3 in
the strict model and needs the repleteness of the property shadow to transport the proof along the
pullback's comparison isomorphism.

The square of a reindexing and its 2-cell are `ClassifierSquare` (`CategoricalPullback.lean`);
composition of those squares pastes their 2-cells (`ClassifierSquare.comp_iso_hom`).

This file does not package classifiers into a strict category: nothing here states that
reindexing is a pseudo-functor on a bicategory of classifiers, and Def. 7.1 does not ask for one.
-/

namespace LeanCategories.ClassifierReindexing

open CategoryTheory CategoryTheory.Limits

universe uObj uHom

set_option linter.checkUnivs false

/-- Reindex a classifier along a functor into its host. -/
noncomputable def reindex {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C) (A : Classifier C) :
    Reindexed F A :=
  Classifier.reindex F A

/-- Projection from a reindexed total category to its new host. -/
def baseProjection {C D : ObjCat.{uObj, uHom}} {F : D ⟶ C} {A : Classifier C}
    (R : Reindexed F A) : R.total ⟶ D :=
  R.baseProjection

/-- Projection from a reindexed total category to the original classifier total. -/
def classifierProjection {C D : ObjCat.{uObj, uHom}} {F : D ⟶ C} {A : Classifier C}
    (R : Reindexed F A) : R.total ⟶ A.total :=
  R.axiomProjection

/-- The canonical comparison square for a reindexing. -/
@[reducible] def square {C D : ObjCat.{uObj, uHom}} {F : D ⟶ C} {A : Classifier C}
    (R : Reindexed F A) :=
  R.square

/-! ## Identity

The identity reindexing is the classifier itself: `(𝟙)^* A ≌ A`. It is a theorem about
`Classifier.reindex`, not a structure that a consumer fills in. -/

/-- `(𝟙)^* A ≌ A`: reindexing along the identity of the host is an equivalence of categories. -/
noncomputable def reindexIdEquiv {C : ObjCat.{uObj, uHom}} (A : Classifier C) :
    (Classifier.reindex (𝟙 C) A).total ≌ A.total :=
  pullbackIdEquiv A.forget.toFunctor

/-- Its functor is the classifying projection of the reindexing, not merely some functor. -/
theorem reindexIdEquiv_functor {C : ObjCat.{uObj, uHom}} (A : Classifier C) :
    (reindexIdEquiv A).functor =
      (Classifier.reindex (𝟙 C) A).axiomProjection.toFunctor := rfl

/-- Its inverse lies over the identity: composing it with the base projection is the original
classifying morphism. -/
theorem reindexIdEquiv_inverse_baseProjection {C : ObjCat.{uObj, uHom}} (A : Classifier C) :
    (reindexIdEquiv A).inverse ⋙ (Classifier.reindex (𝟙 C) A).baseProjection.toFunctor =
      A.forget.toFunctor := rfl

/-! ## Composition

The composite reindexing is the iterated one: `(G ≫ F)^* A ≌ G^* (F^* A)`. -/

/-- `(G ≫ F)^* A ≌ G^* (F^* A)`: the composition equivalence of reindexing. -/
noncomputable def reindexCompEquiv {B C D : ObjCat.{uObj, uHom}} (G : D ⟶ C) (F : C ⟶ B)
    (A : Classifier B) :
    (Classifier.reindex (G ≫ F) A).total ≌
      (Classifier.reindex G (Classifier.reindex F A).asClassifier).total :=
  pullbackCompEquiv F.toFunctor G.toFunctor A.forget.toFunctor

/-- Its functor is the forward pasting functor of the two pullbacks. -/
theorem reindexCompEquiv_functor {B C D : ObjCat.{uObj, uHom}} (G : D ⟶ C) (F : C ⟶ B)
    (A : Classifier B) :
    (reindexCompEquiv G F A).functor =
      pullbackCompFwd F.toFunctor G.toFunctor A.forget.toFunctor := rfl

/-- Reindexing pastes: the two reindexing squares compose to a square over the composite base,
with the pasted 2-cell. -/
theorem reindexCompSquare_base {B C D : ObjCat.{uObj, uHom}} (G : D ⟶ C) (F : C ⟶ B)
    (A : Classifier B) :
    ((Classifier.reindex F A).asSquare.comp
        (Classifier.reindex G (Classifier.reindex F A).asClassifier).asSquare).base =
      G ≫ F := rfl

/-! ## Reindexing a property classifier

Prop. 7.3: the inverse image of a property classifier is a property classifier. In the strict
model the reindexed total is *equivalent* to the full subcategory cut out by the pulled-back
property, and the equivalence is where the repleteness of the property shadow is used. -/

/-- The forward functor of `reindexOfPropertyEquiv`: a reindexed `P`-structure on `d` is a
`P`-object of the host together with a comparison isomorphism from `F d`, which transports `P`
back to `F d`. The legs are written as the plain functors `F` and the inclusion of the property's
full subcategory, so that the composite's object map stays transparent. -/
abbrev reindexOfPropertyFwd {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C)
    (P : ObjectProperty C) (hP : P.IsClosedUnderIsomorphisms) :
    CategoricalPullback F.toFunctor P.ι ⥤ (P.inverseImage F.toFunctor).FullSubcategory where
  obj x := ⟨x.fst, ObjectProperty.prop_of_iso (P := P) x.iso.symm x.snd.property⟩
  map f := ObjectProperty.homMk f.fst
  map_id _ := by
    apply ObjectProperty.hom_ext
    simp
  map_comp _ _ := by
    apply ObjectProperty.hom_ext
    simp

/-- The backward functor of `reindexOfPropertyEquiv`: a `P`-structure on `F d` is a reindexed
structure on `d`, whose comparison is the identity. -/
abbrev reindexOfPropertyBwd {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C) (P : ObjectProperty C) :
    (P.inverseImage F.toFunctor).FullSubcategory ⥤ CategoricalPullback F.toFunctor P.ι where
  obj y := ⟨y.obj, ⟨F.toFunctor.obj y.obj, y.property⟩, Iso.refl _⟩
  map f :=
    { fst := f.hom, snd := ObjectProperty.homMk (F.toFunctor.map f.hom), w := by simp }
  map_id _ := by
    apply CategoricalPullback.hom_ext
    · rfl
    · apply ObjectProperty.hom_ext
      simp
  map_comp _ _ := by
    apply CategoricalPullback.hom_ext
    · rfl
    · apply ObjectProperty.hom_ext
      simp

/-- **Reindexing preserves the property shadow** (`Prop. 7.3`) at the pullback itself: the
pullback of a property's full inclusion along `F` is equivalent to the full subcategory cut out by
the pulled-back property. The repleteness of the property shadow (`hP`) is exactly what transports
the proof across the pullback's comparison isomorphism. -/
noncomputable def reindexOfPropertyEquivAux {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C)
    (P : ObjectProperty C) (hP : P.IsClosedUnderIsomorphisms) :
    CategoricalPullback F.toFunctor P.ι ≌ (P.inverseImage F.toFunctor).FullSubcategory :=
  CategoryTheory.Equivalence.mk (reindexOfPropertyFwd F P hP) (reindexOfPropertyBwd F P)
    (NatIso.ofComponents
      (fun x => CategoricalPullback.mkIso (Iso.refl x.fst) (P.isoMk x.iso.symm) (by simp))
      (fun {x y} f => by
        apply CategoricalPullback.hom_ext
        · simp
        · apply ObjectProperty.hom_ext
          exact CategoricalPullback.Hom.w' f))
    (NatIso.ofComponents
      (fun y => (P.inverseImage F.toFunctor).isoMk (Iso.refl y.obj))
      (fun {x y} f => by
        apply ObjectProperty.hom_ext
        simp))

/-- **Reindexing preserves the property shadow** (`Prop. 7.3`, strict model): the total of the
reindexed property classifier is equivalent to the property classifier of the pulled-back
property. -/
noncomputable def reindexOfPropertyEquiv {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C)
    (P : ObjectProperty C) (hP : P.IsClosedUnderIsomorphisms) :
    (Classifier.reindex F (Classifier.ofProperty P)).total ≌
      (Classifier.ofProperty (P.inverseImage F.toFunctor)).total :=
  reindexOfPropertyEquivAux F P hP

end LeanCategories.ClassifierReindexing
