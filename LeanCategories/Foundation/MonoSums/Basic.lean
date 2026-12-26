/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.CategoryTheory.Monoidal.Widesubcategory
public import Mathlib.CategoryTheory.Monoidal.OfHasFiniteProducts
public import Mathlib.CategoryTheory.Adhesive.Basic
public import Mathlib.Logic.Embedding.Basic
public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

def setsDisjointUnion : Type u × Type u ⥤ Type u where
  obj P := P.1 ⊕ P.2
  map f := TypeCat.ofHom (Sum.map f.1 f.2)

end LeanCategories.Foundation.MonoSets
