module

public import LeanCategories.Modules.BasedVectors.Basic
public import LeanCategories.Modules.BasedVectors.PermutedBasedVecFrame

@[expose] public section

/-!
# The standard and the permuted basis of Rⁿ

Two permutations give the same object only when they are equal. The zero ring is excluded, because
every permuted basis is the standard one there.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- Two permutations give the same object only when they are equal. The zero ring is excluded,
because every permuted basis is the standard one there. -/
theorem permutedBasedVec_inj (R : Type) [Ring R] [Nontrivial R] (n : ℕ) (σ τ : Equiv.Perm (Fin n)) :
    permutedBasedVec R n σ = permutedBasedVec R n τ ↔ σ = τ := by
  refine ⟨fun h => ?_, fun h => by rw [h]⟩
  refine Equiv.ext fun i => ?_
  have hobj : (permutedBasedVec R n σ).obj = (permutedBasedVec R n τ).obj :=
    congrArg (fun X => X.obj) h
  injection hobj with _ _ hhom
  have h1 : (permutedBasedVec R n σ).obj.hom (Finsupp.single i 1)
      = (permutedBasedVec R n τ).obj.hom (Finsupp.single i 1) :=
    congrArg (fun f => f (Finsupp.single i 1)) hhom
  rw [permutedBasedVec_frame, permutedBasedVec_frame] at h1
  by_contra hne
  have h2 : (Pi.single (σ i) (1 : R) : Fin n → R) (σ i)
      = (Pi.single (τ i) (1 : R) : Fin n → R) (σ i) := congrFun h1 (σ i)
  rw [Pi.single_eq_same, Pi.single_eq_of_ne hne] at h2
  exact one_ne_zero h2

end LeanCategories.Modules
