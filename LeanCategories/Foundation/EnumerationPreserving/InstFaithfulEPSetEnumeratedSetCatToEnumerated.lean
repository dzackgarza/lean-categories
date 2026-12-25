module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

The functor to enumerated sets is injective on maps.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The functor to enumerated sets is injective on maps. -/
instance : EPSet.toEnumerated.Faithful := by
  refine ⟨fun {X Y} f g h => ?_⟩
  have hfun : f.toFun = g.toFun := by
    funext x
    have h' := congrArg (fun m : EPSet.toEnumerated.obj X ⟶ EPSet.toEnumerated.obj Y => m.hom x) h
    change f.toFun x = g.toFun x at h'
    exact h'
  change EPHom X Y at f
  change EPHom X Y at g
  cases f with
  | mk ff _ =>
    cases g with
    | mk gg _ =>
      dsimp at hfun
      subst hfun
      rfl

end LeanCategories.Foundation
