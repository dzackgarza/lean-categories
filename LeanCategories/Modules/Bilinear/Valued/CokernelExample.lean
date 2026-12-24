/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Modules.Bilinear.Valued.Cokernel

@[expose] public section

/-!
# The cokernel of formed modules is not componentwise

The cokernel of `(f, α) : (M, W, b) → (M', W', b')` has the carrier `M' / im f`, but its values are
not `W' / im α`: the mixed values `b' (f x, y)` and `b' (y, f x)` must also vanish. Example: the
source is `ℤ` with the values `0`, the target is the hyperbolic plane, `f 1 = (1, 0)` and `α = 0`.
Then `W' / im α = ℤ`, but the value module of the cokernel is zero, and no bilinear map on
`ℤ² / im f` with values in `ℤ` is induced by the pairing.
-/

open CategoryTheory

namespace LeanCategories.Modules.Bilinear.Valued.CokernelExample

/-- The bilinear map `x₁ y₂ + x₂ y₁` on `ℤ × ℤ`. -/
def hyperbolicMap : ℤ × ℤ →ₗ[ℤ] ℤ × ℤ →ₗ[ℤ] ℤ :=
  LinearMap.mk₂ ℤ (fun x y => x.1 * y.2 + x.2 * y.1)
    (by
      intro x y z
      simp only [Prod.fst_add, Prod.snd_add]
      ring
      )
    (by
      intro c x y
      simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      ring
      )
    (by
      intro x y z
      simp only [Prod.fst_add, Prod.snd_add]
      ring
      )
    (by
      intro c x y
      simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      ring
      )

/-- The hyperbolic plane with values in `ℤ`. -/
def plane : BilWFormCat ℤ :=
  BilWFormCat.of (ModuleCat.of ℤ (ℤ × ℤ)) (ModuleCat.of ℤ ℤ) (TensorProduct.lift hyperbolicMap)

/-- The module `ℤ` with the zero form and the zero module of values. -/
def zeroLine : BilWFormCat ℤ :=
  BilWFormCat.of (ModuleCat.of ℤ ℤ) (ModuleCat.of ℤ PUnit) 0

/-- The formed map with `f n = (n, 0)` and the zero map on values. -/
def isotropicLine : zeroLine ⟶ plane :=
  BilWFormCat.homMk (LinearMap.inl ℤ ℤ ℤ) 0 (by
    intro x y
    let a : ℤ := x
    let b : ℤ := y
    change (0 : ℤ) = a * 0 + 0 * b
    ring
    )

/-- The map on values has the image zero, so the componentwise value quotient is `ℤ`. -/
theorem range_valueMap : LinearMap.range (BilWFormCat.valueMap isotropicLine).hom = ⊥ := by
  exact LinearMap.range_zero

/-- The relations on the values of the cokernel are all integers. -/
theorem valueRelations_eq_top : BilWFormCat.cokernelValueRelations isotropicLine = ⊤ := by
  have h1 : (show plane.value from (1 : ℤ)) ∈ BilWFormCat.leftMixedRelations isotropicLine :=
    Submodule.subset_span ⟨((1 : ℤ), ((0, 1) : ℤ × ℤ)), rfl⟩
  have h2 : (show plane.value from (1 : ℤ)) ∈ BilWFormCat.cokernelValueRelations isotropicLine :=
    Submodule.mem_sup_left (Submodule.mem_sup_right h1)
  refine (Submodule.eq_top_iff').2 fun n => ?_
  let m : ℤ := n
  have h4 : m • (1 : ℤ) = m := by simp
  exact (congrArg (· ∈ BilWFormCat.cokernelValueRelations isotropicLine) h4).mp
    (Submodule.smul_mem (BilWFormCat.cokernelValueRelations isotropicLine) m h2)

/-- The value module of the cokernel is zero. -/
theorem cokernelValue_subsingleton :
    Subsingleton (BilWFormCat.cokernelObject isotropicLine).value := by
  exact Submodule.Quotient.subsingleton_iff.2 valueRelations_eq_top

/-- The pairing of the plane does not induce a pairing on the quotient by the line with values in
`ℤ`. -/
theorem no_componentwise_pairing :
    ¬ ∃ B : BilWFormCat.CokernelCarrier isotropicLine →ₗ[ℤ]
        BilWFormCat.CokernelCarrier isotropicLine →ₗ[ℤ] ℤ,
      ∀ x y : ℤ × ℤ,
        B (BilWFormCat.cokernelCarrierProjection isotropicLine x)
          (BilWFormCat.cokernelCarrierProjection isotropicLine y) = hyperbolicMap x y := by
  rintro ⟨B, hB⟩
  have h0 : BilWFormCat.cokernelCarrierProjection isotropicLine ((1, 0) : ℤ × ℤ) = 0 :=
    (Submodule.Quotient.mk_eq_zero _).2 ⟨(1 : ℤ), rfl⟩
  have h := hB (1, 0) (0, 1)
  rw [h0, map_zero, LinearMap.zero_apply] at h
  exact absurd h (by decide)

end LeanCategories.Modules.Bilinear.Valued.CokernelExample
