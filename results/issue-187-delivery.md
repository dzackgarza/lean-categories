# T030 delivery evidence — issue #187

## Published record and original acceptance

The independently reviewed search record is published as issue comment
[#issuecomment-7364481235](https://github.com/dzackgarza/lean-categories/issues/187#issuecomment-7364481235),
with API object
[`repos/dzackgarza/lean-categories/issues/comments/7364481235`](https://api.github.com/repos/dzackgarza/lean-categories/issues/comments/7364481235).
The comment was created by `dzackgarza` at `2026-12-03T01:33:44Z` and is returned by the connected
issue-comment read for #187. This satisfies the original T030 obligation that the search record be
in the owning issue; `specs/001-catalogue-inputs-for-the-cas/tasks.md` marks only T030 complete.

The local `gh` executable remains unauthenticated (`gh auth status` exits 1), so this document does
not claim a local `gh issue view 187 --comments` success. Publication and the authenticated-host
`gh api repos/dzackgarza/lean-categories/issues/comments/7364481235` evidence were supplied by the
owner. This session independently read the actual comment through the connected issue API and made
a direct read-only fetch of the public API object, retained as
`.tmp-t030-search/published-comment.json`.

## Comparison with the reviewed record

Reviewed source: `46175713d1beee695b99f4cf69f6f64ccf554663:results/issue-187-search.md`.

- Reviewed file: 24,732 bytes; SHA-256
  `da1f38a1557a0c794d09a6c3c2b46a965ba17f5a63fefd77023d752e557af49a`.
- API comment body: 24,731 bytes; SHA-256
  `5d2eaf25a1ab1027d5700516479510663ed0ea5ae31d6927630d460a5036e04c`.
- The API body is the exact 24,731-byte prefix of the reviewed file. Appending one LF byte to the
  API body produces the reviewed file exactly, including its SHA-256. The sole difference is the
  text file's terminal newline; no declaration, query, hit, source, link, or search content differs.

The earlier handoff's statement that the raw API body was byte-for-byte equal without accounting
for that terminal LF is therefore not repeated. The comparison here records the exact observed
normalization instead.

## Retained independent review evidence

- `results/issue-187-review-1.md`: initial independent audit, `tasks_appended`; identified the M8
  supplementary-query reproducibility defect and the missing issue publication.
- `results/issue-187-review-2.md`: re-review after exclusion of unlogged searches,
  `tasks_appended`; found the corrected local record aligned except for two minor presentation
  defects, with publication still missing.
- `results/issue-187-review-3.md`: final affected re-review at `46175713`, `tasks_appended` under
  full acceptance only because publication was missing. Both minor findings were verified resolved
  and the local record was explicitly aligned. The two remaining observations needed no correction.

The published comment now supplies the external item named by that third review. No declaration,
registry row, search record, or T031 content changed during delivery. The search record itself
remains byte-identical to the reviewed file at `46175713`.
