/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.map_nth`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- `nth` commutes with every rank-preserving map. -/
theorem RankedSet.map_nth {E F : RankedSet} (f : E.carrier → F.carrier)
    (hf : ∀ x, F.indexOf (f x) = E.indexOf x) (k : ℕ) (h : E.realized k) :
    ∃ h' : F.realized k, f (E.nth k h) = F.nth k h' := by
  rcases E with ⟨XE, shapeE, rE⟩
  rcases F with ⟨XF, shapeF, rF⟩
  cases shapeE with
  | finite n =>
    cases shapeF with
    | finite m =>
      let x := rE.unrank ⟨k, h⟩
      have hkx : (rE.rank x).val = k := by
        dsimp only [x]
        exact congrArg Fin.val (rE.rank.apply_symm_apply ⟨k, h⟩)
      have hkx' : (rF.rank (f x)).val = k := by
        have h1 := hf x
        simp only [RankedSet.indexOf] at h1
        exact h1.trans hkx
      let h' : k < m := hkx'.symm ▸ (rF.rank (f x)).isLt
      refine ⟨h', ?_⟩
      change f (rE.unrank ⟨k, h⟩) = rF.unrank ⟨k, h'⟩
      have hreq : rF.rank (f x) = ⟨k, h'⟩ := Fin.ext hkx'
      exact (rF.rank.symm_apply_apply (f x)).symm.trans (congrArg rF.rank.symm hreq)
    | omega =>
      let x := rE.unrank ⟨k, h⟩
      have hkx : (rE.rank x).val = k := by
        dsimp only [x]
        exact congrArg Fin.val (rE.rank.apply_symm_apply ⟨k, h⟩)
      have hkx' : rF.rank (f x) = k := by
        have h1 := hf x
        simp only [RankedSet.indexOf, SelectedOrderType.Index.val] at h1
        exact h1.trans hkx
      refine ⟨trivial, ?_⟩
      change f (rE.unrank ⟨k, h⟩) = rF.unrank k
      exact (rF.rank.symm_apply_apply (f x)).symm.trans (congrArg rF.rank.symm hkx')
  | omega =>
    cases shapeF with
    | finite m =>
      let x := rE.unrank k
      have hkx : rE.rank x = k := by
        dsimp only [x]
        exact rE.rank.apply_symm_apply k
      have hkx' : (rF.rank (f x)).val = k := by
        have h1 := hf x
        simp only [RankedSet.indexOf, SelectedOrderType.Index.val] at h1
        exact h1.trans hkx
      let h' : k < m := hkx'.symm ▸ (rF.rank (f x)).isLt
      refine ⟨h', ?_⟩
      change f (rE.unrank k) = rF.unrank ⟨k, h'⟩
      have hreq : rF.rank (f x) = ⟨k, h'⟩ := Fin.ext hkx'
      exact (rF.rank.symm_apply_apply (f x)).symm.trans (congrArg rF.rank.symm hreq)
    | omega =>
      let x := rE.unrank k
      have hkx : rE.rank x = k := by
        dsimp only [x]
        exact rE.rank.apply_symm_apply k
      have hkx' : rF.rank (f x) = k := by
        have h1 := hf x
        simp only [RankedSet.indexOf, SelectedOrderType.Index.val] at h1
        exact h1.trans hkx
      refine ⟨trivial, ?_⟩
      change f (rE.unrank k) = rF.unrank k
      exact (rF.rank.symm_apply_apply (f x)).symm.trans (congrArg rF.rank.symm hkx')

end LeanCategories.Foundation
