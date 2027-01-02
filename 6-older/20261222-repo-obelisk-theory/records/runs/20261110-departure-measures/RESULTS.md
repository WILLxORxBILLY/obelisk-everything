# Results: both measures of "relatively departed" (work item 5)

work item 5, session 62d1a55c, 2026-11-10. No tracker issue (see `brief.md`). Agent-written by alpha-trion (Opus 5.5). Nothing committed. Independent review: `review.md` (starscream, pass with changes, none blocking); its five findings are applied here and in the Lean file (see "Review findings applied").

## Update after Will's rulings of 2026-11-10 (agent-written)

- **The cylinder is now his ruling** (`dec-20261110-cylinder-is-invariant`), verbatim: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." The room measure therefore no longer rests on an unruled idea: the room the cylinder allows at each height is part of the model. Whether the measure is useful stays his "empirical question"; neither measure is selected. (Ledger only; not yet in `theory/APPROVALS.jsonl` or `CURRENT-POSITION.md`.)
- The surface question stays open.
- Nothing here uses a drawing or a drawn volume, so nothing here belongs to the archived tent and envelope basis. L3, V, the State Law and H1 are unchanged ("L3 is L3 nothing has changed.").
- Lean statements unchanged; only the header and the `relDepRoom` docstring were revised.

## What is whose (as first written; the cylinder's status is superseded by the update above)

- **Will's:** "then it becomes a question of symmetry as to which region is relatively departed from the project"; on the two measures, "i think that's an empirical question: maybe one of those measurements explains one thing well and the other another thing well?" **Neither measure is selected.**
- **Agent's:** both measures as written and every theorem. `relDepCone` and `relDepRoom` are labelled in Lean "ADDED candidate encoding, adopts nothing". The room measure presupposes the cylinder as the edge of expressionspace, which is Will's unruled idea (work item 1); only for an in-wall cell is it the share of the wall's room the cell uses. The `relDepRoom` docstring now says so.

## The picture

At height `h`, the cone is `1 - h` wide and the room between the cone and the cylinder's wall is `h` wide. A cell `d` out from the cone can be read against either:

- **cone measure** `d / (1 - h)`: how far out, compared with the cone's own width there (this is MoveKinds' `relDep`);
- **room measure** `d / h`: what share of the available room it uses (0 on the cone, 1 at the wall).

Example. Two cells each 0.1 out, one at height 0.8, one at height 0.2. Cone measure: 0.1/0.2 = 0.5 for the high one, 0.1/0.8 = 0.125 for the low one, so the high one is "more departed". Room measure: 0.1/0.8 = 0.125 for the high one, 0.1/0.2 = 0.5 for the low one, so the low one is. Same two cells, opposite verdicts. The same flip happens for two cells both above mid-height (heights 0.9 and 0.6, each 0.1 out: cone 1.0 vs 0.25, room 0.11 vs 0.17), so mid-height is not the dividing line between agreement and disagreement.

## Results (Lean names in `theory/proofs/lean/Obelisk/DepartureMeasures.lean`, namespace `Obelisk.DepartureMeasures`)

| Result, in plain words | Lean name |
|---|---|
| The cone measure is MoveKinds' `relDep` | `relDepCone_eq_relDep` |
| The room at height `h` is `h` | `room_eq_height` |
| Room measure is `1 - (1 - r)/h` (`r` the axis distance) | `relDepRoom_eq` |
| In the wall, room measure is in `[0, 1]` (at `h = 0` the upper bound holds only by Lean's `x / 0 = 0`) | `relDepRoom_nonneg`, `relDepRoom_le_one`, `relDepRoom_mem` |
| Room measure is 1 exactly on the wall, 0 exactly on the surface (`h > 0`) | `relDepRoom_eq_one_iff`, `relDepRoom_eq_zero_iff` |
| Cone measure is 0 exactly on the surface; in the wall it is at most `h/(1-h)`, a bound attained on the wall | `relDepCone_eq_zero_iff`, `relDepCone_le`, `relDepCone_onWall` |
| At height 0 an in-wall cell has both measures 0 | `measures_at_height_zero` |
| One cell off the surface: the two numbers are equal exactly at `h = 1/2` | `measures_eq_iff` |
| Above mid-height the cone measure is larger; below it the room measure is larger | `room_lt_cone_of_gt`, `cone_lt_room_of_lt` |
| Same height: both measures order cells as departure does, and tie together | `relDepCone_lt_iff_same_height`, `relDepRoom_lt_iff_same_height`, `measures_agree_same_height` |
| Different heights: if the cone measure ranks the lower cell more departed, so does the room measure | `room_follows_cone_toward_lower` |
| Different heights: if the room measure ranks the higher cell more departed, so does the cone measure | `cone_follows_room_toward_higher` |
| So whenever they disagree strictly, the cone measure favours the higher cell and the room measure the lower one; the other disagreement is impossible | `disagreement_direction` |
| Equal positive departure at different heights: cone favours the higher cell, room the lower | `equal_departure_opposite` |
| For every pair of distinct heights in `(0, 1)` there are in-wall cells off the surface, at any one direction, that the two measures rank oppositely | `opposite_ranking_exists`, `opposite_ranking_exists_of_ne` (helper `halfPl_inWall`) |

Hypotheses worth noticing: the two-height results need only that both are cells and the lower height is above 0; they do not need the wall. Their Lean statements also carry `hdA : 0 ≤ A.departure`, which is redundant (it follows from `IsCell A` by `dep_nonneg`); the docstrings say so, and the statements were left unchanged. The room-measure bounds need the wall.

## Correction to the earlier brief

The overall brief (`NEXT-SESSION-BRIEF.md`, item 5) said the measures "order cells oppositely above and below mid-height". The phrase is ambiguous. **Read per cell**, as a statement about which of the two numbers is larger, it is true and proved: above mid-height the cone number is the larger, below it the room number is (`room_lt_cone_of_gt`, `cone_lt_room_of_lt`). **Read as a statement about ranking cells**, it is false: mid-height is not the divide between pairs ranked alike and pairs ranked oppositely. At one height the measures always agree; at two different heights they can disagree whether both cells are above, both below, or one on each side of mid-height, and when they do, the cone measure always favours the higher cell.

## Height 0

Lean defines `x / 0 = 0`, so `relDepRoom` is 0 at `h = 0` by that convention, not by geometry. Inside the wall this does no harm: an in-wall cell at height 0 sits on the cone's bottom edge with departure 0 (`InWall.departure_eq_zero_of_height_zero`, item 1), and both measures are 0 (`measures_at_height_zero`). The results that compare measures assume `h > 0`.

## Review findings applied (`review.md`)

1. The brief correction restated: true per cell for which number is larger, false for ranking cells (Lean header, this file).
2. "Unbounded as h → 1" dropped; replaced by the proved attainment `relDepCone_onWall` (on the wall the cone measure equals `h/(1-h)`).
3. `hdA` noted as redundant in the three docstrings and here; statements unchanged.
4. `relDepRoom` docstring says it presupposes the unruled cylinder and that its `h = 0` value comes from `x / 0 = 0`; `relDepRoom_le_one` docstring says the `h = 0` case holds only by that convention.
5. This file cites the review.

Added declaration: `relDepCone_onWall`. No existing theorem statement changed.

## Not settled / not established

Which measure, if either, the theory should use is Will's ("an empirical question"); nothing here selects one or tests either against anything. No drawing, motion or law is involved.

## How to check

From `theory/proofs/lean/` (Lean 4.34.0, existing `.lake` cache; no downloads), at commit `ce12dcf22607995785521c5a3f7d67e3da3df00d` with the new files added (this module imports `Obelisk.Expressionspace`):

```
lake build Obelisk.DepartureMeasures
lake env lean check/DepartureMeasuresAxioms.lean
```

Outcome on 2026-11-10 (after the review changes and the docstring update for the rulings): build exit 0; 43 warnings, all in pre-existing replayed modules (`Cells.lean` 9, `CircleSegment.lean` 5, `Interior.lean` 29), none in the new modules. Tail:

```
warning: Obelisk/Cells.lean:610:70: `Set.diff_subset` has been deprecated: Use `Set.sdiff_subset` instead
✔ [8943/8943] Built Obelisk.DepartureMeasures (5.9s)
Build completed successfully (8943 jobs).
```

Axiom report: exit 0; 27 `#print axioms` lines (every declaration: 2 definitions, 25 theorems/lemmas); all report exactly `[propext, Classical.choice, Quot.sound]`; no `sorryAx`. Tail:

```
'Obelisk.DepartureMeasures.opposite_ranking_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DepartureMeasures.opposite_ranking_exists_of_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
```

No `sorry`, `admit`, `native_decide` or `axiom` (grep). Not added to `Obelisk.lean` or `reproduce.sh` (existing files were out of bounds).

SHA-256: `Obelisk/DepartureMeasures.lean` 2dfd5d2b210015b8f83963c85506851404a6a8ece76aa22ea12e0144e472f94e; `check/DepartureMeasuresAxioms.lean` e70358bdcd6f13dbea87d61255ddf60f9ad20b95ef075bbe49b868b8e40c668a; build log (scratchpad, not kept) db40b591ce801417e56421f76cb34732796eb7fe848a1a3a3b26df5a1c9094b0; axiom output f1942570f3b741f064e4a9eea325e8e78e40c4e2515868c781263d64760a43e2.
