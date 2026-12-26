module

public import LeanCategories.Foundation.MonoSums.Basic
public import Mathlib.CategoryTheory.Limits.Types.Coproducts
public import Mathlib.CategoryTheory.Monoidal.OfHasFiniteProducts
public import Mathlib.CategoryTheory.Monoidal.Widesubcategory
public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

Injective maps are stable under the symmetric monoidal structure that finite coproducts give to
sets, so sets with injective maps have it too.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory Limits MonoidalCategory

attribute [local instance] monoidalOfHasFiniteCoproducts symmetricOfHasFiniteCoproducts

private theorem coprod_map_mono {X Y X' Y' : Type u} (f : X ⟶ X') (g : Y ⟶ Y')
    (hf : Mono f) (hg : Mono g) : Mono (Limits.coprod.map f g) := by
  have h : Limits.coprod.map f g =
      (Limits.Types.binaryCoproductIso X Y).hom ≫
        TypeCat.ofHom (Sum.map f g) ≫
          (Limits.Types.binaryCoproductIso X' Y').inv := by
    apply Limits.coprod.hom_ext <;> ext x <;> simp
  rw [h]
  have : Mono (TypeCat.ofHom (Sum.map f g)) := by
    rw [mono_iff_injective]
    exact Sum.map_injective.mpr ⟨(mono_iff_injective f).mp hf,
      (mono_iff_injective g).mp hg⟩
  infer_instance

/-- Injective maps are stable under the symmetric monoidal structure that finite coproducts give to
sets, so sets with injective maps have it too. -/
instance monomorphisms_isStableUnderBraiding :
    (MorphismProperty.monomorphisms (Type u)).IsStableUnderBraiding := by
  exact
    { id_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance
      comp_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance
      whiskerLeft := by
        intros X Y Z g hg
        simp only [MorphismProperty.monomorphisms.iff] at hg ⊢
        rw [monoidalOfHasFiniteCoproducts.whiskerLeft]
        exact coprod_map_mono (𝟙 X) g inferInstance hg
      whiskerRight := by
        intros X Y f hf Z
        simp only [MorphismProperty.monomorphisms.iff] at hf ⊢
        rw [monoidalOfHasFiniteCoproducts.whiskerRight]
        exact coprod_map_mono f (𝟙 Z) hf inferInstance
      associator_hom_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance
      associator_inv_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance
      leftUnitor_hom_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance
      leftUnitor_inv_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance
      rightUnitor_hom_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance
      rightUnitor_inv_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance
      braiding_hom_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance
      braiding_inv_mem := by
        intros
        simp only [MorphismProperty.monomorphisms.iff]
        infer_instance }

end LeanCategories.Foundation.MonoSets
