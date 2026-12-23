module

public import BrauerGroup.Mathlib.Algebra.CrossProduct.CentralSimple

@[expose] public noncomputable section

namespace LeanCategories.Algebra

open groupCohomology

universe u

variable {F K : Type u} [Field F] [Field K] [Algebra F K]

abbrev CrossedProductCarrier (f : Gal(K/F) × Gal(K/F) → Kˣ) : Type u :=
  CrossProductAlgebra f

noncomputable abbrev crossedProductBasis (f : Gal(K/F) × Gal(K/F) → Kˣ) :=
  CrossProductAlgebra.basis (f := f)

def crossedProductMul (f : Gal(K/F) × Gal(K/F) → Kˣ)
    (x y : CrossedProductCarrier f) : CrossedProductCarrier f :=
  x * y

abbrev CrossedProductAlgebraData
    (f : Gal(K/F) × Gal(K/F) → Kˣ) [Fact <| IsMulCocycle₂ f] : Type u :=
  CrossProductAlgebra f

end LeanCategories.Algebra
