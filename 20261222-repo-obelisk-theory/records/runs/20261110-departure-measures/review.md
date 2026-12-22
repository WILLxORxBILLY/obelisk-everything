# Review: both measures of "relatively departed" (work item 5)

Reviewer: starscream (Sonnet 5.5), 2026-11-10, session 62d1a55c. No tracker issue (Will's rules for this work do not use it). Reviewed the uncommitted working copy on top of `ce12dcf`: `Obelisk/DepartureMeasures.lean`, `check/DepartureMeasuresAxioms.lean`, `RESULTS.md`, `brief.md`.

## Verdict: pass with changes (no blocking findings)

## What I reproduced

- `lake build Obelisk.DepartureMeasures`: success (8943 jobs); warnings only in older modules.
- `lake env lean check/DepartureMeasuresAxioms.lean`: exit 0, 26 reports, all `[propext, Classical.choice, Quot.sound]`, no `sorryAx`; every declaration in the file is listed.
- No `sorry`, `admit`, `native_decide` or `axiom`. New files only.
- Hand-checked RESULTS' two numeric examples: (0.8, 0.2, each 0.1 out) cone 0.5/0.125, room 0.125/0.5; (0.9, 0.6) cone 1.0/0.25, room 0.111/0.167. Both correct and both cells are in the wall.

## Does each statement say what is claimed?

Yes. `relDepCone` is `d/(1-h)` and equals `MoveKinds.relDep` by `rfl`; `relDepRoom` is `d/h`; both labelled "ADDED candidate encoding, adopts nothing". Neither is selected, and Will's two quotes (`dec-20261110-gradients-cone-is-project`, `dec-20261110-relative-departure-empirical`) are verbatim. Specifically:

- `measures_eq_iff` (:126) needs a cell, `0 < h`, `0 < d`, and gives equality iff `h = 1/2`. RESULTS says "one cell off the surface", correct (on the surface both are 0 at every height).
- `disagreement_direction` (:213) excludes only "cone prefers the lower, room prefers the higher". With `equal_departure_opposite` and `opposite_ranking_exists` it gives the RESULTS claim: whenever the two rank two cells strictly oppositely, cone prefers the higher. Complete for strict disagreement.
- `opposite_ranking_exists(_of_ne)` (:245, :270): for any two distinct heights in (0,1), both cells are `InWallStrict` at one direction. Checked witness construction (departure `hB/2` for both; `A` in wall because `1-hA+hB/2 ≤ 1`).
- The correction to the overall brief is mostly right: across two cells, mid-height is not the dividing line (finding 1 for the fairness caveat).
- Height 0 convention (`x/0 = 0`) is stated, and `measures_at_height_zero` handles in-wall cells. The room-measure bounds correctly need the wall; the two-height theorems correctly do not.
- No application leakage; no drawing or motion involved.

## Findings

1. **Non-blocking. The correction to the brief is stated more flatly than it should be.** RESULTS:43 ("That is **not** what is true"), Lean :40-41. The brief line (`NEXT-SESSION-BRIEF.md:50`, "order cells oppositely above and below it") is ambiguous. Read per cell, it is true and proved here: above mid-height the cone number is the larger, below it the room number is (`room_lt_cone_of_gt` :140, `cone_lt_room_of_lt` :146; RESULTS lists them). What is false is the cross-cell reading (mid-height as the divide between agreeing and disagreeing pairs), which the examples and `opposite_ranking_exists` refute. Say "false as a statement about ranking cells; true as a statement about which number is larger for one cell".
2. **Non-blocking. "Unbounded as h → 1" is not a theorem.** Lean :110-111, RESULTS:28. `relDepCone_le` only gives an upper bound `h/(1-h)`. Unboundedness needs a witness (on-wall cells reach that bound, so it is true, but not proved in this file). Either add the witness or drop the phrase.
3. **Non-blocking. A redundant hypothesis is presented as needed.** `hdA : 0 ≤ A.departure` in :175, :190, :213 follows from `hA : IsCell A` (`dep_nonneg`); RESULTS:39 lists it as an assumption. Harmless, but the hypothesis list there overstates what is needed.
4. **Non-blocking. The room measure rests on an unruled idea, and the definition's docstring says it only in passing.** :60-62. RESULTS:8 says so clearly; the Lean def docstring should also say `relDepRoom` presupposes the cylinder as the edge (Will's unruled idea, item 1) and is only the share of the wall's room for an in-wall cell. At `h = 0`, `relDepRoom_le_one` (:82-85) holds by the division convention, not geometry; stated in RESULTS:47 but not on the theorem.
5. **Non-blocking, housekeeping.** Not in `Obelisk.lean`/`reproduce.sh` (author flagged it). RESULTS says "Independent review not yet run": update.

## What I did not check

Whether either measure is empirically useful (not tested; Will calls it an empirical question); the proofs' internals beyond statements and the build; the SHA-256 lines in RESULTS; the Expressionspace module's correctness (reviewed separately in `records/runs/20261110-expressionspace/review.md`).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The uncommitted working tree over `ce12dcf`. The fixes are in `RESULTS.md` ("Review findings applied") and in `DepartureMeasures.lean`, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. The brief's correction stated too flatly | closed | `RESULTS.md` line 50 and the Lean header (line 77): the reading is true per cell, and false "as a statement about ranking cells". |
| 2. "Unbounded as h → 1" | closed | The phrase is gone from the Lean (0 hits for "unbounded"). The proved attainment `relDepCone_onWall` (line 161) is added, and it is listed in the axiom report. |
| 3. Redundant `hdA` | closed | Noted as redundant in the docstrings (lines 224 and 239) and in RESULTS. The statements are unchanged. |
| 4. Room measure presupposes the cylinder; the h = 0 case | closed | The `relDepRoom` docstring (lines 97–105) says so, with a TC-037 note. The `relDepRoom_le_one` docstring says "At `h = 0` this holds only by Lean's `x / 0 = 0`". |
| 5. Housekeeping | closed | `reproduce.sh` has the step. RESULTS cites this review. |

RECHECK: 0 open
