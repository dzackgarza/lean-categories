module

public import LeanCategories.AlgebraicGeometry.ProjectiveSpectrum.Basic
public import LeanCategories.RingTheory.GradedAlgebra.HomogeneousLocalization.BaseChange
public import Mathlib.AlgebraicGeometry.Pullbacks

public section

open CategoryTheory CategoryTheory.Limits HomogeneousLocalization
open scoped TensorProduct
open LeanCategories.GradedAlgebra

namespace AlgebraicGeometry.Proj

universe u

variable {R A : Type u} [CommRing R] [CommRing A] [Algebra R A]
  (𝒜 : ℕ → Submodule R A) [GradedAlgebra 𝒜]

@[expose]
noncomputable def toSpecCoeff : Proj 𝒜 ⟶ Spec (.of R) :=
  toSpecZero 𝒜 ≫ Spec.map (CommRingCat.ofHom (algebraMap R (𝒜 0)))

theorem toSpecCoeff_def :
    toSpecCoeff 𝒜 = toSpecZero 𝒜 ≫
      Spec.map (CommRingCat.ofHom (algebraMap R (𝒜 0))) := (rfl)

theorem val_toSpecCoeff_appTop_apply (r : R) (x : (⊤ : (Proj 𝒜).Opens)) :
    (((toSpecCoeff 𝒜).appTop ((Scheme.ΓSpecIso (.of R)).inv r)).1 x).val =
      Localization.mk (algebraMap R A r) 1 := by
  rw [toSpecCoeff_def, Scheme.Hom.comp_appTop, ← ConcreteCategory.comp_apply, ← Category.assoc,
    ← Scheme.ΓSpecIso_inv_naturality]
  exact (val_toSpecZero_appTop_apply (algebraMap R (𝒜 0) r) x).trans
    (congrArg (Localization.mk · 1) (SetLike.GradeZero.coe_algebraMap 𝒜 r))

theorem val_appLE_apply {X : Scheme.{u}} {U : X.Opens} (hU : IsAffineOpen U) {B : Type u}
    [CommRing B] [Algebra Γ(X, U) B] (ℬ : ℕ → Submodule Γ(X, U) B) [GradedAlgebra ℬ]
    (g : Proj ℬ ⟶ X) (hg : g = toSpecCoeff ℬ ≫ hU.fromSpec) {V : (Proj ℬ).Opens}
    (e : V ≤ g ⁻¹ᵁ U) (r : Γ(X, U)) (x : V) :
    ((g.appLE U V e r).1 x).val = Localization.mk (algebraMap Γ(X, U) B r) 1 := by
  subst hg
  rw [Scheme.Hom.comp_appLE, hU.fromSpec_app_self, Category.assoc]
  erw [Scheme.Hom.map_appLE]
  rw [Scheme.Hom.appLE, ← Category.assoc, ConcreteCategory.comp_apply]
  exact val_toSpecCoeff_appTop_apply ℬ r ⟨x.1, trivial⟩

@[reassoc (attr := simp)]
theorem awayι_toSpecCoeff {f : A} {n : ℕ} (hf : f ∈ 𝒜 n) (hn : 0 < n) :
    awayι 𝒜 f hf hn ≫ toSpecCoeff 𝒜 =
      Spec.map (CommRingCat.ofHom (algebraMap R (Away 𝒜 f))) := by
  rw [toSpecCoeff, awayι_toSpecZero_assoc, ← Spec.map_comp,
    ← CommRingCat.ofHom_comp, ← algebraMap_eq_comp]

@[reassoc]
theorem map_toSpecCoeff {B : Type u} [CommRing B] [Algebra R B] {ℬ : ℕ → Submodule R B}
    [GradedAlgebra ℬ] (f : 𝒜 →+*ᵍ ℬ)
    (hf : HomogeneousIdeal.irrelevant ℬ ≤ (HomogeneousIdeal.irrelevant 𝒜).map f)
    (hR : ∀ r : R, f.gradedZeroRingHom (algebraMap R (𝒜 0) r) = algebraMap R (ℬ 0) r) :
    map f hf ≫ toSpecCoeff 𝒜 = toSpecCoeff ℬ := by
  rw [toSpecCoeff, map_toSpecZero_assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp, toSpecCoeff]
  congr 3
  exact RingHom.ext hR

variable (S : Type u) [CommRing S] [Algebra R S]

@[expose]
noncomputable def baseChangeProjection :
    Proj (fun n ↦ (𝒜 n).baseChange S) ⟶ Proj 𝒜 :=
  map (baseChangeMap S 𝒜) (HomogeneousIdeal.irrelevant_le_map_baseChangeMap S 𝒜)

theorem baseChangeProjection_def :
    baseChangeProjection 𝒜 S = map (baseChangeMap S 𝒜)
      (HomogeneousIdeal.irrelevant_le_map_baseChangeMap S 𝒜) := (rfl)

@[simp]
theorem baseChangeProjection_preimage_basicOpen (f : A) :
    baseChangeProjection 𝒜 S ⁻¹ᵁ basicOpen 𝒜 f =
      basicOpen (fun n ↦ (𝒜 n).baseChange S) (1 ⊗ₜ[R] f) := by
  simp [baseChangeProjection]

@[reassoc (attr := simp)]
theorem awayι_baseChangeProjection {f : A} {n : ℕ} (hf : f ∈ 𝒜 n) (hn : 0 < n) :
    awayι (fun n ↦ (𝒜 n).baseChange S) (1 ⊗ₜ[R] f)
        (Submodule.tmul_mem_baseChange_of_mem 1 hf) hn ≫ baseChangeProjection 𝒜 S =
      Spec.map (CommRingCat.ofHom (Away.baseChangeMap 𝒜 S f)) ≫ awayι 𝒜 f hf hn := by
  rw [baseChangeProjection, Away.baseChangeMap_eq_map]
  convert awayι_comp_map (baseChangeMap S 𝒜)
    (HomogeneousIdeal.irrelevant_le_map_baseChangeMap S 𝒜) hn f hf using 1
  all_goals rfl

@[reassoc (attr := simp)]
theorem baseChangeProjection_toSpecCoeff :
    baseChangeProjection 𝒜 S ≫ toSpecCoeff 𝒜 =
      toSpecCoeff (fun n ↦ (𝒜 n).baseChange S) ≫
        Spec.map (CommRingCat.ofHom (algebraMap R S)) := by
  rw [baseChangeProjection, toSpecCoeff, map_toSpecZero_assoc, toSpecCoeff]
  simp only [Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
  congr 1
  apply congrArg Spec.map
  apply CommRingCat.hom_ext
  apply RingHom.ext
  intro r
  apply Subtype.ext
  change baseChangeMap S 𝒜 (algebraMap R A r) = algebraMap R S r ⊗ₜ[R] (1 : A)
  rw [baseChangeMap_apply, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one,
    TensorProduct.smul_tmul]

theorem isPullback_away_baseChange {f : A} {n : ℕ}
    (hf : f ∈ 𝒜 n) :
    IsPullback (Spec.map (CommRingCat.ofHom (Away.baseChangeMap 𝒜 S f)))
      (Spec.map (CommRingCat.ofHom
        (algebraMap S (Away (fun n ↦ (𝒜 n).baseChange S) (1 ⊗ₜ[R] f)))))
      (Spec.map (CommRingCat.ofHom (algebraMap R (Away 𝒜 f))))
      (Spec.map (CommRingCat.ofHom (algebraMap R S))) := by
  let e := Away.baseChangeEquiv 𝒜 S f hf
  let iso := Scheme.Spec.mapIso e.toRingEquiv.toCommRingCatIso.op ≪≫
    (pullbackSpecIso R S (Away 𝒜 f)).symm ≪≫ pullbackSymmetry _ _
  refine IsPullback.of_iso_pullback ⟨?_⟩ iso ?_ ?_
  · rw [← Spec.map_comp, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
      ← CommRingCat.ofHom_comp]
    apply congrArg Spec.map
    apply CommRingCat.hom_ext
    apply RingHom.ext
    intro r
    exact Away.baseChangeMap_algebraMap 𝒜 S f r
  · simp only [iso, Iso.trans_hom, Iso.symm_hom, Category.assoc,
      pullbackSymmetry_hom_comp_fst, pullbackSpecIso_inv_snd]
    simp only [Functor.mapIso_hom, Iso.op_hom]
    change Spec.map (CommRingCat.ofHom e.toRingHom) ≫ _ = _
    rw [← Spec.map_comp]
    apply congrArg Spec.map
    apply CommRingCat.hom_ext
    apply RingHom.ext
    intro z
    simp [e, Away.baseChangeHom_tmul, Algebra.TensorProduct.includeRight_apply]
  · simp only [iso, Iso.trans_hom, Iso.symm_hom, Category.assoc,
      pullbackSymmetry_hom_comp_snd, pullbackSpecIso_inv_fst']
    simp only [Functor.mapIso_hom, Iso.op_hom]
    change Spec.map (CommRingCat.ofHom e.toRingHom) ≫ _ = _
    rw [← Spec.map_comp]
    apply congrArg Spec.map
    apply CommRingCat.hom_ext
    apply RingHom.ext
    intro r
    exact e.commutes r

theorem isPullback_baseChange :
    IsPullback (baseChangeProjection 𝒜 S)
      (toSpecCoeff (fun n ↦ (𝒜 n).baseChange S))
      (toSpecCoeff 𝒜) (Spec.map (CommRingCat.ofHom (algebraMap R S))) := by
  refine Scheme.isPullback_of_openCover _ _ _ _ (affineOpenCover 𝒜).openCover fun i ↦ ?_
  rcases i with ⟨n, f, hf⟩
  let j := awayι (fun n ↦ (𝒜 n).baseChange S) (1 ⊗ₜ[R] f)
    (Submodule.tmul_mem_baseChange_of_mem 1 hf) n.pos
  have : IsOpenImmersion j := by dsimp [j]; infer_instance
  have hchart : IsPullback (Spec.map (CommRingCat.ofHom (Away.baseChangeMap 𝒜 S f)))
      j (awayι 𝒜 f hf n.pos) (baseChangeProjection 𝒜 S) :=
    IsOpenImmersion.isPullback _ _ _ _ (awayι_baseChangeProjection 𝒜 S hf n.pos)
      (by
        rw [opensRange_awayι]
        dsimp only [j]
        rw [opensRange_awayι]
        exact baseChangeProjection_preimage_basicOpen 𝒜 S f)
  let e := hchart.flip.isoPullback
  have h := (isPullback_away_baseChange 𝒜 S hf).of_iso e (.refl _) (.refl _) (.refl _)
    (fst' := pullback.snd (baseChangeProjection 𝒜 S) (awayι 𝒜 f hf n.pos))
    (snd' := pullback.fst (baseChangeProjection 𝒜 S) (awayι 𝒜 f hf n.pos) ≫
      toSpecCoeff (fun n ↦ (𝒜 n).baseChange S))
    (by simp [e])
    (f' := Spec.map (CommRingCat.ofHom (algebraMap R (Away 𝒜 f))))
    (g' := Spec.map (CommRingCat.ofHom (algebraMap R S)))
    (by simpa only [Category.comp_id, Iso.refl_hom, Category.assoc, e,
      IsPullback.isoPullback_hom_fst_assoc, j] using (awayι_toSpecCoeff
        (fun n ↦ (𝒜 n).baseChange S)
          (Submodule.tmul_mem_baseChange_of_mem 1 hf) n.pos).symm)
    (by simp) (by simp)
  dsimp only [Scheme.Cover.pullbackHom, Precoverage.ZeroHypercover.pullback₁,
    PreZeroHypercover.pullback₁, Scheme.AffineOpenCover.openCover,
    Scheme.AffineCover.cover]
  convert h using 1
  all_goals first | rfl |
    (convert heq_of_eq (awayι_toSpecCoeff 𝒜 hf n.pos) using 1 <;> rfl)

noncomputable def baseChangeIso :
    Proj (fun n ↦ (𝒜 n).baseChange S) ≅
      pullback (toSpecCoeff 𝒜) (Spec.map (CommRingCat.ofHom (algebraMap R S))) :=
  (isPullback_baseChange 𝒜 S).isoPullback

@[reassoc (attr := simp)]
theorem baseChangeIso_hom_fst :
    (baseChangeIso 𝒜 S).hom ≫ pullback.fst _ _ = baseChangeProjection 𝒜 S :=
  (isPullback_baseChange 𝒜 S).isoPullback_hom_fst

@[reassoc (attr := simp)]
theorem baseChangeIso_hom_snd :
    (baseChangeIso 𝒜 S).hom ≫ pullback.snd _ _ =
      toSpecCoeff (fun n ↦ (𝒜 n).baseChange S) :=
  (isPullback_baseChange 𝒜 S).isoPullback_hom_snd

section IsBaseChange

variable {S} {B : Type u} [CommRing B] [Algebra R B] [Algebra S B] [IsScalarTower R S B]
  {ℬ : ℕ → Submodule S B} [GradedAlgebra ℬ] (f : 𝒜 →+*ᵍ ℬ)
  (hfR : ∀ r : R, f (algebraMap R A r) = algebraMap R B r)
  (hf : IsBaseChange S ({ f.toRingHom with commutes' := hfR } : A →ₐ[R] B).toLinearMap)

theorem isPullback_map_of_isBaseChange :
    IsPullback (map f (HomogeneousIdeal.irrelevant_le_map_of_isBaseChange 𝒜 f hfR hf))
      (toSpecCoeff ℬ) (toSpecCoeff 𝒜) (Spec.map (CommRingCat.ofHom (algebraMap R S))) := by
  have hfg := baseChangeLift_baseChangeLiftInv 𝒜 f hfR hf
  have hgf := baseChangeLiftInv_baseChangeLift 𝒜 f hfR hf
  have hmap : map f (HomogeneousIdeal.irrelevant_le_map_of_isBaseChange 𝒜 f hfR hf) =
      (mapIso _ _ hfg hgf).hom ≫ baseChangeProjection 𝒜 S := by
    rw [map_congr (baseChangeLift_comp_baseChangeMap 𝒜 f hfR).symm _
      (HomogeneousIdeal.irrelevant_le_map_comp
        (HomogeneousIdeal.irrelevant_le_map_baseChangeMap S 𝒜)
        (HomogeneousIdeal.irrelevant_le_map_of_surjective _ hfg.surjective)),
      map_comp, mapIso_hom, baseChangeProjection]
  have hcoeff : (mapIso _ _ hfg hgf).hom ≫ toSpecCoeff (fun n ↦ (𝒜 n).baseChange S) =
      toSpecCoeff ℬ := by
    rw [mapIso_hom]
    exact map_toSpecCoeff _ _ _ fun r ↦ Subtype.ext (by
      simp [Algebra.smul_def])
  refine (isPullback_baseChange 𝒜 S).of_iso (mapIso _ _ hfg hgf).symm (.refl _) (.refl _)
    (.refl _) ?_ ?_ ?_ ?_
  · simp [hmap, -mapIso_hom, -mapIso_inv]
  · simp [← hcoeff, -mapIso_hom, -mapIso_inv]
  · simp
  · simp

end IsBaseChange

end AlgebraicGeometry.Proj
