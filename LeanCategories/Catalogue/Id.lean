module

@[expose] public section

/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# Stable identity types

Stable IDs are the normalized mathematical identity of registry rows, authored here. They never
embed Lean universe metavariables.
-/

namespace CasCatalogue


/-- Stable category id, e.g. `cat.sets`, `cat.commutative_rings`. -/
structure CategoryId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable classifier id, e.g. `clf.magmas.commutative`. -/
structure ClassifierId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable category-family id (parameterized constructors), e.g. `fam.modules`. -/
structure CategoryFamilyId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable identity of a parameter variable in a category-family expression. -/
structure ParameterId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable identity of a morphism variable between symbolic parameters, e.g. the ring map
`φ : R ⟶ S` along which a fibration is reindexed. -/
structure ParameterMorphismId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable identity of an operation on symbolic parameters. -/
structure ParameterOperationId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable identity of a category-family parameter kind. -/
structure ParameterKindId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable identity of a category-family variance declaration. -/
structure VarianceId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable fibration id, e.g. `fib.modules`. -/
structure FibrationId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable category-constructor id, e.g. `ctor.arrow`, `ctor.slice`. -/
structure ConstructorId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a registered method presentation, e.g. `meth.cardinality`. -/
structure MethodId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a registered property presentation, e.g. `prop.is_commutative`. -/
structure PropertyId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a registered lift of subobjects along a route step (CC-LIFT). -/
structure LiftId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a registered limit presentation, e.g. `lim.sets.pullback`. -/
structure LimitId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a registered adjunction, e.g. `adj.sets.pair.diagonal_limit`. -/
structure AdjunctionId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a named object or object constructor, e.g. `obj.sets.integers_mod`. -/
structure ObjectId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a literal form of a category, e.g. `lit.cardinals`. -/
structure LiteralId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a registered power object, e.g. `pow.sets`. -/
structure PowerObjectId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a registered inclusion of named objects, e.g. `incl.sets.integers_rationals`. -/
structure InclusionId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of an element operation of a category, e.g. `op.rings.add`. -/
structure OperationId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable id of a named morphism family, e.g. `mor.sets.fin_rev`. -/
structure MorphismId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable functor id. -/
structure FunctorId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-! Stable identities for natural transformations. -/

/-- Stable natural-transformation id. -/
structure NaturalTransformationId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable structural port id, e.g. `port.multiplicative`. -/
structure PortId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- Stable opaque structural port id. -/
structure OpaquePortId where
  raw : String
  deriving DecidableEq, Repr, Hashable


instance : Inhabited CategoryId := ⟨⟨""⟩⟩
instance : Inhabited FibrationId := ⟨⟨""⟩⟩
instance : Inhabited MethodId := ⟨⟨""⟩⟩
instance : Inhabited PropertyId := ⟨⟨""⟩⟩
instance : Inhabited LiftId := ⟨⟨""⟩⟩
instance : Inhabited LimitId := ⟨⟨""⟩⟩
instance : Inhabited AdjunctionId := ⟨⟨""⟩⟩
instance : Inhabited ObjectId := ⟨⟨""⟩⟩
instance : Inhabited LiteralId := ⟨⟨""⟩⟩
instance : Inhabited MorphismId := ⟨⟨""⟩⟩
instance : Inhabited OperationId := ⟨⟨""⟩⟩
instance : Inhabited InclusionId := ⟨⟨""⟩⟩
instance : Inhabited PowerObjectId := ⟨⟨""⟩⟩
instance : Inhabited ClassifierId := ⟨⟨""⟩⟩
instance : Inhabited CategoryFamilyId := ⟨⟨""⟩⟩
instance : Inhabited ParameterId := ⟨⟨""⟩⟩
instance : Inhabited ParameterMorphismId := ⟨⟨""⟩⟩
instance : Inhabited ParameterOperationId := ⟨⟨""⟩⟩
instance : Inhabited ParameterKindId := ⟨⟨""⟩⟩
instance : Inhabited VarianceId := ⟨⟨""⟩⟩
instance : Inhabited NaturalTransformationId := ⟨⟨""⟩⟩
instance : Inhabited PortId := ⟨⟨""⟩⟩
instance : Inhabited OpaquePortId := ⟨⟨""⟩⟩

namespace ParameterId
def r : ParameterId := ⟨"R"⟩
def s : ParameterId := ⟨"S"⟩
def w : ParameterId := ⟨"W"⟩
def wPrime : ParameterId := ⟨"W'"⟩
def n : ParameterId := ⟨"n"⟩
def i : ParameterId := ⟨"I"⟩
def domain : ParameterId := ⟨"domain"⟩
/-- The base `K = S(1,1)` of the coslice `cat.coslice_two`. -/
def k : ParameterId := ⟨"K"⟩
end ParameterId

namespace ParameterMorphismId
def phi : ParameterMorphismId := ⟨"phi"⟩
end ParameterMorphismId

namespace ParameterOperationId
def opposite : ParameterOperationId := ⟨"parameter.opposite"⟩
def tensorProduct : ParameterOperationId := ⟨"parameter.tensor_product"⟩
end ParameterOperationId

namespace ParameterKindId
def ringObject : ParameterKindId := ⟨"parameter-kind.ring-object"⟩
def commRingObject : ParameterKindId := ⟨"parameter-kind.comm-ring-object"⟩
def moduleObject : ParameterKindId := ⟨"parameter-kind.module-object"⟩
def nat : ParameterKindId := ⟨"parameter-kind.nat"⟩
def indexType : ParameterKindId := ⟨"parameter-kind.index-type"⟩
def domain : ParameterKindId := ⟨"parameter-kind.domain"⟩
end ParameterKindId

namespace VarianceId
def restrictionOfScalarsContravariant : VarianceId :=
  ⟨"variance.restriction-of-scalars-contravariant"⟩
def discrete : VarianceId := ⟨"variance.discrete"⟩
end VarianceId

end CasCatalogue
