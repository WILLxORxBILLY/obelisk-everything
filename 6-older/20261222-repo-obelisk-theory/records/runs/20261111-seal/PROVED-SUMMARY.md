# What the Lean proves, module by module, and where each stands now

tracker #133. Agent-written 2026-11-11 by Alpha Trion (Opus 5.5), a subagent of the Claude Code session `62d1a55c`. Nothing here is adopted, nothing is committed, no theory text or approval carrier was changed. This page replaces, as the current plain summary, `research/proposals/standing-2026-11-10/LEAN-MODEL-SUMMARY.md`, which covered 6 of the 25 modules outside the build root and is marked overtaken.

**Coverage.** All 52 files in `theory/proofs/lean/Obelisk/`: the 27 the build root `Obelisk.lean` imports, and the 25 it does not. Sources: `records/runs/20261110-inventory/MERGED.md` §3 and §4 and `C-lean.md`, `records/runs/20261111-seal/AGENDA.md` (its "True by construction" list), and each module's results and review files under `records/runs/`. I did not rebuild anything for this page (another agent is building in this tree); the build and axiom facts below are the ones those run folders record.

## The picture first

Take the cone as it is: A at the top, unit height, sides at 45°, volume π/3. Take one fixed place just outside it, at half height, three quarters of a unit from the axis.

*Before the rulings of 2026-11-10 and 11.* Much of the Lean asked how that place *moves* (slides in, turns, drops), how much of the inside it "sees" through an angle measured from A, and how a region drawn down from it (the tent) changes in volume. Those were the questions most theorems answered.

*After.* The place does not move (a cell is a fixed place, and one fixed spot like a pixel). The angle measured from A means nothing. The drawn regions are archived. There is no cylinder around the cone. What is left is: the cone's own shape and volumes, facts about one place against the cone (how far beyond the surface it sits, and that this is never more than its height), the bookkeeping of what versions of the facts each place holds and who persuades whom, and the first pieces of a field that the inside of the cone gives off and fixed places respond to. The surviving shape is the same cone in every case; what changed is which questions about it still mean anything.

**The rulings used** (Will's words in `theory/APPROVALS.jsonl`): the tent and drawn volumes archived (W-085 to W-087; L3 untouched, "L3 is L3 nothing has changed"); things may sit inside the cone (W-089); a cell is a fixed place (W-090); the angle test from A out (W-091); "No cylinder. No need for it" (W-092); a cell is one fixed spot like a pixel, expression is what sits in the space (W-093); L3 held, and the residual space, the density line and "approached but never reached" left as they are (W-087, W-094). Change records TC-032 to TC-038.

## Counts

| Group | Build root | Outside the root | Total |
|---|---|---|---|
| (a) Stands on the current model | 5 | 10 | **15** |
| (b) Rests on a basis since ruled out | 19 | 13 | **32** |
| (c) True by construction, or plain mathematics | 3 | 2 | **5** |
| | 27 | 25 | **52** |

How a module was placed: by what it was built to show. Many modules are mixed; the mixed part is named in its entry. "Stands" means nothing in it uses a ruled-out basis for its main results, not that it is adopted: every module outside the root is a candidate encoding that adopts nothing, and no law of how expression changes at a place is approved. Within group (a), several individual theorems are true by construction; they are flagged so they are not counted as findings.

---

## (a) Stands on the current model: 15

### In the build root (5)

- **`StateLaw`.** Encodes the approved State Law: over a window, the reading of L3 exists exactly when the State Law's conditions hold, and exactly one outcome applies (`exactly_one`, `L3_eq_some_iff`). Assumes L3 is a bare number over a window, as the approved text has it. Stands; L3 itself is held, and nothing here gives it a new meaning.
- **`Geometry`.** The cone: places, A at the top, height and direction, how far a place sits beyond the surface (never negative outside), volumes π/3 for the cone, π for the cylinder, 2π/3 for the room between (`volume_cone`, `volume_cylinder`). Stands. The cylinder is kept here as a definition only, with a note that it is not part of the model (W-092).
- **`Residual`.** The residual volume formula and `residualVolume_le_room`. The second takes the old cylinder as an assumption. Stands, because the residual space is left as it is (W-094); the cylinder assumption is labelled as W-088's, superseded.
- **`Model`.** Worked examples of the State Law's outcomes, and that the cone's top angle is a right angle (`apex_right_angle`). Stands.
- **`Consequences`.** That the gap changes by at most the volume the state space gained plus the volume it lost (`gap_change_le`), and that each horizontal slice of the room has the area of a slice of a half ball (`room_slice_eq_hemisphere_slice`). Stands, except its last part (E7d, the cone is its own dual under the pairing from A), which rests on the angle test.

### Outside the build root (10)

- **`RightAngleLaw`.** For a point on or outside the cone, the straight-down line and the straight-across line both reach the cone exactly when the point lies within radius 1 of the axis (`law_iff_cylinder`); and such a point is never further beyond the surface than its height (`departure_le_height_of_law`). Assumes the agent's encoding of his statement of the law (a statement, not a ruling). Stands; so W-092's "no cylinder" loses nothing, since the law, if made a rule, gives the same region. `arms_equal` is true by construction (it is the 45° slope).
- **`FixedCells`.** Encodes "a cell is a fixed place": one place per label, the same at every moment; then the arrangement changes only when a cell appears or ceases, and no fixed cell draws in, tilts or turns (`not_drewIn`, `not_turned`). Its "cannot hold" theorems show the slide, the gate, the aim and the other motion laws allow only trivial histories on fixed places. Stands, except two parts that use the angle test (`iotaE_mono_present`, the admission results). Reviewed, pass with changes.
- **`ConeField`.** The inside of the cone as weighted points that give off a field; fields from several points add (`kernelGen_append`); a fixed place responding to the field has a history fixed by its start and the field there (`response_local`, by construction); coupled runs where the places act back on the inside exist and are unique. Also a translation between moving and fixed descriptions (`followsStep_iff_occ`, a re-indexing that keeps labels). Stands, except its pairing field and "the outside sees only the resultant", which rest on the angle test.
- **`TwoPartState`.** A place with one dial cannot be "highly excited and still not update its priors" (`one_part_excited_updates`, true almost by definition); a place with a fast part and a slow part behind a gate can (`excited_without_updating`). A field that falls off with separation tells apart two insides a straight-line field cannot (`same_wsum_different_fields`). If the outside never acts back, look-alike insides give identical outside histories (`oneWay_lookalike_same_history`, the general result). Assumes the gate is given from outside. Stands. Reviewed, pass with changes.
- **`InteriorDynamics`.** With the door between inside and outside shut, the inside and its field never change (`doorShut_field_const`); with it open, they can (`doorOpen_field_moves`, a witness). A weak enough loop settles to one state and returns to it after a push (`weakLoop_converges`, a contraction argument). Assumes no outside input and toy scalar examples for lock-in and dormancy. Stands; A and the cone untouched by construction (`A_untouched`, `cone_untouched`), and `memoryless_no_dormancy` unfolds a definition. No law of interior dynamics exists for it to test.
- **`PixelNodes`.** Grouping pixels into nodes: a linear law at every pixel gives the same law for node sums and node means (`sum_commutes`, `mean_commutes`); a majority, threshold or maximum grouping has no law of its own (`majority_no_node_law`). Assumes the same law at every scale. Stands; nothing yet joins neighbouring pixels. `trivial_follows_iff` and the `*_id` lemmas are true by construction.
- **`PersuasionCoupling`.** A cell that cannot be persuaded never persuades; a change of version needs two persuadable cells; the loop needs both (`persuasive_must_be_persuadable`, `change_needs_two_persuadable`, `loop_needs_both`). Under "adopt the persuader's version" no new version enters and split groups stay split. Assumes persuadability given from outside. Stands, except the join with the gated slide (`joint_places_independent`), which moves cells.
- **`OutsideComplexity`.** Persuasion events among outside cells give different outcomes in different orders (`T4_order_contrast`, `outside_order_dependent_realized`); adding facts on the inside gives the same outcome in any order (`accum_perm`). Assumes the agent's measures of complexity (the theory defines none). Stands; it says "reading each other" differs from "not reading", which is not yet outside against inside.
- **`StaleFactspace`.** Each cell holds the version of the facts it last took up; never persuaded, it keeps it for ever and its staleness grows without bound (`staleness_unbounded_of_never_persuaded`); persuasion is needed but not enough. Written on the old moving-cell structure, but its transport lemmas show the content does not depend on places. Stands; several results follow straight from the definition, and its axiom report does not yet cover every declaration. *Note 2026-11-11 (agent-written, seal, tracker #140):* its axiom report has since been completed (74 prints, one per constant of the module; `records/runs/20261111-seal/LEAN-RECORDS-RESULTS.md`).
- **`CandidateLawFacts`.** One-step facts of the 2026-11-09 candidate law on fixed sites of a ring: persuadability stays between 0 and 1, the product gate is zero if either side is zero, fatigue stays bounded, trajectories exist and are unique (`piStep_mem_Icc`, `productGate_zero_left`, `fatigue_bounded`). Stands, since it moves nothing; but the law is the agent's and its update order is Gemini-written, not Will's, and its axiom report covers about 89 of about 134 declarations. *Note 2026-11-11 (agent-written, seal, tracker #140):* the report has since been completed (329 prints, one per constant, except three private match auxiliaries that cannot be named; `records/runs/20261111-seal/LEAN-RECORDS-RESULTS.md`).

## (b) Rests on a basis since ruled out: 32

### In the build root (19)

- **`Interior`.** The pairing measured from A, "opposes", the dual interior and the share of the inside a cell carves out, plus drawn regions from §10 on. Rests on the angle test (W-091) and the drawings (W-085 to W-087).
- **`CircleSegment`.** Areas of circle segments, used to compute one cell's share of the inside. The integrals are plain mathematics; their use is the angle test.
- **`Lipschitz`.** The share as a function of relative departure changes no faster than a fixed rate. Rests on the angle test.
- **`RelDeparture`.** The share equals a fixed function of departure over the room left at that height. Rests on the angle test.
- **`RelDepartureRecovery`.** That function can be inverted: the share gives back the relative departure. Rests on the angle test.
- **`Arrangement`.** The share carved by two cells, same direction or opposite. Rests on the angle test.
- **`Boundary`.** The share at the top tends to one half. Rests on the angle test.
- **`DiminishingReturns`.** The share only grows as cells are added, and by less each time (`iotaE_submodular`). Rests on the angle test.
- **`FiniteSandwich`.** Bounds on the share of finitely many cells. Rests on the angle test.
- **`Cells`.** The cell structure lets a cell's place change between moments, against W-090; its theorems restate the share and the drawn gaps. Rests on moving cells, the angle test and the drawings. Fixed cells are a special case, so its definitions still apply to them.
- **`CellRules`.** Rules for drawn regions (union rules, sector, hull, shadow). Rests on the drawings. Its distance from A is only a quantity, meaning nothing (Will's word that measures from A stay as quantities only).
- **`WeekFacts`.** Facts about the tent, the sector and the sweep. Rests on the drawings and the angle test.
- **`NeverRaisesInstances`.** Which moves never raise the drawn volume. Rests on the drawings and on moving cells.
- **`Heredity`.** Drawn regions under adding a covered cell. Rests on the drawings.
- **`CellAdmissibility`.** Where a cell may sit, and never-raises restated for cells. The domains (on or outside the cone, below A) survive; the rest rests on the drawings and on moving cells.
- **`Wedges`.** The wedge a drawn region spans. Rests on the drawings (and so the later link rules and tests built on wedges go with it).
- **`Attraction`.** The pull law of 2026-10 on drawn regions, walls via the pairing. Rests on the drawings, the angle test and moving cells.
- **`ReachInSweep`.** The straight-down reach lies in the sweep. Rests on the drawings.
- **`ConeDynamics`.** The 2026-11-09 level motion of cells, wedge links and a ring example. Rests on moving cells, the tent (`tentGap_adds`) and the angle test (`interiorShare_eq_iotaE`), and lets height go below 0. One-point geometry (where the nearest surface point lies, `Cell.setpoint_on_generatrix`) and the per-cell relaxation arithmetic would survive. It has no independent review on record, and whether it stays in the build root is Will's question. *Note 2026-11-11 (agent-written, seal, tracker #140):* its first independent review is `records/runs/20261111-seal/CONEDYNAMICS-REVIEW.md` (pass with changes, 9 findings), and dated comment notes from it are now in the module; whether it stays in the build root is still Will's question.

### Outside the build root (13)

- **`SlideLaw`.** The inward slide as a law on moving cells: a cell's distance beyond the surface never reaches zero while its rates stay below 1, and tends to zero if they stay above some amount; the drawn region only shrinks. Rests on moving cells and the drawings. On fixed places it holds only trivially (`FixedCells`).
- **`GatedSlide`.** The slide gated by persuadability. Rests on moving cells; only its persuadability record (stays between 0 and 1, `pi_mem`) survives.
- **`VersionCandidates`.** What a held version decides for a cell (a target, a strength, nothing). Rests on moving cells and, for drawn volume, the drawings.
- **`VersionReadings2`.** Further readings (agents' targets, dormant targets, floors, ranking). Rests on moving cells; one part stands: under bounded confidence no new version enters and groups far apart never merge (`held_from` and neighbours).
- **`MoveKinds`.** Five one-cell moves and what each does to departure, height and the drawn volume. Rests on moving cells and the drawings; true as facts about maps of places, and `IsCell` and relative departure survive as definitions.
- **`LevelMotionFacts`.** The level motion takes a cell below height 0 and out of the space. Rests on moving cells, the angle test and the drawings; its axiom report is incomplete. *Note 2026-11-11 (agent-written, seal, tracker #140):* the report has since been completed (137 prints; `records/runs/20261111-seal/LEAN-RECORDS-RESULTS.md`).
- **`CylinderModel`.** The cylinder as the model's edge (W-088, replaced by W-092), and which laws keep moving cells inside it. Rests on the cylinder as a rule and on moving cells. Its bound (beyond the surface by at most the height) still holds as mathematics, and is now proved without the cylinder in `RightAngleLaw`.
- **`Expressionspace`.** The cylinder as the edge of expressionspace, moves inside it, drawn volume inside it. Rests on the cylinder as a rule (W-092), moving cells and the drawings; the bound `InWall.departure_le_height` holds as mathematics. Its axiom report is incomplete. *Note 2026-11-11 (agent-written, seal, tracker #140):* the report has since been completed (89 prints; `records/runs/20261111-seal/LEAN-RECORDS-RESULTS.md`).
- **`InsideToOutside`.** Facts inside the cone exclude places outside through the pairing from A. Rests on the angle test.
- **`ContentLink`.** Content as a weight on facts, read through the pairing; 75 of 98 declarations rest on it. Rests on the angle test.
- **`FactSaturation`.** The answer to "eventually no more room": the admitted region only shrinks and excluded room adds to at most 2π/3. Rests on the angle test; only `volume_cone_diff_countable` (countably many facts take no volume) stands as plain mathematics. His question has no answer without the angle test yet.
- **`InsideInfluence`.** Three potentials on one place (all zero exactly on the surface: shape facts that stand) and the slide as their steepest descent. The descent and "the edges never meet" rest on moving cells.
- **`WedgeLorentz`.** Wedges, a Lorentz-type form and "Theorem C". Rests on the drawings and the angle test; two shape facts (`sep_sq_eq_departure`, `tan_half_halfWidth`) stand.

## (c) True by construction, or plain mathematics: 5

- **`Core`** (root). The approved spaces, agents and dynamics as definitions; its two theorems unfold them (`space_injective`, `stateless_of_unexpressed`). Touches nothing ruled out.
- **`Coverage`** (root). One theorem: if an on/off status changes only finitely often before a moment, some window ends at that moment with the status steady throughout it (`window_cover`). Plain mathematics.
- **`Aperture`** (root). A round cone is its own dual exactly when its slope is 1 (`aperture_selfDual_iff`). Plain mathematics; its old use in the theory was the angle test.
- **`DepartureMeasures`** (outside). Two ways of saying "relatively departed", against the cone's width and against the room: equal at mid-height, and whenever they rank two places differently the first calls the higher one more departed (`disagreement_direction`). Plain facts about two formulas; by the inclusion bar neither is part of the model, and the room measure leans on the old cylinder.
- **`SignalNoise`** (outside). A signal that is the same whatever the sender's state tells the receiver nothing (`const_channel_no_information`), and leaves its held version independent of the sender (`held_indep_of_sender`). Its own header says several results unpack the agent's definition. The exhibit where noise moves a cell (`noise_excites_opens_moves`) rests on moving cells.

---

## What this does not establish

- That anything above is adopted. Nothing is. No law of how expression changes at a fixed place exists in the Lean, nothing couples neighbouring places, and no field form is chosen.
- That group (a) results are about Will's model in his sense. They are consistent with the current rulings; whether, for example, the right-angle law is a rule of the model, or whether expression flows between places or changes where it is, is still open.
- A fresh build. I did not run `lake`. The run folders record successful builds and axiom reports naming only `propext`, `Classical.choice` and `Quot.sound`; four reports (`CandidateLawFacts`, `LevelMotionFacts`, `StaleFactspace`, `Expressionspace`) do not cover every declaration, and `.github/scripts/check_proofs.py` fails with 105 errors, all about the out-of-root modules' bookkeeping (AGENDA item 1). *Note 2026-11-11 (agent-written, seal, tracker #140):* all four reports are now complete and `check_proofs.py` exits 0 (`records/runs/20261111-seal/LEAN-RECORDS-RESULTS.md`); after the ConeDynamics comment notes of tracker #140 it was re-run and still exits 0. `lake build` (root) and `check/ConeDynamicsAxioms.lean` were re-run then too: exit 0, only the three standard axioms.
- The placing of mixed modules is a judgement; each mixed part is named so it can be re-sorted.

## Stale encodings flagged (no change made)

- `Obelisk.Cells`, in the build root, still lets a cell's place change between moments (against W-090). Results quantified over all `Cells` still apply to fixed ones.
- `ConeDynamics` is in the build root, moves cells, contains a tent lemma and an angle-test lemma, and has no independent review on record. *Note 2026-11-11 (agent-written, seal, tracker #140):* it now has one, `records/runs/20261111-seal/CONEDYNAMICS-REVIEW.md`; it is still in the build root, still moves cells and still contains those two lemmas (its code is unchanged).
- `CylinderModel.ModelCells` and `FixedModelCells` carry the cylinder bound as a field; under W-092 it is an assumption, not a rule. Notes say so in those files and, from today, in `PersuasionCoupling`, `OutsideComplexity` and `SignalNoise`.

## How to check

Each entry names its module and key theorems; the theorem statements are in `theory/proofs/lean/Obelisk/<Module>.lean`, the axiom reports in `theory/proofs/lean/check/<Module>Axioms.lean`, and the per-module statuses in `records/runs/20261110-inventory/C-lean.md` (modules up to 2026-11-10) and in `records/runs/20261111-{two-part-state,interior-dynamics,pixel-nodes}/lean-RESULTS.md` and `records/runs/20261110-inventory/right-angle-RESULTS.md` (the newer four). To rebuild, from `theory/proofs/lean`: `lake build Obelisk` and `lake build Obelisk.<Module>` for each out-of-root module, then `lake env lean check/<Module>Axioms.lean`. Do not run `theory/proofs/reproduce.sh` as it stands: it calls `lake exe cache get`, a download. *Note 2026-11-11 (agent-written, seal, tracker #140):* `reproduce.sh` no longer downloads by default: `lake exe cache get` runs only when `OBELISK_FETCH_CACHE=1` (`records/runs/20261111-seal/LEAN-RECORDS-RESULTS.md`).
