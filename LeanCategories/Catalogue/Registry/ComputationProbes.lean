/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.ComputationDerivations
public meta import LeanCategories.Catalogue.Semantics.Algebra.ComputationDerivations
public meta import LeanCategories.Catalogue.Registry.Computation
public import LeanCategories.Catalogue.Semantics.Foundation.PublicTransport
public meta import LeanCategories.Catalogue.Semantics.Foundation.PublicTransport

@[expose] public section

/-!
# Formal interface probes for complete computational derivations

These are source-level positive and separating checks of the upstream API. They
do not install implementations, inspect leaves, or compare computational answers.
-/

open CategoryTheory

namespace CasCatalogue.ComputationProbes

export LeanCategories.Foundation.Mathlib (Sets)
open CasCatalogue.Foundation.PublicTransport (setsArrowMk setsArrowSource setsArrowTarget)
open CasCatalogue.Foundation.Objects (fin)

open CasCatalogue.Algebra

/-- An identity plan is a mathematically valid self-dependent equation. -/
def identityMulPlan
    (mul : (M : MonCat.{0}) → (M × M : Type) ⟶ (M : Type)) := mul

theorem identityMulPlan_correct :
    identityMulPlan MonoidOperations.mul = MonoidOperations.mul := rfl

/-- The identity retains the independent ring and numeral parameters. -/
def identityPowerPlan
    (pow : (R : RingCat.{0}) → ℕ → ((R : Type) ⟶ (R : Type))) := pow

theorem identityPowerPlan_correct :
    identityPowerPlan NamedRings.pow = NamedRings.pow := rfl

/-- A discarded let occurrence cannot manufacture a required primitive. -/
def unusedPlan
    (mul : (M : MonCat.{0}) → (M × M : Type) ⟶ (M : Type)) :=
  let _discarded := mul
  NamedRings.mul

theorem unusedPlan_correct :
    unusedPlan MonoidOperations.mul = NamedRings.mul := rfl

/-- A proof-only occurrence cannot manufacture a required primitive. -/
def proofOnlyPlan
    (mul : (M : MonCat.{0}) → (M × M : Type) ⟶ (M : Type)) :=
  have _ : mul = mul := rfl
  NamedRings.mul

theorem proofOnlyPlan_correct :
    proofOnlyPlan MonoidOperations.mul = NamedRings.mul := rfl

/-- This equation is valid only after choosing a ring, so it is not a derivation
of the complete ring-indexed operation. -/
def selectedObjectPlan
    (mul : (R : RingCat.{0}) → (R × R : Type) ⟶ (R : Type)) :=
  mul NamedRings.ringIntegers

theorem selectedObjectPlan_correct :
    selectedObjectPlan NamedRings.mul = NamedRings.mul NamedRings.ringIntegers := rfl

/-- This equation omits the independent exponent parameter. -/
def selectedNumeralPlan
    (pow : (R : RingCat.{0}) → ℕ → ((R : Type) ⟶ (R : Type)))
    (R : RingCat.{0}) := pow R 0

theorem selectedNumeralPlan_correct :
    selectedNumeralPlan NamedRings.pow = (fun R => NamedRings.pow R 0) := rfl

/-- A universe-zero equation does not prove the polymorphic functor family. -/
def selectedUniversePlan := Ports.ringsMultiplicative.{0}

theorem selectedUniversePlan_correct :
    selectedUniversePlan = Ports.ringsMultiplicative.{0} := rfl

/-! Object families: the arrow constructor `obj.arrows_sets.make` and the arrow source
`obj.sets.arrow_source` of `Arrow Sets`, at every universe (feature 010 T001). -/

/-- The whole arrow constructor is its own derivation. -/
def identityArrowPlan.{u} (make : ∀ {X Y : Sets.{u}}, (X ⟶ Y) → Arrow Sets.{u})
    {X Y : Sets.{u}} (f : X ⟶ Y) : Arrow Sets.{u} := make f

theorem identityArrowPlan_correct.{u} :
    @identityArrowPlan.{u} setsArrowMk = @setsArrowMk.{u} := rfl

/-- The whole source family, whose values are sets, is its own derivation. -/
def identitySourcePlan.{u} (source : Arrow Sets.{u} → Sets.{u}) (a : Arrow Sets.{u}) :
    Sets.{u} := source a

theorem identitySourcePlan_correct.{u} :
    identitySourcePlan.{u} setsArrowSource = setsArrowSource.{u} := rfl

/-- The target family, returned for the source: the wrong endpoint of an arrow. -/
def identityTargetPlan.{u} (target : Arrow Sets.{u} → Sets.{u}) (a : Arrow Sets.{u}) :
    Sets.{u} := target a

theorem identityTargetPlan_correct.{u} :
    identityTargetPlan.{u} setsArrowTarget = setsArrowTarget.{u} := rfl

/-- One selected arrow, the identity of `fin 1`, not the constructor. -/
def selectedArrowPlan (make : ∀ {X Y : Sets.{0}}, (X ⟶ Y) → Arrow Sets.{0}) :
    Arrow Sets.{0} := make (𝟙 (fin 1))

theorem selectedArrowPlan_correct :
    selectedArrowPlan setsArrowMk = setsArrowMk (𝟙 (fin 1)) := rfl

/-- The constructor at universe zero only. -/
def zeroArrowPlan (make : ∀ {X Y : Sets.{0}}, (X ⟶ Y) → Arrow Sets.{0}) {X Y : Sets.{0}}
    (f : X ⟶ Y) : Arrow Sets.{0} := make f

theorem zeroArrowPlan_correct : @zeroArrowPlan setsArrowMk = @setsArrowMk.{0} := rfl

/-- A slot bound by an unused `let`. -/
def unusedArrowPlan.{u} (make : ∀ {X Y : Sets.{u}}, (X ⟶ Y) → Arrow Sets.{u})
    {X Y : Sets.{u}} (f : X ⟶ Y) : Arrow Sets.{u} :=
  let _discarded := @make
  setsArrowMk f

theorem unusedArrowPlan_correct.{u} :
    @unusedArrowPlan.{u} setsArrowMk = @setsArrowMk.{u} := rfl

/-- A slot occurring only in a `have` of a proposition. -/
def proofOnlyArrowPlan.{u} (make : ∀ {X Y : Sets.{u}}, (X ⟶ Y) → Arrow Sets.{u})
    {X Y : Sets.{u}} (f : X ⟶ Y) : Arrow Sets.{u} :=
  have _ : make f = make f := rfl
  setsArrowMk f

theorem proofOnlyArrowPlan_correct.{u} :
    @proofOnlyArrowPlan.{u} setsArrowMk = @setsArrowMk.{u} := rfl

open Lean Meta

meta def requireRejected (label : String) (entry : ComputationDerivationEntry) : MetaM Unit := do
  let rejected ← withoutModifyingState do
    try
      let _ ← validateComputationDerivation (← semanticState) entry
      pure false
    catch _ => pure true
  unless rejected do throwError "computation probe accepted {label}"

/-!
The probes below accept a self-dependent plan, which is valid mathematics and
establishes no computational availability (only a consumer grounds a derivation
tree); check that every existing family kind resolves to its exact published
declaration; and resolve exact object references as whole dependent families at
rigid universes.
-/

run_meta do
  let state ← semanticState
  let alternatives ← checkedComputationDerivations (.operation ⟨"op.rings.mul"⟩)
  unless alternatives.size == 2 do
    throwError "both independently proved ring multiplication plans must be retained"
  for checked in alternatives do
    unless checked.entry.target == .operation ⟨"op.rings.mul"⟩ do
      throwError "a plan changed its exact target operation"
    unless ← isDefEq (← inferType checked.plan) checked.familyType do
      throwError "the applied plan lost the complete target type"
    unless ← isDefEq (← inferType checked.correctness) (← mkEq checked.plan checked.target) do
      throwError "a checked derivation lost its whole-family proof"
    unless checked.prerequisites.size == 2 do
      throwError "the plan lost its selected functor or multiplication prerequisite"
  let some viaSemiring := alternatives.find?
    (·.entry.id.raw == "derive.rings.mul.semiring")
    | throwError "the chain through semiring multiplication is absent"
  unless viaSemiring.prerequisites.any
      (·.reference == .operation ⟨"op.semirings.mul"⟩) do
    throwError "the selected semiring operation address was erased"
  let middle ← checkedComputationDerivations (.operation ⟨"op.semirings.mul"⟩)
  let #[middlePlan] := middle
    | throwError "the semiring multiplication plan is absent or duplicated"
  unless middlePlan.prerequisites.any (·.reference == .operation ⟨"op.monoids.mul"⟩) do
    throwError "the second link of the multiplication chain is absent"
  let functorPlans ← checkedComputationDerivations (.functor FunctorId.ringsMultiplicative)
  let #[functorPlan] := functorPlans
    | throwError "the functor plan is absent or duplicated"
  unless !functorPlan.universeParams.isEmpty do
    throwError "the whole polymorphic functor derivation is absent"
  let primitive ← checkedComputationDerivations (.operation ⟨"op.monoids.mul"⟩)
  unless primitive.isEmpty do
    throwError "this catalogue must not invent a computation for the primitive"
  let ring := viaSemiring.entry
  requireRejected "an unknown target"
    { ring with target := .operation ⟨"op.unregistered"⟩ }
  requireRejected "an unknown prerequisite"
    { ring with prerequisites := #[.functor FunctorId.ringsSemiring,
        .operation ⟨"op.unregistered"⟩] }
  requireRejected "an omitted primitive slot"
    { ring with prerequisites := #[.functor FunctorId.ringsSemiring] }
  requireRejected "the wrong full prerequisite family"
    { ring with prerequisites := #[.functor FunctorId.ringsSemiring,
        .operation ⟨"op.rings.mul"⟩] }
  requireRejected "a proof about the additive operation"
    { ring with correctness := ``MonoidOperationAgreement.additive_port }
  requireRejected "a proposition unrelated to whole-family equality"
    { ring with correctness := ``True.intro }
  requireRejected "a discarded prerequisite"
    { id := ⟨"probe.unused"⟩, target := .operation ⟨"op.rings.mul"⟩
      prerequisites := #[.operation ⟨"op.monoids.mul"⟩]
      plan := ``unusedPlan, correctness := ``unusedPlan_correct }
  requireRejected "a proof-only prerequisite"
    { id := ⟨"probe.proof_only"⟩, target := .operation ⟨"op.rings.mul"⟩
      prerequisites := #[.operation ⟨"op.monoids.mul"⟩]
      plan := ``proofOnlyPlan, correctness := ``proofOnlyPlan_correct }
  requireRejected "a selected ring in place of its full family"
    { id := ⟨"probe.selected_object"⟩, target := .operation ⟨"op.rings.mul"⟩
      prerequisites := #[.operation ⟨"op.rings.mul"⟩]
      plan := ``selectedObjectPlan, correctness := ``selectedObjectPlan_correct }
  requireRejected "a selected exponent in place of its full family"
    { id := ⟨"probe.selected_numeral"⟩, target := .operation ⟨"op.rings.pow"⟩
      prerequisites := #[.operation ⟨"op.rings.pow"⟩]
      plan := ``selectedNumeralPlan, correctness := ``selectedNumeralPlan_correct }
  requireRejected "a selected universe in place of its full family"
    { id := ⟨"probe.selected_universe"⟩, target := .functor FunctorId.ringsMultiplicative
      prerequisites := #[]
      plan := ``selectedUniversePlan, correctness := ``selectedUniversePlan_correct }
  let cycle ← validateComputationDerivation state
    { id := ⟨"probe.cycle"⟩, target := .operation ⟨"op.monoids.mul"⟩
      prerequisites := #[.operation ⟨"op.monoids.mul"⟩]
      plan := ``identityMulPlan, correctness := ``identityMulPlan_correct }
  let #[cyclePrerequisite] := cycle.prerequisites
    | throwError "the self-dependent plan lost its prerequisite"
  unless cyclePrerequisite.reference == cycle.entry.target do
    throwError "the valid self-dependency was not retained"
  let power ← validateComputationDerivation state
    { id := ⟨"probe.dependent_parameters"⟩, target := .operation ⟨"op.rings.pow"⟩
      prerequisites := #[.operation ⟨"op.rings.pow"⟩]
      plan := ``identityPowerPlan, correctness := ``identityPowerPlan_correct }
  forallTelescope power.familyType fun parameters _ => do
    unless parameters.size == 2 do
      throwError "the complete ring and exponent parameters were not preserved"
  for entry in state.methods do
    let actual ← (ComputationRef.method entry.id).declaration state
    let expected ← (ComputationRef.functor entry.functor).declaration state
    unless actual == expected do throwError "method reference lost its registered functor"
  for entry in state.constructions do
    unless (← (ComputationRef.construction entry.id).declaration state) == entry.declaration do
      throwError "construction reference lost its registered family"
  for entry in state.morphisms do
    unless (← (ComputationRef.morphism entry.id).declaration state) == entry.declaration do
      throwError "morphism reference lost its registered family"
  for entry in state.objects do
    unless (← (ComputationRef.object entry.id).declaration state) == entry.declaration do
      throwError "object reference lost its registered family"
  let make : ComputationRef := .object ⟨"obj.arrows_sets.make"⟩
  let source : ComputationRef := .object ⟨"obj.sets.arrow_source"⟩
  let arrow : ComputationDerivationEntry :=
    { id := ⟨"probe.object.arrow"⟩, target := make, prerequisites := #[make]
      plan := ``identityArrowPlan, correctness := ``identityArrowPlan_correct }
  let accepted ← withoutModifyingState do validateComputationDerivation state arrow
  unless accepted.targetDeclaration ==
      ``CasCatalogue.Foundation.PublicTransport.setsArrowMk do
    throwError "the object reference lost its registered declaration"
  unless accepted.universeParams.length == 1 do
    throwError "the object reference lost the universe parameter of its family"
  let _ ← withoutModifyingState do
    validateComputationDerivation state
      { id := ⟨"probe.object.source"⟩, target := source, prerequisites := #[source]
        plan := ``identitySourcePlan, correctness := ``identitySourcePlan_correct }
  requireRejected "an unknown object"
    { arrow with target := .object ⟨"obj.unregistered"⟩ }
  requireRejected "an object address with the wrong kind"
    { arrow with target := .morphism ⟨"obj.arrows_sets.make"⟩ }
  requireRejected "the wrong endpoint of an arrow"
    { id := ⟨"probe.object.endpoint"⟩, target := source
      prerequisites := #[.object ⟨"obj.sets.arrow_target"⟩]
      plan := ``identityTargetPlan, correctness := ``identityTargetPlan_correct }
  requireRejected "a body at one selected object"
    { arrow with plan := ``selectedArrowPlan, correctness := ``selectedArrowPlan_correct }
  requireRejected "a body in universe 0 only"
    { arrow with plan := ``zeroArrowPlan, correctness := ``zeroArrowPlan_correct }
  requireRejected "an omitted slot"
    { arrow with prerequisites := #[] }
  requireRejected "a slot of another family"
    { arrow with prerequisites := #[source] }
  requireRejected "a discarded slot"
    { arrow with plan := ``unusedArrowPlan, correctness := ``unusedArrowPlan_correct }
  requireRejected "a slot used only in a proof"
    { arrow with plan := ``proofOnlyArrowPlan, correctness := ``proofOnlyArrowPlan_correct }

/-!
The two references of cardinality (T008). `fun.sets.cardinality` and `meth.cardinality` have
the one declaration `setsCardinality`. The published body of
`fun.core_finite_sets.cardinality` takes it as the method slot; the same body with the functor
slot is a different publication, and neither address replaces the other.
-/

run_meta do
  let state ← semanticState
  let method : ComputationRef := .method ⟨"meth.cardinality"⟩
  let functor : ComputationRef := .functor FunctorId.setsCardinality
  let published ← checkedComputationDerivations (.functor ⟨"fun.core_finite_sets.cardinality"⟩)
  let some card := published.find? (·.entry.id.raw == "derive.core_finite_sets.cardinality")
    | throwError "the published body of finite cardinality is absent"
  unless card.entry.prerequisites == #[method] do
    throwError "the published body lost its method slot"
  unless card.prerequisites.map (·.reference) == #[method] do
    throwError "the checked body lost its method slot"
  let viaFunctor ← withoutModifyingState do
    validateComputationDerivation state
      { card.entry with id := ⟨"probe.cardinality.functor_slot"⟩, prerequisites := #[functor] }
  unless viaFunctor.prerequisites.map (·.reference) == #[functor] do
    throwError "the functor slot was replaced by another address"
  let declaration := ``CasCatalogue.Foundation.Cardinality.setsCardinality
  let mut owners : Array ComputationRef := #[]
  for entry in state.operations do
    if entry.declaration == declaration then owners := owners.push (.operation entry.id)
  for entry in state.functors do
    if entry.declaration == declaration then owners := owners.push (.functor entry.id)
  for entry in state.methods do
    if (← (ComputationRef.method entry.id).declaration state) == declaration then
      owners := owners.push (.method entry.id)
  for entry in state.constructions do
    if entry.declaration == declaration then owners := owners.push (.construction entry.id)
  for entry in state.morphisms do
    if entry.declaration == declaration then owners := owners.push (.morphism entry.id)
  for entry in state.objects do
    if entry.declaration == declaration then owners := owners.push (.object entry.id)
  unless owners == #[functor, method] do
    throwError "setsCardinality must be named by exactly fun.sets.cardinality and meth.cardinality"

end CasCatalogue.ComputationProbes
