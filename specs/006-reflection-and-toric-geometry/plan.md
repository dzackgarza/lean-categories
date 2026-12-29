# Implementation Plan: Reflection, fan and toric geometry

**Branch**: `006-reflection-and-toric-geometry` (work lands on `main`) | **Date**: 2026-11-25 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/006-reflection-and-toric-geometry/spec.md`

Revision of record: `a3a66fba`. Decisions D1–D8 are in [research.md](research.md); the
validation runs in [quickstart.md](quickstart.md).

## Summary

From the chambers, cones and fans on `main`, the feature folds Lorentzian chambers, adds the
bounded Vinberg computation, coarsens Coxeter fans by the Wythoff construction, realizes fans as
toric schemes by a covariant functor, and defines the charge of Looijenga pairs.

## Technical Context

**Language/Version**: Lean 4, toolchain of `lean-toolchain`
**Primary Dependencies**: Mathlib (`PointedCone`, `CoxeterSystem`, `AlgebraicGeometry.Scheme`, `MonoidAlgebra`)
**Storage**: Lean source under `LeanCategories/Lattices/Valued/` (folding, Vinberg, Wythoff) and `LeanCategories/AlgebraicGeometry/Toric/`
**Testing**: tier-1 elaboration of each changed module and its test module; `just test-push` at the milestone
**Target Platform**: Linux, research image `ghcr.io/dzackgarza/sage:develop`
**Project Type**: Lean library (formal mathematics)
**Performance Goals**: tier-1 loop of each change under 300 s
**Constraints**: one Lean process through the machine-wide admission mechanism (see E10); no `sorry`, no project axiom
**Scale/Scope**: 3 issues; 10 requirements; the tasks and their budgets are in [tasks.md](tasks.md)

## Constitution Check

| Article | Check for this feature | Status |
| --- | --- | --- |
| M1, M2 | Each statement read from its source (D1, D3, D6) | Contract O of feature 003 |
| M3 | No `sorry`, no project axiom; Vinberg claims no termination | D2; T014 |
| M4 | Folding on the lattice owner; toric schemes on schemes | Files per task |
| M5, M6 | Total computations; chosen chambers and bounds are data | D2 |
| M7 | Registry rows of the new categories | T012 |
| M8 | Search before authoring | Contract O |
| M9 | Consumer intake of the research programme, at once | D7 |
| M10–M13 | Independent review; records under LC-05, LC-11, LC-12 | Contract O |
| E1–E10 | Tier 1 per change; logs and timing of feature 001 T001–T003 | Checks |

Gate result: pass.

## Current source state

Observed at `a3a66fba` by module listing and name search; each task starts from the source at its
own revision.

| Item | In the source | Missing |
| --- | --- | --- |
| folding | `Lattices/Valued/{FoldingWitness,FoldingChamberImage,FoldingRootTransferEquivalence,FoldingInvariantChamberOfAmbientSigns,FoldingE10Rigidity}.lean` and tests | one collecting theorem (`isChamberWithWalls_invariant_of_foldedRootSet` and its tests `FoldingTheoremTests.lean` exist); the literal diagram matrix (`FoldingAEGSExample.lean` has the entry cases) |
| Vinberg | `Lattices/Valued/{VinbergE10Roots,VinbergE10Chamber}.lean` | the bounded algorithm on a general datum |
| Wythoff | `Lattices/Valued/{WythoffSemifan,WythoffCoarsenedFamily,FanCoarsening}.lean`, `ForMathlib/RootSystem/WythoffAscent.lean` | the family for linearly dependent walls, the functor and its laws (after 002 T121) |
| toric | `AlgebraicGeometry/Toric/AffineToric.lean` (`coneDual`, `affineToricScheme`, `affineToricRingMap`) | the semigroup of lattice points $\sigma^\vee \cap M$ (`coneDual` has all rational points); the open immersion of a face; the colimit; the functor |
| Looijenga pairs | none found by name | the pair, charge and blowup theorems |

## Focused elaboration repair for #244

Starting revision: `58a9383e7132f854c55297bb9e6714b2d4c2dd44`; existing red proof:
CI `46824425770` on that revision. The mathematical regression and its assertions are inputs, not
editable acceptance knobs.

Inspection found 92 project modules in the quotient's import closure. `FoldingAEGSExample` alone
contributes 85 through chamber-level modules, and `VinbergE10Roots` imports the Mathlib root. After
the exact manifest pins and the existing `Mathlib.Tactic` cache closure were prepared, an untouched
module-only baseline spent ten minutes compiling 1,430 Mathlib modules and no project module. The
resumed baseline is evidence about import breadth, not a target elaboration or axiom result.

Repair along existing mathematical owners, moving declarations without changing their text:

```text
E10RootData          RootCoxeterDiagram
       ↓                     ↓
FoldingEnriquesLattice   FoldingRoots → FoldingFixedLattice → FoldingReflectiveRoots
        ↓                                                       ↓
FoldingAEGSCuspQuotientBase → FoldingAEGSWalls → FoldingAEGSFixedLattice
                                                                ↓
                                  FoldingAEGSCuspQuotient (compatibility re-export)
                                                                ↓
                                  unchanged FoldingAEGSCuspQuotientFixedTests
```

The current data-owning modules publicly re-export these lower-level modules. General chamber and
Vinberg proofs retain their declarations and full integration coverage, but no longer determine the
fixed-lattice import closure. `FoldingEnriquesLattice` retains the established `Standard` owner for
the E8 and hyperbolic Gram data; moving its determinant proofs as well would add churn without
removing either the root-Mathlib import or the general-chamber dependency.

Add `LeanCategoriesAEGSFixed`, `LeanCategoriesAEGSFixedTests`, `LeanCategoriesAEGSWallsAxioms`, and
`LeanCategoriesAEGSAxioms` Lake library roots and a generic `just test-file FILE` entry point for one
Lean source path. Lake's existing `.lake/build` traces and artifacts are the durable incremental
store; there is no second cache or persistent daemon. Separate, explicitly built walls and final
axiom modules emit `#print axioms` for their named declarations and are not hidden behind
full-library QC.

Behavioral acceptance on the actual candidate:

1. Build the complete unchanged dependency closure once, recording the exact toolchain, pins,
   timings and built targets. Measure target elaboration only after this preparation.
2. Run the focused quotient target twice with no edit. The no-op return must not re-elaborate
   unchanged dependencies.
3. Make a proof-independent source edit in `FoldingAEGSFixedLattice`, then rerun. Only that module
   may re-elaborate; record before/after artifact identities for its stable direct dependencies and
   confirm their hashes, device/inode pairs and mtimes do not change.
4. Run the byte-unchanged fixed regression through the same entry point, then the axiom-report
   target. The remaining mathematical errors may stay red, but they must be the same owned errors
   returned quickly. No `sorry`, `native_decide`, suppressed diagnostic, statement/Gram/basis change,
   deleted regression, or narrowed final gate is permitted.
5. Commit the focused-loop evidence with the architecture. `just test` remains the complete local
   integration gate and CI remains the required final integration run; neither is the edit loop.

## From chambers to boundary cycles

The folding theorem describes the invariant walls. Vinberg's algorithm
constructs a chamber with a certificate. The Wythoff functor then gives a
rational fan, and the toric functor glues its affine charts. The boundary
cycle has an invariant of its own. In v5.464 use the triangle of ℙ² and the
Hirzebruch cycles to distinguish corner and interior blowups by the charge.
Register these constructions and record the checks with the examples.

Use Lorentzian signature (1,n), roots of negative square and walls with
nonnegative pairings (feature 003 research D4). In `IsChamberWithWalls L t R`,
the interior consists of the points satisfying (x,r) > 0 for r ∈ R in the
component of the positive cone containing t. Reuse the folding chain of
issue #116, the E₁₀(2) chamber, rational cones and affine toric charts.
The proof in T513 uses the double cosets, parabolic intersections, prefix
nesting and fan laws of feature 002 T136, T530, T531 and T121.

## Contract

Each task applies Contract O of [feature 003](../003-arithmetic-lattice-foundations/plan.md#unit-contract).

The approved task paths and estimates are in [plan.json](plan.json). [tasks.md](tasks.md)
shows each outcome with its tasks, evidence and acceptance command. Check an affected
file with `just test-file FILE`, then run `just test-commit` on the staged work.
A missing result needs a fresh run. Each milestone requires `just test-push` and
the CI run of `just test-ci`. Resolve errors, placeholders, deprecated names and lint
warnings before accepting the result.

Import new definitions in `LeanCategories/All.lean` and add the corresponding entries
to `FOUNDATIONAL_DEFINITIONS.tsv` and `corpus/foundational-corpus-mapping-*.md`.
A catalogue item names the declaration to reuse in the generated interface.

## Project Structure

```text
specs/006-reflection-and-toric-geometry/
├── spec.md
├── plan.md
├── research.md
├── quickstart.md
├── checklists/requirements.md
└── tasks.md
```

**Structure Decision**: no new directory outside `AlgebraicGeometry/Toric/` and the existing
lattice owners.

## Complexity Tracking

No constitution violation needs justification.
