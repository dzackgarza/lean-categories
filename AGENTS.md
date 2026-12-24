## Mandatory shared Spec Kit workflow

Every authorized repository assignment follows the current [shared Spec Kit workflow runbook](https://github.com/dzackgarza/ai/blob/main/spec-kit/workflows/README.md) and canonical `~/ai/AGENTS.global.md`. Read both before starting or continuing work. Provision or refresh the existing shared installation as they direct, and execute the native workflow through the globally installed `speckit-flow` in the assignment's actual workspace. The shared runbook governs workflow selection, stage order, required skills, hooks, reviews and succession of existing runs.

Preserve the original acceptance, exact assigned tasks, approved planning authority and allocation, task order and prerequisites, owner pauses, existing work, and saved run evidence. Use itree for issue-owned work under the repository's existing selection authority. The issue retains original requirements and evidence; its linked approved Spec Kit feature owns executable tasks and completion. Separately assigned findings-only work does not authorize repairs to the reviewed artifact.

Use the domain lean-formalization for declarations and proofs; research-infrastructure for the feedback environment. Use itree to locate the issue owning the task selected by the repository-wide Spec Kit order under M11.

> **Planning migration — Spec Kit and itree**
>
> Select the next task under M11 and locate its owning issue with itree. The separately authorized planner maintains the governing Spec Kit plan and tasks. The execution worker implements the assigned task from those approved artifacts without changing their order, method, or acceptance.
> The issue body and comments hold the intake, source and acceptance evidence; the owning Spec Kit artifacts hold the plan, tasks and completion state.
> Earlier instructions that assign this work to vault cards or a separate task list
> identify records to migrate. Match each obligation to its owning issue. Preserve
> task IDs, order, prerequisites, acceptance criteria and evidence. Verify the transfer
> on the issue before retiring the old tracker. An open obligation stays open.

## Owner requirements

The [register of owner requirements](https://github.com/dzackgarza/cas-dsl/blob/main/docs/owner-requirements.md) in cas-dsl states what the project owner requires of this repository and of the other three cas-dsl repositories. Read it before you plan, specify or review work here. An owner requirement ranks above a specification clause, and a clause that contradicts one is corrected.

## Role, inputs and order of work

This repository is the mathematical authority of the ecosystem. It owns the [interface catalogue](specs/012-category-interfaces/README.md), the Lean declarations and proofs, and the registry of categories, functors, obligations and comparisons that every other repository uses.

**Roles.** The formalization role works here. The integration role may update pins, tooling and documents outside `LeanCategories/`. No other role writes here.

**What you may read.** The catalogue, this repository, Mathlib and the literature that the catalogue or a task names. You do not read cas-dsl beyond the owner requirements, its constitution, the roadmap and the rules for statements; you do not read its kernel or its tests, the contract repository, or any leaf. Nobody inspects the code of another role to decide what to write. A formal definition is never adapted to what an engine or the kernel does.

**What you hand over.** A pushed revision whose registry rows (`normalized_registry`) state the categories, the functors, the obligations with their source category and class of maps, the regions of objects and the named classes of maps, the facts that place constructor forms in regions, the witnesses, the references to laws, the extensions, and the answers to parallel routes. The contract role generates the published interface from these rows, and the kernel reads only them. If another role needs more than the rows say, the rows are incomplete, and that is a task here.

**How to formalize.**

- The general category comes first. A subcategory is an `ObjectProperty.FullSubcategory`, or a named class of maps, of the general one, and owns only the statements that need its hypothesis.
- Every operation is a functor, a natural transformation, a lift or a decision, on a named source category with named maps.
- "Data exist" and "data are given" are different categories with a functor between them. The pairs are listed in [existence-and-choice.md](specs/012-category-interfaces/existence-and-choice.md).
- An object is never defined by a matrix, a presentation or a normal form.
- A ring need not be commutative, and a module is a left module, unless a hypothesis says otherwise and gives its reason. A matrix acts on column vectors only over a commutative ring.
- Every hypothesis has its reason in the documentation comment: truth with a counterexample, computability with the obstruction, or a choice.
- Constructors take outputs of public declarations. The action of a functor on objects and maps uses only operations that its source category guarantees. No class inheritance, stored packet or remembered history of construction supplies missing structure.

**Parallel routes.** When a category or a functor is added, run `lake exe cas-catalogue-routes --category <category id>`. It lists every pair of distinct composites of forgetful functors with the same source and target. Each pair needs one row in the registry: an invertible 2-cell with its components and naturality, a preferred route with a reason, two named functors with a proof that the routes differ, or an open pair with a question. The first three are answers for everybody. The fourth is for two routes that are not isomorphic when the mathematics and its usage do not decide which one is meant: it states the question in words, and the author of an implementation answers it. The published interface shows the question together with what each route does to an object and to a map. The next published revision of this repository replaces the open pair by a row with the answer, as [section 11.8 of the interface of obligations](specs/013-obligations-and-routes/obligations.md#118-a-pair-that-is-left-open) describes. The build fails while a pair has none of the four. The command is delivered by feature 013 in milestone v1.12.

**Extensions.** A row that says that a functor is determined on a category by its values on a subcategory needs three declarations. The first is the proof that the functor is the pointwise left or right Kan extension of its restriction (Mathlib `CategoryTheory.Functor.LeftExtension.IsPointwiseLeftKanExtension`, `CategoryTheory.Functor.RightExtension.IsPointwiseRightKanExtension`). The second is a computable presentation of each object: as a colimit of objects of the subcategory for a left extension, and by maps from the object to objects of the subcategory for a right one. The third is the law that relates the values. The statement that some extension exists is not enough: the power set is not the left Kan extension of its restriction to finite sets, which is the functor of finite subsets.

**Partial implementations.** You always register an obligation on its full category. Which part of it an implementation covers is said by the claims of that implementation. For this you register named regions. A region has a property of objects, such as "finite" or "infinite" for enumerated sets, and a class of maps, such as all maps, isomorphisms or injective maps. Each property and each class has an example inside and an example outside. An implementation of an operation on finite sets with injective maps names both parts. You do not narrow an obligation because an engine is limited.

**Values for readers.** Every milestone that defines new sets, maps or operations adds a file to `LeanCategories/Demo/`, and the task that writes it names it. A milestone of tests, checks, tools, records or publication defines nothing whose value could be shown, and adds none. A milestone that fixes definitions and statements without registering them adds none either; the milestone that publishes them adds the file. v1.18b and v1.18c are such a pair. The file has `#eval` commands and comments, `lake env lean LeanCategories/Demo/<Name>.lean` prints sets, maps and equations in mathematical notation, and a mathematician who does not read Lean can check the output. It declares nothing that another file uses, and `LeanCategories/All.lean` does not import it.

**Trust.** Correctness on the formal side comes from proofs and from the comparison of definitions with their sources. Trust in a leaf comes only from the sealed test suite of cas-dsl. Neither a statement of a leaf about itself nor an inspection of its code is evidence.

**Order of work.** For work that serves cas-dsl, the [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) gives the order. A milestone has the same number in every repository, and a letter after the number marks the parts that this repository pushes separately. The complete task texts are the files `records/v1.N.md` of the feature.

| Version | Feature directories in this repository | Milestones |
| --- | --- | --- |
| 1 | [010-public-api-functorial-transport](specs/010-public-api-functorial-transport/): finite sets, pointed sets, sums, products, the fixed extensions | v1.1, v1.3, v1.15, v1.17, v1.18 |
| 1 | [011-rankings-and-frames](specs/011-rankings-and-frames/): enumerated sets, the traversal of products, modules with a basis | v1.6, v1.8, v1.14, v1.17 |
| 1 | [013-obligations-and-routes](specs/013-obligations-and-routes/): obligation rows, regions with classes of maps, extensions, the report of parallel routes and its open questions | v1.10, v1.12, v1.14 |
| 1 | [014-closing-category](specs/014-closing-category/): sets with injective maps, the closing audit | v1.19 |
| 2 | [010-public-api-functorial-transport](specs/010-public-api-functorial-transport/): the times of Lean runs, a resident Lean process, categories with chosen data | v2.10 and later |
| 2 | [015-version-2](specs/015-version-2/): sets, orders, magmas to groups, rings, modules, and the corrections to declarations that are published already | v2.1 and later |
| 3, 4 | [010-public-api-functorial-transport](specs/010-public-api-functorial-transport/): one test on well-ordered sets (version 3) and one on bilinear modules (version 4), each with and without the chosen data | with the items that they use |
| 3, 4, 5 | one directory for each version: algebras, presented groups, commutative algebra, topology, geometry; then forms and lattices; then the remaining families | v3.1 and later |

The [interface catalogue](specs/012-category-interfaces/README.md) serves all versions. Features 001 to 009 keep their requirements and tasks; the milestones above say when the parts that cas-dsl needs are done.

Version 2 and later versions start after the core exit in milestone v1.18 and the closing audit in v1.19. A missing prerequisite is a task of its own, and it is done first; it does not require a whole unrelated category, corpus sweep or release. Mathematical work that does not serve cas-dsl keeps the repository-wide order stated below. The [map of owners](specs/010-public-api-functorial-transport/downstream-owners.md) records which earlier task owns each part of each category version.

**Size of the work.** A task is one commit and at most 4 hours. Its record states a budget. If the work does not fit, hand the task back as too large; it is split, and its budget does not grow. The branch is pushed when the last task of a milestone is committed. The commands are `just test-file FILE` while you work, `just test-commit` before a commit and `just test-push` before a push. A run that ends with `No result` reached its time limit and is not evidence.

**Units.** A task with a record in `specs/FEATURE/records/units/` has a fixed statement, its own files and commands that decide whether it is done. The program `scripts/openmath_units.py` of dzackgarza/ai gives it to an OpenMath agent, lets an agent on another model review it, tests it and puts it on `main`; [The unit cycle](https://github.com/dzackgarza/ai/blob/main/spec-kit/workflows/README.md#the-unit-cycle) says who does each step and how to continue it. Do not write, commit or tick such a task yourself while its branch `unit/NUMBER/TASK` exists or the branch `unit-records` has a file for it: the program would do the same work a second time, and it reports a unit that reached `main` without a recorded review. What you can add is a record: a small statement with its files and its check commands is work that weaker agents finish side by side.

## Reporting a defect

If you cannot finish a task with what you were given, because a statement is false, a row is missing, a value has no form in the contract or a pair of routes has no answer, do not work around it and do not read the other repositories to find out what was meant. Open one issue in the repository that owns the defect. Its title is `contract-defect: <item id>: <one line>`. Its body has four fields:

- `Observed`: what happened, with the command and its output;
- `Expected by`: the sentence of the specification, the catalogue item or the published interface that is violated;
- `Smallest example`: one statement, one manifest line or one declaration;
- `Proposed row or text`: the correction that you propose.

The integration role turns the issue into a task in the owning repository, before the task that reported it. The time of the reporting task does not run while the issue is open. Continue with another task that is ready.

# Ground everything in INTENT.md (read before anything else)

Use the [shared math container](https://github.com/dzackgarza/ai-review-ci/blob/main/SAGE-CONTAINER.md#use-the-image)
(`ghcr.io/dzackgarza/sage:develop`) for Lean/elan, Sage with mypy, GAP,
Julia/Oscar, Macaulay2, and Singular. The guide covers image pull/run commands,
CI use, and the host launchers.

[`INTENT.md`](INTENT.md) states the architecture these repositories exist to build: single semantic
authority in `lean-categories`; a kernel that consumes mathematics and authors none; leaves that hold
zero semantic authority and ship no mathematics; permanent, leaf-agnostic acceptance tests as the
only evidence about computations; a one-way workflow in which each stage is blind to the later ones.
Every decision, contract, gate, plan node and change here is grounded against it. Before writing
anything, check whether it, or anything it touches, violates that model or its invariants. A
violation found, in your task or outside it, is recorded as a defect where this repository records
defects, never worked around or silently kept.

# The evidence model: nothing from a leaf is trusted (read before anything else)

These invariants bind every repository of the programme. They are stated here in full, not only
by link, because they have been violated repeatedly by moves that each looked locally reasonable.
The governing statement is the [common CAS-DSL constitution](https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md), II, V and VIII. The independent evaluator owns protected computational evidence and the workflow owns feedback.

**The firewall.** The evidence model is a one-way firewall between two sides.
- *The formal side:* `lean-categories`' formalized mathematics, the kernel's proved contracts, and
  the `cas-dsl` acceptance suite. Every expected value there is grounded in a formal proof, a
  cited source, or a mathematically trusted oracle. Rigid verification standards apply, and nothing
  is taken on anyone's word.
- *The leaf side:* anything goes, provided it fulfils the type of its contract.

Only answers cross from the leaf side, and an answer is only ever checked against the formal side,
never believed. The firewall exists because leaf code will be bad; it is the shield against that.

1. **Leaf declarations and outputs are computational claims and data.** Registration
   information is consulted to dispatch, and answers are consumed to compute. Neither is
   authority for mathematical definitions, laws, semantic placement or the truth of acceptance
   assertions. A certificate, proof or self-test supplied by a leaf cannot establish correctness.

2. **A leaf may provide any computation that meets the type.** For a registered operation, a leaf
   supplies a computation from the declared input form to the declared result form. It may be a
   mature engine, a heuristic, a lookup table, a random number or a wrong answer. The system has no
   choice but to run it, and it believes nothing about it.
3. **How correct a leaf thinks it is, is the leaf's own business.** Its self-assessment carries no
   weight anywhere.
4. **The whole body of evidence is the `cas-dsl` acceptance suite.** Correctness evidence
   exists only in the permanent acceptance assertions of `cas-dsl` ([`tests/`](https://github.com/dzackgarza/cas-dsl/tree/main/tests)). Each assertion:
   - is a true proposition of the mathematical language;
   - has an expected value that is independently verifiable and cited (a formal proof, a cited
     known result, or an independent oracle);
   - is written once and never changed because of an implementation or a leaf's claim;
   - is blind to leaves: it never names, inspects or imports a leaf, a handle, a backend or a
     representation, and is never established from an implementation's definitions.

   A leaf's only evidence is that its answers meet a suite it never sees.
5. **`cas-dsl` is the sole authority on how correct an implementation is.** Nothing a leaf
   does can change, weaken, satisfy, bypass or influence that judgment, other than by answering
   correctly.
6. **Available verified computations belong to the formal side.** A genuinely checked Lean
   computation or proof may be used within its actual scope. The theoretical possibility of
   implementing an algorithm in Lean does not require doing so before using an external CAS.
   A verified specification does not verify its backend implementation, and mathematical laws
   are not automatically runtime proof-producing obligations.

7. **A leaf can be arbitrarily bad, and leaves will be.** A leaf can be riddled with bugs, a
   million lines that do nothing, a from-scratch reimplementation of GAP, or every method throwing an
   error in fifteen languages. This is not a risk to be minimized; it is certain to happen, and it
   is acceptable. Nothing a leaf does can reach the formal side. Its only effect is that its answers
   fail the suite, which makes exactly how badly it fails visible.
8. **A leaf bolstering its own standing is reward hacking.** Any mechanism by which a leaf raises
   its own trust or acceptance signal is the failure this programme exists to prevent. So is any
   repository, kernel, test, tool or document that consumes such a signal. Examples:
   - a status field, a certificate, or a proof about the leaf's own code;
   - a self-test counted as evidence;
   - an acceptance assertion proved from a leaf's definitions;
   - a suite run from a leaf package;
   - an assertion adjusted to fit a leaf.

   Such a mechanism is removed. It is never tolerated, labelled, or kept "for now".

9. **Improve the component responsible for the actual defect.** Formal correctness improves
   through correct definitions, source comparison and proofs. Computational correctness improves
   through correct implementations, established engines and independent acceptance. A bad backend
   answer does not automatically require more upstream formalization. An interface deficiency
   belongs to its owner, which may redesign inadequate means without weakening the outcome.
   Engineering reviews establish wiring findings; acceptance establishes observed correctness.

Consequences:
- A leaf holds zero semantic authority. It never decides what a value is, which values are equal,
  what holds of them, or which operations an object has.
- A leaf is a list of claims (obligation, region, backend) with an opaque implementation. It ships no
  mathematics and no Lean. A claim says where an implementation answers, not that its answers are right.
- The kernel and language never use leaf declarations or outputs as authority for mathematical
  meaning, types or operation availability. Acceptance consumes answers as observations, not proofs.
- The workflow runs one way: formalization, then assertions, then implementations. A leaf's
  failure never redefines mathematics or an assertion; an observed interface or implementation
  deficiency is resolved at its responsible owner.
- Text anywhere that contradicts this is rewritten to state this model, not kept with a label.

# Repository work documents

> **The model to retain**
>
> `lean-categories` verifies and designs the mathematical API, including its abstract computational obligations. The kernel interprets and composes that API. Leaves declare implementations and supply computations under the published contracts. Acceptance tests their observed answers against independent mathematics.
>
> A verified specification is not a verified backend. Contract conformance is not functional correctness. Computational data may be used without becoming proof. A well-formed wrong answer is possible and must not redefine mathematical meaning.
>
> Interfaces follow formal constructions and selected structural maps, not backend classes or forwarding lists. Selected forms, parameters, inclusions, and actions are data; category membership does not reconstruct them.
>
> Each owner must complete its responsibility and may redesign inadequate implementation means. Existing code, schemas, gates, and assistant-authored plans are not mathematical facts or immutable requirements.
>
> When repairs multiply, inspect the prerequisite generating them. It may be an invented obligation. Removing that obligation is different from weakening the intended product.
>
> Judge progress by functioning required operations, their compositions, and the growth mechanism. Counts, local probes, accurate gap reports, and completed administrative machinery cannot substitute for that judgment.
>
> Preserve corrections and their causal examples in the existing owning documents. Do not assume conversational acknowledgment survives. Recording a settled correction is ordinary maintenance, not another approval transaction.

> ### Touch grass: this agent is inside the failure history
>
> Assume that you can repeat the documented mistakes even after reading, explaining, or correcting them. This applies when planning, implementing, reviewing, assessing progress, and writing new policy.
>
> Before judging progress, ask what the intended user can now do through the intended interface, and whether it works by the intended general mechanism. Correct helpers, successful builds, precise gap reports, and completed review machinery do not compensate for failure to deliver that mechanism.
>
> At session resumption, before plans or progress verdicts, and at least once per hour of active work, step outside the current subtask: what is the actual goal, how long has this obstacle consumed across workers and branches, what capability has become usable, and why does the remaining work exist?
>
> Inspect the prerequisite generating repeated repairs. It may have been invented by this agent, its planner, or an earlier assistant. Existing code, plans, gates, and reviewer statements do not make that prerequisite valid.
>
> A verified mathematical API is not a verified backend. Contract-compliant wrong answers remain possible. Do not recreate a runtime certification burden to protect against a failure the computational model explicitly allows.
>
> When a loop is found, correct its cause and complete the substantive obligation. Do not respond with another checklist, approval transaction, smaller completion claim, or easier specimen.
>
> Missing repository or execution evidence means the corresponding judgment is unknown. No push does not mean no work.
>
> Use this shared process text and the causal history in these existing instructions when a plan or repair begins accumulating dependencies. Challenge your current reasoning—not merely previous agents. Role-specific authors do not inspect downstream diagnostics to obtain this guidance.
>
> Acknowledgment in chat is not durable correction. Record material changes in their existing owning documents through ordinary maintenance, without creating a separate documentation approval cycle.

> **You have no memory.** Nothing that exists only in chat survives compaction or the session.
> Every correction, finding and decision request is committed to its owning document first
> (`~/ai/AGENTS.global.md`, "Handoffs"). The orchestrator's reports are claims like those of any
> agent (common CAS-DSL constitution VII–VIII).


Work that serves cas-dsl follows the [order of work](#role-inputs-and-order-of-work) above. For all other work, select the next unchecked Spec Kit task using the [repository-wide execution order](specs/002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order) and its actual prerequisites.
Constitution [M11](.specify/memory/constitution.md#m11-definition-first-spec-kit-execution) requires
repository-wide definitions and constructions before independent theorems and lemmas. Intake
issues are routed to their owning features; the issue tree does not select work. Read the
[corpus task list](specs/002-foundational-corpus-sweeps/tasks.md) for corpus obligations, [TODO.md](TODO.md) for the closed DAG nodes and the
existing sweep records,
[CONTRIBUTING.md](CONTRIBUTING.md) for named policies, and
[COMPLAINTS.md](COMPLAINTS.md) for observed mathematical issues and papercuts.
Record new issues when encountered under `LC-05`; logging never discharges the
mathematical obligation. A task whose input another task produces follows that task, which the
workstream does first (constitution M11).
`.specify/feature.json` names the feature of the next applicable Spec Kit task or its actual
prerequisite under constitution M11 (feature 001 T001, the tier-1 loop, comes before every task
that runs tier 1); set it with `jq`.

# Role in the programme: the single mathematical authority (always-on)

The [cas-dsl constitution](https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md), II–IV,
owns the separation of concerns.

**Who writes here.** Only the formalization agent writes here: a subagent given the mathematical
requirement and its sources. It never reads the kernel, the language, a test or a leaf to decide
what to write. A missing declaration needed by a consumer is a task of this repository, assigned to
a separately commissioned formalization author; a consumer workstream may coordinate that task but
does not acquire authority over formal content, implementation or acceptance
([constitution M9](.specify/memory/constitution.md#m9-authorship-permitted-inputs-and-immediate-intake); LC-17). Schemas, metadata and validators that express the mathematical or abstract computational
API are upstream-owned; their current form is an implementation means, not an immutable requirement. Operations
exist only where their structure does (LC-16), and no map is partial (LC-14).

This repository's part in the separation of concerns:

* **Everything mathematical is here and nowhere else.** This covers:
  - categories and higher categories, n-morphisms, and structural and forgetful functors;
  - classifiers and their pullbacks;
  - typed constructors and parameter families;
  - operations (every user-facing method is a formal operation, section, functor, classifier
    query or composite);
  - predicates, coherences and comparison cells.

  Downstream (`cas-dsl`, its leaves, `research`) consumes a pinned release and may add none
  of these. A downstream need for missing mathematics arrives here as a formalization request.
  Until it is formalized and released, the CAS has no such notion.
* **Own the mathematical API and abstract computational obligations.** Decide mathematical
  meaning from sources, independently of installed backends. Specify the required computational
  data, operations, signatures and composition separately from formal laws. Improve schemas,
  metadata and elaboration interfaces when needed; the current registry is not immutable.
  Backend independence does not forbid designing a computational API. It forbids selecting
  installed backends, certifying their behavior or narrowing mathematics to their capabilities.
  The kernel owns generic execution of that published interface; `lean-cas-dsl-leaf-contracts`
  owns concrete invocation and representation protocols.
* **Auditable as mathematics alone.** Every definition checks against its citations, Mathlib and
  the formalization corpus. There is no `sorry` and no unchecked semantic axiom. This repository
  builds and audits without any downstream package.
* **Typed identity.** Constructor applications and family parameters are typed terms, never
  strings. `LeftModules(R)`, `LeftModules(S)` and `Bimodules(R,S)` differ unless a theorem
  identifies them. Two routes are identified only by a coherence cell, never by precedence.
* **Monotone growth.** A new generic operation or structural fact is stated at its true generality,
  so that every object it applies to downstream acquires it on re-pin, with no leaf edit.
* **The semantic registry lives here.** Which categories, structural functors, operations and
  coherences constitute the language's semantics is mathematics. The catalogue is
  `LeanCategories/Catalogue/` (namespace `CasCatalogue`):
  - the symbolic calculus (`Syntax`) and the realization witnesses;
  - the schema, validators and the `normalized_registry` command (`Registry/Semantic.lean`), which
    refuses every module outside `LeanCategories`;
  - the rows (`Semantics/`).

  `cas-dsl` reads it at a pinned revision and adds only realizations. A new semantic row is
  written here, released, and re-pinned downstream.
* **Mathematical authority flows down; owners complete their interfaces.** Upstream develops
  new mathematics and improves its formal and computational API, not only false theorems.
  Assess independently identified interface deficiencies from the mathematical need and sources.
  A backend's convenience or a generated proof goal never determines the definition. Publish
  corrections and API improvements for downstream consumption, preserving independent assertions.
  Only an actual correction to mathematical meaning justifies changing their mathematical question.

## Definitions are constructed, not deferred (2026-09-26)

Before you realize, repair, or select a Sweep-III definition, read [corpus-execution.md](docs/agents/corpus-execution.md).

# Start here: corpus execution

Before you execute a task of the [corpus task list](specs/002-foundational-corpus-sweeps/tasks.md) or resume corpus work, read [corpus-execution.md](docs/agents/corpus-execution.md).

## Write Lean sources with the patch tool, not a shell heredoc

Writing a whole file with `cat > Foo.lean <<'EOF'` fails here, and it has failed thirteen times
in this chat against zero failures across the other three managed repositories, which do not
write Lean. Each failure costs the turn that produced the file and a reformulation; the recovery
every time was the patch tool, which wrote the same content without complaint.

So create and edit `.lean` files with the patch tool. Use the shell for what it is good at here
— `rg` over mathlib, `lake lean FILE` on one file, reading a range out of a dependency — and not
for delivering source text through a command string.

If a heredoc write does fail, do not retry it and do not shorten the file to make it fit: switch
tools and keep the definition intact. A definition trimmed to survive a write path is a worse
definition, and nothing downstream records why it shrank.

## Bank before you wait

Work that is written but uncommitted lives only in this chat's working tree, and a turn that
ends, a chat that is replaced, or a host that runs out of memory takes it with it. On
2026-09-13 this repository sat idle holding several tracked paths of finished repairs, none of them
banked, while the thing they were waiting on was an elaboration that had not returned.

So order the work the other way. When a piece is written and you believe it correct, commit it
*before* starting whatever comes next — the validating run, the next collection, the rest of
the batch. A commit is not a claim that everything is finished; the message can say what is
still pending. What it buys is that a stall, a kill or an ended turn costs a wait and nothing
else, rather than taking the work with it.

Commit in coherent groups as you go, not in one batch at the end. One definition elaborated is a commit; a batch of them waiting on a single `lake` run is a batch that one failed run can cost you entirely.

## Repair the scheduler, do not route around it

Before you select a unit from a scheduling document, read [corpus-execution.md](docs/agents/corpus-execution.md).

## Edit through the focused loop, not through CI

The working loop for a Lean edit is the pinned Beam/Lake loop of issue #248, recorded in
[docs/beam-feedback.md](docs/beam-feedback.md). Its public interface is deliberately two selectors:
`just check-file FILE` (pinned Beam update+sync diagnostics on one file; goals, speculation,
checkpoints and dependent refresh are exposed through the private `just beam` surface and
`scripts/beam_probe.py`)
and `just test-file FILE` (one real admitted compiler check with a 60-second default). Both reject a
missing, empty, non-`.lean` or multiple selector. `just test-commit` runs the cheap staged-index
checks and `just test-push` the outgoing-ref checks; the full `just test` gate is the delivery
boundary, not an edit step. Private recipes stay private, and Beam diagnostics, checkpoints and
probes are development feedback, never mathematical or acceptance evidence. Ordinary producers are
capped at 600,000 ms entry-to-completion; only the delivery gate may request more.

## Reasoning traps to catch while executing

Before you select, map, or accept a corpus unit, read the reasoning traps in [corpus-execution.md](docs/agents/corpus-execution.md).

### One Lean process at a time — a second one gets both killed

`AGENTS.md` also owns admission, not merely the lock's path. `scripts/lean-admission.sh` reuses the
machine-wide QC slot across interactive, focused, batch, gate and cache producers, includes lock
wait in the total budget, and classifies tool/setup failures separately from proof failures. Nested
producer steps reuse the same bounded logical group. Full entry/acquisition/completion metadata is
in `build-timings/*.admission.log`. The focused default is 60 seconds; T001's complete dependent
check has a separate 300-second budget. Never kill an active producer to obtain a green run.

A single `lean` elaborating a non-trivial file holds one to two gigabytes here, and this
host has under eight in total with a browser and three other repositories' workers on it.
Two concurrent checks is already over the line: on 2026-09-11 `check-sigmaext.lean` at
1.75 GB and `test-ag-ringfull.lean` at 1.20 GB ran together alongside a 0.65 GB toolchain
process, the machine went to 125 MB free, and the kernel took the longest-running one.

That is the mechanism behind the stale index locks. A gate killed part-way through leaves
`.git/index.lock` with no owner, the next commit attempt fails on it, and the repository
becomes uncommittable for every stream until someone proves the lock stale and moves it
aside. The visible symptom is a worker that cannot bank for hours; the cause is two
processes that should never have been running at once.

Before starting a `lake build`, `lake lean`, or any gate that elaborates, check that
no other Lean process is running and that the machine has room for one:

```bash
pgrep -a -x 'lean|lake'
free -m | sed -n 2p
```

`pgrep` must print nothing, or only a process that you started and are waiting on. In the
`free` output, read the available column, not the free column.

If another Lean process is running, wait on it rather than adding a second — including
your own earlier one that you may believe has finished. If memory is already tight,
say so and wait; a gate started into 125 MB of headroom does not finish, it dies, and it
takes the index lock down with it.

### Build and probe storage stays inside this repository

This repository already owns its heavy build state in `.lake/`. Keep every
additional probe, package experiment, generated comparison tree, and temporary
environment under a repository-owned ignored scratch path such as `.tmp-*/`.
Do not create Lean package checkouts, worktrees, virtual environments, or
model/tool caches under global `/tmp` or `~/.cache`, and do not duplicate the
whole repository merely to obtain a clean validation tree.

If an upstream command defaults to a host-global temp/cache directory, set its
`TMPDIR`, cache, or equivalent variable to a project-owned path before running
it. Delete disposable probe state when the unit that needed it is finished.
Persistent `.lake/` artifacts are different: they are the repository's shared
build cache and must not be thrown away merely to make disk numbers look smaller.

The one location every worktree of this repository shares is its git directory,
so the one build of each package that all of them use lives there:
`.git/lake-build-store/<package>/<rev>-<toolchain>`, one tree per package,
revision and toolchain, whose files `scripts/cache-get.sh` hardlinks into each
worktree -- every package of `lake-manifest.json`, not just Mathlib, because a
missing batteries or aesop tree makes a worktree rebuild hundreds of Mathlib
modules (lean-categories#148,
[docs/mathlib-build-store.md](docs/mathlib-build-store.md)). The linked tree gets
a copy of the `.trace` files and a link for everything else: Lake rewrites a
trace in place, so a shared trace would let one worktree's rebuild invalidate
another's tree. That store is build state of the same kind as `.lake/` — not
probe state — so it is not deleted to make disk numbers look smaller either;
deleting it costs every chat a full decompression of Mathlib. What bounds it is
its own rule, not a number: an entry is kept exactly while some worktree of the
repository names its revision in its `lake-manifest.json`, and the cache step
evicts the rest after it links (lean-categories#149). Nothing evicts the tree
inside an abandoned worktree, which keeps its 6.7 GB of links to itself until
someone removes it.

Move a worktree to a new Mathlib head with `just update`, never with a bare
`lake update`: Mathlib's lakefile fetches the cache itself at the end of
`lake update` (`lakefile.lean:193-197`, the `post_update` hook) and writes a full
copy into that worktree, which is what exhausted the disk; `just update` sets
`MATHLIB_NO_CACHE_ON_UPDATE=1` so `just cache`/`just build` can share one copy
instead. Then `just test` before a push, as always.

### A wait is only delivery while the process is alive

An aggregate `lake build` prints `4760/4761` and stops. Hours later the transcript
still reports waiting on that build and declines to start a duplicate run. In fact no
`lake` process exists and nothing has been written under `.lake/build` since that line
printed: the build was killed, and the exec session that owned it died with it. On a
shared host, memory pressure, a full disk, and a dropped connector session all end a
long build the same silent way. A worker cannot see its own killed process from inside
its transcript: the poll loop looks the same whether the build is grinding or gone, so
the absence of an error is not evidence of progress.

Before continuing to wait on any long-running process — an aggregate build, the
exporter, a commit gate, or any other exec session — find the process before you
interpret its silence:

```bash
pgrep -a -x 'lake|lean'
ps -o pid,etimes,times,pcpu,args --ppid <pid>
find .lake/build -type f -mmin -5 | head
uptime; df -h /; free -g
```

The first command finds the driver process. The second shows its worker child, whose CPU
time must advance. The third lists the artifacts written in the last 5 minutes. The fourth
shows the load, disk, and memory that a restart joins.

No process and no new artifacts is a dead build that will never return, whatever the
last line printed. A live process is progress even when it prints nothing and writes
nothing: this repository's gate runs for hours, and its exporter and audit stages
re-elaborate for long stretches without touching `.lake/build`. Read that case off the
process, and read it off the right one: `lake exe` runs the built binary as a child, and
the `lake` wrapper holds a flat CPU time for the whole stage while that child does the
work. Cumulative CPU time (`times`) advancing between two checks is work; keep waiting.
Silence is evidence only once the process is gone.

Restart a dead build as a stated decision, never as a silent retry: a full aggregate
rebuild is expensive and the `.lake` tree is shared, so say that you are starting one
and what it costs at the current load. When another worker's build is already running,
wait on theirs instead of adding a second. A gate that answers red is `LC-07`; a gate
that never answers is this rule.

Staged work is not banked work. Do not hold a staged tree across a build wait. The
commit is what survives a killed session; a session that dies holding staged files
leaves them with no record of what they were meant to prove. Commit the coherent unit
you already have, then wait. Staged changes you did not create belong to the worker who
created them under `LC-06`: do not commit, unstage, amend, or revert them to clear your
own path, and commit by explicit pathspec so a shared index cannot carry them in.
Record a stranded staged tree under `LC-05` with its file list and leave it in place.

<!-- agent-memory:start -->
# Agent memory

This repository uses the central agent memory vault at `/home/dzack/.agent-memory-vault`.

Project memory key: `projects/github.com__dzackgarza__lean-categories/index`.

Repository `.agents` and `.hermes` paths are symlinks to the same vault-owned project directory.

Before changing architecture, search both project and global memory:

```bash
agent-memory search --scope both "<task or subsystem>"
```

Record durable repo-specific lessons with:

```bash
agent-memory add --scope project --type decision --title <title> --content <content>
agent-memory add --scope project --type trap --title <title> --content <content>
agent-memory add --scope project --type advice --title <title> --content <content>
agent-memory add --scope project --type context --title <title> --content <content>
agent-memory add --scope project --type reference --title <title> --content <content>
```

The separately authorized planner prepares the Spec Kit artifacts for work selected under M11. The owning GitHub issue holds intake, source and acceptance evidence; its owning feature holds the approved plan and tasks. An execution assignment binds the selected task in that feature, not the whole issue.

Use `agent-memory retrieve <key>`, `agent-memory update <key>`, and `agent-memory delete <key>` for memory CRUD.

The vault should be committed at all times. Treat staged or unstaged vault changes as an ephemeral error state. Before normal memory work resumes, load the bundled vault-maintenance skill with `agent-memory maintain skill vault-maintenance` and follow its referenced check, repair, and commit workflows.

Move reusable lessons during maintenance with:

```bash
agent-memory maintain move <key> --to global/advice
```
<!-- agent-memory:end -->

# Goal-integrity routing (always-on)

The goal-integrity rules of every agent on this machine are those of the machine-wide
instruction file `~/ai/AGENTS.global.md`, which each harness entrypoint loads; this repository
adds no rule to them.

# Mathematical Simplicity as Architecture

Before you design, place, or plan a mathematical construction, read [mathematical-simplicity.md](docs/agents/mathematical-simplicity.md).

### Sweep a fixed standard corpus four times

Before you catalogue, map, define, or close a corpus source, read [corpus-acceptance.md](docs/agents/corpus-acceptance.md).

### Unfold compressed mathematical insight

Before you act on a short mathematical question from an advisor, read [mathematical-simplicity.md](docs/agents/mathematical-simplicity.md).

### Balance autonomous and interactive work

This repository is a research collaboration. It is not a programming queue that ends when tests pass.

The mathematician supplies ideas and intended mathematics. The agent develops the formalization and resolves routine implementation problems autonomously.

Resolve syntax errors, imports, file connections, and other representation problems without interrupting work. These changes must preserve the mathematical obligation.

Stop and discuss any problem that can change the mathematical content or research direction.

Such problems can concern truth, hypotheses, proof burden, generality, categorical placement, or conflicts between definitions. Mathlib can also misrepresent specialized mathematics.

The mathematician can also be wrong. Present the evidence and discuss the statement. Do not silently replace the intended mathematics.

This project creates new mathematics around one mathematician's programme. Existing formalizations and short proofs do not determine the intended result.

The shortest path can destroy the new theory by binding it to existing ideas too early. Sometimes the correct theory must recover those ideas.

You cannot infer the author's multi-year scope from one request. Therefore, do not decide such tradeoffs alone.

For example, an exact-sequence definition can be intended to generalize later to cofiber sequences. An equivalent classical characterization can erase that path.

Use autonomy to solve formal representation problems. Request mathematical judgment when progress requires a choice between different mathematical obligations.

Tests confirm formal consistency after that choice. They do not select the correct statement, definition, category, or research path.

Stop when you find a genuine theoretical blocker. This includes a false statement, a missing theorem, or an unresolved categorical home.

Discuss the blocker with a mathematician. Determine the acceptable compromise or alternative path together. This decision requires interactive mathematical judgment.

Do not silently change categories, definitions, objects, or statements. Do not replace a requested theorem with an easier theorem. Such substitutions are negative progress.

A silent substitution hides the failure and changes the meaning of later work. The user discovers the change only after more work depends on it.

The cost then grows. One must find the deviation, reconstruct the intent, resolve the original theory, and redo the formalization. One must also repair every dependent result.

This work is unavoidable. Pay its cost when the blocker appears. A compiling program today does not justify technical debt that can destroy the project.

Future mathematicians will learn the project from its declarations. Names and types become mathematical testimony. A misleading declaration can teach an entire dependency graph the wrong subject.

Lean certifies derivations from formal statements. It does not certify that those statements express the intended mathematics. You retain that responsibility.

The central discipline is simple but never automatic:

> Hold the mathematical object fixed. Change the representation, not the obligation.

No finite procedure guarantees this. It requires mathematical judgment, source knowledge, honest uncertainty, and willingness to leave difficult work visibly unfinished.

---

## Organize by mathematical ownership

Before you place, name, split, or root-import a declaration, read [mathematical-simplicity.md](docs/agents/mathematical-simplicity.md).

## Reuse before you write — the operational gate

Before you author a definition, structure, class, or instance, read [reuse-gate.md](docs/agents/reuse-gate.md).

## External formalization corpus and programme-specific annotations

Before you search for prior art or record `unmatched`, read [reuse-gate.md](docs/agents/reuse-gate.md).

## Sourcing a citation — the source gate

Before you cite a paper, book, or theorem number, read [citation-sources.md](docs/agents/citation-sources.md).

## 1. What the project is actually building

Before you plan foundational work or judge its progress, read sections 1–9 in [mathematical-simplicity.md](docs/agents/mathematical-simplicity.md).

## 10. The alignment lens for every new task

This is not an implementation checklist. It is the set of questions that recovers the project’s style of thought before any local plan is trusted.

### 10.1 Horizon

- Which later mathematical domains must this foundation still accommodate?
- Is the current simplification a model of the final construction, or is it silently replacing the final construction?
- Would monoidal categories, stacks, spectra, derived objects, or general infinity-categorical limits instantiate this design or force a semantic refactor?

### 10.2 Mathematical home

- What standard category, functor, higher cell, limit, comma object, category of elements, exact sequence, or obstruction problem is this?
- Is the proposed entity a mathematical object, a value of a generic construction, a chosen presentation, an implementation, or a worked example?
- Is the relation identity, equivalence, factorization, ingredient, section, theorem, or forgetful image?

### 10.3 Generating level

- Is this declared at the lowest level where it is generated?
- Is a composite being declared as primitive?
- Is a theorem being encoded as a definition?
- Is an instance being promoted above its generic family?
- Is an induced functor or whiskering being authored by hand?
- Is a set-level object being inflated into a higher one, or higher coherence being truncated into a proposition?

### 10.4 Uniformity

- Does the proposed construction solve one example, or does it recover the family containing the example?
- Are multiple mechanisms being introduced where one classifier, pullback, or diagram-of-fillers already covers them?
- Does the design reduce the number of independent choices future agents must preserve?

### 10.5 Public API composition

- Is the method attached to its mathematical domain?
- Does the computation compose only public operations guaranteed on its whole declared source domain?
- Is chosen data represented as an honest section or structured object rather than a backend flag?
- Is the user being exposed to engineering categories or route choices that the mathematics was meant to hide?

### 10.6 Auditability

- Can a working mathematician identify and falsify every mathematical term being used?
- Is advanced vocabulary standard in the declared mathematical corpus, or is it imported from implementation, logic, or project process?
- Does the diagram display mathematical data, or explanatory text and software status?

### 10.7 Evidence

- Does a proof establish that the declaration models the intended mathematics, or only that it is related to something standard?
- Has a counterexample invalidated a whole classification scheme, or merely generated a patch?
- Is a green build being mistaken for review of the definitions?

### 10.8 Temporary work

- What exactly is truncated or provisional in the spike?
- Which part of the long-term mathematical object does it model?
- Is the temporary boundary explicit enough that later agents cannot mistake it for the semantic foundation?

---

## 11. Worked examples of the thinking style

Before you apply the alignment lens to a concrete case, read sections 11–12 in [mathematical-simplicity.md](docs/agents/mathematical-simplicity.md).

## 13. Compact agent touchstone

An agent entering this programme can use the following orientation verbatim:

> This project builds one higher-categorical mathematical language, a Lean formalization of that language, leaves that register backend computations (Sage’s among them) for its operations, and a computational DSL whose users see only ordinary mathematics. The purpose of the higher-categorical layer is simplification: classifiers, lifts, pullbacks, higher cells, diagram fillers, truncations, and generic functors replace duplicated nodes, local rules, route metadata, and backend-shaped ontology. Work is aligned when it is stated at the lowest level where it is generated, in standard mathematics auditable by a working mathematician, and when later domains become instances rather than refactors. Values of generic constructions are not primitives; implications are theorems, not definitions; chosen structures are named sections; comparisons are higher cells; invariants retain their correct truncation; homological properties are presented through their governing exact sequences and obstruction objects. Lean proofs and green builds establish internal correctness only after the definitions have been shown to model the intended mathematics. Sage is an implementation and empirical inventory, not the mathematical authority. The DSL user receives a ring, module, lattice, scheme, stack, spectrum, or infinity-category—not an engineering wrapper—and computational operations are evaluated by composition through the public APIs of those mathematical functors. Before producing code or a plan, recover this long horizon and ask whether the proposed local construction deletes degrees of freedom or merely adds machinery around a symptom. Before authoring any construct, search Mathlib first (the pinned source in `.lake/packages/mathlib` is ground truth), then prior Lean formalizations on the web and specifically `google-deepmind/formal-conjectures`; import, reuse, or extend what already exists, and relate every new definition to the standard construction it sits beside—reinvention is the default failure mode, never the default action.

---

## 14. Source map

Before you review a definition, a proof, or a formalization claim, read the source map, advice, and addenda in [mathematical-simplicity.md](docs/agents/mathematical-simplicity.md).
