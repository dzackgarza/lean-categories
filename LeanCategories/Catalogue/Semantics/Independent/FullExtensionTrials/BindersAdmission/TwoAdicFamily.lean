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
    Disjoint (exactPower i) (exactPower j) := by
      apply Set.disjoint_left.mpr
      rcases lt_or_gt_of_ne h with h | h
      · intro a ha hb
        exact ha.2.2 (dvd_trans (pow_dvd_pow 2 (Nat.succ_le_of_lt h)) hb.2.1)
      · intro a ha hb
        exact hb.2.2 (dvd_trans (pow_dvd_pow 2 (Nat.succ_le_of_lt h)) ha.2.1)

/-- Every positive integer lies in one of these sets, and 0 lies in none. -/
theorem iUnion_exactPower : ⋃ i, exactPower i = {n : ℕ | 1 ≤ n} := by
  ext n
  constructor
  · intro hn
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hn
    exact hi.1
  · intro h1
    exact Set.mem_iUnion.mpr ⟨n.factorization 2, h1, Nat.ordProj_dvd n 2,
      Nat.pow_succ_factorization_not_dvd (Nat.one_le_iff_ne_zero.mp h1) Nat.prime_two⟩

/-- The number 12 has the index 2. -/
theorem twelve_mem_exactPower : 12 ∈ exactPower 2 := by
  change (1 : ℕ) ≤ 12 ∧ 2 ^ 2 ∣ 12 ∧ ¬ 2 ^ (2 + 1) ∣ 12
  decide

/-- The number 7 has the index 0. -/
theorem seven_mem_exactPower : 7 ∈ exactPower 0 := by
  change (1 : ℕ) ≤ 7 ∧ 2 ^ 0 ∣ 7 ∧ ¬ 2 ^ (0 + 1) ∣ 7
  decide

end CasCatalogue.Independent.FullExtensionTrials.BindersAdmission
