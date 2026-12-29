# Implementation Plan: Manifolds, Hodge theory and period constructions

**Branch**: `008-manifolds-hodge-and-periods` (work lands on `main`) | **Date**: 2026-11-25 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/008-manifolds-hodge-and-periods/spec.md`

Revision of record: `a3a66fba`. Decisions D1–D9 are in [research.md](research.md); the
validation runs in [quickstart.md](quickstart.md).

## Summary

Construct the period domain, its orthogonal action, quotient stack and
Heegner divisors. Use local systems, monodromy and polarized variations to
define the period map and the Coble target. Compare Baily–Borel, toroidal
and semitoroidal compactifications. For Kulikov degenerations identify
the integral-affine dual complex.

## Mathematical inputs and examples

Feature 002 provides complex manifolds and integral-affine atlases (T124),
complex analytic spaces (T125), the variation on a period domain (T043),
divisor classes (T044), intersections (T049) and semifans (T117).
Feature 003 supplies the weight-two Hodge structures and Type IV domains
of T036–T037 with T526, T529 and T530. Use the Wythoff functor from
feature 006 T006 and T510 and the scheme and stack constructions of
feature 007. The `period-domains.*`, `hodge-structures.*`,
`complex-manifolds.*` and `algebraic-surfaces.*` interfaces of
[feature 012](../012-category-interfaces/spec.md) use the same declarations.

In v5.470 recover the surface lattices of ℙ¹ × ℙ¹ and point blowups. In
v5.471 use the blowup in nine base points and the rank-eight classification
to identify the Mordell–Weil lattice. Register the functor on elliptic
surfaces with a section along with the period and surface functors.

**Rules for every task.**

- Read the [formalization rules](../../AGENTS.md) first. Search Mathlib and `LeanCategories/` for each notion before it is defined.
- Use the stated name for each new declaration. Paths in a description are relative to `LeanCategories/`.
- `just test-file FILE` ends with exit code 0 and prints no warning. Test files contain only `example` declarations.
- Torelli theorems, surjectivity and extension of period maps, finite generation of rings of modular forms and the Hodge index theorem are not proved here. Where a statement needs one of them, it is an explicit hypothesis of that statement; no axiom is added.

**Conventions.** T is an even lattice of signature (2, n), n ≥ 1, with form (−,−). The period domain Ω_T is the set of lines [ω] in P(T_ℂ) with (ω, ω) = 0 and (ω, ω̄) > 0, as in `latticePeriodDomainData`. E₈ and other root lattices are negative definite; L(m) is L with the form multiplied by m; U is the hyperbolic plane with basis e, f, (e, f) = 1. O⁺(T) is the subgroup of O(T) that maps each component of Ω_T to itself. ℍ is the upper half plane.

See [plan.json](plan.json) for dependencies and estimates and [tasks.md](tasks.md) for the acceptance checks and evidence.

## Technical Context

**Language/Version**: Lean 4, toolchain of `lean-toolchain`
**Primary Dependencies**: Mathlib (`Geometry/Manifold`, `Analysis/Complex`, `QuadraticForm/Signature`, `Topology/Covering`)
**Storage**: Lean source under `LeanCategories/Geometry/`, `LeanCategories/Analytic/` and `LeanCategories/Lattices/Valued/`
**Testing**: tier-1 elaboration of each changed module and its test module; `just test` at the milestone
**Target Platform**: Linux, research image `ghcr.io/dzackgarza/sage:develop`
**Project Type**: Lean library (formal mathematics)
**Performance Goals**: tier-1 loop of each change under 300 s
**Constraints**: one Lean process through the machine-wide admission mechanism (see E10); no `sorry`, no project axiom
**Scale/Scope**: 2 issues; 16 requirements; the tasks and their budgets are in [tasks.md](tasks.md)

## Constitution Check

| Article | Check for this feature | Status |
| --- | --- | --- |
| M1, M2 | Each statement read from its source (D4–D9) | Contract O of feature 003 |
| M3 | No `sorry`, no axiom; no deep theorem stands as an axiom | D1; T017 |
| M4 | Period domains on the lattice owner; analytic objects on the analytic owner | Files per task |
| M5, M6 | Chosen components, markings and cone decompositions are data | FR-001, FR-006, FR-009 |
| M7 | Registry rows of the new categories | T016 |
| M8 | Search before authoring | Contract O |
| M9 | Consumer intake, at once | D1 |
| M10–M13 | Independent review; records under LC-05, LC-11, LC-12 | Contract O |
| E1–E10 | Tier 1 per change; logs and timing of feature 001 T001–T003 | Checks |

Gate result: pass.

## Current source state

Observed at `a3a66fba` by name search; each task starts from the source at its own revision.

| Item | In the source | Missing |
| --- | --- | --- |
| Type-IV domains | `Lattices/Valued/{PeriodDomainData,K3PeriodDomainData}.lean` (003 T037 owns the set level) | complex-manifold structure; group action; quotient stack |
| Baily–Borel | name hits in 10 modules | the boundary poset and the Proj construction at one owner |
| local systems, VHS | none found by name | all of FR-004, FR-005 |
| Kulikov | none found by name | all of FR-011, FR-012 |
| Néron–Severi | name hits (`Picard`) in 15 modules | the lattice extraction of FR-013 |
| Mordell–Weil | none found by name | all of FR-014 |

## Contract

Each task applies Contract O of [feature 003](../003-arithmetic-lattice-foundations/plan.md#unit-contract).

## Project Structure

```text
specs/008-manifolds-hodge-and-periods/
├── spec.md
├── plan.md
├── research.md
├── quickstart.md
├── checklists/requirements.md
└── tasks.md
```

**Structure Decision**: period domains and lattice extraction at the lattice owners; local
systems, variations, period maps, compactifications and degenerations under `Geometry/` and
`Analytic/` (M4).

## Complexity Tracking

No constitution violation needs justification.
