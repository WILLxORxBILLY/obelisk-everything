# Everything from 2026-11-08 to 2026-11-10: proved, refuted, thrown out, or neither

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`, merging three sweeps (Opus 5.5): `A-gemini-thread.md` (105 rows), `B-handoffs-and-standing.md` (243 rows), `C-lean.md` (102 rows). Status words as defined in `brief.md`. Nothing adopted, nothing committed. Lean checked by grep (no `sorry`, no `axiom` declarations) and by the run folders' axiom reports; not rebuilt in this sweep. Will's words are quoted only where the sweeps quote them verbatim from the ledger or the transcript.

## 1. Thrown out by a ruling of his

| What | Ruling |
|---|---|
| The tent, the envelope measure, every drawing rule and drawn volume | W-085 to W-087 |
| "Nothing can be placed inside the cone", and the deliberation's wall built on it | W-089 |
| Cells changing height or direction; identity by label (W-024 to W-026) | W-090 "yes, cell is "a fixed place"." |
| The 2026-11-09 level motion (it takes a cell out of the space, `LevelMotionFacts`) | W-090 |
| The angle test from A: the pairing, "opposes", the dual interior, its residual, volume and share, and the results proved about them | `dec-20261110-angle-test-from-a-out` (draft TC-036, not applied) <br>**Applied since** (note agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132): TC-036 is applied, `theory/changes/TC-036-angle-test-from-a-out.md` (W-091); the words "not applied" are kept as written on 2026-11-10. |
| Two of the MacBook audit's objections (to placing inside the cone; to cells with fixed directions) fall away | W-089, W-090 |

## 2. Refuted

The Wolfram reading (rule 30 counterexample); Gemini's turn-81 "all proven" (by its own turn 84); the pre-18:08 law locking up after a surge; the 2026-11-09 laws on the practice data. The last three rest on MacBook Python runs, not re-run here.

**Added 2026-11-11** (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 1; tracker #111 (umbrella), see `brief.md`): the list above names only four items, and three of them rest on Python. The sweeps have 11 REFUTED rows in all (A: 4, `A-gemini-thread.md:177`; B: 7, `B-handoffs-and-standing.md:357`, `:364`; the Wolfram reading appears in both, as A's B-02 and B's C13). Refuted **in Lean**, all outside the build root (each name checked by grep in `theory/proofs/lean/Obelisk/` on 2026-11-11):

- B's A12, "each step keeps π in [0, 1]" stated without conditions: `CandidateLawFacts.piStep_neg_excitation_escapes`, `CandidateLawFacts.piStep_lam_gt_one_escapes`.
- B's A14, no neighbour's margin depends on an unpersuadable cell's activity: `CandidateLawFacts.unpersuadable_still_acts`.
- B's A15, any symmetric gate with g ≤ min(π_i, π_j) and g(1,1) = 1 gives the same theorems: `CandidateLawFacts.badGate_stated`.
- B's H2, G1's general claim for outside points: `WedgeLorentz.wedgesApart_iff_fails_above_A` (refuted above A's height; cells are below A).

Refuted in Python or by the record: B's D15 (a cone-tested zealot's trust falls below 0.01, by the dossier's own Python checks, `UNIFIED:913`) and B's P21 (H-016, refuted by its own record, `CLAIMS.jsonl:284`), besides the four above.

## 3. Proved, and still standing after today's rulings

- The cone's shape, heights, directions and volumes (π/3, π, 2π/3). *Caveat (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 5; tracker #111 (umbrella), see `brief.md`): π and 2π/3 are the cylinder's volume and the room between cylinder and cone; the cylinder was W-088, replaced by W-092 ("No cylinder. No need for it", TC-037), so those two are mathematics only, not part of the model.*
- Facts about one place against the cone that use no angle from A: how far beyond the surface it sits at its height, the two relative measures of that, the shape's own field.
- A place inside radius 1 is at most its height beyond the surface. Proved under the cylinder (W-088; *replaced by W-092, "No cylinder. No need for it", TC-037, (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 2; tracker #111 (umbrella), see `brief.md`)*), and now proved from the right-angle law alone, with no cylinder assumed (`RightAngleLaw.departure_le_height_of_law`; built and axiom-checked by the head; reviewed, pass with changes, applied in `right-angle-RESULTS.md`).
- Persuasion needs persuadability (`PersuasionCoupling.persuasive_must_be_persuadable`, `change_needs_two_persuadable`, `loop_needs_both`).
- Excited without updating (`excited_without_updating`), but only with the gate given from outside.
- The same signal is noise (`SignalNoise.const_channel_no_information`, `held_indep_of_sender`).
- Staleness grows while unpersuaded; a split persists with no counter-cell (`StaleFactspace.staleness_unbounded_of_never_persuaded`, `split_persists`, `split_never_merges`). *Correction (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 4; tracker #111 (umbrella), see `brief.md`): the modules are `StaleFactspace.staleness_unbounded_of_never_persuaded`, `PersuasionCoupling.split_persists` and `VersionReadings2.split_never_merges` (checked by grep). `VersionReadings2` is also listed in §4 under the thrown-out basis: its version-only result `split_never_merges` stands; the module's motion readings do not.*
- Order-dependence of outside complexity (`OutsideComplexity`).
- The translation between moving and fixed descriptions, for any step law of one form, written out for the slide and the content step (`ConeField` §4).
- The general field, response and back-action structure (`ConeField`, without its pairing field).
- The State Law (build root). *Caveat (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 5; tracker #111 (umbrella), see `brief.md`): its L3 is the windowed signed change Will disputed ("no. no signed change. that is a tranformation. L3 is measured at a single moment.") and then put on hold (ledger `dec-20261110-l3-is-a-reading-hold`; register R-1, held). The theorem stands as mathematics; what L3 is stays on hold.*

All outside the build root except the State Law and the cone facts.

## 4. Proved, but only on a basis since thrown out

- Everything on cells that move, with no fixed-frame translation yet: the slide law's per-cell results, the gated slide, the gradient run, the readings of what a held version decides (`VersionCandidates`, `VersionReadings2`), the five moves, the 2026-11-09 quiet-window relaxation, the "A." straight-in answer's consequences.
- Everything on the angle test from A: the inside-to-outside link (`InsideToOutside`, `ContentLink`, `FactSaturation`), `ConeField`'s pairing field and "the outside sees only the resultant", the back-action argument from the interior (register R-14), the only answer to his "eventually no more room" question.
- The wedge results: half-width and "wedges apart" are built in `Wedges.lean` from drawn regions and are the interior share's angle, so the 11-09 link rule, apart/crossing/nested, and tests CD2, CD3, C3D1 to C3D3 go with them.
- Theorem C (`WedgeLorentz.theoremC_b`): its "downstream" is a drawing, and what it excludes is cells on worldlines.
- In the build root, 21 of 27 modules rest wholly or partly on these: Interior, Consequences (E7d), CircleSegment, Lipschitz, RelDeparture, Arrangement, Boundary, DiminishingReturns, RelDepartureRecovery, FiniteSandwich, Cells, CellRules, WeekFacts, NeverRaisesInstances, Heredity, CellAdmissibility, Wedges, Attraction, ReachInSweep, ConeDynamics, Aperture (its lemma is plain mathematics). Untouched: Core, StateLaw, Geometry, Residual, Model, Coverage.

## 5. Neither proved nor thrown out (the open work)

About 230 rows across the sweeps; 17 of the thread's are questions or directions, not claims. *Note (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 2; tracker #111 (umbrella), see `brief.md`): 18 of B's 160 are appendix pointers to the conjecture register, from an older snapshot (`ef50064`, B's U8); and items 1, 3, 5 and 9 below are now settled or done (dated notes at each).* The ones everything else waits on, in the order they unblock work:

*Item 1 below is moved out of the open list (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 2; tracker #111 (umbrella), see `brief.md`): it is settled by his word, so it is no longer open work; it is kept in place, as written, for its number.*

1. **Settled by his word** (ledger `dec-20261110-measures-from-a-kept-no-meaning`: "leave them in the repo? just don't say that they mean anything or that they impose any constraints?"): measures along lines from A stay in the repository as quantities only, meaning nothing and constraining nothing. The angle test itself (the pairing, "opposes", the dual interior and its volume and share) still goes. Was: how far the angle-test ruling reaches: the interior only, or also measures along lines from A (tilt from A, distance from A, the setpoint triangle of 11-09). His W-022 "We can use distance from A as the way to measure" stands against it. **His.**
2. What changes at a fixed place between moments ("the state of their expression"): every motion result waits to be translated or dropped on it. Research.
3. The two-part state at a place that his "highly excited and still not update its priors" forces. Next Lean lemma. *Done since (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 2; tracker #111 (umbrella), see `brief.md`): `TwoPartState.lean` exists (2026-11-11, outside the build root, axiom report `theory/proofs/lean/check/TwoPartStateAxioms.lean`; used by `records/runs/20261111-pixel-nodes/lean-RESULTS.md`). The lemma is built; nothing is adopted.*
4. How the inside reaches the outside without the angle test (a field from the innards that does not read lines through A). Research.
5. The cylinder: W-088 against his statement "there is no cylinder", with the right-angle law. Settled mathematically: for a point on or outside the cone, both arms reach the cone exactly when it lies in the cylinder (`RightAngleLaw.law_iff_cylinder`), so every result holds either way. Left for him: whether W-088's wording changes, and the modules that build the cylinder in as a requirement (`CylinderModel`, `Expressionspace.WallCells`), which would then impose a rule he has said he does not yet want. *Answered since (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 2; tracker #111 (umbrella), see `brief.md`): W-092 (Will, 2026-11-11: "No cylinder. No need for it"), TC-037, replaces W-088; the cylinder is not part of the model, and `CylinderModel` and the other modules stay outside the root with TC-037 notes.*
6. The "A." answer and "a law of motion can ... be part of obelisk" [relayed] against W-090. Research (translation).
7. `ConeDynamics` in the build root (register R-8). His (the build root is his).
8. "Given from outside" for activation against his meaning of activation and expressionspace as where it is observable. His, when the research gives a clear fork.
9. The Gemini-written "rulings" recorded as his (`WHERE-EVERYTHING-STANDS.md`:104, `CONNECTIONS.md`:60, UNIFIED §5.3). Bookkeeping: correct the attribution. *Done (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 2; tracker #111 (umbrella), see `brief.md`): corrected on 2026-11-10 by dated notes, now at `WHERE-EVERYTHING-STANDS.md:106` and `CONNECTIONS.md:62` (reconciliation register R-10, Settled).*
10. Dormancy; what a held version decides at a fixed place; what "orient about the project" means for a fixed place; whether "the shape rotations have MEANING" [his, as quoted by an agent] survives fixed places; L3 (held). Research.

## 6. Corrections made while merging

- "Fill": records written today said it was never his word. He wrote "it's just what fills them" at 20:30 UTC in the cylinder-talk session and objected to "fills it" later in a question put to him. Corrected in `FixedCells.lean`, its results, the register (R-13) and the ledger (`dec-20261110-excel-sheet-cells-full`).
- `FixedCells` had no review; now reviewed (pass with changes), and its "cannot hold" section reworded as one frame only, pointing to `ConeField` §4.
- No aperture or landing rule enters the register or the Lean as a constraint (his relayed words, ledger `dec-20261110-cast-landing-on-nothing-not-ruled`).

## 7. The bar for including a measurement (his standing direction, ledger `dec-20261110-inclusion-bar-hypothesis-testable`)

A line between two dots can always be measured. A measurement enters the model as a rule only if it is geometrically meaningful to make it one; otherwise it enters only with a hypothesis behind it that can be tested. Neither yes nor no is the default. Applied to the measures along lines from A (distance from A, tilt from A, half-width, depth below A, the relative measures): no hypothesis is stated for any of them and none is a geometric rule, so none is part of the model; they stay in the repository as quantities. Each later proposal names its hypothesis and how it would be tested, or says it has none.

*Label (note agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 3; tracker #111 (umbrella), see `brief.md`): the last two sentences above (from "Applied to the measures along lines from A") are agent-written: they are the session's application of his inclusion bar, not his words. The two bracketed labels in §5 (items 6 and 10) were added under the same finding: "a law of motion can ... be part of obelisk" is relayed, not seen first-hand (ledger `dec-20261109-law-of-motion-can-be-part-of-obelisk`), and "the shape rotations have MEANING" is in neither the ledger nor the transcript; it exists only in an agent-written file (`B-handoffs-and-standing.md` row J8), contrary to what the header at the top says.*
