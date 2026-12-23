/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Foundation.Terminals
public import LeanCategories.Catalogue.Semantics.Limits.Registration
public meta import LeanCategories.Catalogue.Registry.Semantic

@[expose] public section

/-!
# Acceptance for names of finite limit-shape objects

The checks exercise the public lookup and registration paths. They compare actual cone and fan legs,
not merely the strings stored in `LimitEntry.objectNames`, and they include the generic and
zero-object rows as well as each finite row currently registered.
-/

open Lean Meta Elab Command
open CategoryTheory Limits

namespace CasCatalogue.LimitShapeNameTests

/-- The left object of a concrete cospan used for the leg check. -/
def leftObject : LeanCategories.Foundation.Mathlib.Sets := PUnit

/-- The right object of the same cospan. -/
def rightObject : LeanCategories.Foundation.Mathlib.Sets := Bool

/-- The target of the same cospan. -/
def baseObject : LeanCategories.Foundation.Mathlib.Sets := Bool

/-- The left cospan map. -/
def leftArrow : leftObject ⟶ baseObject := TypeCat.ofHom fun _ => true

/-- The right cospan map. -/
def rightArrow : rightObject ⟶ baseObject := TypeCat.ofHom fun _ => true

/-- A three-object finite product diagram used to check numeric labels by value. -/
noncomputable def finiteProduct (F : Discrete (Fin 3) ⥤ Type) : LimitCone F :=
  Limits.Registration.setsDiagramLimit F

/-- An alias of the finite index, to ensure registration uses its normalized shape. -/
abbrev aliasFiniteIndex := Discrete (Fin 3)

/-- The same three-object family with its index written through an alias. -/
noncomputable def aliasedFiniteProduct (F : aliasFiniteIndex ⥤ Type) : LimitCone F :=
  Limits.Registration.setsDiagramLimit F

/-- An alias of the zero-object index. -/
abbrev aliasEmptyIndex := Discrete PEmpty

/-- A zero-object family with its index written through an alias. -/
noncomputable def aliasedEmptyLimit (F : aliasEmptyIndex ⥤ Type) : LimitCone F :=
  Limits.Registration.setsDiagramLimit F

/-- A real limit family over the standard zero-object `Empty` index. -/
noncomputable def emptyTypeLimit (F : Discrete Empty ⥤ Type) : LimitCone F :=
  Limits.Registration.setsDiagramLimit F

/-- A finite index with no registered written naming scheme. -/
noncomputable def boolFiniteLimit (F : Discrete Bool ⥤ Type) : LimitCone F :=
  Limits.Registration.setsDiagramLimit F

/-- A concrete finite index with deliberately no `Fintype`, `Finite`, or `Infinite` instance. -/
inductive TwoObjectIndex : Type
  | a | b

/-- A real limit family over the instance-free finite index. -/
noncomputable def twoObjectLimit (F : Discrete TwoObjectIndex ⥤ Type) : LimitCone F :=
  Limits.Registration.setsDiagramLimit F

/-- A nonfinite index, which legitimately has no finite naming obligation. -/
noncomputable def natInfiniteLimit (F : Discrete Nat ⥤ Type) : LimitCone F :=
  Limits.Registration.setsDiagramLimit F

/-- A concrete diagram of three `PUnit` factors, used for a finite `Fan.proj` leg check. -/
def finiteDiagram : Discrete (Fin 3) ⥤ Type := Discrete.functor fun _ => PUnit

/-- Named zeroth object of `Fin 3`; this is data, not an inference from array position. -/
def finZero : Fin 3 := 0

/-- Named first object of `Fin 3`. -/
def finOne : Fin 3 := 1

/-- Named second object of `Fin 3`. -/
def finTwo : Fin 3 := 2

/-- An invalid pre-wrapped label: its resolved index value is right, but it is not an unwrapped
argument of `Fan.proj`, so registration must reject it. -/
def wrappedZero : Discrete (Fin 3) := ⟨0⟩

end CasCatalogue.LimitShapeNameTests

namespace CasCatalogue

open LimitShapeNameTests

run_meta
  let state ← semanticState
  -- Every registered row still validates, including the arbitrary diagram and terminal rows.
  for entry in state.limits do
    validateLimit state entry

  let some pullback := state.limits.find? (·.id.raw == "lim.sets.pullback")
    | throwError "the pullback presentation is not registered"
  let pullbackIndex ← limitShapeIndex pullback
  let one ← resolveLimitObjectName pullback pullbackIndex "one"
  let expectedOne := mkConst ``CategoryTheory.Limits.WalkingCospan.one
  unless ← withTransparency .all <| isDefEq one expectedOne do
    throwError "the written name one does not resolve to WalkingCospan.one"
  let diagram ← mkAppM ``Limits.Registration.setsPullback
    #[← mkConstWithFreshMVarLevels ``leftArrow, ← mkConstWithFreshMVarLevels ``rightArrow]
  let cone ← mkAppM ``CategoryTheory.Limits.LimitCone.cone #[diagram]
  let projection ← mkAppM ``CategoryTheory.Limits.Cone.π #[cone]
  let legAtWrittenName ← mkAppM ``CategoryTheory.NatTrans.app #[projection, one]
  let legAtConstructor ← mkAppM ``CategoryTheory.NatTrans.app #[projection, expectedOne]
  unless ← withTransparency .all <| isDefEq legAtWrittenName legAtConstructor do
    throwError "the pullback leg at the written name one is not the leg at WalkingCospan.one"

  let some product := state.limits.find? (·.id.raw == "lim.sets.product")
    | throwError "the product presentation is not registered"
  let productIndex ← limitShapeIndex product
  let some leftDeclaration := product.objectName? "left"
    | throwError "the written product name left is missing"
  let left ← mkConstWithFreshMVarLevels leftDeclaration
  let discreteLeft ← mkAppM ``CategoryTheory.Discrete.mk #[left]
  let resolvedLeft ← resolveLimitObjectName product productIndex "left"
  unless ← withTransparency .all <| isDefEq resolvedLeft discreteLeft do
    throwError "pair lookup does not place left under Discrete.mk"
  let leftObjectExpr ← mkConstWithFreshMVarLevels ``leftObject
  let productDiagram ← mkAppM ``Limits.Registration.setsProduct #[leftObjectExpr, leftObjectExpr]
  let fan ← mkAppM ``CategoryTheory.Limits.LimitCone.cone #[productDiagram]
  let fanProjection ← mkAppM ``CategoryTheory.Limits.Fan.proj #[fan, left]
  let fanProjectionType ← mkAppM ``CategoryTheory.Limits.Cone.π #[fan]
  let coneProjection ← mkAppM ``CategoryTheory.NatTrans.app #[fanProjectionType, discreteLeft]
  unless ← withTransparency .all <| isDefEq fanProjection coneProjection do
    throwError "Fan.proj left is not the ordinary cone leg at Discrete.mk WalkingPair.left"

  -- A finite numeric family is checked by actual Fin values, not by array position.
  let finiteRow : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.finite_product"⟩, category := CategoryId.sets
      shape := "product", declaration := ``finiteProduct
      objectNames := #[("0", ``finZero), ("1", ``finOne), ("2", ``finTwo)] }
  validateLimit state finiteRow
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit finiteRow)).run) with
  | .ok () => pure ()
  | .error _ => throwError "the public registration path refused a valid finite product"
  let finiteIndex ← limitShapeIndex finiteRow
  let two ← resolveLimitObjectName finiteRow finiteIndex "2"
  let expectedTwoBase ← finObjectLiteral 3 2
  let expectedTwo ← mkAppM ``CategoryTheory.Discrete.mk #[expectedTwoBase]
  unless ← withTransparency .all <| isDefEq two expectedTwo do
    throwError "finite index 2 does not resolve to the actual Fin 3 object"
  let some finiteTwoDeclaration := finiteRow.objectName? "2"
    | throwError "the finite product name 2 is missing"
  let finiteTwo ← mkConstWithFreshMVarLevels finiteTwoDeclaration
  let finiteFanDiagram ← mkAppM ``finiteProduct #[← mkConstWithFreshMVarLevels ``finiteDiagram]
  let finiteFan ← mkAppM ``CategoryTheory.Limits.LimitCone.cone #[finiteFanDiagram]
  let finiteFanProjection ← mkAppM ``CategoryTheory.Limits.Fan.proj #[finiteFan, finiteTwo]
  let finiteFanProjectionType ← mkAppM ``CategoryTheory.Limits.Cone.π #[finiteFan]
  let finiteConeProjection ←
    mkAppM ``CategoryTheory.NatTrans.app #[finiteFanProjectionType, expectedTwo]
  unless ← withTransparency .all <| isDefEq finiteFanProjection finiteConeProjection do
    throwError "finite Fan.proj 2 is not the ordinary cone leg at Discrete.mk (2 : Fin 3)"

  -- An unknown label is a structured resolver failure.
  match ← (resolveLimitObjectNameResult pullback pullbackIndex "outside").run with
  | .ok _ => throwError "an unknown label was accepted by resolveLimitObjectNameResult"
  | .error (.unknownLabel id "outside") =>
    unless id == pullback.id do
      throwError "the outside-label failure names another limit row"
  | .error _ => throwError "the unknown label returned the wrong structured failure"

  -- The full public registration path refuses an extra object, before it can persist.
  let outsideRow : LimitEntry := { pullback with
    id := ⟨"lim.shape_name_tests.outside"⟩
    objectNames := pullback.objectNames.push
      ("outside", `CategoryTheory.Limits.WalkingCospan.one) }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit outsideRow)).run) with
  | .ok () => throwError "the public registration path accepted an object outside the shape"
  | .error (.wrongObjectCount id 4 3) =>
    unless id == outsideRow.id do
      throwError "the extra-object failure names another limit row"
  | .error _ => throwError "the extra object returned the wrong structured failure"

  -- A valid label attached to the wrong finite object is refused by value as well.
  let wrongFiniteRow : LimitEntry := { finiteRow with
    id := ⟨"lim.shape_name_tests.wrong_finite"⟩
    objectNames := #[("0", ``finZero), ("1", ``finZero), ("2", ``finTwo)] }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit wrongFiniteRow)).run) with
  | .ok () => throwError "the public registration path accepted a wrong numeric object"
  | .error (.wrongFiniteObject id "1") =>
    unless id == wrongFiniteRow.id do
      throwError "the wrong-value failure names another limit row"
  | .error _ => throwError "the wrong value returned the wrong structured failure"

  -- An already wrapped declaration matches after resolution but is not an unwrapped `Fan.proj` index.
  let wrappedFiniteRow : LimitEntry := { finiteRow with
    id := ⟨"lim.shape_name_tests.wrapped_finite"⟩
    objectNames := #[("0", ``wrappedZero), ("1", ``finOne), ("2", ``finTwo)] }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit wrappedFiniteRow)).run) with
  | .ok () => throwError "the public registration path accepted a pre-wrapped finite object"
  | .error (.wrappedFiniteObject id "0") =>
    unless id == wrappedFiniteRow.id do
      throwError "the wrapped-object failure names another limit row"
  | .error _ => throwError "the wrapped object returned the wrong structured failure"

-- A fully named `Fin 3` row remains valid when the index is written through an alias.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.alias_finite"⟩, category := CategoryId.sets
      shape := "product", declaration := ``aliasedFiniteProduct
      objectNames := #[("0", ``finZero), ("1", ``finOne), ("2", ``finTwo)] }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => pure ()
  | .error _ => throwError "registration refused a correctly named aliased Fin index"

-- The same finite index may not use emptiness to evade its naming obligation.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.alias_finite_bare"⟩, category := CategoryId.sets
      shape := "product", declaration := ``aliasedFiniteProduct }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => throwError "registration accepted an unnamed aliased Fin index"
  | .error (.wrongObjectCount id 0 3) =>
    unless id == row.id do throwError "the unnamed alias failure names another limit row"
  | .error _ => throwError "the unnamed alias returned the wrong structured failure"

-- Normalizing the zero-object index preserves its valid empty naming field.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.alias_empty"⟩, category := CategoryId.sets
      shape := "empty", declaration := ``aliasedEmptyLimit }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => pure ()
  | .error _ => throwError "registration refused an empty aliased PEmpty index"

-- An extra object on the aliased zero-object index is a count error, not an unknown shape.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.alias_empty_extra"⟩, category := CategoryId.sets
      shape := "empty", declaration := ``aliasedEmptyLimit
      objectNames := #[("zero", ``finZero)] }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => throwError "registration accepted an object on an empty index"
  | .error (.wrongObjectCount id 1 0) =>
    unless id == row.id do throwError "the empty-index failure names another limit row"
  | .error _ => throwError "the aliased empty index returned the wrong structured failure"

-- Any witnessed zero-object shape accepts its complete empty naming field, not only PEmpty.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.empty"⟩, category := CategoryId.sets
      shape := "empty", declaration := ``emptyTypeLimit }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => pure ()
  | .error _ => throwError "registration refused the empty naming field on Empty"

-- A label on that empty index is a structured count violation.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.empty_extra"⟩, category := CategoryId.sets
      shape := "empty", declaration := ``emptyTypeLimit
      objectNames := #[("zero", ``finZero)] }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => throwError "registration accepted an object on Empty"
  | .error (.wrongObjectCount id 1 0) =>
    unless id == row.id do throwError "the Empty failure names another limit row"
  | .error _ => throwError "the extra Empty label returned the wrong structured failure"

-- A concrete `Finite` index without a naming scheme cannot pass by leaving the field empty.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.bool_bare"⟩, category := CategoryId.sets
      shape := "finite", declaration := ``boolFiniteLimit }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => throwError "registration accepted an unnamed finite Bool index"
  | .error (.finiteShapeWithoutNamingScheme id) =>
    unless id == row.id do throwError "the Bool-index failure names another limit row"
  | .error _ => throwError "the unnamed Bool index returned the wrong structured failure"

-- Supplying names does not invent a naming scheme for that unrecognized finite index.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.bool_named"⟩, category := CategoryId.sets
      shape := "finite", declaration := ``boolFiniteLimit
      objectNames := #[("0", ``finZero), ("1", ``finOne)] }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => throwError "registration guessed names for a finite Bool index"
  | .error (.finiteShapeWithoutNamingScheme id) =>
    unless id == row.id do throwError "the named Bool failure names another limit row"
  | .error _ => throwError "the named Bool index returned the wrong structured failure"

-- A concrete two-object index cannot use missing typeclass evidence to remain unnamed.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.two_bare"⟩, category := CategoryId.sets
      shape := "two", declaration := ``twoObjectLimit }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => throwError "registration accepted an unnamed instance-free finite index"
  | .error (.finiteShapeWithoutNamingScheme id) =>
    unless id == row.id do throwError "the instance-free failure names another limit row"
  | .error _ => throwError "the unnamed instance-free index returned the wrong failure"

-- Supplying labels does not manufacture typeclass evidence or a naming scheme for that index.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.two_named"⟩, category := CategoryId.sets
      shape := "two", declaration := ``twoObjectLimit
      objectNames := #[("a", ``finZero), ("b", ``finOne)] }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => throwError "registration guessed names for an instance-free finite index"
  | .error (.finiteShapeWithoutNamingScheme id) =>
    unless id == row.id do throwError "the named instance-free failure names another row"
  | .error _ => throwError "the named instance-free index returned the wrong failure"

-- A concrete nonfinite index still needs no finite naming scheme.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.nat_bare"⟩, category := CategoryId.sets
      shape := "natural_numbers", declaration := ``natInfiniteLimit }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => pure ()
  | .error _ => throwError "registration imposed a finite naming scheme on Nat"

-- Partial labels on a nonfinite index are still not a finite naming scheme.
run_meta
  let row : LimitEntry :=
    { id := ⟨"lim.shape_name_tests.nat_named"⟩, category := CategoryId.sets
      shape := "natural_numbers", declaration := ``natInfiniteLimit
      objectNames := #[("0", ``finZero)] }
  match ← withoutModifyingState ((addSemanticEntryCheckedResult (.limit row)).run) with
  | .ok () => throwError "registration accepted partial names on a nonfinite index"
  | .error (.unsupportedNamingScheme id) =>
    unless id == row.id do throwError "the Nat-index failure names another limit row"
  | .error _ => throwError "the named Nat index returned the wrong structured failure"

end CasCatalogue
