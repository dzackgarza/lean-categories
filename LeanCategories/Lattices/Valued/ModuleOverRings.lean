/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.ValueFibration
public import LeanCategories.Modules.Bilinear.Valued.Subcategories

@[expose] public section

/-!
# The module of a bilinear form over a varying ring

An object of `BilinFormsOverRings` is `(R, M, W, b)` with a commutative ring `R`, two `R`-modules
`M` and `W` and a bilinear map `b : M × M → W`. The projection `values` keeps `(R, W)`. The functor
of this file keeps `(R, M)`. Base change of forms along `R → S` sends `M` to `S ⊗ M`, so the
projections of the fibres to the module form a strong transformation, and the functor is the map of
Grothendieck constructions that it induces.
-/

open CategoryTheory

noncomputable section

namespace LeanCategories.Lattices.Valued

universe u

open LeanCategories.Modules.Bilinear.Valued

/-- The module of the base change of a form is the extension of scalars of its module. -/
theorem baseChangeAlong_comp_carrierProjection {R S : CommRingCat.{u}} (f : R ⟶ S) :
    baseChangeAlong f ⋙ carrierProjection S =
      carrierProjection R ⋙ ModuleCat.extendScalars f.hom := by
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- The projections of forms to their modules, as a strong transformation from base change of forms
to extension of scalars of modules. -/
def moduleProjectionTrans : Pseudofunctor.StrongTrans bilinBaseChangePseudofunctor.{u}
    CommRingCat.moduleCatExtendScalarsPseudofunctor.{u} :=
  LocallyDiscrete.mkStrongTrans (fun R ↦ (carrierProjection R).toCatHom)
    (fun f ↦ Cat.Hom.isoMk (eqToIso (baseChangeAlong_comp_carrierProjection f)))
    (by
      intro R
      ext X : 3
      simp only [Quiver.Hom.id_toLoc, Cat.Hom.comp_toFunctor, Functor.toCatHom_toFunctor,
        Functor.comp_obj, Cat.Hom.id_toFunctor, Functor.id_obj, eqToIso_refl, Cat.Hom.isoMk_hom,
        Iso.refl_hom, NatTrans.toCatHom₂_id, Cat.coe_of,
        CommRingCat.moduleCatExtendScalarsPseudofunctor_mapId, Cat.Hom.toNatTrans_comp,
        Cat.Hom.toNatTrans_id, Cat.whiskerLeft_toNatTrans, NatTrans.toCatHom₂_toNatTrans,
        Category.id_comp, Functor.whiskerLeft_app, bilinBaseChangePseudofunctor_mapId,
        Cat.whiskerRight_toNatTrans, Cat.leftUnitor_hom_toNatTrans, Cat.rightUnitor_inv_toNatTrans,
        NatTrans.comp_app, Functor.whiskerRight_app, Functor.leftUnitor_hom_app,
        Functor.rightUnitor_inv_app, Category.comp_id]
      exact extendScalarsId_hom_app_eq _
      )
    (by
      intro R S T f g
      ext X : 3
      simp only [Quiver.Hom.comp_toLoc, Cat.Hom.comp_toFunctor, Functor.toCatHom_toFunctor,
        Functor.comp_obj, eqToIso_refl, Cat.Hom.isoMk_hom, Iso.refl_hom, NatTrans.toCatHom₂_id,
        Cat.coe_of, CommRingCat.moduleCatExtendScalarsPseudofunctor_mapComp,
        Cat.Hom.toNatTrans_comp, Cat.Hom.toNatTrans_id, Cat.whiskerLeft_toNatTrans,
        NatTrans.toCatHom₂_toNatTrans, Category.id_comp, Functor.whiskerLeft_app,
        bilinBaseChangePseudofunctor_mapComp, Cat.whiskerRight_toNatTrans,
        Cat.associator_hom_toNatTrans, Functor.whiskerLeft_id', Cat.associator_inv_toNatTrans,
        Functor.whiskerRight_id', NatTrans.comp_app, Functor.whiskerRight_app,
        Functor.associator_hom_app, Functor.associator_inv_app]
      refine (extendScalarsComp_hom_app_eq f g _).trans ?_
      rfl
      )

/-- The functor `(R, M, W, b) ↦ (R, M)` from bilinear forms over rings to modules over rings. -/
def BilinFormsOverRings.module : BilinFormsOverRings.{u} ⥤ ModulesOverRingsExt.{u} :=
  Pseudofunctor.Grothendieck.map moduleProjectionTrans

/-- The ring of the module of a form is the ring of the form. -/
theorem BilinFormsOverRings.module_comp_ring :
    BilinFormsOverRings.module.{u} ⋙ ModulesOverRingsExt.ring = BilinFormsOverRings.ring := by
  rfl

/-- The functor sends the form `X` over `R` to the pair of `R` and the module of `X`. -/
theorem BilinFormsOverRings.module_obj {R : CommRingCat.{u}} (X : BilWFormCat R) :
    BilinFormsOverRings.module.obj ⟨R, X⟩ = ⟨R, X.carrier⟩ := by
  rfl

end LeanCategories.Lattices.Valued

end
