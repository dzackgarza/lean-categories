module

public import LeanCategories.Foundation.RankedSet.Basic
public import LeanCategories.Foundation.RankedSet.RankedSetRealizedIndexOf
public import LeanCategories.Foundation.RankedSet.RankedSetIndexOfNth
public import LeanCategories.Foundation.RankedSet.RankedSetMapNth
public import LeanCategories.Foundation.RankedSet.RankedSetIndexOfInjective
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
public import LeanCategories.Foundation.EnumerationPreserving.Basic
public import Mathlib.CategoryTheory.Functor.KanExtension.Pointwise

@[expose] public section

/-!
# Initial segments of enumerated sets

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The elements at positions below `m`, with the same positions. -/
def EPSet.initialSegment (m : ℕ) : EPSet ⥤ EPSet where
  obj X :=
    ⟨{ carrier := {x // X.ranked.indexOf x < m}
       shape := match X.ranked.shape with
        | .finite n => .finite (min m n)
        | .omega => .finite m
       ranking := match X with
        | ⟨⟨_, .finite _, r⟩⟩ =>
          ⟨{ toFun := fun x => ⟨(r.rank x.val).val, lt_min x.property (r.rank x.val).isLt⟩
             invFun := fun k => ⟨r.unrank ⟨k.val, k.isLt.trans_le (min_le_right _ _)⟩,
              (congrArg Fin.val (r.rank.apply_symm_apply _)).trans_lt
                (k.isLt.trans_le (min_le_left _ _))⟩
             left_inv := fun x => Subtype.ext (r.rank.symm_apply_apply x.val)
             right_inv := fun k => Fin.ext (congrArg Fin.val
              (r.rank.apply_symm_apply ⟨k.val, k.isLt.trans_le (min_le_right _ _)⟩) :) }⟩
        | ⟨⟨_, .omega, r⟩⟩ =>
          ⟨{ toFun := fun x => ⟨r.rank x.val, x.property⟩
             invFun := fun k => ⟨r.unrank k.val, (r.rank.apply_symm_apply k.val).trans_lt k.isLt⟩
             left_inv := fun x => Subtype.ext (r.rank.symm_apply_apply x.val)
             right_inv := fun k => Fin.ext (r.rank.apply_symm_apply k.val) }⟩ }⟩
  map {X Y} f :=
    ⟨fun x => ⟨f.toFun x.val, (f.indexOf_toFun x.val).trans_lt x.property⟩, by
      obtain ⟨⟨_, s, _⟩⟩ := X
      obtain ⟨⟨_, t, _⟩⟩ := Y
      cases s <;> cases t <;> exact fun x => f.indexOf_toFun x.val⟩

/-- The inclusion of the segments, natural in the object. -/
def EPSet.segmentInclusion (m : ℕ) : EPSet.initialSegment m ⟶ 𝟭 EPSet where
  app X := ⟨fun x => x.val, by
    obtain ⟨⟨_, s, _⟩⟩ := X
    cases s <;> exact fun _ => rfl⟩

/-- The inclusion of an initial segment. -/
def EPSet.segment (X : EPSet) (m : ℕ) : (EPSet.initialSegment m).obj X ⟶ X :=
  (EPSet.segmentInclusion m).app X

/-- The element at a position. -/
def EPSet.nth (X : EPSet) : EPSet.positions.obj X ⟶ EPSet.carrier.obj X := EPSet.nthIso.hom.app X

end LeanCategories.Foundation
