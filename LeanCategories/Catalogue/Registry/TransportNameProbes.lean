/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Foundation.PublicTransportChecks
public import LeanCategories.Catalogue.Registry.ComputationProbes
public meta import LeanCategories.Catalogue.Registry.Semantic
public meta import LeanCategories.Catalogue.Semantics.Foundation.PublicTransport

@[expose] public section

/-!
# Surface names of the public transport rows (feature 010)

The surface language names a functor, a category or a constructor by the `name` of its registry
row. For each name of the language that feature 010 introduces, exactly one row of its kind has
the name, and that row has the expected identifier. A functor row whose name is the name of a
category is refused.
-/

namespace CasCatalogue.TransportNameProbes

open CategoryTheory
open CasCatalogue.Foundation.PublicTransport
open CasCatalogue.Algebra.Automorphisms.Registration (pointedSetsCategory)

/-- The atomic expression of the probe row `fun.probe`. -/
def ProbeExpr :
    FunctorExpr Foundation.Sets CasCatalogue.Algebra.Automorphisms.Registration.PointedSets :=
  .atomic ⟨"fun.probe"⟩

/-- A realization of `ProbeExpr` by free pointing. -/
noncomputable def probeRealization :
    FunctorRealization ProbeExpr LeanCategories.Foundation.Mathlib.Sets.{0}
      pointedSetsCategory.{0} freePointing :=
  { sourceRealization := CasCatalogue.Foundation.CatalogueRegistration.setsRealization
    targetRealization := CasCatalogue.Algebra.Automorphisms.Registration.pointedSetsRealization }

open Lean Meta

run_meta do
  let state ← semanticState
  let functors : List (String × String) :=
    [("PointedProjection", "fun.pointed_sets.projection"),
      ("FreePointing", "fun.sets.free_pointing"),
      ("CosliceForget", "fun.coslice_two.forget"),
      ("SelectPoint(0)", "fun.coslice_two.select_point_0"),
      ("SelectPoint(1)", "fun.coslice_two.select_point_1")]
  for (name, id) in functors do
    let rows := state.functors.filter (·.name == name)
    unless rows.map (·.id.raw) == #[id] do
      throwError "the functor name {name} must belong to exactly {id}, found {rows.map (·.id.raw)}"
  let categories : List (String × String) := [("PointedSets", "cat.pointed_sets")]
  for (name, id) in categories do
    let rows := state.categories.filter (·.name == name)
    unless rows.map (·.id.raw) == #[id] do
      throwError "the category name {name} must belong to exactly {id}, found {rows.map (·.id.raw)}"
  let objects : List (String × String) :=
    [("PointedSet", "obj.pointed_sets.make"), ("CosliceOb", "obj.coslice_two.make")]
  for (name, id) in objects do
    let rows := state.objects.filter (·.name == name)
    unless rows.map (·.id.raw) == #[id] do
      throwError "the object name {name} must belong to exactly {id}, found {rows.map (·.id.raw)}"
  let morphisms : List (String × String) :=
    [("PointedMap", "mor.pointed_sets.make"), ("CosliceMap", "mor.coslice_two.make"),
      ("ArrowMap", "mor.arrows_sets.make"), ("CoreMap", "mor.core_sets.make")]
  for (name, id) in morphisms do
    let rows := state.morphisms.filter (·.name == name)
    unless rows.map (·.id.raw) == #[id] do
      throwError "the morphism name {name} must belong to exactly {id}, found {rows.map (·.id.raw)}"

run_meta do
  let entry : FunctorEntry :=
    { id := ⟨"fun.probe"⟩, source := Foundation.Sets
      target := CasCatalogue.Algebra.Automorphisms.Registration.PointedSets
      declaration := ``CasCatalogue.Foundation.PublicTransport.freePointing
      realization := ``CasCatalogue.TransportNameProbes.probeRealization
      expression := ProbeExpr
      name := "PointedSets" }
  let expected := "functor name PointedSets is the name of the category cat.pointed_sets"
  let message ← withoutModifyingState do
    try
      addSemanticEntryChecked (.functor entry)
      pure none
    catch error => pure (some (← error.toMessageData.toString))
  match message with
  | none => throwError "a functor named like the category PointedSets was accepted"
  | some text =>
      unless text == expected do
        throwError "the functor named PointedSets was refused with another message: {text}"

end CasCatalogue.TransportNameProbes
