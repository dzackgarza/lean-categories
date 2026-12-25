module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

A map from X to Y exists exactly when every position of X is a position of Y.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- A map from X to Y exists exactly when every position of X is a position of Y. -/
theorem EPSet.nonempty_hom_iff (X Y : EPSet) :
    ¬ IsEmpty (X ⟶ Y) ↔ ∀ k, X.ranked.realized k → Y.ranked.realized k := by
  constructor
  · intro h k hk
    by_cases hR : Y.ranked.realized k
    · exact hR
    · exact (h ⟨fun f => hR (by
        have h1 := f.indexOf_toFun (X.ranked.nth k hk)
        rw [RankedSet.indexOf_nth] at h1
        have h2 := Y.ranked.realized_indexOf (f.toFun (X.ranked.nth k hk))
        rwa [h1] at h2)⟩).elim
  · intro h hE
    exact hE.false { toFun := fun x => Y.ranked.nth (X.ranked.indexOf x) (h _ (X.ranked.realized_indexOf x)),
                     indexOf_toFun := fun x => RankedSet.indexOf_nth Y.ranked (X.ranked.indexOf x) _ }

end LeanCategories.Foundation
