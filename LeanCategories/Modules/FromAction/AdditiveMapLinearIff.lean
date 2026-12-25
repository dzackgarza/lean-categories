module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

An additive map between modules is linear exactly when it commutes with the scalars.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- An additive map between modules is linear exactly when it commutes with the scalars. -/
theorem additive_map_linear_iff {R : Type} [Ring R] {M N : ModuleCat.{0} R} (f : M →+ N) :
    (∃ g : M ⟶ N, ∀ m, g m = f m) ↔ ∀ (r : R) (m : M), f (r • m) = r • f m := by
  constructor
  · rintro ⟨g, hg⟩ r m
    rw [← hg (r • m), ← hg m]
    exact g.hom.map_smul r m
  · intro h
    exact ⟨ModuleCat.ofHom { toFun := f, map_add' := f.map_add, map_smul' := h }, fun _ => rfl⟩

end LeanCategories.Modules
