# Pipeline: persistence test (agent-written 2026-11-09)

Contract: `../PREREGISTRATION.md`. Training data: BLM only. Test data: five movements never used before.

| Step | Status | Result |
|---|---|---|
| 1. Data inspection | done | BLM training table, 469 weeks 2017-01-02 to 2025-12-22 (`blm_training_weekly.csv`): protest events, search attention and NGO activity, each log(1+x). No missing values, no leakage suspects flagged. |
| 2. EDA | done | Figures below. Concurrent NGO activity correlates 0.90 with protest events: the circularity named in the contract (organisations are counted at protests). This is why NGO activity enters only lagged and why baseline B2 includes week 0. |
| 3. Problem definition | approved-gate | `../PREREGISTRATION.md` |
| 4-5. Cleaning and engineering | done | Trends: ten pulls saved verbatim in `../raw/trends/` (Supermetrics GT, US, web), each checked for row count and peak week. Chronologies: built blind by two agents (`../chronology/`, with NOTES). Series: `02_prep.py` writes `series/<movement>.csv` and `series/blm.csv`. Two quirks of the declared attention scale: the 2021-2025 "climate change" window is mostly 1-3 (Earth Day 2022 sets its 100; joined at x12); "stop asian hate" has no data before 2021-02-14 (empty = 0). |
| Step 0 | done | See "Step 0 corrections" below. After them, every movement's five largest weeks are its own. Data frozen. |
| 6-8. Split, features, preprocessing | done | No split inside BLM: the test set is the five movements. Features are the declared lagged NGO and attention scales (causal running maximum, nothing fitted). Figure 04. Scorable test episodes: climate 41, labour 11, LGBTQ 25, anti-Asian hate 7, women's rights 13 (97 in all; every movement has at least 5). BLM fit origins: 377. |
| 9-12. Baselines, fit, tuning, evaluation | done | `03_model.py --fit` on 377 BLM origins (`frozen.json`, `fit_grid.csv`). Frozen law: β 2, κ 20, τ_K 26, c 0, G = -2.05. Training mean squared error: law 0.880, stays-put 0.900, old law 0.899, plain regression 0.738. The grid is flat (the top 5 settings lie within 0.002), the wear-down term is not used (c = 0), and the fitted gain is negative: the fit reads a rise in the law's output as a sign that protest will fall. The law beats stays-put by 2% on its own training data and loses to the plain regression by 19%. Figure 12. |
| 13-16 | todo | |

- Gate A: approved 2026-11-09
  Billy, 2026-11-09, asked "Approve Gate A and the five Trends pulls?", answered: "Approve Gate A".

- Figure 01_missingness.png: No column has missing values.
- Figure 02_target_balance.png: protest_log ranges 0.693 to 8.19 with median 4.06; a mean-predictor baseline is the number to beat.
- Figure 02_distributions.png: Histograms of 2 numeric features; 1 are strongly skewed (attention_log), which matters for scaling and outliers.
- Figure 02_correlations.png: Strongest correlation with protest_log: ngo_log (0.90); anything above 0.95 is a leakage suspect.
- Figure 02_temporal_coverage.png: week spans 2017-01-02 to 2025-12-22 over 108 months; a chronological split must hold out the latest period.
- Figure 04_blm_inputs.png: The BLM training inputs on their declared scales: NGO activity and attention enter one week lagged and divided by their own running maximum, so no later data reach the model. Origins whose window crosses a red line (CCC coding change) are not used for fitting.

## Step 0 corrections (2026-11-09, before any model ran; agent decisions under section 2 of the pre-registration)

1. **Labour chronology, six rows retyped** from `trigger_escalation` to `protest_wave`: GM 2019, WGA 2023, SAG-AFTRA 2023, UAW 2023, Boeing 2024, ILA 2024. Each row dates a strike start, which is the outcome, not a trigger; the brief types strike starts as protest waves. The chronology agent flagged them itself. The file as delivered is kept as `../chronology/labour.as-delivered.csv`. Labour qualifying events: 23 before, 17 after.
2. **Omnibus protests excluded from every movement, BLM included.** Before the fix, LGBTQ's three largest weeks (2025-09-01, 2025-04-14, 2025-07-28) were broad anti-administration days whose claims ran to 5-8 demands ("for stopping the billionaire takeover...; Medicaid, Social Security..."), one of which mentioned trans people; labour's largest (May Day 2025) was the same kind. Rule: an event whose claims list more than three demands is excluded (demands split on ";" or on ", " before for/against/in support/in solidarity/in honor/in memory/to, since CCC phase 1 separates claims with commas and phases 2-3 with semicolons). Excluded: climate 1,189, labour 5,090, LGBTQ 4,778, anti-Asian 19, women's rights 134, BLM 6,916; mostly 2025 events. After it, the top weeks are: climate, the 2019 climate strikes; labour, the 2023 LAUSD strike and other disputes; LGBTQ, the 2023 Pride-month protests against anti-trans bills; anti-Asian hate, the March 2021 Atlanta shootings; women's rights, the 2018 Kavanaugh hearings; BLM, the Floyd weeks. The BLM training series is rebuilt with the same rules so training and test are measured alike.

Known weakness, not corrected (declared scale): the causal running maximum is unstable in the first weeks of each series (early 2017), where one week can set the maximum.

## Gate B package

What will be fitted, on BLM only (377 weekly origins, 2017-03-06 to 2024-12-23, windows crossing a coding break dropped):
- **The law with persistence:** 192 combinations, β in {0, 2, 4, 6}, κ in {2, 5, 10, 20}, τ_K in {26, 52, 104}, c in {0, 0.5, 1, 2}; for each, the protest gain G by least squares; the combination with the lowest mean squared error over weeks +1 to +12 is frozen.
- **B1 stays-put:** nothing fitted.
- **B2 plain regression:** for each lag 1-12, ordinary least squares of (week L - week 0) on 1, NGO, week 0 and attention.
- **B3 old law:** β = 0, G refitted.
Then Gate C, then the test on the five movements, run once.

Model rationale:
- traits: regression on weekly log counts, 377 BLM training origins (small), time series with two coding breaks, test set = 5 other movements (97 episodes)
- baseline: B1 stays-put (week 0 carried forward) and B2 per-lag linear regression on week 0, lagged NGO activity and lagged attention
- candidates: the declared excitable network with organisational capacity K and resources M (4 free parameters on a fixed 192-point grid, plus one gain); B3, the same network without persistence
- ruled out: flexible learners (gradient boosting, neural nets): too few training origins and the question is whether this law generalizes; any refitting on test movements; random splits (temporal data)
- metric: per-episode mean squared error over weeks +1 to +12, compared by one-sided sign tests (H2, H3a, H3b) with Holm correction, plus Spearman for H1

- Gate B: approved 2026-11-09
  Billy, 2026-11-09, asked "Approve Gate B (fit the law on BLM only)?", answered: "Approve Gate B".
- Figure 12_blm_training_error.png: Left: on BLM, the frozen law with persistence (0.880) barely beats stays-put (0.900) and the old law (0.899), and is clearly worse than the plain regression (0.738) at every horizon. Right: the fitted gain is negative, so the fit uses a rise in the law's output activation as a sign that protest will fall: the law is being read upside down.

## Withdrawn at Gate C (2026-11-09)

- Gate C: withdrawn 2026-11-09 (the test is not run)
  Billy, 2026-11-09, asked "Withdraw the frozen test and pre-register the new spatial model?", answered: "Yes, both".
- Reasons (research pass 7, `../../pass7-social-physics/SYNTHESIS.md` and `V-verification.md`): the readout gain is set by ten weeks of one wave in which the law's timing is wrong (96% of the gain's weight, 1 June to 3 August 2020); the NGO input is mostly lagged protest (r 0.944); the running-maximum scale squashes attention after a record peak; national weekly log counts and squared error are the wrong observable and score.
- The five test movements (climate, labour, LGBTQ, anti-Asian hate, women's rights) were never scored. Their 2018-2021 data and blind chronologies stay sealed for the next pre-registration (`../../spatial/PREREGISTRATION.md`); only the counts printed during step 0 were seen.
- Step 13-16: not applicable.
