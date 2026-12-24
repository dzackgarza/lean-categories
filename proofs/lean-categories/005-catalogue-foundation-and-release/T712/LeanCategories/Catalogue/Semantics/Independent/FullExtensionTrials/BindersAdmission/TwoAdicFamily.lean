/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Set.Lattice.Indexed

@[expose] public section

/-!
# The positive integers by the exact power of 2

Let `A i` be the set of the `n ≥ 1` such that `2 ^ i` divides `n` and `2 ^ (i + 1)` does not. The
sets are disjoint in pairs, their union is the set of the positive integers, 12 lies in `A 2` and
7 in `A 0`.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.BindersAdmission

/-- The positive integers that are divisible by `2 ^ i` and not by `2 ^ (i + 1)`. -/
def exactPower (i : ℕ) : Set ℕ := {n | 1 ≤ n ∧ 2 ^ i ∣ n ∧ ¬ 2 ^ (i + 1) ∣ n}

/-- Two of these sets with different indices are disjoint. -/
theorem exactPower_disjoint (i j : ℕ) (h : i ≠ j) :
    Disjoint (exactPower i) (exactPower j) := by --P
  rw [Set.disjoint_left]
  rintro n ⟨-, h1, h2⟩ ⟨-, h3, h4⟩
  rcases lt_or_gt_of_ne h with h | h
  · exact h2 ((pow_dvd_pow 2 h).trans h3)
  · exact h4 ((pow_dvd_pow 2 h).trans h1)
--E

/-- Every positive integer lies in one of these sets, and 0 lies in none. -/
theorem iUnion_exactPower : ⋃ i, exactPower i = {n : ℕ | 1 ≤ n} := by --P
  ext n
  simp only [Set.mem_iUnion, Set.mem_ofPred_eq, exactPower]
  constructor
  · rintro ⟨_, h, -⟩
    exact h
  · intro h
    exact ⟨n.factorization 2, h, Nat.ordProj_dvd n 2,
      Nat.pow_succ_factorization_not_dvd (Nat.one_le_iff_ne_zero.mp h) Nat.prime_two⟩
--E

/-- The number 12 has the index 2. -/
theorem twelve_mem_exactPower : 12 ∈ exactPower 2 := by --P
  exact ⟨by decide, by decide, by decide⟩
--E

/-- The number 7 has the index 0. -/
theorem seven_mem_exactPower : 7 ∈ exactPower 0 := by --P
  exact ⟨by decide, by decide, by decide⟩
--E

end CasCatalogue.Independent.FullExtensionTrials.BindersAdmission
