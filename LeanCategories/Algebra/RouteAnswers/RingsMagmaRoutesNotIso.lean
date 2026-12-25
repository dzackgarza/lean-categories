module

public import LeanCategories.Algebra.RouteAnswers.Basic

@[expose] public section

/-!
# Parallel routes of rings and algebras

The addition and the multiplication of rings are not naturally isomorphic as magmas.
-/

namespace LeanCategories.Algebra

open CategoryTheory LeanCategories.Modules

/-- The addition and the multiplication of rings are not naturally isomorphic as magmas. -/
theorem rings_magma_routes_not_iso : IsEmpty (ringsAdditiveMagma ≅ ringsMultiplicativeMagma) := by
  intro α
  let R : RingCat := RingCat.of ℤ
  let i : ringsAdditiveMagma.obj R ≅ ringsMultiplicativeMagma.obj R := α.app R
  let e : ↥(ringsAdditiveMagma.obj R) ≃* ↥(ringsMultiplicativeMagma.obj R) :=
    { ConcreteCategory.hom (C := MagmaCat) i.hom,
      (asIso ((forget MagmaCat).map i.hom)).toEquiv with }
  let ψ : ℤ → ℤ := fun n => (e (Multiplicative.ofAdd n) : ℤ)
  have hψ : ∀ m n : ℤ, ψ (m + n) = ψ m * ψ n :=
    fun m n => e.map_mul (Multiplicative.ofAdd m) (Multiplicative.ofAdd n)
  have hψinj : Function.Injective ψ := fun a b h => Multiplicative.ofAdd.injective (e.injective h)
  have h0 : ψ 0 * ψ 0 = ψ 0 := (hψ 0 0).symm.trans (by simp)
  have h01 : ψ 0 = 0 ∨ ψ 0 = 1 := by
    have h : ψ 0 * (ψ 0 - 1) = 0 := by
      calc ψ 0 * (ψ 0 - 1) = ψ 0 * ψ 0 - ψ 0 * 1 := by rw [mul_sub]
        _ = ψ 0 - ψ 0 := by rw [h0, mul_one]
        _ = 0 := by rw [sub_self]
    rcases mul_eq_zero.mp h with h | h
    · exact Or.inl h
    · exact Or.inr (by omega)
  rcases h01 with h0' | h0'
  · have h1 : ψ 1 = ψ 1 * ψ 0 := by
      calc ψ 1 = ψ (1 + 0) := by simp
        _ = ψ 1 * ψ 0 := hψ 1 0
    rw [h0', mul_zero] at h1
    have h2 : ψ 1 = ψ 0 := by rw [h1, h0']
    have h3 : (1 : ℤ) = 0 := hψinj h2
    simp at h3
  · have h1 : ψ 1 * ψ (-1) = 1 := by
      calc ψ 1 * ψ (-1) = ψ (1 + -1) := (hψ 1 (-1)).symm
        _ = ψ 0 := by simp
        _ = 1 := h0'
    have h1' : ψ (-1) * ψ 1 = 1 := by rw [mul_comm]; exact h1
    have hu : IsUnit (ψ 1) := ⟨⟨ψ 1, ψ (-1), h1, h1'⟩, rfl⟩
    have h2 : ψ (1 + 1) = ψ 0 := by
      calc ψ (1 + 1) = ψ 1 * ψ 1 := hψ 1 1
        _ = ψ 1 ^ 2 := (pow_two (ψ 1)).symm
        _ = 1 := Int.isUnit_sq hu
        _ = ψ 0 := h0'.symm
    have h3 : (1 + 1 : ℤ) = 0 := hψinj h2
    simp at h3

end LeanCategories.Algebra
