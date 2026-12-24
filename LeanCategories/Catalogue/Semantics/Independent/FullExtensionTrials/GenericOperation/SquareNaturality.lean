/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GenericOperation.Definitions
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GenericOperation.HomsFromSquare

@[expose] public section

/-!
# The bijection with the homomorphisms from ℤ² is natural

For a homomorphism `f : G → H` the pair of the composite `f ∘ z` is the image of the pair of `z`.
The same holds for the inverse bijection. The exchange of the two factors of ℤ² gives the exchange
of the two members of a pair.
-/

universe u v

namespace CasCatalogue.Independent.FullExtensionTrials.GenericOperation

/-- The pair of `f ∘ z` is the image of the pair of `z` under `f`. -/
theorem homEquivPairs_natural {G : Type u} {H : Type v} [Group G] [Group H] (f : G →* H)
    (z : Multiplicative ℤ × Multiplicative ℤ →* G) :
    homEquivPairs H (f.comp z) = CommutingPairs.map f (homEquivPairs G z) := by
  rfl

/-- The homomorphism of the image of a pair is the composite with `f`. -/
theorem homEquivPairs_symm_natural {G : Type u} {H : Type v} [Group G] [Group H] (f : G →* H)
    (p : CommutingPairs G) :
    (homEquivPairs H).symm (CommutingPairs.map f p) = f.comp ((homEquivPairs G).symm p) := by
  rw [Equiv.symm_apply_eq, homEquivPairs_natural, Equiv.apply_symm_apply]

/-- The homomorphism of the pair `(g, h)` sends `(m, n)` to `g ^ m * h ^ n`. -/
theorem homEquivPairs_symm_apply {G : Type u} [Group G] (p : CommutingPairs G) (m n : ℤ) :
    (homEquivPairs G).symm p (Multiplicative.ofAdd m, Multiplicative.ofAdd n) =
      p.val.1 ^ m * p.val.2 ^ n := by
  rfl

/-- The composite with the exchange of the two factors of ℤ² gives the pair `(h, g)`. -/
theorem homEquivPairs_swap {G : Type u} [Group G]
    (z : Multiplicative ℤ × Multiplicative ℤ →* G) :
    (homEquivPairs G (z.comp (MulEquiv.prodComm).toMonoidHom)).val =
      ((homEquivPairs G z).val.2, (homEquivPairs G z).val.1) := by
  rfl

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
