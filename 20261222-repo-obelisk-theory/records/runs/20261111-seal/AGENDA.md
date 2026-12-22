# Work agenda for the next session: theory, proof and model work (tracker #133)

Agent-written 2026-11-11 by Alpha Trion (Opus 5.5), a subagent of the Claude Code session `62d1a55c`, for tracker #133. Nothing here is adopted, nothing is committed, and no theory text, carrier or Lean file was changed. Will's direction for the next session, as relayed in the brief: it should be "oriented around ACTUALLY HANDLING NONTRIVIAL THINGS BESIDES WORDING and semantics". Wording-only items (tracker #136 on pixel/voxel wording, carrier notes, ledger format) are left out unless a proof or a build depends on them.

Sources checked for this agenda: `theory/APPROVALS.jsonl` W-055, W-082, W-083, W-085 to W-092; the ledger `research/history/decisions.jsonl` rows of 2026-11-10 and 2026-11-11 named below; `records/runs/20261111-session-accounting/MUST-DO.md`; `records/runs/20261110-inventory/MERGED.md`; `records/runs/20261110-reconciliation/REGISTER.md`; the results and review files in `20261110-cone-field`, `20261111-two-part-state`, `20261111-interior-dynamics`, `20261111-pixel-nodes`, `20261111-no-cylinder`; the Lean sources named per item. `check_proofs.py` was run read-only on the working tree at HEAD `6dc5ee2` (it fails with 105 errors, item 1). No Lean was built for this agenda.

## Findings first

1. **One fork of meaning sits under most of the dynamics.** It is not settled whether expression *moves between* fixed places, so that what leaves one place arrives at a neighbour and the total is kept, or whether it *changes in place*, so that each place's state is pushed up or down where it sits, or both. A diffusion gradient (Will: "Wouldn't the field basically just determine the diffusion gradient?") is a transport picture. "The state of their expression" fits either. The translation of the old moving-cell results (item 11), the compatibility reading (item 12) and the feedback law (item 8) all come out differently under the two readings. The session can build both first; then the question goes to Will once, with pictures (item 6).
2. **The right-angle law is his statement, not a ruling.** The ledger row `dec-20261110-no-cylinder-only-right-angle-law` records it as a statement, and `dec-20261111-no-cylinder-ruling` keeps it so. The Lean proves that for a point on or outside the cone the law holds exactly when the point lies in the cylinder (`RightAngleLaw.law_iff_cylinder`). So if the law is made a rule, the region of expressionspace is the cylinder's region minus the solid cone, which is the same region the cylinder gave. "No cylinder. No need for it" (W-092) is then read as "the cylinder is not a separate rule because the law already gives its region". That reading is the agent's. Whether the law is a rule of the model is Will's (item 4). The brief for this agenda calls it "the right-angle law" as if it were the model, and that framing is ahead of the record.
3. **Nothing in the Lean couples neighbouring places.** No module has a lattice with neighbours, spacing or adjacency (`PixelNodes` says so: "says nothing about a law that couples neighbouring pixels (none is encoded anywhere yet)"). Diffusion cannot be stated until it does. That is the first construction to build (item 4).
4. **What survives of the field work after W-091 is structure, not a field.** `ConeField`'s headline ("the outside sees exactly the resultant") rests on the pairing measured from A and is out. What stands: the generator, superposition, the response and coupled-system scaffolding, and one fall-off field in `TwoPartState` (`falloffGen`, profile 1/(1+s²)), which tells one pair of innards apart. The form of the field is open and, by the inclusion bar, is itself a hypothesis needing a test.
5. **Several proved results are true by construction.** They are listed in the section "True by construction" so the next session does not count them as findings.
6. **Stale encodings that new work could import by accident** (item 3): `Obelisk.Cells` in the build root lets a label's place change between moments (`Cells.place : Label → M → Place`), against W-090; `StaleFactspace` and `SignalNoise` are written on those moving `Cells`; `ConeField` §4's "occupancy" keeps label identity, the thing W-026 gave and W-090 withdrew; `FixedModelCells.inside_wall` and `CylinderModel.ModelCells` carry the cylinder as an assumption (W-092); `ConeDynamics` is in the build root and moves cells, lets height go below 0, contains a tent lemma and an angle-test lemma, and has no independent review on record.
7. **`theory/proofs/reproduce.sh` runs `lake exe cache get`, which is a download.** The next session must not run the script as it stands. It should run the individual `lake build` and `lake env lean check/...` steps instead.

## How the items depend on each other

Item 1 (checks) and item 3 (what may be imported) come first, because every later Lean result has to pass the done standard and must not rest on a removed basis. Item 4 (the region and a lattice with neighbours) is needed by items 6, 8, 9 and 10. Item 5 (the field) feeds item 6 (the law). Item 6 is the centre: items 7 (two-part state in the law), 8 (feedback), 9 (dormancy), 10 (nodes), 11 (translation) and 12 (compatibility) each need it, or need its fork answered. Items 2, 13 and 14 can run beside the rest.

---

## 1. Make the proof checks pass and the reproduction honest

**Question.** Can anyone rebuild and audit the Lean as it stands?

**State now.** All modules build and all axiom reports name only the three standard axioms, per `MUST-DO.md`. But `.github/scripts/check_proofs.py` fails on the working tree with 105 errors. 25 are "Obelisk.lean does not import X": the checker requires every module in the build root, while 25 modules are kept outside it on purpose. 26 are axiom reports "not covered", that is, missing from `AXIOM_REPORT_MODULES`; `ConeDynamics` is among them although it is in the root. 52 are "No inventory entry". One is the manifest mismatch and one lists the unlisted files. `reproduce.sh` has no step for any of the 25 out-of-root modules. Four axiom reports do not cover every declaration: `CandidateLawFacts`, `LevelMotionFacts`, `StaleFactspace` and `Expressionspace` (MUST-DO B18). The rough count from the source is 89 printed against about 134 declarations in `CandidateLawFacts` and 76 against about 85 in `LevelMotionFacts`; the other two need an environment scan, because a grep count is not reliable. `check/InteriorDynamicsAxioms.lean` omits `region_reading_fails'` (InteriorDynamics review).

**Cheapest test.** Run `python3 .github/scripts/check_proofs.py` after each change. It takes seconds.

**What settles it.** Give the checker an explicit out-of-root list: modules that are built and axiom-checked but not imported by `Obelisk.lean`. Add every report to `AXIOM_REPORT_MODULES`, which the checker's own comment says can only grow. Add the inventory entries. Complete the four reports from an environment scan, as `TwoPartState` and `PixelNodes` did. Add `lake build Obelisk.<M>` and `lake env lean check/<M>Axioms.lean` steps to `reproduce.sh` for the 25 modules. Leave the `lake exe cache get` line alone, but say in the run folder that the session did not run it.

**Ruling to respect.** W-066: a check's configuration is bookkeeping the head may decide alone. Moving a module into or out of the build root is not; that is item 2.

**Whose.** The session's.

## 2. `ConeDynamics` in the build root

**Question.** Should a module that moves cells, allows height below 0 and contains a tent result be compiled with the root?

**State now.** It was imported into `Obelisk.lean` in `ce12dcf` on the head's reading of Will's "idk what the problem is here" (ledger `dec-20261110-conedynamics-build-root`; the reading is the head's). Its `Cell` has `depth` with no upper bound, so height `1 − depth` can be negative. `tentGap_adds` is a tent lemma (W-085, W-086). `Cell.interiorShare_eq_iotaE` rests on the angle test (W-091). `Cell.move` moves cells (W-090). Its header says W-050 keeps the law a hypothesis. Only `LevelMotionFacts`, which is out of root, imports it. MUST-DO A9 and B19 say no independent review is on record.

**Cheapest test.** Check that nothing in the root imports it (grep: only `LevelMotionFacts` and its check file do). If so, taking it out of the root changes no other root proof.

**What settles it.** An independent review (`starscream`) of the module against W-085, W-086, W-090 and W-091, listing which of its 97 declarations rest on a removed basis. Then one question to Will.

**Ruling to respect.** W-090, W-085 to W-087, W-091; the build root and `main` are his (CLAUDE.md).

**Whose.** The review is the session's. Keeping it in the root, moving it out, or marking it is Will's. The session's pick: move it out of the root and keep it as history, since its own header calls it a hypothesis under test and it rests on three removed bases.

## 3. Know what new work may import

**Question.** Which existing Lean pieces can the new dynamics be built on without bringing a removed basis back in?

**Safe, per the modules' own notes and their reviews.** From `ConeField`: `Innards`, `Generator`, `kernelGen`, `kernelGen_append`, `Innards.reweight`, `FollowsResponse`, `placeValue`, `responseRun`, `response_local`, `Coupled`, `coupledRun`, `coupledRun_follows`, `oneWay_state_driven`, `readResp`, `oneLattice`, `weightFromState`, `shapeField`, `combinedGen`, and the witness points `qAxis`, `qLeft`, `qRight` (this is the list `TwoPartState` used). From `FixedCells`: the 72 declarations its note lists as not resting on the angle test. All of `RightAngleLaw`, `TwoPartState`, `InteriorDynamics` and `PixelNodes`. From the root: `Core`, `StateLaw`, `Geometry`, `Residual`, `Model` and `Coverage`, untouched by the rulings per `MERGED.md` §4.

**Unsafe.** `Interior.pair`, `fromA`, `pairKernel`, `pairGen`, `resultant`, `exprInterior` and anything proved from them (W-091). Anything on drawn regions, the tent or `shadowOf` (W-085 to W-087). `Cells`-based motion laws (W-090). `CylinderModel.ModelCells` and `FixedModelCells` as a rule rather than a stated assumption (W-092). `ConeField` §4's label occupancy, as a model of expression (it re-imports label identity). `StaleFactspace` and `SignalNoise` as written (they are on moving `Cells`; see item 11 for how cheaply they carry over).

**Cheapest test.** For each new module, `#print axioms` plus a grep of its imports and uses against the unsafe list. `TwoPartState` and `InteriorDynamics` already do this in their reports.

**Whose.** The session's. It is a checklist, not a decision.

## 4. The region of expressionspace, and a lattice of fixed places with neighbours

**Picture.** Before: places are points with no neighbours, each reading the field on its own. A cloud of dots outside the cone, none touching. After: the same dots, each joined to its nearest few by a link with a strength. Something can now pass from a dot to the next, and "the gradient between two places" means something.

**Question.** Where can fixed places be, and which places are next to which?

**Proved.** `RightAngleLaw`: `law_iff` (the law holds iff the point is in `cylinder` and on or outside the cone), `law_iff_cylinder`, `lawSolid_iff_cylinder`, `place_law_iff` (for a place: law iff its separation from the axis is at most 1), `law_height_zero` (at height 0 the law holds only on the base circle), `law_on_axis` (on the axis only at the apex), `downPt_unique`, `acrossPt_unique`, `arms_equal` (the two arms have the same length, the place's departure), `departure_le_height_of_law`, `not_law_of_one_lt`. Assumptions: the unit 45° cone; "reaches the cone" read as meeting the cone surface (`DropMeets`, `AcrossMeets`), with a solid-cone variant shown equivalent. Reviewed, pass with changes, applied (`records/runs/20261110-inventory/right-angle-review.md`). `FixedCells` and `PixelNodes` give finite label sets and partitions, but no adjacency. *Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `20261110-inventory/right-angle-review.md`):* The solid-cone variant is shown equivalent for points on or outside the cone (`law_iff_lawSolid`); for points inside the cone the two readings differ.

**Open.** (a) Whether the law is a rule of the model; Will's question "what are the outer bounds of expressionspace?" is answered mathematically by `law_iff` only if it is. (b) Any notion of neighbour. (c) Whether places are a finite lattice or the whole region. "Nodes on a lattice grid" is his consideration, not a ruling (`dec-20261111-pixels-and-lattice-nodes`). The coordinates are "a convenient little transformation" and "fundamentally represent ... gradients of energy" (`dec-20261110-coordinates-represent-gradients-of-energy`, a statement).

**Cheapest test of the premise that a regular lattice fits the region.** Lay a square grid of spacing 1/N over the region {law holds} in a scratch script and count the places at the two edges: the cone surface and the outer wall at separation 1 from the axis. If most of the boundary places sit at awkward cut positions, a grid aligned with the cone, in height, separation from the axis and direction around the axis, is the honest choice, and the choice becomes visible as a hypothesis.

**What settles it.** A Lean structure `Lattice ι` with `[Fintype ι]`, positions `pos : ι → Point` with `Law (pos i)`, a symmetric non-negative link strength `c : ι → ι → ℝ`, and the two boundary sets (places on the cone surface; places on the outer wall). Theorems: finiteness, symmetry, and that the trivial lattice (no links) recovers the `FixedCells` description. Each definition is labelled an ADDED candidate encoding, with its hypothesis or "a tool only". The link pattern is a tool. Which places are neighbours is a hypothesis only if a law is claimed to depend on it.

**Rulings to respect.** W-090 (a cell is a fixed place); W-092 (no cylinder as a rule); "i don't yet want to impose any rule on whether the cast from expressionspace onto the cone can't land on "nothing" or whatever." (`dec-20261110-cast-landing-on-nothing-not-ruled`), so no landing or aperture rule; the inclusion bar; no theory term called "distance" (`dec-20261110-why-distance-arm-lengths-law-question`).

**Whose.** The construction is the session's. Whether the right-angle law is a rule is Will's, one question: "Should every place in expressionspace obey your rule that a line straight down and a line straight across both reach the cone? If yes, the outer edge is the upright wall one unit from the axis, which is where the cylinder was, so it no longer needs a rule of its own." The session's pick: yes.

## 5. The field from the innards

**Picture.** Before (the pairing field, now out): two facts left and right of the axis at half height, and one fact twice as heavy on the axis, give the same reading at every outside place, so the outside cannot tell them apart. After (a field that falls off with separation): at the place half-way up and three quarters of a unit from the axis, the pair reads 13/10 and the single fact reads 32/25. The arrangement shows. The cone's shape is the same in both pictures. Only what sits inside it, and so the field, differs.

**Question.** What does the cone's interior give off, and how much of the interior can the outside learn from it? (Will: "something has to determine the properties of the factspace"; "the shape of the cone is fixed as we know. but the field it generates (as in physics) is very much determined by its innards"; "the cone could create fields based on its shape and interior".)

**Proved.** `ConeField`: `determined` (same innards give the same field, for any generator), `kernelGen_append` (superposition for any kernel), `combinedGen_eq_iff` (shape plus innards: two innards give the same combined field iff they give the same innards field), `shapeField_slideBy`. `TwoPartState`: `falls_off`, `falls_off_field` (for any strictly decreasing positive profile, the nearer of two points reads more), `same_wsum_different_fields`, `outside_tells_apart` (one pair told apart at one place). Assumptions: innards are finitely many weighted points in the solid cone; separation is Euclidean length in the ambient space (mathematics, not a theory term); the profile 1/(1+s²) is a choice.

**Open.** (a) The form of the field. (b) How much the outside can recover: only one pair has been told apart, at one place. The review notes that `same_wsum_different_fields` holds for any kernel that is not affine, so it does not test fall-off as such. (c) How the shape's own field (`shapeField`, which is departure) and the innards' field combine. Plain addition (`combinedGen`) is the only form encoded. (d) Whether the innards can take negative weight.

**Cheapest test.** Numerically, in a scratch script on synthetic numbers only: place k points with weights inside the cone, read the fall-off field at m lattice places outside, and compute the rank of the m-by-k matrix of kernel values as the point positions vary. If the rank is k for generic positions with m ≥ k, the weights are recoverable from the readings once the positions are known. If position recovery fails even with many places, "the outside can learn the innards" is false for this field, whatever Lean says about one pair.

**What settles it.** Lean: for a fixed finite set of interior points, the readings at m generic outside places determine the weights. This is a linear independence of the functions s ↦ k(sep(p, qᵢ)), provable for the 1/(1+s²) profile by its rational form. A stronger target, that the field on any open set of outside places determines a finite innards completely, needs analytic continuation; state it, and leave it open if Mathlib support is thin. Name each field form's hypothesis and its test, per the inclusion bar: "the field falls off with separation from what sits inside" is testable by `falls_off`; "the field is the shape field plus the innards field" is testable only if the two can be varied separately.

**Rulings to respect.** W-091: no field built from lines through A. Measures along lines from A are quantities only (`dec-20261110-measures-from-a-kept-no-meaning`). W-089: things may be placed inside the cone. The inclusion bar. L2 stays given (W-055): the field is not activation.

**Whose.** The session's. A choice of one field form to put to Will would come only after the law (item 6) shows which forms make a difference he would see.

## 6. The law by which the field changes expression at a fixed place: drift plus diffusion (not yet built)

**Picture.** A row of five places running from the cone surface out to the upright wall, with the field strongest near the cone. Reading (a), the field sets the drift: expression leaks from each place to its neighbours, more readily downhill in the field than uphill. Start with all of it at the outer place; it spreads, and settles piled up at the end the field favours. Reading (b), the field sets only the ease of flow: expression leaks equally both ways, faster where the field is strong. It settles spread evenly along the row, and the field changes how fast, not where. Reading (c), change in place: nothing passes between places, and each place relaxes toward a level the field sets there. The surviving shape is the same in all three. Where expression ends up differs: piled by the field in (a), even in (b), and equal to the field's own profile in (c).

**Question.** Will: "Wouldn't the field basically just determine the diffusion gradient?" Which of (a), (b) and (c) does he mean, and does his sentence hold of the one he means?

**Proved.** `ConeField.FollowsResponse`, `responseRun`, `response_local` and `exists_responds` give in-place response laws (reading (c)) for any response function. `TwoPartState` shows that a one-part memoryless law cannot carry his "a cell can be highly excited and still not update its priors" for driven, changing excitation (`one_part_excited_updates`, `memoryless_no_priors`). `PixelNodes.sum_commutes` and `mean_commutes` give a linear in-place law that commutes with aggregation. Nothing with transport between places exists.

**Open.** All of (a) and (b). The sign: whether expression collects where the field is high or where it is low. Whether the total is kept.

**Cheapest test.** A scratch simulation (synthetic, no data) on the five-place row with the potential set to the shape field plus one interior fact under `falloffGen`. Run (a), (b) and (c) from the same start and plot where expression settles. If (a) and (b) end up in the same place for every potential tried, the distinction is idle and need not go to Will. Theory predicts they differ: (a) settles with the logarithm of the amount at each place following the potential; (b) settles even.

**What settles it.** A Lean module (a working name such as `DriftDiffusion`, out of root, axiom report, a `reproduce.sh` step) on the item 4 lattice:
- the law `u (n+1) i = u n i + τ · Σⱼ (k j i · u n j − k i j · u n i)`, with rates `k i j = c i j · g (Φ j − Φ i)`, where `Φ = shapeField + falloffGen(innards)` at the positions, or any generator;
- (a) `g x = exp (x / 2T)`; (b) `g = 1`, with the field entering as a symmetric mobility `c i j · m(Φ i, Φ j)`; (c) the existing `FollowsResponse`;
- theorems: the total is kept under (a) and (b); amounts stay non-negative when `τ` times the largest out-rate is at most 1; under (a) the amounts proportional to `exp (Φ / T)` are stationary (detailed balance, a finite-sum identity); under (b) the even spread is stationary; on a connected lattice the stationary state is unique (a maximum-principle argument on the ratio `u / π`, feasible on a finite graph); and a two-place witness where (a) and (b) settle differently.
- Each choice is labelled. Hypotheses: for (a), "the field sets where expression collects"; test, the settled amounts track the potential. For (b), "the field sets only the speed"; test, the settled state does not depend on the field.

**Rulings to respect.** W-090 (places fixed; expression is what changes; "the state of their expression" is a statement, `dec-20261110-state-of-expression-not-ruling`); "expression is still the word for what sits in the space. "cell" is the unit of space." (`dec-20261110-expression-sits-cell-is-unit`); the inclusion bar; W-091; L2 given (W-055): no rate or temperature is read as activation.

**Whose.** The build is the session's. One question then goes to Will, the fork in finding 1: "When the field acts, does expression flow from place to place, so that what one place loses its neighbour gains, or does each place's expression just rise or fall where it is?" The session's pick: it flows, because "diffusion gradient" is a flow picture. After that, if it flows: "Does the field decide where expression ends up, or only how fast it spreads?" The session's pick: where it ends up.

## 7. The two-part state at a place, inside the law

**Picture.** A place with a fast dial and a slow dial behind a latch. The fast dial follows the field and can climb without limit; the slow dial moves only when the latch opens. Will's "a cell can be highly excited and still not update its priors": the fast dial is high and the slow one has not moved.

**Proved.** `TwoPartState`: `one_part_excited_updates`, `excitation_change_is_update`, `memoryless_no_priors`, `registering_driven_updates` (one part cannot carry the sentence under driven, changing excitation); `TwoPart`, `twoPartStep`, `gate_shut_lasting_constant`, `fast_same` (for every choice of drive, gate and learn); witnesses `excited_without_updating`, `gate_can_open`, `same_excitation_different_updates`, `witness_not_one_part`. `PixelNodes.node_excited_without_updating` and `node_lasting_change_needs_pixel` (at node level). `PersuasionCoupling.persuasive_must_be_persuadable`, `change_needs_two_persuadable`, `loop_needs_both`, with the gate given from outside. Assumptions: "update" means a change of the lasting part; the impossibility is close to definitional (review B1, S1). For excitation held constant at a high level, one part already satisfies his sentence. The witness gate (the reading falls below what the lasting part holds) is the agent's.

**Open.** Which part the item 6 law moves (the fast part, the lasting part, or both); what opens the gate; whether lasting change at a place needs a neighbour's, as persuasion needs persuadability.

**Cheapest test.** In the item 6 simulation, let the flowing quantity be the fast part only, with the lasting part gated by a mismatch between the two. Check whether a place can stay highly excited with an unchanged lasting part while its neighbours update. If flow alone always forces the gate open, for every gate of the mismatch kind, the two-part reading and transport clash, and Will needs to hear it.

**What settles it.** In the item 6 module, a two-part lattice state: the law acts on the fast part, and `learn` and `gate` act place by place. Theorems: `gate_shut_lasting_constant` lifts to the lattice; a witness of a lattice place excited without bound whose lasting part never changes while a neighbour's does. Also the missing witness from the `PixelNodes` review: an unboundedly excited place or node that does change its lasting part (shows the two are independent in both directions).

**Rulings to respect.** His sentence is a statement (Gemini thread, turn 9), not a ruling. No tie of the fast part to activation (W-055, W-082, W-083; `DELIBERATION.md` finding 6).

**Whose.** The session's.

## 8. Feedback between inside and outside, and its regimes

**Picture.** One weighted fact inside the cone, one place outside reading 4/5 of it. Door shut: the weight never changes and the place reads 4/5 forever. Door open: the weight is reset each moment from what the place shows, so the reading changes with the place's own past. The cone and A are untouched either way. Only the contents and the field move.

**Question.** Will: "we should leave the door open to there being at least some sort of feedback mechanism between interior and exterior dynamics. right? have we determined how the interior dynamics are?" (`dec-20261110-door-open-interior-exterior-feedback`, a statement.) No law of interior dynamics exists.

**Proved.** `InteriorDynamics`: `doorShut_innards_const`, `doorShut_field_const` (for every generator); `A_untouched` and `cone_untouched` (by construction, review S8); `doorOpen_field_moves` (witness); the weak loop `weakLoop_settled`, `weakLoop_unique_settled`, `weakLoop_converges`, `weakLoop_perturb_return` (Banach, for a one-step contraction in the largest-component metric); `scalarLoop_weak` and `scalarLoop_settled` (one scalar instance); `lock_in` (a clipped toy map, not a coupled system); `accretion_total_monotone`, `accretion_field_monotone`, `decay_not_ratchet`. `TwoPartState`: `oneWay_lookalike_same_history` (general: under any update that ignores the state, look-alike innards give identical outside histories) and `backAction_parts_lookalikes` (a witness that sets weights; an update that scales all weights keeps look-alikes alike by superposition, review S2). Assumptions: `Coupled` has no outside input; facts never leave the solid cone (`q_mem`, an assumption, review S8).

**Open.** The coupling law. Where the outside meets the inside: through every place, or only through places on the cone surface. Weak-loop conditions for a coupled system on real `Innards` rather than the scalar toy. A round-trip gain below 1 with one leg above 1 (not covered; a weighted metric would cover it). Lock-in in a coupled system of the `ConeField` form.

**Cheapest test.** In the item 6 simulation, couple the interior weights to the amounts at the surface places (weight += ε · amount at the surface) and sweep ε. If no ε gives two settled states, lock-in needs a non-linear coupling, and the session should say so before building one.

**What settles it.** (i) A boundary coupling on the item 4 lattice: the innards update from the places on the cone surface only. Theorems: the weak-loop conditions for it; two settled states for a non-linear coupling (a genuine lock-in on `Innards`, replacing the toy); hysteresis between the switching pushes. (ii) The candidate that expression arriving at the surface passes into the inside, total kept across the boundary. That makes back-action forced by conservation rather than chosen, and gives the inside something to store (item 9). It needs Will's word on meaning before it is more than a labelled candidate, because it says expression can enter factspace.

**Rulings to respect.** W-089 (things may be inside the cone); the anchors in CURRENT-POSITION that "the axiom is deterministic and invariant with respect to the space it defines" and that A "is not computed from the expressions" (nothing reaches A); W-091; the inclusion bar.

**Whose.** (i) is the session's. (ii) needs Will: "Can expression that reaches the cone's surface pass inside and become part of what the inside holds?" No pick until (i) shows whether it matters.

## 9. Dormancy: where a quiet build-up waits

**Picture.** A long quiet, then a trigger. Three shapes of response against the length of the quiet: rising without a ceiling (stored charge), rising toward a ceiling (recovery after exhaustion), or falling with the quiet when there was an earlier episode (fading memory).

**Proved.** `InteriorDynamics`: `memoryless_no_dormancy`, `dormancy_needs_memory` (true by definition, review S4); `hidden_quiet`, `hidden_response`; scalar witnesses `stored_charge`, `recovery`, `fading_memory`; `witnesses_carry_state`. Assumptions: an added outside input (`quietThen`); the witnesses are scalar toys not tied to `Innards` or `Coupled` (review S5). Two of the deliberation's mechanisms (D2, D5) have no witness.

**Open.** Whether the build-up lives inside the cone ("dormant pressure") or at the places ("dormant excitement", the fast part of item 7). A real build-up rule in the coupled system. Witnesses for D2 and D5.

**Cheapest test.** In the coupled simulation of item 8, measure the response to a fixed trigger against the length of the quiet for (i) storage in the interior weights and (ii) storage in the places' fast parts. If both give the same curve shape for every setting tried, the "where" question cannot be told apart by this observation, and asking Will about it would be premature.

**What settles it.** Lift the three shapes from the scalar toy to the coupled lattice system: a store in `Innards` fed by the boundary coupling; a store in the fast part at places. Theorems: the response-after-quiet curve is unbounded-increasing, capped-increasing or decreasing in each case; and a separating statement that one observation (response against the length of the quiet) tells the stores apart.

**Rulings to respect.** W-055 and W-082: nothing dormant is read as activation ("potential activation" in his dormancy sentence would compute L2 from cells, `DELIBERATION.md` finding 6).

**Whose.** The session's, until the curves differ. Then Will, the deliberation's second question ("where should the model keep it while it waits: inside the cone ... or outside, in the cells themselves"; pick: inside), and only after the door question of item 13 is answered yes.

## 10. Nodes on a lattice from pixels

**Picture.** Two pixels make one node. With a shared linear law and node value equal to the sum, two starts with the same node value stay alike at the node: the coarse lattice runs on its own rule. With "most pixels at least 1" as the node value, two starts that both read "off" go different ways: you have to keep the pixels.

**Proved.** `PixelNodes`: `sum_commutes`, `mean_commutes`, `mean_summed_field`, `affine_sum`, `affine_mean`, `cone_response_sum_commutes`; `not_hasNodeLaw_of_split` (the test, in Lean form); `threshold_no_node_law`, `max_no_node_law`, `nonlinear_sum_no_node_law`, `heterogeneous_sum_no_node_law`, `majority_no_node_law`; `node_change_needs_pixel_change`, `node_excited_without_updating`, `node_flips_bounded`, `sum_hides_excitation`; `trivial_follows_iff`. Assumptions: in-place laws only, with no neighbour coupling; the node field is the aggregate of the pixel fields.

**Open.** Coarse-graining under the item 6 law, where pixels exchange with neighbours. A node is not an agent (approved text: an agent "is not one cell and not a cluster of cells"), so nothing here is about agents.

**Cheapest test.** For the item 6 law (a) on a 4-pixel row grouped into two nodes, check numerically whether the node sums evolve by a law of the node sums alone. Known prior art (lumpability of Markov chains, Kemeny and Snell) predicts: only if every pixel in a node has the same total rate into each other node. A row with the field varying across a node should fail.

**What settles it.** Lean, in the item 6 module or beside it: under the transport law with a partition, a node law exists iff the rates are lumpable (each pixel of a node has the same summed rate into each other node). One direction is a finite-sum computation; the other follows the pattern of `not_hasNodeLaw_of_split`. Corollary: under reading (a), a field that varies inside a node breaks the node law, so the lattice spacing has to resolve the field.

**Rulings to respect.** The pixel and node words are his consideration (`dec-20261111-pixels-and-lattice-nodes`); "cell" stays as "the fixed canvas", one fixed spot (`dec-20261111-cell-is-one-fixed-spot`, his "1st"). Nothing is renamed here; that is tracker #136.

**Whose.** The session's.

## 11. Translate or mark the moving-cell results

**Question.** The slide, the gated slide, the aim law, the gradient run and the version readings were proved for cells that move. Under W-090 ("yes, cell is "a fixed place"") does any of it survive, and in what form?

**Proved.** `ConeField` §4: `followsStep_iff_occ` (any step law on moving cells is equivalent to a transported law on the occupancy of fixed places), `followsSlide_iff_occ`, `followsContentHeld_iff_occ`, the recovery `ofOcc`. `FixedCells`: the "cannot hold" results for the slide, the gate, the projection and the aim, which are statements about one frame only. Not translated: `GatedSlide`, the aim law (`VersionCandidates`, `FixedCells`, `CylinderModel`), the gradient run, `VersionCandidates`, `VersionReadings2`, `MoveKinds`, `SlideLaw`'s per-cell results, `CandidateLawFacts`, `LevelMotionFacts`. Assumptions of the translation: places are all points of the region, a continuum; the state at a place is *the set of labels* at it; the transported law is not local.

**What the translation really carries (agent's finding).** The occupancy state keeps which labelled cell is where, which is identity by label, the thing W-026 ("same cell") gave and W-090 withdrew. So the translation re-reads moving tokens as a field of labelled occupancies. It is faithful only under the transport reading of finding 1, and only on the continuum.

**Cheapest test of "it carries to a finite lattice".** By `shapeField_slideBy`, one slide step multiplies a place's departure by (1 − r). A finite set of places closed under a slide with 0 < r ≤ 1 therefore has every departure 0: the largest departure m gives m(1 − r)ⁿ in the set for every n, and these are all different unless m = 0. So no finite lattice of places off the surface is closed under the slide, and a finite-lattice version is a new, discretised law, not a translation. This is a five-line Lean lemma and should be proved first.

**What settles it.** (i) For every module above, a header note saying it rests on moving cells, with the list of declarations that do not (as `ConeDynamics` and `FixedCells` already have). This is MUST-DO B17 and C26. (ii) If Will answers the item 6 fork with "it flows": a label-free translation, the pushforward of a measure of expression under the step map (Mathlib `Measure.map`), proving that the slide's per-cell results become statements about the pushed-forward amount. (iii) `StaleFactspace` and `SignalNoise` carry over almost for free: their `transport` lemmas (`transport_held`, `transport_persuaded`) show their content does not depend on the places, so restating them on `FixedCells` is mechanical.

**Rulings to respect.** W-090; "slide" is the agent's word, not his ("??? what "slide" this seems like a made up convention", `dec-20261110-slide-is-made-up-convention`), so no new text calls anything his slide; W-085 to W-087 (the gradient run's drawn parts stay archived).

**Whose.** (i), (iii) and the lemma are the session's. (ii) waits on Will's answer in item 6.

## 12. Compatibility, now that departure is a coordinate of a fixed place

**Question.** `GAPS.md` P4 records Will's 2026-10-11 proposal: an expression's departure measures its compatibility with A, with zero departure as full compatibility and no formula selected. With fixed places, departure is a fixed property of the place. What changes, then, when compatibility changes?

**State.** Nothing is proved. Under the transport reading, compatibility belongs to where expression sits, and changes as expression flows toward or away from the surface. A drift toward the surface (item 6 (a) with the shape field as potential) would then be a drift toward compatibility. Under the in-place reading, a place's compatibility never changes, and anything changing must be carried by the state.

**Boundary with what is held.** L3 is "some reading of the relative positioning of charged expressionspace vs the cone surface" (Will, `dec-20261110-l3-is-a-reading-hold`), held with "do nothing with them". A reading of expression against the surface is L3's ground. So the session states the two readings above as consequences of the item 6 fork and proposes no reading, measure or aggregate.

**Cheapest test.** List every carrier sentence that ties compatibility to departure along a trajectory: `GAPS.md` lines 277, 281, 378, 386; `ONTOLOGY.md` line 48. Check whether any Lean definition encodes P4. If none does, there is no stale Lean.

**Whose.** The listing is the session's. The meaning is Will's, after the item 6 fork, and only as far as it does not touch L3.

## 13. Line 15 and "the same for every A" (register R-16)

**Question.** Line 15: "If the axiom under operative observation changes, so too does the interior space, definitionally." Line 67: the cone is "the same for every A". Can the inside change while A stays the same?

**Proved.** `InteriorDynamics`: `line15_iff_injective`, `region_reading_fails`, `region_reading_fails'`, `content_reading_iff`, `one_direction_allows_motion`. All are close to definitional (review S1 to S3). They show a dilemma, not a derivation: either "interior space" carries more than the region, or line 15 and line 67 are in tension.

**Open.** The reading. Nothing built treats the door as shut.

**Cheapest test.** None in Lean beyond what is done. The remaining question is one of meaning.

**Whose.** Will, the deliberation's first question, one at a time: "When A stays the same, can what is inside the cone still change, with the cone's shape staying fixed, or does a fixed A mean everything inside stays exactly as it is?" The session's pick: it can change. Items 8 and 9 do not wait on it, since his "leave the door open" already allows door-open constructions as candidates. It should be asked before any feedback result is offered as more than a candidate.

## 14. The roughly 230 "neither" items: a triage plan, not a list

**Question.** Which of the open rows in `records/runs/20261110-inventory/` (sweeps `A-gemini-thread.md`, `B-handoffs-and-standing.md`, `C-lean.md`) still need work, and where does each go?

**State.** `MERGED.md` §5 puts the count at about 230, 17 of them questions or directions. `B` alone has rows marked NEITHER (56), NEITHER (paper) (13), NEITHER (tested in Python only) (4) and NEITHER (reversible by "undo") (3). The status strings vary, so a grep undercounts.

**Plan.**
1. A script (scratchpad, read-only on the sweeps) pulls every row whose status begins with NEITHER into one table with its sweep and row id. The table, not the prose, is the deliverable. Normalise the status strings first.
2. Tag each row with what it waits on: **held** (L3, V, the residual space, the density line, H1 or the asymptote: mark as held, do nothing); **removed basis missed** (rests on the angle test, drawings, the tent or the cylinder as a rule: re-tag as thrown out, naming the ruling); **moving cells** (to item 11); **the flow-or-in-place fork** (to item 6); **field, law, feedback or dormancy** (to items 5, 6, 8, 9); **paper or Python only** (needs a Lean statement, or a re-run of a MacBook script that was not re-run here; say which); **a question or direction of Will's** (to his queue only if still live, quoted from the ledger); **bookkeeping** (out of this agenda).
3. Only rows that no agenda item absorbs get individual work.

**Cheapest test of the plan.** Tag a random 20 rows first. If more than three fit no tag, revise the tags before tagging the rest.

**Done when.** Every row has one tag and one destination, and the counts per tag are recorded in the run folder.

**Whose.** The session's.

---

## Held, not to be worked on

L3, V = L2 · L3, the residual space, the density line, the asymptote hypothesis H1: unchanged and on hold (`dec-20261110-l3-unchanged-only-tent-and-envelope-basis`, `dec-20261110-l3-is-a-reading-hold`; register R-1 to R-3; and on 2026-11-11, "do nothing with them"). No new meaning is proposed for any of them here. Items 6, 12 and 14 touch their ground and stop at its edge. Activation L2 stays given from outside (W-055), with its meaning fixed by W-082 and W-083. No item computes it, and no rate, temperature, fast part or store is read as it. MUST-DO A10 ("given from outside" against expressionspace as where activation is observable) is not ripe.

## True by construction (do not count these as findings)

- `InteriorDynamics.A_untouched` and `cone_untouched`: A has no slot in the state, and facts are typed to lie in the cone.
- `InteriorDynamics.region_reading_fails`, `content_reading_iff`, `memoryless_no_dormancy` and `dormancy_needs_memory`: they unfold the definitions.
- `TwoPartState.one_part_excited_updates`: the line falls at the definition of "update"; for constant high excitation one part suffices.
- `TwoPartState.same_excitation_different_updates`: it shows a hidden variable exists, nothing more.
- `TwoPartState.same_wsum_different_fields`: it holds for any kernel that is not affine, not only for fall-off.
- The look-alike pair in `TwoPartState`: one place, one tuned weight. The general one-way theorem is the content.
- `RightAngleLaw.arms_equal`: it is the 45° slope of the cone.
- `SignalNoise`: its own header says several results "unpack the agent's definition".
- `ConeField.followsStep_iff_occ`: a re-indexing, faithful but not local, and it keeps labels.
- `PixelNodes.trivial_follows_iff` and the `*_id` lemmas: the identity partition.

## Will's queue from this agenda, in the order the work needs it

1. Whether the right-angle law is a rule of the model (item 4).
2. Whether expression flows between places or changes where it is (item 6), and then whether the field sets where it ends up or only how fast it spreads.
3. `ConeDynamics` in the build root (item 2), after its review.
4. The door question: can the inside change while A stays the same (item 13).
5. Whether expression reaching the surface can pass inside (item 8 (ii)), only once item 8 (i) shows it matters.
6. Where dormancy waits (item 9), only after 4 is answered yes and the curves differ.

Each goes one at a time, in plain words, with the session's pick first (W-065).

## Conduct for the session doing this work

Do not run `reproduce.sh` as is (it calls `lake exe cache get`). Do not send Obelisk definitions or theorem text to remote search tools. Do not use external provers. Each new module needs: out of root unless Will says otherwise, a `check/<M>Axioms.lean` from an environment scan, a `reproduce.sh` step, a checker entry, a build record, and an independent review before its results are reported as standing. Every definition is labelled an ADDED candidate encoding, with its hypothesis or "a tool only", and its test.

No application leakage was found in the modules read for this agenda; this was not an exhaustive check. One provenance flag: `GatedSlide` uses the update order written by the Gemini agent (`piStep`, register R-10), not by Will.

STATUS #133: agenda written, 14 items
