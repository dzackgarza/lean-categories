# Specification review 1, run fce05f2c (independent reviewer)

**Verdict: aligned.** There is no holding finding, and there are three debt findings. The specification is retained unchanged at 3ca972f8. No constitution, policy or `AGENTS.md` change is proposed, so nothing requires `aligned_replan`.

## Scope and limits

- **Read completely:** the request, `product-design.md`, `design-review-1.md`, `debt-notes.md`, and in feature 010 `spec.md`, `interface.md`, `core-obligations.md` and `records/v1.3.md`.
- **Read in part:** `research.md`, `plan.md`, `tasks.md`, `records/v1.17.md` (T009, T021), constitution 5.2.0, `AGENTS.md`, the registry sources, and the consumer's requirements and records in cas-dsl at fe357e0.
- **Not checked:** whether the interface compiles at the present pin. No Lean or Lake process was started, as instructed.
- **Feasibility evidence only:** `origin/handoff/formal010-v2` (b64aaa0b). I read its text and did not check its proofs.
- **Side effect:** I ran `git fetch -q origin` in `/home/claude/lc-land`. It moved remote-tracking refs only (`origin/main` is now c7b864b9). HEAD, index and working tree are unchanged. The commits between 3ca972f8 and c7b864b9 do not touch feature 010, `AGENTS.md`, `.specify` or `CONTRIBUTING.md`.

## Baseline from the request

- **Goal:** finish milestone v1.3a on `main`. This run binds T001–T008, T024 and T025, one commit per task, with the Inspect and Acceptance commands passing. T011 and T040 follow.
- **Users:** the author of the cas-dsl core, who reads rows and bodies from the registry, and a reader who runs the example file and compares its values with ordinary mathematics.
- **What the result must give:**
  - finite sets, their maps, sums, products and arrows;
  - pointed sets and the free pointing;
  - the forgetful functor, and the coslice under two points with its two selections;
  - cardinality on isomorphisms;
  - laws for all objects and maps, and a checked body for each derived operation.
- **Precondition in `spec.md`, "Status":** met. The newest review comment on issue #264 accepts e124532c. From there to 3ca972f8 only `debt.md` changed in the feature directory (three added lines).

## Walkthrough

- **Find.** The snapshot command prints each row's identifier, name, declarations and types. The specified names are the ones that the cas-dsl records use. By text search, no new name collides with a present row.
- **Build.** A pointed set is made from a set X and a map 1 → X. The free pointing of X is S(X,1) with the right injection as its point, and a map f goes to S(f,1). The empty set gives a pointed set with one element.
- **Forget.** The carrier of the free pointing is S(X,1), not X. The specification states this and proves the comparison with Mathlib's model as a natural isomorphism, not as an equality.
- **Product.** The carrier is the product and the point is the pair of points. Projections, pairing and uniqueness are stated for all pointed sets.
- **Two selections on the coslice.** They agree after forgetting. The explicit example proves that no natural isomorphism exists between them before forgetting. A request that names neither is ambiguous.
- **Cardinality.** It is a functor on isomorphisms only. The method row and the functor row share one declaration and stay two addresses.
- **Second producer.** A pointed set made without the free pointing goes through the same rows. No history of its construction is needed.
- **Read the values.** The eight lines of T025 are mathematically correct, and a reader can check them by hand.
- **Refusals.** The task texts cover the empty set, a map that does not preserve the point, wrong endpoints, an unregistered object, an omitted slot, a discarded slot, and a slot used only in a proof.

## Checks

- **Same result as requested.** I found no weaker or later result, unrelated prerequisite, or step put on the user. The finite cases are restrictions of general definitions.
- **Behaviour, not flags.** The check theorems have mathematical fields: equations, universal properties, and impossibility statements with explicit examples. The registry probes test acceptance and refusal of actual entries.
- **Object address.** `ComputationRef` at the starting revision has no object case, and the interface publishes object families as targets. The added case in T001 is therefore necessary.
- **Design decisions.** The specification has no material decision that the accepted design lacks. The design's four departures from the usual form are justified and were reviewed.
- **Governing rules.** Nothing in the candidate authorizes a deviation from them.

## Findings

| ID | Source (quoted sentence, rule ID or policy code) | Location | Finding | Outcome | Consequence | Class | Correction |
| --- | --- | --- | --- | --- | --- | --- | --- |
| S1 | `LeanCategories/Catalogue/Registry/computation-derivations.md`, "Plans are ordinary Lean functions": "occurrences only in types or proofs do not invent prerequisites." | `records/v1.3.md`, T001 item 3 | T001 removes `if ← isType expression then return false` from `computationUsesSlot`. A slot that occurs in a type argument of an application then counts as used, so the quoted sentence becomes too wide. T001 asks only that this document "lists the new kind". The prepared branch also leaves the sentence unchanged. | No. T001 and `interface.md` section 10 state the intended behaviour, which set-valued object families need. The code follows them. | Yes. The document tells its reader a different rule. | debt | T001 also changes the sentence to: "occurrences only in proofs or in the type of a bound variable do not count". The docstring of `computationUsesSlot` says the same. |
| S2 | Request: "signatures, identifiers, names and bodies are interface.md" | `interface.md` section 10, table, rows `derive.coslice_two.select_point_0` and `_1` | The printed body contains `sumInl (fin 1) (fin 1)`, so `obj.sets.fin` is a head. The two rows omit it. The row `derive.sets.free_pointing` lists it for the same use. | No. The body text is printed in full, and T011 checks slots, not heads. | No. The code and the tests are the same. | debt | Add `obj.sets.fin` to the Heads column of both rows. |
| S3 | `spec.md`, on admission of bodies: "A constructor or a field of a structure whose data are objects and maps of registered categories is no computational leaf" | `interface.md` section 10: "The bodies below use this for the structure `Functor` only" | `finiteCardinalityPlan` is `Constructors.coreMap FintypeCat.incl ⋙ card`. `coreMap` is the declaration of no row; it is only the action of the constructor row for `Core`. Unfolded, the body uses the constructors and fields of `Core`, `CoreHom` and `Iso`. The word "only" is therefore false. | No. The quoted rule permits these structures. The body, its slot and its proof are fixed, and no acceptance command of this run tests the sentence. | Yes. The sentence tells the author of the consumer which structures to expect. | debt | "The bodies below use this for `Functor` and, in the cardinality body, for `Core`, `CoreHom` and `Iso`." |

## Consequence of S3 in cas-dsl (outside this run)

This concerns the consumer's plan, so it is not scored above. I read these texts in `specs/001-categorical-research-language/records/v1.5.md` of cas-dsl at fe357e0:

- T161 item 5 requires that every published derivation is admitted. T161 item 3 refuses constructors and projections of structures until T509, which comes later.
- T509 item 5 answers `noImplementation` when a record is an argument of a request. After unfolding, the cardinality body passes a `Core` record to `meth.cardinality`.
- T509 says "No published definition uses a record at this revision." That is false once T008 is published.

As written, those tasks would not admit and execute the cardinality body. `spec.md` of feature 010 says "Every required finite witness body must pass it and execute; an unsupported witness is an open core failure", which assigns such a gap to the core. The correction belongs in T161 and T509 of cas-dsl before T161 starts. I inferred this from the texts; no program was run.

## Disposition

- S1 is closed by a short edit in the commit of T001. S2 and S3 are one-line edits of `interface.md`.
- Until they are made, they belong in `debt-notes.md` of this run. The request says "No rows are added to debt.md of feature 010 until dzackgarza/ai#209 is fixed."
- D3 and D4 of the design review stay open there and are not repeated here. D1 and D2 are already corrected in `product-design.md`.
- The debt findings in the accepted planning review on issue #264 keep their owner and are not repeated here.
- No debt finding starts another review.
