# The field law with noise: simulation plan, declared before any run

Agent-written 2026-11-09 (CST), on Billy's order "Draft the plan" (11:45). That was his pick of the button answering "Should I draft a frozen plan to rerun the field law with noise?".

**Status.**
- Frozen by its sha256, recorded in `NOISY-FIELD-SIMULATION-PLAN.sha256`.
- Not run. It runs once, and only on his word.
- If he changes anything, the new version gets a new sha256 before any run.
- No data are used and nothing is fitted.

## 0. Why run it, and why this design

Two things only a noisy run can supply.

**1. Error rates for the measurements, before any data.**
- The data tests in `MOTION-INTEGRATION.md` §7 read direction and coherence from records coded to four quadrants per moment.
- Unless we know whether those estimators detect the loop at a given record length, coding grain and noise level, two problems follow:
  - a null result on data cannot be interpreted;
  - a positive result has no stated error rate.
- The noisy law is the only place where the truth is known: χ = 0.5 turns in loop order, and χ = 0 has no direction (Proposition 2).
- So this run calibrates the estimators' power and false alarms, and gives the minimum episode length for the data test.

**2. The declared law, without retuning.**
- The run at 11:13 is the zero-noise limit (MOTION-INTEGRATION, Proposition 1). F3 failed there because the declared fatigue leaves an unloaded wave only just above threshold: a margin of about 0.1 once tired.
- Noise acts exactly on small margins. So whether the declared law shows F3 is a question the noisy law answers with every parameter left as declared.
- The alternative, raising φ to 0.2 as the exploration did, would be choosing a parameter after seeing a result. This plan does not do that.

**What it cannot do.** It says nothing about reality. It tests the law's consistency and the measurement design.

## 1. What is fixed

**The law.** `py/field_law_stochastic.py` (`StochasticThresholdField`).
- Every parameter is as declared in `FIELD-SIMULATION-PLAN.md` §2: N = 24, θ = 0.9, R = 3, τ_F = 100, φ = 0.15, κ_E = 0.05, κ_K = 0.5 and Q_A = 1.
- The trigger is 2.0 into M at cell 0 at moment 10.
- Moments run from 0 to 300.
- The quadrants are as declared before, including the half-cell offset of outer.
- The one new parameter is the noise β: each eligible cell fires with probability σ(β·margin).

**Conditions.**

| Condition | χ | G (load) |
|---|---|---|
| C1 | 0.5 | 0 |
| C2 | 0 | 0 |
| C3 | 0.5 | 0.3 |

- Each has a twin without the trigger (C1b, C2b, C3b), run on the same seed. The twin's activity is the background: what happens anyway, at that noise.

**Noise levels: β ∈ {20, 10, 6, 4}.**
- β = ∞ is the run of 11:13. It is not rerun: its saved histories (`field-run/C-histories.json`) are analysed with the same estimators, as the reference.
- The levels come from the law's own margins, as probabilities per cell per moment:

| β | Fresh front fails (margin 0.6) | Tired front fails (≈ 0.1) | Tired, loaded front fails (≈ 0.4) | Spontaneous firings per moment, whole ring, G = 0 | Same, G = 0.3 |
|---|---|---|---|---|---|
| 20 | 6×10⁻⁶ | 0.12 | 3×10⁻⁴ | 4×10⁻⁷ | 1.5×10⁻⁴ |
| 10 | 0.0025 | 0.27 | 0.018 | 0.003 | 0.06 |
| 6 | 0.027 | 0.35 | 0.083 | 0.11 | 0.64 |
| 4 | 0.083 | 0.40 | 0.17 | 0.64 | 2.0 |

- "Tired" means after many laps. Pre-firing fatigue tends to φ·0.99²³/(1 − 0.99²⁴) = 0.555, which leaves a margin of 0.045. The order's drive adds about 0.05 more, since about one unit is newly read per moment ahead of a front.
- So β = 20 is nearly deterministic for a fresh wave, and β = 4 is a noisy soup. The grid spans the two.

**Seeds.**
- 200 seeds (0 to 199) for each condition, twin and β: 4,800 runs of 300 moments.
- That is about 10 minutes at 0.13 seconds per run, timed on an undeclared setting.
- A trigger run and its twin share the seed k.
- Coding errors (§2) use a separate generator, seeded 1,000,000 + k.

## 2. What is recorded

**Per run.**
- F1, F2 and p, exactly as `py/field_sim.py` computes them (its functions are reused).
- **The cell lean** of the movement M: ℓ_cell(s) = Σ_j a_M(j, s)·e^{2πij/24}.
- **The quadrant lean**: ℓ_quad(s) = Σ_q n_q(s)·e^{iθ_q}.
  - n_q is the number of M firings in quadrant q at moment s.
  - The compass angles are outer 0°, output 90°, inner 180° and input 270°.
  - This is the coding the data will have.
- **Block codings.** ℓ_quad summed over consecutive blocks of b ∈ {1, 3, 6, 12} moments, starting at moment 10.
- **The dominant state per moment**: the quadrant with the most M firings; *quiet* if there are none; *tie* if two or more quadrants share the most. That is six states, and the dominant lean is e^{iθ_q}, or 0 when quiet or tied.
- **Coding error ε ∈ {0, 0.2}.** With probability ε, each moment's dominant state is replaced by one of the six drawn uniformly.
- **Correlation sums.** Per-run sums for C(τ), τ = 0 to 48, over moments 10 to 300, for each lean and coding. Also the pair counts.
- **Activity totals.** M and K activity in the windows 10 to 300 and 110 to 300.

**Kept in full.** Histories for seed 0 of each condition, twin and β, for pictures.

## 3. Estimators

**Rotation (E2).**
- The rotation is r̂ = arg C(1). It is reported in cells per moment (÷ 15°), or per block for block codings.
- Each run gets a call:
  - *loop order* if r̂ < 0;
  - *against* if r̂ > 0;
  - *none* if there are no pairs or C(1) is exactly real.
- The pooled C sums the runs' numerators and divides by the total pairs.

**Turn retention (E2).**
- On the dominant lean, unwrap arg C(τ) lag by lag, taking the value within π of the previous one, and stopping if |C(τ)| = 0.
- τ_turn is the first lag at which the unwrapped phase reaches −2π, within 48 lags. If none does, there is no turn.
- The observed retention is ρ_obs = |C(τ_turn)| / C(0).
- The chain's retention is ρ_fit. It is the same quantity, at the same lag, for the first-order six-state chain fitted to the pooled dominant sequence: transitions are counted within runs only, and C_fit(τ) = Σ_x π̂_x·conj ℓ_x·(P̂^τ ℓ)_x.

**Markov order (E4).**
- G², first against second order, on the pooled dominant sequence (`markov_order_G2`, with transitions counted within runs).
- It is compared with the 99.9% point of chi-square (`chi2_upper`).

**Irreversibility (E3).**
- The detailed-balance violation and entropy production of the fitted six-state chain. One-way transitions are reported as such.

**Uncertainty.**
- 2,000 bootstrap resamples over runs, with a twin resampled together with its trigger run.
- Generator seeded 20261109.
- Percentile 95% intervals.

## 4. Criteria, fixed now

### Part A: the law under noise

| # | Criterion | Applies at | Status |
|---|---|---|---|
| A1 | C2's pooled cell-level C(1) is real: its 95% interval for Im C(1) contains 0 | every β | **Expected:** a theorem (Proposition 2). It checks the code. |
| A2 | For C1 and C3, the pooled cell-level arg C(1) is in loop order: the 95% interval lies below 0 | every β | **Expected:** MI17 showed it at β = 6 without a trigger. The run checks it across β, and with the trigger and the load. |
| A3 | The F1 pass fraction of C1 exceeds C2's: the 95% interval of the difference lies above 0 | β = 20 and 10 | **Expected** from the chiral term. At β = 6 and 4, spontaneous activity makes F1's arrival definition uninformative, so it is reported only. |
| A4 | F3 under noise, counting only what the trigger adds. p_attr = Σ(late − late of twin) / Σ(all − all of twin), late = moments 110 to 300 and all = 10 to 300. Passes if p_attr(C3) − p_attr(C1) has its 95% interval above 0. | Predicted to pass at β = 20 and 10; reported at 6 and 4 | **The new prediction.** See below. |
| A5 | F2's pass fraction for C1, and the lag (0 to 24) maximising the correlation of total M with total K activity | every β | Reported. The counter is expected to lag. |

**The reasoning behind A4, declared now.**
- Load does not change fatigue: both waves tire alike. It raises the margin by 0.3.
- **At β = 20,** a tired unloaded front fails about 12% per step, so it dies within a few laps of tiring. A tired loaded front fails 0.03% per step, so it survives the run.
- **At β = 10,** at moment 110 (about lap 4):
  - an unloaded front faces about 2.7% per step and most have died;
  - a loaded front faces about 0.1% per step and most survive.
- **At β = 6 and 4,** both die early, and spontaneous activity dominates, so no prediction.
- If A4 fails at β = 20 or 10, some part of the law interferes in a way this reasoning misses, and the result says which.

### Part B: can the data's coding read it

| # | Criterion | Status |
|---|---|---|
| B1 | **Direction power.** For C1 and C3: the fraction of runs called loop order on the quadrant lean. For C2: the fractions called each way, which are its false-direction rates. Reported by β, by record length W ∈ {25, 50, 100, 200, 290} moments from moment 10, by block b, and by coding error ε. | Reported. **Declared use:** the smallest W, at b = 1 and ε = 0, at which C3's power is at least 0.8 and C2's loop-order fraction is within 0.5 ± 0.1. That is the minimum episode length for the data test at that noise. |
| B2 | **Coding grain.** At the speed limit (15° per moment), a block of b moments turns −15·b°. For C3 at β = 20, the pooled per-block rotation lies within 15° of −11°, −45° and −90° for b = 1, 3 and 6, and within 15° of ±180° for b = 12, where the sign carries no direction. (−11° rather than −15° at b = 1, because a front stays 6 moments in each quadrant: (5/6) + (1/6)e^{−i90°} has angle −11.3°.) | **Predicted** from sampling. It says how fine moments must be for the data. |
| B3 | **Memory beyond the four-part state.** For C3 at β = 20 and 10: (i) G² exceeds the 99.9% point; (ii) ρ_obs exceeds ρ_fit, with the 95% interval of ρ_obs − ρ_fit above 0. For C2 at every β: no turn within 48 lags. | **Predicted.** A front dwells a fixed 6 moments per quadrant, which a first-order chain cannot hold, so (i) and (ii) follow. C2 has no direction (Proposition 2). This is the measurable form of "the turn lives in the field, not in a four-part chain". |
| B4 | **Irreversibility (E3)** of the fitted six-state chain, for C1, C2 and C3 at every β | Reported. §3.3 of MOTION-INTEGRATION says irreversibility does not give direction. Whether it separates C1 from C2 at the quadrant level is not predicted. |

### Sanity

- All 66 tests pass before the run.
- The plan's sha256 matches just before the run.
- Total M activity in the β = 20 twins of C1 and C2 is reported; it is expected to be near zero.
- The fraction of β = 20 trigger runs whose history is identical to the deterministic one is reported.

## 5. How it is run

- **The runner.** `py/noise_sim.py`, standard library only, is written after his go and checked against this plan before the run. It reuses `field_sim.py` and `motion.py`.
- **One run.** Outputs go to `noise-run/`:
  - `evaluation.json`, with every criterion and reported number;
  - `runs.json`, the per-run summaries;
  - `histories-seed0.json`.
- **The result.** It is written in `NOISY-FIELD-SIMULATION-RESULT.md`, with each criterion marked passed, failed or reported, and anything this plan got wrong said plainly.
- **Pictures.** Drawn afterwards from the saved JSON, with the plotting Python used for `field-waves.png`.

## 6. What this does not test

- **Family P.** It needs an open-system form first (FIELD-SIMULATION-RESULT §2.4).
- **The funnel, and direction along depth.**
- **E5 (spread).** The law's fronts are ballistic by construction, so there is nothing to calibrate.
- **E6 (clusters).** This law has no wells, so there are no clusters to recover.
- **Whether moments are a discrete index or samples of a continuous clock.**
  - The run is in discrete moments.
  - The Barato–Seifert ceiling is not used, because it applies only to a continuous clock (MOTION-INTEGRATION §4.3).
- **Any data.**
