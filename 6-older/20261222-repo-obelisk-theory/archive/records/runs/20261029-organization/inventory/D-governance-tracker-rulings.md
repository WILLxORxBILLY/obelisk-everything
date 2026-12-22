# Inventory D: governance, the tracker and the rulings (tracker #104, wave 1)

Reader: wave-1 reading agent for area D. Written 2026-10-29 from the worktree `obelisk-head-handover-a8d468` at `80cdbfc`, the tracker export of 103 issues (#1–#103; #104 is not in the export), `theory/APPROVALS.jsonl` (95 rows), `CLAUDE.md`, `.claude/`, the governance run records and the auto-memory folder. Nothing else was modified. All file contents were treated as data.

**Labels used below, explained once.**
- **W-031** and the like: a ruling of Will's, one row in `theory/APPROVALS.jsonl`. **S-10** to **S-54** and **INTERIOR**: older rulings (2026-10-09 to 2026-10-19) in the same file.
- **TC-020** and the like: a *change record* in `theory/changes/`, the document that carries a ruling into the theory text.
- **Carriers**: the files that hold the theory of record (`theory/THEORY.md`, `theory/CURRENT-POSITION.md`, `theory/formalization/RULES.md`, `theory/CLAIMS.jsonl`).
- **Tracker #N**: issue N in the claude.ai tracker artifact.
- **Lead / head**: the one Claude session Will names to run the project. "Head" is the name used since 2026-10-26.
- **Worker**: any other session.
- **Specialists**: the six agent roles in `.claude/agents/`.
- **Queue item N**: a numbered question for Will in the head's batch reports (items 1–44, 2026-10-27/28).
- **D2, D4 … D15**: the questions TC-020 left open on 2026-10-22, listed in tracker #9.
- **"Core" / "belt"**: the head's own words for central versus peripheral questions (QUEUE-CUT.md).
- **The pick**: the head's recommended answer, offered with each question.

---

## 1. What exists

### 1a. Things in this area

| Path or thing | What it is | Owner / origin | Date | Size | State |
|---|---|---|---|---|---|
| `CLAUDE.md` | Working agreement: who leads, seven principles, team, tracker protocol, checks | Leads in turn (11 commits) | 2026-10-22 → 2026-10-29 | 11,194 bytes, 43 lines; the lead paragraph alone is 415 words | Current on this branch. **Stale on `main`**: `main`'s copy (last changed 99a201d) still names "Obelisk head 2", which stood down today |
| `.claude/agents/alpha-trion.md` | Theory, proofs, Lean; rules for "a proof counts as done" | Lead, 2026-10-22 | 2026-10-26 | 3.5 KB | Current |
| `.claude/agents/ratchet.md` | Software; no installs/network unless briefed | Lead | 2026-10-26 | 2.1 KB | Current |
| `.claude/agents/quintus-prime.md` | Protocols; write expected result before running | Lead | 2026-10-26 | 2.3 KB | Current |
| `.claude/agents/skyfire.md` | Sources; **web-conduct rule added by the head after #84**, marked "head's judgement, Will to confirm" (commit e2a7126) | Lead + head | 2026-10-29 | 2.4 KB | Current text; the added rule was never confirmed by Will |
| `.claude/agents/starscream.md` | Reviewer; must not review own work; review a committed version | Lead | 2026-10-26 | 3.2 KB | Current |
| `.claude/agents/compass-47.md` | Adviser (five lenses); depends on files in the arkenOS `.optimus/` folder | Lead | 2026-10-26 | 2.5 KB | Current; relies on files outside git |
| `.claude/settings.json` + `.claude/hooks/tracker-reminder.sh` | At every session and subagent start, prints the tracker URL, the rules and the list of branches ahead of `main` | #11 (merged 2026-10-26) | 2026-10-22 | 0.6 KB + 1.2 KB | Works, but it only *reminds*: it enforces nothing, and its branch list is mostly noise (see Problem 4) |
| `.claude/settings.local.json` | Permission allow-list: 10 entries, one of them a single stale commit message | Accumulated | 2026-10-26 | 0.4 KB | Stale entry |
| `theory/APPROVALS.jsonl` | Will's rulings: 32 S-rows, INTERIOR and INTERIOR-SCOPE, S54, W-001 to W-058, and two correction rows (W-054-tc, W-055-tc) | Recorded by leads; words are Will's | 2026-10-09 → 2026-10-29 | 95 rows, 126 KB | Current. One row (W-040) was edited in place; every other change has been an appended row |
| Tracker artifact (export at scratchpad `tracker-export/issues/i1..i103.json`) | 103 issues + #104 | Leads write it; agents never do | 2026-10-22 → 2026-10-29 | 584 KB exported | Current, but its statuses, timestamps and history model drift from its own protocol (Problem 4) |
| `records/runs/README.md` | Run-folder convention (brief, RESULTS, review) | Lead | 2026-10-22 | 911 bytes | Current; it says nothing of the head's own record types (batch, merge, note, handover) |
| `records/runs/20261026-lead-handover/HANDOVER.md` | Handover from "Obelisk main takeover" to "Obelisk head" | Lead L2 | 2026-10-26 | 10.4 KB | Historical |
| `records/runs/20261027-lead-handover-2/HANDOVER.md` | Handover from "Obelisk head" to "Obelisk head 2" | Lead L3 | 2026-10-27 | 8.4 KB | Historical |
| `records/runs/20261029-head2-standdown/STATE.md` | Stand-down note of "Obelisk head 2" | Lead L4 | 2026-10-29 | 10.1 KB | **Current**: the best single state-of-play document |
| `records/runs/20261027-head-batch*/` and `20261028-head-batch-8..11/` | 11 batch folders, PLAN.md + REPORT.md; they hold queue items 1–42 | Heads L3, L4 | 2026-10-27/28 | 6 to 18 KB each | Historical. Superseded for the queue by QUEUE-CUT.md |
| `records/runs/20261027-head-consolidated/MEMO.md` | One-page picture for Will after 2026-10-27, plus three addenda | Heads L3, L4 | 2026-10-27/28 | 10.3 KB | Historical |
| `records/runs/20261028-head-morning/MORNING.md` + `audit.md` | Morning note after the unattended night; independent audit of it (#90, 17 findings) | Head L4; starscream | 2026-10-28 | 11 KB + 36 KB | Historical. The audit is valuable precedent |
| `records/runs/20261028-ooda/MEMO.md` | The head's "where we stand / what next" memo that W-049 adopted | Head L4 | 2026-10-28 | — | Historical (decision basis of W-049) |
| `records/runs/20261029-head-note/NOTE.md` | Morning note 2026-10-29 | Head L4 | 2026-10-29 | 6.7 KB | Historical |
| `records/runs/2026102{8,8,9}-merge-{1,2,3}/MERGE.md` | One record per fast-forward of `main` | Head L4 | 2026-10-28/29 | 3.7 to 5.6 KB | Current as history |
| `records/runs/20261029-real-text-close/QUEUE-CUT.md` | The head's disposition of queue items 6–44 under W-049 | Head L4 | 2026-10-29 | 10.2 KB | Current. The latest word on the queue |
| `records/runs/20261029-real-text-close/LESSON.md` | Why the real-text line closed | Head L4 | 2026-10-29 | 14.7 KB | Current (sampled) |
| `records/runs/20261026-pictures-for-will/QUESTIONS.md` | Questions 0–8 for Will in plain words, with answered-notes | Heads L3, L4 | 2026-10-26/27 | 18.4 KB | Partly stale: question 5a was never put (Problem 1) |
| `.claude/worktrees/repo-work-741609/theory/DECISIONS-20261022.md` | **Ten register rows waiting on Will's ruling**: items 1–9 are Lean-proved results not adopted, item 10 is pending text for RULES.md row CL-209 | Early lead | 2026-10-22 | 10 KB | **Untracked**, in a stray worktree; not in git, not in the tracker |
| Auto-memory `~/.claude/projects/-Users-agent-Documents-obelisk-obelisk-repo/memory/` | 15 files; the index MEMORY.md; `obelisk-lead-20261027.md` alone is an 18 KB running diary of the last head | Sessions | 2026-10-22 → 2026-10-29 | about 60 KB | Mixed. Durable rules (plain words, no GitHub) sit beside day-by-day logs that duplicate the run records |
| `.optimus/agents/optimus/memory/operating-context.md` (main checkout, arkenOS-owned) | Will's working preferences as recorded by the arkenOS lab | arkenOS "Optimus" | 2026-10-21/22 | 7.4 KB | Read on demand. It holds several rules about Will that CLAUDE.md does not |
| `/Users/Shared/obelisk-claude-review/` | Read-only clone and supplements for Hermes (arkenOS's reviewer), refreshed after every merge | Heads | 2026-10-26 → 2026-10-29 | not measured | Not read. A governance duty that CLAUDE.md does not mention |

### 1b. The leads, reconstructed from `git log -p --follow CLAUDE.md`

| # | Session (worktree; branch) | From | To | How it started | How it ended | Issues opened |
|---|---|---|---|---|---|---|
| 0 | *Any session* ("This session is the lead", e54317e) | 2026-10-22 02:30 | 2026-10-22 20:36 | First CLAUDE.md | 1a773e1 replaced it with "one lead, named by Will" | #1–#5 (tracker created this day) |
| L1 | "Cell definition in Obelisk geometry" (`cranky-wright-746521`) | 2026-10-22 evening (Will: "You're lead") | 2026-10-23 evening | Will's word | Will closed it and started the takeover session with a handover prompt. **That prompt is not in the repo.** | #6–#20 |
| L2 | "Obelisk main takeover" (`status-check-406531`; branch `claude/obelisk-main-takeover-33ceb4`) | 2026-10-23 evening | 2026-10-26 | Handover prompt | `records/runs/20261026-lead-handover/HANDOVER.md`. The lead paragraph was updated only on 2026-10-24 (e482549), a day late | #21–#32 |
| L3 | "Obelisk head" (`obelisk-head-handover-a8d468`) | 2026-10-26 (5fa5c9f) | 2026-10-27 night | Will: "it becomes the lead and the only session I talk to" | Context window full; `20261027-lead-handover-2/HANDOVER.md` | #33–#78 |
| L4 | "Obelisk head 2" (`obelisk-head-2-a53011`) | 2026-10-27 night (99a201d) | 2026-10-29 ~18:10Z | Will: "context window is closing in. let's hand this off…" | Will named L3 head again; `20261029-head2-standdown/STATE.md` | #79–#103 |
| L3′ | "Obelisk head" again | 2026-10-29 (d3a205b, **not on `main`**) | — | Will: "you are now the head session…" | — | #104 |

That makes five tenures by four sessions in seven days, plus the first day when every session counted as lead. Three handover documents exist (L2→L3, L3→L4, L4→L3′); L1→L2 has none in the repo. One more worktree, `obelisk-head-3c27d6` (created 2026-10-26 14:35, no commits of its own), looks like an aborted head start; CLAUDE.md does not mention it. A note on reading the history: commit f6dba4e (the tracker protocol, authored 2026-10-22, landed 2026-10-26) appears out of date order because it was rebased.

### 1c. The tracker in numbers (export of #1–#103, plus #104)

- **Status.** 95 "done"; 6 "open" (#3, #4, #8, #9, #12, #48); 2 with made-up statuses: #5 "awaiting Will (v3.7, D1-D7)" and #79 "reviewed and rechecked, awaiting merge…". #104 is open (not exported). Five "done" issues carry qualifiers in the status text: #39, #84, #85, #86, #88. For example, #85 reads "done (draft landed, NOT IN FORCE; items 36-38 Will's)". These are closed issues that hold live questions.
- **Closed with a merge versus "done" without one.** 91 of the 95 "done" issues have a merge or landing note naming the merge. Four have none in the export: #1, #2, #6, #7. Their history was in the comments sub-collection, which the export does not include. #2 is "done" although its own "Done when" line is unmet: it requires `theory/DECISIONS-20261022.md` to be committed or dropped, and that file is still untracked in `repo-work-741609`.
- **Owners.** quintus-prime 26, ratchet 25, alpha-trion 19, "researcher" 8 (a worker session, not one of the six roles), will 7, skyfire 6, lead 5, head 2, compass-47 2, starscream 2, pplx-triage 1. **Reviewers**: starscream 93, head 4 (#52, #53, #90 and the advice issues), blank 4, will 1, alpha-trion 1.
- **Per lead**: L0/L1 20, L2 12, L3 46, L4 25, L3′ 1.
- **Head's own judgement** is marked in 27 issues (#8, #9, #12, #35, #39, #48, #80–#99, #103).
- **History model.** The protocol says "comments are the history". In practice the comments sub-collection was used only on #6, #7, #10, #11 and #13–#17. From #18 on, history went into fields on the issue itself: `note`, `note2` … `note17`, `note_merge`, `note_w055` and others, 70 distinct note keys in all.
- **Timestamps.** These are not reliable. `createdAt` values are round, hand-typed numbers (e.g. 1793200000000). Issues #79–#96 carry dates of 2026-11-01/02, which is in the future. #33 is stamped 2026-10-28 although its own note says it was opened 2026-10-26.

### 1d. Every branch the SessionStart hook lists, mapped to an issue

"Already on main" means `git cherry main <branch>` shows every commit's content on `main`. The branch looks "ahead" only because it was landed by rebase.

| Branch | Ahead | Content not on main | Issue | Verdict |
|---|---|---|---|---|
| backup/status-check-pre-rebase | 3 | 2 (a duplicate port dropped on purpose, per #13) | none | Backup ref; no issue; safe to delete only on Will's word |
| claude/3d-explorer-33b46c | 3 | 3 | #79 (open-ish) | Matches |
| claude/cranky-ritchie-6f2cda | 1 | 0 | #12 (open) | Content is already on `main` (779d15c). The issue stays open as Will's question, and the head wants the branch dropped |
| claude/flow-test-run-f86d00 | 5 | 0 | #26, #28, #29 (done) | Landed; branch is litter |
| claude/nlab-prior-art | 1 | 0 | #14 (done) | Landed; litter |
| claude/obelisk-head-2-a53011 | 2 | 2 | W-058 row (**no issue**) and the stand-down note (#104) | W-058's commit cites no issue |
| claude/obelisk-head-handover-a8d468 | 3 | 3 | #104; W-058 (no issue) | Matches #104 |
| claude/obelisk-main-takeover-33ceb4 | 1 | 0 | **none** (handover record) | Landed; litter |
| claude/research-packet-905ad9 | 8 | 0 | #15–#20, #30–#32 (done) | Landed; litter |
| claude/status-check-406531 | 3 | 0 | #13 (done) | Landed; litter |
| claude/tracker-discipline | 1 | 0 | #11 (done) | Landed; litter |
| task/issue-78b212ea-ratchet-1533f03e/task-3f69… | 1 | 1 | #3 (open) | Matches, but the tracker's branch field is truncated and does not resolve as a ref |

Other mismatches: #7's branch `claude/worlds-viewer-cells-bfbf0b` no longer exists. Open issues #4, #8, #9 and #48 name neither a branch nor a run folder (the protocol asks for one or the other). Of the 12 listed branches, **7 are already fully on `main`** and 3 have no issue. There are 19 Claude worktrees besides the main checkout; five of them have no live issue: `blissful-wing`, `loving-vaughan` (the shared venv's editable install still points here), `obelisk-head-3c27d6`, `repo-work-741609` and `session-overview-838484`.

### 1e. Will's rulings W-001 to W-058

Columns: Will's words as recorded; what it means in plain words; where it reached. For "Reached", "carriers" means that the theory text or the claims list cites the row (checked with a search over CLAIMS.jsonl, CURRENT-POSITION.md, RULES.md, THEORY.md and theory/changes/). "Record only" means the row cites no carrier, by design. A "B" marks a row whose recorded verbatim is a button whose wording the head drafted. A "P" marks Will accepting the head's offered pick.

| Key | Date | Will's words (as recorded) | Plain meaning | Reached |
|---|---|---|---|---|
| W-001 | 10-15 | "1. approve" | The full-cone versus bounded-solid claim approved | CLAIMS (1 cite) |
| W-002 | 10-15 | "2. approve" | Claim CL-186 approved | CLAIMS, THEORY; TC-022, TC-023 notes |
| W-003 | 10-15 | "3. approve" | CL-185 approved | CLAIMS |
| W-004 | 10-15 | "4. recommended revision" | CL-180 reworded (input opposes output at A's level) | CLAIMS, RULES |
| W-005 | 10-15 | "approve" | CL-183 approved | CLAIMS |
| W-006 | 10-15 | "nix the last sentence" | CL-189 loses its last sentence | CLAIMS |
| W-007 | 10-15 | "yes to your question." | CL-184: "an agent is what works on content such that…" | CLAIMS |
| W-008 | 10-15 | "yes to your question." (his words from the message before: "an agent is what works on content such that to some varying degree that content is expressed…") | That wording becomes the governing agent definition | CLAIMS (7), CP, THEORY; TC-020, TC-023, TC-026. Its referent ("content") was removed by W-018 and re-read by W-054 |
| W-009 | 10-15 | "and okay" | CL-156 encoding-choices wording | CLAIMS; TC-022 |
| W-010 | 10-15 | "1. approve" | CL-188 approved, **including containment of every expression (A6)** | CLAIMS, CP, THEORY. **Reopened by W-029** |
| W-011 | 10-15 | "2. approve revision" | CL-187: the listed quantities stay distinct | CLAIMS |
| W-012 | 10-15 | "3. approve revision" | Which implied theorems go into Lean as consequences | CLAIMS |
| W-013 | 10-15 | "4. approve revision" | H1 ("the gap is never zero") recorded as a hypothesis, not asserted | CLAIMS |
| W-014 | 10-19 | "1" | Trace enters the transition law only | TC-018, CLAIMS (10), CP |
| W-015 | 10-20 | "Status ruling first. Record circle-segment and Lipschitz as proved…" | Proof status recorded; adoption stays separate | CLAIMS, RULES, THEORY; TC-022 |
| W-016 | 10-22 | "no, nothing can be placed inside the cone." | Nothing inside the cone | TC-020; carriers |
| W-017 | 10-22 | "we're ditching the fixity of the height when measuring the departure ray." | A cell's height may change | TC-020; carriers (35 claim cites) |
| W-018 | 10-22 | "…it's "cells" and those are the fundamental units." | Cells replace content and expression | TC-020…TC-026; carriers (84 cites). **Supersedes S13, S14, S47 and the referent of W-008** |
| W-019 | 10-22 | "activation is what L2 is measuring." | L2 (the system's activation figure) is activation | TC-020, TC-024, TC-027 |
| W-020 | 10-22 | "In theory, sliding straight out would constitute another A altogether" | A point level with the top point A is not a cell. An earlier "I agree with no" was withdrawn as answering a misread question | TC-020; carriers |
| W-021 | 10-22 | "Well yes L3 will have measurably changed but that's the point" | Moving along a ray from A must register as change; this excludes the fan rule | TC-020, TC-021, TC-023 |
| W-022 | 10-22 | "[first word elided] both can be true. We can use distance from A as the way to measure and then triangulate our way to "3" | Measure from A. **"3" read as L3 is the lead's reading of a cut-off message** | TC-020 (scope); CP, THEORY |
| W-023 | 10-22 | "We can still measure distance from the surface even if that isn't the reference point" | A is the reference point; surface distance is measured | TC-020 |
| W-024 | 10-22 | "Can change" | Direction around the axis may change per cell | TC-020…; carriers |
| W-025 | 10-22 | "Different heights at different moments" | Reading (a) of W-017. **Reading (c) left open** | TC-020; carriers |
| W-026 | 10-22 | "same cell" | A turned cell is the same cell | TC-020, TC-023 |
| W-027 | 10-22 | "L2 is a degree" | L2 is a degree, not an amount | TC-020, TC-027 |
| W-028 | 10-22 | "no i don't believe so" | The space between two cells is not counted (hull dropped as a candidate) | TC-020…TC-025 |
| W-029 | 10-22 | "Idk yet" | Containment of every cell (A6) **reopened**; it had been approved three times, including W-010 | TC-020, TC-023, TC-024, TC-026 |
| W-030 | 10-24 | "okay agreed" (P) | The "shrink fastest" motion is ours, for test worlds only | Record only; the package cites it (`flow.LAW_STATUS`) |
| W-031 | 10-26 | "Keep the tent as the working default; let a test on real motion decide the drawing." | Tent is the working default; a real-motion test decides | CLAIMS, CP, RULES, THEORY; TC-024–026. **Its "a test … decide" is narrowed by W-051** |
| W-032 | 10-26 | "Ok" (P; he first said "Idk, you?") | Blur bar: a hundredth of the cone's height | Record only. **Dormant**: applies to a real-motion test that W-049 closed |
| W-033 | 10-27 | "go" (P) | The real-motion test may use speed, with route-only beside it | Record only; dormant |
| W-034 | 10-27 | "we can determine later" | Activation as speed: deferred | Record only; **still open** |
| W-035 | 10-27 | "ok" (P) | Lone cells only in the first real-motion test | Record only; dormant |
| W-036 | 10-27 | "Leave it" (B, P) | No rule on single cells reaching the surface | Record only |
| W-037 | 10-27 | "leave it" (P, after "what do you suggest?") | Doubling factor left to the real-motion test | Record only; the test it defers to is closed |
| W-038 | 10-27 | "No" (P) | Readings do not add across stretches | Record only |
| W-039 | 10-27 | "No new word (yet)" (P) | No word for cells that have met; may reopen | Record only; parked |
| W-040 | 10-27 | "The four" (P) | Four drawings stay in play | TC-025 (#80); carriers. **Binding field edited in place on 10-28** after audit #90 found the head's pick folded into it |
| W-041 | 10-28 | "Fast-forward main to the reviewed head at ca300ff…" | Merge 1, with Will's limits ("does not approve pending scientific choices…") | merge-1/MERGE.md |
| W-042 | 10-28 | "Change it" (P) | Error rule for the direction check | first-real-check PROTOCOL; dormant (line closed) |
| W-043 | 10-28 | "okay understood. proceed" (P; asked again after "just slow down. i dont know what the fuck we're talking about here") | Spending on the direction check authorised | PROTOCOL; spent (921 calls, no money) |
| W-044 | 10-28 | "accept the boilerplate. use a cheap model (haiku or sonnet, whichever makes sense) using my subscription" (P) | Reader route and model | PROTOCOL v1.9 |
| W-045 | 10-28 | "Run the same frozen plan once more with the mid-size Claude model…" (B; **against** the pick) | Second reader authorised | PROTOCOL Amendment v3.0 |
| W-046 | 10-28 | "Restore the missing line…" (B, P) | Fix the boilerplate line, re-review, restart the gate | Amendment v4.0 |
| W-047 | 10-28 | "1, fine. go" (P) | Second reader's gate failure accepted | second-reader RESULTS |
| W-048 | 10-28 | "Yes, fast-forward main with the real-text check…" (B) | Merge 2 | merge-2/MERGE.md |
| W-049 | 10-29 | "Ok. Go." (P) | Close the real-text line; synthetic loop; predictions; real text later. The head read it as handing it the "belt" items of Will's queue | LESSON.md, QUEUE-CUT.md, #97–#100 |
| W-050 | 10-29 | "The second" (P) | The theory says nothing about how cells move; the slope rule is a hypothesis | CP, THEORY via TC-026/027 notes |
| W-051 | 10-29 | "Favored only" (P) | No test selects a drawing; results are "favoured" only | Record only. **Narrows W-031** |
| W-052 | 10-29 | "Leave it, and I do not know yet" (P for part 1) | Blade listed but unbuilt; what the drawing is for is unknown | Record only; **part 2 still open** |
| W-053 | 10-29 | "Still don't know" | Containment still reopened | TC-026 (cited) |
| W-054 | 10-29 | "3" (the head said its reading leaned to 3) | An agent moves cells toward a target pattern; it is not a cell | TC-026 (applied #103); carriers |
| W-055 | 10-29 | "Keep it given from outside" (P) | L2 is supplied, never computed from cells | TC-027 (applied #103); carriers |
| W-056 | 10-29 | "I'm still unsure on this" | Windows that break "A in force iff activity toward A" stay bad data | Record only; **open** |
| W-054-tc, W-055-tc | 10-29 | — (correction rows) | Set the TC field of W-054/W-055 | Appended, per the new rule |
| W-057 | 10-29 | "Merge" (B, P) | Merge 3 | merge-3/MERGE.md |
| W-058 | 10-29 | "Hold" (B, P) | Do not scope the real-text step | Record only; **the hold is open** |

What the table shows:
- **(i) Will's pick versus the head's.** Of the 29 rows from W-030 to W-058, about 24 adopt the head's offered pick. Only W-034 (deferred against the pick) and W-045 (chose the second reader against the pick "accept") depart from it. W-031, W-053 and W-056 had no pick or chose between options. Six rows record as "verbatim" a button whose text the head drafted (W-036, W-045, W-046, W-048, W-057, W-058). The scope fields disclose this; the "verbatim" field does not.
- **(ii) Contradictions and supersessions** that are recorded only in prose, never as links between rows:
  - W-029 reopens W-010.
  - W-018 removes the referent of W-008, and W-054 then re-reads it.
  - W-051 narrows W-031's "let a test … decide the drawing".
  - W-049 closes the real-text line, which leaves W-032, W-033, W-035, W-037 and W-042 to W-047 dormant, though they still read as in force.
  - W-041 says "queue items 6-41 remain Will's"; under W-049 the head then decided most of them itself (QUEUE-CUT.md).
- **(iii) Edited in place.** One row: W-040 (commit acf3272, after audit #90 finding L8; the original text is quoted inside the new field). Commit acf3272 also re-serialised eight older S-rows, and their bytes were restored in 022b8b5. No other in-place edit exists in `git log -p theory/APPROVALS.jsonl`.
- **(iv) Will's words outside APPROVALS.** Merge words before 2026-10-28 ("Do it", "Yes, put the plain-words rule on main as written", "1. yes", and about ten more) live only in tracker notes. Budget approvals live in briefs (#27: "recorded here and in brief.md, not as W- entries"). Will's repeatability bar ("the same two passes over the same text would never not have two different results") lives in `design/PROGRAM-DESIGN.md` line 53. Merges became W-rows only from W-041 on.

---

## 2. How it fits

- **Everything depends on this area for authority.** A carrier change needs a W-row and a TC record. Every agent's work needs a tracker number. Every move of `main` needs Will's word and a merge record. Area D therefore sits upstream of theory (APPROVALS feeds TC records, which feed the carriers and CLAIMS.jsonl), of software (the package cites W-030 in `flow.LAW_STATUS`), of the checkers (the register check reads APPROVALS keys through `check --citations`) and of every run folder (the brief and review cite tracker #N).
- **It depends on the arkenOS side.** Two of CLAUDE.md's rules exist to protect arkenOS's main checkout. compass-47 reads its brief from `.optimus/`. Several of Will's preferences are written only in `.optimus/agents/optimus/memory/operating-context.md`. Hermes reviews from `/Users/Shared/obelisk-claude-review/`, a duty CLAUDE.md does not mention.
- **It depends on session memory more than it should.** The working knowledge of "how to run a head" lives in three places: the handovers, the auto-memory diary (`obelisk-lead-20261027.md`, 18 KB) and the stand-down note. None of them is CLAUDE.md, which carries only rules and a long history paragraph.
- **Agents never write the tracker.** All 104 issues and every note were written by a lead. The tracker is therefore exactly as good as each head's bookkeeping, and each head changed the bookkeeping style.

---

## 3. Problems (ranked)

### P1. The questions waiting on Will are scattered across at least nine places; nobody, Will included, can see how many there are. My count is 40 (plus one parked).

The tracker's open issues owned by `will` number six (#3, #4, #8, #9, #12, #48). In reality the questions sit in many places:
- #9's body and notes;
- inside closed issues whose status text says a part is "Will's" (#39, #84, #85, #86);
- inside the two change records (`theory/changes/TC-026-*.md`, three questions; `TC-027-*.md`, one);
- in `records/runs/20261029-predictions/PREDICTIONS.md` §8;
- in QUESTIONS.md, where §5a was **never put to Will**: the batch-1 queue skipped from §4 to §5b, and QUEUE-CUT.md does not mention it;
- in the head's "Will to confirm" marks (skyfire.md, queue items 33 and 40);
- in an **untracked file**, `repo-work-741609/theory/DECISIONS-20261022.md`, with ten register rows waiting since 2026-10-22.

The stand-down note lists PREDICTIONS §8 questions 3–4 and then "the two parked questions" as if they were different. They are the same two (Problem 6 has the evidence). The de-duplicated list is in §4 below, item R1.

### P2. "Will is the only approver" has become "Will says one word to the head's pick", and the head's own authority grew without a recorded limit.

- About 24 of the last 29 rulings adopt the head's pick (table §1e). Six "verbatim" fields hold button text the head drafted.
- The second handover states the pattern as a working method: "he answers 'Idk, you?', 'Ok', 'go' and accepts the pick as a rule" (`20261027-lead-handover-2/HANDOVER.md` §1).
- Will's strain shows in the record: "just slow down. i dont know what the fuck we're talking about here" (W-043 scope).
- Will's night-time instruction "feel free to use your judgement on things, just note when you do" (2026-10-27) and W-049's "Ok. Go." were read by the head as standing delegation. Under them the head did the following, each marked reversible:
  - decided 18 of Will's queue items itself (QUEUE-CUT.md);
  - applied TC-026/TC-027 to the theory carriers "before your word, since they add only dated notes" (head-note §4);
  - added a standing rule to `.claude/agents/skyfire.md` (e2a7126: "head's judgement, Will to confirm");
  - made "append, never edit" the rule for APPROVALS (queue item 40, "confirmed as the standing rule" by the head itself);
  - sent a web scout out unattended, which produced four conduct lapses (#84; audit M5);
  - used another account's node packages (`/Users/founder/...node_modules`) after a reviewer wrote that this "Needs Will's ok" (#37 note7). No record of Will's ok exists; #41's brief simply proceeded.

  None of this is hidden; each item is marked. But CLAUDE.md defines no boundary for what the head may decide alone, and no item marked "Will to confirm" has been confirmed.

### P3. The "one lead" rule held, but the lead changed four times in a week and the current state lives in handovers and memory, not in one place.

- CLAUDE.md's lead paragraph is 415 words of history; the rule it states is one sentence.
- `main`'s CLAUDE.md names a lead that has stood down (d3a205b is not merged).
- The L1→L2 handover prompt is not in the repo.
- Each handover restates the same rules (merge procedure, plain words, never run the register builder, the sector cache) in different words. The newest working knowledge is in an 18 KB auto-memory diary that only Claude sessions can read.
- Context-window exhaustion drove the L3→L4 change ("context window is closing in"). Nothing in the setup reduces how much a head must hold in context.

### P4. The tracker and git disagree by construction, and the tracker's own fields have drifted.

- **The hook.** It lists 12 "ahead" branches every session. Seven are already fully on `main`, because merges were done by rebase. Three have no issue (backup ref, takeover handover, W-058).
- **Two issues out of step with the record.** #2 is "done" with its "Done when" unmet (untracked DECISIONS file). #5 is "awaiting Will", but QUEUE-CUT.md "retired" its decisions D1–D7.
- **#12.** Open, its content already on `main`, and the head wants its branch dropped.
- **Statuses.** Free text: 7 non-standard values against the protocol's open/done (and memory's open|progress|review|done|wont).
- **Timestamps.** Fabricated and partly in the future (§1c).
- **History.** Moved from comments to `noteN` fields from #18 on.
- **Branch fields.** One truncated (#3), one pointing at a deleted branch (#7).
- **Commits without an issue.** Ruling and merge commits cite no tracker number (c3b3007 for W-058; c317a4b, 13afad7 and b40d4d6 cite W-keys only), against protocol rule 3.

### P5. Governance overhead is large relative to the science, and it grew with unattended batches.

- **Issues.** By my classification, 23 of 104 issues are pure bookkeeping, process or tooling:
  - #1, #3, #4, #11, #13, #33, #34, #35, #37, #39, #41, #48, #57, #61, #62, #63, #68, #70, #71, #83, #90, #97, #104;
  - checker and pin upkeep alone accounts for ten of these: #37, #41, #57, #61, #62, #63, #68, #70, #71, #83.

  Another 9 carry rulings into the carriers: #2, #38, #40, #47, #60, #80, #101, #102, #103. That leaves about 72 science issues.
- **Run folders and reports.** 22 of 116 run folders are head, batch, merge, note, handover or memo folders. There are 11 batch reports in two days. Three merge records. One audit of the head by its own reviewer.
- **Commit subjects.** 67 of 602 commit subjects on `main` are rulings, merges or batch reports; 38 more are re-pins and contract refreshes.
- **Work on a premise not yet tested.** About 29 issues (#43–#96, roughly) built the real-text line in detail. The head's own memo of 2026-10-27 had named "the cheapest test of all" (do successive essays move the predicted way at all?). That test ran only after those 29 issues, gave AGAINST, and the line was closed (W-049). This is not a bookkeeping failure, but it shows the batch process favoured depth over the cheapest test that could kill the premise.
- **The arkenOS record's warning.** It says, of Will's preference: "do not build another governance system around this preference" (`operating-context.md`). The Claude side built one.

### P6. The rules about how to work with Will are spread over at least eight places, two of them disagree, and several key ones are not in CLAUDE.md.

The collection with sources is in R6 below. The contradiction:
- `memory/will-working-style.md` says "put at most three to six numbered questions";
- every handover and STATE.md §7 say "one question at a time".

Missing from CLAUDE.md:
- one question at a time, with the head's pick;
- "Do not make Will a messenger to Hermes" (operating-context only);
- "A human-usable desktop interface is a real requirement… do not substitute CLI-only work" (operating-context only);
- "I'm not super technically savvy" (the organization brief only);
- the account e-mail never in a repo file (STATE.md §9 only);
- Will's repeatability bar (PROGRAM-DESIGN only).

The duplicate: STATE.md "Questions waiting on Will" lists "PREDICTIONS.md §8 questions 3–4" and then "the two parked questions (what 'the surface is an asymptotic limit' means; whether distance from the centre line carries meaning)". These are the same two questions, listed twice.

### P7. The record of rulings mixes kinds of decision and leans on the head's interpretation.

- **Kinds mixed.** APPROVALS holds four kinds of row:
  - theory rulings;
  - merge authorisations (W-041, W-048, W-057);
  - spending authorisations (W-043, W-044);
  - process decisions (W-049, W-058).

  It has no field telling them apart.
- **Interpretation.** For one-word answers, the "binding" field holds the head's long reading. Audit #90 L8 found the head's pick folded into W-040's binding. Example: W-049's binding is about 250 words for the verbatim "Ok. Go.".
- **Fragile verbatims.** W-022's binding rests on reading a cut-off "3" as L3. W-020 required withdrawing an answer to a misread question.

### P8. A rule and its practice disagree on the main checkout.

- **The rule.** CLAUDE.md says: "Never edit, commit, stash, check out or clean in the main checkout."
- **The practice.** Every merge is `git -C /Users/agent/Documents/obelisk/obelisk-repo merge --ff-only …`, run in that checkout, which moves arkenOS's working tree (all three MERGE.md files; handover 1: "as every lead has").
- **Status.** It is benign when the tree is clean, but the written rule does not allow it.

### P9. Environment facts every head needs are governance-critical, yet they live only in handovers and memory.

- The shared venv imports the package from the old `loving-vaughan` worktree: 15 spurious failures unless `PYTHONPATH` is set (merge-2 record).
- The sector cache must be copied into every new worktree.
- The research checker needs another account's `node_modules`.
- None of these is in CLAUDE.md's "Checks" section, which still says only `python -m pytest package/tests`.

---

## 4. Recommendations (ranked)

### R1. Put every open question for Will on one list, one entry per question, and show him the count.

- **What to do.** Make one tracker issue per question with owner `will`, or one "Will's desk" page; plain words, a picture link, the source file and the age. Then offer Will one sitting to say keep, drop or answer for each.
- **Why.** P1. He cannot rule on what he cannot see, and no issue currently holds the true number.
- **Risk.** Low.
- **Reversible.** Yes.
- **Will's word.** Needed only to retire or drop items. Listing them changes nothing.
- **What a non-technical owner sees.** One page with numbered questions and a "waiting since" date.

The de-duplicated list (40, plus 1 parked), as of 2026-10-29:

| # | Question in plain words | Best source | Waiting since |
|---|---|---|---|
| 1 | Which way of drawing the extra room around the cone is right, and what is the drawing *for*? | tracker #8; W-052 ("I do not know yet") | 10-22 |
| 2 | Must the drawn room hold every cell? | #9 D2; W-029, W-053 | 10-22 |
| 3 | Two cells at one point: allowed? | #9 (D8, "unclear") | 10-22 |
| 4 | Carry "coverage" beside L2, or not? | #9 (D11) | 10-22 |
| 5 | Is activation "directedness toward A" or "intensity"? | #9 (D12, never asked) | 10-22 |
| 6 | Is a cell with zero activation present? | #9 (D13) | 10-22 |
| 7 | Do cells have a size or capacity? | #9 (D14) | 10-22 |
| 8 | Departure measured along the ray from A (reading c)? | #9 body; W-025 scope | 10-22 |
| 9 | Should a cell's activation set its speed? | W-034 ("we can determine later") | 10-27 |
| 10–12 | Three questions inside the agent change record: whether agents may contain smaller agents; whether "to some varying degree" means how active the cells are; whether an agent always moves one fixed group of cells | `theory/changes/TC-026-*.md`; head-note §2 | 10-29 |
| 13 | "Identical cells at one activation give the system that activation": a rule or a picture? | `TC-027-*.md` | 10-29 |
| 14 | Should windows that break "A in force iff activity toward A" ever count against the theory? | W-056; PREDICTIONS §8 q2 | 10-29 |
| 15 | What does "the surface is an asymptotic limit" mean? | PREDICTIONS §8 q3 (parked: "Leave them for later") | 10-29 |
| 16 | Does distance from the centre line carry meaning? | PREDICTIONS §8 q4 (parked) | 10-29 |
| 17 | When a cell drops straight down, may the extra room grow? (never put) | QUESTIONS.md §5a | 10-26 |
| 18 | Near side or far side of the cone: do they mean different things? (parked by the head's pick) | QUESTIONS.md §8 | 10-26 |
| 19–28 | Ten register rows: adopt, revise, "proof only" or reject (nine proved results plus pending RULES text CL-209) | `repo-work-741609/theory/DECISIONS-20261022.md` (untracked) | 10-22 |
| 29 | Lift the hold on the real-text step, or keep it | W-058 | 10-29 |
| 30 | Open the 3D explorer once, report what two tabs say, then merge or not | #79 | 10-27 |
| 31 | Drop the L2-recovery branch (head's pick: drop) | #12 | 10-22 |
| 32 | The 17 old hypothesis rows: keep as pointers or retire | #48 (head's provisional pick: keep) | 10-27 |
| 33 | The arkenOS-era approval-contract proposal under HOLD | #3 | 10-21 |
| 34 | Cloud sessions, git login, which repository, Lean setup, the lean4 plugin, consent to outside provers (one issue, about 5 parts) | #4 | 10-22 |
| 35 | Close or reopen the reader plan's decisions D1–D7 (retired by the head, issue still "awaiting Will") | #5; QUEUE-CUT item 8 | 10-22 |
| 36 | Confirm or amend the web-conduct rule the head added to the sources agent | skyfire.md; QUEUE-CUT item 33 | 10-28 |
| 37 | Confirm "corrections to rulings are appended, never edited" | QUEUE-CUT item 40 | 10-28 |
| 38 | Confirm or reverse the head's 18 decisions on his queue, and say how far "use your judgement" reaches | QUEUE-CUT.md; MORNING §3 | 10-29 |
| 39 | Was using another account's installed checker packages acceptable? | #37 note7; #41 brief | 10-27 |
| 40 | Merge the CLAUDE.md lead change (and this organization's outcome) to `main` | d3a205b; #104 | 10-29 |
| parked | A word for cells that have met and move together | W-039 ("No new word (yet)") | 10-27 |

Notes on the list:
- **Kinds.** Eighteen are questions of meaning about the theory (1–18); ten are adoption rulings in one forgotten file (19–28); twelve are about how the programme runs (29–40).
- **What blocks what.** None of them blocks running work, by the records: the tent default and the Hold cover it. Item 29 blocks all real-text work. Items 19–28 block any register rebuild.
- **Ages.** Seventeen are seven days old or more.

### R2. Shorten the lead rule to two lines, and keep one current-state file instead of handovers, notes and memory diaries.

- **What to do.**
  - Replace CLAUDE.md's 415-word lead paragraph with: who leads now, Will's words naming it, and a pointer to a one-table `LEADS.md` history.
  - Keep one `STATE.md` that the head updates as things change (STATE.md from the stand-down is a good template). A handover then becomes "STATE.md is current" plus a two-line prompt.
  - Merge d3a205b (or its successor) to `main` so that `main` names the real head.
- **Why.** P3.
- **Risk.** Low.
- **Reversible.** Yes.
- **Will's word.** Needed: this changes CLAUDE.md, which is a rule file, and merging needs his word.
- **What Will sees.** Opening CLAUDE.md shows in one line who is in charge. One file says where things stand.

### R3. Write down what the head may decide alone, and turn every "Will to confirm" into a question.

- **What to do.** Add a short "head's own decisions" rule to CLAUDE.md. For example: may choose methods, budgets inside an approved cap, wording and bookkeeping; may not change theory carriers, agent rules or standing rules, use outside code or sites, or delete anything without Will's word. Then put the outstanding confirmations (items 36–39 above) to Will together.
- **Why.** P2.
- **Risk.** Medium: a tighter limit means more questions to Will. Keep it short so it does not become another layer.
- **Reversible.** Yes.
- **Will's word.** Needed: this changes a rule.
- **What Will sees.** He knows which things happen without him, and the list is short.

### R4. Make rulings easier to trust at a glance.

- **What to do.** In APPROVALS (append-only, as now):
  - add a `kind` field (meaning / merge / spending / process);
  - add a `picked` flag (Will chose the offered pick) and a `button` flag (the verbatim is head-drafted text);
  - keep the head's reading in a field separate from the binding;
  - append rows that say "superseded by" or "dormant because" for W-010/W-029, W-031/W-051, and the real-text rulings W-032–W-035 and W-042–W-047;
  - move the earlier merge words and budget approvals in as appended rows, so that APPROVALS is the one place Will's words live.
- **Why.** P7, and P2's visibility problem.
- **Risk.** Low. The register check reads APPROVALS keys, so new fields need a test run.
- **Reversible.** Yes (appended rows).
- **Will's word.** Needed: this changes how the record of his rulings is kept.
- **What Will sees.** A ruling list where "you chose my suggestion" and "you said this yourself" look different.

### R5. Fix the tracker's mechanics so tracker and git agree without daily effort.

- **What to do.**
  - Change the hook to list only branches with content not on `main` (`git cherry`), and to name the matching issue.
  - Use a fixed status set: open, waiting-on-Will, done, dropped.
  - Use real timestamps.
  - Put history in one note list, not `note1`…`note17`.
  - Close #2 properly: decide what happens to the DECISIONS file (item 19–28 above).
  - Set #5 to "dropped" or reopen it, by Will's word.
  - Delete the 7 landed branches and the backup ref, which needs Will's word because it deletes refs.
- **Why.** P4. The hook's noise teaches every session to ignore it.
- **Risk.** Low. Branch deletion is reversible only while the commits remain reachable; they all do, on `main` or in reflog.
- **Will's word.** Needed for deletions and for changing the protocol text.
- **What Will sees.** A short list of open work that matches what exists.

### R6. Gather the rules for working with Will into one short CLAUDE.md section, and ask him to settle the one contradiction.

- **What to do.** Collect the rules below, with their sources, into one section of CLAUDE.md, and ask Will "one question at a time, or three to six numbered?"
- **Why.** P6.
- **Risk.** Low.
- **Reversible.** Yes.
- **Will's word.** Needed: this changes a rule file, and the contradiction is his to settle.
- **What Will sees.** One place that says how he is asked and what is never done without him.

The collection:

| Rule | Sources |
|---|---|
| Plain words; no labels he did not coin; quote his own words for his rulings | CLAUDE.md principle 4 rule (2026-10-22); `memory/will-plain-words-rule.md`; both handovers; STATE §7 |
| Lead with geometric before/after pictures; fuller paragraphs; ask about meaning, not proof mechanics | CLAUDE.md principle 4; `operating-context.md`; `alpha-trion.md` |
| One question at a time, each with the head's pick | Handover 1 §3; handover 2 §2; STATE §7; QUESTIONS.md header. **Not in CLAUDE.md** |
| Three to six numbered questions, answerable in a word | `memory/will-working-style.md`. **Contradicts the row above** |
| Record his words verbatim; label every reading as the assistant's; "I don't know" stays open; don't flip readings ("stop being so volatile back and forth") | `memory/will-working-style.md`; CLAUDE.md principle 3 |
| He alone adopts claims; "approved, not ratified" | CLAUDE.md principle 2 |
| Ask before external writes, spending, installs, irreversible action (deleting included) | CLAUDE.md principle 2; `operating-context.md` (free-first); `ratchet.md`; the organization BRIEF |
| No GitHub: no daily `gh`, no required GitHub use, no GitHub bill | CLAUDE.md principle 4; `memory/obelisk-no-github.md`; `operating-context.md` |
| `main` moves only on his word | CLAUDE.md lead paragraph; `memory/arkenos-coexistence.md` |
| The head is the only session he talks to | CLAUDE.md (2026-10-26 words) |
| Don't make him a messenger to Hermes | `operating-context.md` only |
| A usable desktop interface is a requirement; no CLI-only substitutes | `operating-context.md` only |
| Keep coordination light; don't build a governance system | CLAUDE.md principle 5; `operating-context.md` |
| Web conduct: robots files, truthful user-agent, a refusal is final | `skyfire.md`; `memory/web-conduct-rule.md` (head's rule, unconfirmed) |
| Account e-mail never in a repo file | STATE §9 only |
| A computational test must give the same result on two passes | `design/PROGRAM-DESIGN.md` line 53 (cited in LESSON.md) |
| "Use your judgement, just note when you do" (2026-10-27 night) | W-040 scope; head-batch-7 PLAN; read as standing by QUEUE-CUT.md |
| "I'm not super technically savvy" | Organization BRIEF (2026-10-29) |

### R7. Cut governance ceremony where the tracker already holds the same facts.

- **What to do.**
  - Fold batch reports and merge records into the tracker issue and one line in STATE.md.
  - Keep independent audits for unattended runs only.
  - Make "run the cheapest test that could kill the premise first" an explicit planning rule.
  - Leave the checker and pin upkeep to the area that owns tooling (other inventories).
- **Why.** P5.
- **Risk.** Medium: less narrative for Will to read, which may be a gain.
- **Reversible.** Yes.
- **Will's word.** Not needed for reporting style. The planning rule is a rule, so it needs his word.
- **What Will sees.** Fewer documents addressed to him, each shorter.

### R8. Reword the main-checkout rule to allow exactly the merge command used.

- **What to do.** Allow `git merge --ff-only` from the main checkout, run only on a clean tree on Will's word; or merge with `git update-ref`, which does not touch the working tree.
- **Why.** P8.
- **Risk.** Low.
- **Reversible.** Yes.
- **Will's word.** Needed: rule text.
- **What Will sees.** Nothing day to day; the written rule matches what is done.

### R9. Move the environment facts every head needs into CLAUDE.md "Checks".

- **What to do.** Add the `PYTHONPATH` override, the sector cache, the outside `node_modules` (once Will decides item 39) and the known-failure baseline.
- **Why.** P9.
- **Risk.** Low.
- **Reversible.** Yes.
- **Will's word.** Not needed beyond item 39.
- **What Will sees.** Nothing directly; fewer surprises at handover.

---

## 5. What I did not read

- **Tracker content outside the export.**
  - The live tracker, including #104's own text (not in the export).
  - The comments sub-collection: comment bodies for #6, #7, #10, #11 and #13–#17. Only the comment counts are exported, which is why #1, #2, #6 and #7 show no merge note.
- **Batch and memo documents read only in part.**
  - Batch reports 2 to 11: only their numbered queue items (checked against QUEUE-CUT.md, which matches), not their bodies.
  - Batch PLAN.md files: none read in full.
  - `20261027-head-consolidated/MEMO.md`: §1 read; the three addenda only by heading.
- **Records read only in part.**
  - `20261028-head-morning/audit.md`: verdict, H1, M4–M7, L7, L8, "what I did not check" and the start of the recheck. Not M1–M3 or L1–L6 in full.
  - LESSON.md: headings and the lines on Will's two-passes bar.
  - The OODA memo: headings only.
  - QUESTIONS.md: §5a, §8 and the answered-notes; not every question's full text.
  - DECISIONS-20261022.md: the first 30 lines; the ten items themselves were not read.
- **Material not opened at all.**
  - Session transcripts.
  - The Hermes supplement under `/Users/Shared/obelisk-claude-review/`.
  - `design/PROGRAM-DESIGN.md`, except the one line quoted via LESSON.md.
  - The arkenOS `.arkenos/` records.
  - The auto-memory files `obelisk-state-2026102{2,3,6}.md`, `obelisk-lead-2026102{3,6}.md` and `obelisk-3d-explorer.md`.
- **Checks.**
  - The classification of issues into bookkeeping, integration and science is my own judgement, issue by issue from titles and bodies; others may draw the line differently by a few issues.
  - The "Reached" column in §1e is a text search for each key in the carriers and change records. It shows citation, not whether the carrier text faithfully applies the ruling.
  - I ran no test, no checker and nothing that writes.
