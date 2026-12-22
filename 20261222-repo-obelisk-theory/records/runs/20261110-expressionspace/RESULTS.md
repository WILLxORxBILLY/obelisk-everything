# Results: expressionspace with the cylinder as its edge (work item 1)

work item 1 / 5, session 62d1a55c, 2026-11-10. No tracker issue (see `brief.md`). Agent-written by alpha-trion (Opus 5.5). Nothing committed. Independent review: `review.md` (starscream, pass with changes, none blocking); its five findings are applied here and in the Lean file (see "Review findings applied").

## Update after Will's rulings of 2026-11-10 (agent-written)

- **The cylinder is now his ruling** (ledger `dec-20261110-cylinder-is-invariant`), verbatim: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." It supersedes the unruled status this file was written under. `InWall`, `exprRegion` and `WallCells` encode it; `Obelisk/CylinderModel.lean` makes it the model's domain. Carrier note: the ruling is in the ledger only, not yet in `theory/APPROVALS.jsonl` or `theory/CURRENT-POSITION.md`, which still carry the older status (S45: the cylinder as an L3 normalization candidate, "It is not theory"; W-040: "not a candidate" among drawings).
- **The surface question stays open**: the ruling does not say whether the cone's surface is part of expressionspace (`InWall`) or of the project (`InWallStrict`).
- **The tent and the envelope measurement basis are archived** (`dec-20261110-kill-tent-and-envelope-measure`, `dec-20261110-archive-tent-and-envelope`), verbatim: "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature. if we can't figure out dynamics activation coordinate positioning etc then none of it matters anyway." and "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact". Every drawn-volume result below (tent, sector, sweep; never-raises and can-raise; the "Drawn volume" table, the old witnesses' role, the tools behind the table, and items 1 and 2 of "Not settled") belongs to that basis: **kept as history, not part of the model.** What stays live: the domain, departure inside the wall, and which moves keep a cell in the wall (Lean §0 to §2, plus `mvTurn_slideHalf_ne` as a fact about places).
- **His correction** (`dec-20261110-l3-unchanged-only-tent-and-envelope-basis`), verbatim: "no fuckface i said nothing about L3. i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed." L3, V, the State Law and H1 are unchanged; nothing here touches them.
- Lean statements unchanged; only the header and docstrings were revised.

## What is whose (as first written; the cylinder's status is superseded by the update above)

- **Will's, unruled:** "perhaps the excitement space is actually just a straight cylinder up from the bottom edges of the cone"; "whereas the cone interior is factspace, outside of it is expressionspace (or yes, the space where activation is observable)". Whether the cylinder stands as the edge of expressionspace is his to say.
- **Approved text used:** nothing placed inside the cone (W-016); cells may sit on the surface, cell domain height < 1 (S49, W-020).
- **No approved text supports the cylinder as the edge of the cell domain.** The only place Will called the cylinder "a chosen cutoff" is S45, where it is the first candidate normalization of the L3 gap (S45: "It is not theory"); a later ruling (W-040) lists the cylinder as "not a candidate" among the drawings. Neither says anything about where cells may sit.
- **Agent's:** every definition (`InWall`, `InWallStrict`, `exprRegion`, `WallCells`, `mkPl`), each labelled in Lean "ADDED candidate encoding, adopts nothing", and every theorem. A passing build adopts nothing.
- **Two readings of the surface are carried.** The approved text lets cells sit on the surface (`InWall`, region `exprRegion`). The surface-excluded reading (`InWallStrict`: departure strictly positive; region `exprRegionStrict = exprRegion \ cone`, with `toPoint_mem_exprRegionStrict_iff`) is **the agent's inference**: it rests on Will's phrase "the inside of the cone and indeed the surface to be the 'project'", which comes from his statements to a Gemini agent, filed in `dec-20261108-09-gemini-thread-his-statements` as NOT RULINGS, and which does not mention expressionspace; the expressionspace row is silent on the surface.

## The picture, before and after

Take a vertical slice through the axis. Before: a cell could sit anywhere on or outside the cone's slanted side, at any distance. After: a vertical wall rises from the cone's bottom edge (radius 1) to A's height, and cells sit in the wedge-shaped band between the cone's side and that wall. At the floor the band has no width (the only in-wall place is the bottom edge itself); at height `h` it is `h` wide. So **departure can never exceed height**: a cell at height 0.3 is at most 0.3 out from the cone.

**What "any company" means below.** A "never raises, any company" result is a region inclusion, `unionRule W (insert new Y) ⊆ unionRule W (insert old Y)`, for an arbitrary set `Y : Set Point` of other points: not required finite, in the wall, in the slab, outside the cone, or cells.

The surviving shape changes in one place that matters for the moves. Outside the wall, dropping a cell straight down could raise the tent's drawn region (the old witness sat at distance 2, beside a neighbour at 2.1). Inside the wall that cannot happen: the point straight below an in-wall cell on the floor is in the cone's base disc, so the dropped cell lies on the segment from the cell to the cone, already inside its own tent. Before: "straight down can raise the tent". After: "straight down never raises the tent, with any company (any set of other points), and, for a lone cell off the surface, a positive drop that keeps it a cell strictly lowers the tent's drawn volume". The sector behaves differently: dropping a cell moves it farther from A, and a neighbour just outside it (still inside the wall) holds the old place but not the new, so the sector's drawn volume can still rise.

## Results (Lean names in `theory/proofs/lean/Obelisk/Expressionspace.lean`, namespace `Obelisk.Expressionspace`)

### The domain

| Result, in plain words | Lean name |
|---|---|
| A place's point is in the region exactly when the place is an in-wall cell | `toPoint_mem_exprRegion_iff` |
| A place's point is in the strict region (region less cone) exactly when it is an in-wall cell off the surface | `toPoint_mem_exprRegionStrict_iff` |
| The region lies in the room cylinder | `exprRegion_subset_cylinder` |
| Off the cone, the region is exactly the room (cylinder less cone) below A's height | `exprRegion_diff_cone` |
| On the cone, the region is the cone's surface below A | `exprRegion_inter_cone` |
| The room's volume is 2π/3 (cited from `volume_room`, Geometry.lean) | `volume_room_cited` |
| Every cell of a `WallCells` is in the wall; every configuration lies in the region | `WallCells.inWall`, `WallCells.placesAt_subset` |

### Departure inside the wall

| Result | Lean name |
|---|---|
| Departure is at most height | `InWall.departure_le_height` |
| Departure equals height exactly on the wall (any place) | `departure_eq_height_iff` |
| At height 0 an in-wall cell has departure 0, sits on the bottom edge (axis distance 1), and its point is in the cone | `InWall.departure_eq_zero_of_height_zero`, `InWall.axisDist_eq_one_of_height_zero`, `InWall.toPoint_mem_cone_of_height_zero` |
| Relative departure is at most `h/(1-h)` | `InWall.relDep_le` |

### Which moves keep a cell in the wall

| Move | Result | Lean name |
|---|---|---|
| Slide in, any `k ∈ [0,1]` | stays in; with `k > 0` stays strictly off the surface | `mvSlide_inWall`, `mvSlide_inWallStrict` |
| Toward A | stays in exactly when `t > 0`; then stays strictly off the surface | `mvToward_inWall_iff`, `mvToward_inWallStrict` |
| Turn | in exactly when it was (both readings) | `mvTurn_inWall_iff`, `mvTurn_inWallStrict_iff` |
| Straight down | in exactly when it stays a cell, i.e. the drop is at most the departure | `mvDown_inWall_iff`, `mvDown_inWall_iff'` |
| Rise, departure held | in exactly when `h' < 1`; axis distance falls (strictly when it rises); stays strictly off the surface | `mvRise_inWall_iff`, `mvRise_axisDist_le`, `mvRise_axisDist_lt`, `mvRise_inWallStrict` |

### Drawn volume inside the wall (tent `shadowOf`, sector `Sec`, sweep `sweep`) — archived envelope basis, history only

| Move | Tent | Sector | Sweep |
|---|---|---|---|
| Slide in | never raises, any company (`mvSlide_inWall_neverRaises`, bundling MoveKinds' `mvSlide_*_neverRaises`) | same | same |
| Toward A | never raises, any company (`mvToward_inWall_neverRaises`, bundling `mvToward_*_neverRaises`) | same | same |
| Straight down | **never raises, any company** (arbitrary `Y : Set Point`, region inclusion, any drop; `mvDown_shadowOf_neverRaises_inWall`, from `mem_shadowOf_below` / `mvDown_mem_shadowOf`); **lone: strictly lowers** when the drop is positive, the lowered place is still a cell, and the cell is off the surface (`mvDown_shadowOf_lone_lt_inWall`) | **can raise** beside an in-wall neighbour at the cell's height and direction, distinct from old and new places, when `axisDist < 1` and `0 < drop < departure`; the dropped cell stays in the wall and off the surface (`mvDown_Sec_canRaise_inWall`) | never raises (`mvDown_sweep_neverRaises_inWall`, restating `mvDown_sweep_neverRaises`) |
| Turn | can raise beside a distinct in-wall cell `Q` off the surface; the moved cell `slideHalf Q` and its half turn are in-wall and off the surface (`mvTurn_shadowOf_canRaise_inWall`); the moved cell differs from `Q` before the turn (in that statement) and after it (`mvTurn_slideHalf_ne`, a separate theorem) | same (`mvTurn_Sec_canRaise_inWall`) | same (`mvTurn_sweep_canRaise_inWall`) |
| Rise, departure held | can raise beside an in-wall neighbour, for any in-wall cell **including one on the wall**, with the neighbour straight above it (`mvRise_canRaise_above`); also beside a neighbour pushed outward at the same height when `axisDist < 1` (`mvRise_canRaise_inWall`) | can raise beside an in-wall neighbour pushed outward at the same height, when `axisDist < 1` (`mvRise_canRaise_inWall`) | as tent (`mvRise_canRaise_above`, `mvRise_canRaise_inWall`) |

General tools behind the table: `canRaise_of_cover_tilt` (the separation tail of MoveKinds' `canRaise_of_tilt_lt`, with the neighbour given), `canRaise_of_tilt_lt_inWall` (the in-wall version the brief asked for: neighbour's axis distance strictly between `P.axisDist` and `min 1 ((1-h)·tanTilt Q)`, needs `P.axisDist < 1`), `canRaise_of_tilt_lt_above` (neighbour straight above, for drawings holding everything straight below a point within the wall), and their instances `{shadowOf,Sec,sweep}_canRaise_of_tilt_lt_inWall`, `{shadowOf,sweep}_canRaise_of_tilt_lt_above`.

### The old witnesses

`downPl`, `downNbPl` and `downPl'` (axis distances 2, 2.1, 2) are outside the wall: `downPl_not_inWall`, `downNbPl_not_inWall`, `downPl'_not_inWall`.

## Not settled

Items 1 and 2 concern the archived envelope basis and are history only; they are no longer open questions of the model.

1. **Sector, straight down or rise, for a cell on the wall** (`axisDist = 1`, height above 0). Both can-raise arguments here need one in-wall neighbour, distinct from the cell, whose sector holds the cell. `Sec_onWall_cover_eq` (points) and `Sec_onWall_cover_eq_place` (places) prove there is none: any in-wall point whose sector holds an on-wall point above the floor is that point. So the route is closed; whether such a move can raise the sector's drawn volume by another route (several neighbours, or no neighbour) is open.
2. **Lone straight down under the sector**, and **lone rise under tent and sector**, stay as open as in `MoveKinds` (the covering argument fails in both directions; a closed-form lone-cell gap is missing).
3. Volume of `exprRegion` itself is not computed; only the room `cylinder \ cone` is cited (2π/3), and `exprRegion_diff_cone` shows they differ only by the top disc and the cone's surface.

## Statements in the brief that turned out different

- Item (d), straight down: the brief asked to "try to settle" whether an in-wall drop can raise beside an in-wall neighbour. For the tent it is settled **in the negative for every company**, not only for the neighbour straight above (the old cell's own tent covers the dropped place). For the sector it is settled **positively** when `axisDist < 1`. For the sweep it was already "never".
- Item (d), rise: the brief's in-wall version needs `P.axisDist < 1`. For tent and sweep that hypothesis is not needed (neighbour straight above). For the sector it is needed for this route (see Not settled, 1).
- Everything else in (a)–(c) holds as stated; `departure_eq_height_iff` needs no in-wall hypothesis.

## Review findings applied (`review.md`)

1. S45 no longer listed as support for the cell domain (Lean header, this file).
2. Surface-excluded reading labelled the agent's inference, source named (NOT RULINGS); strict region `exprRegionStrict` and `toPoint_mem_exprRegionStrict_iff` added.
3. Hypotheses restored on the lone straight-down headline; "any company" defined next to the claims.
4. `mvTurn_slideHalf_ne` added: the turned cell differs from `Q`. Existing statements unchanged.
5. This file cites the review.

Added declarations: `exprRegionStrict` (def), `toPoint_mem_exprRegionStrict_iff`, `mvTurn_slideHalf_ne`. No existing theorem statement changed; docstrings and header revised.

## What this does not establish

It adopts nothing: not the cylinder as the edge of expressionspace, not a drawing, not a motion, not a law. It asserts H1 nowhere. "Can raise" statements are existence of one configuration (two cells), not a claim about typical behaviour. Company results for "never raises" are region inclusions over an arbitrary set of other points. It does not use the 2026-11-09 level motion.

## How to check

From `theory/proofs/lean/` (Lean 4.34.0, Lake 5.0.0-src+293d5d0, existing `.lake` cache; no downloads), at commit `ce12dcf22607995785521c5a3f7d67e3da3df00d` with the two new files added:

```
lake build Obelisk.Expressionspace
lake env lean check/ExpressionspaceAxioms.lean
```

Outcome on 2026-11-10 (after the review changes and the docstring update for the rulings): build exit 0, `Build completed successfully (8942 jobs).` 43 warnings, all in pre-existing modules replayed from cache (`Cells.lean` 9, `CircleSegment.lean` 5, `Interior.lean` 29); none in `Expressionspace.lean`. Tail:

```
warning: Obelisk/Cells.lean:610:70: `Set.diff_subset` has been deprecated: Use `Set.sdiff_subset` instead
✔ [8942/8942] Built Obelisk.Expressionspace (32s)
Build completed successfully (8942 jobs).
```

Axiom report: exit 0; 65 `#print axioms` lines (every declaration: 6 definitions/structures, 59 theorems/lemmas); all 65 report exactly `[propext, Classical.choice, Quot.sound]`; no `sorryAx`. Tail:

```
'Obelisk.Expressionspace.Sec_onWall_cover_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.Expressionspace.Sec_onWall_cover_eq_place' depends on axioms: [propext, Classical.choice, Quot.sound]
```

No `sorry`, `admit`, `native_decide` or `axiom` in either file (grep). Not added to `Obelisk.lean` or `reproduce.sh` (the brief forbade touching existing files); adding a `reproduce.sh` step is left to the lead.

SHA-256: `Obelisk/Expressionspace.lean` 63cfff4bb94cb2899509ac0d99d968b20c44bd14b22c8c57ac646947370bb554; `check/ExpressionspaceAxioms.lean` 94007e96e24cc9b26ed77577558f0a6b27efcfad112adde5eb9372938684415a; build log (scratchpad, not kept) 7fad22c7a6a41d8c900070c6e314f3587589eb975bb8f7d26121cb353c0a8c97; axiom output 66f122f790e9ea7852dea89be7800d9ef3f878c3b696d2ad17f9ba4b20b74bad.
