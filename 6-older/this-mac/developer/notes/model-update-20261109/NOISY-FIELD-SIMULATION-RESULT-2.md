# The field law with noise, second run: result

Agent-written 2026-11-09 (CST).

**What was run.**
- **The plan.** `NOISY-FIELD-SIMULATION-PLAN-2.md`. Its sha256 (85651e57…) was checked by the runner and by hand just before the run.
- **Where the plan was silent.** The runner's choices are in `NOISY-FIELD-SIMULATION-RUNNER-DECISIONS-2.md`, which was written and checksummed before the run, after an independent review (Opus 5.5, medium effort).
- **Before the run.** The 68 tests the plan names all passed.
- **The run.** `py/noise_sim2.py`, once: 4,800 runs on fresh seeds 1000–1199, from 13:00 to 13:36 CST, exit 0. It took longer than the first run because every turn now gets its bootstrap interval.
- **Outputs.** In `noise-run-2/`, with pictures `noise-waves.png` and `noise-power.png`.
- **Data and fitting.** No data were used and nothing was fitted.

**Labels.**
- Numbers from `evaluation.json` are as declared.
- **[after the run]** marks analysis of the saved runs, and diagnostic runs on fresh, undeclared seeds.
- **[R]** marks a reading.

## 1. The declared result

| # | β = 20 | β = 10 | β = 6 | β = 4 |
|---|---|---|---|---|
| **S1.** Survival of the trigger's own front: RMST(C3) − RMST(C1), moments | **Fail, the wrong way.** C1 178.1, C3 120.1; difference −58.0, interval [−77.2, −39.6] | Reported: 80.0 against 17.9 (−62.1) | 16.5 against 5.7 | 4.6 against 2.2 |
| S1, reported: lineages alive at 300 (C1 / C3) | 0.5% / 34% | 1% / 0% | 0 / 0 | 0 / 0 |
| S1, reported: time to quiet, trigger runs (twins) | C1 189 (11); C3 232 (11) | C1 127 (30); C3 97 (100) | 77 (83); 88 (88) | 197 (203); 275 (275) |
| **S2a.** Undirected null is symmetric (balance, both leans) | **Fail.** Quadrant +0.155 [0.03, 0.28]; dominant +0.065 [−0.045, 0.18] | **Fail.** +0.17 [0.04, 0.295]; +0.14 [0.025, 0.25] | **Pass.** +0.01; −0.03 | **Pass.** −0.11; +0.07 |
| **S2b.** Minimum episode length | **25 moments** | **100** | **50** | **50** |
| **S3a.** Undirected law has no guarded turn | **Pass:** no direction shown, arg C(1) −1.1° [−2.7, 0.6] | **Fail:** direction shown, −2.07° [−3.38, −0.73]; turn at lag 26, ρ_obs 0.21 | **Pass** | **Pass** |
| **S3b.** C3's turn lives in the field's memory (intervals are of ρ_obs − ρ_fit) | **Pass, in loop order.** τ = 24; ρ_obs 0.869 against ρ_fit 0.0089, difference interval [0.835, 0.884]; G² 3,256 against 168 | **Pass, in loop order.** τ = 24; 0.304 against 0.0002, [0.181, 0.339]; G² 1,494 against 203 | Reported: 0.161 against 0.00005, [0.139, 0.185] | 0.067 against 0.00001, [0.057, 0.078] |
| S3, reported: C1 | 0.943 against 0.017, difference interval [0.921, 0.930] | 0.700 against 0.010 | 0.155 against 0.0001 | 0.063 against 0.0001 |

**Sanity.**
- **Placements.** Seeds 1000–1199 put triggers on cell 21 45 times, 22 31, 23 24, 0 39, 1 38 and 2 23. This is the imbalance the runner decisions recorded before the run.
- **Trigger firing.** The trigger cell fired at moment 11 in every β = 20 run. At higher noise it sometimes did not, because it had just fired by chance: C3 0.895 at β = 10, 0.595 at β = 6, 0.455 at β = 4.
- **Twins at β = 20.** Movement activity was 0 in C1 and C2 and 2,008 in C3, from loaded fronts that started by chance.

## 2. What the results mean

**1. The turn lives in the field's memory: confirmed on fresh seeds (S3b).**
- With guarded turns, the directed record keeps 0.87 of its lean through one turn at β = 20, and 0.30 at β = 10, in loop order.
- A first-order chain fitted to the same record keeps 0.009 and 0.0002.
- It holds at every noise level, for C1 and C3 alike.

**2. Load does not lengthen the trigger's own front. It lengthens the episode (S1 failed).**
- S1 measured the survival of the front the trigger started. At β = 20 the loaded front's lineage lives 58 moments *less* on average.
- **[after the run]** The reason is front multiplication, which the plan's reasoning again left out:
  - In 59 of 200 loaded runs a second front formed (more than one firing per moment on average). There the trigger's lineage lived only 34 moments on average.
  - In the 141 runs without multiplication it lived 156 moments, and 67 of them (48%) lasted the whole run. Unloaded, only 1 of 200 did.
  - So load does keep a lone front alive, as the margin argument said. When load also lights a second front, the original dies early.
  - [R] Likely by meeting the newcomer's backward excursions or its tired cells. Not verified.
- **[after the run]** The episode as a whole, by time to quiet, lasts 42.5 moments *longer* under load at β = 20, interval [29.5, 54.9].
- So "more persistence under load" is true of the episode and false of the trigger's own front.
- For data, the episode is what can be seen. The lineage cannot be seen at quadrant resolution.

**3. The symmetric null: the proof holds, but the declared check failed (S2a), and the reason is a design lesson.**
- **[after the run]** Weighting the six placements equally does not remove the bias: +0.18 at β = 20, interval [0.06, 0.30]. So the uneven placement counts alone do not explain it.
- **[after the run, fresh undeclared seeds 50000–50299]** I tested the proposition directly, with 300 runs at each of four placements at β = 20, 1,200 runs in all:

  | Placement | Balance | Its mirror | Balance |
  |---|---|---|---|
  | Cell 21 | +0.227 | Cell 2 | −0.217 |
  | Cell 23 | +0.270 | Cell 0 | −0.213 |

  The mirror pairs cancel, as the proposition says.
- **So the failure is a sampling outcome, not a broken symmetry.**
  - Each placement carries a strong bias of its own, about ±0.22 (the half-cell offset seen from that cell).
  - This sample's small placement groups landed about two standard errors off. In run 2, cell 2 read +0.17 on 23 runs, where its expected value is −0.22.
  - β = 20 and β = 10 failed together because the same seeds give the same random numbers at every level, so the two checks are not independent.
- **The lesson.** Drawing placements at random makes the null symmetric only on average. With per-placement biases this large, 200 runs cannot confirm it reliably.
  - For data, compute the null at each episode's actual placement, by simulating the undirected law there.
  - Or pair every placement with its mirror.
  - The check should have been designed that way.

**4. The guarded turn worked as designed (S3a), except where the null itself was off.**
- At β = 20, 6 and 4 the undirected law showed no direction, so no turn was counted. That includes β = 20, where the first run's unguarded check had wandered.
- At β = 10 the same sample bias as in S2a produced a small but significant loop-order rotation, −2.07°, so the guard counted a turn.
- **[after the run]** Weighting placements equally gives −2.16° [−3.46, −0.77]: the same sample effect.
- The guard cannot protect against a biased null sample. Item 3's remedy applies.

**5. The minimum episode length for a direction call (S2b).** In moments of the law:

| β | Minimum episode length |
|---|---|
| 20 | 25 |
| 10 | 100 |
| 6 | 50 |
| 4 | 50 |

It is the shortest record at which loaded directed runs are read in loop order at least 80% of the time, while the undirected null's interval still contains 0. The non-monotone order, with 100 at β = 10, comes from the null sample of item 3, not from power. Power alone reaches 0.8 by 50 moments at every level.

## 3. What the plan got wrong

1. **S1's reasoning.** It again assumed a loaded front survives. It does, unless load also starts a second front, which happens in about 30% of loaded runs and then cuts the original short. The first run's lesson, that load multiplies fronts, was applied to the measure but not to the reasoning.
2. **S2a's design.** It relied on random placement to cancel a large per-placement bias. It should have computed the null per placement, or used mirror pairs.
3. **The run time** was underestimated: 36 minutes, not 13, once the reported intervals were added.

Nothing was changed after the run. Each criterion is reported as declared.

## 4. Where the three fixes stand

| Fix | Status |
|---|---|
| **Fix 1. Persistence as survival.** | Done, and it shows that front survival and episode survival differ under load. Data can only see the episode. |
| **Fix 2. The symmetric null.** | Proved, and confirmed on 1,200 fresh runs. As run, the check failed, for a design reason now understood. The working rule for data is to compute the null at each episode's placement. |
| **Fix 3. The guarded turn.** | Works. It now needs only an unbiased null to work from. |

## 5. Files

- **The plan, its checksum, and the runner decisions:** `NOISY-FIELD-SIMULATION-PLAN-2.md` and `.sha256`; `NOISY-FIELD-SIMULATION-RUNNER-DECISIONS-2.md` and `.sha256`.
- **The code:** `py/noise_sim2.py`, and `py/fig_noise.py` for the pictures.
- **The outputs:** `noise-run-2/evaluation.json`, `runs.json`, `histories-seed0.json`, `noise-waves.png` and `noise-power.png`.
- **The log:** `noise-run-2.log`.
