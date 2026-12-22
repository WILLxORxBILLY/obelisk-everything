# OB-36 inventory review

**Verdict: accept with named fixes.** Reviewed 5 November 2026 against the local records, not against live services. The local route census and its reading limits are defensible; live-access dispositions are stale. No changes were made to Ratchet's repository deliverables. Scope: read-only review plus this review and the Optimus live-access Markdown/JSON pair; no network or credential access.

## Required fixes (owner: inventory integrator)

1. **Refresh every live disposition without promoting API metadata into source coverage.** In `repositories/routes.json`, all six `repositories[].live.authentication` fields say **“unknown; no successful authenticated route established”**; every `repositories[].issues.live` says **“No new issue/comment request by me; no authenticated live issue coverage established in parent evidence.”** The first-person no-request clause can remain, but the parent-evidence clause is obsolete. In `repositories/report.md`, replace the stale access clauses in all six rows, notably **“Anonymous 404; current authenticated access and checkout binding are unestablished.”**, **“Anonymous 404; live branches/issues unestablished.”**, and **“Anonymous 404; no successful authenticated route established.”** Use the refreshed [access page](optimus-six-repo-live-access.md): authenticated metadata for six; authenticated branches/default trees and issue/comment pages for five; preview branches/tree/issues/comments are separately anonymous. Canonicle's recursive tree is truncated and its issue/comment pagination stopped. Git transport and complete history/content remain unproved. Do not replace these clauses with an unqualified all-six authenticated branch/tree claim.
2. **Correct the closing residual while preserving real unknowns.** `repositories/coverage-read-ledger.json`, `residuals[0]`, says **“Live authentication/current remote binding remains unknown; five anonymous 404 responses are not absence.”** Replace this with the recorded API access scope above, retaining uncertainty about local-store/current-remote lineage, complete branches/history/issues, source blobs and Git transport. Propagate the same correction wherever the readable ledger restates that residual. Historical anonymous 404 responses remain valid historical observations, not today's disposition.

All `repositories/` paths above are relative to `.arkenos/runs/20261105-original-source-audit/`. These are requested changes, not edits performed by this review.

## Required checks and evidence

### Six-repository matrix

`routes.json` contains explicit `local`, `history`, `live`, and `issues` objects for each exact supplied identity: `obelisk`, `canonicle`, `oblsk3d`, `obelisk-research-preview`, `Obelisk_real`, and `obelisk-public`. **No column is structurally missing.** All six live columns and all six issue-live clauses need the refresh above. The local-binding uncertainty for canonicle/preview is appropriately explicit, not missing coverage. Issue absence is bounded to the exact historical catalog, not asserted globally.

I traced these dispositions through `sources.json` (primary excerpts/hashes, catalog locators and bounded read descriptions), `git-dispositions.json`, `final-ref-inventory.json`, `github-issue-catalog-routes.json`, the coverage/read ledger, and the linked `unrepresented-routes.md`, `tar-object-route.md`, `exported-trees-route.md`, `lazy-fetch-boundary/handoff.md`, and `git-leads/report.md`. Earlier supplements retain their dated scope; their 109 candidates / 20 stores / 590 refs must not substitute for the closing census.

### Headline reconciliation

| Claim | Underlying check | Verdict |
| --- | --- | --- |
| 117 Git candidates | `len(git-dispositions.json)` = 117; 25 structural exits zero, 17 HEAD-tree exits zero | Reconciles |
| 597 named refs | 25 records in `final-ref-inventory.json`; sum of actual `refs` array lengths = 597 | Reconciles |
| 258 archive routes | `archive-route-ledger.json.routes` has 258 entries, agreeing with its `count` | Reconciles |
| 111,509 catalog payload paths held | `raw-payload-coverage.json`: 176,178 catalog rows, 111,509 distinct expected paths, 111,509 present, zero missing | Reconciles as member-name availability, not all-body verification |
| 11,501 uncatalogued paths | Actual extra-path array length = 11,501; 123,010 conventional members minus 111,509 catalog paths = 11,501 | Reconciles |

No numerical report/JSON mismatch was found for these five headlines. This review checked the recorded join and its explicit extra-path list; it did not rescan the 10 GB TAR or independently verify every compressed body.

### Residuals remain unresolved

`lazy-fetch-boundary/stores.json` sums to **185 missing ref targets** and **11,207 explicit missing store-local OIDs**; cross-store deduplication is a different unit (11,054 in the handoff). These are unresolved/lower bounds, not recovered objects. The three named promisor stores have no local blobs: boyd-corpus (29 commits / 269 trees; 2,982 missing OIDs), canonicle-build (1,265 / 4,905; 7,701 missing), canonicle-links-research (3 / 26; 210 missing). Other zero-blob fixture/broken stores also exist; “three” denotes these three remote-history stores, not a global count of every zero-blob candidate.

The 11,501 extra TAR paths are explicitly available-but-unrepresented, not absorbed into catalog coverage. Encrypted history remains opaque; 39 refs / 713 commits are attributed historical receipt claims. Decoder-limited Zstandard material remains unread; adjacent frozen metadata is not a decoded substitute. `exported-trees-route.md` is explicitly an earlier metadata-only census, not a successful header/body inspection. Missing trees/commits can hide further descendants. No global-originals-absent inference is warranted.

### 42/42 test claim

Both required runs exist with full receipts under `repositories/repository-check-runs/`:

- `research-20261105T073024132568Z-bc914277/tests.log`: ran 42, **failed one**; traceback shows the canonical fixture's README beneath assignment `.arkenos/.../tmp`, rejected by the test's `.arkenos` ancestor assertion. The failure is retained, not reclassified as a pass.
- `research-20261105T074234063460Z-5892d515/tests.log`: ran 42, **OK**; clean-TMPDIR receipt has `tests_returncode: 0`. The later `research-20261105T075800825018Z-10251cd0` also records 42/42.

Every run's `config.json.source_sha256["tests/test_research.py"]` equals the current file's SHA-256, `88f2703109cabf4c8c863a65e59625ca9e47ffe58521a9667c0abd3ca8336a95`. Thus the recorded test file was unchanged across these runs and at this review. The runner wrapper redirects receipts, not verifier/test logic. This is software integrity evidence, not source coverage.

### Prose overclaim hunt

**No three qualifying content/history overclaims were found.** I do not manufacture quotations to fill that quota. The strongest potentially misleading sentences are bounded in their immediate context:

- `report.md`: **“All locally present commit and tree objects—not merely ref-reachable history—were indexed in all-history-paths.json.”** This is metadata, immediately followed by “This does not mean all blobs were read.” Missing descendants remain explicit.
- `report.md`: **“All 11 catalog JSONL files were parsed: 176,178 rows, 111,509 distinct object paths, all present in the TAR.”** This is a catalog/member join, not payload-hash or semantic coverage; only two selected expanded objects were hash/size checked. The 11,501 extras remain separate.
- `git-leads/report.md`: **“All four identifiers occur in preserved Git source records.”** The next sentence explicitly limits this to Git/object/record leads, not original platform transcripts. Its use of `a4e0f…` supplies curated source attribution, not GitHub history; the main inventory explicitly identifies the GitLab bootstrap and excludes its GitHub binding.

The real defect is stale access evidence, not blob-level or GitLab-to-GitHub coverage inflation.

## What the inventory legitimately establishes

- A recorded-scope census of held repository, archive, catalog, issue-locator and history routes, with explicit identity/binding limits and failures.
- 597 named refs across 25 recognized stores, plus locally retained commit/tree metadata and unresolved object boundaries—not complete remote history.
- Catalog-member availability and a complete-container checksum, with **two** selected expanded payload hash/size verifications—not all payload integrity or reading.
- Specific downstream record/session leads and bounded issue-mirror searches—not authenticated original conversations or lifetime issue coverage.
- Retained failing and passing software-check receipts; these do not establish authorship, theory, measurement validity or empirical support.

## Access refresh caveat and handoff

The assignment requested “authenticated metadata/branch/tree access established for all six.” On-disk evidence supports **authenticated metadata for all six but authenticated branches/trees for five**. `authenticated-route-capture/result.json` contains 41 successful HTTP response captures but `passed: false`, due to four pagination guard errors. It has only a metadata request for `obelisk-research-preview`; that repository's branch/tree and issue/comment pages are in the explicitly anonymous `public-preview-capture/`. The refreshed pair preserves this distinction. Source blobs were not retrieved; the receipt says no credential retained. No network retry was authorized or performed.

`python3 tools/research.py check` exited **0**, with `status: passed`, `tests_returncode: 0` and no repository errors. [Recorded run](../runs/research-20261105T082545929821Z-1f9f0c49/) retains configuration, tests and results. Three warnings remain for optional external source roots not inspected. Response-file SHA-256 checks and all six response counts also matched the refreshed JSON. Confidence is high in the record-level reconciliation and stale-field findings; physical payload completeness and unrecorded remote state were not independently tested.
