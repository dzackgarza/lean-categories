/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Reindexing.Definitions
public import Mathlib.CategoryTheory.Groupoid

@[expose] public section

/-!
# The groupoid of double covers of a set

A morphism of double covers of `B` is a map of the total sets that commutes with the projections and
with the involutions. Every such map is a bijection. Hence the double covers of `B` form a groupoid.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.Reindexing

namespace DoubleCover

/-- A map of double covers of `B`: a map over `B` that commutes with the involutions. -/
@[ext]
structure Hom {B : Type u} (E F : DoubleCover B) where
  /-- The map of the total sets. -/
  toFun : E.Total → F.Total
  /-- The map lies over `B`. -/
  proj_toFun : ∀ e, F.proj (toFun e) = E.proj e
  /-- The map commutes with the involutions. -/
  toFun_swap : ∀ e, toFun (E.swap e) = F.swap (toFun e)

/-- Every map of double covers is a bijection of the total sets. -/
theorem Hom.bijective {B : Type u} {E F : DoubleCover B} (m : Hom E F) :
    Function.Bijective m.toFun := by
  constructor
  · intro e e' h
    have hp : E.proj e = E.proj e' := by rw [← m.proj_toFun e, ← m.proj_toFun e', h]
    rcases E.eq_or_eq_swap e e' hp with h' | h'
    · exact h'.symm
    · exfalso
      rw [h', m.toFun_swap] at h
      exact F.swap_ne _ h.symm
  · intro x
    obtain ⟨e, he⟩ := E.exists_proj (F.proj x)
    rcases F.eq_or_eq_swap (m.toFun e) x ((m.proj_toFun e).trans he) with h | h
    · exact ⟨e, h.symm⟩
    · exact ⟨E.swap e, by rw [m.toFun_swap, h]⟩

instance (B : Type u) : Category.{u} (DoubleCover B) where
  Hom := Hom
  id _ := ⟨id, fun _ => rfl, fun _ => rfl⟩
  comp m n := ⟨n.toFun ∘ m.toFun, by
    intro e
    exact (n.proj_toFun _).trans (m.proj_toFun e)
  , by
    intro e
    exact (congrArg n.toFun (m.toFun_swap e)).trans (n.toFun_swap _)
  ⟩

/-- The inverse of a map of double covers. -/
noncomputable def Hom.inverse {B : Type u} {E F : DoubleCover B} (m : Hom E F) : Hom F E where
  toFun := (Equiv.ofBijective m.toFun m.bijective).symm
  proj_toFun := by
    intro x
    rw [← m.proj_toFun]
    exact congrArg F.proj ((Equiv.ofBijective m.toFun m.bijective).apply_symm_apply x)
  toFun_swap := by
    intro x
    apply m.bijective.injective
    rw [m.toFun_swap]
    exact ((Equiv.ofBijective m.toFun m.bijective).apply_symm_apply _).trans
      (congrArg F.swap ((Equiv.ofBijective m.toFun m.bijective).apply_symm_apply x).symm)

/-- The groupoid of the double covers of `B`. -/
noncomputable instance (B : Type u) : Groupoid.{u} (DoubleCover B) where
  inv m := Hom.inverse m
  inv_comp := by
    intro E F m
    apply Hom.ext
    funext x
    exact (Equiv.ofBijective m.toFun m.bijective).apply_symm_apply x
  comp_inv := by
    intro E F m
    apply Hom.ext
    funext x
    exact (Equiv.ofBijective m.toFun m.bijective).symm_apply_apply x

/-- The composite is the composite of the maps of the total sets. -/
theorem comp_toFun {B : Type u} {E F K : DoubleCover B} (m : E ⟶ F) (n : F ⟶ K) (e : E.Total) :
    (m ≫ n).toFun e = n.toFun (m.toFun e) := by
  rfl

/-- The involution of a double cover is an automorphism. -/
def swapHom {B : Type u} (E : DoubleCover B) : E ⟶ E :=
  ⟨E.swap, E.proj_swap, fun _ => rfl⟩

/-- The involution is its own inverse and is not the identity over a nonempty set. -/
theorem swapHom_comp_swapHom {B : Type u} [Nonempty B] (E : DoubleCover B) :
    E.swapHom ≫ E.swapHom = 𝟙 E ∧ E.swapHom ≠ 𝟙 E := by
  constructor
  · apply Hom.ext
    funext e
    exact E.swap_swap e
  · intro h
    obtain ⟨e, -⟩ := E.exists_proj (Classical.arbitrary B)
    exact E.swap_ne e (congrFun (congrArg Hom.toFun h) e)

end DoubleCover

end CasCatalogue.Independent.FullExtensionTrials.Reindexing
