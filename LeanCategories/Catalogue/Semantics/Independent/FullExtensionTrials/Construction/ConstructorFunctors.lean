/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Construction.TrivialQuandle
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Construction.AffineComposition
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Construction.ConjugationQuandle
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Construction.QuandleCategory
public import Mathlib.Algebra.Category.Grp.Basic
public import Mathlib.CategoryTheory.SingleObj

@[expose] public section

/-!
# The three constructors of quandles as functors

The trivial quandle is a functor on sets, the conjugation quandle is a functor on groups, and the
dihedral quandle of ℤ/n is a functor on the category with one object whose morphisms are the pairs
`(a, b)`. The composites with the functor to sets are the identity, the functor to sets of the
groups and the action of the affine maps on ℤ/n.
-/

universe u

open CategoryTheory Quandles

namespace CasCatalogue.Independent.FullExtensionTrials.Construction

/-- The trivial quandle as a functor on sets. -/
def trivialFunctor : Type u ⥤ QuandleCat.{u} where
  obj X := ⟨TrivialQuandle X⟩
  map f := ⟨trivialMap f⟩
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The conjugation quandle as a functor on groups. -/
def conjugationFunctor : GrpCat.{u} ⥤ QuandleCat.{u} where
  obj G := ⟨Quandle.Conj G⟩
  map f := ⟨Quandle.Conj.map f.hom⟩
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The dihedral quandle of ℤ/n as a functor on the affine maps. -/
def dihedralFunctor (n : ℕ) : SingleObj (AffinePair n) ⥤ QuandleCat.{0} where
  obj _ := ⟨Quandle.Dihedral n⟩
  map p := ⟨affine n (AffinePair.factor p) (AffinePair.shift p)⟩
  map_id := by
    intro _
    exact QuandleCat.Hom.ext (affine_one_zero n)
  map_comp := by
    intro _ _ _ p q
    exact QuandleCat.Hom.ext (affine_mul n q p)

/-- The set of the trivial quandle of `X` is `X`, and the maps do not change. -/
theorem trivialFunctor_underlying :
    trivialFunctor.{u} ⋙ QuandleCat.underlying = 𝟭 (Type u) := by
  rfl

/-- The set of the conjugation quandle of `G` is the set of `G`, and the maps do not change. -/
theorem conjugationFunctor_underlying :
    conjugationFunctor.{u} ⋙ QuandleCat.underlying = forget GrpCat.{u} := by
  rfl

/-- The pair `(a, b)` acts on the set ℤ/n of the dihedral quandle by `x ↦ a * x + b`. -/
theorem dihedralFunctor_underlying_map (n : ℕ) (p : AffinePair n) (x : ZMod n) :
    (dihedralFunctor n ⋙ QuandleCat.underlying).map
        (X := SingleObj.star (AffinePair n)) (Y := SingleObj.star (AffinePair n)) p x =
      (p.factor * x + p.shift : ZMod n) := by
  rfl

/-- The functor of the trivial quandle is full and faithful. -/
def trivialFunctorFullyFaithful : trivialFunctor.{u}.FullyFaithful where
  preimage f := ↾(f.hom.toFun)
  map_preimage := by
    intros
    rfl
  preimage_map := by
    intros
    rfl

end CasCatalogue.Independent.FullExtensionTrials.Construction
