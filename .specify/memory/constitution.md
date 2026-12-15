# lean-categories Constitution

This file is the repository constitution: authority, authorship, intake of work, review and
engineering. [FOUNDATIONS.md](../../FOUNDATIONS.md) keeps its authority over *what* the
mathematics is. [CONTRIBUTING.md](../../CONTRIBUTING.md) keeps the contribution lessons `LC-01`
to `LC-21`; an article below cites the policy that it makes binding. Where this file and the
[common CAS-DSL constitution](https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md)
govern the same question, they agree; a governing document of this repository that disagrees
with either is corrected.

Article identifiers are stable. `M` articles govern the mathematics and its authority. `E`
articles are the engineering defaults.

## Core Principles

### M1. Authority over mathematical definitions, laws and abstract computational obligations

This repository is the single mathematical authority of the program. Categories, higher cells,
structural and forgetful functors, classifiers, typed constructors and families, operations,
predicates, coherences and comparison cells are declared here and nowhere else.

- Every user-facing method of the computer-algebra language must be a formal operation, section,
  functor, classifier query or composite declared here.
- The mathematical API must state the abstract computational obligations: required data and
  operations, dependent signatures, their composition, and the interface that publishes them.
  Formal laws must stay separate from what a computational implementation provides.
- No kernel, contract, leaf or test may define, extend or certify mathematics. A downstream need
  for missing mathematics is a task of this repository (M9).
- Diverse mathematical constructions and laws use their genuine categories, hypotheses, selected maps and universal properties. Model comparisons are actual morphisms/equivalences and their laws, not identifications made by convention. Intrinsic invariants, chosen presentations, and executable observations are distinct. Existing correct mathematical decisions survive migration; an authorized correction explicitly supersedes a defective statement at its owner and all consumers. An ordinary or classical model is a declared realization of the higher/derived mathematics, not a replacement definition of it. Mathematical applicability is determined by the independent categorical interface; a provider declares its actual computational domain and realization into that interface, and missing implementation does not restrict the mathematics.
- Definitions precede comparison theorems. An equivalence, isomorphism, representability result or anti-equivalence between already defined objects is stated with its actual functors, natural transformations, unit/counit or other comparison maps and coherence equations; it never licenses identifying the objects, categories or presentations. A presentation, trace, determinant or characteristic polynomial has its own mathematical target before any coordinate or representability comparison.
- Backend independence forbids selecting installed backends, certifying their behaviour or
  narrowing mathematics to their capabilities. It does not forbid computational API design.

Sources: `AGENTS.md`, "Role in the programme: the single mathematical authority";
`README.md`, purpose; `CONTRIBUTING.md` LC-17 second paragraph; `INTENT.md`, opening section;
common constitution II, IV.

### M2. Faithfulness to stated sources

- Establish the intended mathematics using expert mathematical sources, including contemporary higher-categorical, homotopical and derived treatments where relevant. Mathlib and other realizations supply checked mathematics, not authority to silently redefine it.
- Every definition must check, clause by clause, against its cited source, Mathlib and the
  formalization corpus (LC-01, LC-03, LC-20).
- Compilation, familiar names, downstream theorems and the absence of `sorry` must not be taken
  as evidence of fidelity. Lean certifies derivations, not that a statement means the intended
  mathematics.
- The mathematical object is held fixed: a change of representation must not change the
  obligation. A requested statement must not be replaced by an easier one. A change that can
  alter mathematical content goes to the mathematician first (M10).
- A citation must carry an item key of the live library and a statement read on the page.

Sources: `CONTRIBUTING.md` LC-01, LC-03, LC-20; `AGENTS.md`, "Balance autonomous and
interactive work"; `docs/agents/citation-sources.md`.

### M3. No `sorry`, no project axioms, auditable alone

- The library must contain no `sorry`, no project-created axiom and no unchecked semantic axiom.
- It must build and pass its audits with no downstream package.
- `just test` (build, `lean-no-sorry`, vacuity audit, Mathlib lint audit, unused-variable check,
  axiom audit) is the complete gate. CI runs it as `just test-ci`.
- A red gate is diagnosed before more authoring (LC-07).

Sources: `AGENTS.md`, "Auditable as mathematics alone"; `justfile`, recipe `test`;
`CONTRIBUTING.md` LC-07.

### M4. Declaration at the generating category; public API composition

- An operation, property or structural fact must be declared once, at the lowest category at
  which it is generated, at its true generality (least-host ownership).
- A richer category must obtain it by composition with a structural functor. An operation row at
  a richer category is the restriction of the one owner along a stated structural route, with a
  proof that the two families agree.
- Structure belongs to the category, never to a typeclass argument on a carrier (LC-13). An
  operation exists only where its structure exists (LC-16).
- The general statement comes before any special case (LC-10).

Sources: `AGENTS.md` §10.3, §10.5 and "Monotone growth"; `FOUNDATIONS.md` Def. 7.6, Def. 45.1,
Def. 45.2, Prop. 47.1; `CONTRIBUTING.md` LC-10, LC-13, LC-16;
`LeanCategories/Catalogue/Semantics/Algebra/Catalogue/Magmas.lean`, module documentation.

### M5. Totality, domain evidence and universal numerals

- Every operation must be total on its declared domain; no `Option`-valued operation, default or
  totalizing convention (LC-14).
- A separately named, explicitly requested totalized function may be a legitimate mathematical construction. It does not establish admission to a partial mathematical operation or supply an implicit value for that operation.
- Membership in a domain must be established by the domain's own registered evidence procedure;
  no consumer supplies that proof (LC-18).
- A numeral or literal must be the image of an element under a universal map (LC-15).

Sources: `CONTRIBUTING.md` LC-14, LC-15, LC-18.

### M6. Typed identity, comparison cells and chosen structure

- Constructor applications and family parameters are typed terms, never strings.
- Two parallel structural routes are identified only by a registered comparison cell, never by
  precedence or registration order.
- A chosen structure (a basis, a generating family, an enumeration, an orientation) is data. It
  must never be obtained from an existence proof.

Sources: `AGENTS.md`, "Typed identity"; `FOUNDATIONS.md` Def. 46.3; common constitution II, III.

### M7. The registry is the one source that consumers project

- The semantic registry lives in `LeanCategories/Catalogue/` (namespace `CasCatalogue`). Its rows
  enter only through `normalized_registry`.
- The schema, the validators and the registration gates of the registry are owned here. They are
  an implementation means of the mathematics and this repository changes them when the
  mathematics needs it. A gate that LC-16 or another policy requires is work of this repository.
- Every consumer (kernel, contract exporter, leaf, notebook) must read the registry at a pinned
  revision and project it. No consumer keeps a second table of meaning.
- A field that holds a meaning must hold it once. A new presentation of an existing meaning must
  extend or migrate the existing field, never copy it.

Sources: `AGENTS.md`, "The semantic registry lives here"; `README.md`, consumption stages;
`CONTRIBUTING.md` LC-16; common constitution II, IV.

### M8. Search before authoring

- Every definition and every proof obligation, including a lemma inside a proof, must be searched
  before it is written: Mathlib, the formalization corpus (`python scripts/formalization_corpus.py
  search '<query>'`) and the broader ecosystem, under several formulations (LC-09).
- Zero hits do not authorize invention. A greenfield definition must relate itself to the nearest
  existing notions.
- The search record must be reproducible. Its place is the mapping row for a corpus unit, and the
  owning issue for any other work. The commit cites the record.

Sources: `CONTRIBUTING.md` LC-09, LC-19; `docs/agents/reuse-gate.md`; common constitution VI, VIII.

### M9. Authorship, permitted inputs and immediate intake

- Mathematics here is written by a formalization author, from the mathematical requirement and
  its sources. The author's inputs are the owning issue, the mathematics, its sources and this
  repository. Kernel source, contract source, leaf code, acceptance files, expected answers and
  generated goals are not inputs and must not shape a definition.
- A missing declaration that a consumer needs is a task of this repository. It is assigned to a
  separately commissioned formalization author of this repository, under this constitution and
  the independent review of this repository. A cross-repository consumer workstream may
  coordinate the task, but its consuming worker does not acquire authority over formal content,
  implementation or acceptance. While doing the task the formalization author states the
  mathematics at its own generality and never shapes it to a kernel or a leaf. The consumer
  workstream does not supply the mathematics downstream instead.
- Such an issue is taken in at once into its owning Spec Kit feature under M11. An actual
  prerequisite is executed before its consumer; no unrelated corpus milestone or residue audit
  delays it. Independent proof work does not jump ahead of definitions merely because a consumer
  asks for it. It keeps the search of M8 and the source comparison of M2.
- The separately assigned formalization author for such a task follows the single work stream of
  this repository: one Lean process under the lock (E10); commits by explicit pathspec of its own
  files (LC-06); the import lines in `LeanCategories/All.lean` for the modules that it adds are
  part of its task. Protected acceptance remains owned by the independent author and review
  process, not by the consumer or the implementing author.

Sources: `CONTRIBUTING.md` LC-17; `AGENTS.md`, "Who writes here"; common constitution II, V and VIII.

### M10. Review

- Review of a definition must be independent of its author, informed by the requirement and its
  sources, actionable and correctable. The reviewer checks the definition against M2 and M4.
- A worker's report is evidence, not acceptance.
- The mathematician decides every change that alters mathematical content or research direction.
- A change that M9 forbids (shaped by a downstream input) is not accepted until an independent
  review clears it.

Sources: `TODO.md`, "Acceptance stays with the prime"; `AGENTS.md`, "Balance autonomous and
interactive work"; `CONTRIBUTING.md` LC-17; common constitution V, VIII.

### M11. Definition-first Spec Kit execution

- Definitions, structures, constructors, operations, predicates, functors and their semantic
  registration take precedence over standalone theorems and lemmas throughout the repository.
  A law, descent proof, or well-definedness proof required to construct the actual definition
  belongs to the construction. Independent results about the constructed object do not.
- The existing Spec Kit features under `specs/` own all executable work. The repository-wide
  order in [feature 002's tasks.md](../../specs/002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order)
  selects the next unchecked task across the features: genuine groundwork first, then the
  definition-bearing tasks, then the independent proof tasks and remaining delivery obligations.
  Within a band use its listed feature/task order; perform actual prerequisites first, even
  when they belong to another feature. Do not complete an unrelated proof phase to get to a
  definition. The task checkbox in its owning feature is the only completion state.
- Before implementing a mixed task, construct its source-faithful data first. Retain its full
  acceptance; a genuinely independent result within it belongs to a later proof task with its
  original hypotheses and conclusion, not to a narrowed construction or a deferred definition.
  A necessary proof is performed as a prerequisite, not used to open unrelated theorem work.
- An issue is an intake and source/acceptance record. On intake, reconcile its complete obligation
  with an existing feature's `spec.md`, `plan.md` and `tasks.md`; add missing tasks at their
  mathematical owners and in the appropriate band. Do not create a second checklist for a task
  already owned there. Keep stable feature/task IDs, link the issue to them and close the issue
  only on its original acceptance. The native issue tree remains useful for navigation and
  release grouping, but neither `itree next` nor `TODO.md` selects work or overrides Spec Kit.
- Resume the next Spec Kit task by setting `.specify/feature.json` to its owning feature. The
  active feature is not a license to finish an independent proof before another feature's
  missing definitions. Maintain the priority bands on intake and before selecting a new task.
  Feature 002 retains the four corpus sweeps, including source and reuse checks.
- A task of a feature that adds a declaration also adds the matching row of
  `FOUNDATIONAL_DEFINITIONS.tsv` or the corpus mapping when one exists.
- No task waits. A task that uses the result of another task follows that task: the workstream
  does it first, in the feature or the repository that owns it and in the role that it names, and
  then returns (common constitution II, VI, VIII). When no task produces the result, the change that
  finds the need adds the task, with its issue in the owning repository.

Sources: owner directives (2026-11-27); feature 002, research D1; common constitution II, VI;
kernel task list, "Execution order".

### M12. Defect records and workarounds

- A mathematical issue or papercut is recorded in `COMPLAINTS.md` when it is found (LC-05). A
  missing theorem is filed with statement, searches, partial sources and dependents (LC-11).
- Every workaround carries the five-field differential analysis of LC-12.

Sources: `CONTRIBUTING.md` LC-05, LC-11, LC-12.

### M13. Evidence model

- Nothing that a leaf, a kernel or a test supplies is consulted for meaning or correctness.
- Evidence classes stay distinct and no artifact certifies itself.

Sources: `AGENTS.md`, "The evidence model"; common constitution II, V.

## Engineering Defaults

### E1. Test tiers

- Tier 1 must be the smallest set of checks that establishes correctness through the happy paths
  and the branches that matter, and it must run in seconds or minutes. For a change to the
  catalogue, tier 1 is the focused elaboration of the changed modules and of the test modules of
  the changed mechanism (for example `Catalogue/Registry/*Tests.lean`,
  `Catalogue/Semantics/EvidenceTests.lean`).
- A slow tier 1 is a defect and is repaired before more work that depends on it.
- Higher tiers add evidence: the full gate `just test`, then CI.

### E2. Test design

- A test must check externally observable behaviour through a real user story: a registry read
  as a consumer reads it, a definition used as a mathematician uses it.
- Mathematical assertions are stated through the public operations, at the owner of each
  operation (`example`, `#guard_msgs`, theorems about the registered declarations).
- No mocks, no stand-in rows, no assertion that would pass on a broken registry.

### E3. Contribution lessons

- `CONTRIBUTING.md` records each lesson as a policy with a stable alphanumeric identifier
  (`LC-nn`), grouped by subject.
- Each new or revised policy must show a defective contribution beside its replacement.

### E4. Feedback cadence

- Feedback loops of ten minutes or more must be minimized. The edit-to-result loop is tier 1.
- Long runs (`just test`, CI) are for milestones: a batch of tasks, a push, a handoff.
- The feedback-loop specification of this repository is
  [`docs/beam-feedback.md`](../../docs/beam-feedback.md): its layer table names each tier's
  command and default budget (edit 60 s, ordinary producers ten minutes, the delivery gate
  `LEAN_GATE_BUDGET`, default one hour), and [`docs/build-timings.md`](../../docs/build-timings.md)
  states where the timing records of E7 are kept.

### E5. Platform scope

- The repository supports one platform: Linux with the toolchain of `lean-toolchain` and the
  research image `ghcr.io/dzackgarza/sage:develop`. A second platform is added only on request.

### E6. Logging

- Builds, audits and scripts must write detailed logs.
- Every test run must write a durable log file of that run inside the repository tree (LC-21),
  never only to a terminal or to `/tmp`.

### E7. Timing history

- Every test and every build step must leave a timing record with the run, the revision, the
  environment (toolchain, Mathlib revision, host) and the input (module or test).
- The records are kept in the repository and shipped with it. `scripts/build-timing.sh` is the
  present writer for Lake's per-module times (`docs/build-timings.md`).

### E8. Timing triage

- Optimization work is selected from a triage table of measured costs: operation, cost per call,
  multiplicative factors, aggregate cost, priority, remedy, remaining measured cost.
- No optimization is started from a hunch.

### E10. Process invariants

- One admitted Lean producer at a time on the host, through the machine-wide shared QC
  slot used by `scripts/lean-admission.sh` (`AGENTS.md`, "One Lean process at a time").
  Nested steps reuse that admitted group; the total budget includes admission wait.
- Bank work in commits before a wait; verify that a process is alive before waiting on it again
  (LC-08).
- Build and probe state stays inside the repository (LC-21). `just update`, never a bare
  `lake update`.
- Git history is forward only.

## Governance

This constitution and the common CAS-DSL constitution bind every contributor of this repository.
A governing document of this repository (`AGENTS.md`, `CONTRIBUTING.md`, `README.md`, `TODO.md`,
`docs/agents/*.md`) that conflicts with an article is corrected to agree with it and to point to
it. `FOUNDATIONS.md` owns the content of the mathematics; this file does not amend it.

An amendment must name the article that it changes, state the old and the new obligation and the
reason, update the version and the amendment date in the same change, and reconcile the
documents that repeat the article. Mathematical changes need a mathematical justification;
implementation convenience is not one.

Versions: **major** for an incompatible change to an obligation or an authority boundary,
**minor** for a compatible addition or a substantive elaboration, **patch** for an editorial
correction that leaves the obligations unchanged.

Compliance: each feature plan states its check against every article. Review (M10) checks the
change against the articles that it touches.

**Amendment (2026-11-27, M11).** Previously feature task lists alone ordered work;
now the native issue tree orders cross-issue selection, with definitions ahead of independent
theorems and lemmas. Feature task lists retain prerequisite and source obligations. This implements
the owner’s definition-first directive without weakening mathematical acceptance.

**Amendment (2026-11-27, M9 and M11).** The owner directed conversion of issue work to Spec Kit.
The definition-first requirement remains; the feature task lists now own cross-feature execution
and completion. The issue tree is a navigation and intake record, not a competing work queue.

**Amendment (2026-12-05, E10).** The former repository-local `.tmp/lean.lock` path is
replaced by the already-required machine-wide QC admission mechanism documented in AGENTS.md.
The one-producer invariant is unchanged; the shared slot enforces it across repositories and
worktrees, with the same bounded producer group for nested steps.

**Amendment (2026-12-12, E4).** Previously E4 stated the cadence without naming where the tiers
and their budgets are specified; now it names `docs/beam-feedback.md` as the feedback-loop
specification and `docs/build-timings.md` for the timing records. Editorial: the obligations are
unchanged.

**Amendment (2026-12-12, M4).** The heading formerly named inheritance by functorial
composition; it now names public API composition. This editorial correction
states the existing requirement directly: richer categories use the declared
structural functor and its public operations. The complete M4 obligations are
unchanged; the heading does not authorize class inheritance or retained
constructor state.

**Amendment (2026-12-15, M1–M2, M5–M13, Governance).** The formal owner's
mathematical authority and independently checked realization obligations remain
binding. The archived kernel constitution no longer governs the current
programme; the common CAS-DSL constitution does. Preserve valid historical
requirements at their actual owners, with explicit mathematical corrections,
actual maps and comparison laws, and workflow-owned feedback and independent
acceptance. See cas-dsl#28/#29 and ai#102/#119/#120/#134.

**Version**: 5.2.0 | **Ratified**: 2026-11-25 | **Last Amended**: 2026-12-15
