/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.ArithmeticRefinements
public import LeanCategories.Catalogue.Semantics.Algebra.Units
public import LeanCategories.Catalogue.Semantics.Algebra.MonoidOperations
public import LeanCategories.Catalogue.Semantics.Algebra.AdditiveOperations
public import LeanCategories.Catalogue.Semantics.Algebra.ComputationDerivations
public import LeanCategories.Catalogue.Semantics.Algebra.NamedRings
public import LeanCategories.Catalogue.Semantics.Modules.Operations
public meta import LeanCategories.Catalogue.Registry.Semantic
public meta import LeanCategories.Catalogue.Semantics.Algebra.CommutativeMonoids
public meta import LeanCategories.Catalogue.Semantics.Algebra.Semirings
public meta import LeanCategories.Catalogue.Semantics.Algebra.ComputationDerivations
public meta import LeanCategories.Catalogue.Semantics.Algebra.AdditiveOperations

@[expose] public section

namespace CasCatalogue

open Lean Meta in
run_meta do
  let state ← semanticState
  let rings := Algebra.Catalogue.Rings.Rings
  let monoids := Algebra.Catalogue.Magmas.Monoids
  let direct : Route := { source := rings, target := rings, steps := #[] }
  unless state.isFirstOperationBindingRoute "·" direct do
    throwError "the explicit ring multiplication binding was not retained"
  let later := state.routes rings monoids
  unless later.size ≥ 2 do
    throwError "the independent additive and multiplicative monoid routes are missing"
  for route in later do
    if state.isFirstOperationBindingRoute "·" route then
      throwError "a farther monoid multiplication replaced the explicit ring binding"
  -- Without the two restrictions at rings and semirings, both incomparable monoid routes
  -- survive. This interface deliberately makes no order-based choice between them.
  let inherited := { state with operations := state.operations.filter fun entry =>
    entry.id.raw != "op.rings.mul" && entry.id.raw != "op.semirings.mul" }
  for route in later do
    unless inherited.isFirstOperationBindingRoute "·" route do
      throwError "an incomparable inherited multiplication binding was discarded"
  let selectedMonoid : Route := { source := monoids, target := monoids, steps := #[] }
  unless state.isFirstOperationBindingRoute "·" selectedMonoid do
    throwError "an explicit monoid view lost its own multiplication binding"

open Lean Meta in
run_meta do
  let state ← semanticState
  let onlyBinding (expression : CategoryExpr) (surfaceName : String)
      (id : OperationId) : MetaM OperationEntry := do
    let bindings := state.operationBindings expression surfaceName
    let some entry := bindings.find? (·.id == id)
      | throwError "the binding {id.raw} is missing at {repr expression}"
    unless bindings.size == 1 do
      throwError "more than one {surfaceName} binding exists at {repr expression}"
    return entry
  let refines (child : OperationEntry) (baseId : OperationId) (source target : CategoryExpr)
      (steps : Array EdgeRef) : MetaM Unit := do
    let some refinement := child.refines
      | throwError "{child.id.raw} is not a restriction of {baseId.raw}"
    unless refinement.base == baseId do
      throwError "{child.id.raw} has the wrong operation owner"
    unless refinement.route == steps do
      throwError "{child.id.raw} has the wrong restriction route"
    unless (state.routeEdges? source target steps).isSome do
      throwError "{child.id.raw}'s route is not structural on its actual category graph"
    let candidate := { state with operations := state.operations.filter (·.id != child.id) }
    validateOperation candidate child

  let magmaMul ← onlyBinding Algebra.Catalogue.Magmas.Magmas "·" ⟨"op.magmas.mul"⟩
  let additiveMagmaAdd ← onlyBinding Algebra.Catalogue.Magmas.AdditiveMagmas "+" ⟨"op.additive_magmas.add"⟩
  discard <| onlyBinding Algebra.Catalogue.Magmas.Monoids "1" ⟨"op.monoids.one"⟩
  discard <| onlyBinding Algebra.Catalogue.Magmas.Monoids "^" ⟨"op.monoids.pow"⟩
  let additiveMonoidZero ← onlyBinding Algebra.Catalogue.Magmas.AdditiveMonoids "0"
    ⟨"op.additive_monoids.zero"⟩
  discard <| onlyBinding Algebra.Catalogue.Magmas.Groups "⁻¹" ⟨"op.groups.inverse"⟩
  discard <| onlyBinding Algebra.Catalogue.Magmas.AdditiveGroups "-" ⟨"op.additive_groups.neg"⟩

  let ringMul ← onlyBinding Algebra.Catalogue.Rings.Rings "·" ⟨"op.rings.mul"⟩
  let monoidMul ← onlyBinding Algebra.Catalogue.Magmas.Monoids "·" ⟨"op.monoids.mul"⟩
  let magmaSteps : Array EdgeRef := #[.functor FunctorId.monoidsSemigroup,
    .classifierForget ClassifierId.magmasAssociative]
  refines ringMul magmaMul.id Algebra.Catalogue.Rings.Rings Algebra.Catalogue.Magmas.Magmas
    (#[.functor FunctorId.ringsMultiplicative] ++ magmaSteps)
  refines monoidMul magmaMul.id Algebra.Catalogue.Magmas.Monoids Algebra.Catalogue.Magmas.Magmas
    magmaSteps
  let monoidPow ← onlyBinding Algebra.Catalogue.Magmas.Monoids "^" ⟨"op.monoids.pow"⟩
  let semiringMul ← onlyBinding Algebra.Semirings.SemiringsExpr "·" ⟨"op.semirings.mul"⟩
  let semiringPow ← onlyBinding Algebra.Semirings.SemiringsExpr "^" ⟨"op.semirings.pow"⟩
  refines semiringMul magmaMul.id Algebra.Semirings.SemiringsExpr
    Algebra.Catalogue.Magmas.Magmas (#[.functor FunctorId.semiringsMonoid] ++ magmaSteps)
  refines semiringPow monoidPow.id Algebra.Semirings.SemiringsExpr
    Algebra.Catalogue.Magmas.Monoids #[.functor FunctorId.semiringsMonoid]
  let ringPow ← onlyBinding Algebra.Catalogue.Rings.Rings "^" ⟨"op.rings.pow"⟩
  refines ringPow monoidPow.id Algebra.Catalogue.Rings.Rings Algebra.Catalogue.Magmas.Monoids
    #[.functor FunctorId.ringsMultiplicative]
  let additiveGroupNeg ← onlyBinding Algebra.Catalogue.Magmas.AdditiveGroups "-"
    ⟨"op.additive_groups.neg"⟩
  let ringNeg ← onlyBinding Algebra.Catalogue.Rings.Rings "-" ⟨"op.rings.neg"⟩
  refines ringNeg additiveGroupNeg.id Algebra.Catalogue.Rings.Rings
    Algebra.Catalogue.Magmas.AdditiveGroups #[.functor FunctorId.ringsAdditive]
  let additiveGroupAdd ← onlyBinding Algebra.Catalogue.Magmas.AdditiveGroups "+"
    ⟨"op.additive_groups.add"⟩
  refines additiveGroupAdd additiveMagmaAdd.id Algebra.Catalogue.Magmas.AdditiveGroups
    Algebra.Catalogue.Magmas.AdditiveMagmas
    #[.functor FunctorId.additiveGroupsMonoid, .functor ⟨"fun.additive_monoids.semigroup"⟩,
      .functor ⟨"fun.additive_semigroups.magma"⟩]
  let additiveGroupZero ← onlyBinding Algebra.Catalogue.Magmas.AdditiveGroups "0"
    ⟨"op.additive_groups.zero"⟩
  refines additiveGroupZero additiveMonoidZero.id Algebra.Catalogue.Magmas.AdditiveGroups
    Algebra.Catalogue.Magmas.AdditiveMonoids #[.functor FunctorId.additiveGroupsMonoid]

  let ringAdd ← onlyBinding Algebra.Catalogue.Rings.Rings "+" ⟨"op.rings.add"⟩
  refines ringAdd additiveMagmaAdd.id Algebra.Catalogue.Rings.Rings
    Algebra.Catalogue.Magmas.AdditiveMagmas
    #[.functor FunctorId.ringsAdditive, .functor FunctorId.additiveGroupsMonoid,
      .functor ⟨"fun.additive_monoids.semigroup"⟩, .functor ⟨"fun.additive_semigroups.magma"⟩]
  let moduleZero ← onlyBinding Modules.Modules "0" ⟨"op.modules.zero"⟩
  refines moduleZero additiveMonoidZero.id Modules.Modules
    Algebra.Catalogue.Magmas.AdditiveMonoids
    #[.functor FunctorId.modulesFibreInclusion, .functor FunctorId.modulesAdditiveGroup,
      .functor FunctorId.additiveGroupsMonoid]

  let semiringAdd ← onlyBinding Algebra.Semirings.SemiringsExpr "+" ⟨"op.semirings.add"⟩
  let additiveMonoidAdd ← onlyBinding Algebra.Catalogue.Magmas.AdditiveMonoids "+"
    ⟨"op.additive_monoids.add"⟩
  refines semiringAdd additiveMagmaAdd.id Algebra.Semirings.SemiringsExpr
    Algebra.Catalogue.Magmas.AdditiveMagmas
    #[.functor ⟨"fun.semirings.additive_commutative_monoid"⟩,
      .functor FunctorId.additiveCommutativeMonoidsAdditiveMonoid,
      .functor ⟨"fun.additive_monoids.semigroup"⟩, .functor ⟨"fun.additive_semigroups.magma"⟩]
  refines additiveMonoidAdd additiveMagmaAdd.id Algebra.Catalogue.Magmas.AdditiveMonoids
    Algebra.Catalogue.Magmas.AdditiveMagmas
    #[.functor ⟨"fun.additive_monoids.semigroup"⟩, .functor ⟨"fun.additive_semigroups.magma"⟩]

  let additiveChain : Array EdgeRef := #[.functor ⟨"fun.additive_monoids.semigroup"⟩,
    .functor ⟨"fun.additive_semigroups.magma"⟩, .functor ⟨"fun.additive_magmas.forget"⟩]
  unless (state.routeEdges? Algebra.Catalogue.Magmas.AdditiveMonoids Foundation.Sets
      additiveChain).isSome do
    throwError "the additive-monoid structural chain does not reach sets"
  unless (state.routeEdges? Algebra.Catalogue.Magmas.AdditiveSemigroups Foundation.Sets
      (additiveChain.extract 1 3)).isSome do
    throwError "the additive-semigroup structural chain does not reach sets"

  let some additiveCarrierCell := state.cells.find? (·.id == ⟨"cell.additive_monoids.carrier"⟩)
    | throwError "the additive-monoid carrier routes are not compared"
  validateCell state additiveCarrierCell
  unless additiveCarrierCell.left == additiveChain &&
      additiveCarrierCell.right == #[.functor FunctorId.additiveMonoidsUnderlying] do
    throwError "the additive-monoid carrier cell has the wrong routes"
  let some semiringCarrierCell := state.cells.find? (·.id == ⟨"cell.semirings.additive_carrier"⟩)
    | throwError "the additive semiring carrier routes are not compared"
  validateCell state semiringCarrierCell
  unless semiringCarrierCell.left == #[.functor FunctorId.semiringsAdditiveCommutativeMonoid,
      .functor FunctorId.additiveCommutativeMonoidsAdditiveMonoid] ++ additiveChain &&
      semiringCarrierCell.right == #[.functor FunctorId.semiringsForget] do
    throwError "the additive semiring carrier cell has the wrong routes"

  let some additiveToGroup := state.functor? FunctorId.additiveGroupsToGroups
    | throwError "the additive-group to group equivalence is not registered"
  if additiveToGroup.structural then
    throwError "the additive-group to group equivalence is still structural"
  let multiplicativeOwners : Array CategoryExpr := #[Algebra.Catalogue.Magmas.Magmas,
    Algebra.Catalogue.Magmas.Semigroups, Algebra.Catalogue.Magmas.Monoids,
    Algebra.Catalogue.Magmas.Groups]
  for target in multiplicativeOwners do
    unless (state.routes Algebra.Catalogue.Magmas.AdditiveGroups target).isEmpty do
      throwError "a structural route still supplies multiplicative names to additive groups"

  let some additiveMonoidCell := state.cells.find? (·.id == ⟨"cell.rings.additive_monoid.routes"⟩)
    | throwError "the two additive-monoid routes of rings are not compared"
  validateCell state additiveMonoidCell
  unless additiveMonoidCell.left == #[.functor FunctorId.ringsAdditive,
      .functor FunctorId.additiveGroupsMonoid] do
    throwError "the cell does not begin with the additive-group route"
  unless additiveMonoidCell.right == #[.functor FunctorId.ringsSemiring,
      .functor FunctorId.semiringsAdditiveCommutativeMonoid,
      .functor FunctorId.additiveCommutativeMonoidsAdditiveMonoid] do
    throwError "the cell does not compare the route through the semiring"

  let twoMagmas : CategoryExpr := .atom CategoryId.magmasWithTwoOperations
  for (portId, target) in #[(⟨"fun.magmaswithtwooperations.multiplicative_magma"⟩,
      Algebra.Catalogue.Magmas.Magmas), (⟨"fun.magmaswithtwooperations.additive_magma"⟩,
      Algebra.Catalogue.Magmas.AdditiveMagmas)] do
    let some port := state.functor? portId
      | throwError "the two-operation host has no registered structural projection"
    unless port.structural && port.source.syntacticEq twoMagmas && port.target.syntacticEq target do
      throwError "a two-operation host projection has the wrong structural endpoints"
    unless (state.routeEdges? twoMagmas target #[.functor portId]).isSome do
      throwError "a two-operation host projection is not a structural route"

  let scalarAction ← onlyBinding Modules.Modules "•" ⟨"op.modules.scalar_action"⟩
  let totalScalarAction ← onlyBinding Modules.ModulesTotal "•" ⟨"op.modules_total.scalar_action"⟩
  refines scalarAction totalScalarAction.id Modules.Modules Modules.ModulesTotal
    #[.functor FunctorId.modulesFibreInclusion]

example :
    Algebra.MonoidOperations.mul (Algebra.Ports.ringsMultiplicative.toFunctor.obj
      Algebra.NamedRings.ringIntegers) ((2, 3) : ℤ × ℤ) = (6 : ℤ) := by
  change (2 * 3 : ℤ) = (6 : ℤ)
  decide

end CasCatalogue
