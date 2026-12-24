/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LeanCategories.Catalogue
import LeanCategories.Catalogue.Registry.Snapshot
import LeanCategories.Catalogue.Registry.Computation

/-!
# A minimal downstream consumer of the lean-categories registry (#49)

This package is the demonstrated consumer of a pinned `lean-categories` revision. It requires
the library as a Lake dependency on the same toolchain and Mathlib pin, and reads the registry
snapshot at elaboration time.

It resolves rows by stable ID only. It imports no generated Sage mapping, no Python seed, no
hand-authored DOT file and no research branch artifact, and it owns no mathematics: every row
it uses is a checked row of the pinned revision, and the declaration that row names is the
meaning of the ID.

The downstream contract it exercises is the one `#49` fixes:

* stage 1 rows (`cat.`, `fun.`, `cell.`, `obj.`, `op.`, `mor.` …) resolve by stable ID;
* rows it re-registers or derives fold through `RegistrySnapshot.validateDerived`, which
  refuses a stable ID that already exists and refuses an unresolved reference.

It also reads the interface published by feature 010
(`specs/010-public-api-functorial-transport/interface.md`):

* every row of section 9 of that document resolves by stable ID to declarations of the
  pinned revision;
* every body of section 10 is returned by `checkedComputationDerivations` for its target, with
  its slots in order, a plan of the target's type, a proof that the plan equals the target,
  and a template that gives the plan when applied to the published families. The types are
  read through that interface; the package writes no copy of a signature;
* the published declarations apply to concrete finite sets and compute the values stated in
  the examples at the end of this file.
-/

open Lean

/-- The stable IDs this consumer resolves out of the pinned revision: the first three, then
every row of section 9 of `specs/010-public-api-functorial-transport/interface.md` except the
method row `meth.cardinality`, which names no declaration of its own (see `methodIds`). -/
def resolvedIds : List String :=
  ["cat.sets", "fun.sets.list", "cell.sets.list.unit",
   -- categories
   "cat.finite_sets", "cat.core_sets", "cat.core_finite_sets", "cat.arrows_sets",
   "cat.cardinals", "cat.pointed_sets", "cat.coslice_two",
   -- objects
   "obj.sets.fin", "obj.finite_sets.fin", "obj.arrows_sets.make", "obj.sets.arrow_source",
   "obj.sets.arrow_target", "obj.sets.coproduct", "obj.pointed_sets.make", "obj.sets.product",
   "obj.pointed_sets.product", "obj.coslice_two.make",
   -- morphisms
   "graph.sets", "mor.sets.id", "mor.sets.compose", "mor.sets.apply", "mor.sets.map_eq",
   "mor.arrows_sets.make", "mor.sets.arrow_map", "mor.sets.arrow_left", "mor.sets.arrow_right",
   "mor.sets.core_forward", "mor.sets.core_backward", "mor.core_sets.specified_iso",
   "mor.core_sets.make", "mor.sets.coproduct_left", "mor.sets.coproduct_right",
   "mor.sets.copair", "mor.sets.coproduct_map", "mor.sets.selected_point",
   "mor.pointed_sets.make", "mor.sets.product_left", "mor.sets.product_right", "mor.sets.pair",
   "mor.sets.product_map", "mor.pointed_sets.product_map", "mor.coslice_two.make",
   "mor.sets.coslice_two_structure", "mor.sets.coslice_two_component_0",
   "mor.sets.coslice_two_component_1", "mor.sets.coslice_two_component_01",
   -- functors
   "fun.sets.cardinality", "fun.core_finite_sets.cardinality", "fun.pointed_sets.projection",
   "fun.sets.free_pointing", "fun.sets.free_pointing_carrier", "fun.coslice_two.forget",
   "fun.coslice_two.select_point_0", "fun.coslice_two.select_point_1",
   -- limits and cells
   "colim.sets.coproduct", "lim.sets.product", "lim.pointed_sets.product",
   "cell.coslice_two.forget_point_0", "cell.coslice_two.forget_point_1",
   "cell.coslice_two.point_0_point_1"]

/-- Method rows of section 9 with the functor row whose declaration they denote, and that
declaration. A method row names no declaration of its own. -/
def methodIds : List (String × String × Name) :=
  [("meth.cardinality", "fun.sets.cardinality",
    `CasCatalogue.Foundation.Cardinality.setsCardinality)]

/-- The stable-ID layers a release must expose, with the names the contract gives them. -/
def requiredLayers : List (String × String) :=
  [("cat.", "category"), ("fun.", "functor"), ("cell.", "cell"), ("obj.", "object"),
   ("op.", "operation"), ("mor.", "morphism")]

open Lean Meta in
run_meta do
  let snap ← CasCatalogue.RegistrySnapshot.snapshot
  for id in resolvedIds do
    unless snap.hasEntry id do
      throwError "the pinned registry does not expose the stable ID {id}"
    let some names := snap.declarationNames? id
      | throwError "the pinned registry resolves no declaration for {id}"
    unless names.size > 0 do
      throwError "{id} names no declaration"
    for name in names do
      unless (← getEnv).contains name do
        throwError "{id} names the absent declaration {name}"
    -- The row's own declaration, its first, is a declaration of this library, not a name the
    -- consumer invented: resolution goes ID → checked row → library declaration. A limit row
    -- names after it the Mathlib constructions of its diagram and cone.
    let rendered := toString names[0]!
    unless rendered.startsWith "CasCatalogue." || rendered.startsWith "LeanCategories." do
      throwError "{id} resolved to {rendered}, which is not a declaration of the library"
  for (id, functorId, declaration) in methodIds do
    unless snap.hasEntry id do
      throwError "the pinned registry does not expose the method row {id}"
    let some names := snap.declarationNames? functorId
      | throwError "the pinned registry resolves no declaration for {functorId}"
    unless names.contains declaration do
      throwError "{functorId}, the functor of {id}, does not name {declaration}"
  -- A category row carries both its declaration and its realization: resolution returns the
  -- row's actual declarations rather than a single conventional name.
  let some setNames := snap.declarationNames? "cat.sets"
    | throwError "the pinned registry resolves no declaration for cat.sets"
  unless setNames.size >= 2 do
    throwError "cat.sets resolved to {setNames.size} declaration(s); a category row names its \
      declaration and its realization"
  -- Each layer of the named surface is populated by the pinned revision.
  for layer in requiredLayers do
    unless (snap.idsWithPrefix layer.1).size > 0 do
      throwError "the pinned revision exposes no {layer.2} rows"
  -- Lookup is a real lookup, not a constant-true stub: an ID the revision does not carry is
  -- absent, and the fold refuses derived rows that reference it.
  if snap.hasEntry "cat.does_not_exist" then
    throwError "lookup reported a category the pinned revision does not carry"
  -- A consumer fold may add rows but may not overwrite a checked one.
  let row? : Option CasCatalogue.SemanticEntry :=
    CasCatalogue.RegistrySnapshot.findEntry? snap "cat.sets"
  let row ← match row? with
    | some row => pure row
    | none => throwError "the pinned registry does not expose cat.sets"
  match CasCatalogue.RegistrySnapshot.validateDerived snap #[row] with
  | Except.ok () => throwError "the consumer fold accepted a re-registration of cat.sets"
  | Except.error _ => pure ()
  -- A derived row that references an unregistered category is refused, so a consumer cannot
  -- hang an ownership edge on a row the pinned revision does not carry.
  let derived : CasCatalogue.SemanticEntry := .morphism
    { id := ⟨"mor.sets.consumer_probe"⟩, category := ⟨"cat.does_not_exist"⟩,
      name := "consumer_probe", declaration := `id }
  match CasCatalogue.RegistrySnapshot.validateDerived snap #[derived] with
  | Except.ok () => throwError "the consumer fold accepted a row over an unregistered category"
  | Except.error _ => pure ()

/-! ## Published bodies -/

open CasCatalogue in
/-- The twelve derivations of section 10 of `interface.md`: identifier, target and slots in
order. -/
def publishedDerivations : List (String × ComputationRef × Array ComputationRef) :=
  [("derive.sets.coproduct_map", .morphism ⟨"mor.sets.coproduct_map"⟩,
      #[.morphism ⟨"mor.sets.coproduct_left"⟩, .morphism ⟨"mor.sets.coproduct_right"⟩,
        .morphism ⟨"mor.sets.copair"⟩, .morphism ⟨"mor.sets.compose"⟩]),
   ("derive.sets.free_pointing", .functor ⟨"fun.sets.free_pointing"⟩, #[]),
   ("derive.sets.free_pointing_carrier", .functor ⟨"fun.sets.free_pointing_carrier"⟩,
      #[.functor ⟨"fun.sets.free_pointing"⟩, .functor ⟨"fun.pointed_sets.projection"⟩]),
   ("derive.sets.product_map", .morphism ⟨"mor.sets.product_map"⟩,
      #[.morphism ⟨"mor.sets.product_left"⟩, .morphism ⟨"mor.sets.product_right"⟩,
        .morphism ⟨"mor.sets.pair"⟩, .morphism ⟨"mor.sets.compose"⟩]),
   ("derive.pointed_sets.product", .object ⟨"obj.pointed_sets.product"⟩,
      #[.morphism ⟨"mor.sets.pair"⟩, .morphism ⟨"mor.sets.selected_point"⟩]),
   ("derive.pointed_sets.product_map", .morphism ⟨"mor.pointed_sets.product_map"⟩, #[]),
   ("derive.coslice_two.select_point_0", .functor ⟨"fun.coslice_two.select_point_0"⟩, #[]),
   ("derive.coslice_two.select_point_1", .functor ⟨"fun.coslice_two.select_point_1"⟩, #[]),
   ("derive.coslice_two.component_0", .morphism ⟨"mor.sets.coslice_two_component_0"⟩,
      #[.morphism ⟨"mor.sets.id"⟩]),
   ("derive.coslice_two.component_1", .morphism ⟨"mor.sets.coslice_two_component_1"⟩,
      #[.morphism ⟨"mor.sets.id"⟩]),
   ("derive.coslice_two.component_01", .morphism ⟨"mor.sets.coslice_two_component_01"⟩,
      #[.morphism ⟨"mor.sets.id"⟩]),
   ("derive.core_finite_sets.cardinality", .functor ⟨"fun.core_finite_sets.cardinality"⟩,
      #[.method ⟨"meth.cardinality"⟩])]

open Lean Meta in
run_meta do
  for (id, target, slots) in publishedDerivations do
    let found ← CasCatalogue.checkedComputationDerivations target
    let some d := found.find? (·.entry.id.raw == id)
      | throwError "the pinned revision publishes no derivation {id} of its target"
    unless d.entry.prerequisites == slots do
      throwError "{id} lists other slots than section 10 of interface.md"
    unless d.prerequisites.map (·.reference) == slots do
      throwError "{id} checked its slots in another order"
    unless ← isDefEq (← inferType d.plan) d.familyType do
      throwError "the plan of {id} does not have the type of its target"
    unless ← isDefEq (← inferType d.correctness) (← mkEq d.plan d.target) do
      throwError "the correctness of {id} is not the equation of its plan and its target"
    -- `plan` is the plan declaration applied to the published families, and `template` is
    -- the value of that declaration; unfolding the head of `plan` gives the same term.
    let some unfolded ← delta? d.plan
      | throwError "the plan of {id} is not an application of a definition"
    unless (mkAppN d.template (d.prerequisites.map (·.family))).headBeta == unfolded.headBeta do
      throwError "the template of {id}, applied to the published families, is not its plan"

/-! ## The declarations applied to finite sets -/

section Examples

open CategoryTheory CasCatalogue.Foundation.PublicTransport
open CasCatalogue.Foundation.PublicTransportChecks (exchange exchange_exchange exchangeFinite)
open CasCatalogue.Foundation.Objects (fin)

/-- The map `{0,1} → {0,1,2}` with `0 ↦ 2` and `1 ↦ 0`. -/
abbrev sample : fin 2 ⟶ fin 3 := TypeCat.ofHom ![2, 0]

/-- Copairing two maps `fin 1 ⟶ fin 2` on `S(1,1)`. -/
example : copair (constantPoint (1 : Fin 2)) (constantPoint 0) (sumInl (fin 1) (fin 1) 0) = 1 ∧
    copair (constantPoint (1 : Fin 2)) (constantPoint 0) (sumInr (fin 1) (fin 1) 0) = 0 :=
  ⟨rfl, rfl⟩

/-- Pairing two maps out of `fin 2`. -/
example : prodFst _ _ (pair sample exchange 0) = 2 ∧ prodSnd _ _ (pair sample exchange 0) = 1 :=
  ⟨rfl, rfl⟩

/-- `FreePointing` on `sample` keeps the values of `sample` and sends the point to the point. -/
example : (freePointing.map sample).hom (sumInl _ _ 1) = sumInl _ _ 0 ∧
    (freePointing.map sample).hom (sumInr _ _ 0) = sumInr _ _ 0 :=
  ⟨rfl, rfl⟩

/-- The product of `(Fin 2, 0)` and `(Fin 3, 1)` has the point `(0, 1)`. -/
example :
    let P := pointedProduct (pointed (fin 2) (constantPoint 0)) (pointed (fin 3) (constantPoint 1))
    prodFst _ _ (selectedPoint P 0) = (0 : Fin 2) ∧ prodSnd _ _ (selectedPoint P 0) = (1 : Fin 3) :=
  ⟨rfl, rfl⟩

/-- The two points selected by the identity `q = 1_K` are the two points of `K`. -/
example : (selectPoint0.obj (cosliceMk (𝟙 two))).val = twoPoint 0 0 ∧
    (selectPoint1.obj (cosliceMk (𝟙 two))).val = twoPoint 1 0 :=
  ⟨rfl, rfl⟩

/-- The source, target and defining map of the arrow of `sample`. -/
example : arrowSource (arrowMk sample) = fin 2 ∧ arrowTarget (arrowMk sample) = fin 3 ∧
    arrowDefiningMap (arrowMk sample) = sample :=
  ⟨rfl, rfl, rfl⟩

/-- `coreMk` of the exchange on `Fin 2` exchanges `0` and `1`, and `finiteCardinality` sends the
exchange of `Fin 2` to the identity of its cardinal. -/
example : coreForward (coreMk (fin 2) (fin 2) exchange exchange exchange_exchange
      exchange_exchange) 0 = 1 ∧
    finiteCardinality.map exchangeFinite = 𝟙 _ :=
  ⟨rfl, rfl⟩

end Examples
