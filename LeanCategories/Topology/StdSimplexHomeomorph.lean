/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

module

public import Mathlib.Analysis.Convex.StdSimplex
public import Mathlib.Geometry.Convex.ConvexSpace.Topology

/-!
# The two models of the standard simplex

Mathlib has the standard simplex on a finite type `ι` as the set `stdSimplex ℝ ι` of functions
`ι → ℝ` and as the type `Convexity.StdSimplex ℝ ι` of finitely supported weights. The singular set
of a topological space uses the second one. This file gives the homeomorphism that keeps the
coordinates.
-/

@[expose] public noncomputable section

namespace LeanCategories.Topology

variable (ι : Type*) [Fintype ι]

/-- The point with coordinates `x i` corresponds to the point with weights `x i`. -/
set_option linter.deprecated false in
def stdSimplexHomeomorph : stdSimplex ℝ ι ≃ₜ Convexity.StdSimplex ℝ ι where
  toFun x :=
    { weights := Finsupp.equivFunOnFinite.symm x.val
      nonneg := by
        exact fun i => x.property.1 i
      total := by
        rw [Finsupp.equivFunOnFinite_symm_sum]
        exact x.property.2
    }
  invFun w := ⟨w.weights, by
    exact ⟨fun i => w.nonneg i, w.total_of_fintype⟩
    ⟩
  left_inv := by
    intro x
    apply Subtype.ext
    exact Finsupp.equivFunOnFinite.apply_symm_apply x.val
  right_inv := by
    intro w
    apply Convexity.StdSimplex.ext
    exact Finsupp.equivFunOnFinite.symm_apply_apply w.weights
  continuous_toFun := by
    rw [(Convexity.StdSimplex.isEmbedding_toFun_comp_weights ℝ ι).continuous_iff]
    exact continuous_subtypeVal
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact (Convexity.StdSimplex.isEmbedding_toFun_comp_weights ℝ ι).continuous

set_option linter.deprecated false in
@[simp]
theorem weights_stdSimplexHomeomorph (x : stdSimplex ℝ ι) (i : ι) :
    (stdSimplexHomeomorph ι x).weights i = x i := by
  rfl

@[simp]
theorem stdSimplexHomeomorph_symm_apply (w : Convexity.StdSimplex ℝ ι) (i : ι) :
    (stdSimplexHomeomorph ι).symm w i = w.weights i := by
  rfl

end LeanCategories.Topology
