/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Modules.Annihilator
public import Mathlib.Data.ZMod.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation

@[expose] public section

open CategoryTheory

namespace LeanCategories.Modules

section Annihilator

example : (0 : Matrix (Fin 2) (Fin 2) ℤ) ∈
    ((twoSidedAnnihilatorFunctor (Matrix (Fin 2) (Fin 2) ℤ)).obj
      (Core.mk (ModuleCat.of (Matrix (Fin 2) (Fin 2) ℤ)
        (Matrix (Fin 2) (Fin 2) ℤ)))).as := by
  rw [mem_twoSidedAnnihilatorFunctor]
  intro m
  exact zero_smul _ m

example : (1 : Matrix (Fin 2) (Fin 2) ℤ) ∉
    ((twoSidedAnnihilatorFunctor (Matrix (Fin 2) (Fin 2) ℤ)).obj
      (Core.mk (ModuleCat.of (Matrix (Fin 2) (Fin 2) ℤ)
        (Matrix (Fin 2) (Fin 2) ℤ)))).as := by
  rw [mem_twoSidedAnnihilatorFunctor]
  push Not
  refine ⟨1, ?_⟩
  simp

example : (4 : ℤ) ∈ ((twoSidedAnnihilatorFunctor ℤ).obj
    (Core.mk (ModuleCat.of ℤ (ZMod 4)))).as := by
  rw [mem_twoSidedAnnihilatorFunctor]
  intro m
  rw [ofNat_smul_eq_nsmul]
  exact ZModModule.char_nsmul_eq_zero 4 m

example : (2 : ℤ) ∉ ((twoSidedAnnihilatorFunctor ℤ).obj
    (Core.mk (ModuleCat.of ℤ (ZMod 4)))).as := by
  rw [mem_twoSidedAnnihilatorFunctor]
  push Not
  refine ⟨1, ?_⟩
  rw [ofNat_smul_eq_nsmul]
  decide

end Annihilator

end LeanCategories.Modules
