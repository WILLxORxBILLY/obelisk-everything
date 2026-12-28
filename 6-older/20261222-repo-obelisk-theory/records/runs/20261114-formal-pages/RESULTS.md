# Results: the formal companion pages state the current model (tracker #233)

Agent-written by an alpha-trion subagent of the head session `b7231f99`. Change record:
[TC-047](../../../theory/changes/TC-047-formal-pages-state-the-current-model.md). Branch
`worktree-agent-ac806975013cf5734`, based on `claude/head-b7231f99-20261113` at `5ad45be9`.

## Result

The eight formal companion pages (GAPS.md, ONTOLOGY.json, ONTOLOGY.md, TRACE.md, SIGNATURE.md, SYNTAX.md, REVIEW.md,
STATUS.md) now state the current model. Each opens by saying what it is and that the current model is stated in
`theory/current.md` and the approved text `theory/CURRENT-POSITION.md`; the header stacks of dated notes are gone.
Everything taken out (about 14,480 words) is kept word for word in
`theory/history/FORMAL-PAGES-history-20261114.md`, under the page and heading it came from. tracker #229's drift
check (commit `b7e0db29`, with the tent, drawing-rule and "nothing inside the cone" pictures) reports 0 hits on each of
the eight pages, down from 116 at the base; no false alarm is claimed. Counts and operations: `COUNTS.md`. Every
operation with its old and new text: `evidence/apply-log.txt`, produced by `tools/apply.py` (each old text found
exactly once, read from the base commit).

ONTOLOGY.json invariant I23's `formal` now reads `L3 W = n(gap at t′ − gap at t)`, the approved names
("L3(W) = n(gap at t′ − gap at t)."); tracker #220's extended guard (`ddb2d60e`) reports 43 formulas compared, 0
differing (before: 42 compared, 1 differing, that line).

## Assumptions

- Authority is W-105 as recorded and Will's typed direction of 2026-11-14 (ledger `dec-20261114-b7231f99-msg-9637`),
  as the head's brief reads them. No approval row was added; the approved text, the approvals, the bindings and every
  Lean file are unchanged.
- A passage counts as "history" when it recounts a ruling's earlier state or a picture that `theory/superseded-pictures.json`
  lists as ended. Where a passage also held something current (Σ-F27 and Σ-P14 inside SIGNATURE's Σ-F26 paragraph;
  `exprMoment` in Σ-F8; the Lean apex bullet in REVIEW's Item 3 notes; Σ-F29 in SIGNATURE §6), that part is restated
  on the page in the approved words.
- Headings inside moved passages were moved two levels down in the history file, and same-folder links were given the
  folder `../formalization/`; nothing else in a moved passage was changed.

## What it does not establish

- It decides nothing the approved text leaves open (TC-047, "What this does not change").
- ONTOLOGY.json keeps 18 fields marked "History: " in place (nodes, edges and invariants of the interior construction,
  the drawing-rule candidates, the content cluster edge and the withdrawn I25), because other entries reference their
  ids. Their counts (42 nodes, 54 edges, 34 invariants) and every id are unchanged.
- RULES.md, LEAN.md, THEORY.md and current.md are other jobs' files and still carry their own history lines.
- The drift check is a wording check: zero hits means no listed pattern of an ended picture stands unmarked, not that
  every sentence was read against every ruling. TRACE.md rows 12, 15, G11 and G21 and SIGNATURE.md §5 were restated
  although the check did not flag them.
- No review has been done yet; the reviewer is the head's to name (not the owner).

## Checks (run on the final tree; logs in `evidence/`)

| Command | Exit | Note |
|---|---|---|
| drift check `b7e0db29` `--pictures ... --only` (the eight pages) | 0 | 0 hits on each page (`drift-after.txt`) |
| `python3 .github/scripts/check_state_law.py` | 0 | 28 formulas compared, 0 differing (27, 0 before) |
| tracker #220's extended guard `ddb2d60e`, `--root . --report` | 0 | 43 compared, 0 differing; per page SIGNATURE 5, SYNTAX 0, ONTOLOGY.md 3, ONTOLOGY.json 9, GAPS 12 |
| `make pins` | 0 | register 392 rows {approved 206, retired 57, unapproved 129}, unchanged; `CLAIMS.jsonl` and `CLAIMS-refused.jsonl` unchanged; run index rebuilt |
| `python3 .github/scripts/claims_register.py check` | 0 | PASS; 19 refused entries, all known at the base |
| `python3 .github/scripts/check_docs.py` | 0 | PASS |
| `make check` | 2 | unit suites pass (108, and 241 with 2 skipped, after cloning `package/.venv` with `cp -cR`); `verify_repository.py` reports 34 errors, none in a file of this change; the same 34 errors are reported on an export of the base `5ad45be9` (missing ignored material in a worktree) |
| `python3 .github/scripts/check_all.py` | 1 | run twice (the second on the final pages; `evidence/check-all.log`): core-python, worlds, proofs-structure, register, register-tests, governance, state-law PASS; register/statements the known state (19 refused entries); viewer/build, docs/render, context-offline UNAVAILABLE (no node modules, no context venv; nothing installed); docs/index FAIL only because the run index records this folder's size, which the check's own log changes; `records_index.py` was rerun after that log was written and `records_index.py --check` then reports "INDEX.md up to date" |

## Round 2, after review (review-233)

Starscream's review of `2bdfaa5c` (`review.md`, copied unchanged): pass with changes, 13 findings, 1 must-fix. Main
(`6cc2c06c`) was merged first (only `records/runs/INDEX.md` conflicted, regenerated by `make pins`; main touched none of
the eight pages). Each finding is applied as the head decided; TC-047's section "After review" says what changed.

| Finding | Done |
|---|---|
| 1 (must-fix) REVIEW.md | restored: A10 withdrawn, D9 and D10 without referent, A6's containment not settled (W-029), A13 narrowed (W-020), those approvals stand as history and are not re-approved; table cells for items 3 and 4 agree with RULES.md's marks; "untouched" scoped to TC-020 |
| 2 STATUS.md | restored "The earlier blanket PROPOSED headers do not reverse the approval" |
| 3 STATUS.md, ONTOLOGY.md | circle-segment conditions restored; every proved result with its stated conditions; the well-formed-window qualifier on STATUS and in ONTOLOGY.md (walk-through, diagram edge, T1 sentence) |
| 4 GAPS.md status | counts from the "Standing" column, by script: 22 rows; 15 ruled, 1 ruled with a part reopened (G08), 2 ruled with a part ended (G11, G24), 3 answered again (G07, G14, G27), 1 approved install (G26), 1 closed without a ruling (G28) |
| 5 GAPS.md G27 | approved sentence whole with "what it does mean is not yet said" and the other open lines; his 2026-10-11 words on G27 back on the page, verbatim, under a "(history)" heading |
| 6 ONTOLOGY.json | every entry current or marked in every prose field: history 7 nodes, 13 edges, 9 invariants; current 35 nodes, 41 edges, 25 invariants; I19 and `expresses` marked; inline history clauses of current entries moved out |
| 7 ONTOLOGY.md | "interior" dropped from the constructions sentence; the edge named as the diagram draws it |
| 8 GAPS qualifiers | restored; per gap below |
| 9 SIGNATURE | Σ-F27 names `nestedIn`; Σ-P14 notes the Lean docstring is older than TC-044 (Lean not edited); Σ-F8 names `Configurations.moment` |
| 10 | W-018 for "no longer units", W-093 for "what sits at a cell" (SIGNATURE Σ-S9, SYNTAX sorts) |
| 11 TRACE row 5 | "nothing of the theory is encoded on the inside"; Interior.lean as mathematics kept from the archived construction (W-091); the inside open (W-105) |
| 12 SYNTAX | W-103's one-point exception stated |
| 13 | none needed |

**Restored in GAPS.md, per gap** (each row compared with its old entry in the history file; the test: would the row
alone make a reader think something settled, proved or approved that the old entry made conditional, open, reopened
or his to decide):

- G01: "Corresponding A" means the window's own A; the State Law's wording is unchanged, this adds the missing direction.
- G02: one of the two observations is wrong; no verdict until corrected; his "i suppose" kept.
- G03: each application declares how its measurement maps onto the scale (S28 item 3); a known L2 = 0 with L1 = 0 is consistent (Inoperative).
- G12: the sign is a direction, not an evaluation.
- G11: Ruled column and Standing say the cylinder part ended (W-092); Lean proves the cylinder construction's properties as mathematics only.
- G16: records in between remain available to applications and to the governing dynamics.
- G05: windows chain end to end; a shared end record closes one window and opens the next.
- G06: a different A means a different invocation and space; Absent means no A named; whether the named A is observed is L1's job.
- G14: Ruled column names D5 ("Unsure") before W-055; no method, unit, aggregation or formula approved; "degree of possible expression" is his explanation, not theory wording.
- G13: the theorem form (if the records are accurate, L3 equals the normalized true change).
- G04: `Time` renamed `Moment`, following his words.
- G07: the 2026-10-11 ruling named as ended by W-018 and W-093; open in his words: two cells at one point ("unclear"), cell size.
- G08: Ruled column and Standing say the containment part is reopened; "**Not settled:**" in the row; his earlier approvals stand as history; Lean's conditions.
- G09: the aggregate residual stays distinct from a single cell's departure (S26); the labelling convention is ADDED.
- G10: his remark on the angles' meaning is an open remark, not theory (O6); cross-axiom comparison deferred.
- G18: nothing needed.
- G21: no detector is supplied; persistence is each application's empirical question.
- G24: lines P1 to P3 named as history (TC-020; W-090, W-105); placeability all or nothing; compatibility falls strictly, no formula; his explanations are not theory wording.
- G25: residual volume at least 0; H1 used only in results that state it as an assumption.
- G26: nothing needed.
- G29: the quarter-turn placement is his choice.
- G28: to be reopened if he objects; the case of a switch at a moment with no record.
- G27: the approved sentences whole, with every "not yet said"; `GoalDirected` kept; by his instruction "feedback" is not used; his words logged on the page.

**Checks after round 2** (final tree; exit codes): drift check 0, 0 hits on each of the eight pages; `check_state_law.py`
0 (35 compared, 0 differing, after the merge); extended guard `ddb2d60e` 0 (50 compared, 0 differing; per file THEORY 7,
RULES 4, SIGNATURE 5, SYNTAX 0, ONTOLOGY.md 3, ONTOLOGY.json 9, GAPS 12, LEAN 3, current.md 7); `check_docs.py` 0;
`claims_register.py check` 0 (392 rows, unchanged); `make pins` 0; `make check` and `check_all.py`: see the table
below, rerun with the ignored material cloned from the root folder (`.arkenos`, `.optimus`, `package/.venv` with its
`.pth` pointed at this copy's `package/src`, `package/viewer/node_modules`, `.github/scripts/node_modules`,
`tools/context/.venv`; `cp -cR`, nothing downloaded).

| Command (round 2, final tree) | Exit | Note |
|---|---|---|
| `make check` | 0 | unit suites 108 and 259 (2 skipped) and 22 pass; `verify_repository.py` "passed: 0 errors" (the 34 errors of round 1 came from the missing ignored material) |
| `python3 .github/scripts/check_all.py` | 0 | final run: every lane PASS, register/statements the known state (19 refused entries), nothing UNAVAILABLE or skipped (`evidence/check-all.log`). The first round-2 run failed only on docs/links, docs/render-guards and docs/render, all from one link in `review.md` (the reviewer's quotation of RULES.md, a markdown link whose target is the bare name STATUS.md, which does not resolve from the run folder); that one link target is rewritten to `../../../theory/formalization/STATUS.md`, the only change to the reviewer's text; the review as delivered is kept byte for byte in `evidence/review-as-delivered.txt` (sha256 `4018f902b39a99c8f658bf5909220dd2c7d7297ad888d36d42c9b3e0560ecdee`) |

Check logs are written outside the run folder and copied in afterwards, because the run index records this folder's
size and a log written into it during `make check` puts the index out of date.

## How to check

From the repository root: `git diff 5ad45be9 -- theory/formalization` for the pages; read
`theory/history/FORMAL-PAGES-history-20261114.md` against `git show 5ad45be9:theory/formalization/<page>`; rerun
`python3 records/runs/20261114-formal-pages/tools/apply.py` on a clean checkout of this branch (it rewrites the six
script-edited pages and the history file from the base and must leave no diff; GAPS.md and STATUS.md are hand-written);
run the commands in the table.
