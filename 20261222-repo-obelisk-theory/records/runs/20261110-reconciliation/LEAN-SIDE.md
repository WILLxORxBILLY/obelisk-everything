# Reconciliation register, Lean side

Agent-written, 2026-11-10, by a read-only reader for the Claude Code session `62d1a55c`. No tracker issue. Nothing else in the repository was edited; no git writes. This file decides nothing and proposes no resolution; where a conflict is found it says only what kind of conflict it is.

**What was read (working tree, uncommitted state, 2026-11-10):** `theory/CURRENT-POSITION.md` (293 lines, with TC-032, TC-033 and TC-034 applied); `theory/changes/TC-032-archive-tent-and-envelope-measure.md`, `TC-033-cylinder-is-invariant.md`, `TC-034-nothing-inside-the-cone-withdrawn.md`; `theory/APPROVALS.jsonl` rows W-050, W-085 to W-089; `research/history/decisions.jsonl` rows 167 to 169; `theory/formalization/RULES.md`, `LEAN.md`, `STATUS.md`; `theory/proofs/CLAIM-MAP.md` (cylinder and drawing rows only); the build root `theory/proofs/lean/Obelisk.lean`; all 46 modules in `theory/proofs/lean/Obelisk/` (in full: Core, StateLaw, Geometry, Residual, Model, Coverage; headers, declaration lists and the cited passages of the rest). `git diff` shows uncommitted comment-only edits in `Geometry.lean`, `Cells.lean`, `CellAdmissibility.lean` and `MoveKinds.lean` (W-016 references replaced).

**Labels used.** *Will:* his typed words, quoted. *Approved text:* `CURRENT-POSITION.md`, quoted. *Agent:* every Lean docstring, every TC record's own prose, every APPROVALS `binding` field, and everything in this file outside quotation marks.

**Build root.** `Obelisk.lean` imports 27 modules: Core, StateLaw, Geometry, Residual, Model, Coverage, Interior, Consequences, CircleSegment, Lipschitz, RelDeparture, Aperture, Arrangement, Boundary, DiminishingReturns, RelDepartureRecovery, FiniteSandwich, Cells, CellRules, WeekFacts, NeverRaisesInstances, Heredity, CellAdmissibility, Wedges, Attraction, ReachInSweep, ConeDynamics. The other 19 are outside it: four committed (CandidateLawFacts, LevelMotionFacts, MoveKinds, WedgeLorentz) and fifteen untracked from today (listed in §2b). Below, **[root]** and **[out]** mark which.

**Status words.** *agrees*: the encoding says what the sentence says. *partial*: part of the sentence is encoded. *missing*: no Lean encoding. *stale*: the Lean (or its docstring) encodes an archived or withdrawn statement. *disagrees*: the Lean says something the sentence rules out. *n/a*: not a formal statement.

---

## 1. Approved sentence | Lean encoding | status

CP = `theory/CURRENT-POSITION.md`. Quotes are exact; "…" marks an elision inside a quoted sentence.

### §1 The reference

| # | CP | Approved sentence | Lean encoding | Status |
|---|---|---|---|---|
| 1 | 13 | "The model does not select the axiom." | `Spaces` (Core.lean:32-35): A is a field; nothing computes it [root] | agrees |
| 2 | 15 | "If the axiom under operative observation changes, so too does the interior space, definitionally." | `Spaces.space_injective` (Core.lean:37-39) [root] | agrees |
| 3 | 15 | "Holding an axiom as operatively constant (L1 = 1) while varying the edges of the local domain space would either invalidate that application of the model or reveal …" | none | missing |
| 4 | 17 | "L1 concerns whether that axiom is operative …" ; "The record does not supply an automatic identification or operativity detector." | `WindowData.L1 : Ax → M → Bool` (StateLaw.lean:72); no test [root] | agrees |
| 5 | 19 | "an invocation is one use of the model on one A's space over a stretch of moments. It names that A, or none (Absent)." | `Invocation` (Core.lean:43-47) [root] | agrees |

### §2 What the representation contains

| # | CP | Approved sentence | Lean encoding | Status |
|---|---|---|---|---|
| 6 | 23 | Will: "… it's "cells" and those are the fundamental units." "The cell is the one unit; expression and content are no longer units. [W-018]" | `Cells` (Cells.lean:105-113) [root]. The older units remain as Lean types and names: `Configurations M Content Expression` (Core.lean:75-84), `Placement Content Expression` (Geometry.lean:85-88), `exprInterior`, `ExpressedIn`, `Outermost`, `placesOf` (Interior.lean), each docstring-labelled "older units" / "unrenamed Lean identifiers" (Core.lean:75-78; Interior.lean:51-52) | agrees (older names kept, labelled) |
| 7 | 25 | "A cell is both what persists and what is placed; it is located at a point outside the cone with coordinates on the three axes, one point per moment at which it is present. [W-018]" | `Cells.place : Label → M → Place`, `Cells.present`, `Cells.outside` (Cells.lean:110-112) [root]. Agent note: the encoding gives every label a place at every moment, present or not (CylinderModel.lean:72-73 "absent labels parked at `restCell`") | agrees (with an encoding surplus) |
| 8 | 27 | "cells may sit exactly on the surface, except at the apex, which is A itself and reserved for A." … "The cell domain is height < 1." | `Place.Outside` (Geometry.lean:52-53), `Cells.height_lt_one` (Cells.lean:113), `cellDomS` (CellAdmissibility.lean:62-63) [root] agree. **`ConeDynamics.Cell` (ConeDynamics.lean:26-33) [root] does not:** `depth_nonneg : 0 ≤ depth` admits depth 0, i.e. an off-axis point level with A; `outside : depth < lean` excludes the surface; docstring line 15: "A cell of the law may leave the slab (`h < 0`)" | **disagrees** (ConeDynamics) |
| 9 | 29 | "An instance is a point-in-time observation of state. Observation and estimation are distinct from the state observed …" | `WindowData.gapStart`/`gapStop : Option ℝ`, "if shown" (StateLaw.lean:75-77) [root]; no Lean object named instance | partial |
| 10 | 31 | "A state at a moment is what the next moment depends on … Configuration … and trace … are named, readable parts, not an exhaustive definition … Agents, L1 and L2 are not part of a configuration." | No state type in root. Configuration = `Cells.present`/`place`; L1, L2 live in `WindowData`, not in `Cells` (agrees on separation). `ConeDynamics.MomentState`, `not_markov_on_configuration` (ConeDynamics.lean:958-1004) [root]: a witness under a candidate law that configuration alone does not fix the next configuration. The predictive-sufficiency drafts (StateKernel, StateProbability) are in `theory/formalization/draft/`, outside `theory/proofs/lean/` (LEAN.md:86-169) | partial |
| 11 | 33 | "The general theory uses moments in order and nothing more … Moments are not a fourth axis." | `[LinearOrder M]` throughout StateLaw; `Point := EuclideanSpace ℝ (Fin 2) × ℝ` (Geometry.lean:176) [root] | agrees |
| 12 | 35 | "an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell. … An agent is not one cell and not a cluster of cells." | `Agents.target : Agent → M → Pattern`, `GoalDirected`; no agent-to-cell field (Core.lean:51-73) [root] agrees. Bearing on it: `ConeDynamics.Cell.setpointDepth` and `setpoint_on_generatrix` (ConeDynamics.lean:48, 123-127) [root], a setpoint `s*` attached to each cell; `VersionCandidates` candidate (1) `aim : ℕ → Label → Place` [out], self-flagged (VersionCandidates.lean:48-53); `VersionReadings2` reading (A) needs `moves : Agent → Set Label` [out], self-flagged (VersionReadings2.lean:49-55). See §3, item F | agrees (Core); cell-attached targets in tension (see §3 F) |
| 13 | 37 | "Agents may contain smaller agents. [S48] … what it does mean is not yet said." | `Agents.nestedIn` with no properties (Core.lean:71) [root] | agrees |
| 14 | 39-45 | The three axes; "The input pole does not necessarily lean toward constitutive. [S40]" | `Place` (Geometry.lean:40-45); T13 `input_at_every_height` (Geometry.lean:169-171), stated over [0,1] (RULES T13 note) [root] | agrees |
| 15 | 47 | "These are the primitive pairs. …" | — | n/a |
| 16 | 49 | "direction around the axis gives the local/global and input/output mix. Distance beyond the cone's surface is the cell's departure. … A cell's direction may change between moments" | `Place.direction`, `Place.departure` (Geometry.lean:42, 56); `Cells` has no ray or azimuth field (Cells.lean:22-25) [root] | agrees |
| 17 | 51 | "The poles sit a quarter-turn apart: global 0°, output 90°, local 180°, input 270°." | `globalDir`, `outputDir`, `localDir`, `inputDir` (Geometry.lean:60-63) [root] | agrees |
| 18 | 53, 57, 59 | "Height is the continuum between materiality and constitutiveness." "height is a true scale from 0 (material end) to 1 (A) …" | `Place.height_mem : height ∈ Icc 0 1` (Geometry.lean:44); `apexPt := (0, 1)` (Geometry.lean:185) [root] agree. **ConeDynamics' level motion takes height below 0:** LevelMotionFacts.lean:28-30 [out] proves "depth exceeds 1 (height below 0) **iff** …" for `Cell.move` of ConeDynamics [root] | **disagrees** (ConeDynamics law) |
| 19 | 55 | "The apex is A." | `apexPt`, `cone_top` (Geometry.lean:185, 203) [root]; LEAN.md:82: "'The apex is A' as a proposition" is listed under "Not yet in Lean" | partial |
| 20 | 61 | "Departure is still measured from the surface at the cell's current height (d = r − (1 − h)); the measuring frame is A … Departure measures compatibility: zero departure is full, and greater departure is lower. A cell is compatible with A when it can be placed in A's space at all. Whether departure should be read along the ray from A through the cell (reading (c)) is not ruled." | `Place.departure` (Geometry.lean:56); `CompatFn` and T12 (Geometry.lean:133-142); frame from A: `Interior.fromA` (Interior.lean:179), `distA` (CellRules.lean:240), `tanTilt` (Cells.lean:317) [root]; placeability for cells = `Cells.outside` + `height_lt_one`. Reading (c) candidates, none adopted: `relDep` (MoveKinds.lean:109), `relDepCone`, `relDepRoom` (DepartureMeasures.lean:66, 74) [out] | agrees |
| 21 | 63 | "The formal model and its applications must remain distinguishable. …" | — | n/a |
| 22 | 65 | "The record specifies a right-cone reference and distinguishes it from later enclosing or diagnostic shapes. The interior is not modelled independently; its accounted part is fixed by the expressions through the self-duality of the reference cone." | `cone` (Geometry.lean:179); `exprInterior` (Interior.lean:329) from places only; self-duality `dualIn_cone`, `roundCone_one_selfDual` (Consequences.lean:139) [root] agree. Bearing on it [out]: InsideToOutside puts "facts" at places inside the cone and runs the duality the other way (InsideToOutside.lean:37-39); ContentLink gives those facts weights "standing in for its content" (ContentLink.lean:28-31); FactSaturation. All self-labelled "ADDED candidate encoding and adopts nothing". TC-034 line 64 lists this CP sentence as a "close relative of the withdrawn statement", kept | agrees (root); out-of-root candidates go beyond it |
| 23 | 67 | "the cone has unit height, base radius 1 and 45° sides, the same for every A." | `cone`, `coneRadius`, `volume_cone` (Geometry.lean:48, 179, 248); `apex_right_angle`, `slant_sqrt_two` (Model.lean:104-107) [root] | agrees |
| 24 | 69 | Will: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." [W-088] | `cylinder := {p \| 0 ≤ p.2 ∧ p.2 ≤ 1 ∧ ‖p.1‖ ≤ 1}` (Geometry.lean:182) [root] matches the session's reading in W-088's binding (agent: "radius 1 standing on the cone's base edge and rising to the height of A"). Its docstring is **stale**: "Will's fixed cylinder: the cone's base circle, up to the apex height (G11 candidate)." (Geometry.lean:181); also Geometry.lean:173, 267; Residual.lean:73-74 "the cylinder is a chosen cutoff (Will) and a candidate, not theory"; Consequences.lean:20-22 "The cylinder stays a candidate, not a selected rule (G11)"; Interior.lean:1865 "Will's cylinder as an admissible drawn state space (used only as a drawing)". **No root structure encodes the cylinder as an invariant** (no bound on `Cells`, none on `StateSpace`); RULES.md:3 (agent): "No row of this file encodes the cylinder yet." [out] `Expressionspace.WallCells` (`inside_wall`, Expressionspace.lean:115-116), `CylinderModel.ModelCells` (CylinderModel.lean:103) encode "every cell inside the cylinder" and their docstrings call that Will's ruling, which W-088's binding and TC-033 say is not decided (§3, item D) | stale (root docstrings); missing (root encoding); **disagrees** (out-of-root docstrings vs TC-033) |
| 25 | 71 | "the residual space is the state space minus the cone. The residual volume is volume(state space) − volume(cone). This geometric state space is the enclosing region determined from the configuration … It surrounds the cone and the configuration's expressions, stays between base and apex levels, and has finite volume. … Its drawing rule stays open (§12). … Containment of every cell is not settled …" | `StateSpace` with `cone_subset`, `slab`, `finite` (Residual.lean:26-31); `residual`, `residualVolume`, T9 `residualVolume_eq` (Residual.lean:38-55) [root] agree. **"determined from the configuration"**: `StateSpace` takes no configuration argument; the only root maps from places to a state space are `drawn Dr X := Dr (X ∪ cone)` and `gapOf` (Interior.lean:990-995), the closure-type drawing machinery of the archived basis. Containment: `StateSpace` does not encode it (agrees with "not settled"); `drawn` does (RULES A6: "`drawn` does"). "(§12)" points to §12, whose drawing-rule paragraphs (lines 277, 279) are now empty; Residual.lean:9-10 repeats "The drawing rule for the state space stays open (§12)" | partial (see §3, item A) |
| 26 | 73 | "The early account treats the reference surface as theoretical and approachable, rather than a completion that must actually occur. …" | none in root; [out] `FollowsSlide.departure_never_reached_but_approached` (SlideLaw.lean:48) under a candidate law | n/a |
| 27 | 75 | "no rule on whether the gap reaches zero. H1 (hypothesis): "the surface is an asymptotic limit." [S50]" | `H1_SurfaceAsymptoticLimit (gap : M → ℝ) : Prop := ∀ s, 0 < gap s` (Core.lean:120-122) over an abstract gap history; T9 leaves zero open (Residual.lean:43-44); LEAN.md:74 encoding choice 6 [root] agree. **Every root use of H1 is on a drawn gap**: `H1_iff_interior_hull`, `H1_iff_interior_shadow` (Interior.lean:1791-1803), `Cells.H1_iff_interior_hull` (Cells.lean:271-276), W17 `H1_interior_of_H1`, `H1_not_imp_exprReading` with the cylinder as drawing (Interior.lean:1843-1895), `model_H1_hull` (Interior.lean:2061): RULES §E3 T31/T32, archived. [out] `SlideLaw.FollowsSlide.H1` (SlideLaw.lean:538-549) and GatedSlide's `H1`: the gap is `unionGap` of tent, sector or sweep | agrees (definition); stale (all uses) — §3, item C |

### §2a The interior

| # | CP | Approved sentence | Lean encoding | Status |
|---|---|---|---|---|
| 28 | 79 | "The adoption covers the core and the conditional outside links. It does not select a drawing rule." | Interior.lean header, lines 17-20 [root]: "**Outside links, RULED as CONDITIONAL theorems only (W12-W17).** … `convexHull`, `shadowCl` and `reach` below are CANDIDATE drawing rules, not selected" | stale (outside links archived by TC-032; no archive note in the file) |
| 29 | 79 | "The occupant is the cell (TC-020); "expression" below is the adoption's own wording and reads "cell" except where a bullet is marked inapplicable to cells." | Lean keeps "expression" names (`exprInterior`, `ExpressedIn`, `Placement Ct Ex`, `iotaE`); cell forms are wrappers in Cells.lean (lines 26-29). See §3, item G | agrees (names labelled) |
| 30 | 81-85 | "`⟨⟨q,p⟩⟩ = ⟨x_q,x_p⟩ + (1 − h_q)(1 − h_p)`." "An expression opposes a place when this pairing is negative." | `pair` (Interior.lean:73), `fromA` (179), `Opp` (183) [root] | agrees |
| 31 | 87-89 | "`I(σ) = {q ∈ cone : for every expression e in config(σ), ⟨⟨q,place(e)⟩⟩ ≥ 0}`." | `exprInterior` (Interior.lean:329) [root] | agrees |
| 32 | 91 | "The interior residual is `cone \ I(σ)`. Its volume is `IRV(σ)`. Its share of the cone is `ι(σ) = IRV(σ)/(π/3)`, in `[0,1]`." | `irv` (Interior.lean:427), `iotaE` (430), `iotaE_mem` [root]. Agent note: Lean's capitalised `IRV C`/`iota C` (Interior.lean:468-472) is a different, drawing-dependent quantity ("F1's drawing-dependent interior residual of a drawn region `C`"); the text's IRV(σ) is Lean's lowercase `irv` | agrees (naming hazard) |
| 33 | 95 | "The interior residual is zero exactly when every expression has zero departure." | `irv_eq_zero_iff`, `interior_residual_zero_iff` (Interior.lean); `Cells.irv_eq_zero_iff` (Cells.lean:156) [root] | agrees |
| 34 | 96 | "One expression carves at most half the cone." | `carved_single_le_half` (Interior.lean); `Cells.share_single_le_half` (Cells.lean:182) [root] | agrees |
| 35 | 97 | "… For cells (TC-020) the ordering that holds is tilt dominance …" | `exprInterior_rayDom`; `exprInterior_tiltDom` (Cells.lean:87) [root] | agrees |
| 36 | 98 | "Fixed-ray encoding, inapplicable to cells … only each content's outermost expression affects the interior." | `exprInterior_outermost`, `_iInter`, with hypothesis `hR : P.OlderEncodingFixedRay` (Interior.lean, TC-030 note lines 43-48) [root] | agrees (labelled) |
| 37 | 99 | "… a single cell moving inward can raise the interior residual, and a turn raises it with no appearance, cessation or tilt change (witnesses in Obelisk/Cells.lean). The Lean theorems stand for the fixed-ray encoding." | `interior_two_routes` with `hR`; `cell_departure_bookkeeping_fails` (Cells.lean:709), `cell_turn_raises_irv` (Cells.lean:803) [root]. Also, not in the text: `Cells.interior_two_routes_cell_dir` (CellRules.lean:648-662) [root], "Two routes for the interior residual, cells, azimuth free … No finiteness and no drawing rule. Replaces T24 under Will's free-azimuth answer." (route list: ceased, or persisted and "turned in") | agrees; a current cell result sits in a module filed as a drawing module (§2a, CellRules) |
| 38 | 100 | "The direction-closure certificate orders interior residual without selecting an outside drawing rule. For cells this is the ordering that survives." | `interior_certificate`, `irv_certificate`; `Cells.irv_certificate` (Cells.lean:194) [root] | agrees |
| 39 | 102 | "The interior share is never a reading. It does not enter L3, V or the State Law. It is not called compatibility." | StateLaw.lean has no ι; `CompatFn` is separate (Geometry.lean:133); InsideToOutside uses "Admits", not "compatible" (InsideToOutside.lean:39-42) | agrees |
| 40 | 102 | "The circle-segment formula is proved for one expression at height below 1 with positive departure, and its sharp Lipschitz bound in relative departure ρ ≥ 0 is proved." | `interior_share_single` (CircleSegment.lean); Lipschitz.lean:6-12 [root] | agrees |
| 41 | 102 | "The meaning of the 45° angles remains open." | `restingInterior_iff`, `mirror_iff` (Interior.lean); `selfDual_only_slope_one` (Consequences.lean:143); Aperture.lean [root]: proved facts, no meaning chosen | agrees |
| 42 | 102 | "… at the level of the theory identity is by label ("same cell", W-026)." | `Cells` label (Cells.lean:105-107) [root] | agrees |
| 43 | 102 | "The outer state space still contains the cone." | `StateSpace.cone_subset` (Residual.lean:29) [root] | agrees |
| 44 | 102 | "A remains the apex and is not computed from the expressions." | `apexPt` constant (Geometry.lean:185) [root] | agrees |
| 45 | 102 | "The circle-segment formula's domain, height below 1, is the whole cell domain (W-020)." | RelDeparture.lean:6-8 (height < 1); `Cells.height_lt_one` [root]. Boundary.lean's height-1 results (lines 8-9) are about non-cell places | agrees |
| 46 | 104 | "The earlier no-interior wording and the competing independent-interior proposal remain history. …" | — | n/a |

### §3 Activation

| # | CP | Approved sentence | Lean encoding | Status |
|---|---|---|---|---|
| 47 | 108 | Will: "activation is what L2 is measuring." and "L2 is a degree": "a system of identical cells at activation x has L2 = x whatever their number. Whether a cell with activation 0 is present in the configuration is open (D13)." | none: no cell carries activation; L2 is received (StateLaw.lean:73). The activation-0 question touches only `stateless_of_unexpressed`, labelled older units (Core.lean:94-99) | missing (consistent with W-055) |
| 48 | 110 | Note W-082 (Will): "… how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential …" ; W-083: "nothing in the theory requires human domain" | none (no method approved, per CLAUDE.md). [out] modules state that their quantities are not activation: StaleFactspace.lean:38-40, PersuasionCoupling.lean:53-56, SignalNoise.lean:25-29 | missing (by design) |
| 49 | 112 | "A system can be highly activated with positive, zero, or negative L3." | `WindowData.L2` and L3 independent; `reading_props_wf` (StateLaw.lean:334-339) [root] | agrees |
| 50 | 114 | "**L2 itself is the system-level scalar.**" | `WindowData.L2 : Option L2Val` (StateLaw.lean:74) [root] | agrees |
| 51 | 116 | "Known zero and missing evidence are not interchangeable." | `Option.none` vs `some 0`; `L2Zero` (StateLaw.lean:107); LEAN.md:68 [root] | agrees |
| 52 | 118 | "known L2 lies in [0, 1]; while A is operative, 0 < L2 ≤ 1." | `L2Val := Icc 0 1` (StateLaw.lean:25); T7 `wellFormed_iff_agree` (360) [root] | agrees |
| 53 | 120 | "the theory receives L2 as one value per window, or missing, and never computes it." | `WindowData.L2` field (StateLaw.lean:73-74) [root] | agrees |
| 54 | 122 | "Agents are where an application may break L2 down …; L2 is never computed from agents in the theory." | `Agents` has no L2 (Core.lean:62) [root] | agrees |

### §4 Signed change and the product

| # | CP | Approved sentence | Lean encoding | Status |
|---|---|---|---|---|
| 55 | 126 | "**L3 is the normalized signed change in residual volume.**" | `WindowData.rawChange := gapStart − gapStop` (StateLaw.lean:109-113); `WindowData.L3 n := rawChange.map n.toFun` (115-116) [root]. The gap fields are bare `Option ℝ` (75-77); nothing types them as `residualVolume`. In root the gap fields are tied to a volume only through drawn gaps: `L3_of_gaps`, `two_routes_window` with `gapOf Dr` (Interior.lean:1342-1361). [out] `SlideLaw.L3_nonneg`, `windowL3_nonneg` (SlideLaw.lean:515-536) on `unionGap` of tent, sector or sweep | agrees with the text; gap = residual volume not encoded; **conflicts with Will's later explanation** (§3, item B) |
| 56 | 126 | "The governing dynamics are a separate object: the law that drives that change." | `Dynamics M St := (M → St) → Prop` (Core.lean:105-107) [root] | agrees |
| 57 | 128 | "Formal L3 is bounded to `[-1,1]`. Raw signed change supplies the measurement. An explicit normalization produces L3. No normalization formula … is selected here." | `Normalization` (StateLaw.lean:28-32); `stdNorm` "used only to exhibit readings (not selected)" (Model.lean:21); `cylinderNorm` "candidate … not theory" (Residual.lean:67-74) [root] | agrees |
| 58 | 130 | "if the gap has shrunk, L3 is positive. L3(W) = n(gap at t′ − gap at t). [S45]" | T6 `L3_pos_iff` (StateLaw.lean:349-354) [root] | agrees with the text; **conflicts with Will's later explanation** (§3, item B) |
| 59 | 132 | "every normalization gives 0 for no change, rises strictly, and stays in [−1, 1]. No formula is selected." | `Normalization.map_zero`, `strictMono`, `bounded`; `eq_zero_iff`, `pos_iff` (StateLaw.lean:28-51) [root] | agrees |
| 60 | 136 | "`V = L2 × L3`" | `outcome`: `.reading x y ((x : ℝ) * y)` (StateLaw.lean:146) [root] | agrees |
| 61 | 138 | "A reading represents state over a window. A single record is an instance, also called a snapshot. It is not a reading." | `Window.lt : start < stop` (StateLaw.lean:59); `L3Readable` needs both records (119) [root] | agrees with the text; bears on Will's "L3 is measured at a single moment" (§3, item B) |
| 62 | 140 | "A reading belongs to its stretch and is never added to another; there is no additivity requirement on readings (Will: "No")." | no additivity of readings anywhere. (Agent note: `unionGap_union` (Wedges.lean:30-37) adds drawn gaps across cells, not readings) | agrees |
| 63 | 142 | "a known positive L2 means the window's A is operative. … wherever L2 is known, L1 = 1 exactly when L2 > 0." | `Incompatible` (StateLaw.lean:124-126); T7 [root] | agrees |
| 64 | 144 | "an incompatible pairing … is contradictory data. It gets no verdict and is flagged; this is checked first." | `WellFormed`, `verdict … (_ : D.WellFormed)` (StateLaw.lean:129, 151); `model_incompatible` (Model.lean:98) [root] | agrees |
| 65 | 148 | "W = (t′, t] as written. … the record at t′ supplies only the starting gap." | `Window.Mem` (StateLaw.lean:62-63); `gapStart` [root] | agrees |
| 66 | 152 | "L3 is read from what the two records show; record accuracy is each application's measurement matter." | gap fields "if shown"; T11 `L3_of_accurate` (StateLaw.lean:380-383) [root] | agrees |
| 67 | 156 | "L3 is read from the record at the start and the record at the end of the window only." | `WindowData` has exactly two gap fields [root] | agrees |
| 68 | 162 | "Let W = (t′, t] be a window. A window lies inside one invocation." | `WindowData.axiomA : Option Ax`, one value per window (StateLaw.lean:68-70) [root]; `WindowData` is not linked to `Invocation` (no use of `Invocation` outside Core.lean); RULES A3 (span membership) has no Lean counterpart found | partial |
| 69 | 164-169 | "Reading(W) is defined **if and only if** all four conditions hold: …" | `ReadingDefined` (StateLaw.lean:122); `outcome_reading_iff` (233) [root] | agrees |
| 70 | 171 | "If defined: V(W) = L2(W) · L3(W) ∈ [−1, 1], and V(W) = 0 ⇔ L3(W) = 0." | `reading_props_wf` (StateLaw.lean:334-339) [root] | agrees |
| 71 | 173-177 | "**Absent:** … **Inoperative:** … **Unsigned:** … including fewer than two records." | `IsAbsent`, `IsInoperative`, `IsUnsigned` (StateLaw.lean:132-136); T1 `exactly_one` (255) [root] | agrees |
| 72 | 179 | "Windows are cut at every change of L1, so L1 is constant on every window." | `WindowData.cut` (StateLaw.lean:79); `off_iff_all_off` (169); T16 `window_cover` (Coverage.lean:17-31) [root] | agrees |
| 73 | 183-185 | "Known L2 = 0 with L1 = 1 is an incompatible pairing, not a reading." "Zero net change is a valid reading." | `model_incompatible`; T5 `L3_eq_zero_iff` (StateLaw.lean:342-347) [root] | agrees |
| 74 | 187 | "The product does not specify the law that drives the change. … A relation between L2 and L3 needs its stated assumptions …" | no law linking L2 and L3 (RULES.md:37) [root] | agrees |

### §5 to §8

| # | CP | Approved sentence | Lean encoding | Status |
|---|---|---|---|---|
| 75 | 193 | "L2, available capacity, supplied work, required work, and change in residual volume are distinct quantities." | `Capacity`, `SuppliedWork`, `RequiredWork` as separate types (Core.lean:111-113) [root] | agrees |
| 76 | 195 | "Density describes the energy required to reduce a unit of residual space." | `Density` (Core.lean:114-116) [root] | agrees |
| 77 | 197-199 | residual forms; blister, boyle, bruise, bomb | — | n/a |
| 78 | 205-221 | §6 (compatibility is not entailment; S52 approval of RULES.md) | — (S52 is the approval of RULES.md itself) | n/a |
| 79 | 227-243 | §7, §8 | — | n/a |

### Retained statements and §12

| # | CP | Approved sentence | Lean encoding | Status |
|---|---|---|---|---|
| 80 | 255 | "A fixed reference for an experiment and the general rule that a mapped space has an invariant operative axiom are different scopes." | `Spaces` (Core.lean) [root] | agrees |
| 81 | 259 | "Stigmergy — open conjecture … Its formal integration and proof remain open." | none (LEAN.md:83 "Wait for Will") | missing (expected) |
| 82 | 263 | "Internal motion, directional circulation, and endogenous cycles appear as strong unproved implications … Their mapping remains unresolved." | none as theory. Bearing on it: `azimuth_invariant`, `cell_azimuth_wind_zero` (ConeDynamics.lean:1025-1034) [root], zero winding under the 2026-11-09 candidate law | missing (a candidate-law fact bears on it) |
| 83 | 267 | conscious-receptor and Tenet condition | — | n/a |
| 84 | 269 | "No particular trace mechanism, target-update law, prototype coefficients or normalization formula is selected …; trace-sensitive geometry is not adopted." | `Normalization` class; `Agents.target` per moment, no law (Core.lean:56-58); ConeDynamics' coefficients are parameters of a non-adopted law [root] | agrees |
| 85 | 271 | "At fixed endpoints the measurement is a function of configuration. Equal endpoint configurations therefore give equal L3 when a common measurement functional and a common normalization are used. …" | In root, L3 is a function of the two gap numbers (StateLaw.lean:109-116), so equal gaps give equal L3. The step "measurement is a function of configuration" is encoded in root only by `gapOf Dr X` / `unionGap` (Interior.lean:994; Wedges.lean), the archived drawing basis. The draft StateKernel (outside `proofs/lean`) has "`gap` as a function of configuration" (LEAN.md:105) | partial |
| 86 | 273 | "The cell rulings … settle the unit (the cell), the withdrawal of height and azimuth fixity, the occupant domain (height below 1), the measuring frame …, L2 as activation and as a degree, and cell identity by label. They leave open … two cells at one point ("unclear") …" | `Cells` (no ray, `height_lt_one`, labels); nothing forbids two labels at one place (no injectivity field) [root] | agrees |
| 87 | 275 | "The theory itself does not say how cells move. [W-050]" | Core.lean:60 "Nothing here says how cells move (W-050)" [root] agrees. ConeDynamics [root] encodes the 2026-11-09 level motion `Cell.move` (ConeDynamics.lean:296-321), docstring line 13: "W-050 keeps this law a hypothesis under test. Nothing here adopts it." The hypothesis sentence W-050 bound ("That cells move down the slope of the extra room around the cone is a hypothesis under test …") was moved to history by TC-032 (TC-032 line 53). Same pointer: LevelMotionFacts.lean:21 [out] | stale (pointer to archived sentence); the law is not adopted |
| 88 | 281 | "No formula is selected. [S45]" | as row 57 | agrees |
| 89 | 283 | "The geometric state space surrounds the cone and the configuration's expressions, stays between base and apex levels, and has finite volume. Its drawing rule stays open (§12); configuration-dependence is retained. [S50; S54] Containment of every cell is not settled (W-029)." | as row 25: `StateSpace` has no configuration; "configuration-dependence" is encoded only by the archived `drawn`; "(§12)" now points at empty lines | partial (see §3, item A) |
| 90 | 285-293 | reading organization; source coverage; publication status | — | n/a |

---

## 2. Reverse direction

### 2a. Build-root modules that encode things no longer in the theory

Agent finding: none of the root modules below carries an archive note in its own file. The archive notes are in RULES.md:138 (§E3), LEAN.md:226 (§7) and CLAIM-MAP.md (rows at lines 87, 389, 412). LEAN.md:226 names the "drawing modules" as "CellRules, WeekFacts, NeverRaisesInstances, Heredity, CellAdmissibility, Wedges, Attraction, ReachInSweep, ConeDynamics".

| Module | What it encodes that is archived or withdrawn | Still-current content inside it (agent observation) |
|---|---|---|
| **Interior.lean** | §10 onward: `drawn`, `gapOf`, `Encloses`, `DomResp` (990-1035); the hull, `shadowFun`/`shadowCl` (the tent, 1163-1197), `reachCl` (1214-1225); W12 `two_routes`, `growth_routes`, `L3_of_gaps`, `two_routes_window` (1322-1361, L3 read from drawn gaps); W13 `residuals_oppose_needs_mixed`; HY-W; W14 zero sets; W15 total gap; W16 `H1_iff_interior_hull/shadow`; W17 `H1_interior_of_H1`, `SCyl` (the cylinder "used only as a drawing", 1865), `cyl_gap`, `H1_not_imp_exprReading`, `cyl_iota_one`; models including `model_H1_hull` (2061). Header lines 17-20 still say "RULED as CONDITIONAL theorems" and "CANDIDATE drawing rules". All of this is RULES §E3 (T27-T32), archived by TC-032 (W-086) | the core T18-T26 (pairing, `exprInterior`, `irv`, `iotaE`, `Cdir`, certificates); `dualIn`, `carvedCore`, `irv_zero_iff` are used by archived W17 but are drawing-free mathematics |
| **Cells.lean** | the hull and shadow restatements `gap_eq_zero_iff_hull/shadow`, `zero_sets_agree_*`, `gap_nonneg_hull`, `gap_pos_iff_irv_pos_hull`, `totalGap_*`, `H1_iff_interior_hull` (206-276); the hull-gap witnesses `hull_gap_cellP'_le`, `hull_gap_cellP_ge`, `cell_move_share_rises_hull_gap_falls`, `moveModel_gap_falls`, `cell_tilt_bookkeeping_fails_hull`, `cell_residuals_oppose_single` (492-731): witnesses against archived T27/T28 | `Cells`, `TiltDom`, the interior restatements, `cell_departure_bookkeeping_fails`, `cell_turn_raises_irv` (cited by CP line 99) |
| **CellRules.lean** | union rules, A-dominance, the sector two-routes for cells, the mixed move, direction-only rules (W-021's exclusion), one-cell hull/shadow/sector gap formulas. Header lines 10-12: "the shadow rule and the sector rule are the two in front" | `distA` (240, the measuring frame from A, W-022); `Cells.interior_two_routes_cell_dir` and `_growth_` (648-668, drawing-free, "Replaces T24") |
| **WeekFacts.lean** | candidate-rule facts on tent `shadowOf`, sector `Sec`, sweep `sweep`; line 16: "The drawing rule is **not selected** (tent is a testing default only)" | item 5 (#19 T3): `lpair_eq_pair_reflectA`, `irvL_eq_irv`, `iotaL_eq_iotaE` (interior measured from A, no drawing) |
| **NeverRaisesInstances.lean** | never-raises for tent, sector, sweep; lines 15-16: "the tent is a testing default only" | — |
| **Heredity.lean** | heredity of tent, sector, sweep; the package's covered-cell selection; lines 13-14: "the tent is a testing default only, W-031" | — |
| **CellAdmissibility.lean** | never-raises restated for cells under tent, sector, sweep | `cellDom`, `cellDomS` (59-63), the cell domain |
| **Wedges.lean** | wedges of drawn regions; `unionGap` additivity for the three drawings (lines 11-12: "for the three candidate drawings … none is selected") | `halfWidth`, `wedge`, `WedgesApart` as geometry of one place (used by ConeDynamics, MoveKinds) |
| **Attraction.lean** | two cells never push apart under "the declared synthetic law of W-030 (each cell moves to shrink the drawn region fastest)" (lines 10-11) for the three drawings | — |
| **ReachInSweep.lean** | W-040 "The four" (line 6); line 29 quotes W-031: "Keep the tent as the working default; let a test on real motion decide the drawing." | — |
| **ConeDynamics.lean** | the 2026-11-09 level motion `Cell.move` (296-321), with height allowed below 0 and depth 0 allowed (rows 8, 18); `tentGap_adds` (283-288, "the tent gap adds"); Field quiescence, conductance, persuadability (512-610); line 13's W-050 pointer to the archived hypothesis sentence (row 87). Its `Cell.gap` (45) is "Setpoint distance `g = d / √2`", a per-cell number with the same name as the residual-volume gap | `not_markov_on_configuration` (982) bears on CP line 31 |
| **Geometry.lean** | docstrings calling the cylinder a candidate: lines 173, 181, 267 | everything else |
| **Residual.lean** | lines 72-74: "the cylinder is a chosen cutoff (Will) and a candidate, not theory" (the cylinder itself; `cylinderNorm` as a normalization is still a candidate under "No formula is selected") | `StateSpace`, `residualVolume`, T9 |
| **Consequences.lean** | lines 20-22: "Will's candidate cylinder"; "The cylinder stays a candidate, not a selected rule (G11)" | E7a `gap_change_le`, E7d |
| **Core.lean** | nothing archived. `Configurations`, `HasState`, `stateless_of_unexpressed` encode the older units, labelled | `H1_SurfaceAsymptoticLimit` stands as written |

**Resting on W-016 (withdrawn by W-089):** no root definition or theorem. In the working tree the comment references were replaced (Geometry.lean:26-27, 76-77; Cells.lean:11; CellAdmissibility.lean:8-9, 59, 62; MoveKinds.lean:104). Cells.lean:9 and CellRules.lean:6 cite "W-016 to W-029" as the batch of 2026-10-22 rulings, without stating the withdrawn rule. TC-034's own record, line 62, says these Lean docstrings were "held … To be done once that session says they are finished". The working tree shows them done, so that line of TC-034 no longer describes the state.

Not affected by the archive (agent reading): StateLaw, Model, Coverage, CircleSegment, Lipschitz, RelDeparture, Aperture, Arrangement, Boundary, DiminishingReturns, RelDepartureRecovery, FiniteSandwich.

### 2b. Out-of-root modules, and the theory sentence each bears on

Four committed, older:

| Module | Bears on | Note |
|---|---|---|
| CandidateLawFacts | CP 275 (motion) | consequences of the 2026-11-09 candidate law; "adopts nothing" (lines 7-14) |
| LevelMotionFacts | CP 27, 59, 275 | proves the level motion leaves the slab (lines 26-30). Line 16 calls ConeDynamics "a private structure of the untracked `ConeDynamics.lean`": stale, because ConeDynamics is now committed (ce12dcf) and in the build root. Line 21 repeats the W-050 pointer. It measures against `drawn`, `gapOf`, `shadowOf`, `sweep` (archived basis) |
| MoveKinds | CP 49, 61, 275 | five one-cell moves; drawing columns archived (CylinderModel.lean:39-40); `IsCell`, `relDep` current-relevant |
| WedgeLorentz | — (wedge geometry of the 2026-11-09 audit) | wedges are drawing machinery; `OutBelow` excludes the surface (lines 17-22) |

Fifteen untracked, from today. Every one says "ADDED candidate encoding, adopts nothing".

| Module | Bears on (CP line) | Status against the theory text |
|---|---|---|
| Expressionspace | 25, 27, 69 | `InWall`, `exprRegion`, `WallCells` (101-116) encode "cells inside the cylinder" and call it his ruling (lines 17-18: "that cells sit inside it is his ruling"); W-088's binding and TC-033 line 73 say it is not decided (§3 D). The carrier note at lines 19-22 ("it is not yet in `theory/APPROVALS.jsonl` or `theory/CURRENT-POSITION.md`") is stale: W-088 is in APPROVALS (row 134) and CP line 69. The drawn-volume sections are self-labelled archived (31-41) |
| SlideLaw | 75, 126, 130, 275 | candidate law. `L3_nonneg`, `windowL3_nonneg` (515-536) and `FollowsSlide.H1` (538-549) are stated on `unionGap` of tent, sector, sweep (`Drawing`, 367-377): the archived basis. Its own header has no archive note; CylinderModel.lean:37-40 says these sections "belong to that killed work" |
| GatedSlide | 75, 126, 275 | the slide with a persuadability gate; transfers SlideLaw's `L3_nonneg`, `windowL3_nonneg`, `H1` "each for all three built drawings" (line 46): same archived basis, no archive note in its own header |
| StaleFactspace | 35 (indirectly), 110 | factspace versions per cell; says persuasion "is not L2 activation" (38-40); constrains no places |
| DepartureMeasures | 61, 69 | `relDepCone`, `relDepRoom` (66, 74): two readings of relative departure, neither selected (lines 14-16). Carrier note lines 17-19 ("Ledger only; not yet in `theory/APPROVALS.jsonl` or `CURRENT-POSITION.md`") is stale |
| VersionCandidates | 35, 275 | candidate (1) attaches an aim to a cell's label; the module flags its tension with CP line 35 (48-53). Drawn-volume results (`aim_can_raise`, `*_volume_le`) on the archived basis |
| VersionReadings2 | 35, 37, 275 | reading (A) fills `Core.Agents.target` but needs a `moves : Agent → Set Label` map, "exactly the agent-to-cells map that `Core.Agents` deliberately leaves out" (49-53); flagged as a meaning question. Drawn-volume `agent_can_raise` on the archived basis |
| CylinderModel | 25, 27, 69 | `ModelCells` (103) = `WallCells`; lines 21-22: "**That cells sit inside the cylinder is his ruling.**" Disagrees with W-088's binding / TC-033 (§3 D). It keeps the surface question open (24-31) and proves no drawn-volume results (37-42) |
| PersuasionCoupling | 35, 110 | persuasion gate between cells; "Activity is not activation" (53-56); no drawing |
| SignalNoise | 110 | distinguishability; rejects Gemini's "Activation" wording as conflicting with W-082/W-083 (25-29) |
| InsideInfluence | 65, 75, 275 | potentials whose gradient step is the slide; "the edges never meet" read as positive potential at every finite moment (53-56): touches the H1 wording (CP 75) by analogy only; no drawing |
| OutsideComplexity | — (no CP sentence; Gemini-thread belief) | candidate complexity measures; "The theory defines no measure of complexity." (31) |
| InsideToOutside | 65, 91, 102 | facts at places inside the cone, `factDual` (37-39); possible only since W-089. Goes beyond CP 65 "The interior is not modelled independently" and CP 91 "This construction does not give the interior independent contents" if read as theory; it is a candidate. Lines 32-33 repeat "The cylinder ruling (W-088): cells sit inside the cylinder" (§3 D) |
| FactSaturation | 65, 69, 75 | the room `cylinder \ cone` (2π/3) as a finite store of excludable room (37-48); confining the admitted outside to the cylinder is the agent's encoding |
| ContentLink | 23, 65, 91 | facts with real weights "standing in for its content" (28-31): reuses the word "content" that W-018 retired as a unit (row 6), here for facts, not occupants. Line 23 "Cells stay inside the cylinder (W-088; `InWall`)" (§3 D) |

### 2c. RULES.md, LEAN.md, formalization/STATUS.md against the theory text

| File:line | Statement (exact) | Against | Kind |
|---|---|---|---|
| RULES.md:22 (A6) | "Lean's `StateSpace` never encoded it (`drawn` does)." | `drawn` is archived drawing machinery (TC-032) | pointer to archived encoding |
| RULES.md:35 | "any normalization formula, compatibility formula or drawing rule for the state space (§12);" | §12 has no drawing-rule paragraph (CP 277, 279 empty); RULES.md:3 already notes this (agent) | dangling cross-reference, noted in place |
| RULES.md:49 (D7) | "`rawChange W := gap in the record at t′ − gap in the record at t` (when both are shown); `L3 n W := n <$> rawChange W`" | agrees with CP 126/130; conflicts with Will's "L3 is measured at a single moment" (§3 B) | approved encoding vs later explanation |
| RULES.md:92 (T10) | "the cylinder room is `2π/3`; the candidate `n x = x / (2π/3)` satisfies A11 on gaps within the cylinder" ; Plain: "Will's cylinder candidate works." | CP 69 (W-088): the cylinder is no longer a candidate; the normalization still is | stale wording |
| RULES.md:3 | (agent note) "No row of this file encodes the cylinder yet." | CP 69 | missing, acknowledged |
| RULES.md:138-148 (§E3) | archived in place, with note | consistent with TC-032 | — |
| LEAN.md:28-37 (§1 table) | lists 8 files | the root has 27 | incomplete inventory |
| LEAN.md:59, 61 | "the cylinder π, and the room for gap 2π/3"; "Will's cylinder candidate meets the normalization rules on every change inside the cylinder, and only there." | CP 69 | stale wording (cylinder as candidate) |
| LEAN.md:69 | "e.g. `WindowData.cut`, `StateSpace.cone_subset`, `Placement.on_ray`" | `on_ray` removed by TC-030; noted in place at line 70 | stale, noted in place |
| LEAN.md:74 (choice 6) | "`H1` is encoded as "the gap is never zero". This reads "asymptotic limit" as never reached; the approach itself is not a constraint." | agrees with CP 75 as an encoding choice; its only root instances are drawn gaps (row 27) | — |
| LEAN.md:263 | "Not in this module. A two-routes law for cells under any drawing rule (none is selected; D6 open); the sector rule; …" | CellRules (root) has the sector two-routes for cells and the drawing-free `interior_two_routes_cell_dir` | stale description |
| formalization/STATUS.md:8 | "Will later adopted the interior core and the conditional outside links in the Claude research session. The current theory incorporates that result." | the outside links are archived (TC-032; CP line 100 removed). CP line 5 sends readers to this file: "[Formalization status](../../../theory/formalization/STATUS.md) limits the proof claims." | stale (file dated "October 12, 2026", not updated for TC-020 to TC-034) |
| formalization/STATUS.md:20 | "H1 remains a hypothesis. The interior share never enters L3, V or the State Law." | agrees with CP 75, 102 | — |
| CLAIM-MAP.md:323 | "The cylinder is Will's G11 candidate (radius 1, height 1), not a selected normalization." | CP 69 (the row at CLAIM-MAP.md:286 carries a TC-033 note; this row does not) | stale wording |

---

## 3. Flagged items

### A. The residual-space basis sentence and "Its drawing rule stays open (§12)"

- *Approved text,* CP 71: "This geometric state space is the enclosing region determined from the configuration, not the carrier of all predictive states or the set of dynamically reachable configurations." … "Its drawing rule stays open (§12)." Repeated at CP 283: "Its drawing rule stays open (§12); configuration-dependence is retained."
- *Will,* W-085: "kill the tent. kill the measurement of the envelope its all entirely premature." W-086: "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact". W-087: "i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed."
- *Agent,* W-087 binding (APPROVALS.jsonl row 133): "L3, V, the State Law with all four conditions, the residual space and residual volume L3 is defined on, H1 with its gap form … stay exactly as they are". TC-032 line 72: "'§12' no longer has a drawing-rule paragraph, but the sentence is true as it stands".
- **Lean.** `StateSpace` (Residual.lean:26-31) is any measurable set containing the cone, inside the slab, of finite volume. It has no configuration argument. Residual.lean:9-10: "The drawing rule for the state space stays open (§12): results hold for any state space meeting A5, A7 and A8." The only root encoding of "determined from the configuration" is `drawn Dr X := Dr (X ∪ cone)` (Interior.lean:991), which belongs to the archived basis.
- **Kind.** (i) A dangling cross-reference: "(§12)" points at paragraphs that are now in history. (ii) An unsettled scope question. The text still defines L3's basis as the volume of an "enclosing region", that is, an envelope. Will said to "kill the measurement of the envelope", then that "the envelope measurement basis we had landed on" goes and "L3 is L3". That the residual volume itself stays is the agent's binding, not his words. (iii) In Lean, once `drawn` is set aside as archived, "determined from the configuration" has no live encoding.

### B. L3's definition against Will's 2026-11-10 explanation

- *Approved text:* CP 126: "**L3 is the normalized signed change in residual volume.**" CP 128: "Raw signed change supplies the measurement." CP 130: "if the gap has shrunk, L3 is positive. L3(W) = n(gap at t′ − gap at t). [S45]" CP 138: "A single record is an instance, also called a snapshot. It is not a reading." CP 152, 156: L3 is read from the two records, "the record at the start and the record at the end of the window only." CP 169: "L3(W) is readable from records at t′ and t." CP 177: "Unsigned: … including fewer than two records."
- *Will,* ledger row `dec-20261110-l3-at-a-single-moment` (decisions.jsonl:168): "no. no signed change. that is a tranformation. L3 is measured at a single moment. why are you getting this wrong?" Then `dec-20261110-explanations-not-new-positions` (decisions.jsonl:169): "THIS SHOULDN'T BE CREATING NEW POSITIONS WHAT THE FUCK. WHAT AM I SAYING RIGHT NOW THAT IS AN UPDATE TO WHAT THE MATH ALREADY DICTATED?" Both quotes are marked "agent-recorded from the live session …; not machine-checked".
- *Agent,* row 169's statement: "The rows … record his explanations of the existing model, not new rulings; their framing of a conflict with the approved text is the session's and is withdrawn. No theory text is to be changed on the strength of those rows." Row 168 records S45 as "approved 2026-10-12 from a pasted summary whose own quoted words of his were 'if the space has shrunk, that would imply a positive reading of L3.'"
- **What each Lean encoding of L3, the State Law and H1 actually computes:**
  - `WindowData.L3 n` (StateLaw.lean:115-116) = `n.toFun (g₀ − g₁)`, where `g₀ = gapStart` and `g₁ = gapStop` are the gaps "shown by the record at `t′` and by the record at `t`" (75-77), and `Window.lt : start < stop` (59) forces two distinct moments. With either record missing it is `none`, and the verdict is `unsigned` (136, 147). **No root encoding computes L3 from one moment.** The gap is a bare real number; nothing in StateLaw says what it is the gap of.
  - `WindowData.outcome` (140-148): `absent` if no A; `inoperative` unless L1 holds throughout; otherwise `reading x y (x*y)` when L2 = `some x` and L3 = `some y`, else `unsigned`. `verdict` needs `WellFormed` (151).
  - `Interior.L3_of_gaps`, `two_routes_window` (Interior.lean:1342-1361) [root, archived]: L3 with `gapStart = gapOf Dr (placesOf P S₀)`, the residual volume of a drawn state space at two record sets.
  - `SlideLaw.L3_nonneg` (SlideLaw.lean:515-521) [out]: `N.toFun (unionGap D.region (C.placesAt m) − unionGap D.region (C.placesAt n))` for `D` ∈ {tent, sector, sweep}, m ≤ n. `windowL3_nonneg` (526-536): the same through `WindowData`. GatedSlide transfers both.
  - `H1_SurfaceAsymptoticLimit gap` (Core.lean:122) = `∀ s, 0 < gap s`, at every moment, on an abstract gap history. Its instances compute that gap as a drawn residual volume at each moment: hull or shadow (Interior.lean:1791-1803; Cells.lean:273), any `StateSpace` (1843-1847), the cylinder as a drawing (1887-1895), or `unionGap` of the three drawings (SlideLaw.lean:543-549).
  - A per-cell, single-moment quantity named "gap" exists in root: `ConeDynamics.Cell.gap := c.departure / √2`, the "Setpoint distance" (ConeDynamics.lean:44-45). It is not connected to `WindowData`, to `residualVolume` or to L3.
- **Kind.** A conflict between the approved wording, and its Lean encoding, and Will's later statement of what the model already says. The approved text and Lean agree with each other: L3 is a two-record difference over a window. His words are "L3 is measured at a single moment" and the signed change is "a transformation". His next words say this is not an update to what the math dictated, and the ledger records that no theory text is to change on the strength of those rows. Which description is the model's is not settled here.

### C. H1 as "gap never zero" on the drawn envelope

- *Approved text,* CP 75: "no rule on whether the gap reaches zero. H1 (hypothesis): "the surface is an asymptotic limit." [S50]"
- *Agent,* LEAN.md:74: "`H1` is encoded as "the gap is never zero". This reads "asymptotic limit" as never reached; the approach itself is not a constraint."
- **Lean.** The definition (Core.lean:120-122) is drawing-free. Every proved statement that uses it is on a drawn gap (row 27): RULES T31/T32 are archived, and SlideLaw's and GatedSlide's `H1` use tent, sector and sweep. Interior.lean:1843-1847 (`H1_interior_of_H1`) is stated for any `StateSpace` but sits in the archived W17 section.
- **Kind.** The hypothesis stands (W-087). Its only Lean content is on the archived basis, so after the archive no root theorem says anything about H1 except its definition. A second, agent-reading question is already open in `dec-20261110-l3-at-a-single-moment` and its neighbours: whether H1's "gap" is the residual volume at each moment, which is the per-moment reading Lean already uses.

### D. The cylinder

- *Will,* W-088, CP 69: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model."
- *Agent,* W-088 binding: "Not decided by this ruling: whether the cone's surface is part of expressionspace; whether every cell must lie inside the cylinder; whether the state space or the residual space is bounded by the cylinder …; whether L3 is normalised by the room inside the cylinder". TC-033 line 73: "**Whether every cell must lie inside the cylinder.** His question about a point "outside the cylinder boundary" points that way; it is not a ruling".
- **Lean, root.** `cylinder` (Geometry.lean:182) is the solid. Its docstring (181) says "(G11 candidate)", which is stale. Residual.lean:72-74, Consequences.lean:20-22 and Interior.lean:1865 say the same. Nothing in root bounds cells or `StateSpace` by it. `residualVolume_le_room` and `change_within_room` (Residual.lean:57-95) take `S.carrier ⊆ cylinder` as a hypothesis.
- **Lean, out.** CylinderModel.lean:21-22: "**That cells sit inside the cylinder is his ruling.**" Expressionspace.lean:17-18: "that cells sit inside it is his ruling." InsideToOutside.lean:32-33 and ContentLink.lean:23 say the same.
- **Kind.** (i) Stale docstrings in root: they call the cylinder a candidate. (ii) The invariant is not encoded in root. (iii) A direct disagreement between out-of-root docstrings (agent) and the TC-033 / W-088 record (agent) over whether "every cell inside the cylinder" is Will's ruling. Will's own words do not say either way.

### E. ConeDynamics' cell domain and level motion, in the build root

- *Approved text,* CP 27: "cells may sit exactly on the surface … The cell domain is height < 1." CP 59: "height is a true scale from 0 (material end) to 1 (A)". CP 71: the state space "stays between base and apex levels". CP 275: "The theory itself does not say how cells move. [W-050]"
- **Lean.** `ConeDynamics.Cell` (ConeDynamics.lean:26-33): `depth_nonneg : 0 ≤ depth` (height 1 is allowed) and `outside : depth < lean` (the surface is excluded). Line 15: "A cell of the law may leave the slab (`h < 0`)". LevelMotionFacts.lean:28-30 proves that the level motion takes depth past 1. Line 13: "W-050 keeps this law a hypothesis under test", but the W-050 hypothesis sentence is archived (TC-032 line 53).
- **Kind.** A root module whose object disagrees with the approved cell domain and height scale. It is labelled a non-adopted law, so the disagreement is with the domain, not an adoption. It also has a stale pointer to an archived sentence.

### F. Targets: Core.Agents against cell-attached aims

- *Approved text,* CP 35: "an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell. Its reference configuration is an attractor … An agent is not one cell and not a cluster of cells."
- **Lean.** `Core.Agents.target : Agent → M → Pattern` (Core.lean:68-73) [root] agrees, with no agent-to-cell field. VersionCandidates (1) `aim : ℕ → Label → Place` puts a target on a cell; the module says itself (lines 48-53) that it is "in tension with that line; whose setpoint an aim map is (the cell's, or the agent's moving it) is a meaning question for Will". VersionReadings2 (A) needs `moves : Agent → Set Label` (lines 49-55), "a meaning question for Will". In root, ConeDynamics gives each cell its own setpoint `s*` on the cone's generatrix (ConeDynamics.lean:48, 123-127).
- **Kind.** Candidate encodings (two out of root, one in root) that attach targets to cells, against an approved definition that gives targets to agents. A meaning question, self-flagged in the out-of-root files and not flagged in ConeDynamics.

### G. Expression against cells (W-018) in §2a and in Lean names

- *Will,* CP 23: "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units."
- *Approved text,* CP 79: ""expression" below is the adoption's own wording and reads "cell" except where a bullet is marked inapplicable to cells." Outside §2a the current text still uses "expression(s)" for the occupant at CP 59 ("Where expressions land on it is the application's mapping."), CP 65 ("fixed by the expressions"), CP 71 and 283 ("the configuration's expressions"). It also uses "expression" in other senses: CP 65 "observed aggregate expression", CP 231 ("Gene expression and verbal expression illustrate the intended scope of "expression""), CP 269 ("reconstruction of the aggregate expression").
- **Lean.** The root keeps `Configurations M Content Expression` (Core.lean:79), `Placement Content Expression` (Geometry.lean:85), `exprInterior`, `ExpressedIn`, `Outermost`, `placesOf` and `Content` (Interior.lean), labelled as unrenamed identifiers (Interior.lean:51-52: "The names "content" and "expression" survive as unrenamed Lean identifiers (W-018's scope); cells are the units."). Out of root, "expression" returns in a new sense: `Expressionspace` is the region where cells sit (*Will*, `dec-20261110-expressionspace-is-region-name`: "yeah that's right."). "Content" returns for weights on facts (ContentLink).
- **Kind.** Terminology debt, labelled in Lean: no theorem is wrong because of a name. The same word now carries three meanings in the repository: the retired unit, the region name, and fact content.

---

## 4. Summary count

**Table (§1): 90 rows.** Each row is counted once, by its main status:

| Status | Rows | Count |
|---|---|---|
| agrees | 1, 2, 4, 5, 7, 11, 13, 14, 16, 17, 20, 23, 30-45, 49-54, 56, 57, 59, 60, 62-67, 69-76, 80, 84, 86, 88 | 56 |
| agrees with the text, conflicts with Will's 2026-11-10 explanation of L3 | 55, 58, 61 | 3 |
| agrees, with older names labelled | 6, 29 | 2 |
| agrees in root, tension with candidates | 12, 22 | 2 |
| agrees (definition), all uses stale | 27 | 1 |
| stale | 28, 87 | 2 |
| stale + missing + disagrees (cylinder) | 24 | 1 |
| disagrees (ConeDynamics) | 8, 18 | 2 |
| partial | 9, 10, 19, 25, 68, 85, 89 | 7 |
| missing | 3, 47, 48, 81, 82 | 5 |
| n/a | 15, 21, 26, 46, 77, 78, 79, 83, 90 | 9 |

**Reverse (§2a): 14 root modules touched** (Core is listed too, with nothing archived). Eleven encode archived drawing-basis material: Interior (part), Cells (part), CellRules, WeekFacts, NeverRaisesInstances, Heredity, CellAdmissibility, Wedges, Attraction, ReachInSweep, ConeDynamics. Three carry stale cylinder-as-candidate docstrings: Geometry, Residual, Consequences. Core has nothing archived. None of the eleven carries an archive note in its own file. At least five of them (Interior, Cells, CellRules, WeekFacts, CellAdmissibility) also hold drawing-free results that are current. No root definition rests on W-016.

**Out of root (§2b): 19 modules.** Of the fifteen from today, four restate L3 or H1 on the archived basis without an archive note in their own header: SlideLaw, GatedSlide, VersionCandidates, VersionReadings2. Four call "cells inside the cylinder" Will's ruling, against TC-033: Expressionspace, CylinderModel, InsideToOutside, ContentLink. Two carry stale carrier notes: Expressionspace, DepartureMeasures. Two attach targets to cells: VersionCandidates, VersionReadings2. One older module carries a stale "untracked ConeDynamics" note: LevelMotionFacts.

**Carriers (§2c): 14 statements listed.** Five are stale wording (RULES T10, LEAN.md:59/61, LEAN.md:263, STATUS.md:8, CLAIM-MAP.md:323). Two are pointers to archived or missing paragraphs (RULES A6, RULES:35). One is an approved encoding in conflict with Will's later explanation (RULES D7). The rest are acknowledged in place or agree.

**Flagged (§3): 7 items, A to G.**
