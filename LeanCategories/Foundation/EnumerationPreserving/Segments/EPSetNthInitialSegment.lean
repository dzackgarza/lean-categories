module

public import LeanCategories.Foundation.EnumerationPreserving.Segments.Basic
public import LeanCategories.Foundation.EnumerationPreserving.Segments.EPSetInitialSegmentRealized

@[expose] public section

/-!
# Initial segments of enumerated sets

The elements of the segment stand at the same positions as before.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The elements of the segment stand at the same positions as before. -/
theorem EPSet.nth_initialSegment (m : ℕ) (X : EPSet) (k : ℕ) (hm : k < m) (h : X.ranked.realized k)
    :
    (((EPSet.initialSegment m).obj X).ranked.nth k ((EPSet.initialSegment_realized m X k).mpr ⟨hm,
        h⟩)).val
      = X.ranked.nth k h := by
  obtain ⟨⟨carrier, shape, ranking⟩⟩ := X
  cases shape with
  | finite n => rfl
  | omega => rfl

end LeanCategories.Foundation
