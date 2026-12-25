module

public import Mathlib.Algebra.Category.ModuleCat.Basic
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.Algebra.Module.Hom

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The definitions, without the statements about them.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The module on an abelian group that a ring homomorphism to its endomorphism ring defines.
Mathlib has the construction with morphisms in the category of abelian groups as
`ModuleCat.mkOfSMul`. -/
def moduleFromAction (R : Type) [Ring R] (A : Type) [AddCommGroup A] (ρ : R →+* AddMonoid.End A) :
    ModuleCat R := @ModuleCat.of R _ A _ (Module.compHom A ρ)

/-- The action of the integers on an abelian group. -/
def integerAction (A : Type) [AddCommGroup A] : ℤ →+* AddMonoid.End A :=
  Int.castRingHom (AddMonoid.End A)

/-- Pairs of an abelian group and an action of the ring on it. -/
structure ActionCat (R : Type) [Ring R] where
  group : AddCommGrpCat.{0}
  action : R →+* AddMonoid.End group

instance (R : Type) [Ring R] : Category (ActionCat R) where
  Hom X Y := { f : X.group →+ Y.group // ∀ r x, f (X.action r x) = Y.action r (f x) }
  id X := ⟨AddMonoidHom.id X.group, fun _ _ => rfl⟩
  comp f g := ⟨g.val.comp f.val, fun r x => (congrArg g.val (f.property r x)).trans (g.property r
      (f.val x))⟩

/-- The functor from actions to modules. -/
def actionToModule (R : Type) [Ring R] : ActionCat R ⥤ ModuleCat.{0} R where
  obj X := moduleFromAction R X.group X.action
  map {X Y} f :=
    letI := Module.compHom X.group X.action
    letI := Module.compHom Y.group Y.action
    ModuleCat.ofHom { toFun := f.val, map_add' := f.val.map_add, map_smul' := f.property }

/-- The functor from modules to actions. -/
def moduleToAction (R : Type) [Ring R] : ModuleCat.{0} R ⥤ ActionCat R where
  obj M := ⟨AddCommGrpCat.of M, Module.toAddMonoidEnd R M⟩
  map f := ⟨f.hom.toAddMonoidHom, fun r x => f.hom.map_smul r x⟩

/-- Actions of a ring on abelian groups and modules over the ring are equivalent categories. Both
composites are the identity on elements. -/
def actionEquivalence (R : Type) [Ring R] : ActionCat R ≌ ModuleCat.{0} R where
  functor := actionToModule R
  inverse := moduleToAction R
  unitIso := NatIso.ofComponents fun X =>
    { hom := ⟨AddMonoidHom.id X.group, fun _ _ => rfl⟩
      inv := ⟨AddMonoidHom.id X.group, fun _ _ => rfl⟩ }
  counitIso := NatIso.ofComponents fun M =>
    { hom := ModuleCat.ofHom (X := (actionToModule R).obj ((moduleToAction R).obj M)) (Y := M)
        { toFun := fun m => m, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
      inv := ModuleCat.ofHom (X := M) (Y := (actionToModule R).obj ((moduleToAction R).obj M))
        { toFun := fun m => m, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } }

/-- The action of ℤ[x]/(p) in which x acts by an endomorphism that is a root of p. -/
noncomputable def generatorAction (p : Polynomial ℤ) (A : Type) [AddCommGroup A] (T : AddMonoid.End
    A)
    (h : Polynomial.aeval T p = 0) : AdjoinRoot p →+* AddMonoid.End A := Ideal.Quotient.lift _
        (Polynomial.aeval T : Polynomial ℤ →ₐ[ℤ] AddMonoid.End A).toRingHom
    fun _ ha => (Ideal.span_singleton_le_iff_mem (RingHom.ker _)).2 h ha

/-- The map `(a, b) ↦ (-b, a)`. -/
def quarterTurn : AddMonoid.End (ℤ × ℤ) where
  toFun v := (-v.snd, v.fst)
  map_zero' := rfl
  map_add' v w := Prod.ext (neg_add v.snd w.snd) rfl

/-- The map `(a, b) ↦ (b, a)`. -/
def exchange : AddMonoid.End (ℤ × ℤ) where
  toFun v := (v.snd, v.fst)
  map_zero' := rfl
  map_add' _ _ := rfl

end LeanCategories.Modules
