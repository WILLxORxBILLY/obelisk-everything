# A cell is a fixed place: the Lean encoding and how today's results sort

Agent-written 2026-11-10 by the prover of Claude Code session `62d1a55c`. No tracker issue (the brief says so). Module `theory/proofs/lean/Obelisk/FixedCells.lean` (namespace `Obelisk.FixedPlaces`), axiom report `theory/proofs/lean/check/FixedCellsAxioms.lean`. Nothing committed. Proved, not adopted: every definition is an ADDED candidate encoding and adopts nothing.

## Whose words are whose

- **His ruling** (ledger `dec-20261110-cell-is-a-fixed-place`, typed, relayed verbatim): "yes, cell is "a fixed place". "fills it" .... who ever said fills? where is that coming from?" It withdraws his October answers W-024 "Can change" (direction), W-025 "Different heights at different moments" and W-026 "same cell".
- **His statements, not rulings**: "charge", "akin to "expression"" for what a place carries; in full, typed in the cylinder-talk session at 20:30 UTC: "yes i think you're starting to get it. think about cells in an excel sheet. they never actually move it's just what fills them and how it relates to the rest of the cells that have a nonzero expression. stretch that across another dimension." (corrected by the lead after review: the earlier quote stopped before "what fills them"); and, relayed and marked by him NOT a ruling: "okay we should instead of "fills" be thinking of cells in terms of the state of their expression. e.g. magnitude of expression, gradient, things along these line (for example, these words aren't a ruling)". "Magnitude" and "gradient" are his examples; neither is used as a name.
- **Approved text used, unchanged**: cells on or outside the cone (CURRENT-POSITION line 25 as TC-034 left it, W-018), below A's level (W-020), inside the cylinder (W-088).
- **Held and not touched**: L3, V, the State Law, H1. No tent, drawing or drawn volume.
- **The agent's**: the Lean form, every name, the generic step law, the joined content law, every theorem, and the sorting below.

## The picture

Before: a cell was a dot that could slide along its ray toward the cone, turn around the axis or rise. The configuration's dots moved, and so did everything read from them (the interior accounted from the dots, which places a set of facts admits).

After: each dot is a square of a spreadsheet. It never moves. Between two moments only two kinds of thing can change: which squares are occupied (presence), and whatever is written in a square (the state of its expression, which nothing in the geometry reads yet). The shape left standing at a moment, meaning the configuration and the interior accounted from it, is therefore fixed by presence alone (`FixedCells.placesAt_eq_of_present_eq`, `iotaE_eq_of_present_eq`). With places fixed, the interior share can fall only when a cell ceases (`iotaE_mono_present`). Every "growth" or "shrink" event of the old bookkeeping reduces to an appearance or a cessation (`growthEventDep_iff`, `shrinkEventDep_iff`, and the tilt forms). This changes the surviving shape, not only a readout: a shape change between two moments now needs a change of presence. (*Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* in this encoding, for histories with a fixed place per label; read as occupancy at fixed places, `ConeField` §4, the occupied places can change with no label appearing, so this is a property of the encoding, not of the model.)

## 1. The encoding

| Lean | What it says |
|---|---|
| `FixedCells Label M` | `place : Label → Place` (no moment), `present : M → Set Label`, `outside`, `height_lt_one` |
| `FixedCells.toCells` | the same thing as a `Cells` placement whose place ignores the moment |
| `IsFixed C` | no label's place in `C` depends on the moment |
| `isFixed_iff_exists`, `isFixed_iff_const` | a `Cells` is fixed exactly when it is `F.toCells` for some fixed cells `F`, exactly when one place per label is its place at every moment (both directions, every clock, an empty one included) |
| `fixedEquiv` | for a nonempty clock, fixed cells and fixed `Cells` placements are in bijection |
| `FixedModelCells`, `toModelCells`, `modelCells_isFixed_iff` | the same inside the cylinder: fixed cells within distance 1 of the axis are exactly the fixed `CylinderModel.ModelCells` |
| `FixedModelCells.toPoint_mem_cylinder`, `FixedModelCells.relDepRoom_mem` | every fixed model cell's point is in the cylinder; its room measure is in [0, 1] |

## 2. What a place carries

`FixedCellsWithState Label M E` adds `exprState : Label → M → E` for an arbitrary type `E`, with **no law**. `exists_withState`: every state record whatever is allowed on any fixed cells. `toCells_withState`: two state records on the same fixed cells give the same cell placement, so the configuration and everything read from it never see the state. `MagnitudeIllustration` (`E = ℝ`) is an illustration only; nothing is proved about it.

## 3. W-026's withdrawal: identity across moments

With fixed places the label is the place at every moment (`place_every_moment`), so the October question of whether a turned or raised cell is the "same cell" does not arise. Whether two labels may share one place is **not decided**. If distinct labels have distinct points (taken as a hypothesis), a point names its label at any moments (`label_eq_of_pt_eq`), and the configuration determines presence (`placesAt_eq_iff`). Without the hypothesis two labels can share a place: `ContentLink.sameCells` is a fixed placement with two labels at one place (`sameCells_isFixed`, `sameCells_not_injective`).

## 4. Sorting today's results

### Survive unchanged (they never move a place)

| Module | Why it survives | Lean |
|---|---|---|
| StaleFactspace | the record never mentions places, and its witness `twoCells` is already fixed | `staleOver`, `staleOver_held`, `staleOver_persuaded`, `stale_exists_over_fixed`, `twoCells_isFixed` |
| PersuasionCoupling | persuasion moves no place; its witnesses `standModel` and `twoCellsModel` are fixed | `persuasionOver`, `persuasion_exists_over_fixed`, `standModel_isFixed`, `twoCellsModel_isFixed` |
| SignalNoise, sections 1 to 3 (information results) | stated on records and receivers, not places; quiet_pair and copy_pair sit on `twoCells` | `followsSignal_transport`, `twoCells_isFixed` |
| InsideToOutside, admitted region and duality | admission is read at a place; for a fixed cell it changes only through the version it holds, so only after a persuaded moment; its witnesses sit on `twoCells` | `admittedHeld_fixed`, `admittedHeld_change_needs_persuasion`, `admittedHeld_const_of_never_persuaded`, `fixed_accord_iff` |
| ContentLink, admitted regions | the same, for content weights | `cAdmittedHeld_change_needs_persuasion`, `cAdmittedHeld_const_of_never_persuaded`, `sameCells_isFixed` |
| FactSaturation | stated on facts and regions; for a fixed cell, once excluded under accumulating facts it stays excluded, so a fixed place is admitted at every event or excluded from some event on | `fixed_excluded_stays`, `fixed_admission_dichotomy` |
| Expressionspace, DepartureMeasures (one-place facts) | readouts of one place are constant in time | `departure_const`, `relDepCone_const`, `relDepRoom_const`, `pot_const`, `FixedModelCells.relDepRoom_mem` |
| OutsideComplexity | every run is realized on `standModel` (fixed); places never move there | `standModel_isFixed` |

One contrast. Under the slide a cell eventually becomes admitted by facts strictly inside the cone (`InsideToOutside.slide_eventually_admitted`). A fixed cell never moves, so admission comes and goes only with the facts, and under accumulating facts it can only be lost (`fixed_excluded_stays`). (*Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* in this encoding, for histories with a fixed place per label; read as occupancy at fixed places, `ConeField` §4, the occupied places can change with no label appearing, so this is a property of the encoding, not of the model.)

### Not a fixed history in the label-to-place frame (each moves a place)

Corrected by the lead after review: these are statements about one frame. They do not refute the laws. Will said calling cells fixed is a coordinate transformation, and `ConeField` §4 proves the same histories are, at fixed places, an occupancy following the carried-over law (slide and content step). `Label` and `present` are occupant bookkeeping; by his correction, expression is what sits in the space and the cell is the unit of space.

The generic form: `FollowsStep step C` (presence constant, each present cell's next place is `step l n` of its place). `fixed_followsStep_iff`: fixed cells follow a step law exactly when every step leaves every present cell where it is. `not_fixed_of_moves`: a step law that moves any present cell at any moment is never a fixed history.

| Law | Never fixed when... | Fixed histories it admits | Lean |
|---|---|---|---|
| Slide (SlideLaw) | a present cell off the surface has a rate in (0, 1] at some moment | only rate 0 or cells on the surface | `slideBy_eq_self_iff`, `slide_not_fixed_at`, `slide_not_fixed`, `slide_fixed_iff`, `followsSlide_iff_step` |
| Gated slide (GatedSlide) | gate times uptake is positive on a present cell off the surface | only closed gate, no uptake, or on the surface | `gated_not_fixed`, `gated_fixed_forces` |
| Gradient run (InsideInfluence `FollowsProjects`) | a nonzero rate meets a nonzero potential of the held version | only `rate · potential = 0` at every present cell and moment | `projects_not_fixed`, `projects_fixed_iff` |
| Content step (ContentLink), joined into a law here (`FollowsContentHeld`, agent's) | a present cell off the surface is excluded by its held version's contents, rate in (0, 1] | only admitted cells, rate 0, or cells on the surface | `contentStep_eq_self_iff`, `content_not_fixed`; the module's own witness cells are fixed and do not follow the law: `sameCells_not_followsContent` |
| Orient step (InsideToOutside §7) | as the content step, with the held facts' dual | as above | `orientStep_eq_self_iff`, `orient_not_fixed` |
| Aim law (VersionCandidates candidate 1) | a present cell steps at a rate in (0, 1] toward a target at another height or axis distance | every positive-rate target shares the cell's height and axis distance | `aimBy_eq_self`, `aim_not_fixed`, `aim_fixed_forces` |
| Signal-noise exhibit (SignalNoise §4) | its cell's departure falls at every moment | none | `noise_run_not_fixed` |

Not treated one by one: the motion readings of VersionReadings2 (agents, prevailing agent, dormant, constraint, ranking top), MoveKinds' moves (turn, rise, straight down, toward A) and Cells' `moveModel` witness. Each moves a place, and once written as a step law each falls under `not_fixed_of_moves`; their specific statements are not proved here.

### What changes meaning (prose only; nothing here is asserted or decided)

These are the motion results that someone could re-read as a change in what a fixed place carries rather than a change of place. The list does not say any of them should be re-read that way. Which reading, if any, is right is Will's to say, and `exprState` has no law.

1. **Slide contraction** (SlideLaw `departure_eq`, `departure_pos`, `departure_tendsto_zero`; the approach-without-reaching results). A quantity at one cell that shrinks by the factor `1 − r` each step, stays positive and tends to zero. Re-read, that is a per-place magnitude that decays at a fixed place.
2. **Gated slide**. Persuadability `π` and its gate are already per-label, per-moment quantities that never needed a place. Only the step that moves the place is lost. The gate could be read as governing a change of state instead.
3. **InsideInfluence potentials** (`Contracts`, `slide_never_meets`, `projects_stale`). "Edges never meet" was a potential at a moving place staying positive. Re-read, it would be a carried value staying positive while tending to zero.
4. **Aim law convergence** (`never_persuaded_converges`, `stale_lands_elsewhere`). Here a place takes a weighted average toward a version's target. Re-read, a carried state would move toward a version-given value.
5. **Content and orient steps** (`field_contentStep_ge`, `contentRun_eventually_admitted`, `stale_rests_current_moves`). "Becoming admitted" came only from motion. On a fixed place, admission changes only with the facts (section 4 above). Becoming admitted would need either facts that change or a reading that consults `exprState`, and none exists. (*Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* in this encoding, for histories with a fixed place per label; read as occupancy at fixed places, `ConeField` §4, the occupied places can change with no label appearing, so this is a property of the encoding, not of the model.)
6. **SignalNoise §4.** Excitation and the gate are already carried per label. Only the falling departure is motion.
7. **Cells `moveModel` and the A10 witnesses.** The interior share rose because a dot moved. With fixed places the share moves only with presence (`iotaE_mono_present`), unless some future reading weights places by their state, which is not defined.

## 5. Carriers stale relative to the new ruling (flagged, not changed)

- `theory/CURRENT-POSITION.md` line 25 still reads "one point per moment at which it is present". Line 49 ends "A cell's direction may change between moments ("Can change", W-024)". Line 61 reads W-017 with "Different heights at different moments" and "Can change" and concludes "A cell's height and direction may both differ between moments". All three rest on W-024 and W-025, now withdrawn. W-017 itself is not withdrawn by this ruling and goes to the reconciliation register, per the brief.
- `Obelisk/Cells.lean`: its header and the `Cells` docstring encode W-024 to W-026 ("height and direction may differ between moments. Identity across moments is the label."). `Cells` itself, with a moment argument, stays valid as the wider type: fixed cells are exactly the `Cells` with `IsFixed`.
- Every motion module of 2026-11-10 (SlideLaw, GatedSlide, InsideInfluence §2 to §6, VersionCandidates, VersionReadings2, ContentLink §5, InsideToOutside §4 and §7, CylinderModel's law section) assumes cells move. Those files are unchanged. Their theorems stay true as stated; under the fixed-place reading they apply to no fixed history except the trivial ones above. (*Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* in this encoding, for histories with a fixed place per label; read as occupancy at fixed places, `ConeField` §4, the occupied places can change with no label appearing, so this is a property of the encoding, not of the model.)

## Assumptions, and what this does not establish

It assumes that a cell is a fixed place in the Lean form above, that cells are on or outside the cone and below A, and that cells are inside the cylinder for `FixedModelCells` only.

It does not establish:
- what a place carries;
- any law for `exprState`;
- whether two labels may share a place;
- whether any motion result should be re-read;
- whether presence is the only thing that changes the shape. That last point holds only because no reading consults `exprState`.

## Build receipt

- Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f`, arm64-apple-darwin), Lake 5.0.0-src+293d5d0, pinned Mathlib `v4.34.0`.
- Repository HEAD: `ce12dcf22607995785521c5a3f7d67e3da3df00d`, working tree uncommitted (the new files are untracked).
- Commands, in `theory/proofs/lean/`, with `PATH=$HOME/.elan/bin:$PATH`:
  - `lake build Obelisk.FixedCells`: success, 8959 jobs, one built (`Obelisk.FixedCells`, 39 s), the rest replayed. 43 warnings, all replayed from upstream modules (deprecations in `Cells.lean` and others). There are none in `FixedCells.lean`. Log sha256 `7fbd7baa23ac9588430172d396dfa2ba983f9812659f5870d50156bb5c8639b1` (log kept in the session scratchpad, not the repository).
  - `lake env lean check/FixedCellsAxioms.lean`: 129 `#print axioms` lines, one per non-internal declaration of the module (from an environment scan, structure auxiliaries included). All 129 report exactly `[propext, Classical.choice, Quot.sound]`. Output sha256 `82fa2f6eeee3f0de64c1da95bfc933be0488c133f9ef9f554410e32297a3b67f`.
- No `sorry`, `admit`, `sorryAx`, `native_decide` or `axiom` declaration in either file.
- File hashes (sha256): `Obelisk/FixedCells.lean` `7345dbee1a7274ac2b648e0d1d0d43df0d8019a0e9ad4fe632ae0352503d1dd7`, `check/FixedCellsAxioms.lean` `f12a3515831900bd64da34a4dcfa2d6f2987a33d3356abd6ac33c6aba611d4c3`.
- **Not done**: no step was added to `theory/proofs/reproduce.sh`, because the brief allowed writing only these three files. The module is outside the build root (`Obelisk.lean` does not import it).

## How to check

From `theory/proofs/lean/`: `lake build Obelisk.FixedCells`, then `lake env lean check/FixedCellsAxioms.lean`. Each line should name only the three standard axioms.
