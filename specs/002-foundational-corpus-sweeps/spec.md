# Feature Specification: The foundational corpus programme

**Feature Branch**: `002-foundational-corpus-sweeps` (work lands on `main`)

**Created**: 2026-11-25

**Status**: Planned

**Input**: The formalization corpus programme of this repository, planned only in Spec Kit, with
every decision of its earlier records settled here.

The corpus is the fixed list of seventeen textbook sources `FC01`–`FC17` of the
[source manifest](../../corpus/foundational-source-corpus.md) (corpus v1 with the v2 and v3
amendments). The programme delivers, for every formal unit of these sources, its Lean realization
in this repository: each definition is the object that the source defines, built from the
source's inputs, at the category that generates it; each theorem is proved with the source's
hypotheses and conclusion. The library has no `sorry` and no project axiom (constitution M3).

Four sweeps traverse the same source-unit IDs:

| Sweep | What it establishes | State |
| --- | --- | --- |
| I. Catalogue | Every formal unit of each source has a stable ID, a location, a kind, its data and hypotheses, and its source dependencies, independently of Lean | complete for FC01–FC17 |
| II. Mapping | Every unit has one route record: an existing owner (`mathlib`, `project-existing`, `package-import`, `reference-port`) with provenance, or `unmatched` with a reproducible search record | open for FC16 and FC17 |
| III. Definitions | Every definitional unit has a realization that constructs the source object, and a final audit confirms it against the source (Milestone 2) | open for FC06, FC08–FC17 |
| IV. Theorems | Every non-definitional unit is reused, ported or proved with its exact hypotheses | open for FC01–FC17 |

The counts are in [Success Criteria](#success-criteria-mandatory) and, per unit, in
[units.md](units.md).

## User Scenarios & Testing *(mandatory)*

### User Story 1 - A mathematician looks up a definition with its source (Priority: P1)

A mathematician has a source unit, for example Hartshorne II.7 relative $\operatorname{Proj}$ and
$\mathcal O(1)$ (`FC06-C02-U231`). The mathematician finds the Lean declaration that constructs
that object, the category that owns it, the route that supplied it, and the source locator
(library item key and page). The declaration takes the source's inputs and returns the source's
object. It does not take the object as a parameter, a hypothesis or a candidate.

**Why this priority**: The corpus is worth something only when each object in it is the object
that the literature names. This is the first use of the corpus and the input of every later
sweep.

**Independent Test**: Take a realized unit from the definition index. Follow its mapping row to
the declaration. Read the declaration's type and the source clause. The type is the source object
built from the source inputs, the module is imported by `LeanCategories/All.lean`, and the axiom
audit admits only the standard axioms.

**Acceptance Scenarios**:

1. **Given** a definitional unit whose mapping verdict carries `[realized]`, **When** the
   mathematician reads its row, **Then** the row names one constructing declaration in a named
   Lean file, the route, the provenance and the source comparison.
2. **Given** a unit whose route is `mathlib` or `project-existing`, **When** the mathematician
   follows the row, **Then** the row names the existing owner and the specialization that makes
   the source notion an instance of it; no second declaration exists for the same object.
3. **Given** a source definition stated with a convention that differs from a convention of
   [FOUNDATIONS.md](../../FOUNDATIONS.md) (for example a sign convention for $E_8$), **When** the
   mathematician reads the realization, **Then** it states the source's definition and an explicit
   comparison to the project convention.

---

### User Story 2 - A consumer reads the registry (Priority: P1)

A consumer (the kernel of `lean-cas-dsl`, a research notebook, the published corpus site) reads
the corpus record at a pinned revision. For every unit it obtains the route, the realizing
declaration and the state of each sweep. The record regenerates from the catalogues, the mapping
records and the ledger without error. A row of the semantic registry (`LeanCategories/Catalogue/`)
whose object is a corpus object names the same declaration as the corpus record.

**Why this priority**: The scheduler and the registry are the instruments that decide what is
built next and what downstream may use. A record that does not regenerate returns unit selection
to whoever reads it.

**Independent Test**: At a pinned revision, regenerate the frontier (`just foundational-frontier`)
and the definition index (`python3 scripts/foundational_definition_index.py`). Both exit 0. Every
catalogue unit has exactly one mapping row. For each registry row that cites a corpus unit, the row's
declaration equals the declaration of the unit's mapping row.

**Acceptance Scenarios**:

1. **Given** the current `main`, **When** the frontier generator runs, **Then** it exits 0 and
   names the next ready units of every unticked ledger cell that has pending units.
2. **Given** a unit ID, **When** a consumer reads the definition index, **Then** it obtains the
   source data, the route and the action of that unit.
3. **Given** a ledger cell, **When** a consumer reads it, **Then** a tick means that the sweep is
   complete for the whole source, and no other file claims sweep completion.

---

### User Story 3 - A reviewer checks a definition against its source (Priority: P1)

A reviewer who did not write the definition opens the source clause, the mapping row and the
declaration. The reviewer compares the definitional data, the hypotheses, the quantified
parameters, the variance, the generality and the quotient or representative data, clause by
clause. The reviewer also checks one positive and one separating example, using the
source's examples where present and otherwise explicit examples from its
definition with the source clauses they exercise. These are semantic reading
checks, not additional theorem/example proof obligations in Sweep III. A
mismatch reopens the owning definition and every realization that depends on it.

**Why this priority**: Compilation, familiar names and downstream theorems are not evidence of
fidelity (constitution M2). Only an independent source comparison is.

**Independent Test**: Take a realized definitional unit. Without the author's report, compare the
source clause and the declaration. The comparison recorded in the mapping row agrees with the
reviewer's comparison, or the reviewer records the mismatch under LC-05 and the row loses
`[realized]` until the owner is repaired.

**Acceptance Scenarios**:

1. **Given** a definition whose encoding needs a gluing, descent or well-definedness proof for its
   own data, **When** the reviewer reads it, **Then** that proof is present in the construction,
   and no result about the finished object is a prerequisite of it.
2. **Given** the final source-conformance pass, **When** it ends, **Then** every one of the
   definitional units of FC01–FC17 has a usable realization that agrees with its source, and
   Milestone 2 holds.

---

### User Story 4 - A mathematician uses a source theorem at its owner (Priority: P2)

A mathematician cites a lemma, proposition, theorem, corollary or admitted example of a corpus
source. The mathematician finds the Lean theorem with the source's exact hypotheses and
conclusion, stated about the corpus definitions, proved without `sorry` or a project axiom, or
the reused or ported proof with its provenance.

**Why this priority**: The theorem layer depends on the complete definition layer and is the long
part of the programme. It must not weaken or delay the definitions.

**Independent Test**: Take a theorem unit whose Theorems cell is ticked. Its mapping row names the
proof; the statement agrees with the source clause; the axiom audit admits only standard axioms.

**Acceptance Scenarios**:

1. **Given** an `unmatched` theorem row, **When** its work starts, **Then** the search record of
   constitution M8 exists in the row and carries `[residue-search-audited]` before any local proof.
2. **Given** a hard theorem, **When** it stays open, **Then** no axiom, theorem-shaped structure
   field, stronger definition or weaker statement stands in for it.

---

### User Story 5 - A research consumer builds on the corpus vocabulary (Priority: P3)

A research workstream needs mathematics on top of the corpus: the structure theorem for
orthogonal groups of orthogonal direct sums of definite lattices, the arithmetic lattice theory
at its natural generality, or the projective realization of polarized complex tori. It obtains
that mathematics here, stated on the corpus definitions, without a local substitute.

**Why this priority**: These programmes consume the corpus. One of them is a consumer request
that constitution M9 takes in at once.

**Independent Test**: Each continuation's success criteria hold at their owners, and no corpus
definition is duplicated.

**Acceptance Scenarios**:

1. **Given** a consumer request for a theorem, **When** it arrives, **Then** it is taken in at
   once and depends only on the exact units that it uses, not on the whole theorem sweep.

---

### Edge Cases

- A source unit mixes a definition and a result. Its definitional clause belongs to Sweep III and
  its result clauses to Sweep IV; the unit keeps one ID and its causal
  `[definition-only]` marker. After all result clauses are independently accepted,
  append `[theorems-realized]` with their proof and comparison records. The
  definition and theorem populations both retain the unit.
- A mapping route records a dependency on a result (`Sweep-IV result layer` in the frontier). The
  definition is re-encoded so that no result is its prerequisite.
- A definition is out of reach. What is missing is more definitions, or a source that states the
  construction; those become prerequisite units.
- A realization needs a substantial support layer that the parent search did not cover. The
  support is searched on its own before it is written.
- A row of a source whose Definitions cell is ticked fails the stub audit. The cell is unticked
  until the row is rebuilt and the source closes again.
- The source text is not reachable on the worker's host. The worker first makes the admitted
  source reachable on its host (the live Zotero library or another copy of the admitted source),
  then does the unit; lack of access is not a negative search result.
- The generator fails on a malformed or inconsistent mapping row. The row is repaired before more
  units are selected.
- A consumer needs a theorem before Sweep IV opens. The theorem is taken in under M9 and uses only
  existing source-faithful definitions; a definition that it needs and that is missing is
  realized first as a definition unit.
- FC17 admits its exercises (manifest, v3 amendment); FC01–FC16 exclude exercises. An FC17
  exercise is a non-definitional unit.

## Requirements *(mandatory)*

### Functional Requirements

**Scope and sources**

- **FR-001**: The corpus MUST be exactly the sources, editions and scopes of the
  [source manifest](../../corpus/foundational-source-corpus.md).
  A change of membership, order, edition or scope MUST be a new corpus-version amendment.
- **FR-002**: Every acceptance decision that compares a declaration with its source MUST rest on
  the source statement read from the admitted source, located by its library item key and page
  ([citation-sources.md](../../docs/agents/citation-sources.md), constitution M2).
- **FR-003**: The Sweep-I catalogues MUST stay the only authority for unit IDs, kinds and source
  data. A catalogue defect MUST be repaired in the catalogue, recorded under LC-05, and every
  closure claim that used the defective selection MUST be checked again.

**Mapping (Sweep II)**

- **FR-004**: Every catalogue unit MUST have exactly one mapping row with one route class and its
  provenance (repository, revision, path, declaration, licence, toolchain) or a dated, scoped
  negative search.
- **FR-005**: Every definition and proof obligation MUST undergo the reproducible M8/LC-09
  search before authorship. For ordinary unmatched corpus residue the row MUST additionally
  hold the two-stage search record and `[residue-search-audited]` before local authorship
  (LC-19). A consumer's actual prerequisite under M9 follows the same required source and
  reuse search but MUST NOT wait for an unrelated corpus-wide residue audit. Positive routes
  retain their own provenance, not an invented negative-search marker.
- **FR-006**: A route MUST stay the causal provenance of the work. Realization MUST append
  `[realized]` to the verdict and MUST keep the route and any existing `[residue-search-audited]` marker.

**Definitions (Sweep III)**

- **FR-007**: Every definitional unit MUST have a declaration that constructs the source's object
  from the source's inputs, at the lowest category that generates it, obtained elsewhere by
  composition with structural functors (constitution M4).
- **FR-008**: The proofs that a construction's own data needs (gluing and overlap compatibility,
  quotient descent, well-definedness of the defining map, the laws that structure fields demand,
  category and functor laws) MUST be part of the construction. A result about the finished object
  MUST NOT be a prerequisite of a definition.
- **FR-009**: A declaration that takes its object as a parameter, an instance argument or a
  hypothesis, a candidate or specification-only value, or a row removed from the population or
  marked blocked MUST NOT count as a realization.
- **FR-010**: Every `[realized]` row that the stub audit selects MUST name its constructing
  declaration with `[construction-confirmed: Name]`, or MUST be rebuilt as a construction.
- **FR-011**: A support layer (a new reusable structure, predicate, quotient framework
  or replacement theory) MUST be searched on its own, and MUST be reused, imported or ported
  before it is authored.
- **FR-012**: A realization MUST state the source's definition. Where a source convention differs
  from a FOUNDATIONS convention, the realization MUST carry an explicit comparison and MUST NOT
  switch convention silently.
- **FR-013**: A source's Definitions cell MUST be ticked only after the whole-source closure check
  of [corpus-acceptance.md](../../docs/agents/corpus-acceptance.md#close-a-source-from-its-complete-obligations).
  The ledger MUST stay the only completion authority.
- **FR-014**: After every Definitions cell closes, an ownership audit MUST replace every project
  owner that duplicates a checked external owner, unless the source interface requires it.
- **FR-015**: A final source-conformance pass MUST compare every definitional unit with its
  source and its realization. Milestone 2 MUST hold only when every row has a recorded clause-by-clause comparison
  and no row is merely plausible, partial, weakened or over-specialized under that comparison.

**Theorems (Sweep IV)**

- **FR-016**: Every non-definitional unit MUST be reused, ported or proved with its exact
  hypotheses and conclusion. Ordinary Sweep IV follows Milestone 2; an actual M9 consumer
  prerequisite follows its own definition and proof dependencies without waiting for unrelated
  milestones. Independent proofs retain the definition-first M11 order. No axiom, theorem-shaped field, stronger
  definition or weaker statement MUST stand in for an open theorem.
- **FR-017**: Before proof work, the statement of a theorem unit MUST be compared with the source
  and reviewed. No statement MUST land with `sorry`.

**Records and tools**

- **FR-018**: The frontier generator and the definition index MUST regenerate without error at
  every commit on `main`, and MUST be regenerated in the commit that changes the mapping state.
- **FR-019**: The scheduler (`scripts/foundational_frontier.py`,
  `scripts/foundational_definition_index.py`, their tests and the population markers) MUST change
  only through a task of this feature.
- **FR-020**: Every mathematical issue, missing theorem and workaround MUST be recorded in
  [COMPLAINTS.md](../../COMPLAINTS.md) under LC-05, LC-11 and LC-12.

**Checks**

- **FR-021**: Each change MUST pass tier 1 (constitution E1); each milestone MUST pass `just test`;
  the library MUST hold no `sorry` and no project axiom (constitution M3).
- **FR-022**: Only one Lean process MUST run on the host, through the machine-wide shared QC admission slot
  (constitution E10).

**Consumers and work order**

- **FR-023**: A consumer's request for missing mathematics MUST be taken in at once and MUST
  depend only on the exact units that it uses (constitution M9).
- **FR-024**: A semantic registry row whose object is a corpus object MUST name the declaration of
  that unit's mapping row (constitution M7).
- **FR-025**: The [repository-wide execution order](plan.md#repository-wide-execution-order)
  MUST select the owning Spec Kit task across all features by version, scope and actual
  prerequisites, with definitions and constructions before the theorems about them in each task
  list (constitution M11). Only the owning task checkbox records completion. `TODO.md`
  and the GitHub issue tree MUST NOT independently order work.
- **FR-026**: Every open formalization request, gate defect, contribution-rule defect and tooling
  defect recorded for this repository in
  [COMPLAINTS.md](../../COMPLAINTS.md) or in the additional gate and environment issues
  #144 and #118 identified in D24 MUST have a task: a consumer
  request in the milestones on consumer requests of [tasks.md](tasks.md), a gate, rule or tooling
  defect in its first two milestones, a foundation item
  of the arithmetic lattice theory in feature 003, a registry or catalogue item in feature 001,
  and an item of a body of work that features 005–009 hold in that feature (research D23, D24).

- **FR-027** (#226): The foundations required by the research book's
  [2026-11-27 catalogue](https://gist.githubusercontent.com/dzackgarza/7486d053f8ee3fe3165c0d64bcbf1fc8/raw/df4cdf1b6ee1b6bb0f438e7982265cf7aa2e8e1f/lean-formalization-catalogue.md)
  (SHA-256 `861b3de5a849c8726f706edda2c4a0985e720e33b128b163462a5a4a9a6353e9`) MUST
  be traced label-by-label to source-faithful Lean declarations or exact owning feature tasks.
  Definitions and constructions precede independent proofs, with shared requirements reused
  once at their mathematical owners. Preserve the source's conjectures, conditional statements
  and explicit source questions. Acceptance is the required mathematical declarations and
  independent review, not the creation of a plan. The book is a consumer source, not an
  eighteenth textbook in the frozen FC01–FC17 corpus (research D25).

### Key Entities

- **Source**: one admitted textbook or snapshot `FCxx`, with its edition, scope and library item.
- **Source unit**: one formal unit `FCxx-Cyy-Uzzz` (FC17: `FC17-KER-Uzzzzz`) with kind, source data
  and source dependencies.
- **Mapping row**: the route record of one unit, with its markers (`[negative-search-complete]`,
  `[residue-search-audited]`, `[definition-only]`, `[realized]`, `[construction-confirmed: Name]`).
- **Ledger cell**: the whole-source completion state of one source and one sweep.
- **Frontier and definition index**: the generated selectors of ready units.
- **Milestone**: a state transition that certifies a sweep's convergence and performs no work.

Their fields and states are in [data-model.md](data-model.md).

## Success Criteria *(mandatory)*

### Measurable Outcomes

The start values are the selector at `fc549baa` ([units.md](units.md)).

| Outcome | Start | Target |
| --- | --- | --- |
| Generator defects that stop the frontier | 3 | 0 |
| Unticked ledger cells | 30 | 0 |
| Unticked Mapping cells (FC16, FC17) | 2 | 0 |
| Catalogue units without a mapping row (FC17) | 6,812 | 0 |
| Unticked Definitions cells | 11 | 0 |
| Pending definitional units | 35 | 0 |
| Rows of the realization-stub audit | 125 | 0 |
| Definitional units with a recorded final source comparison | 0 of 5,054 | 5,054 of 5,054 |
| Unticked Theorems cells | 17 | 0 |
| Pending theorem units | 12,952 of 15,363 | 0 |
| `sorry` and project axioms in the library | 0 | 0 |
| Open COMPLAINTS.md requests of this repository without a task | not counted | 0 |

- **SC-001**: After the first task, the frontier generator exits 0 at every commit on `main`.
- **SC-002**: For any realized unit, a mathematician finds the constructing declaration and the
  source locator from the unit ID alone, through the definition index and the mapping row.
- **SC-003**: Every realization accepted in Sweep III has an independent source comparison
  (constitution M10) in its mapping row.
- **SC-004**: Milestone 2 of the corpus (T086) holds before independent
  Sweep-IV proof work. Only a proof actually required to construct a definition or an actual
  M9 consumer prerequisite is performed earlier (constitution M9, M11).
- **SC-005**: Every ledger cell reaches its tick by the whole-source closure check, and no cell is
  ticked while a known invalid realization or mapping remains in that source.

## Assumptions

- The catalogues of FC01–FC17 are complete (all Catalogue cells ticked) and stay frozen.
- The generator's rules in `scripts/foundational_frontier.py` stand; a task of this feature that
  finds a rule wrong changes it with its regression test.
- A worker's host reaches the live Zotero library or another copy of the admitted source; a
  worker whose host does not first makes the admitted source reachable on it, then does the unit.
- Tier 1 is the recipe `just loop` that feature
  [001](../001-catalogue-inputs-for-the-cas/tasks.md) task T001 supplies; T001 comes before the
  first task of this feature that runs tier 1 (constitution M11).

### Literature Links publication of the admitted corpus

From the catalogue homepage a reader downloads one self-contained Literature Links 1.x JSONL file. Each source unit links to its correspondence record. Its stable ID, position, original locator, mixed kind and dependencies survive even when no mapping exists. Readers may follow the source edition and checked Lean declarations from the record. A service can ingest a single published revision and replace its former copy when the normal site build regenerates it. The canonical Sweep-I catalogues and Sweep-II findings own the mathematical data.

The exporter reads the admitted sources from the manifest and status ledger. Reconcile against every heading and table row, including FC02 chapters 8–14 and every nonstructural current or retired FC17 tag. At the initial revision the expected count is 19,318 distinct IDs across 17 sources. A protected source contributes only coordinates, bibliographic metadata and edition or attachment identity. Verify physical PDF indices against the corresponding file; keep edition-specific printed page numbers and extraction line spans distinct. State the missing location and its remedy wherever the source cannot be recovered.

Keep original routing, realization and correspondence separate. Reuse a recorded comparison and cite its row, revision and formal endpoint. Unresolved comparisons retain their actual missing clause or verification. A conjunction uses one annotation with several ends, and independent alternatives use separate records. An empty object makes no assertion of absence. A scoped absence specifies the actually searched revision and its negative evidence. For every asserted relation, verify the particular source unit against the pinned declaration or joint targets. Reuse an existing comparison when it establishes the full exported scope; where it establishes only a part, export that part and identify the missing comparison. Resolve missing pins, source positions and declarations using the recorded provenance, original source or source extraction, actual declaration, and repository history. Report a field as unresolved only after checking these sources and explaining what remains indeterminate. Confirm that each formal endpoint exists at its stated revision. In Hartshorne I retain the distinction between U007's irreducibility predicate, U004's joint comparison on classical points, U006's topology identification, U117's separable special case and U083's incidence construction with outstanding scheme comparison.

Build from repository-owned inputs; expose the generated file and its immutable repository revision for the Formalization Corpus consumer. Validate the publication using the upstream 1.0.2 reader and checker (including inherited defaults), compare ID populations and mapping states, and confirm repeat builds from the same inputs are byte-identical. The failing Munkres population check at baseline must pass. Whole-source sweep completion remains under the existing ledger. See the [upstream format](https://github.com/mathlib-initiative/literature-links/blob/v1.0.2/docs/companion.md), [reader](https://github.com/mathlib-initiative/literature-links/blob/v1.0.2/docs/tools.md), and [publication acceptance](https://github.com/dzackgarza/lean-categories/issues/253).
