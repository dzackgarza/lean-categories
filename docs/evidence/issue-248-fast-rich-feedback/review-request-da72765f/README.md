# Frozen approach-review request for native run `da72765f`

Byte-exact copy of the approach-review request that native run `da72765f` froze for issue
[#248](https://github.com/dzackgarza/lean-categories/issues/248). It is published here because the
review transport cannot otherwise reach it (see *Why this copy exists*), so that the independent
coordinator can reconstitute the request and produce the signed receipt that the run is blocked on.

Everything in this directory is a copy. The authoritative files are under
`.specify/workflows/runs/da72765f/`, which `.specify/.gitignore` excludes from the repository.

## Run identity

| item | value |
| --- | --- |
| run | `da72765f` |
| workflow | `research-infrastructure`, revision `0c5104e7b558d89eee7d00c15fddfb9760768998` |
| work unit | `lean-categories-248-domain-assessment-ea32dc76` |
| phase | `approach` |
| review directory (repository-relative) | `.specify/workflows/runs/da72765f/reviews/5518827b3141430b964f8e99059b83b9` |
| candidate head | `9174ecc1b9af67db3e499df4c435d582021ab43a` |
| candidate tree | `68c5e8105ce3221103fdf20c13607dcee420380d` |
| review record digest (`request_sha256`) | `201954eaf7cee924789283d0cea1f1251dad42dd8e146ff373a7322328500376` |
| original-request digest (`REVIEW_ORIGINAL_SHA`) | `8258a2e6799964810d9393a9e6eecccb1cbe1678e0f72aface8dc3b6e775fc45` |
| current step | `await-approach-review`, execution state `blocked_dependency` |

## Files and digests

All digests are SHA-256 of the exact bytes here, and they equal the digests recorded in
`request.json` and in the run state.

| file | digest |
| --- | --- |
| `request.md` | `8258a2e6799964810d9393a9e6eecccb1cbe1678e0f72aface8dc3b6e775fc45` |
| `original-request.md` | `8258a2e6799964810d9393a9e6eecccb1cbe1678e0f72aface8dc3b6e775fc45` |
| `request.json` | `201954eaf7cee924789283d0cea1f1251dad42dd8e146ff373a7322328500376` |
| `work.md` | `2cd470fb8ce48ff053e9b495f735de8f7db47403b2020a8ae7b2641c99fb5f50` |
| `workflow.yml` | `b17980e2bf4f8a01a9cf949c6cc45b827e18d0d9f015906245c35ee57eb2eb10` |
| `baseline.patch` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` (empty) |
| `candidate.patch` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` (empty) |
| `state.json` | `cf6a26181f4cf99d1dc433cf929494a048815bbf363b4024c35940b4a089e447` |

`request.md` and `original-request.md` are identical because the freeze captured the request in its
final form; the owner-addition rule (`request.md` must start with `original-request.md`) therefore
holds trivially. The two patches are empty because this findings-only run changed no product source
after its baseline: its candidate head and baseline head are the same commit.

`request.md` contains the baseline table, the issue body verbatim with all five requirement sections
and the acceptance criteria, the three governing owner corrections (`7441702550`, `7441894795`,
`7449470938`), and the retained scoped acceptances. `work.md` contains the findings: the actual
edit-to-result interaction, the supported mechanism (pinned native Beam CLI plus Lake plus the
existing public focused recipes, with the MCP server, a second toolchain and any bespoke scheduler
rejected by their sources), the host-wide admission witness, and the consume pre-flight.

## Why this copy exists

`research-review.py` reaches the worker only through
`openmath-status files get <project> <repo-relative path>` (line 293), reading the project store the
OpenMath orchestrator holds a checkout of (`openmath-orchestrator.yml:46`). The worker image does not
install `openmath-status` — `scripts/setup-openmath-os` syncs only `ai-review-ci`,
`automated-reviews`, `agent-memory`, `taste-skill` and `itree` — and this run executed on an
ephemeral GitHub-hosted runner whose `.specify/workflows/runs/` tree is excluded from the repository
by `.specify/.gitignore:15`. The frozen request was therefore unreachable by any coordinator, so no
receipt for `da72765f` could exist. Publishing the bytes removes that only blocker without changing
the review question or the candidate.

## Reconstituting the request on the coordinator host

Check out the candidate commit so `consume`'s tree check can pass:

```bash
git checkout 06e13d4b635303f3ed97a1323c1c8adc4dfb270b   # tree 68c5e8105ce3221103fdf20c13607dcee420380d
```

Copy the published files into their canonical locations and verify the digests:

```bash
run=.specify/workflows/runs/da72765f
rev=$run/reviews/5518827b3141430b964f8e99059b83b9
src=docs/evidence/issue-248-fast-rich-feedback/review-request-da72765f
mkdir -p "$rev"
cp "$src"/{request.md,original-request.md,work.md,workflow.yml,baseline.patch,candidate.patch} "$rev"/
cp "$src"/request.json "$rev"/request.json
cp "$src"/state.json "$run"/state.json
sha256sum "$rev"/request.json "$rev"/request.md "$rev"/work.md "$src"/../review-request-da72765f/state.json
```

Then have the fresh non-author reader decide, and issue the signed receipt through the authority key
(`~/.local/state/speckit-review/authority`, public signer `speckit-research-review`,
`SHA256:QSGJvlMyanpYw5D61DRhZsQW+dGwz9YaRU5bkpemho4`) with `research-review.py issue`, which uploads
`receipt.json` to the review directory through the provider interface.

Deliver it to the worker:

```bash
speckit-flow unblock da72765f substantive-loop/0/await-approach-review "<receipt evidence>"
speckit-flow advance da72765f substantive-loop/0/await-approach-review received
```

## Known shared-tool papercut

`research-review.py snapshot()` runs
`git add -A -- . ':(exclude,top).specify/workflows/runs/**'`. In this repository that magic pathspec
makes `git add` exit 1 because `.specify/workflows/runs/` is gitignored. Every native step here used
a `git` PATH shim rewriting that one pathspec to `':!**/.specify/workflows/runs/**'`, which exits 0.
The coordinator needs the same shim, or the script fixed to use that form, for `consume` to run at
all. Reproduced: plain `git add -A -- .` exits 0; the published form exits 1.
