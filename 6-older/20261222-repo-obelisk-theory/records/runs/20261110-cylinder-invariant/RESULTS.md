# Results: the cylinder as an invariant of the model

Session 62d1a55c, 2026-11-10. No tracker issue (Will's rules for this work do not use the tracker). Agent-written by alpha-trion (Opus 5.5). Nothing committed. Independent review: `review.md` (starscream, pass with changes, 0 blocking, 4 non-blocking); all four applied in this file, `brief.md` and the Lean header and docstrings, with no statement changed.

## What is whose

- **Will's ruling** (ledger `dec-20261110-cylinder-is-invariant`), verbatim: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." Encoded as the domain `ModelCells`: cells whose distance from the axis is at most 1 at every moment.
- **Not decided by the ruling, kept open:** whether the cone's surface belongs to expressionspace or to the project (the module uses `InWall`, which allows the surface, because it contains the other reading; nothing is decided); whether anything other than cells is confined to the cylinder.
- **Killed by Will** (relayed by the head, verbatim): "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature. if we can't figure out dynamics activation coordinate positioning etc then none of it matters anyway." What is killed and archived is the tent and the envelope measurement basis: the drawing rules (tent, sector, sweep) and the drawn-volume results built on them. The drawn-volume results in the imported modules (SlideLaw §3–4, GatedSlide's volume and gap restatements, VersionCandidates §6, VersionReadings2's `*_can_raise` and `*_volume_le`, Expressionspace §3 and §5 onward, MoveKinds' drawing columns) belong to that killed work. They stay in their files, untouched, and nothing here builds on them.
- **Not killed: L3, V, the State Law and H1 are unchanged.** Will's correction, verbatim: "no fuckface i said nothing about L3. i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed." An earlier version of this file and of the brief listed L3 and H1 among the killed work, following the head's first relay; that was wrong and is corrected here. This module proves nothing about L3, V, the State Law or H1; that is scope, not a change to them.
- **Agent's:** every other definition (each labelled ADDED, adopts nothing) and every theorem. The laws checked are the earlier modules' candidate laws; none is adopted. A passing build adopts nothing.

## The picture, before and after

Take a vertical slice through the axis. Before the ruling, a cell could sit anywhere on or outside the cone's slanted side, at any distance from the axis: GatedSlide's witness cell sat on the floor two units out. After, a straight wall rises from the cone's bottom edge to A's height, and every cell sits between the cone's side and that wall at every moment. On the floor the only room is the bottom edge itself, so a cell on the floor is on the cone. A cell at height 0.3 is at most 0.3 out from the cone.

What the laws do to that picture: the slide moves a cell straight in toward the axis, so it can never cross the wall. Every aim step is an average of where the cell is and where it is aimed, so if the aim is inside, the cell stays inside. A cell can leave in only three ways, and each one is exhibited: it is aimed at a place outside the wall; the law says nothing about it (a cell pulled by two agents); or the law's move pushes it outward (reading E's move map `hMv`, which steps one unit away from the axis).

## Results (Lean names in `theory/proofs/lean/Obelisk/CylinderModel.lean`, namespace `Obelisk.CylinderModel`)

### 1. The domain

| In plain words | Lean name |
|---|---|
| The model's cells: `Cells` with every place within distance 1 of the axis at every moment (it is `Expressionspace.WallCells`) | `ModelCells` |
| Every model cell is inside the wall | `ModelCells.inWall` |
| Every cell's point is in `cylinder`, at every moment, present or not | `ModelCells.toPoint_mem_cylinder` |
| The configuration at every moment is in `cylinder` | `ModelCells.placesAt_subset_cylinder` |
| Any in-wall cell's point is in `cylinder` | `InWall.toPoint_mem_cylinder` |

### 2. Which laws keep cells inside

All "keeps" results: from a start with every present cell inside, every present cell is inside at every moment. They conclude for **present** cells only. A run that follows a law from an inside start is not thereby shown to be `ModelCells`, since absent labels are unconstrained by the laws and may sit anywhere. Only the constructed runs `runModel` and `tRunModel` are shown to be `ModelCells`, by parking absent labels at `SlideLaw.restCell`.

| Law | Keeps the cylinder? | Condition | Lean name |
|---|---|---|---|
| Slide (SlideLaw) | yes | none | `slide_inWall` |
| Gated slide (GatedSlide) | yes | none | `gated_inWall` |
| Target law (VersionCandidates) | yes | targets of inside cells are inside | `target_inWall` |
| Aim law, candidate (1) | yes | every aim is inside | `aim_inWall` |
| Aim law with an aim outside | **can leave** | run from `basePlace 0` aimed at a place 2 units out (`MoveKinds.downPl`, used only as a place outside the wall), rate 1: outside at moment 1 | `aim_can_leave` |
| Cone rule | yes | none | `coneRule_inWall` |
| Strength, candidate (2) | yes | none | `strength_inWall` |
| Nothing, candidate (3) | yes | none | `nothing_inWall` |
| Agents, reading (A) | yes | every present cell has exactly one mover, every agent's target inside (`agentSrc_inWall`, `cellSrc_inWall` give this from inside patterns). The one-mover hypothesis is stated at moment 0 and carried to every moment by `present_eq` and the fixed `moves` map | `agents_inWall` |
| Agents, a cell with two movers | **can leave** | a silence of the definition: the law's clause never fires on such a cell, so any path at all satisfies it | `agents_can_leave` |
| Prevailing-agent rule (labelled) | yes | every target inside | `prevail_inWall` |
| Dormant target, reading (B) | yes | every aim inside | `dormant_inWall` |
| Constraint, reading (C) | yes | none | `constraint_inWall` |
| Persuasion eligibility, reading (D), and `StaleFactspace` itself | not a motion law: they constrain no places (`StaleFactspace.transport`), so they keep the cylinder exactly when the cells under them are model cells | | (no new theorem) |
| Ranking top, reading (E) | yes | the chosen move takes inside cells to inside places | `rankTop_inWall` |
| Ranking top with `hMv` | **leaves** | for version 0 only: any present cell holding version 0 is outside one step later, from anywhere; and a run from an inside start holding version 0 | `rankTop_hMv_leaves`, `rankTop_hMv_can_leave` |

One-step facts behind the table: `slideBy_inWall` (any rate), `aimBy_inWall` (target inside, any rate), `surfPlace_inWall`, `clipBy_inWall`, `restCell_inWall`, `outPlace_not_inWall` (the outward move leaves from every cell). Generic propagation: `inWall_of_step`.

Runs exist as model cells wherever the old module had existence: `exists_slide_model_run`, `exists_gated_model_run`, `exists_target_model_run` (target rule keeping inside cells inside), `exists_rankTop_model_run` (move map keeping inside cells inside). Constructions: `runModel`, `tRunModel`, with `runPlace_inWall`, `tRunPlace_inWall`, `stepRunPlace_inWall`. Labels not present sit at `SlideLaw.restCell`, which is inside.

### 3. Witness positions

| Witness | Module | Position | Lean name |
|---|---|---|---|
| `restCell` (floor, axis distance 1) | SlideLaw | inside | `restCell_inWall` |
| `witnessPlace` (floor, axis distance 2) | GatedSlide | **outside**; its result re-proved inside from `basePlace 0` | `witnessPlace_not_inWall`, `unpersuadable_not_invariant_inWall` |
| `basePlace d` (height 1/2, axis distance 3/4) | StaleFactspace | inside | `basePlace_inWall` |
| `twoCells` | StaleFactspace | inside at every moment, as model cells | `twoCellsModel`, `twoCellsModel_toCells` |
| `wQ` (height 1/2, axis distance 3/5) | VersionCandidates | inside (also used by `cfRun`) | `wQ_inWall` |
| `cfLow`, `cfPat` | VersionReadings2 | inside | `cfLow_inWall`, `cfPat_inWall` |
| every place of `cfRun b` (two-mover witness) | VersionReadings2 | inside at every moment | `cfRun_inWall` |
| `cP` (height 1/2, axis distance 1: on the wall) | VersionReadings2 | inside | `cP_inWall` |
| every place of `cRun a b` (constraint witnesses) | VersionReadings2 | inside at every moment | `cRun_inWall` |
| `mSF` (version record over `twoCells`) | VersionReadings2 | its cells are `twoCells`, inside | `twoCellsModel` |
| `outPlace P` | VersionReadings2 | **outside** for every cell `P` | `outPlace_not_inWall` |
| `halfPl` | DepartureMeasures | inside (already proved there) | `DepartureMeasures.halfPl_inWall` |

**Belonging to the killed envelope work, not audited here:** `wT`, `wP`, `wP'`, `wAim`, `wRate`, `wStart`, `wRun`, `wSF` (VersionCandidates; they exist for `step_contrast` and `aim_can_raise`); their re-reads `oneAgentAV`, `wDist` and the uses of `wRun` in VersionReadings2 (`agent_can_raise`, `dormant_can_raise`, `rankTop_can_raise`); MoveKinds' `downPl`, `downNbPl`, `downPl'` (Expressionspace already proved all three outside: `downPl_not_inWall` etc.), `tiltNb` instances and `slideHalf`; Expressionspace's `mkPl` neighbours. `downPl` is used here only as an outside place for the counterexamples above, not for any drawn-volume claim.

### 4. Departure in the model

| In plain words | Lean name |
|---|---|
| Every model cell's departure is at most its height | `ModelCells.departure_le_height` |
| The room measure `d/h` is in `[0, 1]` | `ModelCells.relDepRoom_mem` |
| The cone measure `d/(1-h)` is in `[0, h/(1-h)]` | `ModelCells.relDepCone_mem` |
| Under the slide, a present model cell off the surface with rates in `[ε, 1)`: its height is positive, its departure stays in `(0, h]` at every moment, and tends to 0 | `slide_departure_in_model` |

## What this does not establish

It adopts nothing beyond encoding the ruling: no law, no reading of the held version, no motion. It does not decide whether the cone's surface is expressionspace or project, nor whether a law keeps cells strictly off the surface (a slide at rate 1 lands on it). It says nothing about drawn regions or drawn volumes (killed work). It also says nothing about L3, V, the State Law or H1, which are unchanged and simply outside this module's scope. It does not say the three leaving cases are wrong laws; it says that inside the model they need a condition (aims inside, one mover per cell, an inside move map), and that condition is not in the theory. Which condition, if any, the theory should carry is Will's.

## How to check

From `theory/proofs/lean/` (Lean 4.34.0, commit 293d5d0c0c3f; Lake 5.0.0-src+293d5d0; existing `.lake` cache; no downloads), repository at commit `ce12dcf22607995785521c5a3f7d67e3da3df00d` with the untracked modules present:

```
lake build Obelisk.CylinderModel
lake env lean check/CylinderModelAxioms.lean
```

Outcome on 2026-11-10 (rerun after the review changes, which touched only the header and docstrings): build exit 0, `Build completed successfully (8951 jobs).` 43 warnings, all in pre-existing modules replayed from cache (`Cells.lean` 9, `CircleSegment.lean` 5, `Interior.lean` 29); none in `CylinderModel.lean`. Tail:

```
✔ [8951/8951] Built Obelisk.CylinderModel (31s)
Build completed successfully (8951 jobs).
```

Axiom report: exit 0; 57 `#print axioms` lines, one per declaration the module adds (environment scan of the module's non-internal names: 6 definitions, 51 theorems); all 57 report exactly `[propext, Classical.choice, Quot.sound]`; no `sorryAx`. No `sorry`, `admit`, `native_decide` or `axiom` declaration in either file (grep).

Imported modules were read, not edited. `VersionReadings2.lean` was being edited by another agent during this work; the build used the version with SHA-256 a6a0b31cc540e24ca9c2a7239c6b72c38c8781164db315acafb618947d349f2e. If it changes, rebuild; names used from it: `FollowsAgents`, `SolelyMovedBy`, `FollowsPrevail`, `agentSrc`, `cellSrc`, `AgentVersions`, `cfMoves`, `cf_not_solely`, `cfLow`, `cfLow_isCell`, `cfPat`, `cfAV`, `cfRun`, `FollowsDormant`, `Engaged`, `clipBy`, `FollowsConstraint`, `cP`, `cP_isCell`, `cRun`, `wFloor`, `FollowsRankTop`, `rankTop_place_succ`, `outPlace`, `hMv`, `exists_rankTop_run`, `stepRunPlace`.

Not added to `Obelisk.lean` or `reproduce.sh` (the brief forbade touching existing files); adding a `reproduce.sh` step is left to the lead.

SHA-256: `Obelisk/CylinderModel.lean` 650aa2a29902e9714d62a9c35dadef8c2c09974ad01cca12b5570fdcd183d4d7; `check/CylinderModelAxioms.lean` 65c252c9c21e868f8592720ae5296bdc0a8629c12cb65de4b8dcef7397f03daf; build log (scratchpad, not kept) 6e1fcf289b8266655ae34dcd364274a750d4b8b8d76bebf4aa32e6c4055a566e; axiom output 99fbcdff1bc3cd9356b9b100710ce9838ac5bdbefb4dcea196ac6adf90b63ed6. Other imports: `VersionCandidates.lean` c305f24c…, `GatedSlide.lean` 1c68890d…, `SlideLaw.lean` 352ba54a…, `StaleFactspace.lean` 2cd51c05…, `Expressionspace.lean` 68a75184…, `DepartureMeasures.lean` b6bbfb63….
