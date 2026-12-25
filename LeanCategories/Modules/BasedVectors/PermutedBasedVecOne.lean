module

public import LeanCategories.Modules.BasedVectors.Basic

@[expose] public section

/-!
# The standard and the permuted basis of Rⁿ

The identity permutation gives the standard basis.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The identity permutation gives the standard basis. -/
theorem permutedBasedVec_one (R : Type) [Ring R] (n : ℕ) :
    permutedBasedVec R n 1 = basedVec R n := by
  have h : ((Finsupp.domLCongr (1 : Equiv.Perm (Fin n))).trans
      (Finsupp.linearEquivFunOnFinite R R (Fin n))).toModuleIso.hom =
      (Finsupp.linearEquivFunOnFinite R R (Fin n)).toModuleIso.hom := by
    rw [show (1 : Equiv.Perm (Fin n)) = Equiv.refl (Fin n) from rfl, Finsupp.domLCongr_refl,
      LinearEquiv.refl_trans]
  refine ObjectProperty.FullSubcategory.ext ?_
  show StructuredArrow.mk (S := StandardFreeModule R (Fin n)) (T := 𝟭 (ModuleCat R))
        ((Finsupp.domLCongr (1 : Equiv.Perm (Fin n))).trans
          (Finsupp.linearEquivFunOnFinite R R (Fin n))).toModuleIso.hom =
    StructuredArrow.mk (S := StandardFreeModule R (Fin n)) (T := 𝟭 (ModuleCat R))
      (Finsupp.linearEquivFunOnFinite R R (Fin n)).toModuleIso.hom
  rw [h]

end LeanCategories.Modules
