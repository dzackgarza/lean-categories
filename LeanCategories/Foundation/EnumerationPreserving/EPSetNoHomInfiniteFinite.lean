module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

There is no map from an infinite object to a finite one.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

private theorem RankedSet.realized_of_omega {E : RankedSet} (h : E.shape = SelectedOrderType.omega)
    (k : ℕ) : E.realized k := by
  obtain ⟨carrier, shape, ranking⟩ := E
  subst h
  trivial

private theorem RankedSet.indexOf_lt_of_finite {E : RankedSet} {n : ℕ}
    (h : E.shape = SelectedOrderType.finite n) (x : E.carrier) : E.indexOf x < n := by
  obtain ⟨carrier, shape, ranking⟩ := E
  subst h
  exact (ranking.rank x).isLt

/-- There is no map from an infinite object to a finite one. -/
theorem EPSet.no_hom_infinite_finite {X Y : EPSet} (hX : EPSet.infinite X) (hY : EPSet.finite Y) :
    IsEmpty (X ⟶ Y) := by
  refine ⟨fun f => ?_⟩
  have hX' : X.ranked.shape.isFinite = false := hX
  have hXs : X.ranked.shape = SelectedOrderType.omega := by
    cases hs : X.ranked.shape with
    | finite n => rw [hs] at hX'; nomatch hX'
    | omega => rfl
  have hY' : Y.ranked.shape.isFinite = true := hY
  obtain ⟨n, hYs⟩ : ∃ n, Y.ranked.shape = SelectedOrderType.finite n := by
    cases hs : Y.ranked.shape with
    | finite n => exact ⟨n, rfl⟩
    | omega => rw [hs] at hY'; nomatch hY'
  have hmem : X.ranked.realized n := RankedSet.realized_of_omega hXs n
  have h1 := f.indexOf_toFun (X.ranked.nth n hmem)
  rw [RankedSet.indexOf_nth] at h1
  have hlt : Y.ranked.indexOf (f.toFun (X.ranked.nth n hmem)) < n :=
    RankedSet.indexOf_lt_of_finite hYs _
  omega

end LeanCategories.Foundation
