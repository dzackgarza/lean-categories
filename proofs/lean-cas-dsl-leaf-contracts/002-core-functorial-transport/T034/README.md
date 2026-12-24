# The typed leaf contract of cas-dsl

## Place in the ecosystem

This repository is the only connection between the kernel of [cas-dsl](https://github.com/dzackgarza/cas-dsl) and the programs that compute, the leaves. The mathematics comes from [lean-categories](https://github.com/dzackgarza/lean-categories). The interface that a leaf implements is generated here from its registry. The leaves are in [lean-cas-dsl-leaves](https://github.com/dzackgarza/lean-cas-dsl-leaves).

- **Who works here:** the contract role. The integration role updates the pin of lean-categories.
- **What it reads:** the registry rows of lean-categories and the [interface catalogue](https://github.com/dzackgarza/lean-categories/tree/main/specs/012-category-interfaces). It reads neither the kernel, nor the tests, nor a leaf.
- **What crosses the contract:** from the formal side, obligations with laws, regions and routes; from a leaf, claims and answers for parallel routes; during a computation, typed requests, typed answers, failures and handles. Nothing else crosses: no proof, no confidence value, no status, no name of a backend in a mathematical statement.
- **Who relies on it:** a leaf author writes a leaf from the directory `api/` and [docs/claims.md](docs/claims.md) alone; the kernel uses the Lean library `CasContract`.

Trust in a leaf comes only from the sealed test suite of cas-dsl. The conformance scenarios of this repository check the form of messages and the examples of the contract.

## What a leaf declares

A manifest `leaves.json` (format version 3) lists claims. A claim names an obligation, the region of its source category on which the leaf provides it, the class of maps on which it also provides the action, if any, and the backend that answers. The list `inProgress` names regions that the author is working on; they provide nothing and are printed by the audit. The list `extensions` names theorems of the formalization by which a claim on a small region gives the values on a larger one. The list `routes` chooses between two backends that compute the same value. The list `answers` says what an expression means when an object of an offered category can be read in another category in two ways, as a ring is a monoid by its addition and by its multiplication, and lean-categories has not published the answer. There is no field for a version of a category: which objects a leaf serves is said by regions.

`cas-peer audit leaves.json` checks the manifest and prints for every published obligation what is covered, what is in progress and what is left. Its last line is the share of the interface that the leaf serves. [docs/claims.md](docs/claims.md) defines the format, with an example and the refusals E1 to E14. A manifest of the older format version 2 is still admitted. It makes no claims, so its audit shows no covered region.

## Version plan

The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) of cas-dsl orders the work of all repositories. The features of this repository take part in it as follows.

| Version | Feature directories in this repository | Milestones |
| --- | --- | --- |
| 1 | [002-core-functorial-transport](specs/002-core-functorial-transport/): the wire protocol `cas-computation/3`, the generated signatures of finite and pointed sets, sessions, the second engine | v1.1 to v1.3, v1.15 to v1.18 |
| 1 | [003-slice-ports](specs/003-slice-ports/): wire forms and scenarios for enumerated sets, products, modules with a basis | v1.6, v1.8, v1.14, v1.17 |
| 1 | [004-claims](specs/004-claims/): manifest format 3, the residual, the audit command, the exported obligations, regions and routes, the answers of a leaf for parallel routes | v1.11, v1.12 |
| 1 | [005-closing-category](specs/005-closing-category/): the export of sets with injective maps | v1.19 |
| 2 to 5 | one directory for each version, with generated tasks: the value forms, exports and scenarios of each category | v2.16 and later |

Feature [001-released-contract-v2](specs/001-released-contract-v2/) has the milestones v2.13 to v2.15 of version 2: the timing records, whose requirements are in [000-feedback-loop](specs/000-feedback-loop/), the services of the protocol that version 1 does not use, and the public documents. No mathematical task of version 1 depends on them.

## The interface

This repository owns the published, language-neutral computational interface
between the [cas-dsl Lean kernel](https://github.com/dzackgarza/cas-dsl) and
independent category implementations. The [constitution](.specify/memory/constitution.md)
states the common programme boundaries and this contract owner's local durable
rules. lean-categories owns all mathematics; cas-dsl owns generic selection,
checked execution and independent acceptance; this repository owns only the
typed invocation, data, failure and lifetime protocol. Its generated interfaces
are faithful projections of accepted formal declarations, and its concrete
protocol version and wire grammar belong to the active feature and approved plan,
not to the constitution.

A leaf covers regions of obligations. One backend program can serve several
categories. The contract does not define mathematics.

| Owner | Responsibility |
| --- | --- |
| lean-categories | Mathematical declarations and complete typed obligations |
| cas-dsl | One generic Lean kernel, exact selection, public session and independent acceptance |
| This repository | Manifest, invocation/data protocol, failures, lifetime, generated interfaces and typed bindings |
| lean-cas-dsl-leaves | Backend programs and the manifest of their claims |

The purpose of this interface is to make existing CAS implementations easy
to use together. This repository publishes the signature of each obligation and
provides reusable bindings that handle argument and result codecs, handles of
native values, dispatch and lifetime. A leaf author imports an existing engine,
connects its operations to the obligations and states the claims. Each engine is
used in its natural language; the typed public protocol is common to all.

The interface is established with the first finite sets in version 1, using actual
checked Lean runtime calls, and later categories use it unchanged. For Sage, reuse the existing
Python binding and the native set and cardinality calls. The binding
supplies protocol machinery; the leaf supplies the engine-specific wiring.

The [declared API](api/README.md) and [manifest reference](api/manifest.md)
document the published interfaces. Lean module roots are `CasContract.*`
(namespaces `CasCatalogue`). The existing Python reference binding is
`python/cas_port.py`; its existence does not prescribe a language for new
bindings or leaves.

Contract conformance checks complete invocation and result data, including
dependent fields and actual handles. It does not establish correctness of a
computed answer. The kernel interprets mathematics independently of engines.
A leaf author uses the accepted mathematical interface and released contract,
not kernel source or protected acceptance tests.

Use the compatible shared research toolchain. A release identifies its actual
locked dependencies and generated interfaces; a consumer pins the published
compatible revision. New categories use the same contract. Tests of the
real codecs and connections are contract evidence, not mathematical delivery.

## Development

`just test-file FILE` runs the tests of one Python file below `tests/`, and
`just test-file FILE CASE` only the test function `CASE` of it. The exit status is 0
when the tests pass, 1 when a test fails, 124 when the time limit of 60 seconds ends
the run, which is no result, and 2 when there is no check for the file.
