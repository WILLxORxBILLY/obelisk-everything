# Inventory H: the Will-facing layer (tracker #104)

```text
tracker:  #104 (organization exercise, wave 1, area H)
reader:   a reading agent for the head session "Obelisk head", 2026-10-29
scope:    everything written for Will to read, and what he actually sees when he opens things
method:   read in full every file below marked "read"; sampled the rest (section 5 says what and how much);
          counted labels with grep; read Will's own messages and the questions put to him on 2026-10-29
          in the read-only export at /Users/Shared/obelisk-claude-review/supplement-20261029/02-exchanges/
status:   inventory only. Nothing here is decided, adopted or changed. Every recommendation needs the head,
          and the ones marked "Will's word" need Will.
```

A note on words. This file tries to obey Will's plain-words rule. Where it must name a record label, it says what the label means the first time: "W-031" is one of Will's recorded rulings (they live in `theory/APPROVALS.jsonl`, one row each, W-001 to W-058); "tracker #N" is issue N on the claude.ai tracker page; "TC-026" is a change record (a reviewed proposal for editing the theory text, in `theory/changes/`); "L2" is Will's own name for how active a system is, and "L3" his name for the measured change in shape; "A" is the reference point at the top of the cone (Will's "axiom").

---

## 1. What exists

### 1a. The front doors written for Will since 2026-10-22

A "front door" here is any page that presents itself as telling Will where things stand or what waits on him. I count **30 written front doors**: 27 written for Will between 22 and 29 October, plus 3 older pages that still sit at the front of the repository. On top of these come three live surfaces (the chat, the tracker page, the explorer page). All paths are relative to the worktree root.

| # | Path or thing | What it is, in one line | Origin | Date | Size | State |
|---|---|---|---|---|---|---|
| 1 | `README.md` (root) | The first page anyone sees. Describes the old Canonicle workspace layout (`oversight/…`), Discord links, GitHub checks that do not run here. Says nothing about the head, the tracker, the run records or what waits on Will. | Canonicle era; last touched by an automated check fix | 2026-10-21, edited 2026-10-27 | 155 lines | stale |
| 2 | `theory/README.md` | "Nothing decided": a frozen planning checkpoint from the old workspace, with a GitHub issue link. | Canonicle era | 2026-10-20 | 31 lines | stale (historical) |
| 3 | `theory/READING-PATH.md` | A table of 60-odd files, almost all at paths that do not exist in this repository (`oversight/…`, `~/Developer/…`). | Canonicle era | 2026-10-20 | 73 lines | stale |
| 4 | `records/runs/README.md` | How a run folder is laid out (brief, results, review). Short and correct. | lead, 2026-10-22 | 2026-10-22 | 14 lines | current |
| 5 | `records/runs/20261022-what-occupies/DECISIONS.md` | Will's eight sentences of 2026-10-22, verbatim, with the lead's readings and three open points. | lead | 2026-10-22 | 2 KB | superseded by the cells change record (TC-020) and later rulings |
| 6 | `records/runs/20261022-cell-integration/DECISIONS-FOR-WILL-lean-items.md` | Nine computer-proved results "reply by number": adopt, reword, proof only, or reject. | lead | 2026-10-22 | 8.5 KB | **open and orphaned** (see 3, problem 4) |
| 7 | `theory/DECISIONS-20261022.md` in worktree `repo-work-741609` (untracked, not in git) | The older version of row 6, in the retired "content and expression" words. Row 6's own record says it "should be withdrawn, not answered". | an earlier session | 2026-10-22 | — | stale, never withdrawn; copied into the Hermes export |
| 8 | `records/runs/20261026-lead-handover/HANDOVER.md` | Handover to the first head; has a paragraph "Open decisions that are Will's". | lead "Obelisk main takeover" | 2026-10-26 | 10 KB | historical |
| 9 | `records/runs/20261026-pictures-for-will/QUESTIONS.md` | The best-written front door: questions 0–8 in plain words, with his own words quoted and his answers noted. | head "Obelisk head" | 2026-10-26/27 | 18 KB | mostly answered; question 8 parked; tail list superseded |
| 10–16 | `records/runs/20261027-head-batch/REPORT.md`, `-2`, `-3`, `-4`, `-5`, `-6`, `-7` | Seven unattended-batch reports; each ends with "Added to your queue": items 1–34. | heads | 2026-10-27 | 4–13 KB each | superseded by row 25 |
| 17 | `records/runs/20261027-head-consolidated/MEMO.md` | "The picture" for Will, plus three dated addenda that correct it. | head | 2026-10-27/28 | 10 KB | superseded |
| 18 | `records/runs/20261027-lead-handover-2/HANDOVER.md` | Handover to the second head; lists "Will's decision queue" items 1–28. | head "Obelisk head" | 2026-10-27 | 8 KB | historical |
| 19–21 | `records/runs/20261028-head-batch-8/REPORT.md`, `-9`, `-10` | Queue items 35–41. | head "Obelisk head 2" | 2026-10-28 | 5–7 KB | superseded by row 25 |
| 22 | `records/runs/20261028-head-morning/MORNING.md` | Morning note, rewritten after an audit found 17 faults in what had been written to Will. Still lists items 6–41 as his queue. | head 2 | 2026-10-28 | 11 KB | superseded, but still named as live by row 30 |
| 23 | `records/runs/20261028-head-batch-11/REPORT.md` | Item 42 (what follows from the real-essay check). | head 2 | 2026-10-28 | 5 KB | answered |
| 24 | `records/runs/20261028-ooda/MEMO.md` | "Where Obelisk stands, and what is worth doing next", written when Will said "i feel like we're far removed from the core". | head 2 | 2026-10-28 | 9 KB | current as a view; its step list is done |
| 25 | `records/runs/20261029-real-text-close/QUEUE-CUT.md` | Cuts items 1–44: answered, retired, decided by the head, or folded into four core questions. | head 2 | 2026-10-29 | 10 KB | current, but the tracker disagrees with it (problem 3) |
| 26 | `records/runs/20261029-real-text-close/LESSON.md` | Why the real-essay work was closed. | head 2 | 2026-10-29 | 15 KB | current |
| 27 | `records/runs/20261029-predictions/PREDICTIONS.md` §0 and §8 | §0 "The answer in plain words (for Will)"; §8 four questions for him (two answered, two parked). | alpha-trion | 2026-10-29 | 73 KB (whole file) | current |
| 28 | `theory/changes/TC-026-an-agent-moves-cells-toward-a-target.md` and `TC-027-l2-stays-given-from-outside.md`, each "Questions for Will" | Three questions and one question, inside 52 KB and 36 KB technical records. | alpha-trion | 2026-10-29 | 88 KB together | current; nobody will find them there |
| 29 | `records/runs/20261029-head-note/NOTE.md` | Morning note for Will after the synthetic loop. Its promise to scope the real-text step is overtaken by his "Hold". | head 2 | 2026-10-29 | 7 KB | current, one line stale |
| 30 | `records/runs/20261029-head2-standdown/STATE.md` | Stand-down note; its "Questions waiting on Will" paragraph is the most recent list. Committed twice (80cdbfc and 4642e6e on two branches). | head 2 | 2026-10-29 | 10 KB | current |
| — | `records/runs/2026102*-merge-*/MERGE.md` (three) | Merge records, quoting Will's word. Records, not doors. | head 2 | 2026-10-28/29 | 4–6 KB | current |

Rows 1–30 are 30 front doors (the two change records in row 28 counted as one). Rows 1–3 are older pages (2026-10-20/21) that are still the first thing anyone opens; rows 4–30 were written between 22 and 29 October. Of these, 24 end with a list of things for Will to decide.

### 1b. The live surfaces Will actually uses

| Thing | What it is | Where | State |
|---|---|---|---|
| The chat with the head | Where every answer of his was given. In the exported span of 2026-10-29 (02:12 to 12:55 UTC) he sent 12 messages; 11 were one to eight words ("Ok. Go.", "The second", "Favored only", "Leave it, and I do not know yet", "Still don't know", "3", "Keep it given from outside", "I'm still unsure on this", "Leave them for later", "Merge", "Hold"). | Claude desktop; extract at `/Users/Shared/obelisk-claude-review/supplement-20261029/02-exchanges/exchanges-W049-W058.txt` | the real front door |
| The "next-step box" | A recap, one question and two or three buttons; a button sends a sentence the head drafted. Several of his recorded "verbatim" words are such sentences (problem 6). | chat | current |
| Tracker page | https://claude.ai/artifact/KFp4UZV8JZ3UPdazM7515U. The export holds **103 issues** (#1–#103; #104 is not in it). 90 "done"; 6 "open"; 7 more with free-text statuses such as "done (draft landed, NOT IN FORCE; items 36-38 Will's)". 7 issues have owner "will" (#1 done; #3, #4, #8, #9, #12, #48 open). Fields per issue: title, body with a "Done when" line, owner, reviewer, branch, labels, priority, refs, and up to 17 note fields with ad-hoc names (`note`, `note2`…`note17`, `note_w054`, `note_head_20261029`…), plus a `comments` count that is 0 everywhere I looked. **86 of the 206 date stamps are in the future** (2026-11-01). | claude.ai artifact; export in the session scratchpad (temporary) | current but inconsistent |
| 3D explorer page | https://claude.ai/artifact/Qroke6o7ePhmCcGd2FZPJ3 (tracker #79), version 5. Built and checked against the Python package by a worker session; **nobody has ever looked at it**, including its reviewer. Source: `records/runs/20261028-3d-explorer/` on branch `claude/3d-explorer-33b46c` only (3 commits ahead of `main`): a 2.7 MB `explorer/explorer.html`, its parts, fixtures and review. It needs a 3 MB grid file that is **not in git** (rebuilt by a script) and loads its 3D library from the internet. | claude.ai artifact; branch only | unmerged, unseen |
| Pictures sent in chat | Five pictures for the core questions, `records/runs/20261029-real-text-close/pictures/q0…q4` (PNG and SVG). Only seven PNG files exist in all 117 run folders. | repo | current |
| The Claude desktop sidebar | I cannot see it. `git worktree list` shows 19 Claude worktrees plus arkenOS's one; `~/.claude/projects/` holds about 29 session transcripts across 21 Obelisk folders. Three worktrees are named for a head: `obelisk-head-handover-a8d468` (head now), `obelisk-head-2-a53011` (stood down today), `obelisk-head-3c27d6` (at an old commit 20830bb; no record explains it). Worktree names often do not match their branches (worktree `status-check-406531` holds branch `claude/obelisk-main-takeover-33ceb4`; `loving-vaughan-7a9d78` holds `claude/flow-tent-default-4ec11e`). | Will's machine | cluttered (unverified what the sidebar shows) |
| The Hermes export | `/Users/Shared/obelisk-claude-review/`: a read-only copy for the other lab system's assistant (Hermes). Its `README.md` still says `main` is at d4fc0a6 (2026-10-23); the 2026-10-29 `supplement-20261029/INDEX.md` is current and says the tracker's open issues are #3, #4, #8, #9, #12, #48, #79, which leaves out #5 and the five free-text "Will's" statuses. | shared folder | README stale, supplement current |

---

## 2. How it fits

- **What the layer depends on.** Every front door summarises run folders (`records/runs/`), Will's rulings (`theory/APPROVALS.jsonl`), the tracker, and the theory text (`theory/CURRENT-POSITION.md`, `theory/THEORY.md`). When any of those changes, every front door that summarised it goes stale, and nothing marks it stale. There is no single page that is updated in place; each night produced a new page instead.
- **What depends on the layer.** Will's decisions. His answers are recorded as W- rows, and the wording of the question he answered decides what the row means. So a muddled question produces a muddled ruling (W-043's own record says he first answered "just slow down. i dont know what the fuck we're talking about here" before the question was put again from a picture).
- **The tracker** is meant to be "the one current view" (CLAUDE.md, Tracker protocol) and owner "will" is meant to make his decision queue visible (rule 7). In practice the queue lived in batch reports and notes, and the tracker carried pointers to queue item numbers.
- **The head** writes everything Will sees. Agents may not write the tracker. Hermes and arkenOS read the shared copy. The organization exercise's other inventories (theory, records, tracker, environment) will each touch something this layer summarises.

---

## 3. Problems, ranked

**1. Too many front doors, none of them the door.** 27 pages in eight days, plus 3 older ones at the front, each written as if it were the place to look, none updated in place. The root `README.md` (row 1), which is what opens first, is about a different workspace and does not mention Will's decisions, the head or the tracker. Evidence: section 1a; `README.md` line 16 ("Historical source-workspace layout … In canonicle, this program is at `oversight/obelisk/`").

**2. The same question under many numbers, and at least ten numbering systems.** Queue items 1–44 (batch reports, MORNING, QUEUE-CUT); questions 0–8 with bracket labels (QUESTIONS.md); core questions Q1–Q4 (QUEUE-CUT); "D2–D15" (the questions left open by the cells change record, tracker #9); a second "D1–D7" (the essay-reader plan, tracker #5); a third "D1–D7" (the programme design, `design/PROGRAM-DESIGN.md` line 562 onward); "scope questions 2–5" (first handover); "eight questions, SCOPE §7"; PREDICTIONS §8 questions 1–4; TC-026 questions 1–3 and TC-027 question 1; plus tracker numbers. QUEUE-CUT itself confuses two of them: it calls tracker #5 "the design's decisions D1-D7", but tracker #5 is the essay-reader plan's D1–D7. Examples of one question under many names:

| The question, in plain words | Its names across the front doors | Where it ended |
|---|---|---|
| The thin standing drawing (build it, leave it, drop it) | "fin" (theory text), "blade" (records), "thin standing drawing"; queue items 13, 22 and 30; folded into core Q1; tracker #8 ("fin family") and #80 | Will, 2026-10-29: "Leave it, and I do not know yet" (W-052) |
| Must the drawn region hold every cell? | D2; tracker #9; queue item 14; core Q2; earlier "A6", "W-010", "Q14" | W-029 "Idk yet", then W-053 "Still don't know" |
| What is an agent now? | D4 and D15; tracker #9; picture question 7 ("clusters"); core Q3 | W-039 "No new word (yet)", then W-054 "3"; then three new questions inside TC-026 |
| Is activation given from outside or worked out from the cells? | D5; tracker #9 and #12; "scope question 4" (a different but neighbouring question, answered W-034); core Q4 | W-055 "Keep it given from outside"; then one new question inside TC-027 |
| What does "the surface is an asymptotic limit" mean? | picture question 4 ("[H1]"); batch-1 item 1; PREDICTIONS §8 question 3 | W-036 "Leave it" on 2026-10-27, then asked again in new words on 2026-10-29 and parked |
| The 17 old hypothesis entries | tracker #48; queue item 10 in batch 1, the handover, MORNING and QUEUE-CUT | head's provisional pick (keep as pointers); still open on the tracker |

Each drawing also has three or four names: the tent ("shadow" in tracker #8); the drawing that keeps each cell within its own distance from the top point ("sector", "own-distance drawing"); the drawing that hangs copies of the cone below each cell ("sweep", "Minkowski", "slid cone"); the fin or blade. The batch-2 report uses "the sweep" to Will without saying which picture it is (`records/runs/20261027-head-batch-2/REPORT.md` §1, first paragraph).

**3. The lists disagree with each other.** Evidence:
- Tracker #39's status says "v5 amendments NOT IN FORCE until Will's word, queue item 7"; QUEUE-CUT item 7 says the head took it and the re-pins are retired. The stand-down note repeats the tracker's version.
- Tracker #5's status is "awaiting Will (v3.7, D1-D7)"; QUEUE-CUT item 8 retired those decisions with the closed real-essay work.
- Tracker #84 says "whether it may be used is Will's, item 32"; #85 says "items 36-38 Will's"; #86 says "items 34-35 Will's". QUEUE-CUT: item 32 decided by the head, 36 answered (W-042), 37 answered (W-043), 38, 34 and 35 retired.
- The head note (row 29) §3 item 3 says the head will scope the real-text step; Will then said "Hold" (W-058). The stand-down note records the conflict; the note itself was not corrected.
- The stand-down note says MORNING "still lists queue items 6–41" as if live; QUEUE-CUT closed them.
- Tracker #12's note says branch `claude/cranky-ritchie-6f2cda` "is landed" (rebased onto `main` as a record); `git branch --no-merged main` still lists it, so the question "drop or keep this branch?" asks Will about something already kept.
- The Hermes supplement's open list (7 issues) is not the tracker's (6 "open" plus 7 with "Will's" in free text).
- `records/runs/20261029-rival-dynamics/RESULTS.md` line 6 still reads "BUILD DONE, NOT RUN" above a section (line 313 onward) that reports the run.

**4. A question that fell out of every list.** Nine computer-proved results waiting for Will's "adopt, reword, proof only or reject" (row 6, `records/runs/20261022-cell-integration/DECISIONS-FOR-WILL-lean-items.md`, with a tenth item in the untracked row 7). The first handover mentions it once ("ten Lean-proved register rows awaiting Will's ruling"); no tracker issue, no queue item, no later note carries it. The programme design's own seven decisions (`design/PROGRAM-DESIGN.md` §D1–D7) were also never put to him, yet LESSON.md and QUEUE-CUT lean on them ("decision D1 of #5 unruled"). (Whether something later made these moot: unverified.)

**5. The plain-words rule is broken in most written front doors.** Crude count of record labels (W-NN, #NN, TC-NN, L1–L3, D-numbers, Q-numbers, S-numbers, code-formatted names) per page: MORNING 64 in 1,904 words; QUEUE-CUT 81 in 1,763; batch-7 report 42 in 2,171; consolidated memo 34; QUESTIONS.md 29 in 3,213 (most of them in brackets marked "not shown to Will"); head note 21 in 1,153. Five passages addressed to Will that break the rule:
1. Batch-1 report §3 item 8, under "Yours to decide": "The reader plan's decisions D1–D7 and the readers-agree check (PROTOCOL.md §11). Pick: cheapest options; keep the agree check only if free." A question to Will that is nothing but labels.
2. Batch-2 report §1: "this floor is mostly the decision rule's lean toward the drawing whose motion squeezes nearby starts together (the sweep) … The bar you set (W-032) is unchanged", and later "The plug-in bias of the identifiability rule is textbook errors-in-variables".
3. MORNING §2 item 3: "Item 39: how days become the rule's time. #89 has now run … (your word at the merge: this deferral is my preference …); … Item 41 … goes with it."
4. OODA memo §1, to Will: "L3 the normalized shrink of the gap between two records; L2 activation, one value per window, "a degree"; V = L2 × L3 under the State Law", and §2 "belt changes", "the ladder", "W-030".
5. Head note §1: "The reading headline at a tenth rests entirely on the reversed rule, a known-false control, in worlds where a cell is pushed against the software's height ceiling early". Plain-looking words, but "reading headline", "reversed rule" and "height ceiling" are the records' private terms.

The chat questions of 2026-10-29 are much better (one at a time, a picture, his own words quoted, a pick). They still lean on the head's coinages ("the extra room", "the slid cone", "the own-distance drawing"), which are not words Will made up; the rule as written in CLAUDE.md principle 4 forbids conventions he did not make up, and these are conventions.

**Example rewrite (passage 3, as it should have been written):**

> *Before:* "Item 39: how days become the rule's time. #89 has now run: a writer's own essays give back his pace closely once the drawing is known, but the pace changes with the drawing by up to a factor of two, so it cannot be measured before a drawing is chosen, and the direction check does not choose one. My pick, changed: keep calendar comparisons out of planning until the dated reading has named a drawing…"
>
> *After:* "One question about clocks. Picture one writer who wrote five essays: two a fortnight apart, then three in a week. In our made-up test worlds, cells move by a clock of their own, and we have to say how many days make one tick of that clock. We tried working that out from a writer's own essays. It works only if we already know which drawing is right: under the tent the writer seems to move at one speed, under the drawing that hangs copies of the cone below each cell at about twice that speed. So the clock cannot be found first and used to choose the drawing. My pick: stop comparing calendars until some test has favoured a drawing, then work out the clock under that drawing. Say 'ok', or tell me otherwise." (with the picture of the five dated essays on a time line, and the same writer's path drawn under two drawings)

**6. What is recorded as "Will's words" is sometimes the head's words.** The next-step buttons send sentences the head drafted. W-045's record says so honestly ("the verbatim text is the message that button sent, drafted by the head"). W-041's "verbatim" ("Fast-forward main to the reviewed head at ca300ff, excluding the explorer's separate branch. This consolidates the recorded work; it does not approve pending scientific choices…") reads like a drafted button message, and its row does not say so (unverified which it was). When Will typed "3" and "The second", he was answering numbered lists in the head's message, not the buttons on screen; the records reconstruct the meaning from the head's wording. This is the layer's biggest risk to the theory itself: the record of what Will decided is partly in the head's words.

**7. "Decisions the head made for you" are scattered and easy to miss.** Will's standing word of 2026-10-28 ("feel free to use your judgement on things, just note when you do") produced head's-judgement decisions in at least five places: MORNING §3 (13 items), QUEUE-CUT (about 14 items marked "[head's judgement]"), head note §4 (7 items), batch-7 report (several), tracker notes. Each is "reversible by a word from Will", but there is no one list he could scan to undo one.

**8. The things he is asked to open are unreliable homes.** The explorer has been "waiting for you to open it once" since 2026-10-28 and is mentioned as such in five front doors; it is on a branch only, never seen, and depends on a file not in git. The tracker page holds the decision queue, but its dates are wrong (86 future stamps), its statuses are free text, its comments are unused, and its only copy outside claude.ai is in a temporary session folder. See section 4, recommendation 7.

**9. Clutter around him.** About 20 worktrees and 29 session transcripts; three "head" worktrees; worktree and branch names that do not match; an untracked decision file (row 7) still sitting in an old worktree; the stand-down note committed twice on two branches. (The sidebar itself: unverified.)

**10. The pages are long and dense for a non-technical reader.** The shortest current front door (head note) is 1,153 words; the four questions for him in TC-026 and TC-027 sit at lines 239 and 205 of 52 KB and 36 KB technical files.

---

## 4. Recommendations, ranked

### Question 1 answered: the one de-duplicated list of what actually waits on Will

Built from rows 6, 25, 27, 28, 29, 30, the tracker export and `theory/APPROVALS.jsonl`. **13 questions wait for an answer** (7 practical, 6 about meaning). Five more are standing positions where he has said "I don't know yet"; they should be listed so nobody asks again, not put again.

*Practical (each needs a yes, a no, or "later"):*

| | In plain words | The head's recorded pick | Where it was |
|---|---|---|---|
| P1 | Open the 3D explorer page once, and say what the first line of the "Many writers" tab and the "Fidelity" tab say; then decide whether its branch goes into the main copy. | Open it; then merge its branch. | tracker #79; MORNING; head note; STATE |
| P2 | Land the last two small pieces on the main copy: the record of your "Hold" and the note that the head changed back to this session. | (no recorded pick; the head will ask with the organization result) | STATE; `git log main..` |
| P3 | Drop the leftover branch of the old study that would have worked out activation from cells (its plan is already kept on the main copy as a record). | Drop it. | tracker #12; head note §4 |
| P4 | The 17 old hypothesis entries in the claims list that point at folders in the other workspace: keep them as pointers, or mark them retired? | Keep them as pointers (head's provisional decision). | tracker #48; queue item 10 |
| P5 | Nine (with a tenth) computer-proved results from 22 October: adopt each into the theory, adopt it in your own words, record it as proved only, or reject it? Also: withdraw the older, out-of-date version of that list. | None recorded; the 22 October record says withdraw the older version. | row 6 and row 7; no tracker issue |
| P6 | The programme design (the plan for how tests are run and recorded) has seven choices you were never asked about; the work has been following some of them anyway. Adopt, change, or leave as "a proposal we follow"? | None recorded. | `design/PROGRAM-DESIGN.md` §D1–D7; LESSON.md |
| P7 | Two parked items from the arkenOS days: an old proposal held since 22 October (tracker #3) and whether Obelisk work should move to cloud sessions (tracker #4). Close them, or keep them parked? | Leave both untouched (QUEUE-CUT). | tracker #3, #4 |

*About meaning (he said "Leave them for later" on 2026-10-29; none blocks work):*

| | In plain words | Pick |
|---|---|---|
| M1 | Your hypothesis "the surface is an asymptotic limit": do you mean only "never every cell exactly on the surface at once", or something we could watch happen, like the cells slowing as they get close? | none (question of meaning) |
| M2 | Does a thing's distance from the cone's centre line mean something of its own, so that something nearly balanced and low in the cone is impossible? Or is that just a side effect of the cone's shape? | none |
| M3 | You said "Agents may contain smaller agents." Now that an agent is whatever moves cells toward a target arrangement, what does one agent inside another mean? Or leave it until needed? | none |
| M4 | Your 15 October definition says an agent works "such that, to some varying degree, that content is expressed". With cells, is that "varying degree" how active the cells are, or does it fall away? | none |
| M5 | Does an agent always move the same group of cells, or can the cells it moves change, or be none for a while? Or leave it until needed? | none |
| M6 | You said "L2 is a degree". If every cell is equally active, is the whole system that active, as a rule every way of measuring must obey, or only as a picture of what "a degree" means? | none |

*Standing "not yet known" (do not ask again until something new comes in):* which drawing is right (tent is the working default; a test can only favour one, "Favored only"); whether the drawn region must hold every cell ("Still don't know"); whether a window where A is in force but nothing is active toward it counts against the theory ("I'm still unsure on this"); whether a cell's activation sets its speed ("we can determine later"); the real-text step ("Hold"). Parked by the head with nothing to decide: which side of the cone the inside is counted from (QUESTIONS.md question 8).

*Not Will's:* the leftover belt questions under tracker #9 (two cells at one point; four questions about activation and cells) were taken over by the head on 2026-10-29 and should leave Will's list.

### Question 3 answered: a one-page "current state of Obelisk" for Will (draft, to be checked against the other inventories)

> **Where Obelisk stands, 29 October 2026**
>
> **What the theory says.** Obelisk is a picture of a system measured against one reference, which you call the axiom, A. A sits at the top of a cone. The parts of the system are cells, each placed outside the cone by its height, its direction and how far it sits from the cone. A drawing turns the cells into a region, and the extra room that region adds around the cone is what is measured: when the extra room shrinks between two moments, the system has moved toward A. How active the system is (your L2) is a separate number, always given from outside and never worked out from the cells (your word of 29 October). The theory is approved by you, "approved, not ratified". Its mathematics is checked by computer, about 12,900 lines with no gaps (unverified). It claims nothing about any real system until someone says how real things are placed as cells.
>
> **What is not decided.** Which of the four drawings is right (the tent is the working default; a test can only ever favour one, your "Favored only"). Whether the region must hold every cell ("Still don't know"). How cells move: the theory says nothing; the rule we use in test worlds is our own made-up rule ("The second").
>
> **What was decided this week.** An agent is whatever moves cells toward a target arrangement and back when knocked off it, and is not itself a cell (your "3"). Activation stays given from outside ("Keep it given from outside"). Both are written into the theory text as dated notes; none of your approved sentences changed.
>
> **What has been tested, and what it found.** All in made-up test worlds unless said otherwise.
> 1. The software moves cells correctly under our rule: 77 of 77 checks, repeated bit for bit (unverified that nothing has changed since).
> 2. Watching one cell move can tell the drawings apart only if its position is known to about a hundredth of the cone's height: wrong about 2 times in 100 at a hundredth, about 48 in 100 at a tenth, where guessing is 67.
> 3. Real essays (the Federalist and its opponents): the collection is too thin for the test of many writers; one cheap reader found the essays moving "the other way" by the thinnest margin the plan allowed, mostly in Hamilton's essays; a second reader failed its own quiz. You closed this line ("Ok. Go."). It tells us about the reader, not about the theory.
> 4. Four made-up ways cells might move, run under three drawings (29 October): the drawings give visibly different answers about where cells settle, at a hundredth and still at a tenth; about "did the region shrink?" they differ at a tenth only under a rule we know is false. 16 of 36 predictions written beforehand came true, 16 did not, 4 could not be scored. No drawing is favoured.
>
> **What waits on you.** Seven practical questions and six about meaning (the list above). None blocks work. The real-text step is on hold by your word.
>
> **The rules.** Nothing becomes part of the theory unless you say so, in your words. Only the head puts work on the main copy, and only when you say "merge". The head is the only session you need to talk to. No spending, installs, downloads or outside writing without asking. Questions come one at a time, in plain words, with a picture and the head's pick. The main folder belongs to arkenOS; Claude works in its own copies.

### Question 4 answered: the Will-facing layer going forward

**R1. One page, one place: a file at the top of the repository, `STATUS.md` (or the top of `README.md`), updated in place.** *What:* the page above, with fixed headings: (1) what the theory says, (2) what was tested and found, (3) what waits on you (at most about seven at a time, each with a short plain name instead of a number, the head's pick and a link to its picture), (4) what the head decided for you since you last looked, each with "say 'undo' to reverse", (5) your standing "not yet known" answers, (6) the rules, (7) where things live. Dated at the top; older versions live in git history, not as new files. *Who:* the head, and only the head. *When:* at the end of every working session that changed anything, and at every merge. *Why:* problems 1, 3, 7. *Risk:* one more page if the old ones are not retired (R3). *Reversible:* yes. *Will's word:* yes, because it changes how he is told things. *What he sees:* one page that is always the latest, opened from one place.

**R2. Questions reach him one at a time in chat, as now, with three changes.** (a) Each question has a picture, the head's pick first, and a plain short name that stays the same across pages; numbers are for the records only. (b) The words recorded as "Will's verbatim" are only what he typed; when he clicks a button, the row says "clicked the button labelled X, which sends: …" (as W-045 already does). (c) A question goes on the STATUS page's list when it is created, and leaves it only when answered, retired by him, or taken by the head with a note. *Why:* problems 2, 5, 6. *Risk:* low. *Reversible:* yes. *Will's word:* (b) touches how his rulings are recorded, so yes.

**R3. Stop writing new front doors; retire the old ones without deleting them.** Recommendations only: no new MORNING, NOTE, MEMO or batch REPORT pages addressed to Will; run folders keep their RESULTS for the record. Put a one-line banner "superseded by STATUS.md, <date>" on rows 5, 6 (once P5 is answered), 9–23 and 29, or leave them untouched and say so once in STATUS.md (no file edits). Withdraw the untracked `theory/DECISIONS-20261022.md` in worktree `repo-work-741609` (row 7): that is a deletion and needs Will's word. Correct the stale header of `records/runs/20261029-rival-dynamics/RESULTS.md` line 6. *Risk:* banners touch many committed records; the no-edit option is safer. *Will's word:* yes for the withdrawal; the banners are a records question for the head.

**R4. Make the tracker agree with the list, then keep it agreeing.** Fix the five free-text statuses (#5, #39, #84, #85, #86) so they no longer name queue items that are closed; open a tracker issue for P5 and P6 with owner "will"; use a short fixed set of statuses. *Why:* problem 3. *Risk:* low. *Reversible:* yes. *Will's word:* no for the bookkeeping; yes for closing anything owned by him.

**R5. Rewrite the root README and the two old theory pages as plain front matter** pointing to STATUS.md, the theory text and the run records, with the old Canonicle material moved below a "history" heading. *Why:* problem 1. *Risk:* the old text is cited by checks (the research checker pins documents); another inventory should say which. *Will's word:* yes (it changes what the front of the project says).

**R6. One name per drawing for Will**, chosen with him once and used everywhere, with a table of old names for agents. *Why:* problem 2. *Will's word:* yes, the names are his to pick.

**R7. Tidy what he sees in the sidebar** once the organization lands: archive every worker session whose branch is merged or dropped, leave the head, rename nothing. Archiving is reversible. *Will's word:* yes (it changes his workspace).

### Question 5 answered: are claude.ai artifact pages the right home?

**For things he must find in a year: no, not as the only copy.** An artifact page lives in one claude.ai account, is private, has no copy in the repository, and can be lost, renamed or changed by a later republish without git noticing. The tracker's only copy outside claude.ai today is an export in a session's temporary folder; its date stamps are already wrong; and it is the "one current view" the working agreement relies on. The explorer has never been seen, depends on a 3 MB file that is not in git, and fetches its 3D library from the internet, so in a year it may not load even if the page still exists.

**The alternative:** keep the artifact pages as convenient windows, but make the repository the home. (a) For the explorer: merge its branch (P1), add the grid file or a one-line instruction to rebuild it, and say in STATUS.md "double-click `records/runs/20261028-3d-explorer/explorer/explorer.html` to open it in a browser" (it would still need the internet for its 3D library unless that library is copied in; the copy is an install question for Will). (b) For the tracker: at every merge, write an export of all issues into the repository (for example `records/tracker/issues.jsonl`), so the decision history survives with the code. (c) STATUS.md is a plain file; it opens in any browser or text viewer and in the claude.ai chat. *Risk:* a few MB more in git; a second copy of the tracker that can drift (mitigated by exporting only at merges and saying which is the source). *Will's word:* yes for adding the grid file and for where the tracker's lasting copy lives.

---

## 5. What I did not read

- **Read in full:** rows 1–6, 8, 9, 10–26, 29, 30; PREDICTIONS.md §0, §8 to §13 and its header; the question sections and the application notes of TC-026 and TC-027 (not their full line-by-line tables); tracker issues #1, #2, #3, #4, #5, #8, #9, #12, #48, #79 in the export, and the field list, statuses, owners and date stamps of all 103; the Hermes `README.md` and `supplement-20261029/INDEX.md`; every Will message and every question box in the 2026-10-29 exchange extract (not the long assistant replies in between); the head of the explorer's `RESULTS.md` and its section 5; the three MERGE.md headers; the W- rows' keys, and the full rows of W-015, W-041, W-043, W-045, W-049, W-051, W-058.
- **Sampled only:** the explorer's source files (sizes and the grid-loading line only); `records/runs/20261022-height-measurement/REPORT.md`, the identifiability `report.md` files and `records/runs/20261029-rival-dynamics/report.md` (first lines; they are machine or research reports, not addressed to Will); `records/runs/20261026-pictures-for-will/EVIDENCE.md` (header); `theory/CURRENT-POSITION.md` and `theory/THEORY.md` (headings and opening); `design/PROGRAM-DESIGN.md` (the D1–D7 lines).
- **Not read:** row 7 itself (untracked file in another worktree; known from row 6's description and the Hermes index); the `predictions*.md` files in the individual run folders; the batch `PLAN.md` files; every `review.md`; the 135–170 KB rival-dynamics reports; the Hermes `transcripts/` and `uncommitted/` folders; the exchanges of 2026-10-27 and 10-28 (not exported); the arkenOS record in `.arkenos/` and `.optimus/`; issue #104 (not in the export).
- **Could not see:** the tracker page itself, the explorer page, the Claude desktop sidebar. Everything about them is reasoned from the export, the branch and `git worktree list`.
- **Unverified claims in this file** are marked "(unverified)". The figure "about 12,900 lines of Lean" is quoted from the OODA memo, not counted. The count of 30 front doors depends on my definition in 1a; a stricter count (only pages that end with a list of things for Will) gives 24.
