
module

public import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
public import LeanCategories.Algebra.Module.LocalizedModule.DirectSum
public import LeanCategories.AlgebraicGeometry.Modules.GradedAlgebra.Sections
public import LeanCategories.AlgebraicGeometry.Modules.Localization



public section

open CategoryTheory Opposite DirectSum AlgebraicGeometry Scheme.AffineZariskiSite

namespace LeanCategories

universe u

noncomputable section

variable {X : Scheme.{u}} (A : CommMon (GradedObject ℕ X.Modules))


private lemma smul_gradedSections_basicOpen {U : X.Opens} (f r : Γ(X, U))
    (z : ⨁ n, Γ(A.X n, X.basicOpen f)) :
    r • z = A.restrictGradedSections (homOfLE (X.basicOpen_le f))
      (algebraMap Γ(X, U) (⨁ n, Γ(A.X n, U)) r) * z := by
  rw [CommMon.restrictGradedSections_algebraMap, ← Algebra.smul_def]
  ext n
  rw [DirectSum.smul_apply, DirectSum.smul_apply]
  exact (algebraMap_smul Γ(X, X.basicOpen f) r (z n)).symm


theorem _root_.CategoryTheory.CommMon.isLocalization_gradedSections_basicOpen
    [∀ n, (A.X n).IsQuasicoherent] {U : X.Opens} (hU : IsAffineOpen U) (f : Γ(X, U)) :
    letI := (A.restrictGradedSections (homOfLE (X.basicOpen_le f))).toAlgebra
    IsLocalization.Away (algebraMap Γ(X, U) (⨁ n, Γ(A.X n, U)) f)
      (⨁ n, Γ(A.X n, X.basicOpen f)) := by
  let := (A.restrictGradedSections (homOfLE (X.basicOpen_le f))).toAlgebra
  let φ := DirectSum.lmap fun n ↦ (A.X n).basicOpenRestrict f
  have := fun n ↦ (A.X n).isLocalizedModule_basicOpenRestrict hU f
  have hφ (x : ⨁ n, Γ(A.X n, U)) :
      φ x = algebraMap (⨁ n, Γ(A.X n, U)) (⨁ n, Γ(A.X n, X.basicOpen f)) x := by
    ext n
    rw [DirectSum.lmap_apply, Scheme.Modules.basicOpenRestrict_apply,
      RingHom.algebraMap_toAlgebra, CommMon.restrictGradedSections_apply]
  refine (isLocalization_iff _ _).mpr ⟨?_, fun z ↦ ?_, fun {x y} h ↦ ?_⟩
  · rintro ⟨_, k, rfl⟩
    rw [map_pow, RingHom.algebraMap_toAlgebra, CommMon.restrictGradedSections_algebraMap]
    exact ((X.toRingedSpace.isUnit_res_basicOpen f).map _).pow k
  · obtain ⟨⟨x, _, k, rfl⟩, hx⟩ := IsLocalizedModule.surj (Submonoid.powers f) φ z
    refine ⟨⟨x, ⟨_, k, rfl⟩⟩, ?_⟩
    dsimp only at hx ⊢
    rw [Submonoid.smul_def, smul_gradedSections_basicOpen, hφ, map_pow] at hx
    rw [mul_comm, ← hx, RingHom.algebraMap_toAlgebra]
  · obtain ⟨⟨_, k, rfl⟩, hc⟩ := IsLocalizedModule.exists_of_eq (S := Submonoid.powers f)
      (f := φ) ((hφ x).trans (h.trans (hφ y).symm))
    refine ⟨⟨_, k, rfl⟩, ?_⟩
    rw [Submonoid.smul_def, Submonoid.smul_def, Algebra.smul_def, Algebra.smul_def] at hc
    dsimp only
    rwa [← map_pow]

section BaseChange

variable {U : X.Opens} (f : Γ(X, U))


abbrev _root_.CategoryTheory.CommMon.algebraGradedSectionsBasicOpen :
    Algebra Γ(X, U) (⨁ n, Γ(A.X n, X.basicOpen f)) :=
  Algebra.ofModule
    (fun r x y ↦ by rw [← algebraMap_smul Γ(X, X.basicOpen f) r, ← algebraMap_smul
      Γ(X, X.basicOpen f) r, smul_mul_assoc])
    (fun r x y ↦ by rw [← algebraMap_smul Γ(X, X.basicOpen f) r, ← algebraMap_smul
      Γ(X, X.basicOpen f) r, mul_smul_comm])


theorem _root_.CategoryTheory.CommMon.restrictGradedSections_algebraMap_basicOpen (r : Γ(X, U)) :
    let := A.algebraGradedSectionsBasicOpen f
    A.restrictGradedSectionsGradedHom (homOfLE (X.basicOpen_le f))
        (algebraMap Γ(X, U) (⨁ n, Γ(A.X n, U)) r) =
      algebraMap Γ(X, U) (⨁ n, Γ(A.X n, X.basicOpen f)) r := by
  intro
  rw [CommMon.restrictGradedSectionsGradedHom_apply, CommMon.restrictGradedSections_algebraMap,
    Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
  exact algebraMap_smul Γ(X, X.basicOpen f) r (1 : ⨁ n, Γ(A.X n, X.basicOpen f))


theorem _root_.CategoryTheory.CommMon.isBaseChange_restrictGradedSections
    [∀ n, (A.X n).IsQuasicoherent] (hU : IsAffineOpen U) :
    let := A.algebraGradedSectionsBasicOpen f
    IsBaseChange Γ(X, X.basicOpen f)
      ({ (A.restrictGradedSectionsGradedHom (homOfLE (X.basicOpen_le f))).toRingHom with
        commutes' := A.restrictGradedSections_algebraMap_basicOpen f } :
        (⨁ n, Γ(A.X n, U)) →ₐ[Γ(X, U)] (⨁ n, Γ(A.X n, X.basicOpen f))).toLinearMap := by
  intro
  let := (A.restrictGradedSections (homOfLE (X.basicOpen_le f))).toAlgebra
  have := IsScalarTower.of_algebraMap_eq (R := Γ(X, U)) (S := ⨁ n, Γ(A.X n, U))
    (A := ⨁ n, Γ(A.X n, X.basicOpen f)) fun r ↦
      ((A.restrictGradedSectionsGradedHom_apply _ _).symm.trans
        (A.restrictGradedSections_algebraMap_basicOpen f r)).symm
  have : IsLocalization.Away f Γ(X, X.basicOpen f) := hU.isLocalization_basicOpen f
  have hloc := A.isLocalization_gradedSections_basicOpen hU f
  have : IsLocalization (Algebra.algebraMapSubmonoid (⨁ n, Γ(A.X n, U)) (Submonoid.powers f))
      (⨁ n, Γ(A.X n, X.basicOpen f)) := by
    rwa [Algebra.algebraMapSubmonoid, Submonoid.map_powers]
  have key : IsBaseChange Γ(X, X.basicOpen f) (IsScalarTower.toAlgHom Γ(X, U)
      (⨁ n, Γ(A.X n, U)) (⨁ n, Γ(A.X n, X.basicOpen f))).toLinearMap :=
    (isLocalizedModule_iff_isBaseChange (Submonoid.powers f) Γ(X, X.basicOpen f) _).mp
      ((isLocalizedModule_iff_isLocalization (S := Submonoid.powers f)).mpr inferInstance)
  convert key using 1
  exact LinearMap.ext fun x ↦ A.restrictGradedSectionsGradedHom_apply _ x

end BaseChange


theorem _root_.CategoryTheory.CommMon.coequifibered_toGradedSectionsPresheaf
    [∀ n, (A.X n).IsQuasicoherent] :
    ((toOpensFunctor X).op.whiskerLeft A.toGradedSectionsPresheaf).Coequifibered := by
  apply coequifibered_iff_forall_isLocalizationAway.mpr
  intro U f
  rw [Functor.whiskerLeft_app, CommMon.toGradedSectionsPresheaf_app]
  exact A.isLocalization_gradedSections_basicOpen U.2 f

end

end LeanCategories
