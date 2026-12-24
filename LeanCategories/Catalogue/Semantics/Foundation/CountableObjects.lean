/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Foundation.Cardinality
public import LeanCategories.Catalogue.Semantics.Foundation.FiniteObjects
public import LeanCategories.Foundation.Sets

@[expose] public section

/-!
# The integers as a countable set

The set `ℤ` is an object of the category of countable sets. This category has the property of being
countable only and no chosen enumeration, and it contains the finite sets too. The cardinal of `ℤ`
is `ℵ₀`, and that of `Fin n` is `n`.
-/

open CategoryTheory

namespace CasCatalogue.Foundation.CountableObjects

open Cardinality LeanCategories.Foundation

/-- `ℤ` as a countable set. -/
abbrev countableIntegers : CountableSetCat.{0} := CountableSetCat.of ℤ

/-- The underlying set of `ℤ` as a countable set is `ℤ`. -/
def countableIntegersIdentification :
    countableSets.{0}.forget.toFunctor.obj countableIntegers ≅ Objects.integers :=
  Iso.refl _

/-- The cardinal of the underlying set of `ℤ` is `ℵ₀`. -/
theorem countableIntegers_cardinality :
    setsCardinality.obj ⟨countableSets.{0}.forget.toFunctor.obj countableIntegers⟩ =
      CardinalLiteral.aleph0.denote := by
  exact Discrete.ext Cardinal.mk_int

/-- The finite set `Fin n`, as a countable set, has the cardinal `n`. -/
theorem countableFin_cardinality (n : ℕ) :
    setsCardinality.obj ⟨countableSets.{0}.forget.toFunctor.obj
      (finiteToCountable.obj (FiniteObjects.finiteFin n))⟩ =
      (CardinalLiteral.finite n).denote := by
  rfl

/-- No finite set is isomorphic to `ℤ` in the category of countable sets. -/
theorem countableFin_not_iso (n : ℕ) :
    IsEmpty (finiteToCountable.obj (FiniteObjects.finiteFin n) ≅ countableIntegers) := by
  refine ⟨fun e => ?_⟩
  have h := ((countableSets.{0}.forget.toFunctor).mapIso e).toEquiv
  have hf : Finite ℤ := Finite.of_equiv (Fin n) h
  exact not_finite ℤ

end CasCatalogue.Foundation.CountableObjects
