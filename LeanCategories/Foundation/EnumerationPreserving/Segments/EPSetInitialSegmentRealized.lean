module

public import LeanCategories.Foundation.EnumerationPreserving.Segments.Basic
public import LeanCategories.Foundation.EnumerationPreserving.Segments.EPSetInitialSegmentFinite

@[expose] public section

/-!
# Initial segments of enumerated sets

The positions of the segment are the positions below m.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The positions of the segment are the positions below m. -/
theorem EPSet.initialSegment_realized (m : ℕ) (X : EPSet) (k : ℕ) :
    ((EPSet.initialSegment m).obj X).ranked.realized k ↔ k < m ∧ X.ranked.realized k := by
  obtain ⟨⟨carrier, shape, ranking⟩⟩ := X
  cases shape with
  | finite n =>
    change k < min m n ↔ k < m ∧ k < n
    exact lt_min_iff
  | omega =>
    change k < m ↔ k < m ∧ True
    simp

/-- The elements of every object, from the elements of finite objects and the initial segments. -/
def EPSet.nthBySegment
    (nth : ∀ X : EPSet, EPSet.finite X → (EPSet.positions.obj X ⟶ EPSet.carrier.obj X))
    (segment : ∀ (X : EPSet) (m : ℕ), (EPSet.initialSegment m).obj X ⟶ X) :
    ∀ X : EPSet, EPSet.positions.obj X ⟶ EPSet.carrier.obj X := fun X =>
  TypeCat.ofHom fun p => (segment X (p.val + 1)).toFun
    (nth _ (EPSet.initialSegment_finite _ X) ⟨p.val, (EPSet.initialSegment_realized _ X _).mpr
      ⟨Nat.lt_succ_self _, p.property⟩⟩)

end LeanCategories.Foundation
