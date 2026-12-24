module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.RankedSet.Basic
public import LeanCategories.Foundation.RankedPower.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.Fin.VecNotation

@[expose] public section

/-!
# Transport of a ranking along a bijection

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

open CategoryTheory

/-- The ranking of `E` carried back along a bijection onto its carrier. -/
def RankedSet.transport (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) : RankedSet :=
  ⟨Y, E.shape, ⟨c.trans E.ranking.rank⟩⟩

end LeanCategories.Foundation
