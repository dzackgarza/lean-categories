/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.Reindex
public import LeanCategories.Algebra.Concrete.Magmas
public import Mathlib.Algebra.Category.Grp.Basic
public import Mathlib.Algebra.Category.MonCat.Adjunctions
public import Mathlib.CategoryTheory.ConcreteCategory.EpiMono
public import Mathlib.Tactic

@[expose] public section

/-!
# Tests: reindexing — universal property, coherences and pasting

The acceptance of feature 005 T002 (`specs/005-catalogue-foundation-and-release/tasks.md`, FR-003),
at its own revision:

* the universal property of `reindex` is Mathlib's `CategoricalPullback.functorEquiv`, stated at
  the classifier interface (`Classifier.reindex_universal`);
* the identity and composition coherences are theorems about `Classifier.reindex`
  (`reindexIdEquiv`, `reindexCompEquiv`), in place of the removed `ReindexIdIso` and
  `ReindexCompIso` records;
* reindexing the commutativity classifier of magmas along the forgetful functor of groups gives
  the commutativity classifier of groups, by a proved equivalence
  (`ClassifierReindexing.reindexOfPropertyEquiv`);
* the composite square's 2-cell is the pasting of its two 2-cells
  (`ClassifierSquare.comp_iso_hom`, `ClassifierSquare.comp_iso_hom_app`).
-/

namespace LeanCategories.ReindexTests

open CategoryTheory CategoryTheory.Limits

universe uObj uHom u

/-! ## The universal property is Mathlib's `functorEquiv` -/

/-- The universal property of reindexing is exactly Mathlib's statement of the categorical
pullback's universal property: functors into the reindexed total are 2-commutative squares over the
cospan. -/
theorem reindex_universal_eq_functorEquiv {C D : ObjCat.{uObj, uHom}} (F : D ⟶ C)
    (A : Classifier C) (X : Type (max uObj uHom)) [Category.{uHom} X] :
    (Classifier.reindex_universal F A X) =
      CategoricalPullback.functorEquiv F.toFunctor A.forget.toFunctor X := rfl

/-! ## Identity and composition are theorems

The structures `ReindexIdIso` and `ReindexCompIso` no longer exist; these are instances of the
theorems that replaced them, and each exposes its functor. -/

/-- The identity coherence: `(𝟙)^* A ≌ A`, whose functor is the classifying projection. -/
theorem reindex_id_functor :
    (ClassifierReindexing.reindexIdEquiv Algebra.commutative).functor =
      ((Classifier.reindex (𝟙 Algebra.Magmas) Algebra.commutative).axiomProjection.toFunctor) :=
  ClassifierReindexing.reindexIdEquiv_functor Algebra.commutative

/-- The identity coherence lies over the identity of the host. -/
theorem reindex_id_inverse_baseProjection :
    (ClassifierReindexing.reindexIdEquiv Algebra.commutative).inverse ⋙
        (Classifier.reindex (𝟙 Algebra.Magmas) Algebra.commutative).baseProjection.toFunctor =
      Algebra.commutative.forget.toFunctor :=
  ClassifierReindexing.reindexIdEquiv_inverse_baseProjection Algebra.commutative

/-- The identity 1-morphism of magmas, written through the functor it wraps. -/
noncomputable def identityMagmas : Algebra.Magmas.{u} ⟶ Algebra.Magmas.{u} :=
  (𝟭 ↥Algebra.Magmas.{u}).toCatHom

/-- The composition coherence: `(G ≫ F)^* A ≌ G^* (F^* A)`, whose functor is the forward pasting
functor of the two pullbacks. -/
theorem reindex_comp_functor :
    (ClassifierReindexing.reindexCompEquiv identityMagmas.{u} identityMagmas.{u}
        Algebra.commutative.{u}).functor =
      pullbackCompFwd identityMagmas.{u}.toFunctor identityMagmas.{u}.toFunctor
        Algebra.commutative.{u}.forget.toFunctor :=
  ClassifierReindexing.reindexCompEquiv_functor _ _ _

/-! ## Commutativity of magmas, reindexed along groups -/

/-- The forgetful functor from groups to magmas — the base of the reindexing — as the composite of
Mathlib's forgetful functors. -/
noncomputable def groupsToMagmas : Algebra.Groups.{u} ⟶ Algebra.Magmas.{u} :=
  ((forget₂ GrpCat MonCat) ⋙ (forget₂ MonCat Semigrp) ⋙
    (forget₂ Semigrp MagmaCat)).toCatHom

/-- Commutativity is closed under isomorphism of magmas: the repleteness that the property shadow
of `FOUNDATIONS` Def. 6.2 records, here proved rather than assumed. -/
theorem isCommutativeMagma_closedUnderIsomorphisms :
    ObjectProperty.IsClosedUnderIsomorphisms Algebra.IsCommutativeMagma where
  of_iso {X Y} e hX := by
    intro a b
    obtain ⟨x, rfl⟩ := (CategoryTheory.ConcreteCategory.bijective_of_isIso e.hom).2 a
    obtain ⟨y, rfl⟩ := (CategoryTheory.ConcreteCategory.bijective_of_isIso e.hom).2 b
    rw [← map_mul, ← map_mul, hX x y]

/-- The commutativity classifier of groups: the property classifier of the pulled-back property
`∀ a b : G, a * b = b * a`. Its total is the category of commutative groups. -/
noncomputable def commutativeGroups : Classifier Algebra.Groups.{u} :=
  Classifier.ofProperty
    (ObjectProperty.inverseImage Algebra.IsCommutativeMagma groupsToMagmas.toFunctor)

/-- Its objects are the groups whose multiplication is commutative: a lift of the reindexed
commutativity structure is a commutativity proof on the group itself. -/
theorem commutativeGroups_mem {G : (commutativeGroups.{u}).total} :
    Algebra.IsCommutativeMagma (groupsToMagmas.toFunctor.obj G.obj) :=
  G.property

/-- Assembling the structural functors is the same classifier: the reindexing below is stated
about the classifier `Algebra.commutative`. -/
theorem algebra_commutative_eq_ofProperty :
    Algebra.commutative.{u} = Classifier.ofProperty Algebra.IsCommutativeMagma := rfl

/-- **Reindexing commutativity of magmas along groups gives commutative groups**, by a proved
equivalence. -/
noncomputable def reindexCommutativeEquiv :
    (Classifier.reindex groupsToMagmas Algebra.commutative).total ≌
      (Classifier.ofProperty (ObjectProperty.inverseImage Algebra.IsCommutativeMagma
        groupsToMagmas.toFunctor)).total :=
  ClassifierReindexing.reindexOfPropertyEquiv groupsToMagmas Algebra.IsCommutativeMagma
    isCommutativeMagma_closedUnderIsomorphisms

/-- The reindexing produces exactly the classifier `commutativeGroups`. -/
noncomputable def reindexCommutativeEquiv_target :
    (Classifier.reindex groupsToMagmas.{u} Algebra.commutative.{u}).total ≌
      (commutativeGroups.{u}).total :=
  reindexCommutativeEquiv.{u}

/-! ## The composite square's 2-cell is the pasting of its two 2-cells -/

/-- The square of the first reindexing, as a square of classifiers. -/
noncomputable def firstSquare :
    ClassifierSquare Algebra.commutative
      (Classifier.reindex groupsToMagmas Algebra.commutative).asClassifier :=
  (Classifier.reindex groupsToMagmas Algebra.commutative).asSquare

/-- The square of the second reindexing, over the first one's total. -/
noncomputable def secondSquare :
    ClassifierSquare (Classifier.reindex groupsToMagmas Algebra.commutative).asClassifier
      (Classifier.reindex (𝟙 Algebra.Groups)
        (Classifier.reindex groupsToMagmas Algebra.commutative).asClassifier).asClassifier :=
  (Classifier.reindex (𝟙 Algebra.Groups)
    (Classifier.reindex groupsToMagmas Algebra.commutative).asClassifier).asSquare

/-- The composite square is over the composite base. -/
theorem compositeSquare_base :
    (firstSquare.{u}.comp secondSquare.{u}).base = 𝟙 Algebra.Groups ≫ groupsToMagmas := rfl

/-- **The composite square's 2-cell is the pasting of its two 2-cells.** -/
theorem compositeSquare_twoCell :
    (firstSquare.{u}.comp secondSquare.{u}).twoCell.hom =
      ClassifierSquare.pastingHom firstSquare.{u} secondSquare.{u} :=
  ClassifierSquare.comp_iso_hom _ _

/-- At each object, the pasted 2-cell is the two 2-cells composed. -/
theorem compositeSquare_twoCell_app
    (x : (Classifier.reindex (𝟙 Algebra.Groups)
      (Classifier.reindex groupsToMagmas Algebra.commutative).asClassifier).total) :
    (firstSquare.{u}.comp secondSquare.{u}).twoCell.hom.app x =
      firstSquare.{u}.twoCell.hom.app (secondSquare.{u}.total.toFunctor.obj x) ≫
        firstSquare.{u}.base.toFunctor.map (secondSquare.{u}.twoCell.hom.app x) :=
  ClassifierSquare.comp_iso_hom_app (S₁ := firstSquare) (S₂ := secondSquare) x

end LeanCategories.ReindexTests
