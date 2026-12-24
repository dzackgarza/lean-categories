# lean-categories

## Place in the ecosystem

This repository states the mathematics. The other parts of the project use what it states and add none of their own.

| Repository | Content | Role that writes it |
| --- | --- | --- |
| lean-categories (this repository) | the interface catalogue, definitions, proofs, the registry of categories, functors, obligations and comparisons | formalization |
| [lean-cas-dsl-leaf-contracts](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts) | the published interface that a leaf implements, generated from the registry, and the conformance tool | contract |
| [lean-cas-dsl-leaves](https://github.com/dzackgarza/lean-cas-dsl-leaves) | implementations that call existing computer algebra systems, with claims that say what they cover | leaf |
| [cas-dsl](https://github.com/dzackgarza/cas-dsl) | the language, the kernel that evaluates it, and the sealed test suite | core, test |

A sixth role, integration, updates pins and publishes releases.

What passes to the other repositories is a pushed revision with its registry rows. Each row names an item of the [interface catalogue](specs/012-category-interfaces/README.md), the full category on which the operation is defined, the class of maps on which it is natural, and its laws. Named regions of a category are registered here so that an implementation can claim a part of an obligation. A region is a property of objects together with a class of maps, for example finite sets with all maps, or finite sets with injective maps. The obligation itself is always stated on the full category. The files in `LeanCategories/Demo/` print the objects, maps and values that each milestone adds, for readers who do not read Lean. The formalization role does not read the kernel, the tests or a leaf, and trust in a leaf comes only from the sealed test suite of cas-dsl.

## Version plan

The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) of cas-dsl orders the work of all repositories. The features of this repository take part in it as follows.

| Version | Feature directories in this repository | Milestones |
| --- | --- | --- |
| 1 | [010-public-api-functorial-transport](specs/010-public-api-functorial-transport/): finite sets, pointed sets, sums, products, the fixed extensions | v1.1, v1.3, v1.15, v1.17, v1.18 |
| 1 | [011-rankings-and-frames](specs/011-rankings-and-frames/): enumerated sets, the traversal of products, modules with a basis | v1.6, v1.8, v1.14, v1.17 |
| 1 | [013-obligations-and-routes](specs/013-obligations-and-routes/): obligation rows, regions with classes of maps, extensions, the report of parallel routes and its open questions | v1.10, v1.12, v1.14 |
| 1 | [014-closing-category](specs/014-closing-category/): sets with injective maps, the closing audit | v1.19 |
| 2 | [015-version-2](specs/015-version-2/): sets, orders, magmas to groups, rings, modules, and the corrections to declarations that are published already | v2.1 and later |
| 3, 4, 5 | one directory for each version: algebras, presented groups, commutative algebra, topology, geometry; then forms and lattices; then the remaining families | v3.1 and later |

The [interface catalogue](specs/012-category-interfaces/README.md) serves all versions. Features 001 to 009 keep their requirements and tasks; the milestones above say when the parts that cas-dsl needs are done.

[AGENTS.md](AGENTS.md#role-inputs-and-order-of-work) states the role, its inputs and the rules for a formalization. The [map of owners](specs/010-public-api-functorial-transport/downstream-owners.md) records which earlier task owns each part of each category version.

## About this repository

The centralized Lean baseline of categorical constructions. Downstream projects require
this package and import the trees they need; no construction is duplicated downstream.

The repository owns as little Lean as possible. It uses Mathlib directly, imports packaged
libraries as Lake dependencies, and ports reference implementations with provenance when no
package exists. It authors new Lean only for mathematics that a documented search has shown to
exist nowhere else. A shorter repository that imports more is the better repository.
[docs/agents/reuse-gate.md](docs/agents/reuse-gate.md) owns the reuse gate and the formalization source registry.

`LeanCategories` is one category-theory library and one Lean namespace. The source tree
uses mathematical owners and support roles:

```text
LeanCategories/
  Algebra/
  Modules/
  Lattices/
  Core/
  ForMathlib/
  Model/
  Names/
  Presentation/
  Realization/
  Registry/
  Specimen/
  Tools/
  Util/
```

This repository is the single mathematical authority of the programme. It owns all mathematics
that the computer algebra language
[`cas-dsl`](https://github.com/dzackgarza/cas-dsl) means: categories, functors,
classifiers, operations (every user-facing method), coherences, and typed constructors and
families. It also owns their registration as the language's semantics.

`cas-dsl` requires this package and derives the language from a pinned release. It owns
resolution: the selection, composition and evaluation of the registered implementations of
catalogue operations. It owns no mathematics. The typed leaf contract belongs to
[`lean-cas-dsl-leaf-contracts`](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts), the
opaque implementations (over Sage, GAP, Julia and other engines) to
[`lean-cas-dsl-leaves`](https://github.com/dzackgarza/lean-cas-dsl-leaves), and the notebook to
[`lean-jupyter-kernel`](https://github.com/dzackgarza/lean-jupyter-kernel). Nothing an
implementation supplies is consulted for meaning; its answers are judged only by the
`cas-dsl` acceptance suite. The semantic registry it reads, the catalogue, is here
(`LeanCategories/Catalogue/`, namespace `CasCatalogue`). The contract is
the [cas-dsl constitution](https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md), II–IV, with its
[execution contract](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/contracts/execution.md).

## Consuming the registry (#49)

A downstream package depends on the head of `main` of this repository (`rev = "main"` in its
`[[require]]`) and reads the checked catalogue at elaboration time.
[`Integration/RegistryConsumer/`](Integration/RegistryConsumer/) is the minimal worked example:
it requires this package as a Lake dependency on the same toolchain and Mathlib pin, and fails
loudly if a row it needs is missing.

Consumption is staged, and each release names the stages it supports:

| Stage | Surface it exposes | Owned by |
| --- | --- | --- |
| 1 | registry rows resolved by stable ID (`cat.`, `fun.`, `cell.`, `obj.`, `op.`, `mor.`, …) | this repository |
| 2 | typed category and functor expressions | #31, #54 |
| 3 | operation declarations and public-functor composition inputs | #28, #53 |

`CasCatalogue.RegistrySnapshot.snapshot` returns the rows of the current environment;
`findEntry?`, `hasEntry` and `declarationNames?` resolve one row and the Lean declarations it
names; `idsWithPrefix` selects a layer. A consumer that re-registers or derives rows folds them
through `RegistrySnapshot.validateDerived`, which is fail-loud: a stable ID that already exists,
and any unresolved registry reference, are refused. A consumer row never overwrites a checked
row, and a derived row acquires no meaning from the consumer that wrote it.

Rows exist only when the catalogue modules are imported, so a consumer imports
`LeanCategories.Catalogue` (the rows) together with
`LeanCategories.Catalogue.Registry.Snapshot` (the read surface, re-exported by the catalogue),
and resolves everything else by stable ID. No generated Sage mapping, Python seed, hand-authored
DOT file or research branch artifact is an input to that resolution.

`just test-registry-consumer` builds that package and so checks the interface published by
feature 010 from a separate package: its rows, its bodies and its declarations, as
[`specs/010-public-api-functorial-transport/interface.md`](specs/010-public-api-functorial-transport/interface.md)
states them.

The consumers of this contract are the tasks of the
[cas-dsl task list](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md).
[downstream-owners.md](specs/010-public-api-functorial-transport/downstream-owners.md#exact-receiving-tasks)
names the formal version that each task consumes, and the
[roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) names the milestone.

The support directories describe the same mathematical library. They do not define a
second category system. `Core` and `Model` define the common language. `Realization`
connects it to Mathlib. `Registry`, `Specimen`, and `Tools` inspect and export that
language.

The core module foundation includes truncated free resolutions — free covers and bases — and
coordinatized modules with arbitrary index types: `FreeCover R I`, `BasedModule R I`, and
`Coord R I`.
These declarations use `Finsupp`, not a finite-only representation. The lattice foundation
includes even integral lattices as a full subcategory. It also includes coordinatized
integral lattices as a categorical pullback. The comparison functor forgets the selected
coordinates and returns the intrinsic lattice.

The current finite catalogue rows remain the `I := Fin n` specializations. The catalogue
also registers the arbitrary-index `FreeCover(R, I)`, `BasedModule(R, I)`, and `Coord(R, I)`
families, categories, and forgetful functors. The arbitrary-index lattice-coordinate
category remains open. No matrix, Gram, or determinant comparison is claimed complete.

Scheme theory, stacks, manifolds, and period constructions remain roadmap targets.
Issues #38, #39, and #40 own their prerequisite order. No placeholder source represents
those domains. The foundational corpus is dependency-ordered, with its frozen v1 base and
explicit v2/v3 amendments, and is developed
in four separate passes: catalogue every formal source unit; exhaustively map every unit against
Mathlib and the broader formalization ecosystem; realize the remaining definitional layer at its correct
categorical owners; then formalize the remaining source lemmas and theorems. Only units that
survive the mapping sweep as genuinely unmatched are greenfield formalization. The
definition layer must close before the theorem pass opens; independent ready definitions
can proceed without waiting for source-order predecessors. The same definition-first rule governs
all repository work: the [Spec Kit execution order](specs/002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order)
selects the next task under [constitution M11](.specify/memory/constitution.md#m11-definition-first-spec-kit-execution).
The feature task lists own implementation and acceptance; GitHub issues retain source requirements
and links, not a separate work order. For the corpus, the
[source/snapshot manifest](corpus/foundational-source-corpus.md) and the
[central four-phase status ledger](corpus/foundational-corpus-status.md) own the corpus state.

Definition-layer ecosystem discovery is deliberately bulk rather than source-serial. The generated
[`FOUNDATIONAL_DEFINITIONS.tsv`](FOUNDATIONAL_DEFINITIONS.tsv) joins every Sweep-III definition,
construction, notation, and convention to its source data and current mapping. Refresh and search it
with:

```bash
python scripts/foundational_definition_index.py
python scripts/foundational_definition_candidates.py
```

The second command uses the live Formalization Corpus batch operation resolved from its OpenAPI
document and writes resumable candidate checkpoints under `.tmp/`. Candidate hits are discovery
evidence only; canonical semantic routes remain in `corpus/` mapping records. A greenfield
`unmatched` disposition requires the finite negative-search gate recorded in `docs/agents/corpus-acceptance.md`.

Method exposure, backend routing and the execution of registered implementations belong to
[`dzackgarza/cas-dsl`](https://github.com/dzackgarza/cas-dsl). Sage labels, category
graphs and implementation details do not define this library.

```bash
just cache
just build
```

The `just build`, `just loop`, `just test` and the public `just test-file`/`just check-file` selectors keep each run's
revision, environment, input and Lake per-module elaboration times in tracked `build-timings/`
records (a `.log` and a `.tsv` per run, named by commit and start time, outside the build tree;
the `just test` step that builds `LeanCategories.All` records the whole library) -- see
[`docs/build-timings.md`](docs/build-timings.md), and the CI artifact step in `.github/workflows/ci.yml` (retention 90 days).

## The foundational corpus

<https://dzackgarza.github.io/lean-categories/> publishes the survey behind the reuse
gate: the admitted foundational sources read unit by unit, each definition and theorem routed to the
Lean declaration that owns it or recorded as having no owner, at a pinned Mathlib commit.
Its unmatched rows are this repository's formalization roadmap.

`site/` holds the pages. They are generated from the project's reference notes by
`just site-build`, previewed with `just site-preview`, and deployed by
[`.github/workflows/site.yml`](.github/workflows/site.yml) on every push that touches them.

## Mathematical design

This repository builds one higher-categorical mathematical language and its Lean
formalization. The broader programme has three coupled outputs with explicit ownership:

1. **A mathematical foundation in this repository, assembled in Lean from existing formalizations,** in which categories,
   higher categories, classifiers, functors, higher cells, limits, operations, and
   categories of structured objects have principled definitions.
2. **Leaves, written against the typed contract of `lean-cas-dsl-leaf-contracts`,** each supplying opaque
   computations (Sage's among them) for operations declared here, at their declared types and on the
   regions that it claims.
   Nothing a leaf states is believed: Sage's labels, parent graph, Python ownership and
   implementation accidents carry no authority, and a leaf's answers are judged only by the
   `cas-dsl` acceptance suite, which never sees the leaf.
3. **A computational mathematics DSL in `cas-dsl`** in which a mathematician
   introduces and interrogates objects by ordinary membership and notation, while
   formalization and backend routing remain invisible.

The conceptual compression: structures and axioms are **classifier morphisms**; an
assertion of structure is a **lift**; transport is **(homotopy) pullback**; compatible
structures are imposed by a **limit**; comparisons are **higher cells**; equations and
coherence come from **operation-built diagrams and fillers**; a named special object is
usually a **value of a generic functor**; a theorem is a **factorization, lift, or
comparison** — never data baked into a definition; computation is composed through the public APIs of the
same functorial structure. The current code is a 1-/2-truncated *realization* of that
foundation, never the foundation itself.

Work is aligned when it is stated at the lowest level at which it is generated, in
standard mathematics auditable by a working mathematician, such that later domains
(monoidal categories, stacks, spectra, derived objects, general limits) become instances
rather than refactors.

The full orientation — including the anatomy of agent drift — is
[docs/agents/mathematical-simplicity.md](docs/agents/mathematical-simplicity.md). The alignment lens every task should pass through
stays in [AGENTS.md](AGENTS.md). The **mathematical constitution** —
the definitions, variance conventions, truncations, exact sequences, and settled
conventions this repository formalizes — is [FOUNDATIONS.md](FOUNDATIONS.md)
("Mathematical Foundations of the Categorical Research Language", 66 sections: the
(∞,2)-ambient, classifiers and lifts, operation and diagram-extension classifiers, forms
and intrinsic lattices, discriminant theory, sites/stacks/deformation theory, full diagrams
of categories and their limits and colimits, the computational-language semantics, categorical presentations,
exact packages, and convex/reflection/period/degeneration geometry). AGENTS.md governs
*how* agents work; FOUNDATIONS.md governs *what* the mathematics is. The governing
execution state is the issue ledger
([#1](https://github.com/dzackgarza/lean-categories/issues/1): north star, decision
records) and the consolidated work units (#30–#40, #21–#29, #49, #53–#54).


## Development feedback and ownership

`just test-file FILE` is the public focused interface: one real `.lean` file, with missing, empty,
multiple or combined selectors rejected and a **60-second total admission budget** by default.
It does not prepare a new dependency set or broaden a selector into a test suite. `just --list`
keeps setup, builds, profiling, import analysis, broad lint, server control and full CI private.
`test-prepare TARGET` is the private route for explicit changed Lean inputs; Lake materializes
its manifest revisions first, preserves compatible shared artifacts, and then performs the
supported dependency build. Its complete dependent check is separately bounded at 300 seconds.

`AGENTS.md` documents `scripts/lean-admission.sh`, the common admission owner for interactive,
focused, batch, gate and cache producers. It acquires one shared heavy-QC slot across worktrees,
includes admission wait in the total budget, and records command, entry, wait, completion and
status in `build-timings/*.admission.log`. Nested producer steps inherit the outer group's lock
and deadline. A stuck producer or dead worker is a tooling problem, never evidence of a proof
failure; shutdown and independent Lake batch verification remain distinct concerns.

Git hooks are also bounded at the real caller: `test-commit` checks the staged index through the
existing shared Lean profile, and `test-push` uses its outgoing-ref contract. These checks are not
an empty recipe, a whole-suite gate or mathematical acceptance. The repository's formal proofs,
axiom reports and CI reviews retain their original authority. Feature 001 T088 tracks the full
#248 extension and finishes only with independent non-author M10 review.
