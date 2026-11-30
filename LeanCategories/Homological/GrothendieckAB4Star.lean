module

public import Mathlib.Algebra.Category.Grp.AB
public import Mathlib.Algebra.Category.ModuleCat.AB
public import Mathlib.Algebra.Homology.HomologicalComplexAbelian
public import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Basic
public import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory

@[expose] public section

open CategoryTheory Limits

namespace LeanCategories.Homological

universe u

theorem addCommGrpCatAB4Star : AB4Star AddCommGrpCat.{0} := inferInstance

theorem moduleCatAB4Star (R : Type u) [Ring R] : AB4Star (ModuleCat.{u} R) := inferInstance

noncomputable instance chainComplexAddCommGrpHasProducts :
    HasProducts.{0} (ChainComplex AddCommGrpCat.{0} ℕ) :=
  ⟨fun _ => inferInstance⟩

noncomputable instance chainComplexAddCommGrpAB4Star :
    AB4Star (ChainComplex AddCommGrpCat.{0} ℕ) where
  ofShape α := by
    let J := Discrete α
    refine { preservesFiniteColimits := ?_ }
    refine ⟨fun K _ _ => ?_⟩
    apply HomologicalComplex.preservesColimitsOfShape_of_eval
    intro i
    let E := HomologicalComplex.eval AddCommGrpCat.{0} (ComplexShape.down ℕ) i
    exact preservesColimitsOfShape_of_natIso (preservesLimitNatIso E).symm

end LeanCategories.Homological
