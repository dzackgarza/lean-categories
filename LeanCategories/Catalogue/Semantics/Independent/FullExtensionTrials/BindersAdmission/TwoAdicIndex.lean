/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.BindersAdmission.Definitions
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.BindersAdmission.TwoAdicFamily

@[expose] public section

/-!
# The index in the family of the exact powers of 2

The sets `exactPower i` form a disjoint family with the infinite index set ℕ. Its union is the set
of the positive integers. The index of `n` is the exponent of 2 in `n`: it is 2 for 12 and 0 for 7.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.BindersAdmission

/-- The disjoint family of the sets `exactPower i`. -/
def exactPowerFamily : DisjointFamily ℕ ℕ where
  sets := exactPower
  disjoint := exactPower_disjoint

/-- The union of the family is the set of the positive integers. -/
theorem mem_exactPowerFamily_union (n : ℕ) : n ∈ exactPowerFamily.union ↔ 1 ≤ n := by
  change n ∈ ⋃ i, exactPower i ↔ 1 ≤ n
  rw [iUnion_exactPower]
  rfl

/-- The index of a positive integer is the exponent of 2. -/
theorem exactPowerFamily_index (n : ℕ) (h : n ∈ exactPowerFamily.union) :
    exactPowerFamily.index ⟨n, h⟩ = n.factorization 2 := by
  have hn := (mem_exactPowerFamily_union n).mp h
  exact exactPowerFamily.index_eq _ ⟨hn, Nat.ordProj_dvd n 2,
    Nat.pow_succ_factorization_not_dvd (Nat.one_le_iff_ne_zero.mp hn) Nat.prime_two⟩

/-- The index of 12 is 2. -/
theorem exactPowerFamily_index_twelve (h : 12 ∈ exactPowerFamily.union) :
    exactPowerFamily.index ⟨12, h⟩ = 2 := by
  exact exactPowerFamily.index_eq _ twelve_mem_exactPower

/-- The index of 7 is 0. -/
theorem exactPowerFamily_index_seven (h : 7 ∈ exactPowerFamily.union) :
    exactPowerFamily.index ⟨7, h⟩ = 0 := by
  exact exactPowerFamily.index_eq _ seven_mem_exactPower

end CasCatalogue.Independent.FullExtensionTrials.BindersAdmission
