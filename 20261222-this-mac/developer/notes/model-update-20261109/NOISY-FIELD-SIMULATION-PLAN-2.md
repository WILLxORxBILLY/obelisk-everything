# The field law with noise, second run: plan, declared before any run

Agent-written 2026-11-09 (CST), on Billy's order "Freeze it" (12:39). That was his pick of the button answering "Freeze a second plan with the three measurement fixes and fresh seeds?".

**Status.**
- Frozen by its sha256, recorded in `NOISY-FIELD-SIMULATION-PLAN-2.sha256`.
- Not run. It runs once, and only on his word.
- No data are used and nothing is fitted.

## 0. What this run is for, and what it is not

The first run (`NOISY-FIELD-SIMULATION-RESULT.md`) showed three faults in how the plan measured the law, not in the law itself:

1. **Persistence.** It was measured as late activity's share of the total. Under load the law both keeps fronts alive and multiplies them, and a share mixes the two.
2. **The direction call's null was biased.** Outer is centred half a cell off the trigger cell, so the undirected law was read "against" the loop in 56–69% of runs at low noise.
3. **The undirected turn check had no guard.** The undirected correlation is a standing wave, and unwrapping its phase through near-zero values made a turn appear.

This run fixes all three, on fresh seeds, with the law and every parameter unchanged.

**What its passes can and cannot mean.**
- Every expectation below is informed by the first run. So a pass is a *confirmation on fresh seeds*, not an independent prediction. Each criterion says which kind it is.
- Like the first run, it tests the law's consistency and the measurement design. It says nothing about reality.

## 1. The three fixes, and why each is right

### Fix 1. Persistence as survival of the trigger's own front

**The lineage.** A movement firing at cell j and moment s belongs to the trigger's lineage if either:
- it is the trigger's first firing (the trigger cell, at moment 11); or
- the lineage has a firing at moment s − 1 at a cell within one step of j round the ring.

**The survival.** D = (last moment at which the lineage has a firing) − 10.
- D = 0 if the trigger cell does not fire at moment 11.
- D is capped at 290. A lineage still alive at moment 300 is censored there.

**The statistic.** The restricted mean survival time, RMST = the mean of D over runs.

**Why.**
- The first run's reasoning was about whether *one* front survives. The lineage measures exactly that.
- It does not count fronts started elsewhere by the order's record or by noise. Those are not connected to the trigger's front in space and moments, so multiplication cannot leak in.
- RMST handles the censoring at moment 300 without a model.

**Also reported: a data-like measure, time to quiet.**
- Q is the first moment s ≥ 11 such that no movement cell fires in moments s to s + 23, a full lap of quiet. If there is no such moment, Q = 300.
- It is recorded for the trigger runs and for their twins.

### Fix 2. A symmetric null for the direction call

**The fix.** Each seed's trigger is placed on a cell drawn uniformly from the six outer cells {21, 22, 23, 0, 1, 2}, instead of always on cell 0.

**Proposition [M].**
- *Statement.* Let R(j) = −1 − j (mod 24). Then:
  - R maps the declared quadrants onto themselves: outer to outer, output to input, inner to inner;
  - the undirected law (χ = 0) commutes with R;
  - the set of outer cells is R-invariant.

  So, with the trigger drawn uniformly from the outer cells, the ensemble of undirected runs is R-invariant. Since the quadrant and dominant leans satisfy ℓ(Rx) = conj ℓ(x), each run's call flips under R. Hence P(read as loop order) = P(read as against), exactly.
- *Proof.*
  - The quadrant map is checked by enumeration.
  - The law commutes with every reflection of the ring when χ = 0, by the argument of MOTION-INTEGRATION Proposition 2: symmetric coupling, an order read by ring distance only, and local refractoriness, fatigue and load.
  - The noisy firing probabilities are functions of margins, which commute with R.

  ∎
- **Checked.** `test_MI18` checks the quadrant map. `test_MI19` checks that the deterministic undirected law, with load 0 and 0.3 and the trigger at 21, 22 or 23, gives the exact mirror image of the run with the trigger at R(t), for 150 moments. It also checks that the directed law does not commute.

**Why.**
- In data, outer events land anywhere in the outer quadrant, so random placement is also the realistic case.
- The first run's bias came from always placing the trigger at one off-centre cell.

### Fix 3. A turn counts only if a direction is shown first

A turn of the dominant lean counts only if both hold:
- **(i) Direction is shown at lag 1.** The 95% bootstrap interval of arg C(1) lies wholly on one side of 0.
- **(ii) The phase completes a turn that way.** Unwrapping arg C(τ) lag by lag (each value within π of the previous) reaches −2π, or +2π, in the direction from (i), within 48 lags.

τ_turn, ρ_obs and ρ_fit are then as in the first plan.

**Why.**
- A standing wave's phase wanders, or jumps by about 180°, wherever |C(τ)| passes near zero. So unwrapping alone can "turn" either way.
- Requiring a shown rotation at lag 1 ties the turn to a direction that the record establishes.
- Under Fix 2, the undirected law's lag-1 interval contains 0 except by chance (5% per check).

## 2. What is fixed

- **The law.** `py/field_law_stochastic.py`, with every parameter as declared in `FIELD-SIMULATION-PLAN.md` §2. Moments run from 0 to 300; the trigger is 2.0 into M at moment 10.
- **Conditions and noise.** As in the first plan: C1, C2 and C3, each with a twin without trigger, and β ∈ {20, 10, 6, 4}.
- **Fresh seeds.** Seeds k = 1000 to 1199, 200 per condition, twin and β (4,800 runs).
  - The trigger cell for seed k is drawn from the outer cells by a generator seeded 2,000,000 + k. It is the same for every condition and β, so conditions are compared on the same placements.
  - Coding errors use a generator seeded 1,000,000 + k.
  - The bootstrap uses a generator seeded 20261110.
- **Codings, estimators and bootstrap.** As in the first plan (§§2–3) and its runner decisions:
  - undefined bootstrap values count against a criterion;
  - ρ_fit is primary, weighted by occupancy, with the stationary-law version reported beside it;
  - intervals are percentile 95% intervals from 2,000 resamples.

## 3. Criteria, fixed now

| # | Criterion | Applies at | Status |
|---|---|---|---|
| **S1** | **Persistence as survival.** RMST(C3) − RMST(C1), with its 95% interval above 0. | β = 20 | **Confirmation.** In the first run, 57.5% of loaded runs were still firing through most of the late window, against 7% unloaded, and the margin argument gives a tired loaded front a 0.03% chance of failing per step against 12% unloaded. |
| S1, reported | RMST of each condition; the fraction of lineages alive at moment 300; Q for trigger runs and twins; the RMST difference with its interval | every β | No expectation at β = 10, 6 and 4. In the first run, loaded late activity at β = 10 was no higher than unloaded (0.17 against 0.18 per moment), and multiplied fronts tire cells faster. |
| **S2a** | **The null is symmetric.** For C2, P(loop) − P(against) on the quadrant lean (W = 290, b = 1) and on the dominant lean (W = 290, ε = 0), each with its 95% interval containing 0 | every β | **Expected:** it follows from the proposition in Fix 2. It checks the placement and the code. |
| **S2b** | **Minimum episode length**, the first plan's declared use: the smallest W ∈ {25, 50, 100, 200, 290}, at b = 1 and ε = 0, at which C3's loop-order fraction is at least 0.8 *and* C2's balance interval (as in S2a, at that W) contains 0 | every β | Reported as the sample-size answer for the data test. At β = 20, C3's power was 0.895 or more at every W in the first run. |
| S2, reported | The full direction-call table by β, W, b and ε, as in the first plan | every β | Reported |
| **S3a** | **No guarded turn without a direction.** C2 has no turn under Fix 3 | every β | **Expected** from Fix 2. A failure at one β is possible by chance (5%) and is reported as such. |
| **S3b** | **The turn lives in the field's memory**, on fresh seeds. For C3: a guarded turn exists; G² exceeds its 99.9% point; and ρ_obs − ρ_fit has its 95% interval above 0 | β = 20 and 10 | **Confirmation** of the first run's B3 (0.868 against 0.009 at β = 20, and 0.159 against 0.0003 at β = 10) |
| S3, reported | The same for C1, and for every condition at β = 6 and 4 | | Reported |

**Sanity.**
- All 68 tests pass before the run.
- The plan's sha256 matches just before the run.
- Reported: the fraction of trigger runs whose trigger cell fired at moment 11; the trigger cells used, by count; and the twins' total movement activity.

## 4. How it is run

- **The runner.** `py/noise_sim2.py`, standard library only, reuses `noise_sim.py` for everything the first plan defined. It is written after his go, reviewed independently against this plan before the run, and run once.
- **Outputs** go to `noise-run-2/`. The result goes in `NOISY-FIELD-SIMULATION-RESULT-2.md`, with each criterion marked passed, failed or reported, and anything this plan gets wrong said plainly.

## 5. What this does not test

The same as the first plan (§6). Also:
- the A4 share measure, which is replaced;
- F1 and F2, whose arrival definitions do not carry over to a moving trigger cell and are not needed for the three fixes.
