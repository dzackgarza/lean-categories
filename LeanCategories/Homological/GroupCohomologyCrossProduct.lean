/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Homological.GroupCohomologyCrossProductComparison

/-!
# Cohomological cross products for groups

Public resolution-independent API for Weibel, *An Introduction to Homological
Algebra* (1994), Construction 6.1.14, pp. 160--166 (FC05-C06-U016).

The resolution-level tensor-total construction and homology descent are in
`GroupCohomologyCrossProductCore`; chosen resolution data and the individual
comparison morphisms are cached in `GroupCohomologyCrossProductTransport`, and
the source-side comparison composite in `GroupCohomologyCrossProductComparison`.
This module contains only the final comparison back to group cohomology.
-/

@[expose] public section

noncomputable section

namespace LeanCategories.Homological

open CategoryTheory
variable (G : Type) [Group G]
variable (H : Type) [Group H]

attribute [-instance] Int.instRing Int.instSemiring Int.instCommSemiring Int.instAddCommGroup

namespace GroupCohomologyCrossProduct

variable (X : GroupCohomologyCrossProduct G H)

/-- The constructed cross product transported through the canonical
resolution comparisons, as a morphism in `ModuleCat ℤ`. -/
noncomputable def map (p q : ℕ) :=
  ModuleCat.ofHom <|
    (targetComparisonInv G H X (p + q)).hom.comp
      (sourceToResolutionMap G H X p q).hom

@[simp]
lemma map_groupCohomologyIso_hom (p q : ℕ) :
    map G H X p q ≫
        (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
          X.tensorResolution.toProjectiveResolution).hom =
      sourceComparison G H X p q ≫ resolutionMap G H X p q := by
  have h : targetComparisonInv G H X (p + q) ≫
      (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
        X.tensorResolution.toProjectiveResolution).hom = 𝟙 _ := by
    change resolutionComparisonInv (G × H)
      X.tensorResolution.toProjectiveResolution (p + q) ≫
        (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
          X.tensorResolution.toProjectiveResolution).hom = 𝟙 _
    rw [resolutionComparisonInv_def]
    exact groupCohomologyResolutionComparisonInv_comp_hom (G × H)
      X.tensorResolution.toProjectiveResolution (p + q)
  have hmap0 : map G H X p q =
      ModuleCat.ofHom
        ((targetComparisonInv G H X (p + q)).hom.comp
          (sourceToResolutionMap G H X p q).hom) := rfl
  have hmap1 : ModuleCat.ofHom
        ((targetComparisonInv G H X (p + q)).hom.comp
          (sourceToResolutionMap G H X p q).hom) =
      ModuleCat.ofHom (sourceToResolutionMap G H X p q).hom ≫
        ModuleCat.ofHom (targetComparisonInv G H X (p + q)).hom :=
    ModuleCat.ofHom_comp (sourceToResolutionMap G H X p q).hom
      (targetComparisonInv G H X (p + q)).hom
  have hsrc : ModuleCat.ofHom (sourceToResolutionMap G H X p q).hom =
      sourceToResolutionMap G H X p q :=
    ModuleCat.ofHom_hom (sourceToResolutionMap G H X p q)
  have htgt : ModuleCat.ofHom (targetComparisonInv G H X (p + q)).hom =
      targetComparisonInv G H X (p + q) :=
    ModuleCat.ofHom_hom (targetComparisonInv G H X (p + q))
  have hmap2 : ModuleCat.ofHom (sourceToResolutionMap G H X p q).hom ≫
        ModuleCat.ofHom (targetComparisonInv G H X (p + q)).hom =
      sourceToResolutionMap G H X p q ≫
        ModuleCat.ofHom (targetComparisonInv G H X (p + q)).hom :=
    congrArg (fun f =>
      f ≫ ModuleCat.ofHom (targetComparisonInv G H X (p + q)).hom) hsrc
  have hmap3 : sourceToResolutionMap G H X p q ≫
        ModuleCat.ofHom (targetComparisonInv G H X (p + q)).hom =
      sourceToResolutionMap G H X p q ≫ targetComparisonInv G H X (p + q) :=
    congrArg (fun g => sourceToResolutionMap G H X p q ≫ g) htgt
  have hmap : map G H X p q =
      sourceToResolutionMap G H X p q ≫ targetComparisonInv G H X (p + q) :=
    hmap0.trans (hmap1.trans (hmap2.trans hmap3))
  have hmain0 : map G H X p q ≫
        (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
          X.tensorResolution.toProjectiveResolution).hom =
      (sourceToResolutionMap G H X p q ≫ targetComparisonInv G H X (p + q)) ≫
        (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
          X.tensorResolution.toProjectiveResolution).hom :=
    congrArg (fun f => f ≫
      (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
        X.tensorResolution.toProjectiveResolution).hom) hmap
  have hstep : (sourceToResolutionMap G H X p q ≫
        targetComparisonInv G H X (p + q)) ≫
        (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
          X.tensorResolution.toProjectiveResolution).hom =
      sourceToResolutionMap G H X p q :=
    (Category.assoc (sourceToResolutionMap G H X p q)
        (targetComparisonInv G H X (p + q))
        (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
          X.tensorResolution.toProjectiveResolution).hom).trans
      ((congrArg (fun g => sourceToResolutionMap G H X p q ≫ g) h).trans
        (Category.comp_id (sourceToResolutionMap G H X p q)))
  have hsrc_def : sourceToResolutionMap G H X p q =
      sourceComparison G H X p q ≫ resolutionMap G H X p q := rfl
  exact hmain0.trans (hstep.trans hsrc_def)

@[simp]
lemma map_groupCohomologyIso_hom_assoc (p q : ℕ) {Z : ModuleCat ℤ}
    (h : X.cochainsGH.homology (p + q) ⟶ Z) :
    map G H X p q ≫
        (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
          X.tensorResolution.toProjectiveResolution).hom ≫ h =
      sourceComparison G H X p q ≫ resolutionMap G H X p q ≫ h := by
  have hbase : map G H X p q ≫
        (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
          X.tensorResolution.toProjectiveResolution).hom =
      sourceComparison G H X p q ≫ resolutionMap G H X p q :=
    map_groupCohomologyIso_hom G H X p q
  have e1 : (map G H X p q ≫
        (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
          X.tensorResolution.toProjectiveResolution).hom) ≫ h =
      (sourceComparison G H X p q ≫ resolutionMap G H X p q) ≫ h :=
    congrArg (fun f => f ≫ h) hbase
  exact (Category.assoc (map G H X p q)
      (groupCohomologyIso (Rep.trivial ℤ (G × H) ℤ) (p + q)
        X.tensorResolution.toProjectiveResolution).hom h).symm.trans
    (e1.trans (Category.assoc (sourceComparison G H X p q)
      (resolutionMap G H X p q) h))

end GroupCohomologyCrossProduct

end LeanCategories.Homological
