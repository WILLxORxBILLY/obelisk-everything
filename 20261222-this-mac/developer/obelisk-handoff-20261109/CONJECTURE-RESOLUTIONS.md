# Obelisk's open dynamics items under the 2026-11-09 law

Agent-written 2026-11-09, about 21:05 CST, on Billy's order of 20:52 CST. Source: `/Users/wrm/Developer/billy/notes/model-update-20261109/UNIFIED-MODEL-20261109.md` §6.9, with the evidence it cites. Obelisk records are cited at `/Users/wrm/Developer/obelisk-theory`, HEAD `ef50064`.

**Which law the numbers come from.** Every [N] figure below comes from runs of the law as it stood before Billy's rulings of 18:08 CST, with the counter as the only answering pole and no calendar relaxation: REFUTATION.md's sweep, the noisy run of UNIFIED §8.4, and P4 and π-E2. None has been rerun under the symmetric poles. The [M] items are proved for the law as it now stands.

"Resolved" below means: under the law of `DYNAMICS-SPECIFICATION.md`, the item's statement is proved [M] or holds by construction. It does not mean that Obelisk's record changes status. Obelisk's records stay as they are until Billy rules, and the law itself is a hypothesis under test (W-050).

## Summary

| Item | Under the law | How far |
|---|---|---|
| W-050 | the law is a hypothesis of motion, as W-050 requires | consistent; not tested on data |
| C-007 | activation turns round the axis in loop order | supported [N]; not proved; winding not computed |
| C-011 | circulation and self-sustaining cycles occur; cells move in place | partly: [N] for circulation, [M] for motion by construction |
| C-035 | configuration is a function of state; the quadrant record is not first-order Markov | consistent: [M] and [N] |
| C-036 | quiet freezes the configuration; nothing relaxes unforced | resolved for parts 1, 2 and 4 [M]; part 3 not modelled |
| C-037 | each cell's firing cycle is a loop; persuadable patches meld and travel | partly [N]; part 1 (oscillating departure) not represented |
| R7 | persuasion gates exchange and motion | resolved [M] |
| R8 | the order acts by constraint only; the motion carries no signal from it | resolved as unchanged [M]; the field E does not drive the motion |
| R9 | levels, setpoint distance, setpoint depth and half-width are kept and move as R9 says | resolved [M] |

## W-050: motion is a hypothesis under test

- **Obelisk's record.** `theory/APPROVALS.jsonl` line 85, W-050, 2026-10-29, Billy's verbatim "The second". The theory does not say how cells move. "Cells move down the slope of the extra room" is the programme's hypothesis under test, not a claim of the theory.
- **Under the law.** `DYNAMICS-SPECIFICATION.md` §7 is one candidate motion: g(s + 1) = g(s)·e^(−η_g·π·u), driven by persuasive uptake, along each cell's level, toward its setpoint. No value of η_g is declared, and nothing has been fitted.
- **How far.** Consistent with W-050: it is offered as a hypothesis, not a claim. Whether cells move by this law at all is Billy's to rule, then a test for data.

## C-007: directional circulation as winding round the axis

- **Obelisk's record.** `theory/conjectures/C-007-directional-circulation-as-winding-around-axis.md`, a pointer to extension E6. In E6 (`origin/origin-2026-09/research-20261011-deep-passes/obelisk-research-20261011/EXTENSIONS.md` line 196): the aggregate direction winds a whole number of times per cycle, and the agent circulates when that number is not zero.
- **Under the law.** What turns is activation over fixed cells, not the cells; a cell's θ never changes. With χ > 0, summed over a window-level record of four quadrant counts:
  - the quadrant phase turned in loop order in 1,270 of 1,507 noise-free runs;
  - the quadrants never lit in strictly reversed loop order (0 of 1,507);
  - they lit in strict loop order in 768 of 1,507.
  These figures are from `notes/refutation-20261109/REFUTATION.md` E7.
- **How far.** Supported numerically [N]. Not proved. E6's winding number per cycle was not computed.

## C-011: internal motion, circulation and endogenous cycles

- **Obelisk's record.** `theory/conjectures/C-011-internal-motion-circulation-endogenous-cycles.md`, a pointer to `theory/CURRENT-POSITION.md` line 263: these "appear as strong unproved implications in the source. Their mapping remains unresolved."
- **Under the law.**
  - Waves circulate round the compass. Of 150 triggered waves still running at 150 windows, 100 were still running at 1,500, at a low steady rate (REFUTATION.md E6). The circulation sustains itself.
  - Cells move in place (h, d) by level motion (§7).
- **How far.** Partly. [N] for circulation and self-sustaining cycles. [M] by construction for motion in place. Motion in direction θ is not part of the law.

## C-035: Markov on state, not on configuration

- **Obelisk's record.** `theory/conjectures/C-035-markov-on-state-not-on-configuration.md`. The kernel is on states; configuration is read off the state and is in general not Markov; residue appears in positions without positions storing it.
- **Under the law.**
  - The state holds activity, refractory counts, fatigue, persuadability, the order and every cell's place. The configuration, every cell's (h, d, θ), is a function of it [M].
  - Two runs with the same configuration but different refractory or fatigue states have different next laws, since the margin depends on them [M].
  - On the four-quadrant record, the quadrant lean kept 0.868 of itself through one turn, against 0.009 for a first-order chain fitted to the same record (UNIFIED §8.4) [N].
- **How far.** Consistent, both as a statement about the kernel [M] and as a measured lack of first-order memory in the coarse record [N].

## C-036: quiescence is maintained configuration

- **Obelisk's record.** `theory/conjectures/C-036-quiescence-is-maintained-configuration.md` line 20. Billy: "Option A is the right answer. people still go to work and go through the motions and run their progrommatic loops. it's really loops all the way down." Its parts: (1) with no disturbance the configuration persists and nothing relaxes it to the cone; (2) persistence is maintenance; (3) when a loop stops, the expression leaves the configuration rather than moving to zero departure; (4) movement toward the surface needs work directed at the contents.
- **Under the law.**
  - (1): with no persuasive uptake no moment ticks, so every place, setpoint, setpoint distance, half-width and link is bitwise unchanged across quiet windows (C3D4) [M]. Fatigue and resting persuadability still relax per window (Billy, 18:08).
  - (4): a cell moves toward its setpoint only by persuasive uptake, π·u > 0, and not at all without it (C3D5) [M].
  - (2): [R] maintenance is the cells' standing state between moments, which nothing erodes.
  - (3): not modelled. Cells are fixed and never leave.
- **How far.** Parts 1, 2 and 4 resolved in the law, 1 and 4 by proof. Part 3 is open.

## C-037: cells as loops, factions as locked clusters, charge as a coupling catalyst

- **Obelisk's record.** `theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md`. A cell's steady state is a loop d(t) = d̄ + a·cos φ; factions are locked frequency plateaus; charge raises local coupling.
- **Under the law.**
  - Each unit's fire–refractory–rest cycle is a loop in state.
  - A persuadable patch melds into one slow metastable unit: its relaxation time is 690 steps at π = 1 against 6.9 at π = 0.2 (UNIFIED §6.4, P4).
  - Such a patch travels with the wave (UNIFIED §6.6, π-E2) [N].
  - [R] Persuadability raises conductance as charge raises coupling.
  - Departure does not oscillate: setpoint distance only closes.
- **How far.** Partly [N]. Part 1, the oscillating departure, is not represented.

## R7: persuasion

- **Under the law.** Persuadability gates every exchange (g_ij = π_i·π_j) and every other input (scaled by π_i). It also gates the motion (η_g·π_i·u_i).
  - An unpersuadable cell's firings carry nothing from outside it (UNIFIED §6.4, P1).
  - It takes nothing up and never moves (C3D5).
- **How far.** Resolved [M].

## R8: the order acts by constraint; nothing crosses

- **Under the law.** Unchanged. The motion is driven by exchange between cells, not by any signal from the order. Every firing still deposits into the order, which only gains, and each cell reads it retarded, at one cell per moment.
- **How far.** Resolved as unchanged [M]. The field E (what the order exerts on reality through R8's constraint) does not yet enter the motion. What E is in the model's terms is still Billy's to rule (UNIFIED §10, item 8).

## R9: the triangle, the half-width, the asymptote

- **Under the law.** Each cell keeps its level σ while it moves.
  - g·|A s*| = σ²/2 is kept.
  - g > 0 at every finite moment, Obelisk's `positive_gap_barrier`.
  - The half-width α = 2·arctan(√2·g/σ) narrows as the cell nears its setpoint (C3D3, C3D5).
- **How far.** Resolved [M].
