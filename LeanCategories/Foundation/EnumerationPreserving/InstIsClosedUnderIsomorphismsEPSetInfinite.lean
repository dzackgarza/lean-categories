module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

An object isomorphic to an infinite one is infinite.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- An object isomorphic to an infinite one is infinite. -/
instance : EPSet.infinite.IsClosedUnderIsomorphisms := by
  refine ⟨fun e hX => ?_⟩
  rename_i X Y
  obtain ⟨⟨Xc, Xshape, Xranking⟩⟩ := X
  obtain ⟨⟨Yc, Yshape, Yranking⟩⟩ := Y
  cases Xshape with
  | finite n =>
      change true = false at hX
      exact Bool.noConfusion hX
  | omega =>
      cases Yshape with
      | finite n =>
          have h1 : RankedSet.indexOf ⟨Yc, .finite n, Yranking⟩
              (e.hom.toFun (Xranking.unrank n)) = n :=
            (e.hom.indexOf_toFun (Xranking.unrank n)).trans
              (Xranking.rank.apply_symm_apply n)
          have h2 := RankedSet.realized_indexOf ⟨Yc, .finite n, Yranking⟩
            (e.hom.toFun (Xranking.unrank n))
          rw [h1] at h2
          exact absurd h2 (Nat.lt_irrefl n)
      | omega => rfl

end LeanCategories.Foundation
