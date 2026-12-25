module

public import LeanCategories.Modules.RegularSection.Basic

@[expose] public section

/-!
# A ring as a module over itself

Over the ring with two elements, the module over the scalars and the module over the algebra
itself are not naturally isomorphic. This theorem is the separation of the row that will replace
the open pair.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Algebra

/-- Over the ring with two elements, the module over the scalars and the module over the algebra
itself are not naturally isomorphic. This theorem is the separation of the row that will replace the
open pair. -/
theorem algebra_module_routes_not_iso :
    IsEmpty (algebraModuleOverScalars (CommRingCat.of (ZMod 2)) ≅
      algebraModuleOverItself (CommRingCat.of (ZMod 2))) := by
  refine ⟨fun e => ?_⟩
  set R := CommRingCat.of (ZMod 2) with hR
  have i := ModulesOverRings.ring.mapIso (e.app (powerAlgebra R 2))
  have hL : ModulesOverRings.ring.obj ((algebraModuleOverScalars R).obj (powerAlgebra R 2)) =
      (forget₂ CommRingCat RingCat).obj R := rfl
  have hE : ModulesOverRings.ring.obj ((algebraModuleOverItself R).obj (powerAlgebra R 2)) =
      (forget₂ CommRingCat RingCat).obj (powerRing R 2) := powerAlgebra_toRing R 2
  rw [hL, hE] at i
  have e' : ZMod 2 ≃ (Fin 2 → ZMod 2) := (Iso.ringCatIsoToRingEquiv i).toEquiv
  have hcard : Fintype.card (ZMod 2) = Fintype.card (Fin 2 → ZMod 2) :=
    Fintype.card_congr e'
  have h2 : Fintype.card (ZMod 2) = 2 := by decide
  have h4 : Fintype.card (Fin 2 → ZMod 2) = 4 := by decide
  rw [h2, h4] at hcard
  omega

end LeanCategories.Modules
