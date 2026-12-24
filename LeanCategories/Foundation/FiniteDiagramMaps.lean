/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.FiniteDiagrams

@[expose] public section

/-!
# The action of maps of diagrams on the chosen limits and colimits

A natural transformation `α : D ⟶ E` sends the compatible family `(x j)` to `(α j (x j))` and the
class of `(j, x)` to the class of `(j, α j x)`. These two assignments preserve identities and
composites, so the chosen limit and the chosen colimit are functors of the diagram.
-/

open CategoryTheory Limits

namespace LeanCategories.Foundation

universe u

variable (J : Type) [SmallCategory J]

/-- The chosen limit as a functor of the diagram. -/
def limitSetFunctor : (J ⥤ Type u) ⥤ Type u where
  obj D := LimitSet D
  map {D E} α := TypeCat.ofHom fun x => ⟨fun j => α.app j (x.val j), by
    intro i j f
    have h := ConcreteCategory.congr_hom (α.naturality f) (x.val i)
    have h2 : α.app j (D.map f (x.val i)) = α.app j (x.val j) := by rw [x.property f]
    exact h.symm.trans h2
    ⟩
  map_id D := by
    rfl
  map_comp α β := by
    rfl

/-- The chosen colimit as a functor of the diagram. -/
def colimitSetFunctor : (J ⥤ Type u) ⥤ Type u where
  obj D := ColimitSet D
  map {D E} α := TypeCat.ofHom (Quot.map (fun p => ⟨p.1, α.app p.1 p.2⟩) (by
    rintro _ _ ⟨f, x⟩
    rename_i i j
    have h : α.app j (D.map f x) = E.map f (α.app i x) :=
      ConcreteCategory.congr_hom (α.naturality f) x
    change ColimitRel E ⟨i, α.app i x⟩ ⟨j, α.app j (D.map f x)⟩
    rw [h]
    exact ColimitRel.glue f _
    ))
  map_id D := by
    ext p
    induction p using Quot.ind with
    | _ p => rfl
  map_comp α β := by
    ext p
    induction p using Quot.ind with
    | _ p => rfl

variable {J}

/-- The map of limits commutes with the legs. -/
theorem limitSetFunctor_map_leg {D E : J ⥤ Type u} (α : D ⟶ E) (j : J) :
    (limitSetFunctor J).map α ≫ (selectedCone E).π.app j =
      (selectedCone D).π.app j ≫ α.app j := by
  rfl

/-- The map of colimits commutes with the legs. -/
theorem colimitSetFunctor_leg_map {D E : J ⥤ Type u} (α : D ⟶ E) (j : J) :
    (selectedCocone D).ι.app j ≫ (colimitSetFunctor J).map α =
      α.app j ≫ (selectedCocone E).ι.app j := by
  rfl

/-- The map of limits is the only map that commutes with the legs. -/
theorem limitSetFunctor_map_unique {D E : J ⥤ Type u} (α : D ⟶ E)
    (m : LimitSet D ⟶ LimitSet E)
    (h : ∀ j, m ≫ (selectedCone E).π.app j = (selectedCone D).π.app j ≫ α.app j) :
    m = (limitSetFunctor J).map α := by
  ext x
  refine Subtype.ext (funext fun j => ?_)
  exact ConcreteCategory.congr_hom (h j) x

/-- The map of colimits is the only map that commutes with the legs. -/
theorem colimitSetFunctor_map_unique {D E : J ⥤ Type u} (α : D ⟶ E)
    (m : ColimitSet D ⟶ ColimitSet E)
    (h : ∀ j, (selectedCocone D).ι.app j ≫ m = α.app j ≫ (selectedCocone E).ι.app j) :
    m = (colimitSetFunctor J).map α := by
  ext p
  induction p using Quot.ind with
  | _ p => exact ConcreteCategory.congr_hom (h p.1) p.2

end LeanCategories.Foundation
