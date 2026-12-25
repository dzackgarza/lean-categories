module

public import LeanCategories.Foundation.MonoSubsets.Basic
public import LeanCategories.Foundation.RankedPower.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import LeanCategories.Foundation.MonoSets.Basic
public import LeanCategories.Foundation.MonoSets.InstDecidableInjectiveOfFintypeOfDecidableEq

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The injective words of length `k` in `n` letters, in the order of `mixedRadix`, where the last
letter changes fastest. -/
def injectionWords (k n : ℕ) : List (Fin k → Fin n) :=
  ((List.finRange (n ^ k)).map (mixedRadix n k).symm).filter fun w => decide (Function.Injective w)

end LeanCategories.Foundation.MonoSets
