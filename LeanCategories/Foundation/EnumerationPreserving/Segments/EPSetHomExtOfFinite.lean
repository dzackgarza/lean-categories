module

public import LeanCategories.Foundation.EnumerationPreserving.Segments.Basic
public import LeanCategories.Foundation.EnumerationPreserving.Segments.EPSetPositionsExtension

@[expose] public section

/-!
# Initial segments of enumerated sets

The statement `EPSet.hom_ext_of_finite`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem EPSet.hom_ext_of_finite {G : EPSet ⥤ Type} (α β : EPSet.positions ⟶ G)
    (h : ∀ X, EPSet.finite X → α.app X = β.app X) : α = β := by
  have : EPSet.positions.IsLeftKanExtension (𝟙 (EPSet.finite.ι ⋙ EPSet.positions)) :=
    EPSet.positionsExtension.isLeftKanExtension
  refine Functor.hom_ext_of_isLeftKanExtension EPSet.positions
    (α := 𝟙 (EPSet.finite.ι ⋙ EPSet.positions)) α β ?_
  refine NatTrans.ext' (funext fun Y => ?_)
  simp only [NatTrans.comp_app, NatTrans.id_app, Functor.whiskerLeft_app, ObjectProperty.ι_obj]
  exact h _ Y.property

end LeanCategories.Foundation
