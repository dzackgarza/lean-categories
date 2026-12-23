module

public import Mathlib.Algebra.Homology.Single
public import LeanCategories.Modules.AugmentedObjects
public import LeanCategories.Modules.StableEnhancement

@[expose] public section

noncomputable section

open CategoryTheory CategoryTheory.Limits

namespace LeanCategories.Modules

universe u v

variable {C : Type u} [Category.{v} C] [Preadditive C]

noncomputable def chainComplex (S : AugmentedGradedObject C) : ChainComplex C ℕ :=
  ChainComplex.of S.term S.diff S.comp_diff

@[simp]
theorem chainComplex_X (S : AugmentedGradedObject C) : (chainComplex S).X = S.term := by
  simp [chainComplex]

@[simp]
theorem chainComplex_d (S : AugmentedGradedObject C) (n : ℕ) :
    (chainComplex S).d (n + 1) n = S.diff n := by
  simp [chainComplex]

section Augmentation

variable [HasZeroObject C]

noncomputable def augmentation (S : AugmentedGradedObject C) :
    chainComplex S ⟶ (ChainComplex.single₀ C).obj S.point :=
  ChainComplex.ofHom
    (fun i => match i with
      | 0 => S.augment
      | _ + 1 => 0)
    (fun i => by
      match i with
      | 0 =>
        rw [chainComplex_d, zero_comp]
        exact S.comp_augment.symm
      | _ + 1 => simp only [zero_comp, comp_zero])

end Augmentation

section Cochain

open ZeroObject

variable [HasZeroObject C]

noncomputable def cochainTerm (S : AugmentedGradedObject C) : ℤ → C
  | Int.ofNat n => if n = 0 then S.term 0 else 0
  | Int.negSucc m => S.term (m + 1)

noncomputable def cochainDiff (S : AugmentedGradedObject C) (i : ℤ) :
    cochainTerm S i ⟶ cochainTerm S (i + 1) :=
  match i with
  | Int.ofNat 0 => 0
  | Int.ofNat (_ + 1) => 0
  | Int.negSucc 0 => S.diff 0
  | Int.negSucc (k + 1) => S.diff (k + 1)

noncomputable def cochainComplexOf (S : AugmentedGradedObject C) : CochainComplex C ℤ :=
  CochainComplex.of (cochainTerm S) (cochainDiff S) (by
    intro i
    match i with
    | Int.ofNat 0 => exact zero_comp
    | Int.ofNat (_ + 1) => exact zero_comp
    | Int.negSucc 0 => exact comp_zero
    | Int.negSucc (k + 1) =>
      match k with
      | 0 => exact S.comp_diff 0
      | j + 1 => exact S.comp_diff (j + 1))

noncomputable def singleCochain (M : C) : CochainComplex C ℤ :=
  CochainComplex.of
    (fun i => match i with
      | Int.ofNat n => if n = 0 then M else 0
      | Int.negSucc _ => 0)
    (fun _ => 0) (fun _ => zero_comp)

noncomputable def cochainAugmentation (S : AugmentedGradedObject C) :
    cochainComplexOf S ⟶ singleCochain S.point :=
  CochainComplex.ofHom
    (fun i => match i with
      | Int.ofNat 0 => S.augment
      | Int.ofNat (_ + 1) => 0
      | Int.negSucc _ => 0)
    (fun i => by
      have hd : ∀ j : ℤ, (singleCochain S.point).d j (j + 1) = 0 := by
        intro j
        simp [singleCochain, CochainComplex.of_d]
        rfl
      have hx : ∀ j : ℤ, (cochainComplexOf S).d j (j + 1) = cochainDiff S j := by
        intro j
        simp [cochainComplexOf, CochainComplex.of_d]
      match i with
      | Int.ofNat 0 =>
        rw [hd, hx]
        dsimp [cochainDiff]
        exact zero_comp.trans comp_zero.symm
      | Int.ofNat (_ + 1) =>
        rw [hd, hx]
        dsimp [cochainDiff]
        exact zero_comp.trans comp_zero.symm
      | Int.negSucc 0 =>
        rw [hd, hx]
        dsimp [cochainDiff]
        change S.diff 0 ≫ S.augment = 0 ≫ 0
        exact S.comp_augment.trans comp_zero.symm
      | Int.negSucc (n + 1) =>
        rw [hd, hx]
        dsimp [cochainDiff]
        change S.diff (n + 1) ≫ 0 = 0 ≫ 0
        exact comp_zero.trans zero_comp.symm)

end Cochain

section AugmentationTriangle

variable {C : Type u} [Category.{v} C] [Abelian C]

theorem cochainAugmentation_triangle_distinguished (S : AugmentedGradedObject C) :
    cofiberTriangle (cochainAugmentation S) ∈
      distTriang (HomotopyCategory C (ComplexShape.up ℤ)) :=
  cofiberTriangle_distinguished _

end AugmentationTriangle
