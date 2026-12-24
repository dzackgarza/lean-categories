/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Modules.Bilinear.Valued.Fixed
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.LinearAlgebra.Prod

@[expose] public section

/-!
# The left and the right orthogonal complement

For a bilinear map `b : M × M → W` and a submodule `S ⊆ M` the left complement is the kernel of
`x ↦ b (x, -)` restricted to `S`, and the right complement is the kernel of `y ↦ b (-, y)`
restricted to `S`. For a symmetric form they are equal. For `b (x, y) = x₁ y₂` on `ℤ × ℤ` and the
line of the first basis vector the left complement is everything and the right complement is the
line.
-/

namespace LeanCategories.Modules.Bilinear.Valued

universe u

namespace BilinModuleCat

variable {R : Type u} [CommRing R] {W : Type u} [AddCommGroup W] [Module R W]
  (L : BilinModuleCat R W) (S : Submodule R L.carrier)

/-- The left complement: the kernel of `x ↦ b (x, -)` in `Hom (S, W)`. -/
def leftComplement : Submodule R L.carrier :=
  LinearMap.ker ((LinearMap.lcomp R W S.subtype).comp L.bilinMap)

/-- The right complement: the kernel of `y ↦ b (-, y)` in `Hom (S, W)`. -/
def rightComplement : Submodule R L.carrier :=
  LinearMap.ker ((LinearMap.lcomp R W S.subtype).comp L.rightAdjoint)

/-- An element of the left complement is orthogonal to `S` from the left. -/
theorem mem_leftComplement (x : L.carrier) :
    x ∈ L.leftComplement S ↔ ∀ s ∈ S, L.pairing x s = 0 := by
  rw [leftComplement, LinearMap.mem_ker]
  constructor
  · intro h s hs
    exact LinearMap.congr_fun h ⟨s, hs⟩
  · intro h
    exact LinearMap.ext fun s => h s.val s.property

/-- An element of the right complement is orthogonal to `S` from the right. -/
theorem mem_rightComplement (y : L.carrier) :
    y ∈ L.rightComplement S ↔ ∀ s ∈ S, L.pairing s y = 0 := by
  rw [rightComplement, LinearMap.mem_ker]
  constructor
  · intro h s hs
    exact LinearMap.congr_fun h ⟨s, hs⟩
  · intro h
    exact LinearMap.ext fun s => h s.val s.property

/-- The complements of the whole module are the radicals. -/
theorem complement_top :
    L.leftComplement ⊤ = L.leftRadical ∧ L.rightComplement ⊤ = L.rightRadical := by
  constructor
  · ext x
    rw [mem_leftComplement]
    exact ⟨fun h => LinearMap.mem_ker.2 (LinearMap.ext fun y => h y trivial),
      fun h s _ => LinearMap.congr_fun (LinearMap.mem_ker.1 h) s⟩
  · ext x
    rw [mem_rightComplement]
    exact ⟨fun h => LinearMap.mem_ker.2 (LinearMap.ext fun y => h y trivial),
      fun h s _ => LinearMap.congr_fun (LinearMap.mem_ker.1 h) s⟩

/-- For a symmetric form the two complements are equal. -/
theorem leftComplement_eq_rightComplement (h : L.IsSymmetric) :
    L.leftComplement S = L.rightComplement S := by
  ext x
  rw [mem_leftComplement, mem_rightComplement]
  exact forall₂_congr fun s _ => by rw [h x s]

end BilinModuleCat

/-- The form `x₁ y₂` on `ℤ × ℤ`. -/
noncomputable def firstSecondForm : BilinModuleCat ℤ ℤ :=
  BilinModuleCat.ofBilinMap
    ((LinearMap.mul ℤ ℤ).compl₁₂ (LinearMap.fst ℤ ℤ ℤ) (LinearMap.snd ℤ ℤ ℤ))

/-- The line of the first basis vector. -/
noncomputable def firstLine : Submodule ℤ firstSecondForm.carrier :=
  LinearMap.range (LinearMap.inl ℤ ℤ ℤ)

/-- The left complement of the line is everything, and the right complement does not contain the
second basis vector. -/
theorem firstLine_complements :
    firstSecondForm.leftComplement firstLine = ⊤ ∧
      (show firstSecondForm.carrier from ((0, 1) : ℤ × ℤ)) ∉
        firstSecondForm.rightComplement firstLine := by
  constructor
  · refine (Submodule.eq_top_iff').2 fun x => ?_
    rw [BilinModuleCat.mem_leftComplement]
    rintro _ ⟨n, rfl⟩
    let a : ℤ × ℤ := x
    change a.1 * 0 = 0
    exact mul_zero _
  · rw [BilinModuleCat.mem_rightComplement]
    intro h
    have h1 : (1 : ℤ) * 1 = 0 := h _ ⟨(1 : ℤ), rfl⟩
    exact absurd h1 (by decide)

end LeanCategories.Modules.Bilinear.Valued
