module

public import LeanCategories.Modules.Total
public import LeanCategories.Algebra.PowerRing.Basic
public import Mathlib.Algebra.Category.Semigrp.Basic
public import Mathlib.Algebra.Category.AlgCat.Basic

@[expose] public section

/-!
# Parallel routes of rings and algebras

The definitions, without the statements about them.
-/

namespace LeanCategories.Algebra

open CategoryTheory LeanCategories.Modules

/-- The additive group of a ring. -/
abbrev ringsAdditive : RingCat.{0} ⥤ AddGrpCat.{0} :=
  forget₂ RingCat AddCommGrpCat ⋙ forget₂ AddCommGrpCat AddGrpCat

/-- The additive monoid of a ring. -/
abbrev ringsAdditiveMonoid : RingCat.{0} ⥤ MonCat.{0} :=
  forget₂ RingCat AddCommGrpCat ⋙ forget₂ AddCommGrpCat AddGrpCat ⋙ AddGrpCat.toGrp ⋙ forget₂ GrpCat
      MonCat

/-- The multiplicative monoid of a ring. -/
abbrev ringsMultiplicativeMonoid : RingCat.{0} ⥤ MonCat.{0} :=
  forget₂ RingCat SemiRingCat ⋙ forget₂ SemiRingCat MonCat

/-- The additive semigroup of a ring. -/
abbrev ringsAdditiveSemigroup : RingCat.{0} ⥤ Semigrp.{0} := ringsAdditiveMonoid ⋙ forget₂ MonCat
    Semigrp

/-- The multiplicative semigroup of a ring. -/
abbrev ringsMultiplicativeSemigroup : RingCat.{0} ⥤ Semigrp.{0} :=
  ringsMultiplicativeMonoid ⋙ forget₂ MonCat Semigrp

/-- The set of a ring with its addition. -/
abbrev ringsAdditiveMagma : RingCat.{0} ⥤ MagmaCat.{0} := ringsAdditiveSemigroup ⋙ forget₂ Semigrp
    MagmaCat

/-- The set of a ring with its multiplication. -/
abbrev ringsMultiplicativeMagma : RingCat.{0} ⥤ MagmaCat.{0} :=
  ringsMultiplicativeSemigroup ⋙ forget₂ Semigrp MagmaCat

/-- The ring of an algebra. -/
abbrev algebrasToRing (R : CommRingCat.{0}) : AlgCat.{0} R ⥤ RingCat.{0} := forget₂ (AlgCat R)
    RingCat

/-- The module of an algebra over its scalars. -/
abbrev algebrasToModule (R : CommRingCat.{0}) :
    AlgCat.{0} R ⥤ ModuleCat.{0} ((forget₂ CommRingCat RingCat).obj R) := forget₂ (AlgCat R)
        (ModuleCat R)

/-- The additive group reached through the module is the one reached through the ring. -/
noncomputable def algebraAdditiveGroupComparison (R : CommRingCat.{0}) :
    algebrasToModule R ⋙ ModulesOverRings.fibreInclusion _ ⋙ ModulesOverRings.additiveGroup ≅
      algebrasToRing R ⋙ ringsAdditive := NatIso.ofComponents (fun _ => Iso.refl _) (fun _ => rfl)

/-- The pairs of elements of a magma. -/
def magmaPairs : MagmaCat.{0} ⥤ Type where
  obj X := X × X
  map f := TypeCat.ofHom (Prod.map f f)

/-- The operation of a magma, natural in the magma. -/
def magmaOperation : magmaPairs ⟶ forget MagmaCat.{0} where
  app X := TypeCat.ofHom fun p => p.1 * p.2

end LeanCategories.Algebra
