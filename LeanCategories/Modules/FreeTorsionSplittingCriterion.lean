/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Modules.FreeTorsionSplitting
public import LeanCategories.Modules.TorsionComplement

@[expose] public section

/-!
# The criterion for a splitting into a free and a torsion part
-/

open CategoryTheory

namespace LeanCategories.Modules

universe w u

/-- A module has a free torsion splitting exactly when its quotient by the torsion submodule is
free of finite rank. -/
theorem hasFreeTorsionSplitting_iff (R : Type u) [CommRing R] [IsDomain R] (M : ModuleCat.{w} R) :
    HasFreeTorsionSplitting R M ↔
      Module.Free R (M ⧸ Submodule.torsion R M) ∧ Module.Finite R (M ⧸ Submodule.torsion R M) := by
  constructor
  · intro h
    rw [hasFreeTorsionSplitting_iff_nonempty] at h
    obtain ⟨X, ⟨e⟩⟩ := h
    have : Module.Free R X.F := X.free_F
    have : Module.Finite R X.F := X.finite_F
    have hT : Module.IsTorsion R X.T := X.isTorsion_T
    obtain ⟨q⟩ := nonempty_quotient_torsion_linearEquiv hT (X.φ.trans e.toLinearEquiv)
    exact ⟨Module.Free.of_equiv q.symm, Module.Finite.equiv q.symm⟩
  · rintro ⟨hfree, hfin⟩
    let : Module.Free R (M ⧸ Submodule.torsion R M) := hfree
    obtain ⟨φ⟩ := nonempty_prod_torsion_linearEquiv R M
    let X : CertifiedModule.{w} R :=
      { M := M
        F := ModuleCat.of R (M ⧸ Submodule.torsion R M)
        T := ModuleCat.of R (Submodule.torsion R M)
        free_F := hfree
        finite_F := hfin
        isTorsion_T := Submodule.torsion_isTorsion
        φ := φ }
    rw [hasFreeTorsionSplitting_iff_nonempty]
    exact ⟨X, ⟨Iso.refl M⟩⟩

end LeanCategories.Modules
