module

public import LeanCategories.Foundation.MonoSubsets.InjectionWords.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The list has `n (n - 1) ⋯ (n - k + 1)` words.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The list has `n (n - 1) ⋯ (n - k + 1)` words. -/
theorem length_injectionWords (k n) : (injectionWords k n).length = n.descFactorial k := by
  classical
  rw [injectionWords, ← List.countP_eq_length_filter, List.countP_map,
    List.countP_eq_length_filter,
    ← List.toFinset_card_of_nodup ((List.nodup_finRange _).filter _),
    List.toFinset_filter, List.toFinset_finRange]
  simp only [Function.comp_apply, decide_eq_true_eq]
  rw [← Fintype.card_subtype (fun i => Function.Injective ((mixedRadix n k).symm i)),
    Fintype.card_congr ((mixedRadix n k).symm.subtypeEquiv fun _ => Iff.rfl),
    Fintype.card_congr (Equiv.subtypeInjectiveEquivEmbedding _ _),
    Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]

end LeanCategories.Foundation.MonoSets
