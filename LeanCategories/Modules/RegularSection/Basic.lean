module

public import LeanCategories.Modules.Total
public import LeanCategories.Algebra.RouteAnswers.Basic
public import LeanCategories.Algebra.PowerRing.Basic

@[expose] public section

/-!
# A ring as a module over itself

The definitions, without the statements about them.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Algebra

/-- A ring as a left module over itself; a ring homomorphism is semilinear along itself. -/
noncomputable def regularSection : RingCat.{0} ⥤ ModulesOverRings.{0, 0} where
  obj R := (ModulesOverRings.fibreInclusion R).obj (ModuleCat.of R R)
  map {R S} f := ⟨f, ModuleCat.ofHom (Y := (ModuleCat.restrictScalars f.hom).obj (ModuleCat.of S S))
    { toFun := fun x => f.hom x
      map_add' := map_add f.hom
      map_smul' := map_mul f.hom }⟩

/-- The additive group of the ring as a module over itself is the additive group of the ring. -/
noncomputable def regularSectionAdditive :
    regularSection ⋙ ModulesOverRings.additiveGroup ≅ ringsAdditive := NatIso.ofComponents (fun _ =>
        Iso.refl _) (fun _ => rfl)

/-- An algebra as a module over its scalars. -/
noncomputable abbrev algebraModuleOverScalars (R : CommRingCat.{0}) : AlgCat.{0} R ⥤
    ModulesOverRings.{0, 0} :=
  algebrasToModule R ⋙ ModulesOverRings.fibreInclusion _

/-- An algebra as a module over its own ring. -/
noncomputable abbrev algebraModuleOverItself (R : CommRingCat.{0}) : AlgCat.{0} R ⥤
    ModulesOverRings.{0, 0} :=
  algebrasToRing R ⋙ regularSection

end LeanCategories.Modules
