# Plan: rankings, product traversal and frames

**Feature:** [specification](spec.md). **Signatures:** [interface.md](interface.md). **Records:** `records/<milestone>.md`.

## Summary

The feature corrects the positions of an enumerated object, adds ranked sets with computable operations, defines the traversal of a power once, and moves it to modules by a bijection. Later parts add the finitely supported case and the rationals. The ranked, framed, polynomial and rational publications each follow the mathematical capabilities they expose.

## Technical context

| Field | Content |
|---|---|
| Lean and Mathlib | the pair that `lean-toolchain` and `lake-manifest.json` of this repository fix |
| Reused in this repository | `EnumeratedSetCat`, `CountableSetCat`, `RankingData`, `SelectedOrderType` (`Foundation/Sets.lean`); `rankedFin`, `rankedCountable`, `rankedOrdinal` (`Catalogue/Semantics/Foundation/Rankings.lean`); `vectors` (`Catalogue/Semantics/Algebra/LinearAlgebra.lean`); `BasedModule`, `Coord` (`Modules/TruncatedResolutions.lean`); derivation rows (`Catalogue/Registry/Computation.lean`) |
| Reused from Mathlib | `Encodable.decode₂`, `Encodable.ofCountable`, `Equiv.intEquivNat`, `Nat.pair`, `Nat.count`, `Nat.digits`, `finFunctionFinEquiv`, `Fin.revPerm`, `List.Nat.antidiagonalTuple`, `Finsupp.linearEquivFunOnFinite`, `Finsupp.domLCongr`, `RingHom.pi`, `Module.compHom`, `AddCommGroup.uniqueIntModule`, `Nat.factorization`, `Nat.nth`, `Nat.find`, `Polynomial.basisMonomials`, `Polynomial.aeval`, `MvPolynomial.uniqueAlgEquiv`, `CompleteOrthogonalIdempotents` |
| Proved here because Mathlib has no theorem for it | the length of `List.Nat.antidiagonalTuple n s` and the sum of these lengths (T004) |
| Checks | `just test-file FILE` for one module; `just test-commit`; `just test-push` |

`LeanCategories/Foundation` does not import the catalogue. Definitions and laws are in `Foundation`, `Modules` and `Algebra`; the catalogue modules add rows and the law namespaces.

## Constitution check

| Article | How the plan meets it |
|---|---|
| M1, M13: one owner of each definition | The traversal is defined in `Foundation/RankedPower.lean`. Tuples reuse the object `obj.sets.vectors`; no second object row is made. |
| M2, M8: reuse and full generality | Existing encodings, rankings and bases are used. The power is defined for every factor and every exponent, the frame for every ring with a ranked carrier, commutative or not. |
| M3: no gaps in proofs | No `sorry`, no axiom outside `propext`, `Classical.choice`, `Quot.sound`; values are proved by evaluation without `native_decide`. |
| M4: transport is composition | Module enumerations are the composite of the coordinate bijection and the enumeration of the power, in a file of their own. |
| M5: exact domains | `nth` takes a proof that the position is realized. No default value and no option type is returned. |
| M6: chosen data stays data | Countable and enumerated sets, free modules and modules with a basis are separate categories. |
| E1, E2: tests at the public interface | Each task has value theorems and one control that separates two possible readings. |

## Files and order

| Task | File | Milestone |
|---|---|---|
| T001 | `Foundation/Sets.lean`, `Catalogue/Semantics/Foundation/Rankings.lean` | v1.6 |
| T002 | `Foundation/RankedSet.lean` | v1.6 |
| T006 | `Foundation/RankedSet.lean` | v1.21 |
| T003 | `Foundation/Tuples.lean` | v1.20 |
| T004, T005 | `Foundation/RankedPower.lean` | v1.20 |
| T006 | `Foundation/RankedPower.lean` | v1.21 |
| T007 | `Foundation/EnumerationChoice.lean` | v1.21 |
| T008 | `Catalogue/Semantics/Foundation/RankedConstructions.lean`, `Demo/Rankings.lean` | v1.21 |
| T023 | `Modules/TruncatedResolutions.lean`, `Catalogue/Syntax.lean`: arbitrary rings | v1.8 |
| T009 | `Modules/BasedVectors.lean` | v1.8 |
| T010 | `Modules/FrameComparison.lean` | v1.8 |
| T014 | `Modules/FrameComparison.lean` | v1.22 |
| T011 | `Foundation/Enumeration/OfCoordinates.lean` | v1.8 |
| T012 | `Algebra/PowerRing.lean` | v1.22 |
| T013 | `Algebra/ForgetfulRoutes.lean` | v1.22 |
| T015 | `Modules/FromAction.lean` | v1.23 |
| T026 | `Modules/FromAction.lean`, `Catalogue/Semantics/Modules/FromAction.lean` | v1.23 |
| T016 | `Catalogue/Semantics/Modules/Frames.lean`, `Catalogue/Semantics/Enumeration/OfCoordinates.lean` | v1.23 |
| T017 | `Demo/Frames.lean` and publication | v1.23 |
| T020 | `Foundation/RankedFinSupp.lean` | v1.14 |
| T024 | `Foundation/RankedFinSupp.lean` | v1.26 |
| T021 | `Modules/IndexedFrames.lean`, `Foundation/Enumeration/OfCoordinates.lean` | v1.26 |
| T025 | `Algebra/PolynomialFree.lean` | v1.26 |
| T022 | rows, `Demo/Polynomials.lean` and publication | v1.26 |
| T018, T019 | `Foundation/RankedRationals.lean`, `Demo/Rationals.lean`, publication | v1.17 |

Paths are relative to `LeanCategories/`. The task list orders milestones by prerequisites. Tasks within each milestone run in table order. Every new module is added to `LeanCategories/All.lean` by the task that writes it.

The version-1 outcomes now occupy v1.6, v1.20, v1.21, v1.8, v1.22, v1.23, v1.14, v1.26 and v1.17 in dependency order. The labels identify outcomes; the task list gives their execution order.

## Decisions

- **Two enumerated categories.** `EnumeratedSetCat` allows an encoding with gaps and stays the owner of the operations, because existing rows and consumers use it. `RankedSet` holds the enumerations without gaps, on which `nth` and `indexOf` are computable and every construction of this feature is defined. The functor between them is fully faithful and changes nothing on carriers.
- **`decode₂` instead of `decode`.** Only `decode₂` is empty outside the image of the encoding. With `decode` the equation `indexOf (nth k) = k` is false in general.
- **Diagonal order for denumerable factors.** The order by sum of ranks gives every tuple a finite position and has a closed form.
- **Prime exponents for finite support over an infinite ring.** The rank has a closed form in both directions, and inserting a coefficient multiplies by a prime power.
- **Digits for finite support over a finite ring.** A finite ring has no element for a large exponent, so the formula with primes leaves gaps. The digits in base `b` leave none. `RankedSet.finSuppOf` chooses between the two by the order type of the ring, and a user writes one name.
- **The composite has its own file.** A frame enumeration needs a fact on modules and a fact on sets. If it stood in a file on modules, that file would name an order; if it stood with the traversal, sets would depend on modules.
- **Arbitrary rings.** Free modules, coordinates and actions use the left multiplication only. The registry rows of modules with a basis take a ring; a commutative ring is accepted through its functor to rings.
- **The surface constructor of a module from an action takes matrices.** The general construction takes a ring homomorphism, which is not finite data. For a power ring acting on tuples it is a family of matrices with two equations, which are decided.
