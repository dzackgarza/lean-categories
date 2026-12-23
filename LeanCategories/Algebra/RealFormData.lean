module

public import LeanCategories.Algebra.SatakeDiagramData
public import Mathlib.Algebra.Lie.BaseChange
public import Mathlib.Algebra.Lie.Semisimple.Basic
public import Mathlib.Analysis.Complex.Basic

@[expose] public noncomputable section

open scoped TensorProduct BigOperators

namespace LeanCategories.Algebra

universe u


structure RealForm (L : Type u) [LieRing L] [LieAlgebra ℂ L] where
  carrier : Type u
  [lieRing : LieRing carrier]
  [lieAlgebra : LieAlgebra ℝ carrier]
  extension : ℂ ⊗[ℝ] carrier ≃ₗ⁅ℂ⁆ L

attribute [instance] RealForm.lieRing RealForm.lieAlgebra

namespace RealForm

variable {L : Type u} [LieRing L] [LieAlgebra ℂ L]

def copy (F : RealForm L) (v : F.carrier) : L :=
  F.extension (1 ⊗ₜ[ℝ] v)

def IsIsomorphic (F G : RealForm L) : Prop :=
  ∃ φ : F.carrier ≃ₗ⁅ℝ⁆ G.carrier, ∀ v : F.carrier, G.copy (φ v) = F.copy v

theorem isIsomorphic_refl (F : RealForm L) : F.IsIsomorphic F :=
  ⟨LieEquiv.refl, fun _ => rfl⟩

theorem isIsomorphic_symm {F G : RealForm L} (h : F.IsIsomorphic G) : G.IsIsomorphic F := by
  obtain ⟨φ, hφ⟩ := h
  refine ⟨φ.symm, fun w => ?_⟩
  have := hφ (φ.symm w)
  rw [← this]
  simp

theorem isIsomorphic_trans {F G H : RealForm L} (h₁ : F.IsIsomorphic G)
    (h₂ : G.IsIsomorphic H) : F.IsIsomorphic H := by
  obtain ⟨φ, hφ⟩ := h₁
  obtain ⟨ψ, hψ⟩ := h₂
  refine ⟨φ.trans ψ, fun v => ?_⟩
  change H.copy (ψ (φ v)) = F.copy v
  rw [hψ, hφ]

def isoSetoid (L : Type u) [LieRing L] [LieAlgebra ℂ L] : Setoid (RealForm L) where
  r := IsIsomorphic
  iseqv := ⟨isIsomorphic_refl, isIsomorphic_symm, isIsomorphic_trans⟩

def Class (L : Type u) [LieRing L] [LieAlgebra ℂ L] : Type (u + 1) :=
  Quotient (isoSetoid L)

def ofScalarExtension (V : Type u) [LieRing V] [LieAlgebra ℝ V] :
    RealForm (ℂ ⊗[ℝ] V) where
  carrier := V
  extension := LieEquiv.refl

def classOfScalarExtension (V : Type u) [LieRing V] [LieAlgebra ℝ V] : Class (ℂ ⊗[ℝ] V) :=
  Quotient.mk (isoSetoid (ℂ ⊗[ℝ] V)) (ofScalarExtension V)

@[simp]
theorem copy_ofScalarExtension (V : Type u) [LieRing V] [LieAlgebra ℝ V] (v : V) :
    (ofScalarExtension V).copy v = (1 : ℂ) ⊗ₜ[ℝ] v :=
  rfl

theorem bracket_copy_ofScalarExtension (V : Type u) [LieRing V] [LieAlgebra ℝ V] (v w : V) :
    ⁅((1 : ℂ) ⊗ₜ[ℝ] v : ℂ ⊗[ℝ] V), ((1 : ℂ) ⊗ₜ[ℝ] w : ℂ ⊗[ℝ] V)⁆ =
      ((1 : ℂ) ⊗ₜ[ℝ] ⁅v, w⁆ : ℂ ⊗[ℝ] V) := by
  rw [LieAlgebra.ExtendScalars.bracket_tmul]
  simp

end RealForm


def diagramAutomorphismGroup (A : Matrix ι ι ℤ) : Subgroup (Equiv.Perm ι) where
  carrier := {σ | IsDiagramAutomorphism A σ}
  mul_mem' := by
    intro σ τ hσ hτ i j
    rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply]
    exact (hσ (τ i) (τ j)).trans (hτ i j)
  one_mem' := by
    intro i j
    simp
  inv_mem' := by
    intro σ hσ
    exact isDiagramAutomorphism_inv hσ

def SameDiagramOrbit (A : Matrix ι ι ℤ) [DecidableEq ι] (p q : Finset ι × Equiv.Perm ι) : Prop :=
  ∃ σ : diagramAutomorphismGroup A, q.1 = σ.1 '' p.1 ∧ q.2 = σ.1 * p.2 * σ.1⁻¹

def diagramTriality : Equiv.Perm (Fin 4) :=
  Equiv.swap 0 1 * Equiv.swap 1 3

theorem diagramTriality_mem : diagramTriality ∈ diagramAutomorphismGroup (CartanMatrix.D 4) := by
  intro i j
  fin_cases i <;> fin_cases j <;> decide

theorem diagramTriality_apply_zero : diagramTriality (0 : Fin 4) = 1 := by
  simp [diagramTriality, Equiv.swap_apply_def]

theorem diagramTriality_cycle_values :
    diagramTriality (0 : Fin 4) = 1 ∧
    diagramTriality (1 : Fin 4) = 3 ∧
    diagramTriality (3 : Fin 4) = 0 ∧
    diagramTriality (2 : Fin 4) = 2 := by
  simp [diagramTriality, Equiv.swap_apply_def]

theorem diagramTriality_not_preserves :
    ¬ PreservesSubdiagram diagramTriality ({0} : Finset (Fin 4)) := by
  intro h
  have h0 : (0 : Fin 4) ∈ ({0} : Finset (Fin 4)) := by simp
  have h1 := (h 0).mp h0
  rw [diagramTriality_apply_zero] at h1
  exact absurd h1 (by simp)


structure RealFormCorrespondence [Fintype ι] [DecidableEq ι] (A : Matrix ι ι ℤ) (L : Type u)
    [LieRing L] [LieAlgebra ℂ L] where
  toRealForm : (X : Finset ι) → (τ : Equiv.Perm ι) → IsAdmissiblePair A X τ → RealForm L
  injective : ∀ (X : Finset ι) (τ : Equiv.Perm ι) (h : IsAdmissiblePair A X τ)
      (X' : Finset ι) (τ' : Equiv.Perm ι) (h' : IsAdmissiblePair A X' τ'),
    (toRealForm X τ h).IsIsomorphic (toRealForm X' τ' h') → SameDiagramOrbit A (X, τ) (X', τ')
  surjective : ∀ F : RealForm L, ∃ (X : Finset ι) (τ : Equiv.Perm ι) (h : IsAdmissiblePair A X τ),
    F.IsIsomorphic (toRealForm X τ h)

def ArakiClassification [Fintype ι] [DecidableEq ι] (A : Matrix ι ι ℤ) (L : Type u) [LieRing L]
    [LieAlgebra ℂ L] : Prop :=
  ∃ _ : RealFormCorrespondence A L, True

end LeanCategories.Algebra
