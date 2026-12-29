# Implementation Plan: Scheme and stack geometry

**Branch**: `007-scheme-and-stack-geometry` (work lands on `main`) | **Date**: 2026-11-25 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/007-scheme-and-stack-geometry/spec.md`

Revision of record: `a3a66fba`. Decisions D1–D10 are in [research.md](research.md); the
validation runs in [quickstart.md](quickstart.md).

## Summary

Starting with schemes over a base and the dimension of varieties, construct
the sheaves, divisors, blowups, covers and resolutions used in families.
Descent leads to algebraic and quotient stacks, deformations, log pairs,
KSBA moduli and stable pointed curves. A client can then compare absolute
and relative schemes, reductions and sheaves using the registered functors.

## Mathematical inputs and examples

Reuse the generated interfaces of [feature 012](../012-category-interfaces/spec.md)
for schemes, schemes over a ring, varieties, embedded schemes, quasicoherent
sheaves, divisors and line bundles. The subsequent `algebraic-stacks.*`
and `log-pairs.*` interfaces use the results here.

In v3.106, T021–T032 apply the fixed [scheme statements](../010-public-api-functorial-transport/api-obligations.md)
036-A01–A04 and 037-A01–A05 on their full domains. Use the public declarations
in `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/` and supply
any missing statement in its category's own module. T571 compares Spec
and base change, the reduction map and the Fitting criteria for sheaves.
T569 registers the structural maps for stacks, pairs and stable graphs.

**Rules for every task.**

- Read the [formalization rules](../../AGENTS.md) first. Search Mathlib and `LeanCategories/` for each notion before it is defined; use an existing definition through a theorem or an abbreviation and do not state it twice.
- Paths in a description are relative to `LeanCategories/`. New declarations are in the namespace `LeanCategories.AlgebraicGeometry` unless a task names another one. Use the stated name for each new declaration.
- A file `XTests.lean` holds only assertions: `example` declarations proved from the public declarations. The acceptance command `just test-file LeanCategories/<file>` ends with exit code 0 and prints no warning.
- A definition is never a field that stands for a missing theorem. A theorem that is used and not proved here appears as an explicit hypothesis with its name, never as an axiom.
- Algebraicity, properness and separatedness of moduli stacks, resolution of singularities and the minimal model programme are not proved and not assumed (research D2).

**Notation.** `Sch/S` is Mathlib `Over S` for `S : Scheme.{u}`. The fppf topology on it is `S.overGrothendieckTopology (@Flat ⊓ @LocallyOfFinitePresentation)`, and on all schemes it is `Scheme.fppfTopology`. A category fibred in groupoids is a `Pseudofunctor` `LocallyDiscrete (Over S)ᵒᵖ ⥤ᵖ Cat` (notation after `open CategoryTheory.Bicategory`) whose values are groupoids; `Pseudofunctor.IsPrestack`, `IsStack` and `DescentData` are Mathlib's. ω^{[m]} is the reflexive hull of ω^{⊗m}. `k` is a field.

**Mathlib facts that the tasks rely on.** Present: `IsProper`, `Flat`, `IsFinite`, `IsSeparated`, `Smooth`, `Etale`, `FormallyUnramified`, `LocallyOfFiniteType`, `LocallyOfFinitePresentation`, `Scheme.IdealSheafData`, `Scheme.Birational`, `IsRegularLocalRing`, `topologicalKrullDim`, `Pseudofunctor.CoGrothendieck`, `Limits.CategoricalPullback`, `Functor.relativelyRepresentable`, `GrpObj`, `ModObj`, `TrivSqZeroExt`, `Algebra.Extension.cotangentComplex`, `Algebra.H1Cotangent`, `reesAlgebra`. The planned constructions include blowups, algebraic spaces and stacks, scheme torsors, demi-normal schemes, discrepancies, the full cotangent complex and stable curves.

See [plan.json](plan.json) for dependencies and estimates and [tasks.md](tasks.md) for the acceptance checks and evidence.

## Technical Context

**Language/Version**: Lean 4, toolchain of `lean-toolchain`
**Primary Dependencies**: Mathlib (`AlgebraicGeometry.Scheme`, `Morphisms/*`, `Sites/*`, `IsStack`, `Functor.IsFibered`, `Extension.cotangentComplex`)
**Storage**: Lean source under `LeanCategories/AlgebraicGeometry/` and `LeanCategories/Schemes/`
**Testing**: tier-1 elaboration of each changed module and its test module; `just test` at the milestone
**Target Platform**: Linux, research image `ghcr.io/dzackgarza/sage:develop`
**Project Type**: Lean library (formal mathematics)
**Performance Goals**: tier-1 loop of each change under 300 s
**Constraints**: one Lean process through the machine-wide admission mechanism (see E10); no `sorry`, no project axiom
**Scale/Scope**: 3 issues; 16 requirements; the tasks and their budgets are in [tasks.md](tasks.md)

## Constitution Check

| Article | Check for this feature | Status |
| --- | --- | --- |
| M1, M2 | Each definition read from its source (D3, D4, D7, D8) | Contract O of feature 003 |
| M3 | No `sorry`, no axiom; no deep theorem stands as an axiom | D2; T020 |
| M4 | Properties on morphisms; curves and surfaces as values of one family | FR-001, FR-002 |
| M5, M6 | Total constructions; chosen data (roots of covers, atlases) are data | FR-004, FR-006 |
| M7 | Registry rows of the new categories; no duplicate of 001's rows | T019 |
| M8 | Search before authoring; Mathlib first | Contract O |
| M9 | Consumer intake, at once | D1 |
| M10–M13 | Independent review; records under LC-05, LC-11, LC-12 | Contract O |
| E1–E10 | Tier 1 per change; logs and timing of feature 001 T001–T003 | Checks |

Gate result: pass.

## Current source state

Observed at `a3a66fba` by module listing and name search; each task starts from the source at its
own revision.

| Item | In the source | Missing |
| --- | --- | --- |
| relative Spec and Proj | `AlgebraicGeometry/RelativeSpec/`, `AlgebraicGeometry/RelativeProj/` (#22) | none for this feature |
| varieties | `Schemes/Varieties.lean`, `AlgebraicGeometry/ClassicalVariety.lean` | comparison with D3; the dimension family |
| divisors | `Schemes/Divisors.lean` and data modules (corpus units pending in 002 T029, T030) | reflexive powers; $\mathbb Q$-divisors; demi-normal data |
| blowups | name hits in 7 modules | the universal property at its owner |
| stacks | `IsStack` uses in 25 modules | algebraic spaces and stacks, quotient stacks, moduli problems |
| pairs and KSBA | none found by name | all of FR-010–FR-013 |
| stable graphs | none found by name | all of FR-014 |

## Contract

Each task applies Contract O of [feature 003](../003-arithmetic-lattice-foundations/plan.md#unit-contract).

## Project Structure

```text
specs/007-scheme-and-stack-geometry/
├── spec.md
├── plan.md
├── research.md
├── quickstart.md
├── checklists/requirements.md
└── tasks.md
```

**Structure Decision**: schemes and sheaves under `AlgebraicGeometry/` and `Schemes/`; stacks,
moduli and pairs under a new `AlgebraicGeometry/Stacks/` and `AlgebraicGeometry/Pairs/` (M4).

## Complexity Tracking

No constitution violation needs justification.
