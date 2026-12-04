# Specification Quality Checklist: Catalogue inputs for the computer-algebra roadmap

**Purpose**: Validate specification completeness and quality before planning
**Created**: 2026-11-25
**Feature**: [spec.md](../spec.md)

## Content Quality

- [x] No implementation details beyond the registry concepts that the consumers read
- [x] Focused on the value for the readers of the registry
- [x] Written for a mathematician and a consumer author
- [x] All mandatory sections completed

## Requirement Completeness

- [x] No [NEEDS CLARIFICATION] markers remain
- [x] Requirements are testable and unambiguous
- [x] Success criteria are measurable
- [x] All acceptance scenarios are defined
- [x] Edge cases are identified
- [x] Scope is bounded: issues #182 to #225, the scaffolding of the 51 categories and the seven COMPLAINTS.md entries of FR-047 to FR-052, and the LC-16 registration gate of FR-051 (e)
- [x] Dependencies and assumptions identified

## Feature Readiness

- [x] All functional requirements have acceptance criteria (tasks.md)
- [x] User scenarios cover the three readers
- [x] Feature meets the measurable outcomes of the success criteria

## Issue #248 — Fast, rich Lean Beam/Lake feedback (2026-12-04)

- [x] CHK248-001 FR-053/055/056 name the actual toolchain-bundled Beam (`lean-beam` 0.2.0), supported operations and lifecycle; no second server/wrapper is introduced.
- [x] CHK248-002 FR-054 states version-associated, source-located result classes (transport, semantic failure, partial progress, diagnostic completion, checkpoint eligibility, verification) and forbids stale-success reporting.
- [x] CHK248-003 FR-055 states the supported external-build/refresh boundary (CLI owner stop or MCP workspace drop, producer settlement, importer refresh) and that accepted probes/checkpoints are not proofs or saved source.
- [x] CHK248-004 FR-057 distinguishes doctor/beam/check, loop/test-file, test-commit, test-push and test-ci/test with independent full formal verification.
- [x] CHK248-005 FR-058 preserves existing single-process lock, hardlink store, local mutable traces, preflight, no second Mathlib/toolchain install, and native Lake/Lean tooling.
- [x] CHK248-006 FR-059 requires paired real-edit measurements with unchanged consumer/negative controls and durable logs/timing records in existing mechanisms.
- [x] CHK248-007 FR-060 keeps the formal gate independent of downstream packages and keeps the one-way evidence firewall (Beam/leaf/runtime not mathematical authority).
- [x] CHK248-008 Acceptance is tied to real catalogue/registry modules plus unchanged importing consumer and negative controls; proposed warm targets are labelled defaults, not acceptance thresholds.

## Notes

- The requirements name registry rows and Mathlib declarations. These are the mathematical
  objects of the feature, not implementation choices.
