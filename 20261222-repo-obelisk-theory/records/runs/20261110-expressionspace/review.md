# Review: expressionspace with the cylinder as its edge (work item 1)

Reviewer: starscream (Sonnet 5.5), 2026-11-10, session 62d1a55c. No tracker issue (Will's rules for this work do not use it). Reviewed the uncommitted working copy on top of `ce12dcf`: `Obelisk/Expressionspace.lean`, `check/ExpressionspaceAxioms.lean`, `RESULTS.md`, `brief.md`.

## Verdict: pass with changes (no blocking findings)

## What I reproduced

- `lake build Obelisk.Expressionspace`: success (8942 jobs); warnings only in older modules.
- `lake env lean check/ExpressionspaceAxioms.lean`: exit 0, 62 reports, every one `[propext, Classical.choice, Quot.sound]`, no `sorryAx`. Every `def/structure/theorem/lemma` in the file appears in the report (diffed the two lists; only namespace-prefix noise for `WallCells.*`).
- No `sorry`, `admit`, `native_decide` or `axiom` in the file. No existing file modified (new files only).

## Does each statement say what the docstring/RESULTS claims?

Yes, with the wording gaps below. Points I checked on purpose:

- Definitions: `InWall = IsCell ∧ axisDist ≤ 1`, `InWallStrict` adds `0 < departure`, `exprRegion` is surface-inclusive. All four defs and `WallCells` labelled "ADDED candidate encoding, adopts nothing". Nothing is stated as adopted.
- "Never raises, any company": Lean (`mvDown_shadowOf_neverRaises_inWall`, :335) quantifies over an arbitrary `Y : Set Point` (any size, off-slab, inside the cone) and states a region inclusion, via `shadowOf_replace_covered`. So the claim is stronger than "finite in-wall company", and it is stated honestly at RESULTS:80. It holds for any drop, even one leaving the cell domain. It is a tent-only result and is labelled tent-only.
- Can-raise witnesses: every witness theorem carries `InWall O`, `toPoint O ≠ toPoint P` and `toPoint O ≠ toPoint (moved cell)` in its statement (:392-395, :519-521, :564-566, :675-686, :699-708). Neighbours are in-wall (their axis distance is bounded by `(1-r)/2`-style slack, :401-410, :538), not on the cone, at the stated height/direction. Verified by reading proofs and the successful build.
- Sector straight-down witness: hypotheses `axisDist < 1`, `0 < drop < departure` match RESULTS:56 exactly.
- Not-settled list: honest. `Sec_onWall_cover_eq` (:725) really says only that the one-neighbour route is closed; header and RESULTS say "open", not "never raises". The lone-cell open cases match MoveKinds' own "not settled" and its sweep lone-rise result (`mvRise_sweep_lone_gt`), which RESULTS correctly omits from the open list.
- Nothing tent-only is presented as general; the drawing-by-drawing table separates tent, sector, sweep.
- No application leakage; no simulation assumption.
- Surface vs strict-outside: both carried and named (`InWall`/`InWallStrict`), as RESULTS:11 says.
- Will's quotes: the five ledger rows match the quoted text verbatim ("perhaps the excitement space ...", "whereas the cone interior is factspace ...", "yeah that's right.", "the cylinder itself is a chosen cutoff"). Nothing agent-written is attributed to him.

## Findings

1. **Non-blocking. S45 is cited as "approved text used" for a different job than the one it did.** Lean :16-17, RESULTS:8, brief:9. S45 (`theory/current-source/RULINGS.jsonl` row for S45) calls the fixed cylinder "the first candidate normalization" for the L3 gap, "a chosen cutoff", "It is not theory"; and a later Will ruling (`theory/APPROVALS.jsonl` line 75) says the cylinder is "not a candidate" among the drawings. Neither is a ruling that the cylinder bounds where cells may sit. The quoted words are verbatim, but listing S45 under "approved text used" suggests support for the cell domain that it does not give. Suggest: say S45 is the only place Will called the cylinder a chosen cutoff, in the role of normalization for L3, and that it supports nothing about the cell domain.
2. **Non-blocking. The "surface is not part of expressionspace" reading is the agent's inference, and its source is not named.** Lean :18-20, RESULTS:10-11. The quoted phrase ("the inside of the cone and indeed the surface to be the 'project'") is real, but it is from Will's statements to a Gemini agent, filed in `dec-20261108-09-gemini-thread-his-statements` as "NOT RULINGS"; it never mentions expressionspace, and the expressionspace row (`dec-20261110-expressionspace-factspace-wording`) is silent on the surface. Say "the agent reads" and cite that row. Related: `exprRegion` and `toPoint_mem_exprRegion_iff` exist only for the surface-inclusive reading; the strict reading is carried for cells (`InWallStrict`) with no region counterpart. RESULTS says "carried" without that limit.
3. **Non-blocking. Headline "never raises ... strictly lowers for a lone cell" drops hypotheses.** RESULTS:16 and :56. The lone result (`mvDown_shadowOf_lone_lt_inWall`, :343) needs a positive drop (`h' < height`), a moved cell that is still a cell, and a cell off the surface (`0 < departure`). Also the "any company" meaning (arbitrary set, region inclusion) is only spelled out at :80; hoist it next to the headline.
4. **Non-blocking. Turn witnesses: "distinct" is proved only between `slideHalf Q` and `Q`.** Lean :445-452 and siblings; RESULTS:57. The turned cell's point differing from `Q` is not in the statement (it is true, because axis distances differ when `d > 0`, but not proved here). The volume inequality is the load-bearing part and is proved.
5. **Non-blocking, housekeeping.** Not in `Obelisk.lean` or `reproduce.sh` (author flagged it). RESULTS states "Independent review not yet run": update after this review.

## What I did not check

Whether the cylinder idea itself is sensible (Will's to rule); the MoveKinds/Heredity lemmas this file reuses beyond their statements and the build; the SHA-256 lines in RESULTS; whether a sector or lone-cell result outside the listed open cases could be proved by another route (no attempt).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The uncommitted working tree over `ce12dcf`. The fixes are in `RESULTS.md` ("Review findings applied") and in `Expressionspace.lean`, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. S45 cited as support | closed | `RESULTS.md` line 17: "No approved text supports the cylinder as the edge of the cell domain". The Lean header carries the same. |
| 2. Surface-excluded reading | closed | Labelled the agent's inference, with its source named (`dec-20261108-09-gemini-thread-his-statements`, NOT RULINGS). `exprRegionStrict` and `toPoint_mem_exprRegionStrict_iff` are added and listed in the axiom report. |
| 3. Headline drops hypotheses | closed | The headline states the positive drop, the cell kept a cell, and the cell off the surface. "Any company" is defined next to the claims (line 25). |
| 4. Turned cell distinct from Q | closed | `mvTurn_slideHalf_ne` (line 600) is added and listed in the axiom report. |
| 5. Housekeeping | closed | `reproduce.sh` has the step. RESULTS cites this review. |

RECHECK: 0 open
