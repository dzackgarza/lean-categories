/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.Universes
public import Mathlib.CategoryTheory.EssentialImage
public import Mathlib.CategoryTheory.Functor.FullyFaithful
public import Mathlib.CategoryTheory.ObjectProperty.ClosedUnderIsomorphisms
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory

@[expose] public section

/-!
# Classifier

The fundamental object (`FOUNDATIONS` Def. 5.1): for an axiom or structure `A` on a host object
`C` of an ambient model `B`,

\[
p_A : C.A \longrightarrow C .
\]

The classifier is that 1-morphism and nothing else: no fibration, no subcategory and no predicate
belongs to its type (`Def. 5.2`, `Conv. 64.3`). The ambient is `AmbientModel B` — objects,
1-morphisms and 2-cells (`Universes.lean`), an interface no field of which fixes `Cat`
(`Conv. 64.1`, `Rem. 65.1`); its first realization is the strict 2-category of Mathlib categories.

## The truncation classes and their strict shadows

Property, structure and stuff are the truncation classes of the classifying fibre, cumulatively
(`Def. 6.1`–`Def. 6.4`, `Conv. 64.4`): a property is a special case of a structure, which is a
special case of stuff. Truncation is a condition on the fibres of `p_A`, and in the strict model
it has the shadows proved here, stated about the Mathlib functor behind `forget`:

* `IsProperty A`: full, faithful and replete. Then two objects over one object of the host are
  isomorphic (`isoOfIsProperty`), so the fibre is a truth value.
* `IsStructure A`: faithful. Then two morphisms over one morphism of the host agree
  (`eq_of_isStructure`), so the fibre is a preorder.
* `IsStuff A`: no condition; `IsProperty → IsStructure → IsStuff` (`Def. 6.4`).

Nothing here stores a taxonomy. `PropertyClassifier` is an abbreviation for the classifiers that
carry the property shadow, never a second primitive (#30, referent audit).
-/

namespace LeanCategories

open CategoryTheory

universe uObj uHom uB vB wB

/-- A classifier over the host object `C` of an ambient model `B`: its total object `C.A` together
with a bare 1-morphism `p_A : C.A ⟶ C`. The model `B` is the only ambient data, so no interface
type here mentions `CategoryTheory.Cat`. -/
structure Classifier {B : Type uB} [AmbientModel.{vB, wB} B] (C : B) where
  /-- The total object `C.A` of the classifier. -/
  total : B
  /-- The classifying 1-morphism `p_A : C.A ⟶ C`. -/
  forget : total ⟶ C

/-- The classifier of a property `P` of objects: its total is Mathlib's full subcategory on `P`
and its forgetful functor the inclusion `P.ι` (`FOUNDATIONS` Def. 4.5, Def. 6.2). -/
def Classifier.ofProperty {C : ObjCat.{uObj, uHom}} (P : ObjectProperty C) : Classifier C where
  total := Cat.of P.FullSubcategory
  forget := P.ι.toCatHom

namespace Classifier

variable {C : ObjCat.{uObj, uHom}}

/-- The Mathlib functor behind a classifier's forgetful 1-morphism, in the first realization. -/
abbrev forgetFunctor (A : Classifier C) : A.total ⥤ C := A.forget.toFunctor

/-- Repleteness of the property shadow: the essential image of `forget` is closed under
isomorphisms (`ObjectProperty.IsClosedUnderIsomorphisms` is the owner of that meaning). -/
def IsReplete (A : Classifier C) : Prop :=
  (forgetFunctor A).essImage.IsClosedUnderIsomorphisms

/-- The property shadow of the strict model: the forgetful functor is full and faithful with
replete essential image. A property classifier is a `(-1)`-truncated classifier (`Def. 6.2`),
whose ordinary categorical presentation is a replete full inclusion (`Def. 4.5`). -/
def IsProperty (A : Classifier C) : Prop :=
  (forgetFunctor A).Full ∧ (forgetFunctor A).Faithful ∧ A.IsReplete

/-- The structure shadow of the strict model: the forgetful functor is faithful — the "forgets at
most structure" case of `Def. 6.3`, where each fibre is a preorder. -/
def IsStructure (A : Classifier C) : Prop :=
  (forgetFunctor A).Faithful

/-- Stuff is the unconstrained case: a general classifier with no condition on its fibres
(`Def. 6.4`). It is named so that the hierarchy is the cumulative chain that it is. -/
def IsStuff (_ : Classifier C) : Prop := True

theorem IsProperty.isStructure {A : Classifier C} (h : A.IsProperty) : A.IsStructure :=
  h.right.left

theorem IsStructure.isStuff {A : Classifier C} (_h : A.IsStructure) : A.IsStuff := trivial

theorem IsProperty.isStuff {A : Classifier C} (h : A.IsProperty) : A.IsStuff :=
  h.isStructure.isStuff

/-- The property shadow at the fibre: two objects of the total over one object of the host are
isomorphic, so the classifying fibre is `(-1)`-truncated (`Def. 6.1`, `Def. 6.2`). -/
noncomputable def isoOfIsProperty {A : Classifier C} (h : A.IsProperty) {X : C}
    {a b : A.total} (ha : (forgetFunctor A).obj a = X) (hb : (forgetFunctor A).obj b = X) :
    a ≅ b :=
  haveI : (forgetFunctor A).Full := h.left
  haveI : (forgetFunctor A).Faithful := h.right.left
  (forgetFunctor A).preimageIso (eqToIso (ha.trans hb.symm))

/-- The structure shadow at the fibre: two morphisms of the total over one morphism of the host
agree, so the classifying fibre is a preorder (`Def. 6.3`). -/
theorem eq_of_isStructure {A : Classifier C} (h : A.IsStructure) {a b : A.total}
    {f g : a ⟶ b} (hf : (forgetFunctor A).map f = (forgetFunctor A).map g) : f = g :=
  h.map_injective hf

/-- `Classifier.ofProperty P` is a property classifier, by this theorem and not by a stored field:
fullness and faithfulness are Mathlib's instances for the full-subcategory inclusion, and the
essential image of any functor is closed under isomorphisms (`Functor.essImage`). -/
theorem ofProperty_isProperty {C : ObjCat.{uObj, uHom}} (P : ObjectProperty C) :
    (Classifier.ofProperty P).IsProperty :=
  ⟨inferInstanceAs P.ι.Full, inferInstanceAs P.ι.Faithful,
    show (forgetFunctor (Classifier.ofProperty P)).essImage.IsClosedUnderIsomorphisms from
      inferInstance⟩

end Classifier

/-- A property classifier of the first realization: a classifier carrying the property shadow.
This is an abbreviation over `Classifier` — definitionally a classifier together with the proofs
of `IsProperty` — so no parallel primitive exists (#30, referent audit). -/
abbrev PropertyClassifier (C : ObjCat.{uObj, uHom}) := { A : Classifier C // A.IsProperty }

/-- A structure classifier of the first realization: a classifier carrying the structure shadow,
again an abbreviation over `Classifier`. -/
abbrev StructureClassifier (C : ObjCat.{uObj, uHom}) := { A : Classifier C // A.IsStructure }

namespace PropertyClassifier

/-- The classifier that a property classifier abbreviates. -/
abbrev toClassifier {C : ObjCat.{uObj, uHom}} (P : PropertyClassifier C) : Classifier C :=
  P.val

/-- The property classifier of a property `P` of objects, with its proofs taken from
`Classifier.ofProperty_isProperty` rather than stored. -/
def ofProperty {C : ObjCat.{uObj, uHom}} (P : ObjectProperty C) : PropertyClassifier C :=
  ⟨Classifier.ofProperty P, Classifier.ofProperty_isProperty P⟩

end PropertyClassifier

namespace StructureClassifier

/-- The classifier that a structure classifier abbreviates. -/
abbrev toClassifier {C : ObjCat.{uObj, uHom}} (S : StructureClassifier C) : Classifier C :=
  S.val

end StructureClassifier

end LeanCategories
