# Implementation Plan: The algebraic categories of the catalogue

> **Task numbers.** A task number of this feature that is not in [tasks.md](tasks.md) is a former task. [replaced-tasks.md](replaced-tasks.md) states which items of the category catalogue hold its content and in which scope they are done, or its successor. The [structured plan](plan.json) orders the tasks shown in [tasks.md](tasks.md).

**Branch**: `009-algebraic-category-catalogue` (work lands on `main`) | **Date**: 2026-11-25 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/009-algebraic-category-catalogue/spec.md`

Revision of record: `a3a66fba`. Decisions D1–D8 are in [research.md](research.md); the validation
runs in [quickstart.md](quickstart.md). Paths are relative to `LeanCategories/`. `Sem/` is
`Catalogue/Semantics/`.

## Summary

In v2.106, classify seven operations on modules with a chosen splitting
into free and torsion parts. In v3.107 a client can trace a registered
algebraic object to its underlying set. This second result also needs
the categories of rings, groups, modules, complexes and algebras delivered
by [feature 012](../012-category-interfaces/spec.md). The table in
[replaced-tasks.md](replaced-tasks.md) identifies their original tasks.
T013 checks the entire path of functors for each category in FR-001–FR-008.
T014 records the results of those checks and the five success criteria.

## Certified modules and operations

**Definition.** Let R be an integral domain. A certified module is (M, F, T, φ): an R-module M, a free R-module F of finite rank, an R-module T in which each element is killed by a nonzero element of R, and an isomorphism φ : F ⊕ T ≅ M. A morphism of certified modules is an R-linear map of the modules M and need not respect F and T. T is isomorphic to the torsion submodule of M and F to M modulo torsion, but F as a submodule of M is a choice. T is not assumed finitely generated.

**Classification of the operations (FR-003).** The named task proves each entry.

| Operation | Result is certified | Outside the hypothesis |
| --- | --- | --- |
| kernel | over a principal ideal domain (T005) | the kernel of (2, 1+√−5) : R² → R over R = ℤ[√−5] (T507) |
| image | over a principal ideal domain (T005) | the image of the same map (T507) |
| cokernel | over a principal ideal domain (T502) | the cokernel of an explicit R² → R² over ℤ[√−5] (T507) |
| tensor product | always (T503) | |
| Hom(M, M') | when the torsion part of M is finitely generated (T504) | End of ⊕ₚ ℤ/p over ℤ (T504) |
| localization S⁻¹ | for each multiplicative set S without 0 (T505) | with 0 ∈ S the ring is zero and is not a domain |
| base change R → R' | for an injective map to an integral domain (T506) | ℤ[√−5][x] → ℤ[√−5], x ↦ 0 (T506) |

**Rules.** Read the [formalization rules](../../AGENTS.md) first. The declarations are in the namespace `LeanCategories.Modules`. Each theorem states the splitting of its output as an existence statement or by an explicit constructor and never as a field of a structure. `just test-file FILE` ends with exit code 0 and prints no warning.

See [plan.json](plan.json) for dependencies and estimates and [tasks.md](tasks.md) for the acceptance checks and evidence.

## Technical Context

**Language/Version**: Lean 4, toolchain of `lean-toolchain`
**Primary Dependencies**: Mathlib (`RingTheory`, `Algebra/Category`, `GroupTheory/PresentedGroup`, `RepresentationTheory/Rep`, `Algebra/Homology`, `LinearAlgebra/CliffordAlgebra`)
**Storage**: Lean source under `LeanCategories/Algebra/`, `RingTheory/`, `Modules/`, `Homological/` and `Catalogue/Semantics/`
**Testing**: tier-1 elaboration of each changed module and its test module; `just test` at the milestone
**Target Platform**: Linux, research image `ghcr.io/dzackgarza/sage:develop`
**Project Type**: Lean library (formal mathematics and its registry)
**Performance Goals**: tier-1 loop of each change under 300 s
**Constraints**: one Lean process through the machine-wide admission mechanism (see E10); no `sorry`, no project axiom
**Scale/Scope**: 8 issues; 11 requirements; the tasks and their budgets are in [tasks.md](tasks.md)

## Constitution Check

| Article | Check for this feature | Status |
| --- | --- | --- |
| M1, M2 | Every category is mathematics of this repository, read from its source | Contract F of feature 005 |
| M3 | No `sorry`, no project axiom | T014 |
| M4 | Each category at its generating level; inheritance by structural functors | FR-001, FR-010 |
| M5, M6 | Total operations; chosen normalizations, Euclidean structures and splittings are data | D2, D3 |
| M7 | One registry row per category; corpus owners reused | FR-008, FR-010 |
| M8 | Search before authoring, recorded in the issue | Contract F |
| M9 | Feature 001 T068 takes T001 at once | D1 |
| M10–M13 | Independent review; records | Contract F |
| E1–E10 | Tier 1 per change; logs and timing of feature 001 T001–T003 | Checks |

Gate result: pass.

## Current source state

Observed at `a3a66fba` by listing the category IDs of the registry and module names.

| Item | In the source | Missing |
| --- | --- | --- |
| divisibility tower | `cat.commutative_rings`, `cat.fields`, `cat.division_rings`; `Algebra/Euclidean.lean` | `cat.integral_domains`, UFDs with normalization, PIDs, Euclidean domains |
| ideals and fractions | `cat.ideals_r`; `Algebra/{Ideals,FractionalIdeals}.lean` | quotient constructor with its universal property; localization and completion rows |
| groups | `cat.groups`, `cat.subobjects_groups`, `cat.arrows_groups`, `cat.core_groups`; `Algebra/{GroupKernel,GroupProduct,GroupPullback}.lean` | $G$-sets, presentations, invariant factors |
| modules | `cat.modules_r`, `cat.torsion_free_modules`, `cat.freemodules`, `cat.finitelygeneratedmodules` | certified splittings; $G$-modules |
| complexes | `Homological/`, `Modules/ChainComplexModel.lean` | registry rows of the complex category and homology functors |
| algebras | `cat.algebras`; `Algebra/{GradedAntiderivation,FreeAlgebras}.lean` | graded, dg, Clifford and exterior rows |

## Project Structure

```text
specs/009-algebraic-category-catalogue/
├── spec.md
├── plan.md
├── research.md
├── quickstart.md
├── checklists/requirements.md
└── tasks.md
```

**Structure Decision**: the existing owners; rows in `Catalogue/Semantics/Algebra/` and
`Catalogue/Semantics/Modules/`.

## Complexity Tracking

No constitution violation needs justification.
