module

public import LeanCategories.Foundation.MonoSubsets.InjectionWords.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The list has exactly the injective words.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The list has exactly the injective words. -/
theorem mem_injectionWords {k n} (w : Fin k → Fin n) : w ∈ injectionWords k n ↔ Function.Injective w
    := by
  simp only [injectionWords, List.mem_filter, List.mem_map, List.mem_finRange, true_and,
    decide_eq_true_eq]
  constructor
  · exact And.right
  · intro hw
    refine ⟨?_, hw⟩
    exact ⟨(mixedRadix n k) w, (mixedRadix n k).symm_apply_apply w⟩

end LeanCategories.Foundation.MonoSets
