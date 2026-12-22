# Review: factspace-version research, Lean strand

Reviewer: Starscream (independent; did not write the work). 2026-11-10. No tracker issue, per the brief.
Reviewed: uncommitted working-tree state of `theory/proofs/lean/Obelisk/VersionCandidates.lean`,
`check/VersionCandidatesAxioms.lean`, `lean-comparison.md` (with imports `StaleFactspace.lean`, `SlideLaw.lean`,
also uncommitted). Nothing here is committed, so I could not name a commit.

## Verdict: pass with changes

Every theorem says what its docstring and the header say; I found no false or weakened statement. The changes are
wording: one unconditional sentence that overreaches, one flag that is missing where it matters, and a few
conditions dropped from the summary table. None is blocking.

## Reproduced

- `lake build Obelisk.VersionCandidates`: Build completed successfully (8945 jobs). Warnings are in dependencies only.
- `lake env lean check/VersionCandidatesAxioms.lean`: 108 declarations, all report exactly `propext, Classical.choice, Quot.sound`.
- `grep sorry|admit|axiom |native_decide` on the module: nothing.
- Quotes: turn 8 (TRANSCRIPT.md:604) and the ledger row `dec-20261110-factspace-version-research-it`
  ("i dont know this is a research question so lets research it") are verbatim in the Lean header and in `lean-comparison.md`.
  Nothing is presented as adopted or as Will's choice; he is quoted as calling turn 8 a hypothesis. No claim about
  persuasion, activation or coupling is made (explicitly excluded in both files).

## What I checked and found sound

- **Collapse theorems.** `followsTarget_coneRule_iff`, `coneRule_same_next`, `coneRule_same_future`,
  `nothing_same_future`, `followsTarget_versionBlind_iff` quantify over an arbitrary `S : StaleFactspace C V`; no
  staleness hypothesis, so they cover every version record. Hypotheses actually needed (same place, same rate
  sequence, both present at 0) are stated in the docstrings. Note they are close to definitional: `coneRule` ignores
  its version argument by construction, so the real content is `aimBy_surfPlace` (the aim step toward the straight-in
  point is exactly `slideBy`, proved at every rate including out-of-range).
- **`aimBy` and the (1−r) gaps.** `aimStep` is the prover's choice and is labelled so (header section (1), "agent's
  choice, §0"). `aimBy_height_gap`, `aimBy_departure_gap` are exact. `aimBy_angle_gap` is stated on
  `(T.direction - dir).toReal` and proved including the `±π` range side conditions, so the short-way-round claim holds as
  stated. `aimBy_isCell`, `aimBy_one`, `aimBy_zero` are as claimed.
- **`never_persuaded_converges`**: rates in `[ε,1]`, ε>0, never persuaded, held version fixed at its start value
  (`held_eq_start_of_never_persuaded`); all three gaps contract. As claimed.
- **`strength_*`**: hypotheses match the docstrings. `same_limit` needs f in `[ε,1]`; `lag` needs f antitone in `[0,1]`,
  `l` at least as stale as `l'` at every moment, equal start departure; `lag_strict_one` needs equal positive start
  departure and strictly smaller rate; `stalls` needs f=0 beyond B, quiet from m, stale ≥ B at m;
  `stalls_forever` needs f in `[0,1)`, never persuaded, cur unbounded, positive start departure. All as stated.
- **`aim_can_raise`** (VersionCandidates.lean:~930). Checked: both cells are genuine cells (`wQ_isCell`, `wP_isCell`, `wP'_isCell`);
  distinct at moments 0 and 1; every target is a cell on the surface (`wAim_departure`); companion has rate 0 so it holds
  still, and is current (`held true 0 = cur 0`); the moving cell is never persuaded and has staleness 1 at 0. The three
  drawings are covered by `drawing_raise` (cases tent, sector, sweep). The contrast `step_contrast` / last conjunct is
  the same place (`wP`), same rate (`wRate false 0 = 1/2`), same companion, target `wAim (cur 0) false = surfPlace wP`, and
  is the no-raise statement. It is a one-step counterfactual at moment 0, not a second run; the docstring says "would not
  have risen" and that is what is proved.

## Findings

1. **Not blocking. Unconditional "no stale cell moves outward" overreaches.**
   `lean-comparison.md` ("In one line … In no encoded candidate does a stale cell move outward") and the Lean header
   ("no candidate here lets a stale cell move outward", ~line 96) are stated without condition. The theorem behind it,
   `aimBy_departure_le` (VersionCandidates.lean:~127), needs the target on the surface (`T.departure = 0`) and says nothing
   about staleness. `FollowsAim`/`exists_target_run` allow any cell-valued target, and toward a target with positive
   departure the departure of a nearer cell rises (`aimBy_departure`). Reword to "toward surface targets, departure never
   rises, for any cell".
2. **Not blocking. Aim map on the cell's label needs Will, and is only half flagged.** `lean-comparison.md` "What this
   does not establish" notes that the encoding attaches the aim map to the label, "a choice, not a ruling", citing theory
   line 35. CURRENT-POSITION:35 says an agent moves cells toward a target pattern and is not a cell; cells carry no
   target. Candidate (1) (`TargetRule`, `aimRule`, `FollowsAim`) gives a cell a target through its held version. That is in
   tension with line 35 and should be stated as "needs Will before (1) is read as a candidate for the theory", not only
   as a choice. The Lean header does not flag it at all; add one line there, next to "(1) TARGET".
3. **Not blocking. `aim_can_raise` shows existence under a witness aim map the prover built; "the held version decides
   whether the drawn volume can rise" (header, comparison.md) is true of that map only.** `wAim` sends version 0 to the
   far side by hand. What is proved is: some aim map makes (1) raise, and the cone-only rule never does. Say "can" not
   "decides", and say it is one step, with one companion, at a hand-picked rate 1/2.
4. **Not blocking. Antipodal tie-break.** `wT` is at direction exactly π from `wP`, where "the short way round" is a
   convention (`toReal π = π`, so a counter-clockwise quarter turn). The wedge-apart conclusion is symmetric so the witness
   survives either choice, but the docstring should say the witness sits on the tie.
5. **Not blocking. Summary table drops conditions.** (2) "stops short for good: yes if f reaches 0" holds only for a
   never-persuaded cell, f<1, cur unbounded, positive start departure (`strength_stalls_forever`); a persuaded stale cell
   is not covered. (2) "staler is slower" is `strength_lag` (f antitone, equal start departure, staleness ordered at all
   moments). (1) "no" for stalling is only with rates bounded below. Add the conditions or point to the theorem.
6. **Not blocking. "Stale" vs "current" is carried by `held`/`cur` only through hypotheses.** `aim_split` and `aim_lands`
   do not mention staleness; they concern whatever version a cell holds. Fine, but the picture in comparison.md ("stale one
   settles in the wrong place") rests on `stale_lands_elsewhere` and `never_persuaded_converges`, both of which take
   the target difference as a hypothesis (`hne`) rather than deriving it.

## Summary table vs theorems

Matches the theorems named in each cell, apart from the dropped conditions in finding 5 and the unconditional wording in
finding 1. No row claims something with no theorem behind it. The "Lean" column's theorem names all exist in the file.

## Not checked

- `RESULTS.md`, `lenses.md`, `prior-art.md` (not in my list; prior-art citations not verified against sources).
- The content of `StaleFactspace.lean` and `SlideLaw.lean` beyond headers, the definitions of `FollowsSlide`/`Drawing`
  and the theorems used (I rely on their builds going through; I did not rebuild or audit their axiom reports).
- Whether `shadowOf`, `Sec`, `sweep` are the right drawings of Obelisk's region (taken from SlideLaw as given).
- The SHA-256 receipts in `lean-comparison.md`.
- Whether the three candidates are the right list: that is the head's and Will's.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The uncommitted working tree over `ce12dcf`. The fixes are in `lean-comparison.md` ("findings 1 to 6 applied on 2026-11-10") and in the `VersionCandidates.lean` header and docstrings, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. "No stale cell moves outward" | closed | Now "Toward surface targets no cell moves outward under any encoded candidate" (`lean-comparison.md` line 162, Lean line 110). |
| 2. Aim map on the label needs Will | closed | "Needs Will before (1) is read as a candidate for the theory" appears in `lean-comparison.md` (line 61) and in the Lean header (line 82). |
| 3. "decides" | closed | Now "proved, by one hand-built witness. One step, one companion, a hand-picked rate 1/2". |
| 4. Antipodal tie | closed | The Lean docstring (around line 811) says the witness sits at exactly π. |
| 5. Summary table drops conditions | closed | The table rows give the never-persuaded, `f` in [0, 1) and unbounded-factspace conditions, and name the theorems. |
| 6. Target difference is a hypothesis | closed | `lean-comparison.md` line 93 names `hT` and `hne` as hypotheses. |

RECHECK: 0 open
