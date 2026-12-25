module

public import LeanCategories.Modules.BasedVectors.Basic
public import LeanCategories.Modules.BasedVectors.PermutedBasedVecOne
public import LeanCategories.Modules.BasedVectors.PermutedBasedVecInj

@[expose] public section

/-!
# The standard and the permuted basis of Rⁿ

A permutation that moves an index gives another object on the same module: the basis is data.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- A permutation that moves an index gives another object on the same module: the basis is data. -/
theorem permutedBasedVec_ne (R : Type) [Ring R] [Nontrivial R] (n : ℕ) (σ : Equiv.Perm (Fin n))
    (h : σ ≠ 1) : permutedBasedVec R n σ ≠ basedVec R n := by
  intro heq
  rw [← permutedBasedVec_one R n] at heq
  exact h ((permutedBasedVec_inj R n σ 1).mp heq)

end LeanCategories.Modules
