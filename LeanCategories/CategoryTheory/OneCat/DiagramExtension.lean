/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.OperationClassifier

@[expose] public section

/-!
# Diagram-extension classifiers

The classifier of extensions of an `A`-boundary (`FOUNDATIONS` Def. 9.1–9.2):

* a **boundary-extension datum** is a shape inclusion `j : ∂K ⟶ K` together with the functor
  `R_A : ℬ ⟶ Fun(∂K, ℰ)` that builds the prescribed boundary from the base. The datum is the
  record `BoundaryExtensionDatum`, so the classifier below is indexed by the *whole* datum and not
  by the codomain shape alone: two data over one base with different `R_A` are different
  classifiers, and `classifier_total_eq` records that the total is the pullback written with the
  datum's own `R_A`;
* the **diagram-extension classifier** `ℬ.A = ℬ ×^h_{Fun(∂K, ℰ)} Fun(K, ℰ)` (`Def. 9.2`), whose
  forgetful morphism is the projection to `ℬ`;
* the **filler** over an object `b` of the base: a `K`-diagram with the actual isomorphism of its
  boundary with `R_A b` (`Def. 9.2`: "an object is `b ∈ ℬ`, a `K`-diagram `R̃_b`, and an
  equivalence `j^* R̃_b ≃ R_A(b)`"). The comparison is the record's data — never a proposition
  that some comparison exists (`Conv. 64.2`, `Def. 6.1`).

`FOUNDATIONS` Remark 9.3 governs the truncation: in a `0`-truncated ambient a commutative square is
equivalently the equifier of its two composite sides, so a boundary may be presented as the free
square or as the pair of its two composites. Both are instances of this one classifier, because
the boundary shape is a field of the datum.
-/

namespace LeanCategories

open CategoryTheory CategoryTheory.Limits

universe u

/-- A **boundary-extension datum** (`Def. 9.1`): a shape inclusion `j : ∂K ⟶ K` and a functor
`R_A : ℬ ⟶ Fun(∂K, ℰ)` building the prescribed boundary from the base `ℬ`. -/
structure BoundaryExtensionDatum (E : ObjCat.{u + 1, u}) where
  /-- The boundary shape `∂K`, small like every shape. -/
  boundary : ObjCat.{u, u}
  /-- The shape `K` of the diagram to be filled, small like every shape. -/
  shape : ObjCat.{u, u}
  /-- The boundary inclusion `j : ∂K ⟶ K`. -/
  inclusion : boundary ⟶ shape
  /-- The base `ℬ`, a category already carrying the operations that build the boundary. -/
  base : ObjCat.{u + 1, u}
  /-- The functor `R_A : ℬ ⟶ Fun(∂K, ℰ)` that builds the boundary at each object of the base. -/
  build : base ⟶ diagramObj boundary E

namespace BoundaryExtensionDatum

variable {E : ObjCat.{u + 1, u}} (A : BoundaryExtensionDatum E)

/-- The restriction `j^* : Fun(K, ℰ) ⟶ Fun(∂K, ℰ)` of a diagram along the boundary inclusion, as
Mathlib's `Functor.whiskeringLeft`. -/
noncomputable def restrict : diagramObj A.shape E ⟶ diagramObj A.boundary E :=
  (Functor.whiskeringLeft ↥A.boundary ↥A.shape ↥E).obj A.inclusion.toFunctor |>.toCatHom

/-- The total object `ℬ.A = ℬ ×^h_{Fun(∂K, ℰ)} Fun(K, ℰ)` of `Def. 9.2`: the categorical pullback
of `R_A` along `j^*`. -/
noncomputable abbrev total : ObjCat.{u + 1, u} :=
  Cat.of (CategoricalPullback A.build.toFunctor A.restrict.toFunctor)

/-- **The diagram-extension classifier** `ℬ.A ⟶ ℬ` of `Def. 9.2`. -/
noncomputable def classifier : Classifier A.base :=
  ⟨A.total, (CategoricalPullback.π₁ A.build.toFunctor A.restrict.toFunctor).toCatHom⟩

/-- The first projection `ℬ.A ⟶ ℬ`. -/
noncomputable def baseProjection : A.total ⟶ A.base :=
  (CategoricalPullback.π₁ A.build.toFunctor A.restrict.toFunctor).toCatHom

/-- The second projection `ℬ.A ⟶ Fun(K, ℰ)`, the `K`-diagram `R̃_b` of `Def. 9.2`. -/
noncomputable def diagramProjection : A.total ⟶ diagramObj A.shape E :=
  (CategoricalPullback.π₂ A.build.toFunctor A.restrict.toFunctor).toCatHom

/-- The classifying square of `ℬ.A`: its 2-cell is `R_A ∘ π₁ ≅ j^* ∘ π₂`. -/
@[instance_reducible]
noncomputable def square :
    CatCommSq (baseProjection A).toFunctor (diagramProjection A).toFunctor
      A.build.toFunctor (restrict A).toFunctor :=
  CategoricalPullback.catCommSq A.build.toFunctor A.restrict.toFunctor

/-- The 2-cell of the classifying square, at the level of functors. -/
noncomputable def squareIso :
    (baseProjection A).toFunctor ⋙ A.build.toFunctor ≅
      (diagramProjection A).toFunctor ⋙ (restrict A).toFunctor :=
  (square A).iso

/-- The classifier's total is the pullback of `Def. 9.2` written with the datum's own `R_A`: the
equation is definitional, so no separate comparison is asserted. -/
theorem classifier_total_eq : (classifier A).total = A.total := rfl

/-- The classifier's forgetful morphism is the projection to the base. -/
theorem classifier_forget_eq : (classifier A).forget = baseProjection A := rfl

end BoundaryExtensionDatum

/-- A **filler** of the boundary built at `b` (`Def. 9.2`): a `K`-diagram together with the actual
isomorphism of its restriction to `∂K` with `R_A b`. The isomorphism is the record's data. -/
structure Filler {E : ObjCat.{u + 1, u}} (A : BoundaryExtensionDatum E) (b : A.base) where
  /-- The `K`-diagram `R̃_b`. -/
  diagram : diagramObj A.shape E
  /-- The comparison `R_A b ≅ j^* R̃_b`. -/
  iso : A.build.toFunctor.obj b ≅ (BoundaryExtensionDatum.restrict A).toFunctor.obj diagram

namespace Filler

variable {E : ObjCat.{u + 1, u}} {A : BoundaryExtensionDatum E} {b : A.base}

/-- Every object of `ℬ.A` over `b` is a filler at `b`: its two projections and its structural
isomorphism are exactly the filler's three fields. -/
noncomputable def ofTotal (x : A.total) : Filler A x.fst :=
  ⟨x.snd, x.iso⟩

/-- Every filler at `b` is an object of `ℬ.A`. -/
def toTotal (F : Filler A b) : A.total :=
  ⟨b, F.diagram, F.iso⟩

/-- The two passages are inverse on an object built from a filler: the objects of the extension
classifier over `b` are exactly the fillers at `b`. -/
theorem ofTotal_toTotal (F : Filler A b) : ofTotal (toTotal F) = F := by
  obtain ⟨_, _, _⟩ := F
  rfl

end Filler

end LeanCategories
