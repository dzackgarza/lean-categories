/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Prod

@[expose] public section

/-!
# The torsion submodule of a product of a free and a torsion module

Let `R` be an integral domain and `M` an `R`-module. If `M` modulo torsion is projective, `M` is
isomorphic to the product of this quotient and the torsion submodule. If `M ≃ F × T` with `F`
torsion-free and `T` torsion, then `T` corresponds to the torsion submodule and `F` to the
quotient.
-/

namespace LeanCategories.Modules

universe u v w x

variable (R : Type u) [CommRing R] (M : Type w) [AddCommGroup M] [Module R M]

/-- If the quotient of `M` by its torsion submodule is projective, `M` splits. The ring may have
zero divisors. -/
theorem nonempty_prod_torsion_linearEquiv [Module.Projective R (M ⧸ Submodule.torsion R M)] :
    Nonempty (((M ⧸ Submodule.torsion R M) × Submodule.torsion R M) ≃ₗ[R] M) := by
  let p := Submodule.torsion R M
  obtain ⟨s, hs⟩ := Module.projective_lifting_property (P := M ⧸ p) p.mkQ
    (LinearMap.id : (M ⧸ p) →ₗ[R] (M ⧸ p)) p.mkQ_surjective
  have hsq : ∀ q : M ⧸ p, p.mkQ (s q) = q := fun q => by
    simpa using LinearMap.congr_fun hs q
  refine ⟨LinearEquiv.ofBijective (LinearMap.coprod s p.subtype) ⟨?_, ?_⟩⟩
  · rintro ⟨q, t⟩ ⟨q', t'⟩ h
    simp only [LinearMap.coprod_apply, Submodule.subtype_apply] at h
    have hq : q = q' := by
      have hmk : p.mkQ (s q + (t : M)) = p.mkQ (s q' + (t' : M)) := congrArg p.mkQ h
      have ht0 : p.mkQ (t : M) = 0 := by
        change Submodule.Quotient.mk (t : M) = 0
        rw [Submodule.Quotient.mk_eq_zero]
        exact t.property
      have ht'0 : p.mkQ (t' : M) = 0 := by
        change Submodule.Quotient.mk (t' : M) = 0
        rw [Submodule.Quotient.mk_eq_zero]
        exact t'.property
      rw [map_add, map_add, hsq q, hsq q', ht0, ht'0, add_zero, add_zero] at hmk
      exact hmk
    subst hq
    have ht : t = t' := Subtype.ext (add_left_cancel h)
    subst ht
    rfl
  · intro m
    refine ⟨(p.mkQ m, ⟨m - s (p.mkQ m), ?_⟩), ?_⟩
    · have hmk : p.mkQ (m - s (p.mkQ m)) = 0 := by
        rw [map_sub, hsq, sub_self]
      change Submodule.Quotient.mk (m - s (p.mkQ m)) = 0 at hmk
      rwa [Submodule.Quotient.mk_eq_zero] at hmk
    · simp only [LinearMap.coprod_apply, Submodule.subtype_apply]
      abel

variable {R M} [IsDomain R]

/-- The torsion submodule is the image of `T`. -/
theorem torsion_eq_range_inr {F : Type v} {T : Type x} [AddCommGroup F] [Module R F]
    [Module.IsTorsionFree R F] [AddCommGroup T] [Module R T] (hT : Module.IsTorsion R T)
    (e : (F × T) ≃ₗ[R] M) :
    Submodule.torsion R M = LinearMap.range (e.toLinearMap ∘ₗ LinearMap.inr R F T) := by
  ext x
  constructor
  · intro hx
    rw [Submodule.mem_torsion_iff] at hx
    obtain ⟨a, ha⟩ := hx
    let y := e.symm x
    have hxy : e y = x := e.apply_symm_apply x
    have hsmul : (a : R) • y = 0 := by
      apply e.injective
      rw [map_zero]
      have h1 : (a : R) • e y = 0 := by
        rw [hxy]
        simpa [Submonoid.smul_def] using ha
      change e.toLinearMap ((a : R) • y) = 0
      rw [e.toLinearMap.map_smul]
      exact h1
    have hf : y.1 = 0 := by
      have h1 : (a : R) • y.1 = 0 := by
        simpa using congrArg Prod.fst hsmul
      rcases (smul_eq_zero.mp h1) with h | h
      · exact absurd h (nonZeroDivisors.coe_ne_zero a)
      · exact h
    refine ⟨y.2, ?_⟩
    have hy : y = (0, y.2) := by ext <;> simp [hf]
    simp only [LinearMap.comp_apply, LinearMap.inr_apply, LinearEquiv.coe_toLinearMap]
    rw [← hy, hxy]
  · rintro ⟨t, rfl⟩
    rw [Submodule.mem_torsion_iff]
    obtain ⟨a, ha⟩ := hT (x := t)
    refine ⟨a, ?_⟩
    rw [Submonoid.smul_def]
    simp only [LinearMap.comp_apply, LinearMap.inr_apply, LinearEquiv.coe_toLinearMap]
    have ha' : (a : R) • t = 0 := by simpa [Submonoid.smul_def] using ha
    have hEq : (a : R) • ((0 : F), t) = 0 := by
      ext <;> simp [ha']
    have hsmul : e.toLinearMap ((a : R) • ((0 : F), t)) = 0 := by
      rw [hEq, map_zero]
    rw [e.toLinearMap.map_smul] at hsmul
    exact hsmul

/-- The quotient by the torsion submodule is isomorphic to `F`. -/
theorem nonempty_quotient_torsion_linearEquiv {F : Type v} {T : Type x} [AddCommGroup F]
    [Module R F] [Module.IsTorsionFree R F] [AddCommGroup T] [Module R T]
    (hT : Module.IsTorsion R T) (e : (F × T) ≃ₗ[R] M) :
    Nonempty ((M ⧸ Submodule.torsion R M) ≃ₗ[R] F) := by
  let g : M →ₗ[R] F := LinearMap.fst R F T ∘ₗ e.symm.toLinearMap
  have hg : Function.Surjective g := by
    intro f
    refine ⟨e (f, 0), ?_⟩
    simp [g, LinearMap.comp_apply]
  have hker : LinearMap.ker g = Submodule.torsion R M := by
    rw [torsion_eq_range_inr hT e]
    ext m
    constructor
    · intro hm
      have hfirst : (e.symm m).1 = 0 := by
        simpa [g, LinearMap.comp_apply] using hm
      have hpair : e.symm m = (0, (e.symm m).2) := by ext <;> simp [hfirst]
      refine ⟨(e.symm m).2, ?_⟩
      simp only [LinearMap.comp_apply, LinearMap.inr_apply, LinearEquiv.coe_toLinearMap]
      rw [← hpair]
      exact e.apply_symm_apply m
    · rintro ⟨t, rfl⟩
      simp [g, LinearMap.comp_apply]
  exact ⟨(Submodule.quotEquivOfEq (p := Submodule.torsion R M)
      (p' := LinearMap.ker g) hker.symm).trans (g.quotKerEquivOfSurjective hg)⟩

end LeanCategories.Modules
