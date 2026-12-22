# The work of 2026-11-09, sorted: what sticks and what does not

> **Overtaken 2026-11-11** (banner agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132). This page describes the state of 2026-11-10 and is kept as written; it is no longer the current view. It was overtaken by Will's rulings W-089 to W-093 (`theory/APPROVALS.jsonl`: nothing-inside-the-cone withdrawn, a cell is a fixed place, the angle test from A out, no cylinder, a cell is one fixed spot like a pixel or voxel) and the change records TC-034 to TC-038 (`theory/changes/`), and by the Lean work since (25 modules now sit outside the build root). For where things stand now, read `records/runs/20261111-seal/HANDOFF.md`.

Agent-written by the Claude Code head session `346801cb`, 2026-11-10, on Will's order: "We need to fold in all the work from today and determine what sticks and what needs to still be fleshed out more. That's top priority. That's why we started doing lean proofs".

**The test used.** A result sticks when it is proved in Lean with no `sorry` and no `axiom`, depends only on the three standard axioms, and is stated on Obelisk's own objects. That is the repository's existing standard, and by W-073 [his] a proved result is "proved under [its] stated assumptions, but not adopted into the theory" until he says otherwise. Nothing below is adopted. Nothing below is committed.

**What was done today to apply the test.** Three new Lean modules were written by three Opus 5.5 provers, each in its own file. I rebuilt all three and reran their axiom reports myself: all exit 0, no `sorry`, standard axioms only. I read the headline statements. An independent review (Sonnet 5.5, the repository's `starscream` reviewer) then checked whether each statement says what it is claimed to say: **pass with changes, no blocking finding, seven wording findings**. Its report is `readers/R5-review-new-lean.md`. Every one of the seven is applied to the wording below and marked **[review]**. The Lean files themselves were not changed after the review; their headers and doc-comments still carry the looser wording it flagged.

| Module (all untracked, none imported by the build root) | Theorems | What it tests |
|---|---|---|
| `theory/proofs/lean/Obelisk/WedgeLorentz.lean` | 35 (44 declarations reported) | the three geometric results the MacBook audit kept as sound on paper |
| `theory/proofs/lean/Obelisk/LevelMotionFacts.lean` | 55 | what the 11-09 "level motion" does, measured on Obelisk's own objects |
| `theory/proofs/lean/Obelisk/CandidateLawFacts.lean` | 64 | the candidate law's own machinery, as coded |
| `theory/proofs/lean/Obelisk/ConeDynamics.lean` (from 11-09) | 70 | the dictionary and the level-motion step, on a private `Cell` |

---

## 1. Sticks: proved today on Obelisk's own points and places

These are statements about the geometry the library already has (`Point`, `Place`, `halfWidth`, `WedgesApart`, `wedge`, `gapOf`). They need no law of motion.

1. **Wedges apart, as one number.** For two points strictly outside the cone and at or below A's height, `WedgesApart p q` holds exactly when the Lorentz pairing of the two, divided by the product of their separations, is at most −1. (`wedgesApart_iff_nform`.) This was the audit's result G1.
2. **Three cases, exhaustive and exclusive.** For cells strictly off the surface (a cell exactly on the surface has zero separation and is outside this result **[review]**), the same number sorts every such pair into apart (at most −1), crossing (strictly between −1 and 1) or nested (at least 1), and each case is an exact statement about the angle between them and their half-widths. Nested implies one wedge inside the other; the converse, and any tie between "crossing" and the two wedges overlapping as sets, is not proved **[review]**. (`trichotomy`, `apart_iff_angle`, `crossing_iff_angle`, `nested_iff_angle`, `wedge_subset_of_nested`.)
3. **Half-width, departure and separation are one relation.** σ² = d·(d + 2D) and tan(α/2) = d/σ, on points and on places. (`sep_sq_eq_departure`, `tan_half_halfWidth`, `place_sep_sq`, `place_tan_half`.) This was G2.
4. **A conditional no-go for circulation.** If the 45° cone is read as a light cone (a reading nobody has adopted), then any point "downstream" of another is nested with it, so the two directions are less than a quarter turn apart; and two points in opposite directions are never related. (`precedes_nested`, `precedes_angle_lt_pi_div_two`, `precedes_not_opposite`.) This was G3, Theorem C. It bears on C-007 and C-011: under that reading the cone's own order cannot carry a turn round the axis.
5. **Shrinking departure at fixed height and direction never raises the gap.** For any drawing that respects dominance (the hull and the tent are proved instances), replacing one place by another at the same height and direction with no larger departure does not raise the gap, the rest of the configuration held. (`gap_replace_le`, `hull_gap_replace_le`, `shadow_gap_replace_le`.) A fact about the existing geometry; it selects no drawing and no motion. It is not proved for the sector or the sweep, which have no dominance proof in the library, and it says nothing about the 11-09 level motion, which holds a different pair of quantities fixed **[review]**.

**One correction Lean made to the source.** Result 1 is false above A's height: the module carries a counterexample at height 1.9. Cells are below A by W-020, so it does not touch cells, but the audit's table stated it for "outside points" in general.

---

## 2. Proved today, about the candidate law as coded (adopts nothing)

True of the law the MacBook wrote. They say the law is well-formed in these respects. They say nothing about whether the law is Obelisk's. The reviewer compared the Lean definitions with the Python line by line: the persuadability step, excitation, calendar relaxation, the nearest-neighbour exchange, fatigue, the refractory counter and the retarded read are faithful; the one-moment step is a simplification that drops noise, the clock, calendar relaxation, longer links and the perception term **[review]**.

1. **Persuadability stays between 0 and 1** across one close-then-open step and one calendar relaxation, given non-negative excitation. These are one-step facts; they are not yet chained along a whole run of the law **[review]**. (`piStep_mem_Icc`, `calRelax_mem_Icc`.)
2. **The product gate** lies in [0, 1], is at most either side, is zero when either side is zero, and is symmetric.
3. **An unpersuadable cell is cut out of the exchange term, and only that.** With the persuadabilities held fixed, it takes up no exchange and no other cell's exchange term depends on its activity. It is not isolated along a run: its firing still feeds its neighbours' persuadability, which reads the ungated count, and is still deposited in the order **[review]**. (`exchange_self_zero`, `exchange_indep_of_unpersuadable`.)
4. **Fatigue stays bounded** by max(F₀, c·τ) for any sequence of firings, with calendar decay mixed in. (`fatigue_bounded`, `fatigue_bounded_interleaved`.)
5. **Refractoriness**: a unit that fired cannot fire for the next R moments, and can at the one after. (`RefTraj.silent`, `RefTraj.can_fire_again`.)
6. **No direction without a built-in asymmetry.** For the noise-free law with nearest-neighbour links and the asymmetry term set to zero, with mirror-symmetric constants, start and outside input, every state stays mirror-symmetric and each pole's net flow round the ring is exactly zero. (`lawTraj_symmetric`, `lawTraj_flow_zero`.) The zero flow is the symmetry restated. The code's default for the asymmetry term is 0.5, not zero, so the law as normally run is outside this theorem; and with quadrant-valued constants the symmetry holds about the half-cell mirror, not the mirror through a cell **[review]**. What it establishes: any loop direction the law shows comes from that term or from the inputs.
7. **The four-pole chain's turning mode**: the algebra of the audit's Theorem 1, a fact about a four-state chain and not about the code **[review]**. (`lean_rateQ`, `lean_hasDerivAt`.)
8. **From `ConeDynamics.lean` (11-09), the parts that are real**: under the level-motion step the half-width never widens, so links only close; the ring link counts (nearest neighbours for half-widths between π/N and 2π/N; five each side at 24 cells); the half-width identities on the private `Cell`.

---

## 3. Lean shows it does not work, or not as stated

1. **The level motion takes a cell out of Obelisk's space.** Proved today: under the 11-09 step a cell's height strictly falls, its distance from the axis strictly rises, and its distance from A strictly rises. After a computable total amount of motion its height is below 0, and it is then not a `Place` at all. This needs the motion's rate constant to be positive; the dossier declares no value for it and the code's default is 0, at which nothing moves. The theorems take the amounts of motion as given numbers, not as the amounts the firing law would produce **[review]**. (`depth_lt_move`, `lean_lt_move`, `distA_lt_move`, `applyRates_leaves_slab`, `applyRates_not_place`.) Worked case: a cell at height 0.5 and axis distance 1, departure shrunk from 0.5 to 0.4, ends at height 0.2625 and axis distance 1.1375.
2. **While the cell is still in the slab its interior share falls** (`iotaE_move_lt`), but **what the motion does to the gap is not decided.** For a single cell alone, neither the old nor the new drawing contains the other under the tent or the sector, so the library's enclosure lemma cannot order the two gaps; with other cells present it might **[review]**. (`move_not_mem_drawn_sector`, `point_not_mem_drawn_sector_move`, `point_not_mem_drawn_shadow_move`.) The motion was presented as closing the gap; in Obelisk's own sense of the gap that is unproved either way.
3. **The dossier's general claim about gates is false.** It says any gate that is symmetric, at most the smaller input, and 1 at (1, 1) "gives the same theorems". Lean has a gate meeting all three under which an unpersuadable cell still changes its neighbour's exchange. That gate takes negative values, so it refutes the letter of the claim and not its evident intent. The repaired claim (gate also non-negative) is proved only as far as "zero when either side is zero, on [0, 1]"; it is not yet joined to the isolation result, which is proved for the product gate only **[review]**. (`badGate_stated`, `exchange_badGate_depends`, `AdmissibleGate`.)
4. **"Persuadability stays in [0, 1]" needs two conditions the code does not check**: non-negative excitation and a relaxation rate in [0, 1]. Lean has a counterexample for each. The code accepts negative outside amplitudes.
5. **The no-direction result needs more than the dossier says**: with per-cell constants (the 18:08 ruling 3), those constants must be mirror-symmetric too. Counterexample proved.
6. **Height read as a share is not a ratchet.** Every new fact that does not rest on a given fact lowers that fact's share. (`share_insert_not_lt`, `share_not_ratchet`.) This was the audit's own finding; it is now in Lean.

---

## 4. True by construction: says nothing beyond its own definition

From `ConeDynamics.lean`. Each is correct and each is a restatement of how the step was defined.

- The gap is multiplied by `exp(−η·r)`, the level and the direction are held, and the gap stays positive.
- Quiet windows leave cells where they are (the quiet step is defined to copy them).
- Zero uptake freezes the cell.
- Swapping the two poles changes nothing (`a + b = b + a`).
- "Not Markov on configuration" (a hidden rate is attached to the state by definition).
- "The winding of a cell's direction is zero" (the direction is never changed; the theorem does not mention the motion).

The dossier's "resolved [M]" for C-036, and its C-035 and C-007 / C-011 entries, rest on these. They resolve nothing about those conjectures.

---

## 5. On paper only: not in Lean

From the dossier, labelled "[M] proved" there. [reader R3 lists the line numbers]

- R1 to R8, and the parts of R9 beyond the coordinate identities (the window, the horizon, the Minkowski form).
- The wave-pass statements W1 and W2.
- Propositions 1 and 3; the Hopfield-energy and textbook-chain statements M1 to M6; the likelihood statements N1 to N5.
- P2, P3, P6; C1 to C10; T1 to T5; the perception and inference statements (PP, QI, encoder).
- TT1, SP2, SP3, HC1, HC3, CP1, CP3.
- C3D1's claim that the cone field "is §5's law firing for firing", and C3D6.
- The finite-noise form of the no-direction result (today's Lean covers the noise-free law only).
- The audit's bridge equations (§4.3) and its operator identity (§4.4), which the audit itself marks as proposed.

---

## 6. Numerical only

- Every simulation figure in the dossier. By its own statement none has been rerun since the 18:08 rulings changed the law.
- The "meld" (linked persuadable cells firing together, a 100-fold ratio): ordinary Ising behaviour at hand-set values, per the audit.
- The 9 Python tests pass on this machine (reported in the 11-09 reconciliation; I did not rerun them). They check that the code agrees with itself.

---

## 7. Tested on real data

- The law as simulated on 11-09 has not been scored against any record.
- Earlier versions and reductions were scored nine times over 11-07 to 11-09. None beat "tomorrow looks like today". No common loop direction was found. [bundle]
- In his words via the MacBook session's correction: those results are valid for what they tested.

---

## 8. Where the candidate law runs against his rulings

His words are quoted; the conflict is with the law as written, and each is his to weigh.

| Ruling | His words | The law |
|---|---|---|
| W-024 | "Can change" (a cell's direction) | Direction fixed for every cell, forever. |
| W-055, W-077 | "Keep it given from outside" [answered]; "Obelisk then receives that value from outside; the theory itself does not calculate it from the cells." | Calls activation "the units' firing". |
| W-082 | "low activation = something like apathy towards the A" | Nothing that fires refers to A. |
| W-054 | "3" [answered]: an agent is not a cluster of cells | "an agent is a pattern over cells". |
| W-016 | "no, nothing can be placed inside the cone." | Deposits are registered inside. |
| S50 / the slab | the state space "stays between base and apex levels" [approved text] | Cells sink below the base (bin 3, item 1). |

---

## 9. What still needs to be fleshed out

Stated as what is missing, not as what to do.

1. **A motion that stays in Obelisk's space.** The 11-09 level motion leaves it. Bin 1, item 5 shows one kind of motion (departure shrinking at fixed height and direction) that provably never raises the gap under the hull and the tent. Whether a cell should move that way, sink as the 11-09 law has it, or something else, turns on what height means, and that is his.
2. **Whether the 11-09 motion shrinks or grows the gap.** Undecided in Lean. It needs a formula for the volume of one cell's tent and sector as a function of height and axis distance, which the library does not have.
3. **A in the dynamics.** The law has no term that depends on A.
4. **What one cell of the law is in a real system.** Unruled; the data tests each chose a different answer.
5. **L2.** Neither the law nor any placement supplies it. W-077 makes measuring it a research priority and approves no method.
6. **The firing law itself is not in Lean beyond its noise-free one-step form.** The clock, the order and its retarded read as a process, and all the probability are absent.
7. **The link between the law's uptake and the rate in the level motion.** `ConeDynamics.lean` takes the rate as a free number.
8. **Cells appearing and leaving, and any movement in direction.** Absent from the law; present in the theory and in the Minneapolis placement.
9. **Sector and sweep drawings for bin 1, item 5.** Proved only for drawings that respect dominance; the library proves that for the hull and the tent.

---

## 10. His to decide, when he wants them

1. Which of the four Lean modules go into the build root, stay in the repository outside it, or go.
2. Whether the bin 1 results become rows in the claim map as "proved, not adopted".
3. Whether any motion is to be put forward as the candidate for the governing dynamics, and which questions in section 9 come first.

---

## 11. Added overnight, after the first version of this page

On Will's words "do literally everything you possibly can up to where you need me". The provers applied all seven review findings to their files and extended them; a fourth module, `Obelisk/MoveKinds.lean`, was added. Rebuilt and axiom-checked by the head after the last edits: `WedgeLorentz` 62 theorems, `LevelMotionFacts` 76, `CandidateLawFacts` 89, `MoveKinds` 172. A second review is in `records/runs/20261110-fold-in/review.md` (pass with changes, nothing blocking); its findings were applied by the provers afterwards, and those last edits are not themselves reviewed. Every "can raise" witness in the catalogue and in the level-motion module is now a proved cell distinct from the moved one. Where this section and sections 1 to 3 differ, this section is the later word.

**Adds to section 1 (sticks, on Obelisk's own points and cells).**

- Surface cells are now covered. A cell on the surface has an empty wedge and never crosses another cell; it is apart from or nested with the other according to whether its direction lies outside or inside the other's half-width. (`trichotomy'`, `surface_left`, `surface_right`.)
- For two cells strictly outside the cone the three cases are exactly relations between the wedges as sets: apart means disjoint, nested means one contains the other, crossing means they meet and neither contains the other. (`apart_iff_disjoint`, `nested_iff_subset`, `crossing_iff_sets`.)
- The "downstream" order of the conditional no-go is the library's existing `Reach` relation, with no hypotheses. (`precedes_iff_reach`.)
- For a cell, tilt, half-width and interior share are each a strictly increasing function of one number, the relative departure d/(1−h). (`tanTilt_eq`, `halfWidth_eq`, `share_eq`.) No drawing is involved.
- A catalogue of five elementary moves of one cell (slide in, toward A, straight down, turn, rise at fixed departure): for each, whether it stays a cell, what it does to departure, distance from A and the three quantities above, and what it does to the drawn volume under the tent, the sector and the sweep, alone and with other cells held. The table is in `TOMORROW.md`. Two moves, sliding in and moving toward A, never raise the drawn volume under any of the three drawings and strictly lower it for a lone cell. The catalogue selects no move.
- Section 1 item 5 is superseded by the stronger statement: a slide at fixed height and direction never raises the drawn volume under the tent, the sweep and the sector. The library's sector counterexample is a pull that changes height, not a slide. (`sector_slide_never_raises`, `sector_pull_raises_on_places`.)

**Adds to section 2 (about the candidate law as coded, within the noise-free one-moment step).**

- The one-step bounds now hold along a whole run: every persuadability and activity in [0, 1], every rest count at most R, every fatigue bounded, given admissible constants and non-negative outside input. Excitation being non-negative is derived, not assumed. (`lawTraj_invariants`, `lawTraj_excitation_nonneg`.)
- A run exists and is unique for every parameter set, start and input sequence. (`lawTraj_exists`, `lawTraj_unique`.)
- The exchange cut-off for an unpersuadable cell holds for any non-negative gate along a run. (`lawTraj_exchange_cutoff`.)
- An unpersuadable cell is not isolated, in the version of the law the Lean models (persuadability updated by the law itself): in a three-cell example it fires and changes its neighbour's later persuadability through the ungated count of lit neighbours. (`unpersuadable_still_acts`.) The second review ran the code and found the other version, with persuadability fixed from outside and `register_unpersuadable=False`, does isolate such a cell; that version is not modelled in Lean **[second review, B1]**.
- Direction: with mirror-symmetric data the flow is zero whenever the two link weights are equal (general). That unequal weights do produce a flow is shown by one four-cell, one-moment example at the code's default weights, with other parameters that are not the code's defaults; it is an example, not a general statement **[second review, B7]**. (`lawTraj_flow_zero`, `chiral_flow_nonzero`.)

**Adds to section 3 (does not work, or not as stated).**

- The exact amount of level motion at which a cell goes below the base is now an if-and-only-if. (`applyRates_exit_iff`.)
- Section 3 item 2 is sharpened: under the tent, with other cells present, the level motion's effect on the drawn volume depends on the cell. One explicit cell high near A never raises it; any cell at distance 1 or more from the axis has a neighbour beside which it strictly raises it. (`tent_move_never_raises_example`, `tent_move_raises_beside_neighbour`.) For a lone cell it remains undecided.

**Stopped.** A Lean attempt at a closed form for one cell's tent volume, started by the head to settle the lone-cell case, was stopped on Will's remark that the tent "seems like a redundant blocker". Section 9 item 2 stays open and is no longer being worked.

**Changes to section 9 (what still needs fleshing out).**

- Item 1 now has its facts laid out (the catalogue) and still has no answer: which move a cell makes is his.
- Item 9 is answered for the slide: tent, sweep and sector all never raise.
- New item: whether L3 has to be read from a drawn volume at all. The drawing-free quantities above are what exists if not.
