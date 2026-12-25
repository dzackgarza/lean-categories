module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

An object isomorphic to a finite one is finite.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- An object isomorphic to a finite one is finite. -/
instance : EPSet.finite.IsClosedUnderIsomorphisms := by
  refine ⟨fun e hX => ?_⟩
  rename_i X Y
  obtain ⟨⟨Xc, Xshape, Xranking⟩⟩ := X
  obtain ⟨⟨Yc, Yshape, Yranking⟩⟩ := Y
  have hfg : ∀ y : Yc, e.hom.toFun (e.inv.toFun y) = y := by
    have h := congrArg EPHom.toFun e.inv_hom_id
    exact fun y => congrFun h y
  cases Xshape with
  | omega =>
      change false = true at hX
      exact Bool.noConfusion hX
  | finite n =>
      have hbdd : ∀ y : Yc, RankedSet.indexOf ⟨Yc, Yshape, Yranking⟩ y < n := by
        intro y
        have h1 := e.hom.indexOf_toFun (e.inv.toFun y)
        rw [hfg y] at h1
        have h2 : RankedSet.indexOf ⟨Xc, .finite n, Xranking⟩ (e.inv.toFun y) < n :=
          (Xranking.rank (e.inv.toFun y)).isLt
        rw [← h1] at h2
        exact h2
      cases Yshape with
      | omega =>
          have h := RankedSet.indexOf_nth ⟨Yc, .omega, Yranking⟩ n trivial
          have hlt := hbdd (RankedSet.nth ⟨Yc, .omega, Yranking⟩ n trivial)
          rw [h] at hlt
          exact absurd hlt (Nat.lt_irrefl n)
      | finite m =>
          rfl

end LeanCategories.Foundation
