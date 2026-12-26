module

public import LeanCategories.Foundation.MonoSubsets.InjectionWords.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

No word occurs twice.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- No word occurs twice. -/
theorem injectionWords_nodup (k n) : (injectionWords k n).Nodup := by
  exact ((List.nodup_finRange _).map (Equiv.injective _)).filter _

end LeanCategories.Foundation.MonoSets
