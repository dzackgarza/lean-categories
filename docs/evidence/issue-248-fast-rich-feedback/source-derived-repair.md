# One source-derived definition and proof repair (#248, feature 001 T091; now T345)

This is the narrowed continuation record requested by
[issue comment 7425517946](https://github.com/dzackgarza/lean-categories/issues/248#issuecomment-7425517946):
one genuine repair on current Lean source, performed through the loop already on `itree/248`, with
the dependent evidence. It is not a claim that #248 or feature 001 phase 51 is complete.

> Revision note. The Beam sequence below was recorded at `3122a91d`, where the changed file's
> blob was `a8dbbcf4…`; every "equals `HEAD:`" statement in this record is relative to that
> revision. The final Lean revision is `c9cf1384`, which drops the then-unused `Cardinal.mk_fin`
> argument from `denote_finite`; the committed blob at the recovery head is `423d9abb…`
> (`git rev-parse HEAD:LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`).

## Revision and environment

| item | value |
| --- | --- |
| starting/working revision | `3122a91d12093bed114faafe4be43811ac604118` (`itree/248`) |
| repair commit (earlier on this branch) | `6749710040a0650565e0bbda910835f8836e43a5` |
| toolchain | `leanprover/lean4:v4.37.0-rc1` |
| Mathlib | `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` |
| host | `runnervm5g69j`, 4 vCPU, 14.7 GB available at start, 74 GB disk free |
| cache state | shared `.git/lake-build-store` absent in this worktree at start; `.lake/packages/mathlib/.lake/build` 7.0 GB warm; a full `lake build` was run to make the whole workspace warm |
| owner | Beam CLI/server from the pinned toolchain (`lean-beam`), one machine-wide admission slot |

## The defect: a literal with its own cardinality source

The module `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` states its own
invariant in its header:

> `card : Core(Sets) ⥤ Disc(Card)` … is registered once, as the functor `fun.sets.cardinality` …
> Every other category reaches it through structural functors; nothing else declares a cardinality.

Before `67497100`, the declaration at lines 101–107 was

```lean
noncomputable def CardinalLiteral.denote : CardinalLiteral → cardinalsCategory.{0}
  | .finite n => ⟨n⟩
  | .aleph0 => ⟨Cardinal.aleph0⟩
```

so a finite literal carried its own cardinality value and never touched the registered functor
`setsCardinality`. The consumer in `FiniteSubsetLiterals.lean`,

```lean
theorem cardinality_literal (s : Finset X) :
    setsCardinality.obj (⟨extent X (literal X s)⟩ : Core (Type)) =
      CardinalLiteral.denote (.finite s.card)
```

was a real proof (`exact Cardinal.mk_coe_finset`) and its comparison was stated; what was duplicated
was the finite cardinal's *source*, not the proof. Correcting that source is a definition-ownership
repair under the repository's one-owner rule (M2/M8): after the edit the literal reaches the same
registered functor as every other category, and the two dependent proofs must be rewritten because
the definitional transparency they used is gone. The red diagnostics below are therefore caused by
the source correction itself, and repairing them is the proof-repair half; the change is not a
repair of a previously broken consumer and is not claimed to be one.

The repair also adds the usable interface lemma `CardinalLiteral.denote_finite`, which states the
functor's action on `Fin n` (`⟨n⟩`) and is used by both dependents. `denote_finite` proves the old
and new bodies agree extensionally, as a source correction should; nothing is weakened or
redefined.

### Source and reuse record (M8, M2, M11)

**M8, searches actually run at `3122a91d`:**

| query / surface | result | use |
| --- | --- | --- |
| Mathlib `.lake/packages/mathlib`, `rg 'mk_fin' Mathlib/SetTheory/Cardinal` | `Mathlib/SetTheory/Cardinal/Order.lean:601 theorem mk_fin (n : ℕ) : #(Fin n) = n` | the source warrant that `#(Fin n) = n`; the final `denote_finite` closes by `simp [CardinalLiteral.denote, setsCardinality]` (commit `c9cf1384`) |
| Mathlib, `rg 'mk_fintype'` | `Mathlib/SetTheory/Cardinal/Order.lean:208` | the general finite-cardinality statement behind `mk_fin` |
| Mathlib, `rg 'CardinalLiteral' Mathlib` | 0 hits | no existing literal denotation to import |
| Mathlib, `rg 'def .*cardinality.*Functor' Mathlib` | 0 hits | Mathlib has no `Sets → Card` cardinality functor; the local registration owns it |
| corpus API, `python3 scripts/formalization_corpus.py search 'CardinalLiteral'` | `files=0 matches=0` | no importable analogue |
| corpus API, `'cardinality functor'` | 178 files / 2475 matches; top hit `facebookresearch__atlas-lean MathlibExt/CategoryTheory/Subfunctor/Cardinality.lean` | subfunctor-cardinality, unrelated to a literal's denotation |
| corpus API, `'cardinal literal'` | 409 files / 4591 matches; top hit `mathlib4 Mathlib/SetTheory/Cardinal/ToNat.lean` | `Cardinal.toNat` extracts a numeral; it is not a language literal and does not relate `Fin n` to a registered functor |
| corpus API, `'cardinality of a finite set'` | 217 files / 472432 matches; 1 returned | no literal interface |

The reused declarations are `Cardinal.mk_fin` and `Cardinal.mk_fintype`; the owner of the route is
this repository's registered `LeanCategories.Foundation.cardinality`, re-exported as
`setsCardinality` in this module. Nothing new is ported or invented.

**M2, comparison with the source and Mathlib:** a finite literal `n` denotes the cardinality of an
`n`-element set; `#(Fin n) = n` by `Cardinal.mk_fin`; `ℵ₀` is `Cardinal.aleph0`, the first infinite
cardinal. The declaration's type and its values are unchanged (`n ↦ n`, `aleph0 ↦ ℵ₀`); only the
route changes, from a private value to the one registered functor applied to the standard set
`Fin n`. `Cardinal.natCast_lt_aleph0` supplies the strict inequality the injectivity proof uses.

**M11, placement:** the repair is the construction that owns cardinality, not a standalone theorem
task. `denote_finite` is the computation law that makes the definition usable; `denote_inj` and
`cardinality_literal` are the well-definedness/coherence proofs required by that construction.
No unrelated proof phase was opened.

## The repair

Commit `67497100` changes `CardinalLiteral.denote` to `setsCardinality.obj ⟨Fin n⟩` for finite
literals, adds `@[simp] theorem CardinalLiteral.denote_finite (n) : (finite n).denote = ⟨n⟩`,
and repairs the two proofs that relied on the old definition's transparency:

- `CardinalLiteral.denote_inj` must now normalise `(finite n).denote` before applying
  `Nat.cast_injective` / `Cardinal.natCast_lt_aleph0`;
- the consumer `FiniteSubsetLiterals.cardinality_literal` gains `rw [CardinalLiteral.denote_finite]`.

No statement is weakened: both theorem statements (the `↔` of `denote_inj`, the equation of
`cardinality_literal`) are byte-identical to `main`, one theorem is added, and no hypothesis is
removed or added. The exact diff is `git show 67497100`.

## Real Beam red → green at the published source, with source identity

The repair's own changed-version sequence is retained from the earlier session: versions 2–4 of
`LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` were not save-ready (3 → 1 → 1
real Lean errors) and version 5 was save-ready
(`docs/evidence/issue-248-fast-rich-feedback/runs/t091-sync-*.json`).

Re-verified at `3122a91d` on the same warm Beam session, same workspace root
(`/home/runner/work/lean-categories/lean-categories`), same path
(`LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`), same declaration:

| step | version | blocking errors | save-ready | file blob |
| --- | --- | --- | --- | --- |
| committed source, `check` | 2 | 0 | true | `a8dbbcf4…` (equals `HEAD:`) |
| protected negative: pre-repair proof restored at `denote_inj` | 3 | 3 | false | `1622f0b1…` |
| committed source restored, `check` | 4 | 0 | true | `a8dbbcf4…` (equals `HEAD:`) |
| `save` (checkpoint) | 4 | 0 | true | — |

The negative control is the actual pre-repair proof, not a synthetic error. Its three messages are
the real Lean errors (all three retained in
`runs/verify-3122-check-cardinality-red.json`):

```text
Application type mismatch: The argument h has type (finite n).denote.as = (finite m).denote.as
  but is expected to have type ↑n = ↑m in the application Nat.cast_injective h
Application type mismatch: The argument LT.lt.ne Cardinal.natCast_lt_aleph0 has type ↑n ≠ Cardinal.aleph0
  but is expected to have type ¬(finite n).denote.as = aleph0.denote.as …
Application type mismatch: The argument LT.lt.ne Cardinal.natCast_lt_aleph0 has type ↑m ≠ Cardinal.aleph0
  but is expected to have type ¬(finite m).denote.as = aleph0.denote.as …
```

After the restore, `git hash-object` of the file is `a8dbbcf493016db83eae6eaa796ab9b137e48488`,
exactly `git rev-parse HEAD:LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`;
`git status --porcelain LeanCategories` is empty. The source identity of the positive result is
therefore the published source itself, not a scratch copy.

The retained warning on the green versions is `linter.style.numericProjections`; save-ready is a
checkpoint, not an acceptance verdict.

## Dependent importer and the sync barrier

The real dependent is `LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean`
(theorem `cardinality_literal` uses `denote_finite`). A controlled edit of the dependency's doc
comment, delivered to the session with `update` and deliberately not checkpointed, makes the
dependent's `sync` return the genuine `syncBarrierIncomplete` error
(`runs/verify-3122-check-FiniteSubsetLiterals-barrier.json`, exit 1):

```text
syncBarrierIncomplete: Imports are out of date and should be rebuilt; use the "Restart File"
  command in your editor.
recovery_plan: lean-beam refresh "LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean"
```

The edit is reverted to `HEAD` (blob `a8dbbcf4…`), delivered again and checkpointed. Following the
recovery plan, `save` completed in 2 121.0 ms (`checkpoint_eligible`, version 3) and the importer
`refresh` completed in 2 800.3 ms with zero diagnostics and `save_ready: true`; the following
`check` reports version 1, path `…/FiniteSubsetLiterals.lean`, 0 errors, save-ready.


The consumer test module `LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean` was then
checked through Beam: version 1, 0 diagnostics, `save_ready: true`. It carries both the positive and
the separating cases for this declaration, inside one elaborated module:

- positive: `setsCardinality.obj (extent ℤ {1,2,3}) = CardinalLiteral.denote 3`, and the same for
  `{1,2,3} ∪ {3,4,5}` and `denote 5`, through `Functor.obj`, `Prefunctor.obj` and `Core Sets` spellings;
- separating: `≠ CardinalLiteral.denote 4` for `[1,2,2,3]` (a repeated element counts once),
  `≠ CardinalLiteral.denote .aleph0`, and `expectRefused` cases `= denote 4`, `= denote 2`, `= denote 6`.

Those are ordinary `decide`/`guard_msgs` results compiled by Lean, not Beam opinions.

## Owner settlement and ordinary admitted verification

The resident Beam owner was stopped (`{"changed":true,"state":"stopping"}`), its status then read
`absent`, and the shared admission lock was confirmed free
(`flock --nonblock /tmp/ai-review-ci-heavy-gate/slot-1.lock true`). The focused checks then ran as
ordinary admitted Lake producers, one at a time:

| command | exit | module elaboration | admitted wall (incl. lock wait) |
| --- | --- | --- | --- |
| `just test-file …/Foundation/FiniteSubsetLiterals.lean` (olean removed to force elaboration) | 0 | 1.2 s, `Built …FiniteSubsetLiterals` | 2 700 ms |
| `just test-file …/FiniteSubsetLiteralTests.lean` (olean removed to force elaboration) | 0 | 1.6 s, `Built …FiniteSubsetLiteralTests` | 3 120 ms |
| same two commands with the warm up-to-date tree | 0 | replayed | 1 520 ms / 1 560 ms |

Admission records name entry/acquisition/wait/completion for each run; the outputs are in
`logs/verify-3122-reelaborate-*.log` and `logs/verify-3122-test-file-*.log`, the timing records in
`build-timings/3122a91d1209-*.tsv|log|admission.log`. The consumer check also gives the ordinary
single-producer peak memory: `/usr/bin/time -v just test-file
…/FiniteSubsetLiteralTests.lean` after removing its olean built the module in 1.5 s, 3.12 s wall,
**maximum resident set size 1 937 904 KB (≈1.85 GiB)**, exit 0
(`logs/verify-3122-focused-rss.log`, `.time`).

The remaining recipes (now T344) were exercised on the repaired module, each through admission and with a
durable log:

| recipe | command | exit | wall | result |
| --- | --- | --- | --- | --- |
| `profile` | `just profile …/Cardinality.lean` | 0 | 1.8 s | per-declaration `import took 540ms` and cumulative profiler table (`logs/verify-3122-profile-Cardinality.log`) |
| `lint` | `just lint …/Cardinality.lean` | 0 | 31.6 s | two `unneeded import` warnings (`Registry.Semantic`, `Mathlib.Data.ZMod.Basic`); no errors (`logs/verify-3122-lint-Cardinality.log`) |
| `imports` | `just imports LeanCategories.Catalogue.Semantics.Foundation.Cardinality` | 1 | 12 s | `lake shake --explain` ran and returned suggestions (exit 1 = suggestions present, no `--fix`); durable report in `logs/verify-3122-imports-Cardinality.log` |
| `test-commit` | `just test-commit <the two changed files>` | 0 | 2.9 s | index scan + `Build completed successfully (6650 jobs)` (`logs/verify-3122-test-commit.log`) |
| `test-push` | `just test-push <the two changed files>` | 0 | 36.9 s | shared no-sorry check plus outgoing-ref compile (`logs/verify-3122-test-push.log`) |

Running `profile` exposed a real defect in the recipe itself: it passed `-Dpp.profiler=true`, which
this toolchain rejects (`unknown configuration option 'pp.profiler'`), so the recipe could never
report. The recipe now passes only the supported `-Dtrace.profiler=true -Dtrace.profiler.threshold=50
--profile`, and the run above is its first real output. That is a tooling repair, separate from the
mathematical repair.

The ordinary independent batch verification is a plain `lake build` of the default target
(`LeanCategories`) under the same admission owner, from the warm tree:


```text
lean-admission: finished_ms=386660 elapsed_ms=145360 status=0
Build completed successfully (8585 jobs).
✔ [7828/7956] Built LeanCategories.Catalogue.Semantics.Foundation.Cardinality (1.6s)
✔ [7969/8066] Built LeanCategories.Catalogue.Semantics.Foundation.FiniteSubsetLiterals (2.1s)
✔ [8003/8078] Built LeanCategories.Catalogue.Semantics.FiniteSubsetLiteralTests (2.8s)
```

That is a fresh elaboration of the changed declaration and both dependents at `3122a91d`, not a
replay. Full log: `logs/batch-3122a91d-lake-build.log`.

## Audits aimed at the publication conditions

- No `sorry`, no `admit`, no `native_decide` added: `git diff 439a47cc..HEAD -- LeanCategories`
  touches only the library sources `Cardinality.lean` and `FiniteSubsetLiterals.lean` (26
  insertions, 7 deletions) and contains none of those tokens; the shared `lean_sorry_scan.py`
  accepts both committed blobs (exit 0). The broader `*.lean` pathspec also lists the
  evidence-workspace consumer `docs/evidence/issue-248-fast-rich-feedback/consumer-workspace/Consumer.lean`
  (18 added lines), which is a separate-package probe, not library source.
- No project axiom added: the Lean diff adds no `axiom` declaration.
- Axiom audit: `just _lean-axiom-audit` ran to completion under the admission slot,
  `exit 0`, `Build completed successfully (19632 jobs)`,
  `lean-admission: finished_ms=1670290 elapsed_ms=1024880 status=0`. The tool collects axioms for
  every exported `LeanCategories`/`CasCatalogue` declaration and rejects anything outside
  `propext`, `Classical.choice`, `Quot.sound`; it printed no violation and the log has zero
  `sorryAx` occurrences. Full log: `logs/axiom-audit.log`.
- Statement preservation: the `denote_inj` and `cardinality_literal` statements are unchanged from
  `main`; only proof terms change and `denote_finite` is added.

## Negative-control limitation

`FiniteSubsetLiteralTests.lean:70-104` returns `none` for any exception in the registered evaluation
and treats `none` as "refused". The positive statements are kernel-checked and would catch a
globally broken evaluator, but a failure selective to the negative statements is indistinguishable
from a proper refusal. This is a pre-existing test helper, unchanged by the contribution; it is
recorded here rather than silently counted as a stronger negative guarantee than it is.

## What this does not claim

This is one source-derived definition/proof repair with its Beam and Lake evidence. It does not
close #248 or feature 001 phase 51 on its own. The consumer-workspace execution (T092), the
independent `lake check --from-export` replay, the caller-budget remedy and representative warm
samples are now recorded in
[`acceptance-22b20c24.md`](acceptance-22b20c24.md); native owner-sdd run `4db95419`, the independent
non-author M10 review and the remaining #248 controls stay open. Nothing here is mathematical
authority beyond the reviewed repair.
