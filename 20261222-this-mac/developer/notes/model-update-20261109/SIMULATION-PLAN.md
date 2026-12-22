# Simulation check of the minimal law: plan, declared before any run

Agent-written 2026-11-09 (CST), on Billy's order "Run the simulation" (his pick of the button "Run the simulation"). The law is `MINIMAL-LAW.md` revision 1; the code is `py/minimal_law.py`.

**What this check is.**
- The question is whether the law can produce three basic facts at all.
- No data is used, nothing is fitted, and so no ml-pipeline gate applies.
- Every setting and every pass criterion below is fixed before the first run. The file's sha256 is recorded in `SIMULATION-PLAN.sha256` before any run.
- Each run is done once. Anything changed after a run is reported as a change, with the first result kept.

## 1. The world

| Setting | Value |
|---|---|
| Movement cells | 12, stance +1, directions 0°, 30°, …, 330° (P0 to P11) |
| Counter cells | 4, stance −1, directions 0° (outer), 90° (output), 180° (inner), 270° (input) (C0, C3, C6, C9) |
| Start | every cell on the level σ = 1, at t = 0.2 (depth D ≈ 0.201) |
| Upkeep m | 1 for every cell (all hold their places) |
| Persuadability π | 0.5 for every cell; persuasion rate κ_P = 1.0; pictures start empty (8 sectors) |
| The order's pull | κ_E = 0.2; A's imprint Q_A = 1.0 |
| Turning to the picture | β = 0.5 |
| Deposit rate | r = 4 per moment per unit of activation |
| Computed salience (C2 rival) | baseline a0 (the outside load), decay τ_a = 0.5 moments, rise η = 0.15 per unit of another cell's deposit newly upstream, capped at 1; every cell starts at a0 |
| Trigger | at depth D = 0.6, P0's activation is set to 1 (an event at the outer part of the loop) |
| Steps | dD = 0.005, from the start to D = 3.0 |
| Witnessing | off (persuasion only) |

## 2. The runs

| Run | Activation | γ (loop drive) | a0 | Trigger |
|---|---|---|---|---|
| R0 | given, as drafted: constant a0 = 0.05 for every cell, P0 set to 1 from D = 0.6 | 0.5 | 0.05 | yes |
| R0b | the same | 0.5 | 0.05 | no |
| R1 | computed | 0.5 | 0.05 | yes |
| R1b | computed | 0.5 | 0.05 | no |
| R2 | computed | 0.0 | 0.05 | yes |
| R2b | computed | 0.0 | 0.05 | no |
| R3 | computed | 0.5 | 0.30 | yes |
| R3b | computed | 0.5 | 0.30 | no |

## 3. What is measured

- **Excess deposits.** Each run's deposits, counted by the depth bin of their emission (bins 0.1 wide) and by the quadrant of the emitting cell's direction at emission, minus the same counts in its no-trigger twin.
- **Quadrants.** outer (−45°, 45°], output (45°, 135°], inner (135°, 225°], input (225°, 315°].
- **Peak bin.** The bin with the largest excess. If two bins tie, the earlier one.

## 4. Pass criteria, fixed now

- **F1, one turn round the loop after a trigger.**
  - In R1, the peak bins of the movement cells' excess deposits, taken quadrant by quadrant, come in loop order: outer before input before inner before output, all strictly.
  - A quadrant with no positive excess has no peak, and F1 then fails.
- **F2, countermovement after attention.** In R1, the peak bin of the counter cells' total excess deposits is strictly later than the peak bin of the movement cells' total excess deposits.
- **F3, persistence under a high outside load.**
  - Persistence p is the excess deposits of all cells emitted at depth ≥ (the movement cells' total peak bin centre + 0.5), divided by all excess deposits after the trigger.
  - F3 passes if p(R3) > p(R1).
- **Declared expectations, which are not pass criteria:**
  - R0 cannot pass F1, because with activation given nothing carries the trigger to other cells.
  - R2 should show no loop order, because with γ = 0 input and output are mirror images.
- **Sanity:**
  - no cell leaves reality in any run, because every upkeep is 1;
  - the law's 9 invariant tests pass on the code used.

## 5. What a failure means

- If F1, F2 or F3 fails in this declared form, the law as written cannot produce that fact with these settings. That is reported as a failure, not tuned away.
- Any later exploration of other settings is labelled exploration and does not change the result here.
