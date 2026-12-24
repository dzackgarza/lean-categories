/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.Units
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.RingTheory.SimpleRing.Basic
public import Mathlib.Data.Int.CharZero
public import Mathlib.Tactic.ComputeDegree
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public meta import LeanCategories.Catalogue.Semantics.Foundation.Evidence
public meta import LeanCategories.Catalogue.Semantics.Algebra.Units

@[expose] public section

/-!
# Evidence for nonzero polynomial expressions

The existing polynomial-domain evidence is kept at its reusable proof owner, independently
of the objects that use it. Both nonzero polynomials and finite polynomial-root subsets
require exactly this same nonvanishing obligation. Declaration names and proof procedures
are preserved from `Algebra/Polynomials.lean`.

Before choosing a proof case, the evidence reads the catalogue's closed
presentations through the existing `Units.readCatalogue` procedure. It reads
both the carrier and the exact selected coefficient dictionaries, and exposes
the public numeral and polynomial-map declarations by their definitions.
The original whole polynomial, coefficient map, and `p ≠ 0` obligation are
unchanged; only the existing degree, normalization, and injective-map criteria
are used. Mathlib's `polynomial_nf` reads constants through their selected algebra
map before collecting terms. Coefficients are reduced again after expansion,
because collecting like terms can create new multiples of the selected
characteristic, and resulting zero terms are removed. Constant polynomial
coefficients are read through `Polynomial.C_inj` before closed arithmetic.
-/

namespace CasCatalogue.Algebra.Polynomials

open CategoryTheory Polynomial
open Lean Elab Tactic

open Lean Elab Tactic in
/-- Close each remaining goal, a closed arithmetic fact about coefficients or degrees
(`Units.closedArithmeticEvidence`). Polynomial numerals in coefficients are the images
of their scalar numerals under `C`; `Polynomial.C_inj` reduces their equalities to the
scalar ring without requiring a separately supplied `Nontrivial` instance. -/
meta def closeCoefficientGoals : TacticM Unit := do
  for goal in ← getUnsolvedGoals do
    setGoals [goal]
    evalTactic (← `(tactic| try simp only [ne_eq,
      ← Polynomial.C_0, ← Polynomial.C_1, ← Polynomial.C_ofNat,
      ← Polynomial.C_eq_natCast, ← Polynomial.C_eq_intCast, Polynomial.C_inj]))
    unless (← getUnsolvedGoals).isEmpty do
      CasCatalogue.Algebra.Units.closedArithmeticEvidence

open Lean Elab Tactic in
/-- Put a closed polynomial expression in normal form: the catalogue's numerals evaluated
(`Units.evaluateNumerals`), coefficients reduced modulo the characteristic of `ℤ/n`, a constant
that reduces to `0` or `1` read as that element of `R[x]` (`C 0 = 0`, `C 1 = 1`), and the
expression expanded into a sum of monomials `C(c)·xᵏ` with like terms collected (Mathlib
`polynomial_nf`, using the existing coefficient algebra map). Newly collected coefficients
are reduced again and zero terms removed, so cancelling and nilpotent leading coefficients
disappear. This uses the standard polynomial normal form, rather than treating `C c` as an
independent ring variable. -/
meta def normalizePolynomial : TacticM Unit := do
  CasCatalogue.Algebra.Units.evaluateNumerals
  evalTactic (← `(tactic| try reduce_mod_char))
  evalTactic (← `(tactic| try simp only [map_zero, map_one]))
  evalTactic (← `(tactic| try polynomial_nf))
  evalTactic (← `(tactic| try reduce_mod_char))
  evalTactic (← `(tactic| try simp only
    [map_zero, map_one, zero_mul, mul_zero, zero_add, add_zero]))

open Lean Elab Tactic in
/-- `p ≠ 0` because `deg p = d` for a natural number `d` (`Polynomial.ne_zero_of_coe_le_degree`):
the degree of the closed expression is computed from its terms (Mathlib `compute_degree`), which
leaves the leading coefficient `≠ 0` as a closed arithmetic fact. -/
meta def nonzeroByDegree : TacticM Unit := do
  evalTactic (← `(tactic|
    refine Polynomial.ne_zero_of_coe_le_degree (n := ?_) (le_of_eq (Eq.symm ?_))))
  -- The degree `d` is the one `compute_degree` reads off `deg p = d`.
  let goals ← getGoals
  let some degreeGoal ← goals.findM? fun goal => return (← goal.getType).isAppOf ``Eq
    | throwError "no degree equation `deg p = d`"
  setGoals [degreeGoal]
  evalTactic (← `(tactic| compute_degree!))
  closeCoefficientGoals
  setGoals (← goals.filterM fun goal => return !(← goal.isAssigned))

/-- A ring map `f : R → S` out of a simple ring `R` (every division ring: `ℚ`, `ℝ`, `ℂ`) into a
ring with `0 ≠ 1` is injective: its kernel is a two-sided ideal of `R` not containing `1`, hence
`0` (Mathlib `RingHom.injective`). -/
theorem injective_of_isSimpleRing {R S : Type*} [NonAssocRing R] [IsSimpleRing R]
    [NonAssocSemiring S] (f : R →+* S) (h : (0 : S) ≠ 1) : Function.Injective f :=
  haveI := nontrivial_of_ne _ _ h
  f.injective

open Lean Elab Tactic in
/-- The evidence that a ring map `f : R → S` between closed rings is injective, by the structure
of `f` and of its domain:

* a map out of a simple ring (a division ring: `ℚ`, `ℝ`, `ℂ`) into a ring in which `0 ≠ 1`
  (`injective_of_isSimpleRing`; `0 ≠ 1` in `S` is a closed arithmetic fact);
* a map out of `ℤ` into a ring of characteristic zero: it is `n ↦ n · 1`, injective exactly in
  characteristic zero (Mathlib `RingHom.injective_int`);
* the structure map `R → A` of a faithful `R`-algebra (Mathlib `FaithfulSMul.algebraMap_injective`);
* the identity, and a composite of injective maps (`RingHom.coe_comp`, `Function.Injective.comp`).

It fails on a map not established to be injective (`ℤ → ℤ/n`). -/
meta partial def injectiveRingHomEvidence : TacticM Unit :=
  CasCatalogue.Evidence.closeByFirst m!"the ring map is not established to be injective"
    [do
      evalTactic (← `(tactic|
        refine CasCatalogue.Algebra.Polynomials.injective_of_isSimpleRing _ ?_))
      closeCoefficientGoals,
     do evalTactic (← `(tactic| exact RingHom.injective_int _)),
     do evalTactic (← `(tactic| exact FaithfulSMul.algebraMap_injective _ _)),
     do
      evalTactic (← `(tactic| rw [RingHom.coe_id]))
      evalTactic (← `(tactic| exact Function.injective_id)),
     do
      evalTactic (← `(tactic| rw [RingHom.coe_comp]))
      evalTactic (← `(tactic| refine Function.Injective.comp ?_ ?_))
      for goal in ← getGoals do
        setGoals [goal]
        injectiveRingHomEvidence]

open Lean Meta Elab Tactic in
/-- Replace the main goal `p ≠ 0` over the carrier `AddMonoidAlgebra R ℕ` by the same statement over
`Polynomial R` with the ring structure that instance search finds for `R`. The goal stays as it is
when `p` holds a term of another form. The kernel checks that both statements are equal by
definition. -/
meta def restateOverPolynomial : TacticM Unit := do
  let goal ← getMainGoal
  let target := (← instantiateMVars (← goal.getType)).consumeMData
  unless target.isAppOfArity ``Ne 3 do return
  let carrier := (← instantiateMVars (target.getArg! 0)).consumeMData
  unless carrier.isAppOfArity ``AddMonoidAlgebra 3 &&
      (carrier.getArg! 1).isConstOf ``Nat do
    return
  let R := carrier.getArg! 0
  unless (← synthInstance? (← mkAppM ``CommRing #[R])).isSome do return
  try
    let polynomial ← mkAppOptM ``Polynomial #[some R, none]
    let rec rebuild (fuel : Nat) (e : Expr) : TacticM (Option Expr) := do
      let e := (← instantiateMVars e).consumeMData
      match fuel with
      | 0 => return none
      | fuel + 1 =>
        if e.isAppOfArity ``HAdd.hAdd 6 then
          let some a ← rebuild fuel (e.getArg! 4) | return none
          let some b ← rebuild fuel (e.getArg! 5) | return none
          return some (← mkAppM ``HAdd.hAdd #[a, b])
        if e.isAppOfArity ``HMul.hMul 6 then
          let some a ← rebuild fuel (e.getArg! 4) | return none
          let some b ← rebuild fuel (e.getArg! 5) | return none
          return some (← mkAppM ``HMul.hMul #[a, b])
        if e.isAppOfArity ``HSub.hSub 6 then
          let some a ← rebuild fuel (e.getArg! 4) | return none
          let some b ← rebuild fuel (e.getArg! 5) | return none
          return some (← mkAppM ``HSub.hSub #[a, b])
        if e.isAppOfArity ``Neg.neg 3 then
          let some a ← rebuild fuel (e.getArg! 2) | return none
          return some (← mkAppM ``Neg.neg #[a])
        if e.isAppOfArity ``HPow.hPow 6 then
          unless (e.getArg! 1).isConstOf ``Nat do return none
          let some base ← rebuild fuel (e.getArg! 4) | return none
          return some (← mkAppM ``HPow.hPow #[base, e.getArg! 5])
        if e.isAppOfArity ``OfNat.ofNat 3 then
          let some n := (e.getArg! 1).rawNatLit? | return none
          return some (← mkAppOptM ``OfNat.ofNat
            #[some polynomial, some (mkRawNatLit n), none])
        if e.isAppOfArity ``Polynomial.X 2 then
          return some (← mkAppOptM ``Polynomial.X #[some R, none])
        if e.isAppOfArity ``DFunLike.coe 6 &&
            (e.getArg! 4).isAppOfArity ``Polynomial.C 2 then
          let constantMap ← mkAppOptM ``Polynomial.C #[some R, none]
          return some (← mkAppM ``DFunLike.coe #[constantMap, e.getArg! 5])
        if e.isAppOfArity ``Nat.cast 3 && (e.getArg! 2).nat?.isSome then
          return some (← mkAppOptM ``Nat.cast
            #[some polynomial, none, some (e.getArg! 2)])
        if e.isAppOfArity ``Int.cast 3 && (e.getArg! 2).int?.isSome then
          return some (← mkAppOptM ``Int.cast
            #[some polynomial, none, some (e.getArg! 2)])
        return none
    let p := target.getArg! 1
    let some newP ← rebuild (p.sizeWithoutSharing + 1) p | return
    let newZero ← mkAppOptM ``OfNat.ofNat
      #[some polynomial, some (mkRawNatLit 0), none]
    let newTarget ← mkAppM ``Ne #[newP, newZero]
    replaceMainGoal [← goal.change newTarget]
  catch _ =>
    return

open Lean Elab Tactic in
/-- The evidence that a closed polynomial `p ∈ R[x]` is nonzero, by the structure of `p`:

* `p` an expression in `x`, constants `C r`, numerals, `+`, `-`, `·`, `^` over a closed
  commutative ring `R` (`ℤ`, `ℚ`, `ℝ`, `ℂ`, `ℤ/n`): a polynomial is nonzero exactly when it has a
  degree `d ∈ ℕ`, i.e. a nonzero leading coefficient. The degree is read off the expression, and,
  when its naive leading terms cancel, off its normal form;
* `p = q.map f` the image of `q ∈ R[x]` along an injective ring map `f : R → S`: it is nonzero
  exactly when `q` is (Mathlib `Polynomial.map_ne_zero_iff`), so `q ≠ 0` is established by this
  procedure and the injectivity of `f` by `injectiveRingHomEvidence`.

It fails on the zero polynomial. -/
meta partial def nonzeroPolynomialEvidence : TacticM Unit :=
  CasCatalogue.Evidence.establish "R[x] ∖ {0}" do
    CasCatalogue.Algebra.Units.readCatalogue
    restateOverPolynomial
    nonzeroCases
where
  /-- A polynomial image retains its independent injectivity obligation. Other expressions
  use their degree, directly or after polynomial normalization. -/
  nonzeroCases : TacticM Unit := do
    let target := (← instantiateMVars (← getMainTarget)).consumeMData
    if target.isAppOfArity ``Ne 3 && (target.getArg! 1).isAppOfArity ``Polynomial.map 6 then
      nonzeroOfMap
    else
      CasCatalogue.Evidence.closeByFirst m!"the polynomial is not established to be nonzero"
        [nonzeroByDegree, do normalizePolynomial; nonzeroByDegree]
  /-- `q.map f ≠ 0` from `q ≠ 0` and the injectivity of `f`. -/
  nonzeroOfMap : TacticM Unit := do
    let target := (← instantiateMVars (← getMainTarget)).consumeMData
    unless target.isAppOfArity ``Ne 3 && (target.getArg! 1).isAppOfArity ``Polynomial.map 6 do
      throwError "not the image of a polynomial along a ring map"
    evalTactic (← `(tactic| refine (Polynomial.map_ne_zero_iff ?_).mpr ?_))
    for goal in ← getGoals do
      setGoals [goal]
      if (← instantiateMVars (← goal.getType)).consumeMData.isAppOf ``Function.Injective then
        injectiveRingHomEvidence
      else
        nonzeroCases

end CasCatalogue.Algebra.Polynomials
