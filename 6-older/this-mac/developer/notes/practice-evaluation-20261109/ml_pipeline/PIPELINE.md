# Pipeline: practice evaluation of the repaired Unified Law, daily (agent-written 2026-11-09)

Contract: `../PREREGISTRATION.md`. Practice movements: BLM, gun, abortion, immigration, Israel–Palestine. The five held-out movements are sealed behind Gate C and are not named in any code here; this run stops before Gate C.

| Step | Status | Result |
|---|---|---|
| 1. Data inspection | done | `py/profile_eda.py`: five practice files from `../../empirical-prep-20261109/data/`, stacked, training window only (10,955 rows = 5 × 2,191 days, 7 columns), no missing values, no leakage suspects (`data_profile.json`). The data were built and checked in the empirical-prep session (its report §1). |
| 2. EDA | done | Figures below, training rows only. Daily M is very overdispersed (variance/mean 11 to 2,475) with 28%–74% zero days; a negative binomial is needed. |
| 3. Problem definition | approved-gate | `../PREREGISTRATION.md` §1–§6 (split, benchmarks and candidate set by Billy's order; the rest marked [agent]) |
| 4-5. Cleaning and engineering | done | none needed beyond the empirical-prep build; `Trig_all` unused (pre-registration §1) |
| 6. Split | done | by date, declared by Billy: train 2017–2022, validate 2023-01-01 to 2025-12-22. `guard.split` not used: it splits by proportions, and Billy fixed the dates. The "test set" of this pipeline is the five sealed movements (Gate C), not opened. |
| 7-8. Features and preprocessing | todo | the law's mean-field features (pre-registration §4.3), computed causally from each day's past |
| 9-12. Baselines, fits, evaluation | todo | |
| 13-16 | not run: stops before Gate C | |

- Figure 01_missingness.png: No column has missing values.
- Figure 02_target_balance.png: M ranges 0 to 4.54e+03 with median 0; a mean-predictor baseline is the number to beat.
- Figure 02_distributions.png: Histograms of 4 numeric features; 4 are strongly skewed (K, Trig, Inst, Trig_all), which matters for scaling and outliers.
- Figure 02_correlations.png: Strongest correlation with M: K (0.05); anything above 0.95 is a leakage suspect.
- Figure 02_temporal_coverage.png: date spans 2017-01-01 to 2022-12-31 over 72 months; a chronological split must hold out the latest period.
- Figure 02_daily_channels_train.png: Daily movement (M) and counter (K) counts per practice movement in 2017-2022, log scale, with trigger and institutional days marked. Each movement has a few very large days (training maxima of M: {'blm': 743, 'gun': 4537, 'abortion': 646, 'immigration': 748, 'israel_palestine': 72}) far above its typical day, so any bounded law needs a declared unit to map counts into firing shares.
- Figure 02_weekday_share_train.png: Share of each movement's 2017-2022 protest events by weekday. Saturday is the peak for most movements; no candidate or baseline in this evaluation models the weekday cycle, so all of them pay for it alike.

- Gate A: approved 2026-11-09
  Basis: Billy's order of 2026-11-09 19:57 CST (verbatim in `../../reconciliation-20261107/DECISIONS.md`) sets the prediction contract itself (the split, the benchmarks, the candidate and its clock) and orders the fit; the agent took that order as the approval and did not put a separate question.
- Figure 04_law_inputs_train.png: The law's internal clock and state on the 2017-2022 training days, before any fit, with each capacity set to the channel's training maximum: expected moments per day (k0 = 0, so quiet days tick none), the M pole's persuadability and its fatigue trace, which rises in surges and decays by calendar relaxation in quiet. These are the inputs every forecast of the law is built from; nothing here is scored.

## Gate B package (2026-11-09)

| Step | Status | Result |
|---|---|---|
| 7-8. Features and preprocessing | done | `py/evaluate.py inputs`: the four-pole mean field of the law run causally over each record (pre-registration §4.3); nothing fitted. Figure 04 below. No scaler or encoder: the only transformation is share = count / capacity, with the capacity chosen on training. |

Model rationale:
- traits: daily counts, 5 practice movements × 2,191 training days (3,278 in all), 28%–74% zero days, variance/mean 11 to 2,475, heavy right tail, dated exogenous events (Trig, Inst) of 3 to 75 per movement, has_datetime, movement as group
- baseline: B1 stays-put (negative binomial around yesterday's count) and B2 NegBin AR(1) on log(1 + yesterday), with B2p its Poisson version
- candidates: the repaired Unified Law as a four-pole mean field (7 natural parameters, two capacities, a routine floor and a dispersion per channel), per movement (L) and pooled (Lp); ablations without calendar relaxation, without the M-reads-K term, and with one baseline
- ruled out: neural or tree learners (the question is whether one interpretable law forecasts, and five short series cannot train them); the quadrant particle filter (needs a ruling on what one cell is and thousands of particles per record); random splits (temporal data; Billy fixed the dates)
- metric: one-step MSE and mean negative-binomial log score of daily M on active-episode validation days (the Q1 rule), with all-days, K, CRPS and 1–14-day MSE alongside

- Gate B: approved 2026-11-09
  Basis: the same order of 19:57 CST ("Fit/calibrate natural parameters on the training window (2017–2022) using the 5 practice movements"); the agent took it as the approval, as for Gate A. Git checkpoint commits that the pipeline would make at each gate were skipped: Billy's order says no commit.
- Figure 12_mse_ratio_by_horizon.png: Validation (2023-2025) mean squared error of M forecasts 1, 3, 7 and 14 days ahead, divided by stays-put's, for the law L, the law without calendar relaxation (A-cal) and the NegBin AR(1). Below the line is better than stays-put.

## Steps 9-12 (2026-11-09, practice movements only)

| Step | Status | Result |
|---|---|---|
| 9. Baselines | done | B1 stays-put, B2 NegBin AR(1), B2p Poisson AR(1), fitted on 2017–2022 (`results/fits.json`) |
| 10-11. Fits | done | law L per movement (capacity grid, 2 declared + 10 seeded starts; Amendment 1), pooled Lp, three ablations; training only |
| Freeze | done | `results/freeze.json` (re-freeze after Amendment 2; first freeze kept as `freeze_1_before_amendment2.json`) |
| 12. Evaluation | done | validation 2023-01-01 to 2025-12-22 scored once: Q1 0 of 5 on the declared rule; Q2 passes as declared on immigration and Israel–Palestine; Q3 no. `../TABLES.md`, `../EVALUATION-REPORT.md` |
| 13-16 | not run: stops before Gate C | the five sealed movements are not opened; Gate C was not asked |
