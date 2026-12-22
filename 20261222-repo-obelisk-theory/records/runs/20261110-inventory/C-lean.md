# C. Inventory sweep: the Lean

Agent-written, 2026-11-10, by a read-only sweeper for the Claude Code session `62d1a55c`, under `records/runs/20261110-inventory/brief.md`. No tracker issue (the brief says so). Nothing in the repository was edited except this file; no git writes; `lake` was not run and nothing was downloaded. Every sentence outside quotation marks is the agent's.

**Scope.** In `theory/proofs/lean/Obelisk/`: the 25 modules changed on or after 2026-11-09 (ConeDynamics, WedgeLorentz, LevelMotionFacts, CandidateLawFacts, SlideLaw, GatedSlide, VersionCandidates, VersionReadings2, CylinderModel, DepartureMeasures, SignalNoise, InsideInfluence, PersuasionCoupling, Geometry, Cells, MoveKinds, Expressionspace, CellAdmissibility, StaleFactspace, OutsideComplexity, InsideToOutside, FactSaturation, ContentLink, FixedCells, ConeField), and every module in the build root `theory/proofs/lean/Obelisk.lean`.

**Method.** I read each module's header and results docstring, its declaration list, the imports of every module, and the cited statements (the "cannot hold" theorems of `FixedCells` §6, the translation theorems of `ConeField` §4, the cylinder definitions of `Geometry`, `Expressionspace` and `CylinderModel`). I grepped every module for `sorry` and for `axiom` declarations: none. I did **not** rebuild. "No sorry and only the standard axioms" rests on the run folders' build records (each new module has `check/<Module>Axioms.lean`; e.g. `records/runs/20261110-fixed-cells/lean-RESULTS.md:106-108`, `records/runs/20261110-cone-field/lean-RESULTS.md:47-49`, `research/proposals/standing-2026-11-10/LEAN-MODEL-SUMMARY.md` line 5) and on the independent reviews where they exist. The working-tree edits to Geometry, Cells, MoveKinds and CellAdmissibility are comment-only (11 lines, W-016 citations replaced; `git diff --stat`).

**Whose words.** "Will typed" = quoted from `theory/APPROVALS.jsonl` or the ledger `research/history/decisions.jsonl` (the ledger marks them "agent-recorded from the live session; not machine-checked"). "Gemini-thread, Will's" = his turns in `research/handoffs/gemini-thread-20261109/TRANSCRIPT.md`, which he called hypotheses or beliefs. "Gemini-written" = the other party's text in that thread. "Agent-written" = every Lean definition, docstring, law and theorem: all are labelled in their own files "ADDED candidate encoding, adopts nothing".

## 0. The bases, and the rulings that remove them

| Basis | Ruling (Will typed, verbatim) | Lean objects that carry it |
|---|---|---|
| The tent, drawings, drawn region, drawn volume ("the envelope measurement basis") | W-085: "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature." W-086: "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact". W-087: "i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed." | `shadowOf` (tent), `Sec` (sector), `sweep`, the hull, `drawn`, `gapOf`, `unionRule`, `unionGap`, `wedge`/`WedgesApart` (the reach of a drawn region), `SlideLaw.Drawing` |
| The angle test from A | Ledger `dec-20261110-angle-test-from-a-out` (not yet applied to the text): "the angle test from A has no meaning. it does not belong in the theory." | `Interior.pair`, `fromA`, `Opp`, `exprInterior`, `irv`, `iotaE`, `Cdir`, `dual`/`dualIn`, `TiltDom`, `lpair`/`lform` (WedgeLorentz), `InsideToOutside.factDual`, `ContentLink.field`, `ConeField.pairGen`/`pairKernel`. The ledger row's own open work names "Interior, the interior residual, ContentLink, ConeField's pairing generator". |
| Cells that move | W-090: "yes, cell is "a fixed place"." (withdraws W-024 "Can change", W-025 "Different heights at different moments", W-026 "same cell") | `Cells.place : Label → M → Place` allows any motion; every step law (`FollowsSlide`, `FollowsGated`, aim, target, orient, content step, `FollowsProjects`, `ConeDynamics.Cell.move`, MoveKinds' five moves) moves places |
| The cylinder as a separate law | **No ruling.** W-088 stands: "the cylinder is to be considered an invariant from this point forward. this is the model." Against it a **statement**, not a ruling (ledger `dec-20261110-no-cylinder-only-right-angle-law`): "there is no cylinder. there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone." | `Geometry.cylinder`, `Expressionspace.InWall`/`exprRegion`/`WallCells`, `CylinderModel.ModelCells`; see §3 |

Two more rows bear on what the Lean computes: W-089 ("nothing can be placed inside the cone" was a placeholder, withdrawn) opens the inside of the cone to the facts of InsideToOutside, ContentLink, FactSaturation and ConeField; and `dec-20261110-l3-is-a-reading-hold`, Will typed: "we have fundamentally changed the model so we should wait to figure out what L3 measures or what it even is. i really don't know." Every Lean statement of L3 or H1 below is read against that hold.

**How "translated" is read.** `ConeField` §4 proves, for **any** step law of the form `FixedPlaces.FollowsStep` (presence constant, each present label's next place a function of its place), that moving labels follow the law iff their occupancy of fixed places follows the transported law (`ConeField.followsStep_iff_occ`, ConeField.lean:834). It instantiates this only for the slide (`followsSlide_iff_occ`, :866; on the wall lattice `followsSlide_iff_wallState`, :1028) and the content step (`followsContentHeld_iff_occ`, :871). It restates **no** per-label result (departure bounds, never-reached, convergence) in the fixed frame. So below, a moving-cell result is STANDS ON A THROWN-OUT BASIS, with a note where the law (not the result) has a translation.

## 1. The build root

`Obelisk.lean` imports 27 modules. Four of them were changed on or after 2026-11-09 (Geometry, Cells, CellAdmissibility: comment-only; ConeDynamics: new, imported on Will's word `dec-20261110-conedynamics-build-root`); those are in §2. For the rest, only what they rest on:

| Module | Tent / drawings / drawn volume | Angle test from A | Cells that move | Note |
|---|---|---|---|---|
| Core | no | no | no | `Agents`, `Dynamics`, `H1_SurfaceAsymptoticLimit` (definition only), older units labelled |
| StateLaw | no | no | no | L3 as `n(gapStart − gapStop)` over a window; under the L3 hold; the gap is a bare number |
| Geometry | no | no | no | §2 row G1 |
| Residual | no drawing rule | no | no | `StateSpace` is an abstract enclosing region; whether "kill the measurement of the envelope" reaches it is the open item A of `records/runs/20261110-reconciliation/LEAN-SIDE.md`; `residualVolume_le_room` takes the cylinder as a hypothesis |
| Model | no | no | no | witnesses of the State Law; `apex_right_angle` (the cone's apex angle is 90°) |
| Coverage | no | no | no | window cover |
| Interior | **yes** (§10 onward: `drawn`, `gapOf`, hull, `shadowCl`, `reachCl`, W12-W17) | **yes** (the core: `pair`, `fromA`, `Opp`, `exprInterior`, `irv`, `iotaE`) | no | both halves rest on removed bases |
| Consequences | no | **yes** for E7d (self-duality "under the ruled pairing") | no | E7a (`gap_change_le`, on `StateSpace`) and E7c (`room_slice_eq_hemisphere_slice`, a shape fact) do not |
| CircleSegment | no | **yes** (the share of one cell is `iotaE`) | no | |
| Lipschitz | no | **yes** (`F` is `iotaE` of a canonical cell) | no | |
| RelDeparture | no | **yes** (`iotaE = F(d/(1−h))`) | no | |
| Aperture | no | the math is not (a round cone is self-dual for the Euclidean pairing iff slope 1); its use was the interior | no | |
| Arrangement | no | **yes** (joint `iotaE` of two cells) | no | |
| Boundary | no | **yes** (`iotaE` at the top) | no | |
| DiminishingReturns | no | **yes** (`iotaE` monotone, submodular) | no | |
| RelDepartureRecovery | no | **yes** (inverts `F`) | no | |
| FiniteSandwich | no | **yes** (`iotaE` bounds) | no | |
| Cells | **yes** (hull, shadow restatements and witnesses) | **yes** (`TiltDom`, `irv`, `iotaE` restatements) | **yes** (`Cells` lets places vary with the moment; `moveModel`, `turnModel`) | §2 rows CE1-CE4 |
| CellRules | **yes** (union rules, sector, hull and shadow gaps) | **yes** (`interior_two_routes_cell_dir`) | **yes** (routes "turned in") | `distA` (distance from A) is not the angle test |
| WeekFacts | **yes** (tent, sector, sweep) | **yes** (`lpair`, `iotaL`) | no | |
| NeverRaisesInstances | **yes** | uses `pair`/`fromA` in proofs | **yes** (moves) | |
| Heredity | **yes** | no | no | |
| CellAdmissibility | **yes** | in proofs | **yes** (moves' targets) | §2 row CA1 |
| Wedges | **yes** (`wedge`, `unionGap`) | no | no | `halfWidth` alone is cone geometry |
| Attraction | **yes** (under W-030's law on drawn regions) | **yes** (walls via `pair`) | **yes** (turning) | |
| ReachInSweep | **yes** (sweep, W-040 "The four") | no | no | |
| ConeDynamics | **yes** (`tentGap_adds`, wedge links) | **yes** (`interiorShare_eq_iotaE`) | **yes** (`Cell.move`) | §2 rows CD1-CD8 |

**Build-root modules that now rest, wholly or in part, on a thrown-out basis (21):** Interior, Consequences (E7d only), CircleSegment, Lipschitz, RelDeparture, Arrangement, Boundary, DiminishingReturns, RelDepartureRecovery, FiniteSandwich, Cells, CellRules, WeekFacts, NeverRaisesInstances, Heredity, CellAdmissibility, Wedges, Attraction, ReachInSweep, ConeDynamics, and Aperture's theory use (its lemma is plain mathematics). Untouched: Core, StateLaw, Geometry, Residual, Model, Coverage (StateLaw and Core's H1 under the L3 hold; Residual under open item A).

## 2. The modules changed on or after 2026-11-09

Root = imported by `Obelisk.lean`; out = not. Status words as the brief defines them. "Run folder" is the module's own account.

### ConeDynamics (root; committed ce12dcf; the agent-written 2026-11-09 law, `research/handoffs/cone-dynamics-20261109/DYNAMICS-SPECIFICATION.md`)

| # | Item in plain words | Source | Whose words | Status | What today's rulings do |
|---|---|---|---|---|---|
| CD1 | One point's geometry against the cone: separation² = ρ² − D², departure d = ρ − D, "gap" d/√2, setpoint depth (ρ+D)/√2, and the setpoint lies on the cone's generatrix in the cell's radial plane; four times a triangle's area is the separation² | ConeDynamics.lean:36-127 (`Cell.setpoint_on_generatrix` :125, `Cell.gap_mul_sqrt_two` :102, `Cell.four_area_eq_separationSq` :91) | agent-written (transcribing the 2026-11-09 specification) | PROVED (root) | Shape facts; untouched. Note (agent's hand check, not a Lean theorem): the setpoint is the midpoint of the two points the right-angle statement's arms reach (§3). Will's question "what law is there explicitly on the lengths of the arms to the cone setpoints?" bears on any use of `gap`; no law gives it meaning. The `Cell` structure itself disagrees with the cell domain (admits depth 0, excludes the surface, no cylinder bound; LEAN-SIDE row 8). |
| CD2 | The wedge half-width of a point and the one-cell interior share in trigonometric form | :134-251 (`Cell.interiorShare_eq_iotaE` :251) | agent-written | STANDS ON A THROWN-OUT BASIS | `iotaE` is the angle test from A; the half-width serves the wedges (drawings) |
| CD3 | The tent gap adds across apart wedges | :283 `tentGap_adds` | agent-written | STANDS ON A THROWN-OUT BASIS | tent (W-085, W-086) |
| CD4 | The level motion: departure times e^(−ηr) holding separation and azimuth; the setpoint depth never falls; half-width never rises; links only between close cells | :298-502 (`Cell.move` :298, `links_only_close` :454) | agent-written | STANDS ON A THROWN-OUT BASIS | cells that move (W-090); links are wedges (drawings). Not translated by ConeField §4 (`Cell` is not `Place`). |
| CD5 | Quiescence: across quiet windows cells, half-widths, links stay; fatigue and persuadability relax | :508-610 (`Field.quiet_cell` :537) | agent-written | STANDS ON A THROWN-OUT BASIS (links), PROVED for the per-cell relaxation arithmetic | the relaxation facts are scalars per cell and would survive on fixed cells; links rest on wedges |
| CD6 | Conductance π_i·π_j and uptake vanish for an unpersuadable cell; product zero means no move | :586-610 (`conductance_eq_zero_of_unpersuadable` :588, `move_eq_of_product_zero` :601) | agent-written | PROVED (root) for the arithmetic; the "no move" clause STANDS ON A THROWN-OUT BASIS | moving cells |
| CD7 | The ring of equal windows: which ring cells link (nearest neighbour; five each side for 24) | :616-948 (`ring_linked_iff` :798, `c3d1_nearest_neighbour` :828) | agent-written | STANDS ON A THROWN-OUT BASIS | links are `¬ WedgesApart` (drawings) |
| CD8 | Configuration alone does not fix the next configuration (a witness); azimuth never winds under the move | :982 `not_markov_on_configuration`, :1028 `azimuth_invariant` | agent-written | STANDS ON A THROWN-OUT BASIS | both witnesses run the moving-cell law. The point it was meant to bear on (approved text CP line 31, state is more than configuration) is not shown for fixed cells. |

### WedgeLorentz (out; fold-in 2026-11-10; run folder `records/runs/20261110-fold-in/`)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| WL1 | Lorentz form identities: the normalized form in terms of half-widths and angle; `lform` is minus the pairing from A | WedgeLorentz.lean:95 `lform_eq_neg_lpair`, :178 `nform_eq` | agent-written (testing agent-written paper claims of 2026-11-09) | STANDS ON A THROWN-OUT BASIS | the angle test from A |
| WL2 | Apart wedges iff the form is at most −σσ; apart / crossing / nested trichotomy; the set forms (subset, meet, disjoint) | :205, :276, :754 | agent-written | STANDS ON A THROWN-OUT BASIS | wedges are the reach of drawn regions; the form is the pairing |
| WL3 | sep² = d·(d + 2D) and tan(half-width/2) = d/σ | :355 `sep_sq_eq_departure`, :360 `tan_half_halfWidth` | agent-written | PROVED (out) | shape facts; untouched |
| WL4 | Theorem C (causal order "precedes" gives nesting; not opposite), and `Precedes` is the library's `Reach` | :424, :460, :851 | agent-written (light-cone reading Obelisk has not adopted) | STANDS ON A THROWN-OUT BASIS | `Reach` is the straight-down drawing; nesting is of wedges |
| WL5 | Surface cells have empty wedges | :498 `surface_facts` | agent-written | STANDS ON A THROWN-OUT BASIS | wedges |

### LevelMotionFacts (out; fold-in; revised after `research/proposals/standing-2026-11-10/readers/R5-review-new-lean.md`)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| LM1 | The level motion deepens the cell, takes height below 0 after a computable total rate, pushes the cell from the axis and from A, lowers its tilt | LevelMotionFacts.lean:242-271, :583 `applyRates_exit_iff` | agent-written | STANDS ON A THROWN-OUT BASIS | moving cells. Agent's note: since distance from the axis strictly rises (`lean_lt_move` :254), a cell on the cylinder's wall leaves the cylinder at its first move; no theorem states this. |
| LM2 | Lone interior share falls under the move | :406 `iotaE_move_lt` | agent-written | STANDS ON A THROWN-OUT BASIS | angle test + moving |
| LM3 | Drawn-region containment and tent raises beside a neighbour; slide never raises drawn gap or volume | :441, :529, :647, :801 | agent-written | STANDS ON A THROWN-OUT BASIS | drawings + moving |
| LM4 | Header calls ConeDynamics "untracked" | :16 | agent-written | n/a (stale prose; ConeDynamics is committed and in root) | — |

### CandidateLawFacts (out; fold-in; imports Mathlib only)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| CL1 | One-step and one-quantity facts of the 2026-11-09 law: persuadability step stays in [0,1] (fails if excitation < 0 or λ > 1); product gate in [0,1], zero if either side zero; fatigue bounded; refractory silence | CandidateLawFacts.lean:84-406 | agent-written law; the close-then-open order and the "and" gate are Gemini-written (TRANSCRIPT-FINDINGS) | PROVED (out) | Untouched: these are per-cell scalars on a ring of fixed indices (`ZMod N`), no places, no drawing, no pairing. The law itself is a candidate that Will has not adopted (NEITHER as theory). |
| CL2 | The share "ratchet" fails on abstract finite sets | :510 `share_not_ratchet` | agent-written | PROVED (out) | untouched |
| CL3 | Theorem 1's 4-state circulant algebra | :531-567 | agent-written | PROVED (out) | untouched (not about the coded field) |
| CL4 | The deterministic integrated law: trajectories exist and are unique; invariants along every run; mirror-symmetric data give zero flow, χ = 1/2 gives nonzero flow; an unpersuadable cell still fires and changes a neighbour | :674 `lawStep`, :1046, :1153, :892, :1311, :1256 | agent-written (faithful to agent-written Python) | PROVED (out) | untouched by the bases; fixed sites only. The quadrant ring is read by the law as directions around the axis, not as places. |

### SlideLaw (out; run folder `records/runs/20261110-slide-law/`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| SL1 | The slide as a law on cells exists and is unique; keeps cells cells, keeps height and direction | SlideLaw.lean:268 `exists_run`, :305 `height_eq` | agent-written law; picks the picture Will chose: "A." (`dec-20261110-move-question-answer-A`, a click on the head's drawing) | STANDS ON A THROWN-OUT BASIS | moving cells. Read on fixed cells it is REFUTED except trivially: `FixedPlaces.slide_fixed_iff` (FixedCells.lean:590), `slide_not_fixed` (:579). Its law is translated: `ConeField.followsSlide_iff_occ` (:866). |
| SL2 | Departure under the slide: product formula; never zero while rates < 1; tends to zero when rates ≥ ε ("never reached, but approached") | :315, :330, :351 | agent-written; reads Will's approved H1 words "the surface is an asymptotic limit" for one cell | STANDS ON A THROWN-OUT BASIS | moving cells; not restated in the fixed frame. "Distance" is "an entirely different concept now" (statement, `dec-20261110-angle-test-from-a-out`). |
| SL3 | Drawn region only shrinks; drawn gap never rises; L3 ≥ 0 for every normalization; H1 (gap positive at every moment) | :509, :517, :526, :543 | agent-written | STANDS ON A THROWN-OUT BASIS | drawn volume (W-085 to W-087); L3 and H1 also under the L3 hold |

### GatedSlide (out; `records/runs/20261110-gated-slide/`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| GS1 | Persuadability stays in [0,1]; the rate is persuadability times uptake, in [0,1] | GatedSlide.lean:138 `pi_mem` | agent-written; the step is Gemini-written; Will's T9 words quoted | PROVED (out) for the persuadability record | the record is per cell and survives on fixed cells |
| GS2 | A shut gate or no uptake means no move; shut is not lasting (one-step reopening, explicit run) | :247, :281, :419 | agent-written; Will's T9 "a cell can be highly excited and still not update its priors" | STANDS ON A THROWN-OUT BASIS | "move" is a moving-cell notion; `FixedPlaces.gated_not_fixed` (FixedCells.lean:602) refutes the open-gate case on fixed cells; the gated law is a step law, so `followsStep_iff_occ` would translate it, but that is not instantiated |
| GS3 | Every slide result transfers: height, direction, departure, drawn volume, L3 ≥ 0, H1 | :133 `toSlide`, :223, :237 | agent-written | STANDS ON A THROWN-OUT BASIS | as SL1-SL3 |

### StaleFactspace (out; `records/runs/20261110-stale-factspace/`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| SF1 | A cell's held version changes only at a persuaded moment; never-persuaded keeps its start version; staleness grows without bound and falls only when persuaded | StaleFactspace.lean:127-158 | encodes Will's Gemini-thread turn 8 (hypothesis): "some agientic cells on the outside cluster and move etc on the basis of stale factspace, and it is only through persuasion that they are activated to orient around an updated projection of order or factspace" | PROVED (out) | untouched: no places; FixedCells lists it as surviving (`staleOver`, `stale_exists_over_fixed`). His "move" half is not encoded. |
| SF2 | Persuasion necessary, not sufficient; a persuaded cell may turn to an older version; two cells hold different versions at once; constrains no places | :223, :191, :233, :256, :316 | agent-written | PROVED (out) | untouched |
| SF3 | What a version decides for a cell | — | Will typed: "i dont know this is a research question so lets research it" | NEITHER | settling it needs Will or a research result; VersionCandidates/VersionReadings2 rows below |

### DepartureMeasures (out; `records/runs/20261110-departure-measures/`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| DM1 | Two measures of "relatively departed": d/(1−h) and d/h; the room measure is in [0,1] inside the wall, 1 on the wall, 0 on the surface; equal at mid-height; whenever they rank two cells differently the cone measure calls the higher more departed | DepartureMeasures.lean:66, :74, :158, :263, :134 | agent-written; Will typed: "i think that's an empirical question" | PROVED (out) as facts; NEITHER as a choice | shape facts of one place; the room measure uses the cylinder (§3). Both rest on departure, which Will now calls "an entirely different concept" (statement). |

### Expressionspace (out; `records/runs/20261110-expressionspace/`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| EX1 | The domain: a cell inside the wall (axis distance ≤ 1), the region, cells inside the wall at every moment | Expressionspace.lean:101 `InWall`, :111 `exprRegion`, :115 `WallCells` | agent-written encoding of W-088 | PROVED (out) as definitions | Holds on W-088. The docstring's "that cells sit inside it is his ruling" conflicts with W-088's binding and TC-033 (LEAN-SIDE §3 D). `WallCells` extends `Cells`, so it still allows moving places. |
| EX2 | Inside the wall departure ≤ height, equal exactly on the wall; at height 0 an in-wall cell sits on the cone's bottom edge; relative departure ≤ h/(1−h) | :198 `InWall.departure_le_height`, :202, :213 | agent-written | PROVED (out) | the bound the brief names; it holds given the cylinder; whether it follows from the right-angle statement: §3 |
| EX3 | Slide, toward A, turn keep a cell inside; straight down iff it stays a cell; rise iff h' < 1 | §2, :269 `mvDown_inWall_iff` | agent-written | STANDS ON A THROWN-OUT BASIS | moving cells (as facts about maps from places to places they are true; as moves they are thrown out) |
| EX4 | Old "can raise" witnesses lie outside the wall; drawn-volume results inside the wall (tent, sector, sweep; down, turn, rise) | §3, §5 onward | agent-written; self-labelled archived | STANDS ON A THROWN-OUT BASIS | drawn volume |

### CylinderModel (out; `records/runs/20261110-cylinder-invariant/`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| CY1 | Domain `ModelCells`; every cell's point and every configuration lie in the cylinder | CylinderModel.lean:103, :113 | agent-written encoding of W-088 | PROVED (out) | holds on W-088 (§3) |
| CY2 | Which laws keep cells inside (slide, gated slide, in-cylinder targets, aim, cone rule, strength, nothing, single-mover agents, dormant, constraint, ranking top) and which can take a cell out (aim to an outside target, two movers, one move map) | :186-356 (`slide_inWall` :186, `aim_can_leave` :323, `agents_can_leave` :356) | agent-written | STANDS ON A THROWN-OUT BASIS | every one is a moving-cell law |
| CY3 | Departure ≤ height in the model; room measure in [0,1]; cone measure in [0, h/(1−h)] | :540 `departure_le_height` | agent-written | PROVED (out) | holds on W-088 |
| CY4 | Under the slide a model cell keeps departure in (0, h] and tends to 0 | :562 `slide_departure_in_model` | agent-written | STANDS ON A THROWN-OUT BASIS | moving cells |

### SignalNoise (out; `records/runs/20261110-thread-into-lean/noise-*.md`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| SN1 | "The same signal every time" read two ways: the same in every state of the sender (then no receiver tells states apart; independence; posterior = prior) or the same at every moment (only the first value can pass; later change is hidden) | SignalNoise.lean:127, :147, :171, :187, :216 | Will's Gemini-thread turn 10: "specifically the same signal every time being something that carries no actual information. i.e. noise"; reading and proofs agent-written (close to definitional, the file says so) | PROVED (out) | untouched: no places, no drawing, no pairing; survives on fixed cells (`FixedPlaces.followsSignal_transport`) |
| SN2 | On a stale factspace, a constant channel leaves the receiver's held version independent of the sender | :315 `held_indep_of_sender` | agent-written | PROVED (out) | untouched |
| SN3 | Excitation versus information: a constant signal excites, opens the gate and moves the cell while the held version is unaffected | :427 `gated_run_indep_of_version`, :519 `noise_excites_opens_moves` | agent-written | STANDS ON A THROWN-OUT BASIS | the exhibit moves a cell; `FixedPlaces.noise_run_not_fixed` (FixedCells.lean:771) |

### InsideInfluence (out; `records/runs/20261110-thread-into-lean/inside-*.md`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| II1 | Three potentials (departure, d/(1−h), d/h): non-negative in the model, zero exactly on the surface; the slide scales each by 1−r | InsideInfluence.lean:162, :190 | agent-written; reads Will's "there could be a case made for some latent gradient driving cells inward" (`dec-20261110-gradients-cone-is-project`, an idea) | PROVED (out) for the potentials as shape facts; the scaling is a fact about the slide map | the potentials survive (FixedCells `pot_const`); "distance" statement bears on all three |
| II2 | The slide is a gradient step in the horizontal plane at fixed height, the unique steepest horizontal descent | :307, :361 | agent-written | PROVED (out) as geometry of the map; STANDS ON A THROWN-OUT BASIS as a motion | moving cells |
| II3 | "The edges never meet": along slide runs each potential stays positive and tends to 0; first order read as linear; no interaction | :453, :470, :543 | Will's Gemini-thread T6: "i just meant that the edges never really meet if that makes sense"; reading agent-written and flagged | STANDS ON A THROWN-OUT BASIS | moving cells; the file says these follow from the definition of the step |
| II4 | Versions: with the fixed cone every version gives the same potential; abstract `FollowsProjects` keeps a never-persuaded cell off its zero set; a step can meet without a common zero set | :559, :606, :643, :691, :726 | agent-written | STANDS ON A THROWN-OUT BASIS | moving cells; `FixedPlaces.projects_not_fixed` (FixedCells.lean:621) |
| II5 | Will's claim the inside "can massively influence the dynamics in a first order way" | Gemini-thread T6 | Will's (belief) | NEITHER | the module says nothing measures the size of the influence; needs a law in which facts change motion |

### PersuasionCoupling (out; `records/runs/20261110-thread-into-lean/persuasion-*.md`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| PC1 | A two-sided gate: a cell with zero persuadability is never persuaded and never persuades; change of version needs two persuadable cells; the loop needs both | PersuasionCoupling.lean:127, :329 `persuasive_must_be_persuadable`, :375 | Will's Gemini-thread T9: "a cell that is very persuasive of other cells must itself be persuadeABLE in order for the loop of persuasion to be robust"; the two-sided gate is the agent's and is stronger than his words (the file says so) | PROVED (out) under the agent's gate | untouched: persuasion moves no place; survives on fixed cells (`persuasionOver`) |
| PC2 | "Highly excited and still not update its priors": realizable with π given from outside; under the reused (Gemini-written) step it can be lasting only if excitation does not open the gate | :427, :487, :507 | Will's T9; reading agent-written | PROVED (out) | untouched |
| PC3 | Under adopt-the-persuader no new version ever enters; split groups persist; a bridge carries a version; under adopt-current a group can change | :682, :952 | agent-written | PROVED (out) | untouched |
| PC4 | Joined with the gated slide: a shut cell is frozen; places do not depend on versions | :1070 `joint_places_independent` | agent-written | STANDS ON A THROWN-OUT BASIS | joins a moving-cell law |

### OutsideComplexity (out; `records/runs/20261110-thread-into-lean/complexity-*.md`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| OC1 | Outside persuasion events are order-dependent (two cells, a relay of three; even the newer-version rule); inside accumulation is order-free, idempotent, no spread; outcome counts and spread bounds; reachable-configuration counts give no contrast; under adopt-the-persuader diversity never grows | OutsideComplexity.lean:341, :373, :434, :568, :611, :647, :735, :776, :593 | agent-written measures; tests Will's Gemini-thread belief "the outer is the space where even a simple set of rules leads to inevitable complexity, whereas the inside is the space of order" | PROVED (out) for each candidate measure | untouched: no places move; realized on fixed `standModel` |
| OC2 | Will's belief itself | Gemini-thread | Will's (belief) | NEITHER | "The theory defines no measure of complexity" (OutsideComplexity.lean:31); what is proved separates "reading each other" from "not reading", not outside from inside |

### InsideToOutside (out; `records/runs/20261110-inside-to-outside/RESULTS.md`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| IO1 | Facts at places inside the cone; their dual (places pairing non-negatively with every fact) shrinks as facts are added, contains the cone, is cut by planes through A; an off-axis fact excludes a place in the cylinder | InsideToOutside.lean:117, :138, :185, :200, :243 | agent-written; uses the approved pairing from A; possible only since W-089 | STANDS ON A THROWN-OUT BASIS | the angle test from A |
| IO2 | Positive weights change nothing; versions: stale admitted / current excludes | :281, :429 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test |
| IO3 | The slide keeps admission and eventually admits; a surface fact never admits the opposite sliding cell | :502, :588 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test + moving cells |
| IO4 | A fact's boundary meets the cone below A iff the fact is on the surface | :646 `edges_never_meet_iff` | agent-written reading of Will's T6 "edges" | STANDS ON A THROWN-OUT BASIS | angle test |
| IO5 | One pairing, two sides: configuration in the facts' dual iff facts in the interior from the configuration | :720, :744 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test |
| IO6 | The orient step (admitted rests, else slides) keeps cylinder and dual; stale rests where current moves | :763, :793 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test + moving; `FixedPlaces.orient_not_fixed` |

### FactSaturation (out; `saturation-RESULTS.md`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| FS1 | Will's question: "wouldn't it be true that eventually there inevitably becomes no more room for new space to be occupied? that it only ever becomes the same defined factspace being defined differently, not new space being occupied?" | ledger `dec-20261110-eventually-no-new-room-question` | Will typed | NEITHER | the Lean answer below rests on the angle test; an answer without it needs a new reading of "room" |
| FS2 | The admitted region inside the cylinder only shrinks and never below the cone; excluded room per event sums to at most 2π/3 and tends to zero; all future exclusion tends to zero | FactSaturation.lean:125, :140, :207, :240 | agent-written | STANDS ON A THROWN-OUT BASIS | `admitted = cylinder ∩ factDual`: angle test. The measure argument itself is generic (any decreasing measurable family in a finite-volume set; the file says so) and the 2π/3 is a shape fact. |
| FS3 | Places never run out (countable facts leave the cone's volume); a new fact is redundant iff it pairs non-negatively with everything admitted; a redundant unoccupied place always exists | :263, :281, :332 | agent-written | `volume_cone_diff_countable` PROVED (out), untouched; the rest STANDS ON A THROWN-OUT BASIS | angle test |
| FS4 | Finitely many facts strictly inside never saturate; full facts do; infinite tilt facts reach the cone as a limit with total 2π/3 | :394, :145, :509 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test |

### ContentLink (out; `content-RESULTS.md`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| CN1 | Content as a weight: the field φ(p) = pair(R, fromA p), linear in weights, affine with constant gradient | ContentLink.lean:111, :128, :171 | agent-written; Will's "content" was "always a misnomer" (statement, `dec-20261110-charge-expression-projection-reflection`) | STANDS ON A THROWN-OUT BASIS | the angle test from A |
| CN2 | Content matters with places fixed; signs; one effective fact; a negative weight excludes part of the cone | :244, :312, :422, :508 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test |
| CN3 | Edges never meet iff the resultant is strictly inside | :544 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test |
| CN4 | The content step: admitted rests, excluded slides; two cells at one place move differently | :619, :789 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test + moving; refuted on fixed cells (`FixedPlaces.content_not_fixed`), translated (`ConeField.followsContentHeld_iff_occ`) |
| CN5 | Alternating contents never saturates | :935 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test |

### FixedCells (out; `records/runs/20261110-fixed-cells/lean-RESULTS.md`; **no `review.md` in its folder**)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| FC1 | Cells as fixed places: one place per label with no moment; a `Cells` is fixed iff it is such; bijection; cylinder version | FixedCells.lean:107, :115, :180 | encodes W-090 "yes, cell is "a fixed place"."; Lean form agent-written | PROVED (out) | this is the ruling's encoding. Will's caution (`dec-20261110-fixed-is-coordinate-transformation`): "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear." The module treats fixity literally; the frame reading is ConeField §4. |
| FC2 | A place may carry a state of expression with no law; the configuration never reads it | :244, :263 | agent-written; Will's "the state of their expression" (marked by him not a ruling) | PROVED (out) | untouched; no law is given, so nothing about what changes is proved |
| FC3 | The configuration depends on presence alone; no fixed cell draws in, tilts or turns; every growth or shrink is an appearance or a cessation | :277, :303 | agent-written | PROVED (out) | untouched (bookkeeping categories collapse) |
| FC4 | The interior share changes only with presence and falls only when a cell ceases | :292 `iotaE_mono_present` | agent-written | STANDS ON A THROWN-OUT BASIS | `iotaE` is the angle test |
| FC5 | The label is the place at every moment; with distinct places a point names its label; two labels can share a place | :344, :373 | agent-written | PROVED (out) | untouched; whether two labels may share a place stays open |
| FC6 | Survivors carry over: stale factspace, persuasion, signal transport, one-place readouts constant | :501 `departure_const` and §5 | agent-written | PROVED (out) | untouched |
| FC7 | Admission by the held version changes only after persuasion; once excluded under accumulating facts, stays excluded | :437, :482 | agent-written | STANDS ON A THROWN-OUT BASIS | factDual: angle test |
| FC8 | **Cannot hold of fixed cells**: a step law that moves any present cell is never a fixed history; for the slide, gated slide, gradient run, content step, orient step, aim law and the noise exhibit, the only fixed histories are trivial | :531 `fixed_followsStep_iff`, :538, :579, :590, :602, :621, :676, :709, :742, :771 | agent-written | PROVED (out); as verdicts on those laws read for fixed cells: REFUTED | these theorems are the evidence that every moving-cell law of today is out under W-090 unless re-read through a translation |

### ConeField (out; `records/runs/20261110-cone-field/`, reviewed "pass with changes")

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| CF1 | Innards (weighted points of the cone), fields, generators; the field is fixed by the innards' data; kernel generators superpose and are linear in the weights | ConeField.lean:129, :148 `determined`, :170 | agent-written; answers Will's direction "the field it generates (as in physics) is very much determined by its innards" | PROVED (out) | untouched by the bases. The review: `determined` holds by construction of the encoding, not as a finding. |
| CF2 | The pairing field: two innards give the same field iff same resultant; three wall places see the whole resultant; three different innards, one field | :203 `pairGen`, :247, :293, :395 | agent-written | STANDS ON A THROWN-OUT BASIS | the pairing from A (ledger open work names "ConeField's pairing generator") |
| CF3 | The shape's own field is departure; zero exactly on the surface in the wall; the slide scales it | :436, :448 | agent-written | PROVED (out) | shape fact; "distance" statement bears |
| CF4 | Response at fixed places: runs exist and are unique; a place's history depends only on its start and the field at that place; same field, same history | :553 `response_local`, :574 | agent-written | PROVED (out) | untouched; by construction (review). The response law `resp` is a free parameter. |
| CF5 | Under the pairing field: same resultant, same history; expressionspace cannot tell the three innards apart; three reading places determine the resultant | :596, :621 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test |
| CF6 | Back-action: coupled runs exist and are unique; a state-ignoring update gives a one-way drive; one labelled witness where the state changes the field | :694, :748, :777 | agent-written | PROVED (out) for the generic part; the witness STANDS ON A THROWN-OUT BASIS (it reads the pairing field at the base centre) | the update `upd` is a free parameter |
| CF7 | The coordinate transformation: any step law on moving labels iff its transport on occupancy of fixed places; the slide and the content step instantiated; the moving description recovered from occupancy; on the wall lattice | :823 `occ`, :834 `followsStep_iff_occ`, :866, :871, :973 `slide_frames`, :1028 | agent-written | PROVED (out) | This is the bridge W-090 needs if "fixed" is a frame (Will's coordinate-transformation statement). It re-reads labels as things that occupy places; whether those are what Will now calls expression ("expression is still the word for what sits in the space. "cell" is the unit of space.") is not decided anywhere. |
| CF8 | Will's two open questions: the law by which a field changes the state at a place, and whether expressionspace acts back on the cone; and "Wouldn't the field basically just determine the diffusion gradient?" | ledger `dec-20261110-field-determined-by-innards`, `dec-20261110-field-determines-diffusion-gradient-question` | Will typed | NEITHER | Lean leaves `resp` and `upd` free; no diffusion law is encoded |

### Geometry (root; comment-only edits)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| G1 | Place, cone (unit height, base radius 1, 45° sides), apex = A, departure d = r − (1−h) ≥ 0 outside, the four poles, the compatibility function, input pole at every height; cylinder; volumes π/3, π, room 2π/3 | Geometry.lean:40-268 | approved text encoded; agent-written Lean | PROVED (root) | Untouched: shape, heights, directions. The cylinder's docstring "(G11 candidate)" (:181) is stale against W-088. Departure is the old "distance" (statement bears). |

### Cells (root; comment-only edits)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| CE1 | The `Cells` structure: a place per label **and moment**, presence, on or outside the cone, below A | Cells.lean:109 | encodes TC-020 with W-024/W-025/W-026 (now withdrawn) | STANDS ON A THROWN-OUT BASIS | W-090. Fixed cells are a special case of it (FixedCells.lean:115 `IsFixed`), so results quantified over all `Cells` still apply to fixed ones. |
| CE2 | Tilt dominance and the interior restatements (zero at the surface, one cell carves at most half, certificate) | :54, :87, :156, :182, :194 | agent-written | STANDS ON A THROWN-OUT BASIS | angle test (approved text CP lines 95-100 rest on these) |
| CE3 | Hull and shadow gap restatements, H1's interior form | :206-276 | agent-written | STANDS ON A THROWN-OUT BASIS | drawings |
| CE4 | Witnesses: a moving cell raises the share while the hull gap falls; a turn raises the interior residual with no appearance, cessation or tilt change | :616, :709, :803 | agent-written; cited by approved CP line 99 | STANDS ON A THROWN-OUT BASIS | moving cells + angle test |

### MoveKinds (out; committed; fold-in)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| MK1 | Five one-cell moves (slide in, toward A, straight down, turn, rise) and what each does to departure, distance from A, height | MoveKinds.lean:594 `mvSlide`, :611, :1043 `mvDown_isCell_iff` | agent-written | STANDS ON A THROWN-OUT BASIS | moving cells; true as facts about maps from places to places. Only the slide's law is translated (ConeField). |
| MK2 | Tilt, half-width and lone share are increasing functions of relative departure | :139 `tanTilt_eq`, :144 `share_eq`, :148 `halfWidth_eq` | agent-written | STANDS ON A THROWN-OUT BASIS | tilt from A and share are the angle test; half-width is the wedge |
| MK3 | The drawn-volume table: never raises / can raise / not settled, per move and drawing | :792, :1392, :1544 | agent-written | STANDS ON A THROWN-OUT BASIS | drawn volume |
| MK4 | `IsCell`, `relDep` (= DepartureMeasures' cone measure) | :105, :109 | agent-written | PROVED (out) | shape definitions; untouched |

### CellAdmissibility (root; comment-only edits)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| CA1 | Cell domains (`cellDom`, `cellDomS`); the outward push keeps a cell a cell | CellAdmissibility.lean:60, :64, :109 | agent-written | PROVED (root) for the domains | the domain definitions survive (on or outside the cone, h < 1); no cylinder bound |
| CA2 | Never-raises restated for cells for tent, sector, sweep; straight-down and pull targets are cells | :336, :369 | agent-written | STANDS ON A THROWN-OUT BASIS | drawings + moving |

### VersionCandidates (out; `records/runs/20261110-factspace-version-research/`, reviewed)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| VC1 | Three candidates for what a held version decides (a target place; the slide's strength; nothing); with the cone alone the target candidate is the slide; any version-blind rule makes versions irrelevant | VersionCandidates.lean:138, :321, :334, :355 | agent-written; research on Will's "i dont know this is a research question so lets research it" | STANDS ON A THROWN-OUT BASIS | every candidate is a motion law on moving cells (`FixedPlaces.aim_not_fixed`) |
| VC2 | With a genuine aim map stale and current cells part; a never-persuaded cell converges to its stale target; strength: lags and stalls | :552, :611, :453, :498 | agent-written | STANDS ON A THROWN-OUT BASIS | moving cells |
| VC3 | Drawn volume can rise under the target candidate; never rises under strength and nothing | :977 `aim_can_raise` | agent-written | STANDS ON A THROWN-OUT BASIS | drawn volume |
| VC4 | The target candidate puts a target on a cell, against CP line 35 (targets belong to agents) | header :48-53 | agent-written flag | NEITHER | a meaning question; the file flags it |

### VersionReadings2 (out; same folder, `review-round2.md`)

| # | Item | Source | Whose | Status | Rulings |
|---|---|---|---|---|---|
| VR1 | (A) agent targets fill `Core.Agents.target` but need a `moves : Agent → Set Label` map; a cohort converges to its agent's old pattern; two movers leave the law silent | VersionReadings2.lean:218, :297, :381 | agent-written; quotes Will "I TOLD YOU I DO NOT HAVE ANSWERS YET WE NEED TO RESEARCH AND DELIBERATE" | STANDS ON A THROWN-OUT BASIS | patterns are places for moving labels |
| VR2 | (B) dormant target, (C) constraint floors, (E) ranking top | :463, :696, :1027 | agent-written | STANDS ON A THROWN-OUT BASIS | moving cells; their drawn-volume parts (`agent_can_raise` :419 and the like) also drawn volume |
| VR3 | (D) bounded confidence: no new version ever enters under the adoption rule; groups more than δ apart never merge; within δ they can | :866 `held_from`, :880, :926, :978 | agent-written | PROVED (out) | untouched: version records only, no places |

## 3. The cylinder, the right-angle statement, and "within radius 1"

**What Lean has.** The cylinder is a definition: `Geometry.cylinder := {p | 0 ≤ p.2 ∧ p.2 ≤ 1 ∧ ‖p.1‖ ≤ 1}` (Geometry.lean:182, root). In-wall is a definition: `InWall P := IsCell P ∧ P.axisDist ≤ 1` (Expressionspace.lean:101). `WallCells.inside_wall` and `ModelCells` take axis distance ≤ 1 as a field. Every result that uses the cylinder (EX2, CY1, CY3, DM1's room measure, FS2's 2π/3, Residual's `residualVolume_le_room`) takes it as a definition or hypothesis.

**What Lean does not have.** I searched every module for a right-angle, perpendicular, straight-down-to-the-cone or straight-across condition (`grep` for right angle, 90, perpendicular, straight down, straight across, foot, setpoint, surface point). **No theorem derives "within radius 1" from a right-angle or drop-to-the-cone condition.** The closest pieces: `MoveKinds.mvDown_isCell_iff` (MoveKinds.lean:1043: a straight-down move to height h' stays a cell iff 1 − h' ≤ axis distance), `CylinderModel.surfPlace_inWall` (CylinderModel.lean:146: the surface point straight in at the cell's own height is inside), `ConeDynamics.Cell.setpoint_on_generatrix` (the normal foot on the cone), and `Model.apex_right_angle` (the cone's apex angle is 90°). None states the converse that matters.

**The elementary argument (agent's hand check, not proved in Lean).** Take a point at height h with axis distance r, on or outside the cone (r ≥ 1 − h). Straight across, at the same height and direction, the line meets the cone's surface at axis distance 1 − h, which exists exactly when 0 ≤ h ≤ 1. Straight down, at the same axis distance and direction, the line meets the cone's surface at height 1 − r, which exists exactly when r ≤ 1, and it is below the point because r ≥ 1 − h. So "both arms reach the cone" holds exactly for 0 ≤ h ≤ 1 and r ≤ 1: the outer bounds of the region are the cylinder of radius 1 and height 1 (this answers Will's "if this is true, then what are the outer bounds of expressionspace?" on this reading of his words, with each point's right angle taken in its own radial plane). Both arms then have length r − (1 − h), the departure; the two points they reach span a piece of the generatrix whose midpoint is ConeDynamics' setpoint. So every cylinder result above **would hold under the right-angle statement**, but the step is not in Lean. What would settle it: one Lean theorem, for a place on or outside the cone, "the vertical line through it meets the cone's surface at or below it and the horizontal ray toward the axis meets it, iff axis distance ≤ 1 and 0 ≤ height ≤ 1". His phrase "the points in expressionspace are cones" (each point a cone of its own) is not encoded in any form.

**Status of the cylinder results.** PROVED on W-088, which stands as a ruling. If the statement "there is no cylinder" is made a ruling, they hold only through the argument above, which is NEITHER until proved.

## 4. What survives the rulings untouched

- **The cone's shape, heights and directions** (Geometry, root): the place type, cone, apex, departure as a formula, poles, the cylinder and room volumes π/3, π, 2π/3; the room's slices equal the unit hemisphere's (Consequences E7c, root). Model, Coverage, StateLaw, Core (State Law and H1 as definitions; under the L3 hold).
- **One place against the cone**: separation, the normal foot and its depth (ConeDynamics CD1), sep² and tan of the half-width (WedgeLorentz WL3), `IsCell`, `relDep`, the two relative-departure measures and their comparison (DepartureMeasures), the three potentials (InsideInfluence II1), the shape field (ConeField CF3).
- **The bound the brief names**: inside the cylinder, a place beyond the surface at height h is at most h beyond it, with equality exactly on the wall (`Expressionspace.InWall.departure_le_height`, `CylinderModel.departure_le_height`), on W-088.
- **Everything about version records, persuasion and signals that moves no place**: StaleFactspace, PersuasionCoupling §1-6, SignalNoise §1-3, OutsideComplexity, VersionReadings2 (D), GatedSlide's persuadability record, CandidateLawFacts (fixed ring sites).
- **Fixed cells and frames**: FixedCells' encoding, presence-only configuration, collapse of the old bookkeeping, "cannot hold" verdicts; ConeField's generic field, response and back-action machinery and the coordinate translation.

## 5. Items whose status I could not settle

1. **Whether `Residual.StateSpace` and L3's gap are part of "the envelope measurement basis"** (W-085 to W-087 against W-087's agent-written binding that the residual volume stays). I marked Residual untouched; LEAN-SIDE item A has the conflict.
2. **Whether the frame translation answers W-090.** ConeField §4 is proved, but whether reading labels as occupants of fixed places is what Will means by "a fixed place" plus "coordinate transformation", and whether those occupants are "expression", is not said by him. Until then, I gave every moving-cell result STANDS ON A THROWN-OUT BASIS, even where its law has a translation.
3. **Whether `distA` (distance from A, CellRules) and tilt from A (`tanTilt`) fall with "the angle test from A".** The ruling names the pairing and the right-angle test of directions from A; it does not name distance or tilt from A. I counted tilt as part of the angle-test interior where it is used for it (MK2, CE2) and left `distA` alone.
4. **ConeDynamics' per-cell relaxation and conductance arithmetic (CD5, CD6):** the arithmetic survives, but it sits inside structures built for moving cells and wedge links; whether it is reusable on fixed cells is not checked in Lean.
5. **FixedCells has no independent review in its run folder**; its build and axiom record is the prover's own (lean-RESULTS.md:106-108).
6. **The build state as of now** was not re-checked: I did not run `lake`. The axiom files exist for every new module, and the run folders record successful builds against working-tree hashes. Any later edit would need a rebuild.

## 6. Counts

One count per row of the §2 tables: 102 rows. A row that carries two statuses (CD5, CD6, GS1, II2, DM1, FS3, CF6, FC8) is counted once, under the status named first in its status cell.

| Status | Rows | Count |
|---|---|---|
| PROVED | CD1, CD6, WL3, CL1, CL2, CL3, CL4, GS1, SF1, SF2, DM1, EX1, EX2, CY1, CY3, SN1, SN2, II1, II2, PC1, PC2, PC3, OC1, FS3, FC1, FC2, FC3, FC5, FC6, FC8, CF1, CF3, CF4, CF6, CF7, G1, MK4, CA1, VR3 | 39 |
| STANDS ON A THROWN-OUT BASIS | CD2, CD3, CD4, CD5, CD7, CD8, WL1, WL2, WL4, WL5, LM1, LM2, LM3, SL1, SL2, SL3, GS2, GS3, EX3, EX4, CY2, CY4, SN3, II3, II4, PC4, IO1-IO6, FS2, FS4, CN1-CN5, FC4, FC7, CF2, CF5, CE1-CE4, MK1, MK2, MK3, CA2, VC1, VC2, VC3, VR1, VR2 | 56 |
| REFUTED | none as a row's first status. FC8's theorems refute, for fixed cells, the slide, gated slide, gradient run, content step, orient step, aim law and the noise exhibit; this is recorded in SL1, GS2, II4, CN4, IO6, VC1 and SN3 | 0 |
| THROWN OUT | none: no row is itself removed by a ruling; the rulings remove bases (§0), and the rows built on them are counted above | 0 |
| NEITHER | SF3, II5, OC2, FS1, CF8, VC4 | 6 |
| n/a (stale prose) | LM4 | 1 |

**Build-root modules that now rest on a thrown-out basis (wholly or in part):** Interior, Consequences (E7d), CircleSegment, Lipschitz, RelDeparture, Arrangement, Boundary, DiminishingReturns, RelDepartureRecovery, FiniteSandwich, Cells, CellRules, WeekFacts, NeverRaisesInstances, Heredity, CellAdmissibility, Wedges, Attraction, ReachInSweep, ConeDynamics; Aperture in its theory use only.

Status: C-lean written at records/runs/20261110-inventory/C-lean.md; read-only sweep, no lake run, nothing committed.
