module

public import LeanCategories.Foundation.RankedSet.Basic
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Data.Nat.Count
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Nat.Find
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.SetTheory.Cardinal.Finite

@[expose] public section

/-!
# The ranking of the rationals

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The code of a rational z/d in lowest terms. -/
def ratCode (q : ℚ) : ℕ := Nat.pair (Equiv.intEquivNat q.num) q.den

/-- The natural numbers that are the code of a rational. -/
def IsRatCode (c : ℕ) : Prop :=
  0 < (Nat.unpair c).2 ∧
    (Equiv.intEquivNat.symm (Nat.unpair c).1).natAbs.Coprime (Nat.unpair c).2

instance : DecidablePred IsRatCode := fun _ => inferInstanceAs (Decidable (_ ∧ _))

end LeanCategories.Foundation
