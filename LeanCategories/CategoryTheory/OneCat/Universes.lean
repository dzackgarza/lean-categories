/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.CategoryTheory.Bicategory.Basic
public import Mathlib.CategoryTheory.Category.Cat

@[expose] public section

/-!
# Universe tower vs mathematical Cat

Lean universe levels are implementation provenance. Manifest IDs must not contain them.

`ObjCat` uses object universe `max uObj uHom` so Mathlib's `CategoricalPullback`
(whose type lives in `Type (max uObj uHom)`) packs back into `Cat` without a
universe bump mismatch.
-/

namespace LeanCategories

universe uObj uHom uMetaObj uMetaHom v w

-- Twin levels are intentional for Cat packing; they only appear jointly.
set_option linter.checkUnivs false

/-- Ambient bundle for ordinary categories (Sets, Magmas, Rings, …). -/
abbrev ObjCat := CategoryTheory.Cat.{uHom, max uObj uHom}

/-- Ambient bundle one stratum above: categories of categories. -/
abbrev MetaCat := CategoryTheory.Cat.{uMetaHom, max uMetaObj uMetaHom}

/-- The ambient model of the classifier calculus: an ambient higher category, whose objects,
1-morphisms and 2-cells are the data of Mathlib's `CategoryTheory.Bicategory` — the object type
itself, `Hom` from the `CategoryStruct` it extends, and the 2-cells as morphisms of the
hom-categories. Naming that interface here adds no second structure, and no parameter or field of
it fixes `Cat`.

`FOUNDATIONS` Convention 64.1 asks for an ambient `(∞,2)`-category and permits an ordinary
2-category only as a truncated model; Remark 65.1 requires a development to choose a model or to
provide a model-independent interface. This is the interface; `strictModelOfCategories` below is
the first realization, and `CategoryTheory.Bicategory` supplies the 2-cells' composition,
whiskering and coherence, so a second model need only its own instance. -/
abbrev AmbientModel (B : Type u) := CategoryTheory.Bicategory.{v, w} B

/-- The first realization of the ambient model: the strict 2-category of Mathlib categories. Its
objects are categories (`ObjCat`), its 1-morphisms functors (`Cat.Hom`) and its 2-cells natural
transformations (`Cat.Hom₂`), with `Cat.bicategory` and its strictness `Cat.bicategory.strict`.
Every classifier below is stated in this model unless its type says otherwise; the model itself
appears in no interface. -/
@[instance_reducible]
def strictModelOfCategories : AmbientModel (ObjCat.{uObj, uHom}) :=
  inferInstance

end LeanCategories
