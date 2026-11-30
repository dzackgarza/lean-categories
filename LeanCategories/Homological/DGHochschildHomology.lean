module

public import LeanCategories.Homological.DifferentialGradedAlgebra
public import LeanCategories.Homological.HochschildComplex
public import Mathlib.Algebra.Homology.TotalComplex

@[expose] public noncomputable section

namespace LeanCategories.Homological

open CategoryTheory
open scoped BigOperators TensorProduct

universe u v

variable (k : Type u) [CommRing k]
variable (A : Type v) [Ring A] [Algebra k A]
variable (𝒜 : ℤ → Submodule k A) [GradedAlgebra 𝒜]

set_option backward.isDefEq.respectTransparency.types false in
set_option backward.defeqAttrib.useBackward true in
local instance tensorSignsDownInt : ComplexShape.TensorSigns (ComplexShape.down ℤ) where
  ε' := MonoidHom.mk' Int.negOnePow Int.negOnePow_add
  rel_add p q r hpq := by
    change q + 1 = p at hpq
    change q + r + 1 = p + r
    omega
  add_rel p q r hpq := by
    change q + 1 = p at hpq
    change r + q + 1 = r + p
    omega
  ε'_succ p q hpq := by
    change q + 1 = p at hpq
    have h : p = q + 1 := by omega
    subst p
    change Int.negOnePow q = -Int.negOnePow (q + 1)
    rw [Int.negOnePow_succ, neg_neg]

structure HomogeneousDGHochschildTensor (n : ℕ) where
  degree0 : ℤ
  degrees : Fin n → ℤ
  a0 : 𝒜 degree0
  a : ∀ i : Fin n, 𝒜 (degrees i)

namespace HomogeneousDGHochschildTensor

def internalDegree {n : ℕ} (x : HomogeneousDGHochschildTensor k A 𝒜 n) : ℤ :=
  x.degree0 + ∑ i, x.degrees i

def toChain {n : ℕ} (x : HomogeneousDGHochschildTensor k A 𝒜 n) :
    HochschildChainDegree (k := k) (R := A) (M := A) n :=
  hochschildChainPure (k := k) (R := A) (M := A) (x.a0 : A)
    (fun i => (x.a i : A))

end HomogeneousDGHochschildTensor

def dgHochschildGenerators (n : ℕ) (q : ℤ) :
    Set (HochschildChainDegree (k := k) (R := A) (M := A) n) :=
  {z | ∃ x : HomogeneousDGHochschildTensor k A 𝒜 n,
    x.internalDegree = q ∧ x.toChain = z}

def dgHochschildBidegree (n : ℕ) (q : ℤ) :
    Submodule k (HochschildChainDegree (k := k) (R := A) (M := A) n) :=
  Submodule.span k (dgHochschildGenerators k A 𝒜 n q)

structure DGHochschildDoubleComplexRealization
    (D : DifferentialGradedAlgebra k A 𝒜) where
  bicomplex : HomologicalComplex₂ (ModuleCat k)
    (ComplexShape.down ℤ) (ComplexShape.down ℤ)
  degreeIso : ∀ (n : ℕ) (q : ℤ),
    (bicomplex.X (n : ℤ)).X q ≅ ModuleCat.of k ↥(dgHochschildBidegree k A 𝒜 n q)
  zeroNegative : ∀ (p q : ℤ), p < 0 → CategoryTheory.Limits.IsZero ((bicomplex.X p).X q)

def dgHochschildTotalComplex
    {D : DifferentialGradedAlgebra k A 𝒜}
    (H : DGHochschildDoubleComplexRealization k A 𝒜 D)
    [HomologicalComplex₂.HasTotal H.bicomplex (ComplexShape.down ℤ)] :
    ChainComplex (ModuleCat k) ℤ :=
  HomologicalComplex₂.total H.bicomplex (ComplexShape.down ℤ)

def dgHochschildHomology
    {D : DifferentialGradedAlgebra k A 𝒜}
    (H : DGHochschildDoubleComplexRealization k A 𝒜 D)
    [HomologicalComplex₂.HasTotal H.bicomplex (ComplexShape.down ℤ)]
    (n : ℤ) : ModuleCat k :=
  (HomologicalComplex.homologyFunctor (ModuleCat k) (ComplexShape.down ℤ) n).obj
    (dgHochschildTotalComplex k A 𝒜 H)

end LeanCategories.Homological
