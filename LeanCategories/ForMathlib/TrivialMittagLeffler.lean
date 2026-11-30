module

public import Mathlib.Algebra.Category.Grp.Preadditive
public import Mathlib.CategoryTheory.CofilteredSystem

@[expose] public section

open CategoryTheory

namespace CategoryTheory.Functor

universe u v

variable {J : Type u} [Category* J]


theorem isMittagLeffler_of_trivial {F : J ⥤ AddCommGrpCat.{v}}
    (h : ∀ j : J, ∃ (i : J) (f : i ⟶ j), F.map f = 0) :
    (F ⋙ forget AddCommGrpCat).IsMittagLeffler := by
  intro j
  obtain ⟨i, f, hf⟩ := h j
  refine ⟨i, f, ?_⟩
  intro k g x hx
  obtain ⟨y, rfl⟩ := hx
  refine ⟨(0 : F.obj k), ?_⟩
  change F.map g 0 = F.map f y
  rw [hf]
  simp only [map_zero, AddCommGrpCat.hom_zero, AddMonoidHom.zero_apply]

end CategoryTheory.Functor
