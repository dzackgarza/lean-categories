module

public import LeanCategories.Foundation.EnumerationPreserving.Segments.Basic
public import LeanCategories.Foundation.EnumerationPreserving.Segments.EPSetInitialSegmentFinite
public import LeanCategories.Foundation.EnumerationPreserving.Segments.EPSetInitialSegmentRealized

@[expose] public section

/-!
# Initial segments of enumerated sets

The elements of finite objects and the inclusions of the segments give the element at every
position.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The elements of finite objects and the inclusions of the segments give the element at every
position. -/
theorem EPSet.nthBySegment_eq :
    EPSet.nthBySegment (fun X _ => EPSet.nth X) EPSet.segment = EPSet.nth := by
  funext X
  ext p
  obtain ⟨h', h⟩ := RankedSet.map_nth (EPSet.segment X (p.val + 1)).toFun
    (by
      intro x
      obtain ⟨⟨_, shape, _⟩⟩ := X
      cases shape <;> rfl)
    p.val
    ((EPSet.initialSegment_realized _ _ _).mpr ⟨Nat.lt_succ_self _, p.property⟩)
  have hp : h' = p.property := Subsingleton.elim _ _
  rw [hp] at h
  exact h

end LeanCategories.Foundation
