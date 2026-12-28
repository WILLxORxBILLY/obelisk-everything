# The live tracker against the repository (tracker #147)

Agent-written 2026-11-11 by the Claude Code session `e13cf057` (a worker session; no lead is named at present). Read from the live tracker (147 issues) and from git at `ada0dae`. A list of what disagrees; no issue other than this session's own (#144 to #147) was changed.

## Findings first

> **Corrected 2026-11-11 after the independent check (`review.md`, section D).** Finding 1 said issues #105 to #147 had no copy in git (it is #108 to #147: a second October export holds 107). Finding 4 did not say that this session's own three issues were set back to plain `open` only after the 19:16Z export. Finding 5 wrongly listed #48 among decisions with no plain question (it has one).

1. **The tracker's only complete copy was outside git.** The exports under `records/tracker/` stopped at 2026-10-29 (`export-20261029`, 104 issues; `export-20261029-merge4`, 107). Issues #108 to #147, the tracker's whole record from then to 2026-11-11, existed only in the artifact's database. **Fixed (records, bookkeeping):** the live tracker was exported to `records/tracker/export-20261111/issues/` (147 files, one per issue, each with its version). Comments were not exported: nine issues have a non-zero comment count, and those comments are still only in the artifact (this session's and the previous lead's transitions are in `note_*` fields on the issue, which are exported). The export was taken again at the end of this work, after the status and time corrections on #144 to #147.
2. **Three open issues are owned by "lead", and no session is lead.** #132 (bookkeeping fixes), #133 (research items), #143 (the side session's deliverables) name the sealed session `62d1a55c` or "lead". Nobody now owns them. The same gap sits under every "head merges on Will's word" line (#79, #88, #108): there is no head.
3. **#8 is answered and its closing condition is met, but it is still open.** Status: "answered (W-085 to W-087); closes with the merge of #117". #117 is `done` and `main` holds its work. Closing it is the lead's write.
4. **Five issues carry free-text statuses**, so a filter on `status: open` (the session-start read CLAUDE.md prescribes) misses them: #5 "waiting on Will", #8 (above), #79 "reviewed and rechecked, awaiting merge ...", #88 "done (code landed in the run folder; nothing in package/)", #108 "open (third review: pass with fixes; owner addressing)". This session's own #144 to #146 had the same fault; they were set back to plain `open`, with the detail moved into notes, after the first export of 19:16Z.
5. **Decisions wait on Will with no plain question on file in the issue**: #137, #138, #140, #141 (each body is a pointer to a must-do item) and #9 (its questions are coded; one of them, on whether activation is supplied or computed, is already answered by a ruling quoted in CLAUDE.md). #3, #4, #110 and #142 state what they wait on. #48 does hold a plain question ("seventeen old hypothesis entries ... do you want them kept as pointers ..., or marked retired?"). `ADOPTION-PATH.md` section 5 drafts them.
6. **Branches not on `main`.** Local: `eval/cone-dynamics` (`6266cdf`, the same commit as `neworigin/research/cone-3d-dynamics-20261109`) and `preserve/gitlab-scaffold` (`a4e0f13`); both under #142. Remote-only, under the `bundle-archive` and `recovery-record` remotes: six arkenOS branches (#108, #110), `claude/3d-explorer-33b46c` (#79), `task/issue-78b212ea-ratchet-1533f03e/...` (#3). Every one maps to an open issue. No branch is unfiled.
7. **This session's own work is uncommitted on `claude/session-e13cf057-20261111`** and maps to #144 to #147.

## Open issues, as read live

| # | Status as written | Owner | Waits on |
|---|---|---|---|
| 3 | open | will | his word on a held proposal (10-22) |
| 4 | open | will | his decision on cloud sessions |
| 5 | waiting on Will | quintus-prime | his decisions (compute, installs) |
| 8 | answered; closes with the merge of #117 | will | **nothing: should be closed** |
| 9 | open | will | his answers to questions left by an October change |
| 12 | open | will | whether the study is wanted |
| 48 | open | will | his answer on 17 hypothesis rows |
| 79 | reviewed and rechecked, awaiting merge | ratchet (worker) | a head, and his word |
| 88 | done (code landed in the run folder) | ratchet | **status string; done-when says merge** |
| 108 | open (third review: pass with fixes) | optimus (arkenOS) | owner, then his word |
| 110 | open | will | his word per branch |
| 132 | open | lead | **no lead**; claims-register item unfinished |
| 133 | open | lead | **no lead**; items carried into #144 to #146 in part |
| 137 | open | will | his answer |
| 138 | open | will | his answer |
| 140 | open | will | his answer |
| 141 | open | will | his answer |
| 142 | open | will | his word per branch |
| 143 | open | lead | **no lead** |
| 144 to 146 | open | session e13cf057 | reviewed, fixes applied; not committed |
| 147 | open | session e13cf057 | this work |

## What this session may fix alone, and did

- Exported the tracker into git's working tree (finding 1).
- Normalised its own issues' statuses.

## What needs a lead or Will

- Closing #8; re-owning #132, #133, #143; normalising #5, #79, #88, #108. These are tracker writes on issues this session does not own.
- Naming a lead, or saying that there is none and what a worker session may then do (see `ADOPTION-PATH.md`).

## Update, 2026-11-11 21:33Z (agent-written, session `e13cf057`, now lead for the bookkeeping fixes; tracker #148)

Will answered "Should this session act as lead for the bookkeeping fixes?" by the reply button "Yes, this one" (a click; ledger `dec-20261111-e13cf057-lead-for-bookkeeping-click`). What follows was done on that, and the sections above are left as first written.

- **Finding 3 was already overtaken when this update was written.** #8 was closed at 19:16Z by the sealed session `62d1a55c`, on Will's request to it to check around one last time (ledger `dec-20261111-check-before-retirement`). The first export here was taken just before that write. No further write to #8 was needed.
- **Finding 2:** #132 and #143 are now held by this session as lead for bookkeeping. #133 (research) is marked as owned by no session; this session's lead is for bookkeeping only.
- **Finding 4:** #5, #79 and #108 are plain `open`, and #88 is plain `done` (its work has been on `main` since 2026-10-28); the old status text is kept in a dated note on each.
- **Finding 5:** see `../20261111-bookkeeping-fixes/RESULTS.md` for the plain questions written into the decision issues and the new issues filed.
- **Finding 6:** each issue whose branch moved or is gone now says where it lives (#3, #5, #12, #79, #108, #110, #142). A second working copy now exists, `.claude/worktrees/seal-final`, on the sealed session's branch, with uncommitted after-seal notes.
- **New:** twelve issues carry an updated time that was typed by hand and runs ahead of the clock (#111, #112, #118, #122, #123, #131, #132, #135, #136, #139, #140, #143). Corrected on #132 and #143, which were being written anyway; the others are closed and were left alone.
- **New:** #150 files the 53 commits made on `main` between 2026-11-07 and 2026-11-10 with no issue; `records/tracker/COMMITS-WITHOUT-ISSUE.tsv` maps all 55 uncited commits since 2026-10-29.

