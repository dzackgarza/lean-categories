module

public import LeanCategories.Modules.FrameComparison.Basic
public import LeanCategories.Modules.FrameComparison.BasedCarrierBasedVec

@[expose] public section

/-!
# The coordinate bijection of a module with a chosen basis

A linear map changes the coordinates in general: v ↦ 2v on ℤ¹ at v = 1.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- A linear map changes the coordinates in general: v ↦ 2v on ℤ¹ at v = 1. -/
theorem basedCarrier_not_natural :
    ∃ (f : (Coord.fromBasedModule ℤ (Fin 1)).obj (basedVec ℤ 1) ⟶
        (Coord.fromBasedModule ℤ (Fin 1)).obj (basedVec ℤ 1))
      (v : ((Coord.fromBasedModule ℤ (Fin 1)).obj (basedVec ℤ 1)).carrierObj),
      basedCarrier _ ((Coord.forget ℤ (Fin 1)).map f v) ≠ basedCarrier _ v := by
  refine ⟨ModuleCat.ofHom ((2 : ℤ) • LinearMap.id), fun _ => 1, ?_⟩
  have hcoord (w : ((Coord.fromBasedModule ℤ (Fin 1)).obj (basedVec ℤ 1)).carrierObj) :
      basedCarrier _ w = w := by
    exact congrArg (fun e => e w) (basedCarrier_basedVec ℤ 1)
  intro h
  have hv : (ModuleCat.ofHom ((2 : ℤ) • LinearMap.id) :
      (ModuleCat.of ℤ (Fin 1 → ℤ)) ⟶ (ModuleCat.of ℤ (Fin 1 → ℤ)))
      (fun _ : Fin 1 => (1 : ℤ)) = (fun _ => 1) :=
    (hcoord _).symm.trans (h.trans (hcoord _))
  have h0 : (2 : ℤ) = 1 := by
    simpa using congrFun hv 0
  norm_num at h0

end LeanCategories.Modules
