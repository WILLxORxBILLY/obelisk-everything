# Full-history accounting: reconciliation report

As of 2026-11-07, fourth resumption (candidate fold, lead review, then `tasks/` partition reconciliation). **Coverage is complete through snapshot-002 (2026-11-07T07:47Z) and the 164 `tasks/*.json` records are now in the ledger. Reconciliation is not complete** (`status.json`: `complete: false`, `coverage_complete: true`). See "Still open". The previous version of this report is kept at `.arkenos/runs/20261106-full-session-accounting/resume-20261107b/ledger-backups/report.pre-20261107b.md`.

## Ledger state

`sessions.jsonl` has 536 rows:

| Partition | Rows | Status |
|---|---|---|
| human | 9 | read |
| early-work | 142 | read, 974/974 records; the 690 intermediates were read 2026-11-07 |
| later-work | 198 | read |
| audit-self | 6 | read, 19/19 records |
| excluded usage ledger | 1 | excluded |
| post-cutoff | 16 | new sources after the cutoff, read |
| unindexed-task-record | 2 | task-state records with no session carrier; both failed within about 30 ms with empty output |
| task-state-pointer | 162 | `tasks/*.json` records that duplicate a carrier already counted; pointer rows only, not counted twice (see "The `tasks/` partition") |

The 7 session tails that grew after the cutoff carry a `post_cutoff_tail` block. In total, 364 visible records past the cutoff were read.

`decisions.jsonl` has 137 rows:

| Partition | Rows |
|---|---|
| human | 33 |
| early-work | 44 |
| later-work | 42 |
| audit-self | 3 |
| post-snapshot (kind `post_snapshot_event`) | 15 |

- 0 rows remain `candidate`. All 81 were reconciled on 2026-11-07; see "Candidate reconciliation".
- All 185 quoted evidence items are machine-checked verbatim substrings of the snapshot record text. 27 quotes from the earlier merge (13 early-work, 14 later-work) matched only after whitespace normalization. They were corrected to exact slices, and each prior form is kept as `quote_prior_normalized`.

## Candidate reconciliation

All 81 candidate rows were classified on 2026-11-07 against the current authority surfaces (`AGENTS.md`, `research/system-spec.md`, `research/operating-state.json` and its generated `CURRENT.md`, `theory/current.md`). Dispositions use the ledger's existing vocabulary; the four classes wanted by the reconciliation brief map to `integrated`, `superseded`, `contested` (conflict) and `historical` (not integrated).

| Disposition | Rows | Meaning |
|---|---|---|
| `integrated` | 11 | The statement is carried by a named authority file, already or as of this pass. |
| `superseded` | 4 | Overtaken by a later row or by a later rule change. |
| `contested` | 5 | Contradicts current authority or another candidate. Both sides retained; nothing resolved. |
| `blocked` | 1 | Waiting on an owner decision. |
| `historical` | 60 | Session outcomes, issue verdicts and reported findings retained as ledger record only; not current authority. |

The brief's fourth class, **live but not yet integrated**, is empty: after reading every candidate against `CURRENT.md`, `research/system-spec.md` and `research/operating-state.json`, no current owner-level direction or operational fact was missing from authority. Nothing was added to authority to make the fold look productive.

A second pass re-read the full statements of the rows the first pass had dropped into `historical`. It changed three classifications: `dec-later-work-43172fc7-675c291e` → `superseded` (its proposed fix was taken, per `faa31596`); and the three `issue-84055142` join rows → `contested` (see Conflict 6). It also corrected two `supersedes` back-links.

Newly integrated (6), with the five most consequential first:

1. `dec-ew-source-trees-vanished-unattributed-c9aa50fc` and `dec-ew-experiment-relocation-content-not-move-b3804dee` — "Known limits on the retained record" in `research/system-spec.md`. Source trees moved with no attributable mover; a hash match shows content survived, not that the move was authorised.
2. `dec-ew-model-lean-proof-guide-mismatch-e6fb1c87` — the same section. `Model.lean` is not a predictive-state model, so no current text may cite it for predictive-state results until the proof guide is diffed against it.
3. `dec-ew-iss2-theory-audit-signoff-d1ab3239` — the "Mathematical objects" acceptance boundary. Rank comparisons fix the normalization in advance or report their rank-invariant range.
4. `dec-ew-optimus-concurrent-sessions-conflict-aa33450b` — `AGENTS.md`. A ruling from one session binds another only if it reaches it; concurrent same-agent sessions have issued conflicting directives with no control in place.
5. `dec-later-work-1db3f1cd-633027c1` — the same system-spec section. Source fidelity is not live-tree readiness.
6. `dec-ew-gate-green-does-not-read-records-41647848`, with `dec-ew-ob11-owed-records-missing-13f4399c` — already carried by the readiness preamble in `CURRENT.md` ("Structural checks do not validate decision meaning or certify readiness evidence") and by the authority table's "never a narrative status alone"; both rows now point at it.

Already carried, no edit needed (5): `dec-ew-ob7-proposal-not-migration-approval-f4f69a33`, `dec-ew-activation-prose-conflicts-w082-124cf607` (theory/current.md), `dec-later-work-926272db-c9347bf5` (the repository-integrity gate's "stock check and continuity regression tests pass").

**Open conflict, not resolved.** `dec-ew-iss5-architecture-closed-31634aee` and `dec-ew-architecture-review-accept-close-49548a10` both record agent verdicts that the 2026-11-05 architecture was accepted and closed, ISS-5 included a "co-primary ontology". `research/system-spec.md` and the document register in `research/operating-state.json` hold `research/architecture.md` to be a historical unadopted proposal. This is the same disagreement as Contradiction 1 and is left to the owner.

**Also left not integrated, deliberately.** The three `theory_finding` rows (`dec-ew-volume-bridge-euclidean-klein-6e5dc7f9`, `dec-ew-normalization-endpoint-bound-bc600406`, `dec-ew-agent-definition-edition-difference-9850fada`) and the two `historical_finding` rows stay `historical`: they are agent-reported results explicitly not adopted, and integrating them would adopt theory.

**Recorded as `historical`, but still live work.** These are not integrated because they are assignments or limits, not directions, but they must not be read as closed: `dec-ew-backup-scope-unresolved-leads-56e10c19` (oversight-mirror lead, hidden recovery root), `dec-ew-ob12-canceled-superseded-75b396e8` (later-authored records still do not disclose their authorship), `dec-ew-ob8-test-conflicts-output-restriction-a3446238` (the fixture-path/`.arkenos` test conflict is unfixed), `dec-ew-ob1-intake-revert-by-main-session-30eeee9f` (nine Markdown links depend on the existence-only rule), `dec-ew-iss1-graded-values-correction-3c59ae0e` (the audit was not re-inspected for the corrected sentence) and `dec-ew-iss1-test1-repair-gate-cc825c76` (ISS-1 is a scoped evidence ledger, not a programme evidence base).

## Contradictions

1. **Was the architecture approved?**
   - Will answered the four `architecture.md` §8 questions "1. A / 2. A / 3. Yes but see above / 4. A" (`chat_v4_1793869731111_131`, `0651c18b`, L441).
   - He then said "wait just put everything back to the way it was" (`cec0a1ad`).
   - Prowl's OB-52 tail reports that "the earlier migration/Git approval was later withdrawn" (`dec-ps-ob52-reported-reversals-85529895`).
   - Current authority marks `research/architecture.md` as a historical proposal, and OB-7's own verdict was "ready as a proposal, not cleared for migration".
   - The record does not say whether the revert withdrew only the folder move or the whole approval.
2. **Who owns `~/Developer/obelisk`?**
   - Will wanted this corral repo to live there (`0651c18b`, `363332c2`).
   - Since Nov 6 it holds the restored Obelisk git repo. Local main is `969b5d7`, and two branches were pushed to `WILLxORxBILLY/Obelisk_real`.
   - The corral itself is not a git repository (`dec-ps-corral-not-git-repo-725f754c`).
   - `direction-portable-workflow` says GitHub must not be load-bearing, so the push should be confirmed as backup only.
3. **The ISS-1 empirical audit contradicted itself, and was corrected during the same day.** It claimed "orders, not graded differences". Saved numeric scores and fitted magnitudes exist (`dec-ew-iss1-graded-values-correction-3c59ae0e`). Whether `.arkenos/research/empirical-audit.md` now carries the corrected sentence was not re-inspected.
4. **Model.lean versus the proof guide.** The 107-line file defines no predictive-state model, but the historical proof guide attributes richer state and trace results to it. This was still open at the end of the Nov 4 record (`dec-ew-model-lean-proof-guide-mismatch-e6fb1c87`).
5. **Methods 1–8 versus 1–10.** The human row `dec-supplied-methods-1-8-298c1a4f` understates its source: the same message supplies Methods 9 and 10 (`dec-ew-methods-9-10-same-message-298c1a4f`). The human row is left unedited.
6. **The founder-subset join has three incompatible splits.** Three `issue-84055142` rows describe the same matching exercise with different counts:
   - `ba393a50` (Onyx): 538 exact + 68 from other corpora, "nothing fuzzy";
   - `87bdaa2a` (Alpha Trion): 86 exact + 452 extras explained by one uniform 8-byte label = 538 label-stripped;
   - `cf32c4d2` (Ratchet): 764 objects = 55 exact + 24 prefix-strip + 685 unmatched, with a 685-row reading list.
   - The scopes may differ (606 read hashes versus a 764-object founder subset), but no row reconciles them, "538 exact" and "538 label-stripped" cannot both hold, and a 685-row reading list contradicts "a small bounded read of seven bodies". Left `contested`; the owner or an independent recomputation against one hash rule must settle it.
7. **Resolved since the last report:**
   - The OB-7 three-case versus twelve-case pilot mismatch was resolved in-record by the integration memo (`dec-ew-ob7-pilot-scope-resolved-29286006`). The earlier report was wrong to say it was never resolved.
   - The 39-versus-40 archive-ref discrepancy is explained: the 40th bundle head is `HEAD`.
   - The OB-55 symlink rejection is fixed and accepted.

## Missing current integration

- **Not yet carried into operating-state or CURRENT:**
  - the Nov 3 reset and the Nov 6 restoration (re-verified 2026-11-07, `dec-post-snapshot-repo-restoration-verified-20261107`);
  - Will's "cite by semantic label not a number" (`0651c18b`).
- **The Claude CLI provider** ("do it please", `afbac74b`) is still blocked, because there is no supported tier bridge.
- **The "Knowledge" layer definition** is waiting on Will (`3fffb5b5`).
- **Material that earlier reviews explicitly left unread or unresolved:**
  - 247 backup working-source candidates;
  - 30 Mini-Dump supplemental payloads;
  - 4 vault hashes;
  - 23 Git-only blobs;
  - the oversight-mirror lead and the hidden recovery root (`dec-ew-backup-scope-unresolved-leads-56e10c19`);
  - the Oct 29 original window;
  - the exact Claude workflow.
- **Source trees that vanished mid-audit on Nov 4 still have no attributed mover** (`dec-ew-source-trees-vanished-unattributed-c9aa50fc`). Content was later found relocated and hash-matched where checked. Critical gaps remain:
  - activation screenshot hash divergence;
  - 4 reproof images;
  - 1 HTML file;
  - 5 empty notes.
- **Gate semantics need stating where people rely on them.** A green `research.py check` means links resolve. It does not mean that records are sound or that a review happened (`dec-ew-gate-green-does-not-read-records-41647848`).
- **OB-12 was canceled as superseded.** Its later-authored backup-review records do not disclose their after-the-fact authorship. Optimus's proposed provenance paragraphs are not shown to have been added.
- **Same-agent concurrent sessions issued conflicting directives** on OB-12 (`dec-ew-optimus-concurrent-sessions-conflict-aa33450b`). No control for this is recorded.
- **Historical activation prose conflicts with W-082/W-083.**

## What the owner must decide

1. The standing of the 2026-11-05 architecture answers (`0651c18b`) after "put everything back" (`cec0a1ad`).
2. Which repo owns `~/Developer/obelisk`, and whether the Obelisk_real push is backup only.
3. Whether the pasted Gemini "research platforms / three-speed architecture" conversation in Prowl's OB-1 session (`dec-ew-gemini-paste-unverified-input-5f1c4988`) was theirs, and whether it carries any direction. Until then it is historical context only.
4. What the Knowledge layer becomes (`3fffb5b5`). This was already pending.

## Post-snapshot events

All rows are labelled `post_snapshot_event`.

- **2026-11-03 factory reset.** The working tree was lost, and git history survived as a bundle.
- **2026-11-06 restoration, verified read-only 2026-11-07:**
  - `55269c9` is an ancestor of `f01ad87`.
  - `refs/origin-archive` holds 39 refs, which is every named bundle head.
  - The bundle is 194,596,133 bytes.
  - `recovery/pre-reset-worktree-20261101` is at `0da17ea` and holds 36 files.
  - Local main is now `969b5d7`: 6 commits including two merges, and it folds `0da17ea` in.
  - Not re-verified: the GitHub push and the 210/1/31 test result.
- **2026-11-06 accounting activity after the cutoff:**
  - secret-scan renames;
  - the 21-run partition correction;
  - the ledger startup hook, which exists and whose test passes;
  - OB-51 schema v2;
  - the OB-53, OB-52 and OB-54 resume tasks failed;
  - the UTC−6 wake confusion.
- **Group completions:**
  - OB-54: 2026-11-06.
  - OB-52 and OB-53: 2026-11-07.
- **OB-55 symlink re-fix:** 2026-11-07.

## Still open

- **Reconciliation:** complete as classification; 0 rows left `candidate`. 81 folded: 11 `integrated`, 4 `superseded`, 5 `contested`, 1 `blocked`, 60 `historical`. The brief's "live, not yet integrated" class is empty. Three conflicts stay open (two architecture-standing, one founder-subset join); the owner decisions above are still pending.
- **OB-51:** the schema-v2 review returned **REJECT** (`inventory/blackout-review/review-schema-v2.md`). Delta semantics and `record_delta` are accepted — 8 appended-prefix-preserved, 16 new, 0 missing, consistent with both manifests; `check` is clean on snapshot-001 and snapshot-002 (372/372 `closed`; prefix audit against the live root: 0 errors, 0 drift); 19/19 unit tests. Blocking, both in `scan`: (a) an output path whose ancestor symlinks into the source root is accepted, so the snapshot is written inside the read-only root and then sits outside every denominator because `discover()` does not descend into it; (b) a non-string `session` record `id` raises `TypeError` at `session_history.py:345`→`:133`, leaving a partial output a retry cannot reuse. Low severity: `schema_version` is written but never validated, and a `--previous` manifest from a different source root is accepted silently. One coverage regression vs v1, no corpus impact: a plain-string `content` field is now excluded rather than emitted.
- **Next delta:** sessions after 2026-11-07T07:47Z need the next `scan --previous inventory/snapshot-002/manifest.json`. The 164 `tasks/*.json` task-state records are outside the tool's `discover()` scope. They are reconciled in the ledger (see "The `tasks/` partition"), but the scope gap itself remains open: `discover()` is unchanged, so a future scan will still not resurface them and any task record created after this pass needs the same manual read.

## The `tasks/` partition

The last uncovered hole in the accounting was the 164 files in `<source-root>/tasks/*.json`. They are now read and in the ledger.

**Where they live.** Not in this repository. All 164 are in the arkenOS session root for this workspace, `/Users/will/Library/Application Support/arkenOS/agent/sessions/Users-will-obelisk-meridian-corral/tasks/`, as 164 flat `*.json` files (1,253,826 bytes), each named by a 64-hex identifier that is **not** the sha256 of its own content — no `tasks/` filename matches its file's digest, so the name cannot be used as an integrity check. There is no `tasks/` directory anywhere under `/Users/will/obelisk-meridian-corral`.

**Why `discover()` misses them.** Two independent filters, either one of which is sufficient:

- The root loop only takes files (line 113): `if p.is_file() and not p.is_symlink() and p.suffix == '.jsonl':` — so a subdirectory at the root is never entered, and `.json` would fail the suffix test even if it were.
- The only recursive walker takes only JSONL (line 110): `if name.endswith('.jsonl') and not p.is_symlink():`. It is reached only under `specialists/<agent>/sessions` and `specialists/<agent>/_runs`.

The one place the tool accepts `.json` is `_runs` (line 124, gated at line 121 by `elif Path(base).name == '_runs':`): `if p.suffix == '.json' and not p.is_symlink():`. That branch is keyed on the directory being named `_runs`, which `tasks/` is not. The function's own docstring states the intended scope: "Only root JSONL and specialists' session trees / _runs JSON records." So this is a deliberate scope line, not an accident — but it is a line that leaves real records outside the denominator. **Finding, not fixed here:** `discover()` should be extended to reach `<root>/tasks/*.json` as a distinct mode. That is a change to `tools/session_history.py`, which this job was told not to make; a separate job owns the file's two known defects.

**What they are.** Each file is one arkenOS task-state record: a single JSON object, 22 keys, machine state about one dispatched worker task — not a conversation transcript. Keys: `taskId chatId parentTaskId depth agentId task context completion isolation origin{workspaceId,subjectKind,subjectId,messageId,threadId,label} sessionId projectId repoCwd workspaceId worktree branch startedAt endedAt status error output sessionsDir`. Two files lack `sessionsDir` (the two `isolation: worktree` records); all other 162 have all 22.

Population: 154 `succeeded`, 8 `failed`, 2 `stopped`; all `depth: 0`, all `parentTaskId: null`. Agents: optimus 82, ratchet 25, quintus-prime 19, alpha-trion 14, onyx-prime 9, prowl 7, blackout 3, megatron 2, amalgamous-prime 2, starscream 1. Span 2026-11-04T07:14:56Z to 2026-11-06T18:41:14Z; 1,253,826 bytes total, median 5,205 bytes per file, largest 49,191. 22 have an empty `context`. 7 have empty `output`.

**Samples read in full.** Three, plus every file that differed structurally (the two missing `sessionsDir`).

- First (`00241a6f…`, optimus, `task-e71b6846`): task "Read audit and crosswalk files", 20-second run, `output` is a 661-char summary of two audit files. This is (c) machine state wrapping a duplicate of conversation content: the same text is the assignment and the final assistant message in carrier `2026-11-04T23-26-49-118Z_task-c8b8cf2b-adb3-41c2-954c-9c64d88842e3.jsonl`.
- Middle (`76434f60…`, optimus, `task-fa6b311e`): a 2-minute OB-33 verification task whose `output` is an 8,689-char verdict with file:line citations. Again fully present in carrier `…_task-e9c9101d-….jsonl`.
- Last (`ffcd3bb3…`, optimus, `task-61b44151`): the Nov 4 "locate the missing Obelisk source trees" job; output names `/Volumes/Canonicle-Eval-Backup/obelisk-exp/…`, reports "Mover remains unidentified", and points at `.arkenos/runs/locate-obelisk-sources-20261104/findings.md`. Duplicated in carrier `…_task-453c10a8-….jsonl`.
- Structurally different (`195454d7…` and `cf2b7ac4…`): no `sessionsDir`, `isolation: worktree`, both `failed` in ~30 ms with `error` = "Tasks need a git repository at /Users/will/obelisk-meridian-corral: git rev-parse failed: fatal: not a git repository". These are the two already carried as `unindexed-task-record`.

**How they reconcile.** Two classes, decided by whether the content exists elsewhere:

- **162 pointers.** Each has a `sessionId` that resolves to a `.jsonl` carrier at the source root, and every non-empty `task`, `context`, `completion` and `output` value is a verbatim substring of that carrier's text — machine-checked on all 162 files, 0 exceptions, under two independent extractors (the tool's own `visible_fields()` and a plain content read). 155 carriers are in snapshot-001, 7 in snapshot-002 (post-cutoff); all 162 already had a `sessions.jsonl` row. Each gets a `task-state-pointer` row: same `session_id` as its carrier, `visible_records: 0`, `parsed_entries: 1`, and a `summary` naming the carrier it duplicates. The denominator is now complete and nothing is double-counted — the pointer rows add files covered, not conversation records.
- **2 with no other source.** The two worktree failures above already had `unindexed-task-record` rows from the post-cutoff pass. They keep them, unchanged.
- **0 unreadable.** All 164 parsed with `json.load`; none tripped the tool's credential regex.

**One thing no other source carries.** The `error` field is absent from the carrier file for three of the 2026-11-06 18:2x/18:4x failures (`task-ad79c5ea`, `task-a85d6b87`, `task-7be5dac2`): the 267-char string `429: {"message":"you (canonicleai) have reached your monthly usage limit…` exists only in the task-state record, because the carrier ends before the harness writes it. Those three pointer rows carry it in `unresolved`. It is machine state, not conversation content, so it gets no decision row.

**No new decision.** The `tasks/` partition contains no owner direction. Two records quote founder-attributed text — five `[Billy]` occurrences in `task-0cd1be09` and one in `task-0851aa5c` — but only as quoted source material inside a worker's `output`, drawn from the retained Oct/Sept corpora; neither quotes a direction about current work. Both tasks' underlying findings are already in the ledger: `dec-ew-l2-layer-designation-attribution-da46ca68` covers the `task-ba47b181` attribution check, and the label-prefix result from `task-0851aa5c` is carried as a reported finding, not an owner direction. Three decision rows already cite `tasks/` files directly as evidence (`dec-ps-reader-resume-tasks-failed-cfae9697` and the two group-completion rows). `decisions.jsonl` stays at 137; nothing was duplicated.

Audit trail: `branches/tasks-reconciliation/task-file-audit.json` (all 164, per-file sha256, every field check), `pointers.jsonl` (the 162 links), `sessions.jsonl` (the 162 rows), `report.md`.

**Still not covered.** Task records created after this pass. `discover()` is unchanged, so they will not appear in any scan and must be picked up by hand until the tool is fixed.
