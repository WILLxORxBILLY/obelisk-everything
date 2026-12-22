# Pipeline: spatial self-exciting law of protest (agent-written 2026-11-09)

Contract: `../PREREGISTRATION.md`. Development: BLM, gun, abortion, immigration, Israel-Palestine. Confirmation (sealed): climate, labour, LGBTQ, anti-Asian hate, women's rights.

| Step | Status | Result |
|---|---|---|
| 1. Data inspection | done | `01_build.py`: 250,151 CCC events 2017-2025 with a county (685 online or uncoded dropped), 2,416 counties x 469 weeks; 42,643 omnibus events kept only as a covariate. Movement/opposing events: blm 27,885/1,602 in 1512 counties, 53 triggers; gun 12,414/710 in 1282 counties, 95 triggers; abortion 6,954/5,295 in 904 counties, 55 triggers; immigration 9,711/422 in 889 counties, 60 triggers; israel_palestine 28,792/293 in 558 counties, 53 triggers; climate 8,067/19 in 763 counties, 64 triggers; labour 3,263/16 in 432 counties, 17 triggers; lgbtq 5,391/657 in 817 counties, 48 triggers; anti_asian 722/5 in 210 counties, 8 triggers; womens_rights 1,329/10 in 378 counties, 19 triggers; Profile (`02_eda.py`) on the development movements' national weekly table only; no leakage suspects. |
| 2. EDA | done | Figures below. Development county-weeks in training are 97-99.5% zero, overdispersed (variance/mean 1.5-19), heavy-tailed: a negative binomial is required. National weekly count tracks the number of active counties (r 0.95-0.998). Visible standing floors (weekly vigils) in Israel-Palestine before 2021 and BLM opposing events after 2022: what K is meant to carry. Standing organisations are sparse for women's rights (24 county-weeks) and anti-Asian hate (45): a1 is likely not identifiable there. |
| 3. Problem definition | approved-gate | `../PREREGISTRATION.md` |
| 4-5. Cleaning and engineering | done | `tables/` (Y, O, K, all-pattern matches per movement; ALL, omnibus Z, centroids shared; qualifying triggers). |
| Step 0 | done | `03_step0.py`, `step0.json`: every movement's 5 largest weeks sit on its own triggers. Two corrections, below. Data frozen. |
| 6-8 | done | See the Gate B package below. |
| 9-12 | done (practice movements only) | `06_dev.py`, `08_dev_figs.py`, `dev/`; results and figures 12 below. |
| 13-16 | not run: test stopped before Gate C | The five sealed movements were never opened. See "Stopped before Gate C" below. |
- Figure 01_missingness.png: No column has missing values.
- Figure 02_target_balance.png: events ranges 0 to 4.53e+03 with median 7; a mean-predictor baseline is the number to beat.
- Figure 02_distributions.png: Histograms of 5 numeric features; 5 are strongly skewed (opposing, active_counties, standing_orgs, other_issue_events, omnibus_events), which matters for scaling and outliers.
- Figure 02_correlations.png: Strongest correlation with events: active_counties (0.90); anything above 0.95 is a leakage suspect.
- Figure 02_temporal_coverage.png: week spans 2017-01-02 to 2025-12-22 over 108 months; a chronological split must hold out the latest period.
- Figure 02_dev_weekly_counts.png: National weekly movement and opposing events for the five development movements (log scale). Red dotted lines: CCC coding changes. Black dashed lines: the training period 2018-2021 and the start of the forecast test in 2022. Each movement has its own shape: BLM one large outside shock in 2020, Israel-Palestine a long plateau from October 2023, gun and abortion one-week spikes on national days.
- Figure 02_county_week_tail.png: How big a county-week gets, when it has any events: the tail is heavy for every development movement (a few county-weeks hold dozens of events), which is why the model counts with a negative binomial, not a Poisson or a squared error.

## Step 0 corrections (2026-11-09, before any model ran)

1. **Climate:** `\bcoal\b` removed from the pattern. It made climate's largest county Tuscaloosa (1,125 events): the Warrior Met Coal miners' strike, a labour dispute. Climate events: 8,846 to 8,067.
2. **Labour:** exclusion `general strike for (palestine|gaza)` widened to `general strike (for|in) (palestine|gaza)`: May 2021 "in solidarity with uprising and general strike in Palestine" events were counting as labour. Labour events: 3,298 to 3,263.

Noted, not corrected (a miss, not contamination, so outside the step 0 rule): the labour pattern does not catch the Warrior Met strike's claims ("against unfair labor practices at Warrior Met Coal").

- Gate A: approved 2026-11-09
  Billy, 2026-11-09, asked in plain words whether he approved the plan for the new test (county by county, week by week; learn from BLM and four movements; predict five unseen movements once; pass only by beating simple guesses; told it runs separately from the handoff session's model rebuild), answered: "yes".
- Figure 04_dev_inputs.png: The declared inputs for the five development movements, causal at every week: the trigger drive D (dated qualifying triggers, 2-week memory), the calendar A (last year this week was in the top 5%), standing organisations K summed over counties, and national coverage S (other-issue events, trailing 52 weeks). Shaded: the 2018-2021 training period. Coverage rises steadily, which is why it enters as a covariate and not as dynamics.

## Gate B package (2026-11-09)

| Step | Status | Result |
|---|---|---|
| 6-8. Split, features, preprocessing | done | Split is by time (train 2018-2021, forecast origins 2022-01-03 to 2024-09-30, 144 origins) and by movement (development five, sealed five). Features declared in PREREGISTRATION §3, all causal; Amendment 1 to the calendar input. Figure 04. Code `04_model.py`: likelihood with analytic gradient (checked against numerical derivatives: max relative error 7e-9), simulation forecasts, CRPS/RPS scoring, spectral radius, DerSimonian-Laird pooling. Timing: one likelihood + gradient 0.11 s; one forecast origin with 500 paths 0.8 s. |

What Gate B approves, in order (each runs once):
1. **Development fits:** B3, L1, L2, L3 for each of the five development movements, maximum likelihood (L-BFGS-B), standard errors from the numerical Hessian.
2. **The two development choices** (neighbour count 10 or 25; flat national term on or off): for each of the four configurations and each development movement, pool the other four movements' L3 fits, fit this movement with the pooled penalty, forecast its 2022-2024 test origins, score. The configuration with the best mean score is frozen.
3. **Pooling:** the law's parameters (β, κ, log φ, ρ, logit ξ, log λ0, a1, a2) pooled across the five development fits (DerSimonian-Laird). Declared now: the penalty's scale for a new movement is the between-movement spread, floored at the pooled mean's standard error.
4. **Baselines:** B1 stays-put and B2 damped persistence on the national total, each with a negative-binomial dispersion fitted on training; B3 as above.
5. **Development scores:** every model's 2022-2024 forecasts for the five development movements, 500 paths per origin, scored by CRPS of the national weekly count (equal to the RPS for counts), with PIT calibration; nested ablations; the spectral radius with an interval from 200 parameter draws.
6. **Identifiability:** 50 simulations from L3 at the pooled estimates on each development movement's counties and inputs, refitted; a term counts as identifiable if its true value lies inside the 95% interval in at least 90% of runs.
Then Gate C, then the sealed run once. Declared forecast conventions: covariates c, S and K held at their origin values; future omnibus Z at each county's mean over the 52 weeks before the origin; triggers after the origin unknown; calendar known in advance. Estimated compute: about 4 to 5 hours, in the background. L4 (countermovement) and the BLM Trends analysis are exploratory and come after the sealed run.

Model rationale:
- traits: weekly event counts by county, 2,416 counties x 209 training weeks per movement, 97-99.5% zeros, overdispersed and heavy-tailed; 5 development and 5 sealed movements; time and movement splits
- baseline: B1 stays-put and B2 damped persistence on the national total (negative binomial), and B3 a county count autoregression with coverage, phase and season (the rival to beat)
- candidates: nested endemic-epidemic negative-binomial models L1 (+ trigger drive and calendar), L2 (+ import from neighbouring counties and a national share), L3 (+ standing organisations and omnibus spillover on local self-excitation), partially pooled across movements
- ruled out: neural or tree learners (few movements, and the question is whether one interpretable law transfers); Poisson or squared-error losses (overdispersed counts); random or within-movement shuffled splits (temporal data, and the unit of generalization is the movement)
- metric: CRPS (ranked probability score) of the national weekly count over horizons 1-12, pooled across sealed movements by random-effects meta-analysis with a 12-week block bootstrap, Holm-corrected; county one-week log score and PIT calibration as secondary

- Gate B: approved 2026-11-09
  Billy, 2026-11-09, asked "Approve Gate B (fit on the five development movements)?", with Amendment 1 (the calendar input) submitted with it, answered: "Approve Gate B".

- Amendment 2 (standing organisations move from self-excitation to the routine level): approved 2026-11-09
  Billy, 2026-11-09, asked "Approve the fix (Amendment 2) and rerun development?", answered: "Approve and rerun". The first development run was stopped before any step finished; it is discarded and the development stage reruns from the start.
- Figure 12_dev_scores.png: Average forecast miss (CRPS of the national weekly count, horizons 1-12, 144 origins 2022-2024) of every model, divided by the stays-put miss; below the line is better than stays-put. The full law beats stays-put in 2 of 5 practice movements (blm, abortion) and the county rival in 2 of 5 (blm, israel_palestine); the declared rule needs 4 of 5 against the county rival. Immigration: the full law misses 52 times as much as stays-put.
- Figure 12_dev_miss_by_horizon.png: Average forecast miss by how many weeks ahead, for stays-put, the county rival and the full law. If the law captured real dynamics its advantage would grow with the horizon; outside BLM its miss is above stays-put at nearly every horizon.
- Figure 12_dev_miss_by_origin.png: Average 12-week miss from each forecast week, full law against stays-put. Immigration's average is driven by 57 forecast weeks where the law's miss is more than ten times stays-put's average: the routine level grows with log(1 + standing groups) without a ceiling, and some counties had more standing groups in 2022-2024 than in any training week.
- Figure 12_dev_calibration.png: Where the observed weekly count fell inside the full law's forecast range (PIT). A calibrated forecast is flat at 1; a pile-up at the left means the real count was usually below the forecast (forecasts too high), at the right the reverse.
- Figure 12_dev_identifiability.png: Fake-data check: 50 histories simulated from the full law with known values on each practice movement, then refitted. A bar at or above the dashed line (90%) means the fit recovers that value reliably. Recovered in: neighbour import 4 of 5; standing groups 5 of 5; contagion strength 3 of 5. So the poor forecasts are not a failure to pin the numbers down.

## Development results (2026-11-09, practice movements only)

Run: `06_dev.py` after Amendment 2, 13:20 to 17:45 CST, exit 0; log `dev_run.log`. Figures `12_*.png` are drawn by `08_dev_figs.py` from `dev/*.json`; summary in `dev/summary.json`.

- **Configuration chosen (step 2):** 10 nearest counties, no flat national share. Mean leave-one-movement-out miss over stays-put, by configuration: 11.56 (k10, no flat), 13.24 (k25, no flat), 15.29 (k10, flat), 16.44 (k25, flat). Every configuration is dominated by immigration (52 to 76 times stays-put).
- **Average miss (CRPS of the national weekly count, horizons 1-12, 144 origins):**

| Movement | B1 stays-put | B2 damped | B3 county rival | L1 | L2 | L3 full law |
|---|---|---|---|---|---|---|
| BLM | 18.84 | 18.51 | 28.64 | 28.90 | 24.75 | **17.32** |
| Gun | **12.61** | 14.79 | 13.11 | 14.43 | 14.43 | 15.79 |
| Abortion | 30.92 | 30.71 | **27.66** | 29.47 | 29.47 | 29.55 |
| Immigration | **4.07** | 4.70 | 8.09 | 8.92 | 8.52 | 211.22 |
| Israel-Palestine | **39.44** | 106.40 | 126.41 | 119.06 | 119.07 | 116.92 |

- **Against the declared decision rule:** L3 beats B3 in 2 of 5 practice movements (BLM, Israel-Palestine), where 4 of 5 are needed; it beats B1 in 2 of 5 (BLM, and abortion by 4%). On the practice movements the law fails its own rule.
- **Immigration:** the routine level grows with a1·log(1+K), a1 = 4.19, with no ceiling; counties with more standing groups in 2022 than in any training week give forecasts up to about 1,000 times the observed count through January-August 2022, and again in mid-2023 and mid-2024.
- **Calibration:** BLM, gun and abortion forecasts run low; immigration high; Israel-Palestine too narrow on both sides (the October 2023 plateau has no precedent in training).
- **Contagion strength ρ(A):** 0.54 BLM, 0.11 gun, 0.05 abortion, 0.28 immigration, 0.58 Israel-Palestine, all below 1.
- **Identifiability (step 6, 50 runs each; rule: recovered in at least 90%):** neighbour import 0.88, 0.96, 0.94, 1.00, 1.00; standing groups 0.90, 1.00, 0.96, 0.90, 0.90; contagion strength 0.96, 0.88, 0.96, 0.90, 0.88 (BLM, gun, abortion, immigration, Israel-Palestine). The three values at 0.88 fall short by one run in 50. The parameters are recoverable; the poor forecasts are the law's, not the fitting's.

## Stopped before Gate C (2026-11-09)

Billy, 2026-11-09, asked "Withdraw this test and leave the held-out five unopened?" (buttons "Withdraw it" and "Finish practice only"), after being told that this test is a county-by-week contagion model, not the cone model specified today in `notes/model-update-20261109/UNIFIED-MODEL-20261109.md` (different cells, a calendar clock rather than moments, no counter-movement, direction or persuadability, and outside his D-1 ruling "Rethink first"), answered: "Finish practice only".

Done as he chose: the practice stage was finished and recorded above. Gate C was not asked and is not approved; the sealed run was not written or run; the five sealed movements' tables were never opened by any model code. The county-by-week tables, standing-organisation counts and trigger lists in `tables/` stay available for later work.

