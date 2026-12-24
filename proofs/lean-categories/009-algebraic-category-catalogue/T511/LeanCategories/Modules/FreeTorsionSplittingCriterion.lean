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
      Module.Free R (M ⧸ Submodule.torsion R M) ∧ Module.Finite R (M ⧸ Submodule.torsion R M) := by --[
  constructor
  · rintro ⟨X, ⟨e⟩⟩
    have := X.free_F
    have := X.finite_F
    obtain ⟨f⟩ := nonempty_quotient_torsion_linearEquiv X.isTorsion_T
      (X.φ.trans e.toLinearEquiv)
    exact ⟨Module.Free.of_equiv f.symm, Module.Finite.equiv f.symm⟩
  · rintro ⟨h1, h2⟩
    obtain ⟨f⟩ := nonempty_prod_torsion_linearEquiv R M
    exact ⟨{ M := M
             F := ModuleCat.of R (M ⧸ Submodule.torsion R M)
             T := ModuleCat.of R (Submodule.torsion R M)
             free_F := h1
             finite_F := h2
             isTorsion_T := Submodule.torsion_isTorsion
             φ := f }, ⟨Iso.refl _⟩⟩
--]

end LeanCategories.Modules
