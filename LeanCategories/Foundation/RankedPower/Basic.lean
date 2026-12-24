module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.RankedSet.Basic
public import Mathlib.Data.Fin.Tuple.NatAntidiagonal
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.Nat.Choose.Basic

@[expose] public section

/-!
# Positions in a finite power and the number of tuples with a given sum

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

open CategoryTheory

def powerShape (s : SelectedOrderType) (n : ℕ) : SelectedOrderType :=
  match n, s with
  | 0,     _         => .finite 1
  | k + 1, .finite m => .finite (m ^ (k + 1))
  | _ + 1, .omega    => .omega

/-- Mixed radix with the last coordinate least significant. -/
def mixedRadix (m n : ℕ) : (Fin n → Fin m) ≃ Fin (m ^ n) :=
  (Equiv.arrowCongr Fin.revPerm (Equiv.refl (Fin m))).trans finFunctionFinEquiv

/-- Number of tuples in `ℕⁿ` with sum less than `s`, for `n ≥ 1`. -/
def diagonalOffset (n s : ℕ) : ℕ := Nat.choose (s + n - 1) n

/-- The largest `s` with `diagonalOffset n s ≤ k`. -/
def diagonalTotal (n k : ℕ) : ℕ := Nat.findGreatest (fun s => diagonalOffset n s ≤ k) k

end LeanCategories.Foundation
