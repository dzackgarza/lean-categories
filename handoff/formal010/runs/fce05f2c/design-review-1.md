# Product design review: lc-land, run fce05f2c

**Verdict: accepted.** There is no holding finding. There are four debt findings.

I read the sources and git objects and ran nothing in Lean or Lake. Whether the interface compiles at the present pin is therefore not something I checked.

## Independent baseline (written before I read product-design.md)

Sources: request.md, INTENT.md, AGENTS.md, spec.md, records/v1.3.md, and the cas-dsl owner requirements register (fresh clone).

- **User.** Primary: the author of the cas-dsl core, who may use only the published registry and not the source code. Secondary: a mathematician who does not read Lean and checks values (AGENTS.md, "Values for readers"; owner requirement R10).
- **Situation.** The core must execute functors built from public operations, on every object and map of the source, without knowing how an object was constructed. This is what comes next for the core (R3, R35, R77).
- **Expected action and result.**
  - Look up a construction by its language name and read its type and its executable body.
  - Apply it to any object or map, and find every primitive it needs in the registry.
  - Where two routes exist, find either a proved comparison or a proof that they differ (R36, R37).
  - Run one file and see small values.
- **Simplest conventional design.** Reuse the library's categories, chosen sum and product. Define free pointing as "add a one-element summand". Publish through the existing registry, with one listing command and one file of values.

**Analogues inspected**

| Source | What it shows |
| --- | --- |
| Mathlib at the pin b9095a9, `CategoryTheory/Category/Pointed.lean` | `Pointed`, `typeToPointed` (`Option`, `none`) and `typeToPointedForgetAdjunction` exist as the design cites them. |
| Mathlib at the pin, `Comma/Over/Pullback.lean` 286-296 (not cited by the author) | `Under.costar` sends `Y` to `X ⟶ X ⨿ Y` and is left adjoint to `Under.forget`. This is free pointing by a coproduct leg in the ordinary library. |
| CAP `CAP/gap/Derivations.gd` 31-34 | A derivation object "contains information about which operation the derived method implements, and which other operations it relies on". The author's quotation is exact. |

## Comparison with the candidate

The candidate meets the baseline and adds no mechanism of its own. It reuses the present category, functor, limit and body registries. The one extension is the object address in `ComputationRef`. At HEAD that type has operation, functor, method, construction and morphism, and no object kind, so the need is real.

The four departures:

1. **Sum with 1 instead of `Option`.** Justified. spec.md, "Free pointing", fixes this definition, and the comparison with `Option` is published. `Under.costar` shows that it is also conventional, so it is barely a departure.
2. **A point is a map `fin 1 ⟶ X`.** Justified by spec.md ("a set X and a point x: 1→X"). `pointEquiv` gives the element form.
3. **Object address.** Justified by research.md and the present code.
4. **`IsEmpty` instead of `Nonempty`.** A repository rule with no effect on the user.

The rejected alternatives are fairly described. `typeToPointed` alone has no registry body, and a transport table would duplicate the registry, which INTENT.md forbids.

## Walkthrough

- **Find.** `lake exe cas-catalogue-snapshot` lists each row's kind, identifier, name, declarations and types. `FreePointing` is found by name. The snapshot does not print bodies; the body comes from `checkedComputationDerivations`, which the design names under "Result the user gets".
- **Use.** `{0,1,2}` gives 4 elements and the empty set gives 1. A map `f` goes to `S(f,1)`. This is the expected result.
- **Forget.** The carrier is `S(X,1)`, not `X`. The design says so explicitly.
- **Product.** The carrier is the product and the point is the pair of points, as in ordinary mathematics.
- **Two selections on the coslice.** They agree after forgetting, with coherent cells, and are proved not isomorphic before it. A request that names neither is ambiguous. This matches R37 answers 1 and 3.
- **Repeat.** A pointed set made by another constructor goes through the same rows; T005 checks `(Fin 3, 1)`. No new step or setting is needed.
- **Values.** One command prints eight lines.
- **Cover test on those lines.** The reader decides whether the constructions give the values that mathematics gives. The `f` and `q` lines are the inputs and the other lines are the outputs that milestone v1.3a's Inspect line names, or the T025 isomorphism. I found no word to delete. The output has no title or status text.
- **Extra steps, waiting or decisions put on the user.** None found.

The branch `origin/handoff/formal010-v2` (b64aaa0b, marked "prepared, not landed by the workflow") implements this interface at the present pin and leaves the feature directory unchanged. That is consistent with the design's statement that no unit changes the interface. I read it only as evidence of feasibility and did not verify its proofs.

## Findings

| ID | Source (quoted sentence, rule ID or policy code) | Location | Finding | Outcome | Consequence | Class | Correction |
| --- | --- | --- | --- | --- | --- | --- | --- |
| D1 | Request: "The task texts are records/v1.3.md". T008 item 3 there: "The validator of this repository checks the use of slots; it does not perform this audit, and the text does not claim that it does." | product-design.md, Walkthrough, "Second use" | "An unregistered object in a body is refused with `unregistered computation object`" is too wide. That error arises only for an unregistered object address in a target or prerequisite slot. An unregistered constant applied as a head is not refused here; the cas-dsl consumer refuses it. | No: the task texts state the behaviour correctly, and the tasks are built from them. | No: same code and same probes. | debt | "An unregistered object address in a target or slot is refused with …; an unregistered head is refused by the consumer (cas-dsl T161, T163)." |
| D2 | Runbook "Product design", question 5: "distinguishing measurements from estimates" | product-design.md, first paragraph: "the plan's signatures were compiled against the pinned Mathlib" | The recorded compilation is commit 554f828f (2026-12-24 06:24 UTC), with Lean 4.37.0 and Mathlib d9b52be3. Commit 34d4f87f (09:55 UTC) moved the pin to 4.38.0-rc2 and b9095a9f, and interface.md changed again in f48bd7c3 and e124532c. I found no record of a compilation at the present pin. | No: each task compiles its own declarations at the present pin. | No | debt | Name the revision and toolchain of that compilation, or cite a run at the present pin. |
| D3 | Request: "statements are core-obligations.md" and "signatures, identifiers, names and bodies are interface.md" | core-obligations.md, T008 item 3, against records/v1.3.md, T008 item 2, and interface.md section 10 | The obligation asks for "two distinct positive publications" of cardinality, one by method address and one by functor address. The record publishes the first and only validates the second inside `withoutModifyingState`. Section 10 lists one cardinality body among its twelve. | No: the request assigns bodies to interface.md, and spec.md asks only for "an addressed positive and an unaddressed negative case". Both addresses are checked by the same validator. | No: the record and the body table give an implementer one reading. | debt | In core-obligations.md, say that the method-addressed body is published and the functor-addressed one is a validator probe. |
| D4 | Request: "The task texts are records/v1.3.md". T025 item 4 there: "It applies the published functions to elements of finite sets" | records/v1.3.md, T025, line `\|{0,1,2}\|  3`; product-design.md, "Result the user gets" | The published cardinality functor cannot be evaluated: interface.md says statements about cardinals "are not computable". The 3 must therefore come from Mathlib's `Fintype.card`, which is not a published function. | No: the cardinality that the milestone names is printed and correct. | No: the prepared branch already does this, with the comment "its cardinal is `3` by `mk_fin`". | debt | Say in the T025 text that this line prints `Fintype.card` and that its comment names `mk_fin`. |

**Disposition.** Accepted. D1 and D2 are one-line edits of product-design.md. D3 and D4 touch the feature's planning text. The request says "No rows are added to debt.md of feature 010 until dzackgarza/ai#209 is fixed", so record them in this run's directory until then.
