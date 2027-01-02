# The field law with noise: simulation result

Agent-written 2026-11-09 (CST).

**What was run.**
- **The plan.** `NOISY-FIELD-SIMULATION-PLAN.md`. Its sha256 (144fad16…6f36) was checked by the runner and by hand just before the run.
- **Where the plan was silent.** The runner's choices are in `NOISY-FIELD-SIMULATION-RUNNER-DECISIONS.md`, which was written and checksummed before the run, after an independent review of the runner (Opus 5.5, medium effort).
- **Before the run.** All 66 tests passed.
- **The run.** `py/noise_sim.py`, once: 4,800 runs, from 12:05 to 12:18 CST, exit 0.
- **Outputs.** In `noise-run/`, with pictures `noise-waves.png` and `noise-power.png`.
- **Data and fitting.** No data were used and nothing was fitted.

**Disclosure.** The smoke tests computed the zero-noise reference before the run. It is deterministic and carries no criterion (RUNNER-DECISIONS, Disclosure).

**Labels.**
- Numbers from `evaluation.json` are as declared.
- Anything computed afterwards from the saved runs is marked **[after the run]**.
- Readings are marked **[R]**.

## 1. The declared result

### Part A: the law under noise

| | β = 20 | β = 10 | β = 6 | β = 4 |
|---|---|---|---|---|
| **A1.** Undirected C(1) is real (theorem check) | **Pass.** Im = 0.0006, interval [−0.0017, 0.0029] | **Pass.** −0.0023, [−0.0051, 0.0004] | **Pass.** 0.0035, [−0.0015, 0.0087] | **Pass.** 0.0037, [−0.0031, 0.0104] |
| **A2.** Directed runs turn in loop order (cells per moment) | **Pass.** C1 −1.000; C3 −0.976 | **Pass.** −1.016; −1.029 | **Pass.** −1.058; −1.126 | **Pass.** −1.137; −1.189 |
| **A3.** F1 pass fraction, C1 above C2 | **Pass.** 1.00 against 0.05 (C3 0.975); difference [0.92, 0.98] | **Pass.** 0.875 against 0.03 (C3 0.31); [0.79, 0.895] | Reported: 0.215, 0.025, 0.00 | Reported: 0.005, 0.01, 0.00 |
| **A4.** Load adds persistence (attributable late share, C3 − C1) | **Fail, the wrong way.** C1 0.478, C3 0.398; difference −0.079, interval [−0.115, −0.043] | **Fail.** The trigger adds almost nothing over C3's twin (denominator 434). 758 of 2,000 resamples undefined; interval [−∞, 1.19]. The literal formula also fails: [−25.7, 23.9]. | Undefined: both denominators negative | Undefined |
| **A5.** F2 fraction; lag at which K best follows M | 1.00; 19 moments (r = 0.90) | 0.95; 8 (0.88) | 0.16; 7 (0.87) | 0.00; 10 (0.75) |

### Part B: can the data's coding read it

| | β = 20 | β = 10 | β = 6 | β = 4 |
|---|---|---|---|---|
| **B1.** Power on the quadrant coding, C3, W = 25 → 290 | 0.95, 0.895, 0.95, 0.97, 0.97 | 0.76, 0.825, 0.865, 0.875, 0.915 | 0.69, 0.895, 0.95, 0.985, 1.00 | 0.715, 0.825, 0.915, 0.98, 1.00 |
| **B1.** Undirected C2 read as loop order | 0.22–0.245 (against: 0.56–0.69) | 0.26–0.40 | 0.36–0.41 | 0.44–0.49 |
| **B1, declared use:** minimum episode length | **None:** C2 falls outside 0.4–0.6 | **50 moments** | **290 moments** | **50 moments** |
| **B2.** Rotation per block, b = 1, 3, 6, 12 (targets −11.3°, −45°, −90°, ±180°) | **Pass.** −10.9°, −45.0°, −90.1°, −177.0° | Reported: −11.6°, −47.7°, −90.1°, −167.8° | −13.0°, −48.9°, −89.5°, −166.4° | −13.6°, −49.2°, −85.4°, −175.7° |
| **B3.** C3's memory: G² against its 99.9% point; ρ_obs against ρ_fit | **Pass.** G² 3,333 against 156 (105 df). ρ_obs 0.868 against ρ_fit 0.0090; difference [0.830, 0.882]. | **Pass.** 1,421 against 209 (150 df). 0.159 against 0.00031; [0.137, 0.281]. | Reported: 1,934 against 209; 0.161 against 0.00003 | 1,734; 0.071 against 0.00001 |
| **B3.** C2 makes no turn | **Pass,** though the unwrapped phase went +12.7 rad, two turns the *other* way | **Fail:** a turn at lag 26, ρ_obs 0.21 | **Pass** (+12.2 rad) | **Pass** (−0.46 rad) |
| **B4.** Detailed-balance violation, C1 / C2 / C3 | 0.027 / 0.0018 / 0.028 | 0.016 / 0.0018 / 0.0078 | 0.010 / 0.0013 / 0.013 | 0.011 / 0.0013 / 0.013 |

**Sanity.**
- In the β = 20 twins without a trigger, total M activity was 0 in C1, 0 in C2 and 2,930 in C3: loaded fronts that started spontaneously and then lasted.
- No noisy run was identical to the deterministic one at β = 20 (fractions 0.000). The review had predicted about 0.0003.
- The zero-noise reference agrees with the 11:13 run:
  - C1 and C3 have the same movement history;
  - the cell lean turns −1.000 cells per moment and the quadrant lean −11.26°;
  - ρ_obs is 0.9997 against ρ_fit 0.020;
  - C2's rotation is exactly 0.

## 2. What the results mean

**1. Direction survives noise, and comes only from the chiral term.**
- Across a 5-fold range of noise, the directed field turns in loop order at the speed limit: −0.98 to −1.19 cells per moment (A2).
- The undirected field's mean rotation is zero within its interval at every level (A1), as Proposition 2 proves.
- F1's ordering separates the two at low noise: 1.00 against 0.05 (A3).
- At β = 6 and 4, F1's first-arrival definition is swamped by spontaneous activity, as the plan said it would be.

**2. The new prediction failed. Load does sustain the wave, but it also multiplies it, and the declared measure cannot tell the two apart.**
- **[after the run]** At β = 20, from the saved runs:

  | | Unloaded (C1) | Loaded (C3) |
  |---|---|---|
  | Still firing through most of the late window (M_late ≥ 150) | 7.0% | 57.5% |
  | Movement firings per moment, late (110–300) | 0.42 | 0.71 |
  | Movement firings per moment, early (10–109) | 1.0 | 1.6 |
  | Runs averaging more than one front | 0% | 29.5% |

- So the survival half of the declared reasoning holds: load keeps the wave alive.
- What the reasoning missed is multiplication. Load also creates extra fronts early, which inflates the denominator of the late *share*, so A4 runs the wrong way.
- **[R] How fronts multiply.** In seed 0 (C3, β = 20), the counter fires ahead of the movement (cell 12 at moment 30, while the movement is at cell 5). Then a second movement front lights at cell 11 at moment 48, and two fronts run in loop order, six cells apart, to the end of the run.
  - Under load, the counter needs only one newly read unit of movement content to fire with probability 0.12.
  - The order's retarded record then piles up ahead of the front: the re-ignition effect of FIELD-SIMULATION-RESULT §5.
  - That chain is seen in this seed and not verified in general. The multiplication itself is counted across all 200 runs.
- **At β = 10, load makes everything noisy.**
  - C3's twins, with no trigger, fire almost as much as the triggered runs: 270 against 273 movement firings. So "what the trigger adds" is near zero, and A4 cannot be computed.
  - **[after the run]** Late movement activity is no higher with load: 0.17 against 0.18 firings per moment. [R] More fronts mean each cell fires more often and tires sooner.
- **[after the run]** At β = 10, a triggered unloaded surge leaves the field *quieter* later than no trigger at all: 35 against 72 late movement firings. [R] Fatigue after a surge suppresses later spontaneous ignition. That is version 8's lull, which the law produces without being asked to.

**3. The measurement lesson for the data test.** Persistence should be measured as how long an episode's activity lasts (survival), not as late activity's share of the total. The declared share mixes survival with multiplication.

**4. The four-quadrant coding reads direction, but its null is not 50/50.**
- **Power.** The directed law is read as loop order in 90–100% of runs at low noise from 25 moments, and in at least 80% by 50 moments at every noise level (B1).
- **The null.** At low noise the undirected law is read *against* the loop in 56–69% of runs.
  - The cause is the declared quadrants. Outer is centred half a cell off the trigger, so the backward front enters output one moment before the forward front enters input.
  - That tips every short-lived symmetric pair toward "against".
  - So B1's declared minimum episode length is undefined at β = 20, even though the directed law's power is 0.9 or more there.
- **For data.** Compare a record's direction call with the undirected law under the same coding and the same trigger placement, not with 50%. Or centre the quadrant boundaries on the trigger.
- **Coding errors.** Recoding 20% of moments at random costs up to 18 points of power, and 2.5 to 18 across the directed runs (dominant coding).

**5. Coding grain.**
- Blocks of 1, 3 and 6 moments read −15° × b as predicted, including the −11.3° from a front dwelling in each quadrant (B2 passes).
- At a half turn per block (b = 12), the pooled angle is −177°, within the declared band. But each run's call still came out loop order in 56–100% of directed runs, because of a 3° residue from the quadrant steps.
- The plan said the sign "carries no direction" there. In fact the sign is set by a residue that would flip with a slightly faster front. So the practical rule stands: moments must be well under a half turn of the loop.

**6. The turn lives in the field's memory, not in a four-part chain (B3).**
- The directed quadrant record keeps 0.87 of its lean through one full turn at β = 20, and 0.16 at β = 10.
- A first-order chain fitted to the same record keeps 0.009 and 0.0003.
- G² rejects first-order dependence at every noise level.
- This is the measurable form of MOTION-INTEGRATION §4.3: on a record, the turn needs memory a four-part state does not hold. It is now calibrated.

**7. The undirected half of B3 is unreliable, in both directions.**
- **[after the run]** The undirected correlation is a standing wave: nearly real, with |C(τ)| falling to 0.04–0.06 at lags 6–7 and 19–21, where its phase flips by about 180°.
- The unwrapping picks the direction of each flip from tiny residues. At β = 20 it went two turns the *other* way (+12.7 rad). At β = 10 it went one turn the loop's way, which fails the check.
- The test needed a guard: count a turn only if |C(τ)| stays well away from zero on the way. The plan did not have one.

**8. At the quadrant level, irreversibility does separate directed from undirected (B4).**
- The undirected record breaks detailed balance 5 to 20 times less than the directed ones, at every noise level.
- MOTION-INTEGRATION §3.3 had said irreversibility cannot test the loop, because excitable cells are irreversible anyway. That holds only when the coded states show each cell's excitable cycle, so it is qualified below.
- A coarse coding hides that cycle, and then irreversibility does track the circulating part.
- It still has no sign. Direction needs the current or the lean's phase.

**9. The counter species is not read by F2 under noise.** At β = 6 and 4, spontaneous counter firings come before the triggered movement, so F2's "counter after movement" falls to 0.16 and 0. The cross-correlation still puts the counter after the movement at every level (A5), by 7 to 19 moments.

## 3. What the plan got wrong

1. **A4's reasoning** covered a single front's survival and missed two things: front multiplication under load, and loaded spontaneous activity swamping the trigger at β = 10. Its measure, a share, mixes survival with multiplication.
2. **B1's band** assumed the undirected law reads 50/50. The half-cell offset of the declared quadrants biases it toward "against".
3. **B3's undirected check** had no guard against unwrapping through near-zero correlation.
4. **B2's statement for b = 12** ("the sign carries no direction"). The criterion passed by its rule, but the sign was carried by a quantization residue.
5. **F2** was not expected to break under noise, and it does at β = 6 and 4.

None of these was changed after the run. Each is reported as declared.

## 4. Where the law stands

- **Direction.** Waves of activation turn the loop in loop order, from the chiral term only, at every noise level tested. The noise-free law of 11:13 is the β → ∞ end of the same law.
- **Persistence under load.** The law does not show "more persistence under load" in the declared sense. At low noise it shows longer survival *and* more fronts. At moderate noise, load makes the field noisy without sustaining the trigger's wave. Whether real surges behave either way is for data, measured as survival.
- **What the data test now has:**
  - a calibrated direction estimator, with its power by record length and noise;
  - a known coding bias, and the rule for removing it;
  - the coding grain needed;
  - a calibrated memory test (B3), and a note that irreversibility separates direction only on coarse codings.
- **Still needed for data:**
  - coding of the inner quadrant;
  - new episodes;
  - his go-ahead on downloads (BG-2);
  - scoring through the ml-pipeline gates.

## 5. Files

- **The plan, its checksum, and the runner decisions:** `NOISY-FIELD-SIMULATION-PLAN.md` and `.sha256`; `NOISY-FIELD-SIMULATION-RUNNER-DECISIONS.md` and `.sha256`.
- **The code:** `py/noise_sim.py` (the runner) and `py/fig_noise.py` (the pictures, drawn from the saved output with the plotting Python used for `field-waves.png`).
- **The outputs:** `noise-run/evaluation.json`, `noise-run/runs.json`, `noise-run/histories-seed0.json`, `noise-run/noise-waves.png` and `noise-run/noise-power.png`.
- **The log:** `noise-run.log`.
