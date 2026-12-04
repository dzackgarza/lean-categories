/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Registry.Entry
public import LeanCategories.Catalogue.Registry.Typed
public import LeanCategories.Catalogue.Registry.Totality
public import LeanCategories.Catalogue.Lift
public import LeanCategories.Catalogue.Holds
public import Mathlib.CategoryTheory.Core
public import Mathlib.CategoryTheory.Limits.Creates
public import Mathlib.CategoryTheory.Adjunction.Basic
public import LeanCategories.CategoryTheory.OneCat.Classifier
public import LeanCategories.Catalogue.Realization
public import LeanCategories.Catalogue.FamilyFibration
public import LeanCategories.ForMathlib.Cofibered
public import LeanCategories.Algebra.Concrete.Rings
public import Lean
public import Mathlib.Algebra.Free
public import Mathlib.AlgebraicGeometry.Fiber
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Fintype.Order
public import Mathlib.Order.Category.FinBddDistLat
public import Mathlib.Order.Irreducible
public import Mathlib.Order.KrullDimension
public import Mathlib.Order.Preorder.Chain
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Topology.KrullDimension
public meta import LeanCategories.Catalogue.Syntax

@[expose] public section

set_option backward.privateInPublic true

/-!
# The semantic registry (the CAS catalogue)

The registered semantics of the CAS language: which categories, category families, classifiers,
functors (structural or not), opaque categories with ports, fibrations, category constructors,
methods, properties, lifts, cells, limits and adjunctions constitute it, each row naming the Lean
declaration that is its mathematics and validated against it. `lean-cas-dsl` reads this registry
from its pinned release and adds no semantics: an implementation is registered there as an opaque
computation for a catalogue operation, and nothing it supplies is consulted for meaning
(`lean-cas-dsl/specs/architecture.md`). Rows are
written with `normalized_registry`, only in `LeanCategories` modules.

`addImportedFn` receives `Array (Array SemanticEntry)` from imported modules.
-/

namespace CasCatalogue
open LeanCategories

open Lean
open Lean Meta
open Lean Elab Command

inductive SemanticEntry
  | category (e : NamedCategoryEntry)
  | categoryFamily (e : CategoryFamilyEntry)
  | classifier (e : ClassifierEntry)
  | functor (e : FunctorEntry)
  | opaque (e : OpaqueCategoryEntry)
  | fibration (e : FibrationEntry)
  | constructor (e : ConstructorEntry)
  | presentation (e : PresentationComparisonEntry)
  | construction (e : ConstructionEntry)
  | method (e : MethodEntry)
  | property (e : PropertyEntry)
  | lift (e : LiftEntry)
  | cell (e : CellEntry)
  | limit (e : LimitEntry)
  | adjunction (e : AdjunctionEntry)
  | object (e : ObjectEntry)
  | literal (e : LiteralEntry)
  | numeral (e : NumeralEntry)
  | graphLiteral (e : GraphLiteralEntry)
  | morphism (e : MorphismEntry)
  | operation (e : OperationEntry)
  | inclusion (e : InclusionEntry)
  | powerObject (e : PowerObjectEntry)
  | subsetLiteral (e : SubsetLiteralEntry)
  | binder (e : BinderEntry)
  deriving Repr

/-- Stable identifier represented by a heterogeneous registry entry. -/
def SemanticEntry.stableId : SemanticEntry → String
  | .category e => e.id.raw
  | .categoryFamily e => e.id.raw
  | .classifier e => e.id.raw
  | .functor e => e.id.raw
  | .opaque e => e.id.raw
  | .fibration e => e.id.raw
  | .constructor e => e.id.raw
  | .presentation e => e.id.raw
  | .construction e => e.id.raw
  | .method e => e.id.raw
  | .property e => e.id.raw
  | .lift e => e.id.raw
  | .cell e => e.id.raw
  | .limit e => e.id.raw
  | .adjunction e => e.id.raw
  | .object e => e.id.raw
  | .literal e => e.id.raw
  | .numeral e => e.id.raw
  | .graphLiteral e => e.id.raw
  | .morphism e => e.id.raw
  | .operation e => e.id.raw
  | .inclusion e => e.id.raw
  | .powerObject e => e.id.raw
  | .subsetLiteral e => e.id.raw
  | .binder e => e.id.raw

/-- Lean declarations that must resolve before this row can be persisted. -/
def SemanticEntry.declarations : SemanticEntry → Array Name
  | .category e => #[e.declaration, e.realization] ++ match e.refinementRealization with
      | some realization => #[realization]
      | none => #[]
  | .categoryFamily e => #[e.realization, e.transport]
  | .classifier e => #[e.declaration, e.realization]
  | .functor e => #[e.declaration, e.realization]
  | .opaque e => #[e.declaration, e.realization] ++
      e.ports.flatMap fun p => #[p.declaration, p.realization]
  | .fibration e => #[e.evidence]
  | .constructor e => #[e.semantics] ++ e.functorialAction.toArray ++
      e.comparisonAction.toArray ++ e.identityComparison.toArray ++
      e.compositionComparison.toArray
  | .presentation e => #[e.declaration] ++ e.evaluation.toArray
  | .construction e => #[e.declaration]
  | .method _ => #[]
  | .property _ => #[]
  | .lift e => #[e.evidence] ++ e.computation.toArray
  | .cell e => #[e.declaration]
  | .limit e => #[e.declaration] ++ e.standardization.toArray ++ e.dataConstructor.toArray
  | .adjunction e => #[e.declaration]
  | .object e => #[e.declaration] ++ e.evidence.toArray ++
      e.components.toArray.flatMap (fun components => #[components.arity, components.projection]) ++
      (e.functorPresentation.toArray.flatMap fun p => #[p.argument, p.identification])
  | .literal e => #[e.type, e.denotation] ++ e.evaluation.toArray
  | .numeral e => #[e.declaration]
  | .graphLiteral e => #[e.denotation]
  | .morphism e => #[e.declaration]
  | .operation e => #[e.declaration] ++ e.refines.toArray.map (·.identification)
  | .inclusion e => #[e.declaration, e.mono]
  | .powerObject e =>
      #[e.truth, e.point, e.member, e.transpose, e.extent, e.empty, e.singleton, e.terminal, e.image] ++
        e.directImage.toArray
  | .subsetLiteral e => #[e.type, e.denotation] ++ e.evaluation.toArray
  | .binder e => #[e.operation, e.domain]

structure SemanticState where
  categories : Array NamedCategoryEntry := #[]
  categoryFamilies : Array CategoryFamilyEntry := #[]
  classifiers : Array ClassifierEntry := #[]
  functors : Array FunctorEntry := #[]
  opaqueCategories : Array OpaqueCategoryEntry := #[]
  fibrations : Array FibrationEntry := #[]
  constructors : Array ConstructorEntry := #[]
  presentations : Array PresentationComparisonEntry := #[]
  constructions : Array ConstructionEntry := #[]
  methods : Array MethodEntry := #[]
  properties : Array PropertyEntry := #[]
  lifts : Array LiftEntry := #[]
  cells : Array CellEntry := #[]
  limits : Array LimitEntry := #[]
  adjunctions : Array AdjunctionEntry := #[]
  objects : Array ObjectEntry := #[]
  literals : Array LiteralEntry := #[]
  numerals : Array NumeralEntry := #[]
  graphLiterals : Array GraphLiteralEntry := #[]
  morphisms : Array MorphismEntry := #[]
  operations : Array OperationEntry := #[]
  inclusions : Array InclusionEntry := #[]
  powerObjects : Array PowerObjectEntry := #[]
  subsetLiterals : Array SubsetLiteralEntry := #[]
  binders : Array BinderEntry := #[]
  deriving Inhabited

/-- Registered category-constructor lookup by stable ID. -/
def SemanticState.constructor? (state : SemanticState) (id : ConstructorId) :
    Option ConstructorEntry :=
  state.constructors.find? fun entry => entry.id == id

def SemanticState.opaquePortIds (state : SemanticState) : List OpaquePortId :=
  state.opaqueCategories.toList.flatMap fun category => category.ports.toList.map (·.id)

/-- Registered functor lookup by stable ID. -/
def SemanticState.functor? (state : SemanticState) (id : FunctorId) : Option FunctorEntry :=
  state.functors.find? fun entry => entry.id == id

/-- Registered category-family lookup by stable ID. -/
def SemanticState.categoryFamily? (state : SemanticState) (id : CategoryFamilyId) :
    Option CategoryFamilyEntry :=
  state.categoryFamilies.find? fun entry => entry.id == id

def SemanticState.category? (state : SemanticState) (expression : CategoryExpr) :
    Option NamedCategoryEntry :=
  let candidates := state.categories.filter fun entry => entry.expression.syntacticEq expression;
  (if candidates.size == 1 then candidates[0]? else none)

/-- The explicit operator binding at this exact registered owner expression.
The key is the surface name, independently of arity. This lookup neither forgets
structure nor substitutes a category with an equal underlying carrier. The
consumer retains the complete typed bundle and parameters of the selected owner. -/
def SemanticState.operationBindings (state : SemanticState) (owner : CategoryExpr)
    (surfaceName : String) : Array OperationEntry :=
  match state.category? owner with
  | none => #[]
  | some category =>
      state.operations.filter fun entry =>
        entry.category == category.id && entry.name == surfaceName

def SemanticState.classifier? (state : SemanticState) (id : ClassifierId) :
    Option ClassifierEntry :=
  state.classifiers.find? fun entry => entry.id == id

/-- Typed opaque-port lookup by stable ID. -/
def SemanticState.opaquePort? (state : SemanticState) (id : OpaquePortId) : Option StructuralPortEntry :=
  state.opaqueCategories.foldl (fun found category =>
    match found with
    | some _ => found
    | none => category.ports.find? fun port => port.id == id) none

/-- Whether a route step names registered rows (a derived `c(U)` needs `c`'s functorial action). -/
def EdgeRef.isRegisteredIn (state : SemanticState) : EdgeRef → Bool
  | .functor id => (state.functor? id).isSome
  | .classifierForget id => (state.classifier? id).isSome
  | .constructMap constructor inner =>
      (state.constructor? constructor).any (·.functorialAction.isSome) &&
        inner.isRegisteredIn state

def duplicateOpaquePortId : List OpaquePortId → Option OpaquePortId
  | [] => none
  | port :: ports =>
      if ports.any fun other => other == port then some port
      else duplicateOpaquePortId ports

def duplicateOpaqueCategoryId : List CategoryId → Option CategoryId
  | [] => none
  | category :: categories =>
      if categories.any fun other => other == category then some category
      else duplicateOpaqueCategoryId categories

def duplicateCategoryExpressionList : List NamedCategoryEntry → Option CategoryExpr
  | [] => none
  | category :: categories =>
      if categories.any fun other => other.expression.syntacticEq category.expression then
        some category.expression
      else duplicateCategoryExpressionList categories

def opaqueCategoryMatchesCategory (category : NamedCategoryEntry)
    (opaqueEntry : OpaqueCategoryEntry) : Bool :=
  category.id == opaqueEntry.id && category.declaration == opaqueEntry.declaration &&
    category.realization == opaqueEntry.realization &&
    category.expression.syntacticEq (.opaque category.id)

def categoryIdMatchesExpression (id : CategoryId) (expression : CategoryExpr) : Bool :=
  match expression with
  | .atom expressionId | .opaque expressionId => expressionId == id
  | _ => true

/-- Whether two symbolic category endpoints are syntactically identical. -/
def sameEndpoint (left right : CategoryExpr) : Bool :=
  left.syntacticEq right

def SemanticState.duplicateCategoryExpression (state : SemanticState) : Option CategoryExpr :=
  duplicateCategoryExpressionList state.categories.toList

private def duplicateCategoryExpressionProbeState : SemanticState :=
  { categories := #[
      { id := ⟨"probe.expression.first"⟩,
        declaration := ``sameEndpoint, expression := .atom ⟨"probe.expression"⟩,
        realization := ``sameEndpoint },
      { id := ⟨"probe.expression.second"⟩,
        declaration := ``sameEndpoint, expression := .atom ⟨"probe.expression"⟩,
        realization := ``sameEndpoint }] }

example : duplicateCategoryExpressionProbeState.duplicateCategoryExpression.isSome := by
  native_decide

example : duplicateCategoryExpressionProbeState.category? (.atom ⟨"probe.expression"⟩) = none := by
  native_decide

/-- Whether an expression denotes the stable category ID of an opaque port endpoint. -/
def denotesCategory (expression : CategoryExpr) (endpoint : CategoryExpr) : Bool :=
  expression.syntacticEq endpoint

/-- Structural classifier/host identity, independently of the surface spelling of a registry ID.

Two rows share one semantic identity if they name the same actual classifier declaration over the
same host expression. The classifier ID is not used here: superseded spellings never create a
second classifier row. -/
def sameClassifierAndHost (left right : ClassifierEntry) : Bool :=
  left.declaration == right.declaration && sameEndpoint left.host right.host

/-- The first classifier/host collision in a sequence, naming the second spelling. -/
def duplicateClassifierAndHostEntries : List ClassifierEntry → Option String
  | [] => none
  | row :: rows =>
      match rows.find? (sameClassifierAndHost row) with
      | some duplicate => some duplicate.id.raw
      | none => duplicateClassifierAndHostEntries rows

/-- A second classifier spelling over one host, for registered rows. -/
def SemanticState.duplicateClassifierAndHost (state : SemanticState) : Option String :=
  duplicateClassifierAndHostEntries state.classifiers.toList

/-- Whether a row conflicts with the semantic classifier/host identity of an existing row. -/
def SemanticState.hasClassifierAndHost (state : SemanticState)
    (entry : ClassifierEntry) : Bool :=
  state.classifiers.any (sameClassifierAndHost entry)

def refinementDepth : CategoryExpr → Nat
  | .refine parent _ => refinementDepth parent + 1
  | _ => 0

def refinementHostInChainFuel (_state : SemanticState) (target : CategoryExpr) :
    Nat → CategoryExpr → Bool
  | 0, _ => false
  | fuel + 1, expression =>
      if sameEndpoint target expression then true
      else if _state.functors.any (fun functor =>
          functor.source.syntacticEq expression && functor.target.syntacticEq target) then
        -- A registered functor from the base to the host is a structural route.
        true
      else match expression with
        | .refine parent classifier =>
            (_state.classifier? classifier).any fun entry =>
              refinementHostInChainFuel _state entry.host fuel parent &&
                (refinementHostInChainFuel _state target fuel parent ||
                  refinementHostInChainFuel _state target fuel (.classifierTotal classifier))
        | .atom id =>
            match _state.categories.find? (·.id == id) with
            | some entry =>
                if sameEndpoint entry.expression expression then
                  false
                else
                  refinementHostInChainFuel _state target fuel entry.expression
            | none => false
        | .opaque id =>
            _state.opaqueCategories.any fun entry =>
              entry.id == id && entry.ports.any fun port => sameEndpoint port.target target
        | _ => false

/-- A refinement descends from both its parent and its classifier total. -/
def refinementHostInChain (state : SemanticState) (target : CategoryExpr)
    (expression : CategoryExpr) : Bool :=
  refinementHostInChainFuel state target
    (refinementDepth expression + state.categories.size + state.opaqueCategories.size + 1) expression

private def ancestryProbeState : SemanticState :=
  { classifiers := #[
      { id := ⟨"clf.first"⟩,
        declaration := ``sameEndpoint, host := .atom ⟨"cat.host"⟩
        realization := ``sameEndpoint,},
      { id := ⟨"clf.second"⟩,
        declaration := ``sameEndpoint, host := .atom ⟨"cat.host"⟩
        realization := ``sameEndpoint,}] }

example : refinementHostInChain ancestryProbeState (.atom ⟨"cat.host"⟩)
    (.refine (.refine (.atom ⟨"cat.host"⟩) ⟨"clf.first"⟩) ⟨"clf.second"⟩) := by
  native_decide

example : !refinementHostInChain ancestryProbeState (.atom ⟨"cat.host"⟩)
    (.refine (.atom ⟨"cat.other"⟩) ⟨"clf.latest"⟩) := by
  native_decide

example : !categoryIdMatchesExpression ⟨"cat.host"⟩ (.atom ⟨"cat.other"⟩) := by
  native_decide

example : !categoryIdMatchesExpression ⟨"cat.named"⟩ (.opaque ⟨"cat.other"⟩) := by
  native_decide

example : duplicateOpaquePortId
    [⟨"port.same"⟩, ⟨"port.same"⟩] = some ⟨"port.same"⟩ := by
  native_decide

partial def CategoryExpr.isRegistered (state : SemanticState) : CategoryExpr → Bool
  | .atom id =>
      state.categories.any (·.id == id) || state.opaqueCategories.any (·.id == id)
  | .familyApp family args =>
      (state.categoryFamily? family).any fun entry =>
        CategoryFamilySchema.parameterArgsValid args entry.schema
  | .familyTotal family => (state.categoryFamily? family).isSome
  | .classifierTotal classifier => (state.classifier? classifier).isSome
  | .refine base classifier =>
      base.isRegistered state &&
        (state.classifier? classifier).isSome
  | .opaque id => state.categories.any (·.id == id) || state.opaqueCategories.any (·.id == id)
  | .construct constructor args =>
      (state.constructor? constructor).any fun entry =>
        entry.signature.size == args.size &&
          (entry.signature.zip args).all fun (kind, arg) =>
            match kind, arg with
            | .category, .category category => category.isRegistered state
            | .object, .object _ => true
            | .functor, .functor id => (state.functor? id).isSome
            | _, _ => false

/- The schema rejects a module whose base is not the selected ring. -/
example : !CategoryFamilySchema.parameterArgsValid #[.variable ParameterId.r]
    .commRingModule := by decide

/- A ring family cannot accept a dependent module parameter. -/
example : !CategoryFamilySchema.parameterArgsValid #[.variable ParameterId.r, .variable ParameterId.w]
    .ring := by decide

/-- Validate references within a typed functor expression against prior persistent entries. -/
partial def FunctorExpr.referencesValid (state : SemanticState)
    {source target : CategoryExpr} : FunctorExpr source target → Bool
  | .identity _ => true
  | .atomic _ => true
  | .classifierForget classifier host =>
      (state.classifier? classifier).any fun entry => sameEndpoint entry.host host
  | .opaquePort id =>
      match state.opaquePort? id with
      | some entry => denotesCategory source entry.source && denotesCategory target entry.target
      | none => false
  | .familyFibreInclusion family args =>
      (state.categoryFamily? family).any fun entry =>
        CategoryFamilySchema.parameterArgsValid args entry.schema
  | .familyReindex family _ sourceArgs targetArgs =>
      (state.categoryFamily? family).any fun entry =>
        CategoryFamilySchema.parameterArgsValid sourceArgs entry.schema &&
          CategoryFamilySchema.parameterArgsValid targetArgs entry.schema
  | .comp left right => left.referencesValid state && right.referencesValid state
  | .constructMap constructor functor =>
      (state.constructor? constructor).isSome && functor.referencesValid state

/-- Validate the cospan references of a pullback category before it is persisted. -/
partial def CategoryExpr.referencesValid (state : SemanticState) : CategoryExpr → Bool
  | .atom _ => true
  | .classifierTotal classifier => (state.classifier? classifier).isSome
  | .opaque _ => true
  | .familyApp family args =>
      match state.categoryFamily? family with
      | some entry => CategoryFamilySchema.parameterArgsValid args entry.schema
      | none => false
  | .familyTotal family => (state.categoryFamily? family).isSome
  | .construct constructor args =>
      (state.constructor? constructor).isSome &&
        args.all fun arg =>
          match arg with
          | .category category => category.referencesValid state
          | _ => true
  | .refine base classifier =>
      base.referencesValid state &&
        (state.classifier? classifier).any fun entry =>
          refinementHostInChain state entry.host base && entry.host.referencesValid state

private def SemanticState.apply : SemanticState → SemanticEntry → SemanticState
  | s, .category e => { s with categories := s.categories.push e }
  | s, .categoryFamily e => { s with categoryFamilies := s.categoryFamilies.push e }
  | s, .classifier e => { s with classifiers := s.classifiers.push e }
  | s, .functor e => { s with functors := s.functors.push e }
  | s, .opaque e => { s with opaqueCategories := s.opaqueCategories.push e }
  | s, .fibration e => { s with fibrations := s.fibrations.push e }
  | s, .constructor e => { s with constructors := s.constructors.push e }
  | s, .presentation e => { s with presentations := s.presentations.push e }
  | s, .construction e => { s with constructions := s.constructions.push e }
  | s, .method e => { s with methods := s.methods.push e }
  | s, .property e => { s with properties := s.properties.push e }
  | s, .lift e => { s with lifts := s.lifts.push e }
  | s, .cell e => { s with cells := s.cells.push e }
  | s, .limit e => { s with limits := s.limits.push e }
  | s, .adjunction e => { s with adjunctions := s.adjunctions.push e }
  | s, .object e => { s with objects := s.objects.push e }
  | s, .literal e => { s with literals := s.literals.push e }
  | s, .numeral e => { s with numerals := s.numerals.push e }
  | s, .graphLiteral e => { s with graphLiterals := s.graphLiterals.push e }
  | s, .morphism e => { s with morphisms := s.morphisms.push e }
  | s, .operation e => { s with operations := s.operations.push e }
  | s, .inclusion e => { s with inclusions := s.inclusions.push e }
  | s, .powerObject e => { s with powerObjects := s.powerObjects.push e }
  | s, .subsetLiteral e => { s with subsetLiterals := s.subsetLiterals.push e }
  | s, .binder e => { s with binders := s.binders.push e }

def SemanticState.entries (state : SemanticState) : List SemanticEntry :=
  state.categories.toList.map SemanticEntry.category ++
    state.categoryFamilies.toList.map SemanticEntry.categoryFamily ++
    state.classifiers.toList.map SemanticEntry.classifier ++
    state.functors.toList.map SemanticEntry.functor ++
    state.opaqueCategories.toList.map SemanticEntry.opaque ++
    state.fibrations.toList.map SemanticEntry.fibration ++
    state.constructors.toList.map SemanticEntry.constructor ++
    state.presentations.toList.map SemanticEntry.presentation ++
    state.constructions.toList.map SemanticEntry.construction ++
    state.methods.toList.map SemanticEntry.method ++
    state.properties.toList.map SemanticEntry.property ++
    state.lifts.toList.map SemanticEntry.lift ++
    state.cells.toList.map SemanticEntry.cell ++
    state.limits.toList.map SemanticEntry.limit ++
    state.adjunctions.toList.map SemanticEntry.adjunction ++
    state.objects.toList.map SemanticEntry.object ++
    state.literals.toList.map SemanticEntry.literal ++
    state.numerals.toList.map SemanticEntry.numeral ++
    state.graphLiterals.toList.map SemanticEntry.graphLiteral ++
    state.morphisms.toList.map SemanticEntry.morphism ++
    state.operations.toList.map SemanticEntry.operation ++
    state.inclusions.toList.map SemanticEntry.inclusion ++
    state.powerObjects.toList.map SemanticEntry.powerObject ++
    state.subsetLiterals.toList.map SemanticEntry.subsetLiteral ++
    state.binders.toList.map SemanticEntry.binder

def semanticEntryPairAllowed : SemanticEntry → SemanticEntry → Bool
  | .category category, right =>
      match right with
      | .opaque opaqueEntry => opaqueCategoryMatchesCategory category opaqueEntry
      | _ => false
  | .opaque opaqueEntry, right =>
      match right with
      | .category category => opaqueCategoryMatchesCategory category opaqueEntry
      | _ => false
  | _, _ => false

def duplicateSemanticEntryId : List SemanticEntry → Option String
  | [] => none
  | entry :: entries =>
      if entries.any fun other =>
          other.stableId == entry.stableId && !semanticEntryPairAllowed entry other then
        some entry.stableId
      else duplicateSemanticEntryId entries

def SemanticState.duplicateEntryId (state : SemanticState) : Option String :=
  duplicateSemanticEntryId state.entries

/-- Whether this entry's stable ID conflicts with a retained registry entry. -/
def SemanticState.hasEntryId : SemanticState → SemanticEntry → Bool
  | state, entry => state.entries.any fun existing =>
      existing.stableId == entry.stableId && !semanticEntryPairAllowed existing entry

private def duplicateImportedOpaquePortId (as : Array (Array SemanticEntry)) : Option OpaquePortId :=
  duplicateOpaquePortId
    (SemanticState.opaquePortIds (mkStateFromImportedEntries SemanticState.apply {} as))

private def duplicateImportedOpaqueCategoryId (as : Array (Array SemanticEntry)) : Option CategoryId :=
  duplicateOpaqueCategoryId
    ((mkStateFromImportedEntries SemanticState.apply {} as).opaqueCategories.toList.map (·.id))

private def importedOpaquePortProbeEntries : Array (Array SemanticEntry) := #[
  #[SemanticEntry.opaque {
    id := ⟨"cat.first"⟩, declaration := ``sameEndpoint, realization := ``sameEndpoint,
    ports := #[StructuralPortEntry.mk ⟨"port.imported"⟩ (.atom ⟨"cat.first"⟩)
      (.atom ⟨"cat.first"⟩) ``sameEndpoint ``sameEndpoint "probe"],
    reason := "probe",}],
  #[SemanticEntry.opaque {
    id := ⟨"cat.second"⟩, declaration := ``sameEndpoint, realization := ``sameEndpoint,
    ports := #[StructuralPortEntry.mk ⟨"port.imported"⟩ (.atom ⟨"cat.second"⟩)
      (.atom ⟨"cat.second"⟩) ``sameEndpoint ``sameEndpoint "probe"],
    reason := "probe",}] ]

example : duplicateImportedOpaquePortId importedOpaquePortProbeEntries =
    some ⟨"port.imported"⟩ := by
  native_decide

private def duplicateImportedStableIdProbeEntries : Array (Array SemanticEntry) := #[
  #[SemanticEntry.category {
    id := ⟨"probe.duplicate"⟩,
    declaration := ``sameEndpoint, expression := .atom ⟨"probe.duplicate"⟩,
    realization := ``sameEndpoint,}],
  #[SemanticEntry.classifier {
    id := ⟨"probe.duplicate"⟩,
    declaration := ``sameEndpoint, host := .atom ⟨"probe.duplicate"⟩,
    realization := ``sameEndpoint,}]]

example : SemanticState.duplicateEntryId
    (mkStateFromImportedEntries SemanticState.apply {} duplicateImportedStableIdProbeEntries) =
    some "probe.duplicate" := by
  native_decide

private def allRegistryKindsDuplicateProbeState : SemanticState :=
  { categories := #[{
      id := ⟨"probe.all-kinds"⟩,
      declaration := ``sameEndpoint, expression := .atom ⟨"probe.all-kinds"⟩,
      realization := ``sameEndpoint,}]
    categoryFamilies := #[{
      id := ⟨"probe.all-kinds"⟩, schema := .ring,
      realization := ``sameEndpoint, transport := ``sameEndpoint,
      transportSemantics := .restrictionOfScalars }]
    classifiers := #[{
      id := ⟨"probe.all-kinds"⟩,
      declaration := ``sameEndpoint, host := .atom ⟨"probe.all-kinds"⟩,
      realization := ``sameEndpoint,}]
    functors := #[{
      id := ⟨"probe.all-kinds"⟩,
      source := .atom ⟨"probe.all-kinds"⟩, target := .atom ⟨"probe.all-kinds"⟩,
      declaration := ``sameEndpoint, realization := ``sameEndpoint,
      expression := .atomic ⟨"probe.all-kinds"⟩ }]
    opaqueCategories := #[{
      id := ⟨"probe.all-kinds"⟩, declaration := ``sameEndpoint,
      realization := ``sameEndpoint, ports := #[], reason := "probe",}] }

example : allRegistryKindsDuplicateProbeState.duplicateEntryId = some "probe.all-kinds" := by
  decide

private def localCrossKindDuplicateProbeState : SemanticState :=
  { categories := #[{
      id := ⟨"probe.local-duplicate"⟩,
      declaration := ``sameEndpoint, expression := .atom ⟨"probe.local-duplicate"⟩,
      realization := ``sameEndpoint,}] }

private def localCrossKindDuplicateProbeEntry : SemanticEntry := .classifier {
  id := ⟨"probe.local-duplicate"⟩,
  declaration := ``sameEndpoint, host := .atom ⟨"probe.local-duplicate"⟩,
  realization := ``sameEndpoint,}

example : localCrossKindDuplicateProbeState.hasEntryId localCrossKindDuplicateProbeEntry := by
  native_decide

private def localNamedOpaqueCompanionProbeState : SemanticState :=
  { categories := #[{
      id := ⟨"probe.local-companion"⟩,
      declaration := ``sameEndpoint, expression := .opaque ⟨"probe.local-companion"⟩,
      realization := ``sameEndpoint,}] }

private def localNamedOpaqueCompanionProbeEntry : SemanticEntry := .opaque {
  id := ⟨"probe.local-companion"⟩, declaration := ``sameEndpoint,
  realization := ``sameEndpoint, ports := #[], reason := "probe",}

example : !localNamedOpaqueCompanionProbeState.hasEntryId
    localNamedOpaqueCompanionProbeEntry := by
  native_decide

example : !opaqueCategoryMatchesCategory
    { id := ⟨"cat.fake.opaque"⟩,
      declaration := ``sameEndpoint, expression := .opaque ⟨"existing"⟩,
      realization := ``sameEndpoint,}
    { id := ⟨"cat.fake.opaque"⟩, declaration := ``sameEndpoint,
      realization := ``sameEndpoint, ports := #[], reason := "probe",} := by
  have differentIds : !((.opaque ⟨"existing"⟩ : CategoryExpr).syntacticEq
      (.opaque ⟨"cat.fake.opaque"⟩)) := by
    native_decide
  simp [opaqueCategoryMatchesCategory, differentIds]

def validatePersistedSemanticState (state : SemanticState) : Except String Unit := do
  if let some id := state.duplicateEntryId then
    throw s!"duplicate normalized-category registry ID {id}"
  if let some _ := state.duplicateCategoryExpression then
    throw "duplicate normalized-category registry expression"
  if let some id := duplicateOpaquePortId state.opaquePortIds then
    throw s!"duplicate opaque port ID {id.raw}"
  if let some id := state.duplicateClassifierAndHost then
    throw s!"duplicate normalized registry classifier/host identity {id}"
  for category in state.categories do
    let isSelf := match category.expression with
      | .atom id | .opaque id => id == category.id
      | _ => false
    unless categoryIdMatchesExpression category.id category.expression do
      throw s!"category entry {category.id.raw} does not use its own category expression ID"
    unless isSelf ||
        (category.expression.isRegistered state && category.expression.referencesValid state) do
      throw s!"category entry {category.id.raw} has an unresolved registry reference"
    match category.expression with
    | .opaque _ =>
        unless (state.opaqueCategories.filter (opaqueCategoryMatchesCategory category)).size == 1 do
          throw s!"opaque category entry {category.id.raw} has no unique matching companion"
    | _ => pure ()
  for functor in state.functors do
    unless functor.source.isRegistered state && functor.target.isRegistered state &&
        functor.source.referencesValid state && functor.target.referencesValid state &&
        functor.expression.referencesValid state do
      throw s!"functor entry {functor.id.raw} has an unresolved registry reference"
  for classifier in state.classifiers do
    unless classifier.host.isRegistered state && classifier.host.referencesValid state do
      throw s!"classifier entry {classifier.id.raw} has an unresolved registry reference"
  for opaqueEntry in state.opaqueCategories do
    let some category := state.categories.find? (·.id == opaqueEntry.id)
      | throw s!"opaque category entry {opaqueEntry.id.raw} has no registered category"
    unless opaqueCategoryMatchesCategory category opaqueEntry do
      throw s!"opaque category entry {opaqueEntry.id.raw} does not match its registered category"
    unless opaqueEntry.ports.toList.all fun port =>
        port.source.syntacticEq (.opaque opaqueEntry.id) &&
          port.source.isRegistered state && port.target.isRegistered state do
      throw s!"opaque category entry {opaqueEntry.id.raw} has an invalid port source or endpoint"
  for fibration in state.fibrations do
    unless (state.functor? fibration.projection).isSome do
      throw s!"fibration entry {fibration.id.raw} has an unregistered projection"
  for method in state.methods do
    unless (state.functor? method.functor).isSome do
      throw s!"method entry {method.id.raw} names an unregistered functor"
  for object in state.objects do
    unless state.categories.any (·.id == object.category) do
      throw s!"object entry {object.id.raw} names an unregistered category"
  for adjunction in state.adjunctions do
    unless (state.functor? adjunction.left).isSome && (state.functor? adjunction.right).isSome do
      throw s!"adjunction entry {adjunction.id.raw} names an unregistered functor"
  for cell in state.cells do
    unless (cell.left ++ cell.right).all (·.isRegisteredIn state) do
      throw s!"cell entry {cell.id.raw} names an unregistered functor"
  for property in state.properties do
    unless (state.classifier? property.classifier).isSome do
      throw s!"property entry {property.id.raw} names an unregistered classifier"
  pure ()

private def registryValidationFailed (result : Except String Unit) : Bool :=
  match result with
  | .error _ => true
  | .ok _ => false

private def persistedOrphanOpaqueExpressionProbeState : SemanticState :=
  { categories := #[{
      id := ⟨"probe.persisted.orphan"⟩,
      declaration := ``sameEndpoint, expression := .opaque ⟨"probe.persisted.orphan"⟩,
      realization := ``sameEndpoint }] }

example : registryValidationFailed
    (validatePersistedSemanticState persistedOrphanOpaqueExpressionProbeState) := by
  decide

private def persistedWrongOpaquePortOwnerProbeState : SemanticState :=
  { categories := #[{
      id := ⟨"probe.persisted.owner"⟩,
      declaration := ``sameEndpoint, expression := .opaque ⟨"probe.persisted.owner"⟩,
      realization := ``sameEndpoint }]
    opaqueCategories := #[{
      id := ⟨"probe.persisted.owner"⟩, declaration := ``sameEndpoint,
      realization := ``sameEndpoint,
      ports := #[StructuralPortEntry.mk ⟨"probe.persisted.port"⟩
        (.atom ⟨"probe.persisted.owner"⟩) (.atom ⟨"probe.persisted.owner"⟩)
        ``sameEndpoint ``sameEndpoint "probe"],
      reason := "probe" }] }

example : registryValidationFailed
    (validatePersistedSemanticState persistedWrongOpaquePortOwnerProbeState) := by
  native_decide

private def importedWrongOpaquePortOwnerProbeEntries : Array (Array SemanticEntry) := #[
  #[SemanticEntry.category {
    id := ⟨"probe.imported.owner"⟩,
    declaration := ``sameEndpoint, expression := .opaque ⟨"probe.imported.owner"⟩,
    realization := ``sameEndpoint }],
  #[SemanticEntry.opaque {
    id := ⟨"probe.imported.owner"⟩, declaration := ``sameEndpoint,
    realization := ``sameEndpoint,
    ports := #[StructuralPortEntry.mk ⟨"probe.imported.port"⟩
      (.atom ⟨"probe.imported.owner"⟩) (.atom ⟨"probe.imported.owner"⟩)
      ``sameEndpoint ``sameEndpoint "probe"],
    reason := "probe" }]]

example : registryValidationFailed
    (validatePersistedSemanticState
      (mkStateFromImportedEntries SemanticState.apply {} importedWrongOpaquePortOwnerProbeEntries)) := by
  native_decide

private initialize semanticExt : SimplePersistentEnvExtension SemanticEntry SemanticState ←
  registerSimplePersistentEnvExtension {
    addEntryFn := SemanticState.apply
    addImportedFn := fun as =>
      let state := mkStateFromImportedEntries SemanticState.apply {} as
      match validatePersistedSemanticState state with
      | .error message => panic! s!"invalid normalized-category registry in imported modules: {message}"
      | .ok () => state
}

/-- The registry state of the current environment, read-only. The only write path is
`addSemanticEntryChecked`, through the `normalized_registry` command. -/
def semanticState : CoreM SemanticState :=
  return semanticExt.getState (← getEnv)

/-- The first cross-entry reference that does not resolve, as `row: unresolved field`.

`validatePersistedSemanticState` covers a subset of the registry's references; this covers every
ID-bearing field the entry types hold, so a consumer folding derived rows cannot carry a dangling
ownership edge: an inclusion over an unregistered superobject, a power object over an
unregistered object or truth object, an operation refining an unregistered operation, a subset
literal over an unregistered power object, a presentation over unregistered endpoints, an object
refinement over an unregistered base, a numeral over an unregistered category, or a category
expression naming an unregistered category. -/
def SemanticState.unresolvedReference (state : SemanticState) : Option String := Id.run do
  let categoryOk (c : CategoryId) : Bool := state.categories.any (·.id == c)
  let objectOk (o : ObjectId) : Bool := state.objects.any (·.id == o)
  let operationOk (o : OperationId) : Bool := state.operations.any (·.id == o)
  let edgeOk (e : EdgeRef) : Bool := e.isRegisteredIn state
  let edgesOk (es : Array EdgeRef) : Bool := es.all edgeOk
  let exprOk (e : CategoryExpr) : Bool := e.isRegistered state && e.referencesValid state
  let fail (owner field : String) : Option String := some s!"{owner}: unresolved {field}"
  for limit in state.limits do
    unless categoryOk limit.category do return fail limit.id.raw "category"
  for literal in state.literals do
    unless categoryOk literal.category do return fail literal.id.raw "category"
  for numeral in state.numerals do
    if let some over := numeral.over then
      unless categoryOk over do return fail numeral.id.raw "category"
  for literal in state.graphLiterals do
    unless categoryOk literal.category do return fail literal.id.raw "category"
  for binder in state.binders do
    unless categoryOk binder.category do return fail binder.id.raw "category"
  for inclusion in state.inclusions do
    unless categoryOk inclusion.category do return fail inclusion.id.raw "category"
    unless objectOk inclusion.sub do return fail inclusion.id.raw "subobject"
    unless objectOk inclusion.super do return fail inclusion.id.raw "superobject"
  for operation in state.operations do
    unless categoryOk operation.category do return fail operation.id.raw "category"
    if let some result := operation.result then
      unless objectOk result do return fail operation.id.raw "result object"
    if let some refines := operation.refines then
      unless operationOk refines.base do return fail operation.id.raw "refined operation"
      unless edgesOk refines.route do return fail operation.id.raw "refinement route"
  for morphism in state.morphisms do
    unless categoryOk morphism.category do return fail morphism.id.raw "category"
  for power in state.powerObjects do
    unless objectOk power.object do return fail power.id.raw "object"
    unless objectOk power.omega do return fail power.id.raw "truth object"
  for literal in state.subsetLiterals do
    unless state.powerObjects.any (·.id == literal.powerObject) do
      return fail literal.id.raw "power object"
  for presentation in state.presentations do
    unless objectOk presentation.source do return fail presentation.id.raw "source object"
    unless objectOk presentation.target do return fail presentation.id.raw "target object"
  for object in state.objects do
    if let some refines := object.refines then
      unless objectOk refines.base do return fail object.id.raw "refined object"
      unless edgesOk refines.route do return fail object.id.raw "refinement route"
    -- A functorially presented object names a functor *and* a route of edges from it to the
    -- object's own category; both are references.
    if let some presentation := object.functorPresentation then
      unless state.functors.any (·.id == presentation.functor) do
        return fail object.id.raw "presenting functor"
      unless edgesOk presentation.route do
        return fail object.id.raw "functorial presentation route"
  for opaqueRow in state.opaqueCategories do
    for port in opaqueRow.ports do
      unless exprOk port.source do return fail port.id.raw "source category"
      unless exprOk port.target do return fail port.id.raw "target category"
  for method in state.methods do
    unless exprOk method.owner do return fail method.id.raw "owner category"
  for property in state.properties do
    if let some receiver := property.receiver then
      unless exprOk receiver do return fail property.id.raw "receiver category"
  for lift in state.lifts do
    unless edgeOk lift.edge do return fail lift.id.raw "edge"
  for construction in state.constructions do
    unless exprOk construction.target do return fail construction.id.raw "target category"
  for classifier in state.classifiers do
    unless exprOk classifier.host do return fail classifier.id.raw "host category"
  for cell in state.cells do
    unless exprOk cell.source do return fail cell.id.raw "source category"
    unless exprOk cell.target do return fail cell.id.raw "target category"
  return none

/-- The registry state obtained by replaying checked entries in registration order. A
downstream consumer replays the rows it read (see `RegistrySnapshot`) together with the rows
it derives, then validates the result. -/
def SemanticState.ofEntries (entries : Array SemanticEntry) : SemanticState :=
  entries.foldl SemanticState.apply {}

/-- Fail-loud check of a whole entry sequence: duplicate stable IDs, duplicate category
expressions, unresolved registry references, unbalanced opaque companions, and every
ID-bearing field of every row (`SemanticState.unresolvedReference`). This is the check a
consumer's fold runs over a snapshot plus its own derived rows. -/
def validateEntries (entries : Array SemanticEntry) : Except String Unit :=
  let state := SemanticState.ofEntries entries
  match validatePersistedSemanticState state with
  | .error message => .error message
  | .ok () =>
      match state.unresolvedReference with
      | some message => .error s!"dangling registry reference: {message}"
      | none => .ok ()

/-- The result type of a declaration after exposing all of its parameters. -/
def declarationResultType (declaration : Name) : MetaM Expr := do
  let info ← getConstInfo declaration
  forallTelescopeReducing info.type fun _ result => pure result

/-- Require a declaration to return an actual category object. -/
def ensureCategoryDeclaration (declaration : Name) : MetaM Unit := do
  let result ← declarationResultType declaration
  unless result.isConstOf ``LeanCategories.ObjCat do
    throwError "registry declaration {declaration} must return ObjCat, but returns {result}"

/-- Require a category-realization declaration to have the typed witness form. -/
def ensureCategoryRealization (realization : Name) : MetaM Unit := do
  let result ← declarationResultType realization
  unless result.isAppOf ``CasCatalogue.CategoryRealization do
    throwError
      "registry realization {realization} must return CategoryRealization ..., but returns {result}"

def validateRegisteredCategoryEndpointRealization (state : SemanticState) (expression : CategoryExpr)
    (category realization : Expr) : MetaM Unit := do
  let realizationType ← withTransparency .all <| whnf (← inferType realization)
  unless realizationType.isAppOf ``CasCatalogue.CategoryRealization do
    throwError "category endpoint realization is not a CategoryRealization"
  let realizationArgs := realizationType.getAppArgs
  unless realizationArgs.size == 2 do
    throwError "category endpoint realization has malformed parameters"
  unless ← withTransparency .all <| isDefEq (Lean.toExpr expression) realizationArgs[0]! do
    throwError "category endpoint realization has the wrong expression"
  unless ← withTransparency .all <| isDefEq category realizationArgs[1]! do
    throwError "category endpoint realization has the wrong category"
  let familyFibre ← withTransparency .all do
    mkAppM ``CasCatalogue.CategoryRealization.familyFibre #[realization]
  let familyFibre ← withTransparency .all <| whnf familyFibre
  match expression with
  | .familyApp family familyArgs =>
      let familyEntry ← match state.categoryFamily? family with
        | some entry => pure entry
        | none => throwError "family endpoint has no registered family"
      unless CategoryFamilySchema.parameterArgsValid familyArgs familyEntry.schema do
        throwError "family endpoint has invalid parameter quotations"
      unless familyFibre.isAppOf ``Option.some do
        throwError "family endpoint realization has no typed fibre witness"
      let packed := familyFibre.getAppArgs.back!
      let witness := packed.getAppArgs.back!
      let witnessType ← withTransparency .all <| inferType witness
      let witnessTypeArgs := witnessType.getAppArgs
      unless witnessTypeArgs.size >= 5 do
        throwError "family endpoint realization has a malformed fibre witness"
      let witnessIdentifier := witnessTypeArgs[1]!
      let witnessRealization := witnessTypeArgs[4]!
      let familyValue ← mkAppM ``CasCatalogue.CategoryFamilyId.mk #[mkStrLit family.raw]
      unless ← withTransparency .all <| isDefEq witnessIdentifier familyValue do
        throwError "family endpoint realization has the wrong family witness"
      let registeredRealization ← mkConstWithFreshMVarLevels familyEntry.realization
      unless ← withTransparency .all <| isDefEq witnessRealization registeredRealization do
        throwError "family endpoint realization is not the exact registered family realization"
      let witnessArguments ← withTransparency .all do
        mkAppM ``CasCatalogue.CategoryFamilyFibreWitness.arguments #[witness]
      unless ← withTransparency .all <| isDefEq (Lean.toExpr familyArgs) witnessArguments do
        throwError "family endpoint realization has unrelated symbolic arguments"
      let categoryEq ← withTransparency .all do
        mkAppM ``CasCatalogue.CategoryFamilyFibreWitness.category_eq #[witness]
      let categoryEqType ← withTransparency .all <| inferType categoryEq
      unless categoryEqType.isEq do
        throwError "family endpoint realization has no category equality witness"
      unless ← withTransparency .all <| isDefEq categoryEqType.getAppArgs[1]! category do
        throwError "family endpoint realization has the wrong category witness"
  | _ =>
      let entry ← match state.category? expression with
        | some entry => pure entry
        | none => throwError "category endpoint has no registered category realization"
      let registeredRealization ← mkConstWithFreshMVarLevels entry.realization
      let registeredType ← inferType registeredRealization
      let (parameters, _, _) ← forallMetaTelescopeReducing registeredType
      let registeredValue := mkAppN registeredRealization parameters
      unless ← withTransparency .all <| isDefEq realization registeredValue do
        throwError
          "category endpoint realization is not the exact registered realization {entry.realization}"
      unless familyFibre.isAppOfArity ``Option.none 1 do
        throwError "non-family endpoint realization has a family fibre witness"

def validateClassifierTotalEndpointRealization (state : SemanticState)
    (classifier : ClassifierId) (category realization : Expr) : MetaM Unit := do
  let classifierEntry ← match state.classifier? classifier with
    | some entry => pure entry
    | none => throwError "classifier endpoint {classifier.raw} has no registered classifier"
  let realizationType ← withTransparency .all <| whnf (← inferType realization)
  unless realizationType.isAppOf ``CasCatalogue.CategoryRealization do
    throwError "classifier total realization is not a CategoryRealization"
  let realizationArgs := realizationType.getAppArgs
  unless realizationArgs.size == 2 do
    throwError "classifier total realization has malformed parameters"
  let expression : CategoryExpr := .classifierTotal classifier
  unless ← withTransparency .all <| isDefEq (Lean.toExpr expression) realizationArgs[0]! do
    throwError "classifier total realization has the wrong expression"
  unless ← withTransparency .all <| isDefEq category realizationArgs[1]! do
    throwError "classifier total realization has the wrong category"
  let registeredConstant ← mkConstWithFreshMVarLevels classifierEntry.realization
  let registeredType ← inferType registeredConstant
  let (parameters, _, _) ← forallMetaTelescopeReducing registeredType
  let registeredValue := mkAppN registeredConstant parameters
  let registeredTotal ← withTransparency .all do
    mkAppM ``CasCatalogue.ClassifierRealization.totalRealization #[registeredValue]
  unless ← withTransparency .all <| isDefEq realization registeredTotal do
    throwError "classifier total realization is not the exact registered classifier realization"
  let familyFibre ← withTransparency .all do
    mkAppM ``CasCatalogue.CategoryRealization.familyFibre #[realization]
  let familyFibre ← withTransparency .all <| whnf familyFibre
  unless familyFibre.isAppOfArity ``Option.none 1 do
    throwError "non-family classifier total realization has a family fibre witness"

def validateRefinementEndpointRealization (state : SemanticState)
    (base : CategoryExpr) (classifier : ClassifierId) : MetaM Unit := do
  let classifierEntry ← match state.classifier? classifier with
    | some entry => pure entry
    | none => throwError "refinement classifier {classifier.raw} has no registered classifier"
  unless refinementHostInChain state classifierEntry.host base do
    throwError "refinement classifier {classifier.raw} has no registered host ancestry"

/-- A constructed category `.construct c args` must be definitionally the constructor's
semantics applied to the registered denotations of its arguments: a category argument is the
registered declaration of that category expression, a functor argument the registered
declaration of that functor, and an object argument ranges over the declaration's own
parameters. -/
def validateConstructedCategory (state : SemanticState) (constructor : ConstructorId)
    (args : Array ConstructorArg) (category : Expr) : MetaM Unit := do
  let entry ← match state.constructor? constructor with
    | some entry => pure entry
    | none => throwError "constructed category uses unregistered constructor {constructor.raw}"
  unless entry.signature.size == args.size do
    throwError "constructor {constructor.raw} applied to the wrong number of arguments"
  let semanticsConstant ← mkConstWithFreshMVarLevels entry.semantics
  let (semanticsArgs, binderInfos, _) ←
    forallMetaTelescopeReducing (← inferType semanticsConstant)
  let explicitArgs := (semanticsArgs.zip binderInfos).filter (·.2.isExplicit) |>.map (·.1)
  unless explicitArgs.size == args.size do
    throwError "constructor {constructor.raw} semantics has the wrong arity"
  for (arg, target) in args.zip explicitArgs do
    match arg with
    | .category categoryExpr =>
        let categoryEntry ← match state.category? categoryExpr with
          | some e => pure e
          | none => throwError
              "constructor {constructor.raw} argument is not a registered category"
        let declarationConstant ← mkConstWithFreshMVarLevels categoryEntry.declaration
        let (declarationArgs, _, _) ←
          forallMetaTelescopeReducing (← inferType declarationConstant)
        unless ← withTransparency .all <|
            isDefEq target (mkAppN declarationConstant declarationArgs) do
          throwError "constructor {constructor.raw} category argument does not match"
    | .functor functorId =>
        let functorEntry ← match state.functor? functorId with
          | some e => pure e
          | none => throwError
              "constructor {constructor.raw} argument is not a registered functor"
        let declarationConstant ← mkConstWithFreshMVarLevels functorEntry.declaration
        let (declarationArgs, _, _) ←
          forallMetaTelescopeReducing (← inferType declarationConstant)
        let declarationValue := mkAppN declarationConstant declarationArgs
        let declarationType ← whnf (← inferType declarationValue)
        let functorValue ← if declarationType.isAppOf ``CategoryTheory.Cat.Hom then
            mkAppM ``CategoryTheory.Cat.Hom.toFunctor #[declarationValue]
          else
            pure declarationValue
        unless ← withTransparency .all <| isDefEq target functorValue do
          throwError "constructor {constructor.raw} functor argument does not match"
    | .object _ => pure ()
  unless ← withTransparency .all <|
      isDefEq category (mkAppN semanticsConstant semanticsArgs) do
    throwError
      "constructed category is not {entry.semantics} applied to its registered arguments"

/-- A family-total endpoint must be the total category of the exact registered family
realization (`CategoryFamilyRealization.totalCat`). -/
def validateFamilyTotalEndpointRealization (state : SemanticState)
    (family : CategoryFamilyId) (category realization : Expr) : MetaM Unit := do
  let familyEntry ← match state.categoryFamily? family with
    | some entry => pure entry
    | none => throwError "family total {family.raw} has no registered family"
  let realizationType ← withTransparency .all <| whnf (← inferType realization)
  unless realizationType.isAppOf ``CasCatalogue.CategoryRealization do
    throwError "family total realization is not a CategoryRealization"
  let realizationArgs := realizationType.getAppArgs
  unless realizationArgs.size == 2 do
    throwError "family total realization has malformed parameters"
  let expression : CategoryExpr := .familyTotal family
  unless ← withTransparency .all <| isDefEq (Lean.toExpr expression) realizationArgs[0]! do
    throwError "family total realization has the wrong expression"
  unless ← withTransparency .all <| isDefEq category realizationArgs[1]! do
    throwError "family total realization has the wrong category"
  let registeredRealization ← mkConstWithFreshMVarLevels familyEntry.realization
  let registeredTotal ← withTransparency .all do
    mkAppM ``CasCatalogue.CategoryFamilyRealization.totalCat #[registeredRealization]
  unless ← withTransparency .all <| isDefEq category registeredTotal do
    throwError "family total {family.raw} is not the total category of its registered realization"
  let familyFibre ← withTransparency .all do
    mkAppM ``CasCatalogue.CategoryRealization.familyFibre #[realization]
  let familyFibre ← withTransparency .all <| whnf familyFibre
  unless familyFibre.isAppOfArity ``Option.none 1 do
    throwError "family total realization has a family fibre witness"

def validateCategoryEndpointRealization (state : SemanticState) (expression : CategoryExpr)
    (category realization : Expr) : MetaM Unit :=
  match expression with
  | .classifierTotal classifier =>
      validateClassifierTotalEndpointRealization state classifier category realization
  | .familyTotal family =>
      validateFamilyTotalEndpointRealization state family category realization
  | _ => validateRegisteredCategoryEndpointRealization state expression category realization

def validateRefinementDeclarationRealization (state : SemanticState)
    (expression : CategoryExpr) (declaration refinement : Name) : MetaM Unit := do
  let (expectedBase, expectedClassifier) ← match expression with
    | .refine base classifier => pure (base, classifier)
    | _ => throwError "refinement realization is attached to a non-refinement expression"
  let refinementConstant ← mkConstWithFreshMVarLevels refinement
  let refinementType ← inferType refinementConstant
  forallTelescopeReducing refinementType fun arguments refinementResult => do
    let refinementArgs := refinementResult.getAppArgs
    unless refinementArgs.size == 2 do
      throwError "refinement realization {refinement} has malformed parameters"
    unless ← withTransparency .all <| isDefEq (Lean.toExpr expression) refinementArgs[0]! do
      throwError "refinement realization {refinement} has the wrong expression"
    let declarationValue ← mkConstWithFreshMVarLevels declaration
    let declarationValue := mkAppN declarationValue arguments
    unless ← withTransparency .all <| isDefEq declarationValue refinementArgs[1]! do
      throwError "refinement declaration {declaration} has the wrong category"
    let refinementValue := mkAppN refinementConstant arguments
    let base ← withTransparency .all do
      mkAppM ``CasCatalogue.RefinementRealization.base #[refinementValue]
    let classifierId ← withTransparency .all do
      mkAppM ``CasCatalogue.RefinementRealization.classifierId #[refinementValue]
    unless ← withTransparency .all <| isDefEq base (Lean.toExpr expectedBase) do
      throwError "refinement realization {refinement} has the wrong base"
    unless ← withTransparency .all <| isDefEq classifierId (Lean.toExpr expectedClassifier) do
      throwError "refinement realization {refinement} has the wrong classifier"
    let classifier ← withTransparency .all do
      mkAppM ``CasCatalogue.RefinementRealization.classifier #[refinementValue]
    let classifierEntry ← match state.classifier? expectedClassifier with
      | some entry => pure entry
      | none => throwError "refinement realization {refinement} has an unregistered classifier"
    let classifierRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.RefinementRealization.classifierRealization #[refinementValue]
    let classifierRealizationType ← withTransparency .all <| inferType classifierRealization
    let classifierArgs := classifierRealizationType.getAppArgs
    unless classifierArgs.size == 4 do
      throwError "refinement realization {refinement} has malformed classifier data"
    unless ← withTransparency .all <| isDefEq classifierArgs[0]! (Lean.toExpr classifierEntry.host) do
      throwError "refinement realization {refinement} has the wrong classifier host"
    unless ← withTransparency .all <| isDefEq classifierArgs[1]! (Lean.toExpr expectedClassifier) do
      throwError "refinement realization {refinement} has the wrong classifier ID"
    let registeredConstant ← mkConstWithFreshMVarLevels classifierEntry.realization
    let registeredType ← inferType registeredConstant
    let (registeredParameters, _, _) ← forallMetaTelescopeReducing registeredType
    let registeredValue := mkAppN registeredConstant registeredParameters
    unless ← withTransparency .all <| isDefEq classifierRealization registeredValue do
      throwError "refinement realization {refinement} is not the exact registered classifier realization"
    let baseCategory ← withTransparency .all do
      mkAppM ``CasCatalogue.RefinementRealization.baseCategory #[refinementValue]
    let baseRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.RefinementRealization.baseRealization #[refinementValue]
    validateCategoryEndpointRealization state expectedBase baseCategory baseRealization
    let hostRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.ClassifierRealization.hostRealization #[classifierRealization]
    validateCategoryEndpointRealization state classifierEntry.host classifierArgs[2]!
      hostRealization
    let totalRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.ClassifierRealization.totalRealization #[classifierRealization]
    -- The total endpoint is the classifier's total category, not the classifier datum.
    let classifierTotal ← withTransparency .all do
      mkAppM ``LeanCategories.Classifier.total #[classifierArgs[3]!]
    validateClassifierTotalEndpointRealization state expectedClassifier classifierTotal
      totalRealization
    let baseToHost ← withTransparency .all do
      mkAppM ``CasCatalogue.RefinementRealization.baseToHost #[refinementValue]
    let reindexed ← withTransparency .all do
      mkAppM ``CasCatalogue.RefinementRealization.reindexed #[refinementValue]
    let expectedReindexed ← withTransparency .all do
      mkAppM ``LeanCategories.Classifier.reindex #[baseToHost, classifier]
    unless ← withTransparency .all <| isDefEq reindexed expectedReindexed do
      throwError "refinement realization {refinement} does not use Classifier.reindex"
    -- Audit finding 5: the pullback must be taken along the structural route from the base to
    -- the classifier's host. When the base is the host, that route is the identity.
    if expectedBase.syntacticEq classifierEntry.host then
      let identity ← withTransparency .all do
        mkAppM ``CategoryTheory.CategoryStruct.id #[baseCategory]
      unless ← withTransparency .all <| isDefEq baseToHost identity do
        throwError
          "refinement realization {refinement} reindexes along a non-identity functor from its host"
    else
      -- Otherwise the route must be a registered functor from the base to the host: the
      -- pullback is along declared structure, never an arbitrary functor.
      let mut matched := false
      for functorEntry in state.functors do
        if !matched && functorEntry.source.syntacticEq expectedBase &&
            functorEntry.target.syntacticEq classifierEntry.host then
          let declarationConstant ← mkConstWithFreshMVarLevels functorEntry.declaration
          let (declarationArgs, _, _) ←
            forallMetaTelescopeReducing (← inferType declarationConstant)
          let declarationValue := mkAppN declarationConstant declarationArgs
          let declarationType ← whnf (← inferType declarationValue)
          let routeFunctor ← if declarationType.isAppOf ``CategoryTheory.Cat.Hom then
              mkAppM ``CategoryTheory.Cat.Hom.toFunctor #[declarationValue]
            else
              pure declarationValue
          let baseFunctor ← withTransparency .all do
            mkAppM ``CategoryTheory.Cat.Hom.toFunctor #[baseToHost]
          if ← withTransparency .all <| isDefEq baseFunctor routeFunctor then
            matched := true
      unless matched do
        throwError
          "refinement realization {refinement} reindexes along a functor that is not a registered route from its base to its host"

def validateOpaquePortRealization (state : SemanticState) (entry : StructuralPortEntry) : MetaM Unit := do
  let realizationConstant ← mkConstWithFreshMVarLevels entry.realization
  let realizationType ← inferType realizationConstant
  forallTelescopeReducing realizationType fun arguments realizationResult => do
    let realizationValue := mkAppN realizationConstant arguments
    let realizationArgs := realizationResult.getAppArgs
    unless realizationArgs.size == 6 do
      throwError "opaque port realization {entry.realization} has malformed parameters"
    let expression : FunctorExpr entry.source entry.target := .opaquePort entry.id
    unless ← withTransparency .all <| isDefEq (Lean.toExpr entry.source) realizationArgs[0]! do
      throwError "opaque port realization {entry.realization} has the wrong source"
    unless ← withTransparency .all <| isDefEq (Lean.toExpr entry.target) realizationArgs[1]! do
      throwError "opaque port realization {entry.realization} has the wrong target"
    unless ← withTransparency .all <| isDefEq (Lean.toExpr expression) realizationArgs[2]! do
      throwError "opaque port realization {entry.realization} has the wrong expression"
    let declarationValue ← mkConstWithFreshMVarLevels entry.declaration
    let declarationValue := mkAppN declarationValue arguments
    let declarationType ← whnf (← inferType declarationValue)
    let realizedDeclarationValue ← if declarationType.isAppOf ``CategoryTheory.Cat.Hom then
        mkAppM ``CategoryTheory.Cat.Hom.toFunctor #[declarationValue]
      else
        pure declarationValue
    unless ← withTransparency .all <| isDefEq realizedDeclarationValue realizationArgs[5]! do
      throwError "opaque port declaration {entry.declaration} is not its realization"
    let sourceRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.FunctorRealization.sourceRealization #[realizationValue]
    let targetRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.FunctorRealization.targetRealization #[realizationValue]
    let sourceType ← withTransparency .all <| whnf (← inferType sourceRealization)
    let targetType ← withTransparency .all <| whnf (← inferType targetRealization)
    let sourceArgs := sourceType.getAppArgs
    let targetArgs := targetType.getAppArgs
    unless sourceArgs.size == 2 && targetArgs.size == 2 do
      throwError "opaque port endpoint realization has malformed parameters"
    validateCategoryEndpointRealization state entry.source sourceArgs[1]! sourceRealization
    validateCategoryEndpointRealization state entry.target targetArgs[1]! targetRealization

def validateCategoryDeclarationRealization (state : SemanticState) (expression : CategoryExpr)
    (declaration realization : Name) (familyRealization : Option Name) : MetaM Unit := do
  let realizationConstant ← mkConstWithFreshMVarLevels realization
  let realizationValue := realizationConstant
  let realizationType ← inferType realizationValue
  forallTelescopeReducing realizationType fun arguments realizationResult => do
    let realizationArgs := realizationResult.getAppArgs
    unless realizationArgs.size == 2 do
      throwError "registry realization {realization} has malformed CategoryRealization parameters"
    unless ← withTransparency .all <| isDefEq (Lean.toExpr expression) realizationArgs[0]! do
      throwError
        "registry category expression does not match realization {realization}"
    let declarationValue ← mkConstWithFreshMVarLevels declaration
    let declarationValue := mkAppN declarationValue arguments
    unless ← isDefEq declarationValue realizationArgs[1]! do
      throwError
        "registry category declaration {declaration} does not match realization {realization}"
    let realizationValue := mkAppN realizationConstant arguments
    match expression with
    | .classifierTotal classifier =>
        validateClassifierTotalEndpointRealization state classifier realizationArgs[1]!
          realizationValue
    | .refine base classifier =>
        validateRefinementEndpointRealization state base classifier
    | .familyTotal family =>
        validateFamilyTotalEndpointRealization state family realizationArgs[1]!
          realizationValue
    | .construct constructor args =>
        validateConstructedCategory state constructor args realizationArgs[1]!
    | .atom _ | .familyApp .. | .opaque _ => pure ()
    let familyFibre ← withTransparency .all do
      mkAppM ``CasCatalogue.CategoryRealization.familyFibre #[mkAppN realizationConstant arguments]
    let familyFibre ← withTransparency .all <| whnf familyFibre
    match expression, familyRealization with
    | .familyApp family familyArgs, some familyRealization => do
        let realizationValue := mkAppN realizationConstant arguments
        let witnessOption ← withTransparency .all do
          let witnessOption ←
            mkAppM ``CasCatalogue.CategoryRealization.familyFibre #[realizationValue]
          whnf witnessOption
        unless witnessOption.isAppOf ``Option.some do
          throwError
            "registry family category {declaration} lacks a typed fibre witness"
        let packedArgs := witnessOption.getAppArgs
        let packed := packedArgs.back!
        let packedFields := packed.getAppArgs
        unless packedFields.size >= 2 do
          throwError "registry family category {declaration} has malformed fibre witness"
        let witness := packedFields.back!
        let witnessType ← withTransparency .all <| inferType witness
        let witnessTypeArgs := witnessType.getAppArgs
        unless witnessTypeArgs.size >= 5 do
          throwError "registry family category {declaration} has malformed realization type"
        let witnessIdentifier := witnessTypeArgs[1]!
        let witnessRealization := witnessTypeArgs[4]!
        let familyValue ← mkAppM ``CasCatalogue.CategoryFamilyId.mk #[mkStrLit family.raw]
        unless ← withTransparency .all <| isDefEq witnessIdentifier familyValue do
          throwError "registry family category {declaration} has the wrong family witness"
        let familyConstant ← mkConstWithFreshMVarLevels familyRealization
        let registeredRealization := mkAppN familyConstant #[]
        unless ← withTransparency .all <| isDefEq witnessRealization registeredRealization do
          throwError "registry family category {declaration} has a non-registered family realization"
        let witnessArguments ← withTransparency .all do
          mkAppM ``CasCatalogue.CategoryFamilyFibreWitness.arguments #[witness]
        unless ← withTransparency .all <| isDefEq (Lean.toExpr familyArgs) witnessArguments do
          throwError "registry family category {declaration} has symbolic arguments unrelated to its fibre parameter"
        let categoryEq ← withTransparency .all do
          mkAppM ``CasCatalogue.CategoryFamilyFibreWitness.category_eq #[witness]
        let categoryEqType ← withTransparency .all <| inferType categoryEq
        unless categoryEqType.isEq do
          throwError "registry family category {declaration} has no category equality witness"
        unless ← withTransparency .all <| isDefEq categoryEqType.getAppArgs[1]! realizationArgs[1]! do
          throwError "registry family category {declaration} witness has the wrong category"
        let familyValue := witnessRealization
        let parameter ← withTransparency .all do
          mkAppM ``CasCatalogue.CategoryFamilyFibreWitness.parameter #[witness]
        let fibre ← withTransparency .all do
          mkAppM ``CasCatalogue.CategoryFamilyRealization.fibre #[familyValue, parameter]
        unless ← withTransparency .all <| isDefEq categoryEqType.getAppArgs[2]! fibre do
          throwError "registry family category {declaration} is not its selected family fibre"
    | .familyApp _ _, none =>
        throwError "registry family category {declaration} has no registered family realization"
    | _, some _ =>
        throwError "non-family category {declaration} carries a family fibre witness"
    | _, none =>
        unless familyFibre.isAppOfArity ``Option.none 1 do
          throwError "non-family category {declaration} has a non-empty family fibre witness"

/-- Require a functor-realization declaration to have the typed witness form. -/
def ensureFunctorRealization (realization : Name) : MetaM Unit := do
  let result ← declarationResultType realization
  unless result.isAppOf ``CasCatalogue.FunctorRealization do
    throwError
      "registry realization {realization} must return FunctorRealization ..., but returns {result}"

def FunctorExpr.classifierForget? {source target : CategoryExpr}
    : FunctorExpr source target → Option (ClassifierId × CategoryExpr)
  | .classifierForget classifier host => some (classifier, host)
  | _ => none

def FunctorExpr.identity? {source target : CategoryExpr}
    : FunctorExpr source target → Option CategoryExpr
  | .identity category => some category
  | _ => none

inductive FunctorExpr.RegistrationKind
  | identity
  | atomic
  | classifierForget (classifier : ClassifierId) (host : CategoryExpr)
  | opaquePort (port : OpaquePortId)
  | familyFibreInclusion (family : CategoryFamilyId)
  | familyReindex (family : CategoryFamilyId)
  | comp
  | constructMap

def FunctorExpr.registrationKind {source target : CategoryExpr} :
    FunctorExpr source target → FunctorExpr.RegistrationKind
  | .identity _ => .identity
  | .atomic _ => .atomic
  | .classifierForget classifier host => .classifierForget classifier host
  | .opaquePort port => .opaquePort port
  | .familyFibreInclusion family _ => .familyFibreInclusion family
  | .familyReindex family _ _ _ => .familyReindex family
  | .comp _ _ => .comp
  | .constructMap _ _ => .constructMap

/-- Require a registered fibre inclusion or reindexing to be exactly the canonical realization
(`canonical`) built from the registered family realization. -/
def validateFamilyFunctorRealization (state : SemanticState) (family : CategoryFamilyId)
    (canonical : Name) (realizationValue : Expr) : MetaM Unit := do
  let familyEntry ← match state.categoryFamily? family with
    | some entry => pure entry
    | none => throwError "family functor {family.raw} has no registered family"
  let canonicalConstant ← mkConstWithFreshMVarLevels canonical
  let (canonicalArgs, _, _) ← forallMetaTelescopeReducing (← inferType canonicalConstant)
  unless canonicalArgs.size > 3 do
    throwError "canonical family functor realization {canonical} has malformed parameters"
  let canonicalValue := mkAppN canonicalConstant canonicalArgs
  unless ← withTransparency .all <| isDefEq realizationValue canonicalValue do
    throwError
      "family functor {family.raw} is not the canonical realization {canonical} of its family"
  let registeredRealization ← mkConstWithFreshMVarLevels familyEntry.realization
  unless ← withTransparency .all <| isDefEq canonicalArgs[3]! registeredRealization do
    throwError "family functor {family.raw} is not built from its registered family realization"

def validateFunctorDeclarationRealization (state : SemanticState) {source target : CategoryExpr}
    (expression : FunctorExpr source target)
    (declaration realization : Name) : MetaM Unit := do
  let realizationConstant ← mkConstWithFreshMVarLevels realization
  let realizationType ← inferType realizationConstant
  forallTelescopeReducing realizationType fun arguments realizationResult => do
    let realizationValue := mkAppN realizationConstant arguments
    let realizationArgs := realizationResult.getAppArgs
    unless realizationArgs.size == 6 do
      throwError "registry realization {realization} has malformed FunctorRealization parameters"
    let expressionValue := Lean.toExpr expression
    let expressionType ← inferType expressionValue
    let expressionTypeArgs := expressionType.getAppArgs
    unless expressionTypeArgs.size == 2 do
      throwError "registry functor expression has malformed endpoints"
    unless ← withTransparency .all <| isDefEq expressionTypeArgs[0]! realizationArgs[0]! do
      throwError "registry functor source does not match realization {realization}"
    unless ← withTransparency .all <| isDefEq expressionTypeArgs[1]! realizationArgs[1]! do
      throwError "registry functor target does not match realization {realization}"
    unless ← withTransparency .all <| isDefEq expressionValue realizationArgs[2]! do
      throwError "registry functor expression does not match realization {realization}"
    let declarationValue ← mkConstWithFreshMVarLevels declaration
    let declarationValue := mkAppN declarationValue arguments
    let declarationType ← whnf (← inferType declarationValue)
    let declarationIsCatHom := declarationType.isAppOf ``CategoryTheory.Cat.Hom
    let realizedDeclarationValue ← if declarationIsCatHom then
        mkAppM ``CategoryTheory.Cat.Hom.toFunctor #[declarationValue]
      else
        pure declarationValue
    unless ← withTransparency .all <| isDefEq realizedDeclarationValue realizationArgs[5]! do
      throwError
          "registry functor declaration {declaration} is not the realized functor {realization}"
    let sourceRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.FunctorRealization.sourceRealization #[realizationValue]
    let targetRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.FunctorRealization.targetRealization #[realizationValue]
    let sourceType ← withTransparency .all <| whnf (← inferType sourceRealization)
    let targetType ← withTransparency .all <| whnf (← inferType targetRealization)
    let sourceArgs := sourceType.getAppArgs
    let targetArgs := targetType.getAppArgs
    unless sourceArgs.size == 2 && targetArgs.size == 2 do
      throwError "registry functor endpoint realization has malformed parameters"
    match expression.registrationKind with
    | .identity => do
        unless ← withTransparency .all <| isDefEq sourceArgs[1]! targetArgs[1]! do
          throwError "identity functor has distinct realized endpoint categories"
        let expectedIdentity ← withTransparency .all do
          mkAppM ``CategoryTheory.CategoryStruct.id #[sourceArgs[1]!]
        unless ← withTransparency .all <| isDefEq declarationValue expectedIdentity do
          throwError "identity functor declaration is not the endpoint identity"
    | .atomic => pure ()
    | .comp => pure ()
    | .constructMap =>
        throwError "a constructor's action on a functor is derived from the constructor, never \
          registered"
    | .familyFibreInclusion family =>
        validateFamilyFunctorRealization state family
          ``CasCatalogue.CategoryFamilyRealization.fibreInclusionRealization realizationValue
    | .familyReindex family =>
        validateFamilyFunctorRealization state family
          ``CasCatalogue.CategoryFamilyRealization.reindexRealization realizationValue
    | .classifierForget classifier host => do
        let classifierEntry ← match state.classifier? classifier with
          | some entry => pure entry
          | none => throwError "classifier forget {classifier.raw} has no registered classifier"
        unless host.syntacticEq classifierEntry.host do
          throwError "classifier forget {classifier.raw} has the wrong symbolic host"
        let classifierConstant ← mkConstWithFreshMVarLevels classifierEntry.realization
        let classifierType ← inferType classifierConstant
        let (parameters, _, _) ← forallMetaTelescopeReducing classifierType
        let classifierValue := mkAppN classifierConstant parameters
        let registeredForgetfulRealization ← withTransparency .all do
          mkAppM ``CasCatalogue.ClassifierRealization.forgetfulRealization #[classifierValue]
        unless ← withTransparency .all <| isDefEq realizationValue registeredForgetfulRealization do
          throwError
            "classifier forget {classifier.raw} is not the exact registered classifier forgetful realization"
    | .opaquePort port => do
            let portEntry ← match state.opaquePort? port with
          | some entry => pure entry
          | none => throwError "opaque port {port.raw} has no registered port declaration"
            unless portEntry.source.syntacticEq source && portEntry.target.syntacticEq target do
              throwError "opaque port {port.raw} has the wrong symbolic endpoints"
            unless declaration == portEntry.declaration && realization == portEntry.realization do
              throwError "opaque port {port.raw} is not its exact registered declaration and realization"
            validateOpaquePortRealization state portEntry
    validateCategoryEndpointRealization state source sourceArgs[1]! sourceRealization
    validateCategoryEndpointRealization state target targetArgs[1]! targetRealization
    let realizationFunctorType ← whnf (← inferType realizationArgs[5]!)
    let realizationArgs' := realizationFunctorType.getAppArgs
    let declarationFunctorType ← whnf (← inferType realizedDeclarationValue)
    let declarationFunctorArgs := declarationFunctorType.getAppArgs
    unless declarationFunctorArgs.size >= 2 && realizationArgs'.size >= 2 do
      throwError "registry functor declaration {declaration} has malformed endpoints"
    unless ← isDefEq declarationFunctorArgs[0]! realizationArgs'[0]! do
      throwError
        "registry functor declaration {declaration} source does not match realization {realization}"
    unless ← isDefEq declarationFunctorArgs[1]! realizationArgs'[1]! do
      throwError
        "registry functor declaration {declaration} target does not match realization {realization}"

private def classifierForgetConstantProbeHost : CategoryExpr := .atom ⟨"probe.classifier.host"⟩
private def classifierForgetConstantProbeId : ClassifierId := ⟨"probe.classifier"⟩

private noncomputable def classifierForgetConstantProbeCategory : ObjCat :=
  CategoryTheory.Cat.of (CategoryTheory.Discrete Bool)

private noncomputable def classifierForgetConstantProbeHostRealization :
    CategoryRealization classifierForgetConstantProbeHost
      classifierForgetConstantProbeCategory := {}

private noncomputable def classifierForgetConstantProbeClassifier :
    Classifier classifierForgetConstantProbeCategory :=
  { total := classifierForgetConstantProbeCategory
    forget := CategoryTheory.CategoryStruct.id _ }

private noncomputable def classifierForgetConstantProbeClassifierRealization :
    ClassifierRealization classifierForgetConstantProbeHost classifierForgetConstantProbeId
      classifierForgetConstantProbeCategory classifierForgetConstantProbeClassifier :=
  { hostRealization := classifierForgetConstantProbeHostRealization
    totalRealization := {} }

private noncomputable def classifierForgetConstantProbeFunctor :
    classifierForgetConstantProbeCategory ⟶ classifierForgetConstantProbeCategory :=
  (CategoryTheory.Functor.const (CategoryTheory.Discrete Bool)).obj
    (CategoryTheory.Discrete.mk true)
    |>.toCatHom

private noncomputable def classifierForgetConstantProbeFunctorRealization :
    FunctorRealization
      (.classifierForget classifierForgetConstantProbeId classifierForgetConstantProbeHost)
      classifierForgetConstantProbeCategory classifierForgetConstantProbeCategory
      classifierForgetConstantProbeFunctor.toFunctor :=
  { sourceRealization := {}
    targetRealization := classifierForgetConstantProbeHostRealization }

private def classifierForgetConstantProbeState : SemanticState :=
  { categories := #[{
      id := ⟨"probe.classifier.host"⟩
      declaration := ``classifierForgetConstantProbeCategory
      expression := classifierForgetConstantProbeHost
      realization := ``classifierForgetConstantProbeHostRealization}]
    classifiers := #[{
      id := classifierForgetConstantProbeId
      declaration := ``classifierForgetConstantProbeClassifier
      host := classifierForgetConstantProbeHost
      realization := ``classifierForgetConstantProbeClassifierRealization}] }

run_cmd
  liftTermElabM do
    let accepted ← try
        validateFunctorDeclarationRealization classifierForgetConstantProbeState
          (.classifierForget classifierForgetConstantProbeId classifierForgetConstantProbeHost)
          ``classifierForgetConstantProbeFunctor
          ``classifierForgetConstantProbeFunctorRealization
        pure true
      catch _ => pure false
    if accepted then
      throwError "constant classifier-forget probe was accepted"

/-- Require a declaration to return a typed family realization. -/
def ensureCategoryFamilyRealization (identifier : CategoryFamilyId) (schema : CategoryFamilySchema)
    (realization : Name) : MetaM Unit := do
  let result ← declarationResultType realization
  unless result.isAppOf ``CasCatalogue.CategoryFamilyRealization do
    throwError
      "registry realization {realization} must return CategoryFamilyRealization ..., but returns {result}"
  let arguments := result.getAppArgs
  unless arguments.size == 3 do
    throwError "registry realization {realization} has malformed schema parameters"
  let registeredIdentifier := Lean.toExpr identifier
  unless ← withTransparency .all <| isDefEq registeredIdentifier arguments[0]! do
    throwError "registry realization {realization} does not use the registered family identifier"
  unless ← withTransparency .all <| isDefEq (Lean.toExpr schema) arguments[1]! do
    throwError "registry realization {realization} does not use the registered family schema"

/-- Validate a family transport against the typed realization. -/
def validateCategoryFamilyTransportDecl (_identifier : CategoryFamilyId)
    (schema : CategoryFamilySchema)
    (realization transport : Name) (semantics : CategoryFamilyTransportSemantics) :
    MetaM Unit := do
  let realizationValue ← mkConstWithFreshMVarLevels realization
  let transportValue ← mkConstWithFreshMVarLevels transport
  let realizationTransport ←
    mkAppM ``CasCatalogue.CategoryFamilyRealization.transport #[realizationValue]
  let realizationTransportType ← inferType realizationTransport
  let transportType ← inferType transportValue
  unless ← isDefEq realizationTransportType transportType do
    throwError
      "registry family transport {transport} does not have the realization's exact pseudofunctor type"
  unless ← isDefEq realizationTransport transportValue do
    throwError
      "registry family transport {transport} is not the transport used by realization {realization}"
  let realizationSemantics ←
    mkAppM ``CasCatalogue.CategoryFamilyRealization.transportSemantics #[realizationValue]
  unless ← isDefEq (Lean.toExpr semantics) realizationSemantics do
    throwError "registry family transport semantics do not match its typed realization"
  match semantics, schema with
  | .restrictionOfScalars, .ring =>
      let mathlibTransport ← mkConstWithFreshMVarLevels
        ``RingCat.moduleCatRestrictScalarsPseudofunctor
      unless ← isDefEq transportValue mathlibTransport do
        throwError "registry restriction-of-scalars transport is not Mathlib's pseudofunctor"
  | .restrictionOfScalars, _ =>
      throwError "restriction-of-scalars semantics require a RingCat family"
  | .discrete, .ring =>
      throwError "RingCat families cannot register equality-only transport semantics"
  | .discrete, .commRing => do
      let canonicalTransport ← withTransparency .all do
        mkAppM ``CasCatalogue.CategoryFamilyRealization.canonicalDiscreteCommRingTransport
          #[realizationValue]
      unless ← withTransparency .all <| isDefEq transportValue canonicalTransport do
        throwError
          "registry equality-only transport is not the canonical discrete family transport"
  | .discrete, .commRingModule => do
      let canonicalTransport ← withTransparency .all do
        mkAppM
          ``CasCatalogue.CategoryFamilyRealization.canonicalDiscreteCommRingModuleTransport
          #[realizationValue]
      unless ← withTransparency .all <| isDefEq transportValue canonicalTransport do
        throwError
          "registry equality-only transport is not the canonical discrete family transport"
  | .discrete, .commRingNat => do
      let canonicalTransport ← withTransparency .all do
        mkAppM ``CasCatalogue.CategoryFamilyRealization.canonicalDiscreteCommRingNatTransport
          #[realizationValue]
      unless ← withTransparency .all <| isDefEq transportValue canonicalTransport do
        throwError
          "registry equality-only transport is not the canonical discrete family transport"
  | .discrete, .commRingIndexType => do
      let canonicalTransport ← withTransparency .all do
        mkAppM
          ``CasCatalogue.CategoryFamilyRealization.canonicalDiscreteCommRingIndexTypeTransport
          #[realizationValue]
      unless ← withTransparency .all <| isDefEq transportValue canonicalTransport do
        throwError
          "registry equality-only transport is not the canonical discrete family transport"
  | .discrete, .domain => do
      let canonicalTransport ← withTransparency .all do
        mkAppM ``CasCatalogue.CategoryFamilyRealization.canonicalDiscreteDomainTransport
          #[realizationValue]
      unless ← withTransparency .all <| isDefEq transportValue canonicalTransport do
        throwError
          "registry equality-only transport is not the canonical discrete family transport"

/-- Require a declaration to return a typed classifier realization. -/
def ensureClassifierRealization (realization : Name) : MetaM Unit := do
  let result ← declarationResultType realization
  unless result.isAppOf ``CasCatalogue.ClassifierRealization do
    throwError
      "registry realization {realization} must return ClassifierRealization ..., but returns {result}"

/-- Require a declaration to return a classifier after its parameters are supplied. -/
def ensureClassifierDeclaration (declaration : Name) : MetaM Unit := do
  let result ← declarationResultType declaration
  unless result.isAppOfArity ``LeanCategories.Classifier 3 do
    throwError "registry declaration {declaration} must return Classifier _, but returns {result}"

def validateClassifierDeclarationRealization (_state : SemanticState) (entry : ClassifierEntry) :
    MetaM Unit := do
  let realizationConstant ← mkConstWithFreshMVarLevels entry.realization
  let realizationType ← inferType realizationConstant
  forallTelescopeReducing realizationType fun arguments realizationResult => do
    let realizationValue := mkAppN realizationConstant arguments
    let realizationArgs := realizationResult.getAppArgs
    unless realizationArgs.size == 4 do
      throwError "classifier realization {entry.realization} has malformed parameters"
    unless ← withTransparency .all <| isDefEq (Lean.toExpr entry.host) realizationArgs[0]! do
      throwError "classifier realization {entry.realization} has the wrong host"
    unless ← withTransparency .all <| isDefEq (Lean.toExpr entry.id) realizationArgs[1]! do
      throwError "classifier realization {entry.realization} has the wrong identifier"
    let declarationConstant ← mkConstWithFreshMVarLevels entry.declaration
    let declarationValue := mkAppN declarationConstant arguments
    unless ← withTransparency .all <| isDefEq declarationValue realizationArgs[3]! do
      throwError "classifier declaration {entry.declaration} is not the realized classifier"
    let hostRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.ClassifierRealization.hostRealization #[realizationValue]
    let totalRealization ← withTransparency .all do
      mkAppM ``CasCatalogue.ClassifierRealization.totalRealization #[realizationValue]
    let classifierTotal ← withTransparency .all do
      mkAppM ``LeanCategories.Classifier.total #[declarationValue]
    let hostType ← withTransparency .all <| whnf (← inferType hostRealization)
    let hostArgs := hostType.getAppArgs
    unless hostArgs.size == 2 do
      throwError "classifier host realization has malformed parameters"
    let totalType ← withTransparency .all <| whnf (← inferType totalRealization)
    let totalArgs := totalType.getAppArgs
    unless totalArgs.size == 2 do
      throwError "classifier total realization has malformed parameters"
    validateCategoryEndpointRealization _state entry.host hostArgs[1]! hostRealization
    let stateWithClassifier :=
      { _state with classifiers := _state.classifiers.push entry }
    validateClassifierTotalEndpointRealization stateWithClassifier entry.id totalArgs[1]!
      totalRealization
    unless ← withTransparency .all <| isDefEq classifierTotal totalArgs[1]! do
      throwError "classifier total realization is not the registered classifier total"

/-- Require a declaration to elaborate to an actual functor between categories. -/
def ensureFunctorDeclaration (declaration : Name) : MetaM Unit := do
  let result ← whnf (← declarationResultType declaration)
  unless result.isAppOfArity ``CategoryTheory.Functor 4 ||
      result.isAppOfArity ``CategoryTheory.Cat.Hom 2 do
    throwError
      "registry declaration {declaration} must return a categorical functor, but returns {result}"

/-- A fibration's evidence must prove `IsFibered` (cartesian) or `IsCofibered` (cocartesian)
of exactly the realized functor of its registered projection. -/
def validateFibrationEvidence (state : SemanticState) (e : FibrationEntry) : MetaM Unit := do
  let projection ← match state.functor? e.projection with
    | some entry => pure entry
    | none => throwError "fibration {e.id.raw} has no registered projection {e.projection.raw}"
  let declarationConstant ← mkConstWithFreshMVarLevels projection.declaration
  let (declarationArgs, _, _) ← forallMetaTelescopeReducing (← inferType declarationConstant)
  let declarationValue := mkAppN declarationConstant declarationArgs
  let declarationType ← whnf (← inferType declarationValue)
  let projectionFunctor ← if declarationType.isAppOf ``CategoryTheory.Cat.Hom then
      mkAppM ``CategoryTheory.Cat.Hom.toFunctor #[declarationValue]
    else
      pure declarationValue
  let evidenceConstant ← mkConstWithFreshMVarLevels e.evidence
  let (_, _, evidenceType) ← forallMetaTelescopeReducing (← inferType evidenceConstant)
  let evidenceType ← whnfR evidenceType
  let expected := match e.variance with
    | .cartesian => ``CategoryTheory.Functor.IsFibered
    | .cocartesian => ``CategoryTheory.Functor.IsCofibered
  unless evidenceType.isAppOf expected do
    throwError "fibration {e.id.raw} evidence {e.evidence} does not prove {expected}"
  let provedFunctor := evidenceType.getAppArgs.back!
  unless ← withTransparency .all <| isDefEq provedFunctor projectionFunctor do
    throwError
      "fibration {e.id.raw} evidence {e.evidence} is not about its projection {e.projection.raw}"

/-- The registered functor `entry`'s declaration, applied to fresh metavariables for its
parameters, as a Mathlib functor. -/
def registeredFunctorInstance (entry : FunctorEntry) : MetaM Expr := do
  let declarationConstant ← mkConstWithFreshMVarLevels entry.declaration
  let (declarationArgs, _, _) ← forallMetaTelescopeReducing (← inferType declarationConstant)
  let declarationValue := mkAppN declarationConstant declarationArgs
  let declarationType ← whnf (← inferType declarationValue)
  if declarationType.isAppOf ``CategoryTheory.Cat.Hom then
    mkAppM ``CategoryTheory.Cat.Hom.toFunctor #[declarationValue]
  else
    pure declarationValue

/-- One structural edge of the registry. -/
structure StructuralEdge where
  source : CategoryExpr
  target : CategoryExpr
  expression : FunctorExpr source target
  ref : EdgeRef

/-- The registered functor row of an edge, if it is one. -/
def StructuralEdge.functor? (edge : StructuralEdge) : Option FunctorId :=
  match edge.ref with
  | .functor id => some id
  | _ => none

/-- A human-readable label of an edge. -/
def EdgeRef.label : EdgeRef → String
  | .functor id => id.raw
  | .classifierForget id => s!"forget[{id.raw}]"
  | .constructMap constructor inner => s!"{constructor.raw}({inner.label})"

/-- The structural edges: `structural` functor rows and classifier forgetful functors. -/
def SemanticState.structuralEdges (state : SemanticState) : Array StructuralEdge :=
  let rows := (state.functors.filter (·.structural)).map fun entry =>
    { source := entry.source, target := entry.target, expression := entry.expression,
      ref := .functor entry.id : StructuralEdge }
  let forgets := state.categories.filterMap fun category =>
    match category.expression with
    | .classifierTotal classifier =>
        (state.classifier? classifier).map fun entry =>
          { source := .classifierTotal classifier, target := entry.host
            expression := .classifierForget classifier entry.host
            ref := .classifierForget classifier }
    | _ => none
  rows ++ forgets

/-- The structural edges out of `current`: registered ones, and, when `current` is a unary
functorial constructor `c(A)`, the edges `c(U) : c(A) → c(B)` for every structural edge
`U : A → B` (CC-CLOSURE: `Arr(−)` and `Core(−)` act on the structural graph). -/
partial def SemanticState.edgesFrom (state : SemanticState) (current : CategoryExpr) :
    Array StructuralEdge :=
  let base := state.structuralEdges.filter (·.source.syntacticEq current)
  let derived := match current with
    | .construct constructor args =>
        match args.toList, state.constructor? constructor with
        | [.category inner], some entry =>
            if entry.functorialAction.isSome then
              (state.edgesFrom inner).map fun edge =>
                { source := .construct constructor #[.category edge.source]
                  target := .construct constructor #[.category edge.target]
                  expression := .constructMap constructor edge.expression
                  ref := .constructMap constructor edge.ref }
            else #[]
        | _, _ => #[]
    | _ => #[]
  base ++ derived

/-- A structural route between two categories: its steps, in order. -/
structure Route where
  source : CategoryExpr
  target : CategoryExpr
  steps : Array StructuralEdge

/-- The registered functor ids along a route. -/
def Route.functorIds (route : Route) : Array FunctorId := route.steps.filterMap (·.functor?)

/-- The steps of a route. -/
def Route.refs (route : Route) : Array EdgeRef := route.steps.map (·.ref)

/-- The continuations of the simple-route enumeration from `current`, as edge chains. The recursion
is structural in `fuel`, so the enumeration terminates by construction (no `partial`), and
`routeSteps_steps_le` bounds every chain it returns by the fuel. -/
def SemanticState.routeSteps (state : SemanticState) (target : CategoryExpr)
    (current : CategoryExpr) (visited : List CategoryExpr) :
    Nat → Array (Array StructuralEdge)
  | 0 => if current.syntacticEq target then #[#[]] else #[]
  | fuel + 1 =>
      if current.syntacticEq target then #[#[]]
      else
        (state.edgesFrom current).flatMap fun edge =>
          if visited.any (·.syntacticEq edge.target) then #[]
          else
            (state.routeSteps target edge.target (edge.target :: visited) fuel).map
              fun steps => #[edge] ++ steps

/-- All simple structural routes from `source` to `target`. A route never revisits a category,
so the enumeration is finite; `fuel` bounds its length, and no simple route is longer than that
bound under a certified enclosure (`RouteDiscovery.walk_length_le_card`). -/
def SemanticState.routes (state : SemanticState) (source target : CategoryExpr)
    (fuel : Nat := 32) : Array Route :=
  (state.routeSteps target source [source] fuel).map fun steps => { source, target, steps }

/-- The edges along `steps` if they form a structural route from `source` to `target`. -/
def SemanticState.routeEdges? (state : SemanticState) (source target : CategoryExpr)
    (steps : Array EdgeRef) : Option (Array StructuralEdge) := do
  let mut current := source
  let mut out := #[]
  for step in steps do
    let edge ← (state.edgesFrom current).find? fun edge => edge.ref == step
    out := out.push edge
    current := edge.target
  if current.syntacticEq target then some out else none

/-- A route to the first explicit binding of this operator name on its path.
All steps must belong to the existing structural graph; their actual sources
are reconstructed from that graph. A binding at any proper prefix ends lookup
there, even when a farther row has a different arity or declaration ID.

This predicate supplies no ordering among incomparable surviving routes. Their
complete typed requests remain ambiguous unless accepted whole-operation
comparisons identify them. Classifier forgetful and derived constructor edges
obey precisely the same rule as registered structural functors. -/
def SemanticState.isFirstOperationBindingRoute (state : SemanticState)
    (surfaceName : String) (route : Route) : Bool :=
  match state.routeEdges? route.source route.target route.refs with
  | none => false
  | some steps =>
      !(state.operationBindings route.target surfaceName).isEmpty &&
        steps.all fun edge => (state.operationBindings edge.source surfaceName).isEmpty

/-- A classifier-shaped value as a `Classifier`. A property or structure classifier is an
abbreviation for a subtype of `Classifier` (#30), so its value normalizes through the subtype's own
projection; any other value is already a classifier. -/
def classifierOfValue (value : Expr) : MetaM Expr := do
  let type ← whnf (← inferType value)
  let isClassifierSubtype : Bool :=
    match type with
    | .app (.app (.const ``Subtype _) carrier) _ =>
        carrier.isAppOf ``LeanCategories.Classifier
    | _ => false
  if isClassifierSubtype then mkAppM ``Subtype.val #[value] else pure value

/-- The Mathlib functor of a classifier's forgetful functor `total → host`. -/
def classifierForgetInstance (entry : ClassifierEntry) : MetaM Expr := do
  let classifier ← mkConstWithFreshMVarLevels entry.declaration
  let (args, _, _) ← forallMetaTelescopeReducing (← inferType classifier)
  let value ← classifierOfValue (mkAppN classifier args)
  mkAppM ``CategoryTheory.Cat.Hom.toFunctor #[← mkAppM ``LeanCategories.Classifier.forget #[value]]

/-- `F ⋙ G` for functor terms with metavariables: unify `F`'s target with `G`'s source at the
current depth (so the metavariables of both, including universe levels, are assigned), then apply
`Functor.comp` at the resulting levels. -/
def mkFunctorComp (F G : Expr) : MetaM Expr := do
  let fType ← whnf (← inferType F)
  let gType ← whnf (← inferType G)
  let .const ``CategoryTheory.Functor [v₁, v₂, u₁, u₂] := fType.getAppFn
    | throwError "not a functor: {F}"
  let .const ``CategoryTheory.Functor [v₂', v₃, u₂', u₃] := gType.getAppFn
    | throwError "not a functor: {G}"
  let #[C, instC, D, instD] := fType.getAppArgs | throwError "malformed functor type"
  let #[D', instD', E, instE] := gType.getAppArgs | throwError "malformed functor type"
  unless ← isLevelDefEq v₂ v₂' <&&> isLevelDefEq u₂ u₂' <&&> isDefEq D D' <&&>
      isDefEq instD instD' do
    throwError "cannot compose {F} with {G}: the middle categories differ"
  instantiateMVars <| mkAppN (mkConst ``CategoryTheory.Functor.comp [v₁, v₂, v₃, u₁, u₂, u₃])
    #[C, instC, D, instD, E, instE, F, G]

/-- Apply the constant `name` to `explicitArgs`, unifying every argument at the current
metavariable depth (unlike `mkAppM`), so metavariables of the arguments, universe levels
included, are assigned. -/
def mkAppHere (name : Name) (explicitArgs : Array Expr) : MetaM Expr := do
  let constant ← mkConstWithFreshMVarLevels name
  let (args, binders, _) ← forallMetaTelescopeReducing (← inferType constant)
  let mut k : Nat := 0
  for i in [0:args.size] do
    if binders[i]!.isExplicit then
      let some arg := explicitArgs[k]? | throwError "mkAppHere: too few arguments for {name}"
      unless ← isDefEq (← inferType args[i]!) (← inferType arg) do
        throwError "mkAppHere: argument {k} does not fit {name}"
      unless ← isDefEq args[i]! arg do
        throwError "mkAppHere: argument {k} does not fit {name}"
      k := k + 1
  instantiateMVars (mkAppN constant args)

/-- Package a functor's exact carrier types and selected category structures. These bundles
are supplied explicitly when an interface cannot infer a bundle by inverting its projections. -/
def functorCategoryBundles (F : Expr) : MetaM (Expr × Expr) := do
  let type ← whnfR (← inferType F)
  unless type.isAppOfArity ``CategoryTheory.Functor 4 do
    throwError "the constructor interface requires an ordinary functor"
  let args := type.getAppArgs
  return (← mkAppOptM ``CategoryTheory.Cat.of #[some args[0]!, some args[1]!],
    ← mkAppOptM ``CategoryTheory.Cat.of #[some args[2]!, some args[3]!])

/-- Apply a declared constructor interface with its full category parameters in source-to-target
order, before its explicit inputs. This preserves the selected dictionaries when category
bundle projections alone cannot infer the bundle. Registration checks this complete interface
on independent rigid categories; no mathematical category is selected by this applicator. -/
def applyConstructorInterface (name : Name) (categories inputs : Array Expr) : MetaM Expr := do
  let constant ← mkConstWithFreshMVarLevels name
  let (args, binders, _) ← forallMetaTelescopeReducing (← inferType constant)
  let mut categoryIndex := 0
  for arg in args do
    let type ← inferType arg
    if type.isConstOf ``LeanCategories.ObjCat ||
        (← whnfR type).isAppOf ``CategoryTheory.Cat then
      let some category := categories[categoryIndex]?
        | throwError "constructor interface {name} has too many category parameters"
      -- `ObjCat.{u,v}` is `Cat.{v,max u v}`. Merely comparing those complete
      -- types can leave `u` hidden beneath `max`; use the actual bundle's
      -- carrier level as its presentation level before checking both types.
      -- This changes no carrier or selected category structure.
      if let .const ``LeanCategories.ObjCat [objectLevel, homLevel] := type then
        let categoryType ← whnfR (← inferType category)
        if let .const ``CategoryTheory.Cat [actualHomLevel, actualObjectLevel] :=
            categoryType.getAppFn then
          unless ← isLevelDefEq objectLevel actualObjectLevel <&&>
              isLevelDefEq homLevel actualHomLevel do
            throwError "constructor interface {name} has incompatible category universes"
      unless ← withTransparency .all <| (isDefEq type (← inferType category) <&&>
          isDefEq arg category) do
        throwError "constructor interface {name} has a different complete category parameter"
      categoryIndex := categoryIndex + 1
  unless categoryIndex == categories.size do
    throwError "constructor interface {name} has too few category parameters"
  let mut inputIndex := 0
  for i in [0:args.size] do
    if binders[i]!.isExplicit then
      let some input := inputs[inputIndex]?
        | throwError "constructor interface {name} has too many explicit inputs"
      unless ← withTransparency .all <| (isDefEq (← inferType args[i]!) (← inferType input) <&&>
          isDefEq args[i]! input) do
        throwError "constructor interface {name} rejects its complete input {inputIndex}"
      inputIndex := inputIndex + 1
  unless inputIndex == inputs.size do
    throwError "constructor interface {name} has too few explicit inputs"
  instantiateMVars (mkAppN constant args)

/-- The Mathlib functor of one structural edge. -/
partial def SemanticState.edgeFunctor (state : SemanticState) : EdgeRef → MetaM Expr
  | .functor id => match state.functor? id with
      | some entry => registeredFunctorInstance entry
      | none => throwError "unregistered functor {id.raw}"
  | .classifierForget id => match state.classifier? id with
      | some entry => classifierForgetInstance entry
      | none => throwError "unregistered classifier {id.raw}"
  | .constructMap constructor inner => do
      let some action := (state.constructor? constructor).bind (·.functorialAction)
        | throwError "constructor {constructor.raw} has no registered action on functors"
      let F ← state.edgeFunctor inner
      let (source, target) ← functorCategoryBundles F
      applyConstructorInterface action #[source, target] #[F]

/-- The Mathlib composite of a structural route. -/
def SemanticState.routeFunctor (state : SemanticState) (steps : Array EdgeRef) :
    MetaM Expr := do
  let mut acc : Option Expr := none
  for step in steps do
    let functor ← state.edgeFunctor step
    acc ← some <$> match acc with
      | none => pure functor
      | some previous => mkFunctorComp previous functor
  match acc with
  | some functor => pure functor
  | none => throwError "an empty route has no composite"

/-- A route's steps, rendered. -/
def renderSteps (steps : Array EdgeRef) : String :=
  " ⋙ ".intercalate (steps.toList.map (·.label))

/-- CC-IMMEDIATE, functors: a structural functor that is definitionally the composite of an
existing structural route between the same endpoints adds no mathematics and is rejected, naming
that composite. A structural functor with the same endpoints but different content (a second
port) is admitted; the resulting ambiguity needs a comparison (CC-COHERE). -/
def validateImmediateFunctor (state : SemanticState) (e : FunctorEntry) : MetaM Unit := do
  unless e.structural do return
  let others := { state with functors := state.functors.filter (·.id != e.id) }
  for route in others.routes e.source e.target do
    if route.steps.isEmpty then continue
    let duplicate ← withoutModifyingState do
      let composite ← others.routeFunctor route.refs
      let declared ← registeredFunctorInstance e
      withTransparency .all <| isDefEq declared composite
    if duplicate then
      throwError "functor {e.id.raw} adds nothing: it is the existing structural composite \
        {renderSteps route.refs}"

/-- CC-IMMEDIATE, methods (#53 §5): a method whose functor is definitionally an existing method
pulled back along a structural route is declared below its lowest generating level, and is
rejected naming that method and route. -/
def validateMethodLevel (state : SemanticState) (e : MethodEntry) (functor : FunctorEntry) :
    MetaM Unit := do
  for other in state.methods do
    if other.id == e.id || other.shape != e.shape then continue
    let some otherFunctor := state.functor? other.functor | continue
    for route in state.routes e.owner other.owner do
      if route.steps.isEmpty then continue
      let pulledBack ← withoutModifyingState do
        let along ← state.routeFunctor route.refs
        let along ← match e.shape with
          | .object => pure along
          | .isoInvariant => mkAppHere ``CategoryTheory.Functor.core #[along]
        let composite ← mkFunctorComp along (← registeredFunctorInstance otherFunctor)
        let declared ← registeredFunctorInstance functor
        withTransparency .all <| isDefEq declared composite
      if pulledBack then
        throwError "method {e.id.raw} is declared below its generating level: it is \
          {other.id.raw} along {renderSteps route.refs}"

/-- The registered classifier `entry` as a `Classifier` term, with metavariables for parameters. -/
def classifierInstance (entry : ClassifierEntry) : MetaM Expr := do
  let classifier ← mkConstWithFreshMVarLevels entry.declaration
  let (args, _, _) ← forallMetaTelescopeReducing (← inferType classifier)
  classifierOfValue (mkAppN classifier args)

/-- A property row names a registered classifier; an alias's receiver must reach the classifier's
host by a structural route. -/
def validateProperty (state : SemanticState) (e : PropertyEntry) : MetaM Unit := do
  let some classifier := state.classifier? e.classifier
    | throwError "property {e.id.raw} names an unregistered classifier {e.classifier.raw}"
  if let some receiver := e.receiver then
    unless receiver.isRegistered state do
      throwError "property {e.id.raw} has an unregistered receiver"
    if (state.routes receiver classifier.host).isEmpty then
      throwError "property {e.id.raw}: its receiver has no structural route to the host of \
        {e.classifier.raw}"

/-- The registered atom category that `e`'s declaration is a property subcategory of, if any.

Everything here runs in one elaboration scope, and only a `CategoryId` — plain data — leaves it: the
metavariables standing for the declaration's universes must not escape. They did when the ambient
category was returned as an `Expr`, so an ambient matching no registered category (for instance
`ObjectProperty.FullSubcategory (C := LinOrd) …`) left an unassigned universe metavariable for the
enclosing command to report, instead of answering the question this check asks. -/
def propertySubcategoryAmbient? (state : SemanticState) (e : NamedCategoryEntry) :
    MetaM (Option (Option CategoryId)) := do
  let declared ← mkConstWithFreshMVarLevels e.declaration
  let (args, _, _) ← forallMetaTelescopeReducing (← inferType declared)
  let carrier ← whnf (← mkAppM ``CategoryTheory.Bundled.α #[mkAppN declared args])
  unless carrier.isAppOf ``CategoryTheory.ObjectProperty.FullSubcategory do return none
  let ambient := carrier.getAppArgs[0]!
  for other in state.categories do
    unless other.expression matches .atom _ do continue
    if other.id == e.id then continue
    let otherDeclared ← mkConstWithFreshMVarLevels other.declaration
    let (otherArgs, _, _) ← forallMetaTelescopeReducing (← inferType otherDeclared)
    let otherCarrier ← mkAppM ``CategoryTheory.Bundled.α #[mkAppN otherDeclared otherArgs]
    if ← withTransparency .all <| isDefEq otherCarrier ambient then
      return some (some other.id)
  return some none

/-- CC-PROP: a property category is owned by its classifier. An atom category whose declaration is
a registered classifier's total, or a full subcategory of a registered atom category cut out by a
property, is rejected: the property must be a classifier and the category its total or a
refinement, so that no category can be introduced as a label. The ambient comparison runs in one
scope with all of its metavariables, so a category that is not a property subcategory of anything
registered is admitted without leaving an unassigned universe metavariable behind. -/
def validateNotPropertyAtom (state : SemanticState) (e : NamedCategoryEntry) : MetaM Unit := do
  unless e.expression matches .atom _ do return
  for classifier in state.classifiers do
    let isTotal ← withoutModifyingState do
      let c ← classifierInstance classifier
      let total ← mkAppM ``LeanCategories.Classifier.total #[c]
      let declared ← mkConstWithFreshMVarLevels e.declaration
      let (args, _, _) ← forallMetaTelescopeReducing (← inferType declared)
      withTransparency .all <| isDefEq (mkAppN declared args) total
    if isTotal then
      throwError "category {e.id.raw} is the total of classifier {classifier.id.raw}: register it \
        as its classifier total, not as an atom"
  match ← withoutModifyingState <| propertySubcategoryAmbient? state e with
  | some (some other) =>
      throwError "category {e.id.raw} is a property subcategory of {other.raw}: register the \
        property as a classifier on {other.raw}"
  | _ => pure ()

/-- The index category `J` of a registered limit row: its declaration is a family of
`LimitCone (F : J ⥤ C)`. -/
def limitShapeIndex (e : LimitEntry) : MetaM Expr := do
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  let (_, _, type) ← forallMetaTelescopeReducing (← inferType declaration)
  let type ← whnfR type
  let expected := if e.colimit then ``CategoryTheory.Limits.ColimitCocone
    else ``CategoryTheory.Limits.LimitCone
  unless type.isAppOf expected do
    throwError "limit {e.id.raw}: {e.declaration} is not a family of {expected}s"
  return (← whnf (← inferType type.appArg!)).getAppArgs[0]!

/-- Put a declared object label into the index category of a registered limit. Pair diagrams use
`Discrete.mk`, matching `Cone.π.app` and its dual; `WalkingCospan` and `WalkingParallelPair`
labels need no wrapper. -/
def limitObjectExpression (e : LimitEntry) (index object : Expr) : MetaM Expr := do
  if ← withTransparency .all <| isDefEq (← inferType object) index then
    return object
  let wrapped ← mkAppM ``CategoryTheory.Discrete.mk #[object]
  unless ← withTransparency .all <| isDefEq (← inferType wrapped) index do
    throwError "limit {e.id.raw}: {object} is not an object of the registered index shape"
  return wrapped

/-- Structured failures in a written finite-shape naming contract. These are returned at the
public checked-registration boundary; diagnostic text is only a rendering of the error value. -/
inductive LimitObjectNameError where
  | nonStaticIndex (id : LimitId)
  | unknownLabel (id : LimitId) (written : String)
  | wrongObjectCount (id : LimitId) (actual expected : Nat)
  | missingLabel (id : LimitId) (label : String)
  | wrongDeclaration (id : LimitId) (label : String) (actual expected : Name)
  | wrongFiniteObject (id : LimitId) (label : String)
  | wrappedFiniteObject (id : LimitId) (label : String)
  | finiteShapeWithoutNamingScheme (id : LimitId)
  | unsupportedNamingScheme (id : LimitId)

/-- Render a structured naming failure for the exception-based elaboration interface. -/
def LimitObjectNameError.toMessageData : LimitObjectNameError → MessageData
  | .nonStaticIndex id =>
    m!"limit {id.raw}: object names require a statically known finite index shape"
  | .unknownLabel id written =>
    m!"limit {id.raw}: object name {written} is not declared for this shape"
  | .wrongObjectCount id actual expected =>
    m!"limit {id.raw}: objectNames has {actual} entries, expected {expected} for this shape"
  | .missingLabel id label =>
    m!"limit {id.raw}: objectNames is missing {label}"
  | .wrongDeclaration id label actual expected =>
    m!"limit {id.raw}: objectNames maps {label} to {actual}, expected {expected}"
  | .wrongFiniteObject id label =>
    m!"limit {id.raw}: objectNames maps finite index {label} to another object"
  | .wrappedFiniteObject id label =>
    m!"limit {id.raw}: objectNames finite index {label} is not the unwrapped Fin object"
  | .finiteShapeWithoutNamingScheme id =>
    m!"limit {id.raw}: no finite object naming scheme is registered and the index is not \
      known to be Infinite"
  | .unsupportedNamingScheme id =>
    m!"limit {id.raw}: no finite object naming scheme is registered for this index type"

/-- Lift the structured naming result to the exception-based elaboration interface. -/
def liftLimitObjectNameResult {α : Type} : Except LimitObjectNameError α → MetaM α
  | .ok value => pure value
  | .error error => throwError error.toMessageData

/-- Resolve a written label through `LimitEntry.objectNames`, then place it in the actual index
category. A label outside the declared shape is a structured failure, not constructor-order
inference. Other elaboration failures remain exceptions. -/
def resolveLimitObjectNameResult (e : LimitEntry) (index : Expr) (written : String) :
    ExceptT LimitObjectNameError MetaM Expr := do
  if index.hasExprMVar then
    throwThe LimitObjectNameError (.nonStaticIndex e.id)
  let some declaration := e.objectName? written
    | throwThe LimitObjectNameError (.unknownLabel e.id written)
  let object ← mkConstWithFreshMVarLevels declaration
  limitObjectExpression e index object

/-- Exception-based resolver retained for ordinary cone/cocone elaboration. -/
def resolveLimitObjectName (e : LimitEntry) (index : Expr) (written : String) : MetaM Expr := do
  liftLimitObjectNameResult (← (resolveLimitObjectNameResult e index written).run)

/-- Expected walking-shape names, with a typed result for checked negative tests. -/
def validateExpectedLimitObjectNamesResult (e : LimitEntry) (index : Expr)
    (expected : Array (String × Name)) : ExceptT LimitObjectNameError MetaM Unit := do
  unless e.objectNames.size == expected.size do
    throwThe LimitObjectNameError (.wrongObjectCount e.id e.objectNames.size expected.size)
  for (label, declaration) in expected do
    let some actual := e.objectName? label
      | throwThe LimitObjectNameError (.missingLabel e.id label)
    unless actual == declaration do
      throwThe LimitObjectNameError (.wrongDeclaration e.id label actual declaration)
    discard <| resolveLimitObjectNameResult e index label

/-- Exception-based walking-shape validation retained for `validateLimit`. -/
def validateExpectedLimitObjectNames (e : LimitEntry) (index : Expr)
    (expected : Array (String × Name)) : MetaM Unit := do
  liftLimitObjectNameResult (← (validateExpectedLimitObjectNamesResult e index expected).run)

def finObjectLiteral (n value : Nat) : MetaM Expr := do
  let bound ← mkAppM ``LT.lt #[mkNatLit value, mkNatLit n]
  let proof ← mkDecideProof bound
  mkAppM ``Fin.mk #[mkNatLit value, proof]

/-- Numeric finite-shape names, with separate wrong-value and pre-wrapped-declaration errors. -/
def validateFinObjectNamesResult (e : LimitEntry) (index : Expr) (n : Nat) :
    ExceptT LimitObjectNameError MetaM Unit := do
  unless e.objectNames.size == n do
    throwThe LimitObjectNameError (.wrongObjectCount e.id e.objectNames.size n)
  for i in List.range n do
    let label := toString i
    let some declaration := e.objectName? label
      | throwThe LimitObjectNameError (.missingLabel e.id label)
    let actualBase ← mkConstWithFreshMVarLevels declaration
    let expectedBase ← finObjectLiteral n i
    -- `Fan.proj` consumes the base `Fin n`, not an already `Discrete`-wrapped index.
    unless ← withTransparency .all <| isDefEq (← inferType actualBase) (← inferType expectedBase) do
      throwThe LimitObjectNameError (.wrappedFiniteObject e.id label)
    unless ← withTransparency .all <| isDefEq actualBase expectedBase do
      throwThe LimitObjectNameError (.wrongFiniteObject e.id label)
    let actual ← resolveLimitObjectNameResult e index label
    let expected ← limitObjectExpression e index expectedBase
    unless ← withTransparency .all <| isDefEq actual expected do
      throwThe LimitObjectNameError (.wrongFiniteObject e.id label)

/-- Exception-based numeric-name validation retained for `validateLimit`. -/
def validateFinObjectNames (e : LimitEntry) (index : Expr) (n : Nat) : MetaM Unit := do
  liftLimitObjectNameResult (← (validateFinObjectNamesResult e index n).run)

/-- Validate the complete finite-shape naming field at its only schema owner. Aliases are
normalized before dispatch. Recognized finite shapes must declare every object; zero-object shapes
declare none; another concretely `Finite` index without a naming scheme is refused even when its
name field is empty. Every other static index must have an `Infinite` witness to use the empty
field: absence of finite-instance evidence is not evidence of infinite extent. A generic diagram
cannot acquire names by specializing its shape metavariable. -/
def validateLimitObjectNamesResult (e : LimitEntry) : ExceptT LimitObjectNameError MetaM Unit := do
  -- Aliases do not evade the finite-shape contract or reject a complete set of names.
  let index ← withTransparency .all <| whnf (← limitShapeIndex e)
  if index.hasExprMVar then
    unless e.objectNames.isEmpty do
      throwThe LimitObjectNameError (.nonStaticIndex e.id)
    return
  if index.isAppOfArity ``CategoryTheory.Discrete 1 then
    let base ← withTransparency .all <| whnf index.appArg!
    if base.isConstOf ``PEmpty then
      validateExpectedLimitObjectNamesResult e index #[]
      return
  let pairType ← mkAppM ``CategoryTheory.Discrete #[mkConst ``CategoryTheory.Limits.WalkingPair]
  if ← withTransparency .all <| isDefEq index pairType then
    validateExpectedLimitObjectNamesResult e index #[
      ("left", ``CategoryTheory.Limits.WalkingPair.left),
      ("right", ``CategoryTheory.Limits.WalkingPair.right)]
    return
  let cospanType := mkConst ``CategoryTheory.Limits.WalkingCospan
  if ← withTransparency .all <| isDefEq index cospanType then
    validateExpectedLimitObjectNamesResult e index #[
      ("left", ``CategoryTheory.Limits.WalkingCospan.left),
      ("right", ``CategoryTheory.Limits.WalkingCospan.right),
      ("one", ``CategoryTheory.Limits.WalkingCospan.one)]
    return
  let spanType := mkConst ``CategoryTheory.Limits.WalkingSpan
  if ← withTransparency .all <| isDefEq index spanType then
    validateExpectedLimitObjectNamesResult e index #[
      ("zero", ``CategoryTheory.Limits.WalkingSpan.zero),
      ("left", ``CategoryTheory.Limits.WalkingSpan.left),
      ("right", ``CategoryTheory.Limits.WalkingSpan.right)]
    return
  let parallelType := mkConst ``CategoryTheory.Limits.WalkingParallelPair
  if ← withTransparency .all <| isDefEq index parallelType then
    validateExpectedLimitObjectNamesResult e index #[
      ("zero", ``CategoryTheory.Limits.WalkingParallelPair.zero),
      ("one", ``CategoryTheory.Limits.WalkingParallelPair.one)]
    return
  if index.isAppOfArity ``CategoryTheory.Discrete 1 then
    let base ← withTransparency .all <| whnf index.appArg!
    if base.isAppOfArity ``Fin 1 && !base.appArg!.hasExprMVar then
      let n ← unsafe evalExpr Nat (mkConst ``Nat) base.appArg!
      validateFinObjectNamesResult e index n
      return
  -- Use base-carrier evidence for `Discrete T`; its wrappers have no automatic witnesses.
  let carrier ←
    if index.isAppOfArity ``CategoryTheory.Discrete 1 then
      withTransparency .all <| whnf index.appArg!
    else
      pure index
  -- Zero objects require exactly zero names, including `Empty` and aliases of empty types.
  if (← synthInstance? (← mkAppM ``IsEmpty #[carrier])).isSome then
    validateExpectedLimitObjectNamesResult e index #[]
    return
  let finiteType ← mkAppM ``Finite #[index]
  if (← synthInstance? finiteType).isSome then
    throwThe LimitObjectNameError (.finiteShapeWithoutNamingScheme e.id)
  if (← synthInstance? (← mkAppM ``Infinite #[carrier])).isSome then
    unless e.objectNames.isEmpty do
      throwThe LimitObjectNameError (.unsupportedNamingScheme e.id)
    return
  throwThe LimitObjectNameError (.finiteShapeWithoutNamingScheme e.id)

/-- Exception-based finite-name validation retained for `validateLimit`. -/
def validateLimitObjectNames (e : LimitEntry) : MetaM Unit := do
  liftLimitObjectNameResult (← (validateLimitObjectNamesResult e).run)

/-- The structural edge of a route step: its source and target categories. -/
def SemanticState.structuralEdge? (state : SemanticState) (ref : EdgeRef) :
    Option StructuralEdge :=
  state.structuralEdges.find? (·.ref == ref)

/-- A lift row's evidence is a `MonoLift U` whose `U.mapArrow` is the row's step (subobjects), or
Mathlib's `CreatesLimitsOfShape J U` whose `U` is the row's step and whose `J` is the shape of the
registered limits named by the row (limits). -/
def validateLift (state : SemanticState) (e : LiftEntry) : MetaM Unit := do
  let edge ← state.edgeFunctor e.edge
  let evidence ← mkConstWithFreshMVarLevels e.evidence
  let (_, _, type) ← forallMetaTelescopeReducing (← inferType evidence)
  let type ← whnfR type
  match e.kind with
  | .subobjects =>
      unless type.isAppOfArity ``CasCatalogue.MonoLift 5 do
        throwError "lift {e.id.raw}: {e.evidence} is not a MonoLift"
      let onArrows ← mkAppHere ``CategoryTheory.Functor.mapArrow #[type.getAppArgs[4]!]
      unless ← withTransparency .all <| isDefEq onArrows edge do
        throwError "lift {e.id.raw}: {e.evidence} lifts along a functor whose action on arrows \
          is not {e.edge.label}"
      let some name := e.computation
        | throwError "lift {e.id.raw}: missing required callable MonoLiftComputation signature"
      let computation ← mkConstWithFreshMVarLevels name
      let (_, _, computationType) ←
        forallMetaTelescopeReducing (← inferType computation)
      let computationType ← whnfR computationType
      unless computationType.isAppOfArity ``CasCatalogue.MonoLiftComputation 5 do
        throwError "lift {e.id.raw}: {name} is not a MonoLiftComputation"
      unless ← withTransparency .all <| isDefEq computationType.getAppArgs[4]! type.getAppArgs[4]! do
        throwError "lift {e.id.raw}: callable computation uses a different selected functor"
      -- Compare entire dependent families under rigid locals, so the check cannot
      -- specialize the evidence's parameters to a smaller computation domain.
      let selected ← forallTelescopeReducing (← inferType evidence) fun args _ => do
        let data ← mkAppM ``CasCatalogue.MonoLift.computation #[mkAppN evidence args]
        mkLambdaFVars args data
      unless ← withTransparency .all <| isDefEq computation selected do
        throwError "lift {e.id.raw}: callable computation does not retain the specified lift data"
  | .createsLimits shape =>
      unless type.isAppOfArity ``CategoryTheory.CreatesLimitsOfShape 7 do
        throwError "lift {e.id.raw}: {e.evidence} is not a creation of limits (CreatesLimitsOfShape)"
      let args := type.getAppArgs
      unless (state.structuralEdge? e.edge).isSome do
        throwError "lift {e.id.raw}: {e.edge.label} is not a structural step"
      unless ← withTransparency .all <| isDefEq args[6]! edge do
        throwError "lift {e.id.raw}: {e.evidence} creates limits along a functor other than \
          {e.edge.label}"
      let shapes := state.limits.filter fun l => !l.colimit && l.shape == shape
      if shapes.isEmpty then
        throwError "lift {e.id.raw}: no registered limit has the shape {shape}"
      for limit in shapes do
        unless ← withTransparency .all <| isDefEq args[4]! (← limitShapeIndex limit) do
          throwError "lift {e.id.raw}: {e.evidence} creates limits of another shape than {shape}"

/-- The carrier type of a registered category row, with metavariables for its parameters. -/
def categoryCarrierInstance (entry : NamedCategoryEntry) : MetaM Expr := do
  let declared ← mkConstWithFreshMVarLevels entry.declaration
  let (args, _, _) ← forallMetaTelescopeReducing (← inferType declared)
  mkAppM ``CategoryTheory.Bundled.α #[mkAppN declared args]

/-- The type `X ⟶ Y` of morphisms of the registered category `category`, for fresh `X`, `Y`. -/
def categoryHomType (category : NamedCategoryEntry) : MetaM Expr := do
  let carrier ← categoryCarrierInstance category
  let X ← mkFreshExprMVar carrier
  let Y ← mkFreshExprMVar carrier
  mkAppM ``Quiver.Hom #[X, Y]

/-- The chosen category structure, not merely its object carrier. -/
def categoryStructureInstance (entry : NamedCategoryEntry) : MetaM Expr := do
  let declared ← mkConstWithFreshMVarLevels entry.declaration
  let (args, _, _) ← forallMetaTelescopeReducing (← inferType declared)
  mkAppM ``CategoryTheory.Bundled.str #[mkAppN declared args]

/-- Check that a comparison lives in the registered category, including its
chosen category structure on the carrier. -/
def checkIsoCategory (row : String) (category : NamedCategoryEntry) (type : Expr) :
    MetaM Unit := do
  let #[carrier, instance_, _, _] := type.getAppArgs
    | throwError "{row}: its comparison is not an isomorphism"
  unless ← withTransparency .all <| (isDefEq carrier (← categoryCarrierInstance category) <&&>
      isDefEq instance_ (← categoryStructureInstance category)) do
    throwError "{row}: its comparison has the wrong chosen category structure"

/-- A limit row names a family of Mathlib `LimitCone`s (a colimit row, of `ColimitCocone`s) of
diagrams in its registered category. -/
def validateLimit (state : SemanticState) (e : LimitEntry) : MetaM Unit := do
  let some category := state.categories.find? (·.id == e.category)
    | throwError "limit {e.id.raw} names an unregistered category {e.category.raw}"
  discard <| limitShapeIndex e
  validateLimitObjectNames e
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  let (_, _, type) ← forallMetaTelescopeReducing (← inferType declaration)
  let type ← whnfR type
  -- `LimitCone (F : J ⥤ C)`, `ColimitCocone (F : J ⥤ C)`: the diagram lands in the category.
  let diagramType ← whnf (← inferType type.appArg!)
  unless ← withTransparency .all <| isDefEq diagramType.getAppArgs[2]!
      (← categoryCarrierInstance category) do
    throwError "limit {e.id.raw}: its diagrams are not in {e.category.raw}"
  -- Check schemas with every presentation parameter rigid. A comparison may
  -- not validate by specializing a parameter of the declared family.
  forallTelescopeReducing (← inferType declaration) fun _ result => do
    let result ← whnfR result
    let diagram := result.appArg!
    if let some name := e.standardization then
      let comparison ← mkAppM name #[diagram]
      let expected ← mkAppM ``CategoryTheory.Iso #[diagram, diagram]
      unless ← withTransparency .all <| isDefEq (← inferType comparison) expected do
        throwError "limit {e.id.raw}: its standardization changes the complete declared diagram"
    if let some name := e.dataConstructor then
      let constructor ← mkConstWithFreshMVarLevels name
      let (_, _, conclusion) ← forallMetaTelescopeReducing (← inferType constructor)
      let expected ← mkAppM (if e.colimit then ``CategoryTheory.Limits.Cocone
        else ``CategoryTheory.Limits.Cone) #[diagram]
      unless ← withTransparency .all <| isDefEq conclusion expected do
        throwError "limit {e.id.raw}: its data constructor has a different complete diagram or direction"

/-- The library root that authors semantics. -/
def semanticAuthorRoots : List Name := [`LeanCategories]

/-- A registered proof procedure of a row (an object's membership `evidence`, a literal form's
`evaluation`) is a `meta` declaration `Lean.Elab.Tactic.TacticM Unit` of `lean-categories`: it is
run when a statement is read, and it is the domain's mathematics, formalized with the domain.
`row` names the row and `role` the field in the refusals. -/
def validateProofProcedure (row role : String) (procedure : Name) : MetaM Unit := do
  let some info := (← getEnv).find? procedure
    | throwError "{row}: the {role} {procedure} is not a declaration"
  let tacticM := mkApp (mkConst ``Lean.Elab.Tactic.TacticM) (mkConst ``Unit)
  unless ← isDefEq info.type tacticM do
    throwError "{row}: the {role} {procedure} is not a proof procedure \
      `Lean.Elab.Tactic.TacticM Unit`"
  let env ← getEnv
  unless isMarkedMeta env procedure do
    throwError "{row}: the {role} {procedure} is not `meta`: it is run when a statement is read"
  let module := (env.getModuleIdxFor? procedure).map (env.header.moduleNames[·.toNat]!)
    |>.getD env.mainModule
  unless semanticAuthorRoots.contains module.getRoot do
    throwError "{row}: the {role} {procedure} is declared in {module}; the {role} of a domain is \
      formalized with the domain, in `lean-categories`"

/-- Apply a declaration at the rigid parameters of an object family, checking
all binder types and dependencies. No parameter may be silently specialized. -/
def applyObjectParameters (row : String) (name : Name) (parameters : Array Expr) :
    MetaM Expr := do
  let mut value ← mkConstWithFreshMVarLevels name
  let mut type ← inferType value
  for parameter in parameters do
    let .forallE _ domain body _ ← whnf type
      | throwError "{row}: {name} takes fewer parameters than the object"
    unless ← withTransparency .all <| isDefEq domain (← inferType parameter) do
      throwError "{row}: {name} has incompatible object parameters"
    value := mkApp value parameter
    type := body.instantiate1 parameter
  if (← whnf type).isForall then
    throwError "{row}: {name} takes more parameters than the object"
  return value

/-- An object row's declaration returns, after its parameters, an object of its registered
category. -/
def validateObject (state : SemanticState) (e : ObjectEntry) : MetaM Unit := do
  let some category := state.categories.find? (·.id == e.category)
    | throwError "object {e.id.raw} names an unregistered category {e.category.raw}"
  if e.name.isEmpty then throwError "object {e.id.raw} has no surface name"
  for surfaceForm in e.notations do
    if surfaceForm.isEmpty then throwError "object {e.id.raw} has an empty notation"
    if state.objects.any (·.notations.contains surfaceForm) then
      throwError "object {e.id.raw}: the notation {surfaceForm} already selects an object"
  if state.objects.any fun o => o.category == e.category && o.name == e.name then
    throwError "object {e.id.raw}: {e.category.raw} already has an object named {e.name}"
  if e.refines.isNone && state.objects.any fun o => o.refines.isNone && o.name == e.name then
    throwError "object {e.id.raw}: an unrefined object is already named {e.name}; an object of \
      that name in another category refines it (`refines`)"
  if state.morphisms.any fun m => m.category == e.category && m.name == e.name then
    throwError "object {e.id.raw}: {e.category.raw} already has a morphism named {e.name}"
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  let (_, _, type) ← forallMetaTelescopeReducing (← inferType declaration)
  unless ← withTransparency .all <| isDefEq type (← categoryCarrierInstance category) do
    throwError "object {e.id.raw}: {e.declaration} does not return an object of {e.category.raw}"
  if let some components := e.components then
    forallTelescopeReducing (← inferType declaration) fun parameters _ => do
      let arity ← applyObjectParameters s!"object {e.id.raw}" components.arity parameters
      unless ← isDefEq (← inferType arity) (mkConst ``Nat) do
        throwError "object {e.id.raw}: its component arity does not return ℕ"
      let projection ← mkConstWithFreshMVarLevels components.projection
      let mut application := projection
      for parameter in parameters do
        let signature ← whnf (← inferType application)
        unless signature.isForall && (← isDefEq signature.bindingDomain! (← inferType parameter)) do
          throwError "object {e.id.raw}: its projections have different dependent parameters"
        application := mkApp application parameter
      forallTelescopeReducing (← inferType application) fun indices result => do
        unless indices.size == 1 && (← isDefEq (← inferType indices[0]!) (← mkAppM ``Fin #[arity])) do
          throwError "object {e.id.raw}: its projections are not indexed by their declared finite arity"
        unless ← withTransparency .all <| isDefEq result (← categoryHomType category) do
          throwError "object {e.id.raw}: its components are not morphisms of {e.category.raw}"
        let result ← whnfR result
        unless ← withTransparency .all <| isDefEq result.appFn!.appArg! (mkAppN declaration parameters) do
          throwError "object {e.id.raw}: its projections do not leave that exact object family"
  -- A generator lands in the object; an application is a family of morphisms out of a product.
  for name in e.generator.toArray ++ e.application.toArray ++ e.constants.toArray ++
      e.inclusion.toArray ++ e.admission.toArray do
    let constant ← mkConstWithFreshMVarLevels name
    let (_, _, result) ← forallMetaTelescopeReducing (← inferType constant)
    unless (← whnfR result).isAppOf ``Quiver.Hom do
      throwError "object {e.id.raw}: {name} is not a family of morphisms"
  if let some generator := e.generator then
    let constant ← mkConstWithFreshMVarLevels generator
    let (_, _, result) ← forallMetaTelescopeReducing (← inferType constant)
    let (objArgs, _, _) ← forallMetaTelescopeReducing (← inferType declaration)
    unless ← withTransparency .all <| isDefEq (← whnfR result).appArg! (mkAppN declaration objArgs) do
      throwError "object {e.id.raw}: the generator {generator} does not land in it"
  if let some constants := e.constants then
    let constant ← mkConstWithFreshMVarLevels constants
    let (_, _, result) ← forallMetaTelescopeReducing (← inferType constant)
    let (objArgs, _, _) ← forallMetaTelescopeReducing (← inferType declaration)
    -- A coefficient object retains its chosen structure, e.g. `R : CommRingCat`.
    -- Its constants start at its underlying set, rather than at a separate type parameter.
    let mut first? : Option Expr := none
    for a in objArgs do
      if (← whnf (← inferType a)).isSort then
        first? := some a
        break
      if let some carrier ← coerceToSort? a then
        first? := some carrier
        break
    let some first := first?
      | throwError "object {e.id.raw} has constants but no set or structured object parameter"
    let result ← whnfR result
    unless ← withTransparency .all <| (isDefEq result.appFn!.appArg! first <&&>
        isDefEq result.appArg! (mkAppN declaration objArgs)) do
      throwError "object {e.id.raw}: the constants {constants} are not a map from its first \
        parameter's underlying set to it"
  -- An inclusion leaves the object; an admission lands in it.
  if let some inclusion := e.inclusion then
    let constant ← mkConstWithFreshMVarLevels inclusion
    let (_, _, result) ← forallMetaTelescopeReducing (← inferType constant)
    let (objArgs, _, _) ← forallMetaTelescopeReducing (← inferType declaration)
    unless ← withTransparency .all <|
        isDefEq (← whnfR result).appFn!.appArg! (mkAppN declaration objArgs) do
      throwError "object {e.id.raw}: the inclusion {inclusion} does not leave it"
  if let some admission := e.admission then
    let constant ← mkConstWithFreshMVarLevels admission
    let (_, _, result) ← forallMetaTelescopeReducing (← inferType constant)
    let (objArgs, _, _) ← forallMetaTelescopeReducing (← inferType declaration)
    let target := (← whnfR result).appArg!.headBeta
    -- Admission belongs to the named object, not to any object with the same carrier.
    -- In particular, `Maps` and `Vec` remain different even though both may be function types.
    unless target.isAppOf e.declaration &&
        (← withTransparency .reducible <| isDefEq target (mkAppN declaration objArgs)) do
      throwError "object {e.id.raw}: the admission {admission} does not land in it"
    -- The hypotheses follow the element, the first explicit binder that is not a parameter of
    -- the object. Each is a proposition, or data with at most one value (the inverse of a unit,
    -- `Invertible x`): the admitted element is determined by the element alone.
    forallTelescopeReducing (← inferType constant) fun binders result => do
      let target ← instantiateMVars result
      let mut element? : Option Nat := none
      for i in [0:binders.size] do
        let binder := binders[i]!
        if element?.isNone && (← binder.fvarId!.getBinderInfo).isExplicit &&
            !target.containsFVar binder.fvarId! then
          element? := some i
      let some element := element?
        | throwError "object {e.id.raw}: the admission {admission} takes no element"
      for hypothesis in binders[element + 1:] do
        let type ← inferType hypothesis
        unless ← isProp type do
          let subsingleton ← mkAppM ``Subsingleton #[type]
          unless (← trySynthInstance subsingleton) matches .some _ do
            throwError "object {e.id.raw}: the hypothesis{indentExpr type}\nof the admission \
              {admission} is neither a proposition nor a subsingleton, so the admitted element \
              would depend on more than the element"
  -- The evidence of an admission is a proof procedure of `lean-categories`, run on the
  -- admission's hypotheses: nothing else establishes membership in the domain.
  if let some evidence := e.evidence then
    if e.admission.isNone then
      throwError "object {e.id.raw}: evidence {evidence} is registered without an admission"
    validateProofProcedure s!"object {e.id.raw}" "evidence" evidence
  -- Comparisons are checked uniformly, with the object's parameters as rigid locals.
  forallTelescopeReducing (← inferType declaration) fun parameters _ => do
    if let some presentation := e.functorPresentation then
      let some entry := state.functor? presentation.functor
        | throwError "object {e.id.raw}: its presentation names an unregistered functor"
      let argument ← applyObjectParameters e.id.raw presentation.argument parameters
      let functor ← registeredFunctorInstance entry
      let functorType ← whnf (← inferType functor)
      unless ← withTransparency .all <| isDefEq (← inferType argument)
          functorType.getAppArgs[0]! do
        throwError "object {e.id.raw}: its argument is not in the functor's source"
      let mut at_ := entry.target
      for step in presentation.route do
        let some edge := state.structuralEdge? step
          | throwError "object {e.id.raw}: its presentation route is not structural"
        unless edge.source.syntacticEq at_ do
          throwError "object {e.id.raw}: its presentation route does not compose"
        at_ := edge.target
      unless at_.syntacticEq category.expression do
        throwError "object {e.id.raw}: its presentation ends in the wrong category"
      let functor ← if presentation.route.isEmpty then pure functor
        else mkFunctorComp functor (← state.routeFunctor presentation.route)
      let image ← mkAppM ``Prefunctor.obj
        #[← mkAppM ``CategoryTheory.Functor.toPrefunctor #[← instantiateMVars functor], argument]
      let comparison ← applyObjectParameters e.id.raw presentation.identification parameters
      let comparisonType ← whnfR (← inferType comparison)
      checkIsoCategory e.id.raw category comparisonType
      let valid ← match comparisonType.getAppFn.constName?, comparisonType.getAppArgs with
        | some ``CategoryTheory.Iso, #[_, _, x, y] => withTransparency .all do
            pure ((← isDefEq x image) && (← isDefEq y (mkAppN declaration parameters)))
        | _, _ => pure false
      unless valid do
        throwError "object {e.id.raw}: its comparison does not identify the declared functor value"
  let some refinement := e.refines | return
  let some base := state.objects.find? (·.id == refinement.base)
    | throwError "object {e.id.raw} refines an unregistered object {refinement.base.raw}"
  unless base.refines.isNone do
    throwError "object {e.id.raw} refines {base.id.raw}, which is not an unrefined object"
  let some baseCategory := state.categories.find? (·.id == base.category)
    | throwError "object {e.id.raw}: {base.id.raw} has an unregistered category"
  let mut at_ := category.expression
  for step in refinement.route do
    let some edge := state.structuralEdge? step
      | throwError "object {e.id.raw}: {step.label} is not a structural step"
    unless edge.source.syntacticEq at_ do
      throwError "object {e.id.raw}: the route does not continue at {step.label}"
    at_ := edge.target
  unless !refinement.route.isEmpty && at_.syntacticEq baseCategory.expression do
    throwError "object {e.id.raw}: the route does not go from {e.category.raw} to \
      {base.category.raw}"
  -- Spelling does not prove a presentation. Check the actual comparison with
  -- all object parameters rigid, so it cannot specialize a family at one size.
  forallTelescopeReducing (← inferType declaration) fun parameters _ => do
    let functor ← state.routeFunctor refinement.route
    let identification ← applyObjectParameters s!"object {e.id.raw}"
      refinement.identification parameters
    let idType ← whnfR (← inferType identification)
    checkIsoCategory e.id.raw baseCategory idType
    let baseDeclaration ← mkConstWithFreshMVarLevels base.declaration
    let (baseArgs, _, _) ← forallMetaTelescopeReducing (← inferType baseDeclaration)
    let object := mkAppN declaration parameters
    let functorType ← whnf (← inferType functor)
    discard <| withTransparency .all <| isDefEq (← inferType object) functorType.getAppArgs[0]!
    let functor ← instantiateMVars functor
    let image ← mkAppM ``Prefunctor.obj
      #[← mkAppM ``CategoryTheory.Functor.toPrefunctor #[functor], object]
    let ok ← match idType.getAppFn.constName?, idType.getAppArgs with
      | some ``CategoryTheory.Iso, #[_, _, x, y] => withTransparency .all do
          pure ((← isDefEq x image) && (← isDefEq y (mkAppN baseDeclaration baseArgs)))
      | _, _ => pure false
    unless ok do
      throwError "object {e.id.raw}: {refinement.identification} is not an isomorphism from the \
        image of {e.declaration} along {renderSteps refinement.route} to {base.declaration}"

/-- A literal row's `denotation` sends its literal `type`, which has decidable equality, to the
objects of its registered category; one literal form per category. -/
def validateLiteral (state : SemanticState) (e : LiteralEntry) : MetaM Unit := do
  let some category := state.categories.find? (·.id == e.category)
    | throwError "literal {e.id.raw} names an unregistered category {e.category.raw}"
  if state.literals.any (·.category == e.category) then
    throwError "literal {e.id.raw}: {e.category.raw} already has a literal form"
  let type := mkConst e.type
  discard <| synthInstance (← mkAppM ``DecidableEq #[type])
  let denotation ← mkConstWithFreshMVarLevels e.denotation
  let expected ← mkArrow type (← categoryCarrierInstance category)
  unless ← withTransparency .all <| isDefEq (← inferType denotation) expected do
    throwError "literal {e.id.raw}: {e.denotation} is not a map {e.type} → {e.category.raw}"
  if let some evaluation := e.evaluation then
    validateProofProcedure s!"literal {e.id.raw}" "evaluation" evaluation

/-- A numeral row's `declaration : ∀ params (k : ℕ) (obligations), 1 ⟶ X` lands in elements of a
set; with `over := some C` its first explicit parameter is an object of `C` (LC-15). -/
def validateNumeral (state : SemanticState) (e : NumeralEntry) : MetaM Unit := do
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  let (args, infos, type) ← forallMetaTelescopeReducing (← inferType declaration)
  unless (← whnfR type).isAppOf ``Quiver.Hom do
    throwError "numeral {e.id.raw}: {e.declaration} is not a family of elements"
  let explicit := (args.zip infos).filter (·.2.isExplicit) |>.map (·.1)
  unless ← explicit.anyM fun a => return (← inferType a).isConstOf ``Nat do
    throwError "numeral {e.id.raw}: {e.declaration} takes no numeral"
  let some over := e.over | return
  let some category := state.categories.find? (·.id == over)
    | throwError "numeral {e.id.raw} is over an unregistered category {over.raw}"
  let some first := explicit[0]? | throwError "numeral {e.id.raw} takes no object of {over.raw}"
  unless ← withTransparency .all <| isDefEq (← inferType first)
      (← categoryCarrierInstance category) do
    throwError "numeral {e.id.raw}: its first parameter is not an object of {over.raw}"

/-- A graph-literal row's `denotation` returns morphisms of its registered category; one graph
literal form per category. -/
def validateGraphLiteral (state : SemanticState) (e : GraphLiteralEntry) : MetaM Unit := do
  let some category := state.categories.find? (·.id == e.category)
    | throwError "graph literal {e.id.raw} names an unregistered category {e.category.raw}"
  if state.graphLiterals.any (·.category == e.category) then
    throwError "graph literal {e.id.raw}: {e.category.raw} already has a graph literal form"
  let denotation ← mkConstWithFreshMVarLevels e.denotation
  let (_, _, type) ← forallMetaTelescopeReducing (← inferType denotation)
  unless ← withTransparency .all <| isDefEq type (← categoryHomType category) do
    throwError "graph literal {e.id.raw}: {e.denotation} does not return a morphism of \
      {e.category.raw}"

/-- A morphism row's `declaration : ∀ params, X ⟶ Y` is a morphism family of its registered
category, and its surface name is unique among the category's objects and morphisms. -/
def validateMorphism (state : SemanticState) (e : MorphismEntry) : MetaM Unit := do
  let some category := state.categories.find? (·.id == e.category)
    | throwError "morphism {e.id.raw} names an unregistered category {e.category.raw}"
  if e.name.isEmpty then throwError "morphism {e.id.raw} has no surface name"
  if state.objects.any fun o => o.category == e.category && o.name == e.name then
    throwError "morphism {e.id.raw}: {e.category.raw} already has an object named {e.name}"
  if state.morphisms.any fun m => m.category == e.category && m.name == e.name then
    throwError "morphism {e.id.raw}: {e.category.raw} already has a morphism named {e.name}"
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  let (_, _, type) ← forallMetaTelescopeReducing (← inferType declaration)
  unless ← withTransparency .all <| isDefEq type (← categoryHomType category) do
    throwError "morphism {e.id.raw}: {e.declaration} is not a morphism of {e.category.raw}"

/-- An inclusion is a morphism between its registered object families in the selected category.
Shared families use the common telescope; dependent families retain their actual endpoint
parameters in the arrow signature. The mono proof uses precisely the same rigid parameters
and obligations as the actual arrow. -/
def validateInclusion (state : SemanticState) (e : InclusionEntry) : MetaM Unit := do
  let some category := state.categories.find? (·.id == e.category)
    | throwError "inclusion {e.id.raw} names an unregistered category {e.category.raw}"
  let some sub := state.objects.find? (·.id == e.sub)
    | throwError "inclusion {e.id.raw} names an unregistered object {e.sub.raw}"
  let some super := state.objects.find? (·.id == e.super)
    | throwError "inclusion {e.id.raw} names an unregistered object {e.super.raw}"
  unless sub.category == e.category && super.category == e.category do
    throwError "inclusion {e.id.raw}: {e.sub.raw} and {e.super.raw} are not objects of \
      {e.category.raw}"
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  forallTelescopeReducing (← inferType declaration) fun args type => do
    let expected ← categoryHomType category
    unless ← withTransparency .all <| isDefEq type expected do
      throwError "inclusion {e.id.raw}: its declaration is not a morphism of its category"
    let type ← instantiateMVars type
    let #[_, _, x, y] := type.getAppArgs
      | throwError "inclusion {e.id.raw}: its declaration is not a morphism"
    match e.parameterization with
    | .shared =>
      let source ← applyObjectParameters e.id.raw sub.declaration args
      let target ← applyObjectParameters e.id.raw super.declaration args
      unless ← withTransparency .all <| (isDefEq x source <&&> isDefEq y target) do
        throwError "inclusion {e.id.raw}: its endpoints do not use the shared parameters"
    | .dependent =>
      unless x.headBeta.isAppOf sub.declaration && y.headBeta.isAppOf super.declaration do
        throwError "inclusion {e.id.raw}: its dependent endpoints are not the named families"
    let mono ← applyObjectParameters e.id.raw e.mono args
    let monoType ← whnfR (← inferType mono)
    unless monoType.isAppOf ``CategoryTheory.Mono &&
        (← withTransparency .all <| isDefEq monoType.appArg! (mkAppN declaration args)) do
      throwError "inclusion {e.id.raw}: {e.mono} does not prove its actual arrow monic"

/-- Validate the registered owner, unique nonempty surface name, supported arity, optional
result registration, object indexing and morphism-family shape of an operation row.
The declaration supplies its actual fixed operand product, which may be heterogeneous
(for example `R × M` for scalar action); arity does not assert a power of one carrier. -/
def validateOperation (state : SemanticState) (e : OperationEntry) : MetaM Unit := do
  let some category := state.categories.find? (·.id == e.category)
    | throwError "operation {e.id.raw} names an unregistered category {e.category.raw}"
  if e.name.isEmpty then throwError "operation {e.id.raw} has no surface name"
  if state.operations.any fun o => o.category == e.category && o.name == e.name then
    throwError "operation {e.id.raw}: {e.category.raw} already has an operation {e.name}"
  unless e.arity ≤ 2 do throwError "operation {e.id.raw}: arity {e.arity} is not 0, 1 or 2"
  if let some result := e.result then
    unless state.objects.any (·.id == result) do
      throwError "operation {e.id.raw} lands in an unregistered object {result.raw}"
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  let (args, _, type) ← forallMetaTelescopeReducing (← inferType declaration)
  let some X := args[args.size - 1 - e.numerals]?
    | throwError "operation {e.id.raw}: {e.declaration} takes no object"
  unless ← withTransparency .all <| isDefEq (← inferType X) (← categoryCarrierInstance category) do
    throwError "operation {e.id.raw}: {e.declaration} is not indexed by the objects of \
      {e.category.raw}"
  let type ← whnfR type
  unless type.isAppOf ``Quiver.Hom do
    throwError "operation {e.id.raw}: {e.declaration} is not a family of morphisms"
  let some refinement := e.refines | return
  let some base := state.operations.find? (·.id == refinement.base)
    | throwError "operation {e.id.raw} refines an unregistered operation {refinement.base.raw}"
  unless base.refines.isNone && base.name == e.name && base.arity == e.arity &&
      base.result == e.result && base.numerals == e.numerals do
    throwError "operation {e.id.raw} does not retain the name, arity and result of its general owner"
  let some baseCategory := state.categories.find? (·.id == base.category)
    | throwError "operation {e.id.raw}: its general owner has no registered category"
  unless !refinement.route.isEmpty &&
      (state.routeEdges? category.expression baseCategory.expression refinement.route).isSome do
    throwError "operation {e.id.raw}: its restriction is not along a structural route from \
      {e.category.raw} to {base.category.raw}"
  let comparison ← mkConstWithFreshMVarLevels refinement.identification
  let (comparisonArgs, _, comparisonType) ← forallMetaTelescopeReducing
    (← inferType comparison)
  unless comparisonArgs.size == args.size do
    throwError "operation {e.id.raw}: its identification has different parameters"
  let objectIndex := args.size - 1 - e.numerals
  let object := comparisonArgs[objectIndex]!
  unless ← withTransparency .all <| isDefEq (← inferType object)
      (← categoryCarrierInstance category) do
    throwError "operation {e.id.raw}: its identification has the wrong source object"
  let route ← state.routeFunctor refinement.route
  let routeType ← whnf (← inferType route)
  unless ← withTransparency .all <| isDefEq (← inferType object)
      routeType.getAppArgs[0]! do
    throwError "operation {e.id.raw}: its identification object is not in the route's source"
  let route ← instantiateMVars route
  let image ← mkAppM ``Prefunctor.obj
    #[← mkAppM ``CategoryTheory.Functor.toPrefunctor #[route], object]
  let restricted := mkAppN declaration comparisonArgs
  let general ← mkAppHere base.declaration
    ((comparisonArgs.extract objectIndex args.size).set! 0 image)
  unless ← withTransparency .all <| isDefEq (← inferType restricted) (← inferType general) do
    throwError "operation {e.id.raw}: the restricted operations have different morphism families"
  let expected ← mkAppM ``Eq #[restricted, general]
  unless ← withTransparency .all <| isDefEq comparisonType expected do
    throwError "operation {e.id.raw}: {refinement.identification} does not identify the \
      restriction along {renderSteps refinement.route} with {base.id.raw}"

/-- A power-object row names a registered object family `𝒫` and truth values `Ω` of `Sets`, and
declarations whose types are those its fields state: `truth` and `member` land in `Ω`; `empty`,
`singleton`, `transpose` and `image` land in `𝒫` at some parameters; `extent` returns an object of
`Sets`; `terminal` is a family of morphisms. -/
def validatePowerObject (state : SemanticState) (e : PowerObjectEntry) : MetaM Unit := do
  let some power := state.objects.find? (·.id == e.object)
    | throwError "power object {e.id.raw} names an unregistered object {e.object.raw}"
  let some omega := state.objects.find? (·.id == e.omega)
    | throwError "power object {e.id.raw} names an unregistered object {e.omega.raw}"
  let some sets := state.categories.find? (·.id == power.category)
    | throwError "power object {e.id.raw}: {power.id.raw} has an unregistered category"
  -- The result type of a declaration after all its arguments.
  let result (declaration : Name) : MetaM Expr := do
    let constant ← mkConstWithFreshMVarLevels declaration
    let (_, _, type) ← forallMetaTelescopeReducing (← inferType constant)
    whnfR type
  let target (declaration : Name) : MetaM Expr := do
    let type ← result declaration
    unless type.isAppOf ``Quiver.Hom do
      throwError "power object {e.id.raw}: {declaration} is not a family of morphisms"
    return type.appArg!
  let family (entry : ObjectEntry) : MetaM Expr := do
    let constant ← mkConstWithFreshMVarLevels entry.declaration
    let (args, _, _) ← forallMetaTelescopeReducing (← inferType constant)
    return mkAppN constant args
  let lands (declaration : Name) (entry : ObjectEntry) : MetaM Unit := do
    unless ← withTransparency .all <| isDefEq (← target declaration) (← family entry) do
      throwError "power object {e.id.raw}: {declaration} does not land in {entry.id.raw}"
  lands e.truth omega
  let truthType ← result e.truth
  let source := truthType.appFn!.appArg!
  let point ← mkConstWithFreshMVarLevels e.point
  unless ← withTransparency .all <| isDefEq (← inferType point) source do
    throwError "power object {e.id.raw}: {e.point} is not a point of the source of {e.truth}"
  lands e.member omega
  for declaration in #[e.empty, e.singleton, e.transpose, e.image] do lands declaration power
  unless ← withTransparency .all <| isDefEq (← target e.terminal) source do
    throwError "power object {e.id.raw}: {e.terminal} does not land in the source of {e.truth}"
  unless ← withTransparency .all <| isDefEq (← result e.extent) (← categoryCarrierInstance sets) do
    throwError "power object {e.id.raw}: {e.extent} does not return an object of {sets.id.raw}"
  if let some directImage := e.directImage then
    -- Rigid X, Y and f prevent validation from specializing a family or
    -- replacing its full power-object source by a global point.
    let carrier ← categoryCarrierInstance sets
    withLocalDeclD `X carrier fun X =>
      withLocalDeclD `Y carrier fun Y => do
        let maps ← mkAppM ``Quiver.Hom #[X, Y]
        withLocalDeclD `f maps fun f => do
          let actual ← applyObjectParameters e.id.raw directImage #[X, Y, f]
          let source ← applyObjectParameters e.id.raw power.declaration #[X]
          let target ← applyObjectParameters e.id.raw power.declaration #[Y]
          let expected ← mkAppM ``Quiver.Hom #[source, target]
          unless ← withTransparency .all <| isDefEq (← inferType actual) expected do
            throwError "power object {e.id.raw}: {directImage} is not the full \
              direct-image map from its power object at X to its power object at Y"

/-- A subset-literal row names a registered power object, at most one literal form for it, and a
`denotation : ∀ X [DecidableEq X], T X → (1 ⟶ 𝒫 X)` whose literal argument is of its `type`
family `T`, which has decidable equality there, and which lands in that power object. -/
def validateSubsetLiteral (state : SemanticState) (e : SubsetLiteralEntry) : MetaM Unit := do
  let some power := state.powerObjects.find? (·.id == e.powerObject)
    | throwError "subset literal {e.id.raw} names an unregistered power object {e.powerObject.raw}"
  if state.subsetLiterals.any (·.powerObject == e.powerObject) then
    throwError "subset literal {e.id.raw}: {e.powerObject.raw} already has a literal form"
  let some object := state.objects.find? (·.id == power.object)
    | throwError "subset literal {e.id.raw}: {power.object.raw} is not a registered object"
  let denotation ← mkConstWithFreshMVarLevels e.denotation
  forallTelescopeReducing (← inferType denotation) fun args type => do
    let some literal ← args.findM? fun a => return (← inferType a).isAppOf e.type
      | throwError "subset literal {e.id.raw}: {e.denotation} takes no literal of {e.type}"
    discard <| synthInstance (← mkAppM ``DecidableEq #[← inferType literal])
    let type ← whnfR type
    unless type.isAppOf ``Quiver.Hom do
      throwError "subset literal {e.id.raw}: {e.denotation} is not a family of elements"
    let family ← mkConstWithFreshMVarLevels object.declaration
    let (familyArgs, _, _) ← forallMetaTelescopeReducing (← inferType family)
    unless ← withTransparency .all <| isDefEq type.appArg! (mkAppN family familyArgs) do
      throwError "subset literal {e.id.raw}: {e.denotation} does not land in {power.object.raw}"
  if let some evaluation := e.evaluation then
    validateProofProcedure s!"subset literal {e.id.raw}" "evaluation" evaluation

/-- A binder row (`lean-cas-dsl/specs/binders.md`) names a registered category, a nonempty token,
an `operation : ∀ params, M params ⟶ Y params` that is a morphism family of the category, and a
`domain : ∀ params, D params` with exactly the operation's parameters that lands in the category's
objects. The source `M` is a registered object of the category with an admission and evidence,
whose admitted element is a map `D params → Y params`: the bound map is admitted there and nowhere
else. -/
def validateBinder (state : SemanticState) (e : BinderEntry) : MetaM Unit := do
  let some category := state.categories.find? (·.id == e.category)
    | throwError "binder {e.id.raw} names an unregistered category {e.category.raw}"
  if e.token.isEmpty then throwError "binder {e.id.raw} has no notation token"
  let operation ← mkConstWithFreshMVarLevels e.operation
  let domain ← mkConstWithFreshMVarLevels e.domain
  forallTelescopeReducing (← inferType operation) fun params type => do
    unless ← withTransparency .all <| isDefEq type (← categoryHomType category) do
      throwError "binder {e.id.raw}: {e.operation} is not a morphism family of {e.category.raw}"
    let type ← instantiateMVars (← whnfR type)
    let source := type.appFn!.appArg!
    let target := type.appArg!
    -- The domain takes exactly the operation's parameters.
    let D ← forallBoundedTelescope (← inferType domain) params.size fun ds result => do
      unless ds.size == params.size && result.getForallBinderNames.isEmpty do
        throwError "binder {e.id.raw}: {e.domain} does not take exactly the parameters of \
          {e.operation}"
      -- A parameter's type mentions the earlier parameters: compare in one telescope.
      for i in [0:ds.size] do
        let d := (← inferType ds[i]!).replaceFVars ds[:i] params[:i]
        unless ← withTransparency .all <| isDefEq d (← inferType params[i]!) do
          throwError "binder {e.id.raw}: the parameters of {e.domain} are not those of \
            {e.operation}"
      unless ← withTransparency .all <| isDefEq result (← categoryCarrierInstance category) do
        throwError "binder {e.id.raw}: {e.domain} does not return an object of {e.category.raw}"
      return mkAppN domain params
    -- Identify the actual named source before comparing its parameters: unfolding carriers
    -- would let a vector object borrow the admission of `Maps` (Foundation/Maps.lean).
    -- The source's own admission and evidence must admit maps `D → Y`.
    let candidates := state.objects.filter fun o =>
      o.category == e.category && o.admission.isSome && o.evidence.isSome
    let mut found := false
    for o in candidates do
      unless source.headBeta.isAppOf o.declaration do continue
      let some admission := o.admission | continue
      let constant ← mkConstWithFreshMVarLevels admission
      let (args, infos, result) ← forallMetaTelescopeReducing (← inferType constant)
      let result ← whnfR result
      unless result.isAppOf ``Quiver.Hom do continue
      -- The element is the first explicit binder the admission's target does not mention, read
      -- before unification assigns the object's parameters.
      let target' := result.appArg!
      let element? := (List.range args.size).find? fun i =>
        infos[i]!.isExplicit && (target'.findMVar? (· == args[i]!.mvarId!)).isNone
      let some i := element? | continue
      unless target'.headBeta.isAppOf o.declaration do continue
      unless ← withTransparency .reducible <| isDefEq target' source do continue
      let maps ← mkArrow D target
      unless ← withTransparency .all <| isDefEq (← inferType args[i]!) maps do
        throwError "binder {e.id.raw}: the object {o.id.raw} that {e.operation} is defined on \
          admits elements of{indentExpr (← instantiateMVars (← inferType args[i]!))}\nnot maps \
          {indentExpr maps}"
      found := true
      break
    unless found do
      throwError "binder {e.id.raw}: the source of {e.operation}{indentExpr source}\nis not a \
        registered object of {e.category.raw} with an admission and evidence"

/-- An adjunction row names a Mathlib `Adjunction L R` between exactly its two registered
functors. -/
def validateAdjunction (state : SemanticState) (e : AdjunctionEntry) : MetaM Unit := do
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  let (_, _, type) ← forallMetaTelescopeReducing (← inferType declaration)
  let type ← whnfR type
  unless type.isAppOfArity ``CategoryTheory.Adjunction 6 do
    throwError "adjunction {e.id.raw}: {e.declaration} is not an adjunction"
  let args := type.getAppArgs
  for (actual, id, side) in #[(args[4]!, e.left, "left"), (args[5]!, e.right, "right")] do
    unless ← withTransparency .all <| isDefEq actual (← state.routeFunctor #[.functor id]) do
      throwError "adjunction {e.id.raw}: its {side} adjoint is not {id.raw}"

/-- The identity functor on the source of the functor `F`. -/
def identityOnSourceOf (F : Expr) : MetaM Expr := do
  let type ← whnf (← inferType F)
  let .const ``CategoryTheory.Functor [v₁, _, u₁, _] := type.getAppFn
    | throwError "not a functor: {F}"
  let #[C, instC, _, _] := type.getAppArgs | throwError "malformed functor type"
  return mkAppN (mkConst ``CategoryTheory.Functor.id [v₁, u₁]) #[C, instC]

/-- The Mathlib composites along `left` and `right`; an empty list is the identity of the source
of the other side (a cell between two identities is not registered). -/
def SemanticState.cellEndpoints (state : SemanticState) (left right : Array EdgeRef) :
    MetaM (Expr × Expr) := do
  match left.isEmpty, right.isEmpty with
  | false, false => return (← state.routeFunctor left, ← state.routeFunctor right)
  | true, false =>
      let R ← state.routeFunctor right
      return (← identityOnSourceOf R, R)
  | false, true =>
      let L ← state.routeFunctor left
      return (L, ← identityOnSourceOf L)
  | true, true => throwError "a cell between two identity functors is an endomorphism of 𝟭"

/-- A cell row names a natural transformation (an isomorphism when invertible) between exactly
the composites of its two lists of registered functors (CC-CALC). -/
def validateCell (state : SemanticState) (e : CellEntry) : MetaM Unit := do
  let (left, right) ← state.cellEndpoints e.left e.right
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  let (_, _, type) ← forallMetaTelescopeReducing (← inferType declaration)
  let (actualLeft, actualRight) ← do
    let type ← whnfR type
    if type.isAppOfArity ``CategoryTheory.Iso 4 then
      unless e.invertible do
        throwError "cell {e.id.raw}: {e.declaration} is an isomorphism; register it invertible"
      pure (type.getAppArgs[2]!, type.getAppArgs[3]!)
    else
      if e.invertible then
        throwError "cell {e.id.raw}: an invertible cell is a natural isomorphism"
      let type ← whnf type
      unless type.isAppOfArity ``CategoryTheory.NatTrans 6 do
        throwError "cell {e.id.raw}: {e.declaration} is not a natural transformation"
      pure (type.getAppArgs[4]!, type.getAppArgs[5]!)
  unless ← withTransparency .all <| isDefEq actualLeft left do
    throwError "cell {e.id.raw}: its source functor is not the composite {renderSteps e.left}"
  unless ← withTransparency .all <| isDefEq actualRight right do
    throwError "cell {e.id.raw}: its target functor is not the composite {renderSteps e.right}"

/-- A presentation comparison is a typed isomorphism between the declared
object families, at its actual dependent parameters, checked under rigid locals. -/
def validatePresentation (state : SemanticState) (e : PresentationComparisonEntry) :
    MetaM Unit := do
  if e.name.isEmpty then throwError "presentation {e.id.raw} has no surface name"
  if let some evaluation := e.evaluation then
    validateProofProcedure s!"presentation {e.id.raw}" "evaluation" evaluation
  if state.presentations.any (·.name == e.name) then
    throwError "presentation {e.id.raw}: its surface name is already registered"
  let some source := state.objects.find? (·.id == e.source)
    | throwError "presentation {e.id.raw}: its source object is not registered"
  let some target := state.objects.find? (·.id == e.target)
    | throwError "presentation {e.id.raw}: its target object is not registered"
  unless source.category == target.category do
    throwError "presentation {e.id.raw}: its endpoints have different categories"
  let some category := state.categories.find? (·.id == source.category)
    | throwError "presentation {e.id.raw}: its category is not registered"
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  forallTelescopeReducing (← inferType declaration) fun _ result => do
    let result ← whnfR result
    checkIsoCategory e.id.raw category result
    let some ``CategoryTheory.Iso := result.getAppFn.constName?
      | throwError "presentation {e.id.raw}: its declaration is not an isomorphism"
    let #[_, _, x, y] := result.getAppArgs
      | throwError "presentation {e.id.raw}: its declaration is not an isomorphism"
    unless x.headBeta.isAppOf source.declaration && y.headBeta.isAppOf target.declaration do
      throwError "presentation {e.id.raw}: its isomorphism does not retain its named endpoints"

/-- Validate a directly applied construction at its full, rigid dependent signature.
Its source is the declared source, retaining the selected categories and functors. -/
def validateConstruction (state : SemanticState) (e : ConstructionEntry) : MetaM Unit := do
  if e.name.isEmpty then throwError "construction {e.id.raw} has no surface name"
  if state.constructions.any (·.name == e.name) then
    throwError "construction {e.id.raw}: its surface name is already registered"
  let some target := state.category? e.target
    | throwError "construction {e.id.raw}: its target category is not registered"
  let declaration ← mkConstWithFreshMVarLevels e.declaration
  forallTelescopeReducing (← inferType declaration) fun _ result => do
    let result ← whnf result
    unless result.isAppOfArity ``CategoryTheory.Functor 4 do
      throwError "construction {e.id.raw}: its declaration is not a family of functors"
    unless ← withTransparency .all <| isDefEq result.getAppArgs[2]!
        (← categoryCarrierInstance target) do
      throwError "construction {e.id.raw}: its functor has the wrong target"
    unless ← withTransparency .all <| isDefEq result.getAppArgs[3]!
        (← categoryStructureInstance target) do
      throwError "construction {e.id.raw}: its target has the wrong category structure"

/-- A method row names a registered functor whose source is its owner (`.object`) or the core
of its owner (`.isoInvariant`, the registered constructor whose semantics is
`CasCatalogue.Constructors.core`). -/
def validateMethodEntry (state : SemanticState) (e : MethodEntry) : MetaM Unit := do
  let functor ← match state.functor? e.functor with
    | some entry => pure entry
    | none => throwError "method {e.id.raw} names an unregistered functor {e.functor.raw}"
  unless e.owner.isRegistered state do
    throwError "method {e.id.raw} has an unregistered owner"
  match e.shape with
  | .object =>
      unless functor.source.syntacticEq e.owner do
        throwError "method {e.id.raw}: functor {e.functor.raw} is not defined on its owner"
  | .isoInvariant =>
      let isCoreOfOwner : Bool := match functor.source with
        | .construct constructor #[.category category] =>
            category.syntacticEq e.owner &&
              (state.constructor? constructor).any
                (·.semantics == `CasCatalogue.Constructors.core)
        | _ => false
      unless isCoreOfOwner do
        throwError
          "method {e.id.raw}: functor {e.functor.raw} is not defined on the core of its owner"
  validateMethodLevel state e functor

/-- An identity functor retains the category structure selected by its bundled category. -/
private def constructorIdentity (category : Expr) : MetaM Expr := do
  let carrier ← mkAppM ``CategoryTheory.Bundled.α #[category]
  let instance_ ← mkAppM ``CategoryTheory.Bundled.str #[category]
  mkAppOptM ``CategoryTheory.Functor.id #[some carrier, some instance_]

private def constructorFunctorType (source target : Expr) : MetaM Expr := do
  let C ← mkAppM ``CategoryTheory.Bundled.α #[source]
  let D ← mkAppM ``CategoryTheory.Bundled.α #[target]
  let instC ← mkAppM ``CategoryTheory.Bundled.str #[source]
  let instD ← mkAppM ``CategoryTheory.Bundled.str #[target]
  mkAppOptM ``CategoryTheory.Functor #[some C, some instC, some D, some instD]

/-- Applying an interface must determine every ordinary parameter from its required inputs.
An extra assumption invisible in the result type is not an action on all those inputs. -/
private def constructorApplication (e : ConstructorEntry) (name : Name)
    (categories arguments : Array Expr) : MetaM Expr := do
  let value ← instantiateMVars (← applyConstructorInterface name categories arguments)
  if value.hasExprMVar then
    throwError "constructor {e.id.raw}: {name} requires parameters outside its declared interface"
  return value

private def checkConstructorIso (e : ConstructorEntry) (field : String)
    (type left right : Expr) : MetaM Unit := do
  let type ← whnfR type
  unless type.isAppOfArity ``CategoryTheory.Iso 4 do
    throwError "constructor {e.id.raw}: {field} is not a natural isomorphism"
  unless ← withTransparency .all <| isDefEq type.getAppArgs[2]! left do
    throwError "constructor {e.id.raw}: {field} has the wrong source functor"
  unless ← withTransparency .all <| isDefEq type.getAppArgs[3]! right do
    throwError "constructor {e.id.raw}: {field} has the wrong target functor"
  let expected ← mkAppHere ``CategoryTheory.Iso #[left, right]
  unless ← withTransparency .all <| isDefEq type expected do
    throwError "constructor {e.id.raw}: {field} uses a different category structure"

/-- Check the complete action of a unary category constructor against its registered
semantics. Its comparisons are checked under rigid category, functor and isomorphism locals;
an isomorphism on a different construction cannot stand in for one of these fields. -/
def validateConstructor (e : ConstructorEntry) : MetaM Unit := do
  let semanticsConstant ← mkConstWithFreshMVarLevels e.semantics
  let (_, binderInfos, result) ←
    forallMetaTelescopeReducing (← inferType semanticsConstant)
  unless (binderInfos.filter (·.isExplicit)).size == e.signature.size do
    throwError "constructor {e.id.raw} semantics does not have its signature's arity"
  unless (← whnfR result).isAppOf ``CategoryTheory.Cat do
    throwError "constructor {e.id.raw} semantics does not return a category"
  let some action := e.functorialAction | do
    unless e.comparisonAction.isNone && e.identityComparison.isNone &&
        e.compositionComparison.isNone do
      throwError "constructor {e.id.raw}: comparisons require an action on functors"
    return
  unless e.signature == #[.category] do
    throwError "constructor {e.id.raw}: a functorial action requires one category argument"
  let some comparison := e.comparisonAction
    | throwError "constructor {e.id.raw}: its functorial action requires a comparison action"
  let some identity := e.identityComparison
    | throwError "constructor {e.id.raw}: its functorial action requires an identity comparison"
  let some composition := e.compositionComparison
    | throwError "constructor {e.id.raw}: its functorial action requires a composition comparison"
  for (name, arity) in #[(action, 1), (comparison, 1), (identity, 1), (composition, 2)] do
    let declaration ← mkConstWithFreshMVarLevels name
    let (_, binders, _) ← forallMetaTelescopeReducing (← inferType declaration)
    unless (binders.filter (·.isExplicit)).size == arity do
      throwError "constructor {e.id.raw}: {name} has the wrong explicit interface arity"
  -- These locals are independent of each declaration's own telescope. A declaration
  -- restricted to automorphisms or endofunctors cannot validate by specializing them.
  withLocalDeclD `C (← mkConstWithFreshMVarLevels ``LeanCategories.ObjCat) fun C => do
    withLocalDeclD `D (← mkConstWithFreshMVarLevels ``LeanCategories.ObjCat) fun D => do
      withLocalDeclD `E (← mkConstWithFreshMVarLevels ``LeanCategories.ObjCat) fun E => do
        let CD ← constructorFunctorType C D
        let DE ← constructorFunctorType D E
        withLocalDeclD `F CD fun F => do
          withLocalDeclD `G CD fun G => do
            withLocalDeclD `H DE fun H => do
              let KC ← constructorApplication e e.semantics #[C] #[C]
              let KD ← constructorApplication e e.semantics #[D] #[D]
              let KF ← constructorApplication e action #[C, D] #[F]
              let KG ← constructorApplication e action #[C, D] #[G]
              let KH ← constructorApplication e action #[D, E] #[H]
              unless ← withTransparency .all <| isDefEq (← inferType KF)
                  (← constructorFunctorType KC KD) do
                throwError "constructor {e.id.raw}: its action changes its declared categories"
              withLocalDeclD `α (← mkAppHere ``CategoryTheory.Iso #[F, G]) fun α => do
                let mapped ← constructorApplication e comparison #[C, D] #[α]
                checkConstructorIso e "comparison action" (← inferType mapped) KF KG
              let identityCell ← constructorApplication e identity #[C] #[C]
              checkConstructorIso e "identity comparison" (← inferType identityCell)
                (← constructorApplication e action #[C, C] #[← constructorIdentity C])
                (← constructorIdentity KC)
              let compositionCell ← constructorApplication e composition #[C, D, E] #[F, H]
              checkConstructorIso e "composition comparison" (← inferType compositionCell)
                (← constructorApplication e action #[C, E] #[← mkFunctorComp F H])
                (← mkFunctorComp KF KH)

/-- Inspect declaration types before atomically persisting a semantic row. -/
def validateSemanticEntryDeclaration (entry : SemanticEntry) : MetaM Unit := do
  let state := semanticExt.getState (← getEnv)
  match entry with
  | .category e => do
      ensureCategoryDeclaration e.declaration
      ensureCategoryRealization e.realization
      match e.expression with
      | .familyApp family _ =>
          match state.categoryFamily? family with
          | some familyEntry =>
              validateCategoryDeclarationRealization state e.expression e.declaration e.realization
                (some familyEntry.realization)
          | none => throwError "category entry {e.id.raw} refers to an unregistered family"
      | _ => validateCategoryDeclarationRealization state e.expression e.declaration e.realization none
      match e.expression, e.refinementRealization with
      | .refine .., some refinement =>
          validateRefinementDeclarationRealization state e.expression e.declaration refinement
      | .refine .., none =>
          throwError "refinement category {e.id.raw} has no typed RefinementRealization"
      | _, some _ =>
          throwError "non-refinement category {e.id.raw} carries a refinement realization"
      | _, none => pure ()
      validateNotPropertyAtom state e
      unless e.name.isEmpty do
        if state.categories.any (·.name == e.name) then
          throwError "category {e.id.raw}: a category is already named {e.name}"
  | .categoryFamily e => do
      ensureCategoryFamilyRealization e.id e.schema e.realization
      validateCategoryFamilyTransportDecl e.id e.schema e.realization e.transport
        e.transportSemantics
  | .classifier e => do
      ensureClassifierDeclaration e.declaration
      ensureClassifierRealization e.realization
      validateClassifierDeclarationRealization state e
  | .functor e => do
      match e.expression with
      | .atomic id =>
          unless id == e.id do
            throwError
              "registry functor {e.id.raw} has an atomic expression for {id.raw}"
      | _ => pure ()
      ensureFunctorDeclaration e.declaration
      ensureFunctorRealization e.realization
      validateFunctorDeclarationRealization state e.expression e.declaration e.realization
      validateImmediateFunctor state e
  | .opaque e => do
      ensureCategoryDeclaration e.declaration
      ensureCategoryRealization e.realization
      validateCategoryDeclarationRealization state (.opaque e.id) e.declaration e.realization none
      for port in e.ports do
        ensureFunctorDeclaration port.declaration
        ensureFunctorRealization port.realization
        validateOpaquePortRealization state port
  | .fibration e => validateFibrationEvidence state e
  | .presentation e => validatePresentation state e
  | .construction e => validateConstruction state e
  | .method e => validateMethodEntry state e
  | .property e => validateProperty state e
  | .lift e => validateLift state e
  | .cell e => validateCell state e
  | .limit e => validateLimit state e
  | .adjunction e => validateAdjunction state e
  | .object e => validateObject state e
  | .literal e => validateLiteral state e
  | .numeral e => validateNumeral state e
  | .graphLiteral e => validateGraphLiteral state e
  | .morphism e => validateMorphism state e
  | .operation e => validateOperation state e
  | .inclusion e => validateInclusion state e
  | .powerObject e => validatePowerObject state e
  | .subsetLiteral e => validateSubsetLiteral state e
  | .binder e => validateBinder state e
  | .constructor e => validateConstructor e

/-! ### Who may write the semantic registry

Semantics are mathematics: they are registered only in `lean-categories` modules. The module a row
is written in is read from the environment, so the rule holds whatever path the row takes. -/

/-- Every semantic row, grouped by the imported module that wrote it. -/
def semanticRowsByModule (env : Environment) : Array (Name × Array SemanticEntry) :=
  env.header.moduleNames.mapIdx fun index module =>
    (module, semanticExt.getModuleEntries env index)

/-- The declarations of a row that denote operations, elements and domains, which the totality
gate reads (LC-14, LC-16). -/
def SemanticEntry.totalityDeclarations : SemanticEntry → Array Name
  | .object e => #[e.declaration] ++ e.generator.toArray ++ e.application.toArray ++
      e.components.toArray.flatMap (fun components => #[components.arity, components.projection]) ++
      e.constants.toArray ++ e.inclusion.toArray ++ e.admission.toArray
  | .numeral e => #[e.declaration]
  | .morphism e => #[e.declaration]
  | .operation e => #[e.declaration]
  | .inclusion e => #[e.declaration]
  | .graphLiteral e => #[e.denotation]
  | .literal e => #[e.denotation]
  | .powerObject e =>
      #[e.truth, e.point, e.member, e.transpose, e.extent, e.empty, e.singleton, e.terminal, e.image] ++
        e.directImage.toArray
  | .subsetLiteral e => #[e.denotation]
  | .binder e => #[e.operation, e.domain]
  | .constructor e => #[e.semantics] ++ e.functorialAction.toArray ++
      e.comparisonAction.toArray ++ e.identityComparison.toArray ++
      e.compositionComparison.toArray
  | _ => #[]

/- Validate the elaborated declaration and persist exactly one registry entry. -/
private def persistSemanticEntry (entry : SemanticEntry) : MetaM Unit := do
  validateSemanticEntryDeclaration entry
  ensureTotal entry.stableId entry.totalityDeclarations
  let env ← getEnv
  let state := semanticExt.getState env
  if state.hasEntryId entry then
    throwError "duplicate normalized-category registry ID: {entry.stableId}"
  match entry with
  | .category e =>
      if state.categories.any fun existing =>
          existing.expression.syntacticEq e.expression then
        throwError "duplicate normalized-category registry expression"
  | _ => pure ()
  match entry with
  | .category e =>
      unless categoryIdMatchesExpression e.id e.expression do
        throwError "category entry {e.id.raw} does not use its own category expression ID"
      let isSelf := match e.expression with
        | .atom id | .opaque id => id == e.id
        | _ => false
      if (!e.expression.isRegistered state && !isSelf) || !e.expression.referencesValid state then
        throwError "category entry {e.id.raw} has an unresolved or ill-typed functor reference"
  | .functor e =>
      if !e.source.isRegistered state || !e.target.isRegistered state ||
          !e.source.referencesValid state || !e.target.referencesValid state ||
          !e.expression.referencesValid state then
        throwError "functor entry {e.id.raw} has an unresolved or unregistered endpoint"
  | .classifier e => do
      if state.hasClassifierAndHost e then
        throwError "duplicate normalized registry classifier/host identity: {e.id.raw}"
      unless e.host.isRegistered state && e.host.referencesValid state do
        throwError "classifier entry {e.id.raw} has an unresolved or unregistered host"
  | .opaque e =>
      let category ← match state.categories.find? (·.id == e.id) with
        | some category => pure category
        | none => throwError "opaque category entry {e.id.raw} has no registered category"
      unless opaqueCategoryMatchesCategory category e do
        throwError "opaque category entry {e.id.raw} does not match its registered category"
      unless e.realization == category.realization do
        throwError "opaque category entry {e.id.raw} does not use its registered realization"
      for port in e.ports do
        unless port.source.syntacticEq (.opaque e.id) do
          throwError "opaque port {port.id.raw} is owned by another opaque category"
        unless port.source.isRegistered state && port.target.isRegistered state do
          throwError "opaque port {port.id.raw} has an unregistered endpoint"
      match duplicateOpaquePortId (e.ports.toList.map (·.id)) with
      | some id => throwError "duplicate opaque port ID {id.raw}"
      | none => pure ()
      for category in state.opaqueCategories do
        for port in e.ports do
          unless !category.ports.any fun registered => registered.id == port.id do
            throwError "duplicate opaque port ID {port.id.raw}"
  | _ => pure ()
  for declaration in entry.declarations do
    if declaration.isAnonymous then
      throwError "registry entry {entry.stableId} has no declaration name"
    if (env.find? declaration).isNone then
      throwError "registry entry {entry.stableId} refers to unknown declaration {declaration}"
  modifyEnv (semanticExt.addEntry · entry)

/-- Register one semantic row, returning finite-shape naming failures as structured values. Only
`lean-categories` may register semantics. Other schema and elaboration failures remain exceptions. -/
def addSemanticEntryCheckedResult (entry : SemanticEntry) :
    ExceptT LimitObjectNameError MetaM Unit := do
  let module := (← getEnv).mainModule
  unless semanticAuthorRoots.contains module.getRoot do
    throwError "semantic row {entry.stableId}: {module} is not a `lean-categories` module; the \
      semantics of the CAS are registered only in `lean-categories` (normalized_registry); a leaf \
      registers an opaque implementation for a catalogue operation and contributes no semantics"
  match entry with
  | .limit e => validateLimitObjectNamesResult e
  | _ => pure ()
  persistSemanticEntry entry

/-- Register one semantic row through the exception-based elaboration interface. -/
def addSemanticEntryChecked (entry : SemanticEntry) : MetaM Unit := do
  liftLimitObjectNameResult (← (addSemanticEntryCheckedResult entry).run)

/--
Atomically elaborate and register one authored registry declaration.

The command is deliberately entry-by-entry: an imported module contributes its own
declarations directly to the persistent environment extension instead of assembling a
second in-memory manifest and replaying it later.
-/
syntax (name := normalizedSemanticEntry) "normalized_registry " term : command

elab_rules : command
  | `(normalized_registry $entry) => do
      let command ← `(run_cmd
        liftTermElabM do
          addSemanticEntryChecked $entry)
      elabCommand command


/-!
## Classifier identities and operation-defined collision owners (feature 005 T005)

The declarations below supply the missing mathematical owners used by the #30 collision
regressions. They are definitions, not extra registry taxonomy: each total category is a full
subcategory of its actual host unless noted otherwise. Sources are recorded with each operation.
-/

namespace ClassifierIdentity

open CategoryTheory AlgebraicGeometry

universe u v

/-- Infinite types, as a full subcategory of `Type u`. -/
abbrev InfiniteSetCat : Type (u + 1) :=
  ObjectProperty.FullSubcategory (C := Type u) (fun X : Type u => Infinite X)

/-- The infinite-set classifier on sets. -/
noncomputable def infinite : Classifier LeanCategories.Foundation.Mathlib.Sets where
  total := Cat.of InfiniteSetCat.{u}
  forget := (ObjectProperty.ι (C := Type u) (fun X : Type u => Infinite X)).toCatHom

/-- Whether a magma has a finite set whose elements generate it under its own multiplication.
This is the operation in Sage `Magmas.SubcategoryMethods.FinitelyGeneratedAsMagma`, expressed by
surjectivity from Mathlib's free magma instead of by a finite-object hypothesis. Morphisms are not
required to preserve a selected generating family. -/
def IsFinitelyGeneratedMagma (M : MagmaCat.{u}) : Prop :=
  ∃ generators : Finset M, Function.Surjective
    (FreeMagma.lift (fun x : generators => (x : M)) : FreeMagma generators →ₙ* M)

/-- Finitely generated magmas as a full subcategory of `MagmaCat`. -/
abbrev FinitelyGeneratedMagmaCat : Type (u + 1) :=
  ObjectProperty.FullSubcategory (C := MagmaCat.{u}) IsFinitelyGeneratedMagma

/-- The finite-generation classifier on magmas. -/
noncomputable def finitelyGeneratedMagma : Classifier LeanCategories.Algebra.Magmas where
  total := Cat.of FinitelyGeneratedMagmaCat.{u}
  forget := (ObjectProperty.ι (C := MagmaCat.{u}) IsFinitelyGeneratedMagma).toCatHom

/-- The domain classifier on its lowest current host, commutative rings. -/
noncomputable def domainOnCommutativeRings :
    Classifier LeanCategories.Algebra.CommutativeRings where
  total := Cat.of LeanCategories.Algebra.DomainCat.{u}
  forget := (ObjectProperty.ι (C := CommRingCat.{u}) (fun R => IsDomain R)).toCatHom

/-- A scheme morphism of relative dimension `n` in the sense of Stacks 29.30.1 (tag 02NJ):
it is locally of finite type and every nonempty scheme-theoretic fibre is equidimensional of
dimension `n`. The formula is the `IsPureDimensional` operation found by the LC-09
`topologicalKrullDim` search in TauCeti `Topology/PureDimension.lean`, transported to the fibres.
Empty fibres are allowed. Smoothness is neither added nor replaced by
`SmoothOfRelativeDimension`. -/
def HasRelativeDimension (n : ℕ) {X Y : Scheme.{u}} (f : X ⟶ Y) : Prop :=
  LocallyOfFiniteType f ∧
    ∀ y : Y, Nonempty (f.fiber y) →
      ∀ Z ∈ irreducibleComponents (f.fiber y), topologicalKrullDim Z = n

/-- The relative-dimension-one classifier on `Schemes/S`. -/
noncomputable def relativeDimensionOne (S : Scheme.{u}) : Classifier (Cat.of (Over S)) where
  total := Cat.of (ObjectProperty.FullSubcategory
    (C := Over S) (fun X => HasRelativeDimension 1 X.hom))
  forget := (ObjectProperty.ι (C := Over S) (fun X => HasRelativeDimension 1 X.hom)).toCatHom

/-- The relative-dimension-one classifier on the schemes-over-a-ring host expression. -/
noncomputable def relativeDimensionOneOverRing (S : CommRingCat.{u}) :
    Classifier (Cat.of (Over (Spec S))) :=
  relativeDimensionOne (Spec S)

/-- The category of finite bounded lattices and bounded-lattice homomorphisms. Mathlib supplies
`BddLat` and the distributive finite variant separately; this is their non-distributive composition,
needed because trim and extremal lattices need not be distributive. -/
structure FinBddLat extends BddLat where
  [isFintype : Fintype carrier]

namespace FinBddLat

instance : CoeSort FinBddLat Type* := ⟨fun X => X.carrier⟩

instance (X : FinBddLat) : Lattice X := X.str
instance (X : FinBddLat) : BoundedOrder X := X.isBoundedOrder

attribute [instance] FinBddLat.isFintype

/-- Bundle a finite bounded lattice without imposing distributivity. -/
abbrev of (α : Type*) [Lattice α] [BoundedOrder α] [Fintype α] : FinBddLat where
  carrier := α

/-- The type of bounded-lattice homomorphisms of finite bounded lattices. -/
@[ext]
structure Hom (X Y : FinBddLat.{u}) where
  _mkInternal ::
  hom' : BoundedLatticeHom X Y

instance : Category FinBddLat.{u} where
  Hom X Y := Hom X Y
  id X := ⟨BoundedLatticeHom.id X⟩
  comp f g := ⟨g.hom'.comp f.hom'⟩

instance : ConcreteCategory FinBddLat (BoundedLatticeHom · ·) where
  hom := Hom.hom'
  ofHom := Hom._mkInternal

/-- Expose a morphism as its underlying bounded-lattice homomorphism. -/
abbrev Hom.hom {X Y : FinBddLat.{u}} (f : X ⟶ Y) :=
  ConcreteCategory.hom (C := FinBddLat) f

end FinBddLat

/-- The generating host of the non-distributive finite-lattice classifiers. -/
noncomputable def FiniteBoundedLattices : ObjCat.{u + 1, u} := Cat.of FinBddLat.{u}

/-- The generating host of the Stone classifier. -/
noncomputable def FiniteBoundedDistributiveLattices : ObjCat.{u + 1, u} :=
  Cat.of FinBddDistLat.{u}

/-- Left modularity of one lattice element (Sage `is_left_modular_element`). -/
def IsLeftModular {α : Type u} [Lattice α] (x : α) : Prop :=
  ∀ ⦃y z : α⦄, y ≤ z → (y ⊔ x) ⊓ z = y ⊔ (x ⊓ z)

/-- An extremal finite lattice: a longest strict chain has `n` cover relations, and there are `n`
join-irreducibles and `n` meet-irreducibles. `Order.krullDim` counts exactly those relations;
Mathlib's `SupIrred` and `InfIrred` exclude the bottom and top respectively, as Sage does. -/
def IsExtremal (α : Type u) [Lattice α] [BoundedOrder α] [Fintype α] : Prop :=
  ∃ n : ℕ, Order.krullDim α = n ∧
    Nat.card {x : α // SupIrred x} = n ∧ Nat.card {x : α // InfIrred x} = n

/-- Trim means extremal and left modular. -/
def IsTrim (α : Type u) [Lattice α] [BoundedOrder α] [Fintype α] : Prop :=
  IsExtremal α ∧ ∀ x : α, IsLeftModular x

/-- Join semidistributivity, using the lattice operations directly. -/
def IsJoinSemidistributive (α : Type u) [Lattice α] : Prop :=
  ∀ e x y : α, e ⊔ x = e ⊔ y → e ⊔ x = e ⊔ (x ⊓ y)

/-- Meet semidistributivity, the dual operation identity. -/
def IsMeetSemidistributive (α : Type u) [Lattice α] : Prop :=
  ∀ e x y : α, e ⊓ x = e ⊓ y → e ⊓ x = e ⊓ (x ⊔ y)

/-- Semidistributivity is the conjunction of its join and meet forms. -/
def IsSemidistributive (α : Type u) [Lattice α] : Prop :=
  IsJoinSemidistributive α ∧ IsMeetSemidistributive α

/-- `aStar` is the meet-pseudocomplement: the greatest element whose meet with `a` is bottom. -/
def IsPseudocomplement {α : Type u} [Lattice α] [OrderBot α] (aStar : α → α) : Prop :=
  ∀ a b : α, b ≤ aStar a ↔ a ⊓ b = ⊥

/-- A finite Stone lattice is a pseudocomplemented distributive lattice satisfying
`a* ⊔ a** = ⊤`. The pseudocomplement is data in the defining proposition, not Boolean negation or a
new parallel class of lattices. -/
def IsStone (α : Type u) [DistribLattice α] [BoundedOrder α] [Fintype α] : Prop :=
  ∃ aStar : α → α, IsPseudocomplement aStar ∧
    ∀ a : α, aStar a ⊔ aStar (aStar a) = ⊤

/-- Every maximal chain has the same number of elements, equivalently the same length. `Flag` is
Mathlib's maximal-chain type, not an arbitrary finite chain. -/
def IsChainGraded (α : Type u) [PartialOrder α] [Fintype α] : Prop :=
  ∀ left right : Flag α, Nat.card left = Nat.card right

/-- The trim classifier on finite bounded lattices. -/
noncomputable def trim : Classifier FiniteBoundedLattices where
  total := Cat.of (ObjectProperty.FullSubcategory (C := FinBddLat.{u}) (fun L => IsTrim L))
  forget := (ObjectProperty.ι (C := FinBddLat.{u}) (fun L => IsTrim L)).toCatHom

/-- The Stone classifier on finite bounded distributive lattices. -/
noncomputable def stone : Classifier FiniteBoundedDistributiveLattices where
  total := Cat.of (ObjectProperty.FullSubcategory (C := FinBddDistLat.{u}) (fun L => IsStone L))
  forget := (ObjectProperty.ι (C := FinBddDistLat.{u}) (fun L => IsStone L)).toCatHom

/-- The extremal classifier on finite bounded lattices. -/
noncomputable def extremal : Classifier FiniteBoundedLattices where
  total := Cat.of (ObjectProperty.FullSubcategory (C := FinBddLat.{u}) (fun L => IsExtremal L))
  forget := (ObjectProperty.ι (C := FinBddLat.{u}) (fun L => IsExtremal L)).toCatHom

/-- The semidistributive classifier on finite bounded lattices. -/
noncomputable def semidistributive : Classifier FiniteBoundedLattices where
  total := Cat.of (ObjectProperty.FullSubcategory
    (C := FinBddLat.{u}) (fun L => IsSemidistributive L))
  forget := (ObjectProperty.ι (C := FinBddLat.{u}) (fun L => IsSemidistributive L)).toCatHom

/-- The chain-graded classifier on finite bounded lattices. -/
noncomputable def chainGraded : Classifier FiniteBoundedLattices where
  total := Cat.of (ObjectProperty.FullSubcategory (C := FinBddLat.{u}) (fun L => IsChainGraded L))
  forget := (ObjectProperty.ι (C := FinBddLat.{u}) (fun L => IsChainGraded L)).toCatHom

/-- The carrier of Day's doubling of a subset `S`: one ordinary copy of the whole lattice and a
second branch restricted to `S`. The order is the lexicographic order on `α × Bool`. -/
abbrev DayDoubling {α : Type u} [PartialOrder α] (S : Set α) : Type u :=
  {x : Lex (α × Bool) // (ofLex x).2 = true → (ofLex x).1 ∈ S}

namespace DayDoubling

variable {α : Type u} [Lattice α] [BoundedOrder α]

/-- Join for the lexicographic order: comparable inputs keep their larger endpoint, inputs at the
same underlying point take the later branch, and incomparable inputs use the ordinary copy of the
join. -/
noncomputable def sup (x y : DayDoubling (α := α) S) : DayDoubling (α := α) S := by
  by_cases hxy : (ofLex x.val).1 < (ofLex y.val).1
  · exact y
  by_cases hyx : (ofLex y.val).1 < (ofLex x.val).1
  · exact x
  by_cases heq : (ofLex x.val).1 = (ofLex y.val).1
  · refine ⟨toLex ((ofLex x.val).1, max (ofLex x.val).2 (ofLex y.val).2), ?_⟩
    intro h
    cases hx : (ofLex x.val).2 <;> cases hy : (ofLex y.val).2
    · simp [hx, hy] at h
    · simpa [heq] using y.property hy
    · simpa using x.property hx
    · simpa using x.property hx
  · refine ⟨toLex ((ofLex x.val).1 ⊔ (ofLex y.val).1, false), ?_⟩
    simp

/-- Meet for the restricted lexicographic order. In the incomparable case the earlier branch is
used by default; the later branch is selected precisely when the meet lies in `S`. This case split
is necessary for the universal property in the restricted carrier. -/
noncomputable def inf (S : Set α) (x y : DayDoubling S) : DayDoubling S := by
  by_cases hxy : (ofLex x.val).1 < (ofLex y.val).1
  · exact x
  by_cases hyx : (ofLex y.val).1 < (ofLex x.val).1
  · exact y
  by_cases heq : (ofLex x.val).1 = (ofLex y.val).1
  · refine ⟨toLex ((ofLex x.val).1, min (ofLex x.val).2 (ofLex y.val).2), ?_⟩
    intro h
    cases hx : (ofLex x.val).2 <;> cases hy : (ofLex y.val).2 <;>
      simp [hx, hy, x.property] at h ⊢
  · by_cases hm : (ofLex x.val).1 ⊓ (ofLex y.val).1 ∈ S
    · exact ⟨toLex ((ofLex x.val).1 ⊓ (ofLex y.val).1, true), by simpa using hm⟩
    · exact ⟨toLex ((ofLex x.val).1 ⊓ (ofLex y.val).1, false), by simp⟩

noncomputable instance (S : Set α) : Lattice (DayDoubling S) where
  sup := DayDoubling.sup
  inf := DayDoubling.inf S
  le_sup_left x y := by
    unfold DayDoubling.sup
    split_ifs with hxy hyx heq
    · exact Prod.Lex.left _ _ hxy
    · exact le_rfl
    · exact Prod.Lex.right _ (le_max_left (ofLex x.val).2 (ofLex y.val).2)
    · apply Prod.Lex.left _ _
      apply lt_of_le_of_ne le_sup_left
      intro hs
      have hy : (ofLex y.val).1 ≤ (ofLex x.val).1 := hs.symm ▸ le_sup_right
      exact hyx (lt_of_le_of_ne hy (Ne.symm heq))
  le_sup_right x y := by
    unfold DayDoubling.sup
    split_ifs with hxy hyx heq
    · exact le_rfl
    · exact Prod.Lex.left _ _ hyx
    · apply Prod.Lex.le_iff'.2
      exact ⟨heq.ge, fun _ => le_max_right (ofLex x.val).2 (ofLex y.val).2⟩
    · apply Prod.Lex.left _ _
      apply lt_of_le_of_ne le_sup_right
      intro hs
      have hx : (ofLex x.val).1 ≤ (ofLex y.val).1 := hs.symm ▸ le_sup_left
      exact hxy (lt_of_le_of_ne hx heq)
  sup_le x y z hx hz := by
    unfold DayDoubling.sup
    split_ifs with hxy hyx heq
    · exact hz
    · exact hx
    · apply Prod.Lex.le_iff'.2
      refine ⟨(Prod.Lex.le_iff'.1 hx).1, fun hs => ?_⟩
      exact max_le ((Prod.Lex.le_iff'.1 hx).2 hs)
        ((Prod.Lex.le_iff'.1 hz).2 (heq ▸ hs))
    · apply Prod.Lex.le_iff'.2
      exact ⟨sup_le (Prod.Lex.le_iff'.1 hx).1 (Prod.Lex.le_iff'.1 hz).1,
        fun _ => by simp⟩
  le_inf x y z hx hz := by
    unfold DayDoubling.inf
    split_ifs with hxy hyx heq hm
    · exact hx
    · exact hz
    · apply Prod.Lex.le_iff'.2
      refine ⟨(Prod.Lex.le_iff'.1 hx).1, fun hs => ?_⟩
      exact le_min ((Prod.Lex.le_iff'.1 hx).2 hs)
        ((Prod.Lex.le_iff'.1 hz).2 (heq ▸ hs))
    all_goals
      apply Prod.Lex.le_iff'.2
      refine ⟨le_inf (Prod.Lex.le_iff'.1 hx).1 (Prod.Lex.le_iff'.1 hz).1, fun hs => ?_⟩
    · simp
    · change (ofLex x.val).1 = (ofLex y.val).1 ⊓ (ofLex z.val).1 at hs
      cases hxTag : (ofLex x.val).2 with
      | false => simp
      | true =>
        exfalso
        apply hm
        rw [← hs]
        exact x.property hxTag
  inf_le_left x y := by
    unfold DayDoubling.inf
    split_ifs with hxy hyx heq hm
    · exact le_rfl
    · exact Prod.Lex.left _ _ hyx
    · exact Prod.Lex.right _ (min_le_left (ofLex x.val).2 (ofLex y.val).2)
    all_goals
      apply Prod.Lex.left _ _
      apply lt_of_le_of_ne inf_le_left
      intro hs
      have hx : (ofLex x.val).1 ≤ (ofLex y.val).1 := hs.symm ▸ inf_le_right
      exact hxy (lt_of_le_of_ne hx heq)
  inf_le_right x y := by
    unfold DayDoubling.inf
    split_ifs with hxy hyx heq hm
    · exact Prod.Lex.left _ _ hxy
    · exact le_rfl
    · apply Prod.Lex.le_iff'.2
      exact ⟨heq.le, fun _ => min_le_right _ _⟩
    all_goals
      apply Prod.Lex.left _ _
      apply lt_of_le_of_ne inf_le_right
      intro hs
      have hy : (ofLex y.val).1 ≤ (ofLex x.val).1 := hs.symm ▸ inf_le_left
      exact hyx (lt_of_le_of_ne hy (Ne.symm heq))

/-- The restricted carrier is finite whenever the original lattice is finite. -/
noncomputable instance (S : Set α) [Fintype α] : Fintype (DayDoubling S) := by
  classical infer_instance

/-- Bounds for the doubling construction. The bottom is always its original copy. The top is the
second copy exactly when the top lattice element belongs to the subset being doubled. -/
noncomputable instance (S : Set α) : BoundedOrder (DayDoubling S) where
  bot := ⟨toLex (⊥, false), by simp⟩
  bot_le x := by
    apply Prod.Lex.le_iff'.2
    exact ⟨bot_le, fun _ => by simp⟩
  top := by
    by_cases h : (⊤ : α) ∈ S
    · exact ⟨toLex (⊤, true), by simpa using h⟩
    · exact ⟨toLex (⊤, false), by simp⟩
  le_top x := by
    split_ifs with h
    · apply Prod.Lex.le_iff'.2
      exact ⟨le_top, fun _ => by simp⟩
    · apply Prod.Lex.le_iff'.2
      refine ⟨le_top, fun hs => ?_⟩
      change (ofLex x.val).1 = ⊤ at hs
      cases hx : (ofLex x.val).2 with
      | false => simp
      | true =>
        exfalso
        apply h
        rw [← hs]
        exact x.property hx

/-- The doubling of a finite bounded lattice, bundled without assuming distributivity. -/
noncomputable def bundle (S : Set α) [Fintype α] : FinBddLat :=
  FinBddLat.of (DayDoubling S)

end DayDoubling

/-- Finite lattices obtainable from a singleton by interval doubling, closed under lattice order
isomorphism. This is the exact generative meaning of congruence uniformity; it is not a synonym for
semidistributivity or for constructibility by arbitrary convex subsets. -/
inductive ConstructibleByIntervalDoubling :
    ∀ (α : Type u) [Lattice α] [BoundedOrder α] [Fintype α], Prop
  | singleton {α : Type u} [Lattice α] [BoundedOrder α] [Fintype α] [Subsingleton α] :
      ConstructibleByIntervalDoubling α
  | interval_double {α : Type u} [Lattice α] [BoundedOrder α] [Fintype α] (lower upper : α) :
      ConstructibleByIntervalDoubling α →
      ConstructibleByIntervalDoubling (DayDoubling (Set.Icc lower upper))
  | order_iso {α β : Type u} [Lattice α] [Lattice β] [BoundedOrder α] [BoundedOrder β]
      [Fintype α] [Fintype β] (iso : α ≃o β) :
      ConstructibleByIntervalDoubling α → ConstructibleByIntervalDoubling β

/-- The congruence-uniform classifier on finite bounded lattices. -/
noncomputable def congruenceUniform : Classifier FiniteBoundedLattices where
  total := Cat.of (ObjectProperty.FullSubcategory
    (C := FinBddLat.{u}) (fun L => ConstructibleByIntervalDoubling L))
  forget := (ObjectProperty.ι
    (C := FinBddLat.{u}) (fun L => ConstructibleByIntervalDoubling L)).toCatHom

/-- A λ-bracket algebra over a commutative ring: an `R`-module with a translation and a finitely
supported family of bilinear `n`-products. The four coefficient equations are exactly
`[Ta_λ b] = -λ[a_λ b]` and `[a_λ Tb] = (T + λ)[a_λ b]`. No skew-symmetry or Jacobi condition is
included: those belong to the stronger Lie-conformal-algebra refinement. -/
structure LambdaBracketAlgebra (R : CommRingCat.{u}) where
  carrier : Type v
  [addCommGroup : AddCommGroup carrier]
  [module : Module R carrier]
  translation : carrier →ₗ[R] carrier
  nproduct : ℕ → carrier →ₗ[R] carrier →ₗ[R] carrier
  finiteSupport : ∀ a b, {n | nproduct n a b ≠ 0}.Finite
  sesqui_left_zero : ∀ a b, nproduct 0 (translation a) b = 0
  sesqui_left_succ : ∀ n a b, nproduct (n + 1) (translation a) b = -nproduct n a b
  sesqui_right_zero : ∀ a b, nproduct 0 a (translation b) = translation (nproduct 0 a b)
  sesqui_right_succ : ∀ n a b,
    nproduct (n + 1) a (translation b) = translation (nproduct (n + 1) a b) + nproduct n a b

attribute [instance] LambdaBracketAlgebra.addCommGroup LambdaBracketAlgebra.module

namespace LambdaBracketAlgebra

variable {R : CommRingCat.{u}}

/-- The finitely supported λ-bracket associated with the `n`-products. -/
noncomputable def bracket (A : LambdaBracketAlgebra R) (a b : A.carrier) : ℕ →₀ A.carrier :=
  Finsupp.ofSupportFinite (fun n => A.nproduct n a b) (A.finiteSupport a b)

@[simp]
theorem bracket_apply (A : LambdaBracketAlgebra R) (a b : A.carrier) (n : ℕ) :
    A.bracket a b n = A.nproduct n a b := by
  rfl

/-- Morphisms are linear maps preserving translation and every `n`-product. -/
@[ext]
structure Hom (A B : LambdaBracketAlgebra R) extends A.carrier →ₗ[R] B.carrier where
  map_translation : ∀ a, toLinearMap (A.translation a) = B.translation (toLinearMap a)
  map_nproduct : ∀ n a b,
    toLinearMap (A.nproduct n a b) = B.nproduct n (toLinearMap a) (toLinearMap b)

/-- The host category of λ-bracket algebras over `R`. -/
instance : Category (LambdaBracketAlgebra R) where
  Hom := Hom
  id A :=
    { toLinearMap := .id
      map_translation := by intro a; rfl
      map_nproduct := by intro n a b; rfl }
  comp f g :=
    { toLinearMap := g.toLinearMap.comp f.toLinearMap
      map_translation := by
        intro a
        change g.toLinearMap (f.toLinearMap _) = _
        rw [f.map_translation, g.map_translation]
        simp only [LinearMap.comp_apply]
      map_nproduct := by
        rename_i X Y Z
        intro n a b
        change g.toLinearMap (f.toLinearMap (X.nproduct n a b)) =
          Z.nproduct n (g.toLinearMap (f.toLinearMap a)) (g.toLinearMap (f.toLinearMap b))
        rw [f.map_nproduct, g.map_nproduct] }
  id_comp := by intros; apply Hom.ext; ext; rfl
  comp_id := by intros; apply Hom.ext; ext; rfl
  assoc := by
    intro W X Y Z f g h
    apply Hom.ext
    funext x
    rfl

/-- The underlying-module functor, retaining the actual object and morphism operations. -/
def toModuleCat : LambdaBracketAlgebra R ⥤ ModuleCat.{v} R where
  obj A := ModuleCat.of R A.carrier
  map f := ModuleCat.ofHom f.toLinearMap

end LambdaBracketAlgebra

/-- The generating host of λ-bracket algebras over `R`. -/
noncomputable def LambdaBracketAlgebras (R : CommRingCat.{u}) : ObjCat.{max u (v + 1), v} :=
  Cat.of (LambdaBracketAlgebra.{u, v} R)

namespace LambdaBracketAlgebra

variable (A : LambdaBracketAlgebra R)

/-- The carrier generated by a set under all λ-bracket-algebra operations. -/
inductive Generated (generators : Set A.carrier) : A.carrier → Prop
  | generator {x : A.carrier} : x ∈ generators → Generated generators x
  | zero : Generated generators 0
  | add {x y : A.carrier} : Generated generators x → Generated generators y →
      Generated generators (x + y)
  | neg {x : A.carrier} : Generated generators x → Generated generators (-x)
  | smul (r : R) {x : A.carrier} : Generated generators x → Generated generators (r • x)
  | translation {x : A.carrier} : Generated generators x →
      Generated generators (A.translation x)
  | nproduct (n : ℕ) {x y : A.carrier} : Generated generators x → Generated generators y →
      Generated generators (A.nproduct n x y)

/-- Finite generation by all operations, not merely finite presentation records and not the
stronger Lie-conformal category's `R[T]`-module-only specialization. -/
def IsFinitelyGenerated : Prop :=
  ∃ generators : Finset A.carrier,
    ∀ x : A.carrier, Generated A (generators : Set A.carrier) x

end LambdaBracketAlgebra

/-- Finitely generated λ-bracket algebras as a full subcategory of their generating host. -/
abbrev FinitelyGeneratedLambdaBracketAlgebraCat (R : CommRingCat.{u}) :
    Type (max u (v + 1)) :=
  ObjectProperty.FullSubcategory
    (C := LambdaBracketAlgebra.{u, v} R) LambdaBracketAlgebra.IsFinitelyGenerated

/-- The finite-generation classifier on `LambdaBracketAlgebras(R)`. -/
noncomputable def finitelyGeneratedLambdaBracket (R : CommRingCat.{u}) :
    Classifier (LambdaBracketAlgebras.{u, v} R) where
  total := Cat.of (FinitelyGeneratedLambdaBracketAlgebraCat.{u, v} R)
  forget := (ObjectProperty.ι
    (C := LambdaBracketAlgebra.{u, v} R) LambdaBracketAlgebra.IsFinitelyGenerated).toCatHom

end ClassifierIdentity

end CasCatalogue
