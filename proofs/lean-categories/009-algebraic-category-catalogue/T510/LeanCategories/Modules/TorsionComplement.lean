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
    Nonempty (((M ⧸ Submodule.torsion R M) × Submodule.torsion R M) ≃ₗ[R] M) := by --[
  obtain ⟨s, hs⟩ := Module.projective_lifting_property (Submodule.torsion R M).mkQ LinearMap.id
    (Submodule.mkQ_surjective _)
  have hs' : ∀ q, (Submodule.torsion R M).mkQ (s q) = q := LinearMap.congr_fun hs
  refine ⟨LinearEquiv.ofBijective (s.coprod (Submodule.torsion R M).subtype) ⟨?_, fun m => ?_⟩⟩
  · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    rintro ⟨q, t⟩ h
    have h1 : s q + (t : M) = 0 := by simpa using h
    have h2 : q = 0 := by
      have := congrArg (Submodule.torsion R M).mkQ h1
      rwa [map_add, hs',
        (Submodule.mkQ_apply _ _).trans ((Submodule.Quotient.mk_eq_zero _).mpr t.property),
        add_zero, map_zero] at this
    subst h2
    simpa using h1
  · let q := (Submodule.torsion R M).mkQ m
    have h : m - s q ∈ Submodule.torsion R M := by
      have : (Submodule.torsion R M).mkQ (m - s q) = 0 := by rw [map_sub, hs', sub_self]
      exact (Submodule.Quotient.mk_eq_zero _).mp this
    exact ⟨(q, ⟨m - s q, h⟩), by simp⟩
--]

variable {R M} [IsDomain R]

/-- The torsion submodule is the image of `T`. -/
theorem torsion_eq_range_inr {F : Type v} {T : Type x} [AddCommGroup F] [Module R F]
    [Module.IsTorsionFree R F] [AddCommGroup T] [Module R T] (hT : Module.IsTorsion R T)
    (e : (F × T) ≃ₗ[R] M) :
    Submodule.torsion R M = LinearMap.range (e.toLinearMap ∘ₗ LinearMap.inr R F T) := by --[
  ext m
  rw [Submodule.mem_torsion_iff]
  constructor
  · rintro ⟨a, ha⟩
    refine ⟨(e.symm m).2, ?_⟩
    have h1 : a • (e.symm m) = 0 := by
      have := congrArg e.symm ha
      simpa [Submonoid.smul_def] using this
    have h2 : (a : R) • (e.symm m).1 = 0 := congrArg Prod.fst h1
    have h3 : (e.symm m).1 = 0 :=
      (smul_eq_zero.mp h2).resolve_left (nonZeroDivisors.coe_ne_zero a)
    have h4 : ((0 : F), (e.symm m).2) = e.symm m := Prod.ext h3.symm rfl
    simp [h4]
  · rintro ⟨t, rfl⟩
    obtain ⟨a, ha⟩ := @hT t
    refine ⟨a, ?_⟩
    have h1 : a • ((0 : F), t) = 0 := Prod.ext (smul_zero _) ha
    change (a : R) • e (0, t) = 0
    rw [← map_smul]
    exact (congrArg e h1).trans (map_zero e)
--]

/-- The quotient by the torsion submodule is isomorphic to `F`. -/
theorem nonempty_quotient_torsion_linearEquiv {F : Type v} {T : Type x} [AddCommGroup F]
    [Module R F] [Module.IsTorsionFree R F] [AddCommGroup T] [Module R T]
    (hT : Module.IsTorsion R T) (e : (F × T) ≃ₗ[R] M) :
    Nonempty ((M ⧸ Submodule.torsion R M) ≃ₗ[R] F) := by --[
  have h : Submodule.torsion R M = LinearMap.ker (LinearMap.fst R F T ∘ₗ e.symm.toLinearMap) := by
    rw [torsion_eq_range_inr hT e]
    ext m
    constructor
    · rintro ⟨t, rfl⟩
      simp
    · intro hm
      exact ⟨(e.symm m).2, by
        have : ((0 : F), (e.symm m).2) = e.symm m := Prod.ext (LinearMap.mem_ker.mp hm).symm rfl
        simp [this]⟩
  exact ⟨(Submodule.quotEquivOfEq _ _ h).trans (LinearMap.quotKerEquivOfSurjective _
    ((LinearMap.fst_surjective (R := R) (M := F) (M₂ := T)).comp e.symm.surjective))⟩
--]

end LeanCategories.Modules
