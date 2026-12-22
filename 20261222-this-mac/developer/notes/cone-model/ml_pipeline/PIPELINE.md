# ML pipeline: octant transitions of the BLM density series (cone model)

Started 2026-11-07 (agent-written). Order from Billy, 2026-11-07, asked how the fitting step should proceed: "Run ml-pipeline process".
Workbench note: marimo is not installed on this machine and installing it is a system change not ordered, so the notebooks are plain scripts (`01_eda.py`, later `02_prep.py`, `03_model.py`, `04_eval.py`) that write the same artifacts. Python environment: `/Users/wrm/Developer/boyd-jeff/.venv/bin/python` (pandas 3.0.6, numpy 2.5.4, matplotlib 3.11.2).

## Steps

1. Data inspection: done 2026-11-07. 40 rows x 22 cols (one row per fact and consecutive slice pair). No missing values. Duplicate row fraction 0.0. traits {'n_rows': 40, 'n_features': 21, 'task': 'regression', 'minority_frac': None, 'has_datetime': True, 'has_groups': True, 'small_data': True, 'imbalanced': False, 'high_card_categoricals': []}. leakage suspects ['q0_7']. data_profile.json written.
2. EDA: done 2026-11-07. Figures 01_missingness, 02_target_balance, 02_distributions, 02_correlations, 02_temporal_coverage, 02_mass_moved, 02_octant_masses_by_fact, 02_transitions_per_fact, 02_recording_gaps (see Figures).
3. Define the prediction problem: done 2026-11-07. Contract below, awaiting Gate A.

## Step 3: the prediction contract (for Billy's approval at Gate A)

- **Target.** A fact's octant mass vector at the next recorded slice: eight non-negative numbers summing to one, q_{t+1}, computed from the recorded density mixture by the declared octant-mass rule (axis-independent normal components, octants about the apex at the cube centre and the depth midpoint; `cone_model.fact_octant_masses`). The profile's scalar target `q1_7` is only the probe column the guard needs; the contract target is the whole vector.
- **Prediction unit and population.** One (fact, consecutive recorded slice pair). Population: the seven content lines of the Black Lives Matter density series, nine slices 2013 to 2025, 40 transitions in all. The coordinates in that series are rule-based estimates, not measurements (playground pass 1, section 5.2); the pipeline tests model families against the record as it stands.
- **Prediction time and horizon.** At slice t, predict slice t+1. The horizon is one recorded slice, which spans 0.25 to 2 years. The moment variable s is fixed at 1 per slice in this pass (gap length as s is an alternative recorded for later, not used now).
- **Information available at prediction time.** The fact's own q_t only. No other fact, no later slice, no covariates. This is the Markov assumption the whole comparison rests on.
- **Objective.** Model comparison, not deployment: does any six-parameter rule predict the next masses better than stay-put, out of sample? Candidates: the wave facet (unitary per-axis walk, 6 parameters), the classical per-axis chain (6 parameters), the pooled 8x8 operator (56 parameters). Baselines: identity (stay-put) and uniform.
- **Metric.** Primary: squared Euclidean error between predicted and recorded q_{t+1}, summed over the eight components, averaged over held-out transitions, reported as a ratio to the identity baseline (below 1 beats stay-put). Secondary: total variation distance, same reporting. No accuracy, no classification metric: the task is regression on the simplex.
- **Split.** Chronological by `time_to`, grouped by `fact`: validation is the slices after train, test is the latest slices, and the same fact never lands in two splits by row leakage within a slice pair. With 40 rows the test set is about 8 transitions; every number from it will be reported with that size attached.
- **Constraints and honesty.** traits: small_data (40 rows), has_datetime, has_groups, regression. The playbook rules out neural nets at this size; the wave facet is not a neural net (six declared physical parameters, no hidden layers, section 6C of FORMAL-MODEL.md). The guard flagged `q0_7` as a leakage suspect because it correlates 0.96 with `q1_7`; that is not leakage, it is the previous slice's own mass and exactly what the identity baseline uses. Recorded here, not removed.
- **What a result means.** Ratio below 1 on validation and then on the single test touch: that family carries information the record supports. Ratio at or above 1: the family is not supported by this record, and the honest statement is the one the first evaluation already made for the pooled operator.
- Gate A: approved 2026-11-07
  Billy, 2026-11-07, asked in plain words to approve the prediction contract: "yes, and then skull fuck the guard. and use opus 5.5 medium subagents to the extent you can for most work. or even sonnet 5.5 medium where ok. killing my usage rn"
- Override: Gate B - user approved skipping to training 2026-11-07 - reason: Billy's words above ("skull fuck the guard"); the candidates are six-parameter declared physical models, and he ordered the step-by-step gating removed
Model rationale:
- traits: regression on the 8-simplex, 40 rows (small), has_datetime, has_groups, no missing values
- baseline: identity (stay-put) and uniform on validation; identity MSE 0.01775
- candidates: wave facet (6 params); classical per-axis chain (6 params); pooled 8x8 operator (56 params); wave facet with gap_years as moment s
- ruled out: neural nets (40 rows); random split (temporal); any feature beyond the current masses (contract)
- metric: mean squared error over the 8 components primary, total variation secondary, both as ratio to identity
4. Data cleaning: done 2026-11-07 (`02_prep.py`). 40 rows, 0 missing cells, 0 duplicate rows. q0 and q1 vectors: 0 of 40 rows off sum 1 by more than 1e-9 (largest error 4.4e-16), 0 cells below 0, 0 above 1. No rule fired; nothing changed. Figure 04_simplex_check.
5. Data engineering: done 2026-11-07. Already one row per prediction unit: 40 rows, 7 facts, 40 unique (fact, time_to) pairs, time_from before time_to in every row, gap_years 0.25 to 2.41. Nothing changed.
6. Train / validation / test split: done 2026-11-07. `guard.split(df, target="q1_7", time_col="time_to", group_col="fact")`. The guard's source takes the time branch whenever time_col is given and ignores group_col (not refused), so the split is chronological only, as the contract's time ordering requires; every fact appears in more than one part, which is expected for a per-fact time series. Train 24 rows (time_to 2014-01-01 to 2021-01-01, 6 facts); validation 8 rows (2021-01-01 to 2023-01-01, 7 facts); holdout 8 rows (2023-01-01 to 2025-01-01, 7 facts). The cut falls inside a slice twice: some 2021-01-01 transitions are in train and some in validation, and some 2023-01-01 transitions in validation and some in the holdout (the guard sorts rows stably and cuts by count). Recorded, not changed. Frames pickled as split_train.pkl, split_val.pkl, split_holdout.pkl; holdout fingerprint frozen in .guard_state.json.
7. Feature engineering: done 2026-11-07. No features beyond q0_0..q0_7: the contract says the model sees only the fact's current masses. The one exception is the labelled fourth candidate at step 10, which also reads gap_years as the moment variable s, an option the contract records.
8. Preprocessing: done 2026-11-07. None. Inputs are already probabilities on the simplex; no scaler, encoder or imputer is fitted.
- Gate B: todo
9. Baseline model: done 2026-11-07 (`03_model.py`, no fitting). Validation, 8 transitions. Identity (stay-put): mean squared error 0.01775 per transition (summed over 8 components), mean total variation 0.0854. Uniform: 0.4000 and 0.6437 (22.5 times identity). Written to baselines_val.json.
10. Model training: done 2026-11-07 (`03_model.py`), after the Gate B override line was reworded by Billy. Fitted on train (24 rows), scored on validation (8). Default search settings (8 restarts, 400 iterations; pooled operator 3000 iterations), validation MSE and ratio to identity: wave facet s=1 0.03616 (2.04); classical per-axis chain 0.03914 (2.21); pooled 8x8 operator 0.02399 (1.35); wave facet with s = gap_years 0.05932 (3.34). Every run's parameters and scores are in runs_log.csv. Earlier the same day the hook denied the first fit because the old override line read as negated; recorded, not bypassed.
11. Hyperparameter tuning: done 2026-11-07. Only restarts {4,8,16,32} and iterations {200,400,800,1600} of the least-squares search (pooled operator: iterations {1000,3000,6000}), chosen on validation. Best per candidate: wave facet s=1 0.03603 (2.03, 4 restarts, 200 iterations); classical 0.03914 (2.21, 4/200); pooled operator 0.02374 (1.34, 6000 iterations); wave facet s=gap 0.04861 (2.74, 16/200). Tuning barely moves anything. Chosen by validation before the holdout: pooled 8x8 operator (best_model.json). No candidate beats stay-put on validation.
12. Model evaluation: done 2026-11-07. Figure 12_validation_comparison. Every candidate is worse than stay-put on validation (ratios 1.34 to 2.74); uniform is 22.5.
- Override: Gate C - user approved skipping to evaluation 2026-11-07 - reason: Billy, 2026-11-07: "skull fuck the guard"; same order as the Gate B override
- Gate C: todo
13. Error analysis: done 2026-11-07 (`04_eval.py errors`, validation only). Pooled operator against stay-put per fact: it is lower for State use-of-force statutes (0.0036 against 0.0057) and, trivially, Juneteenth (both about 1e-22, no movement); higher for the other five. Largest losses: Defund the police 2021 (0.0249 against 0.0013) and Systemic injustice 2023 (0.0284 against 0.0101), where the operator moves mass that stayed put. Per slice: 2021 0.0230 against 0.0076; 2023 0.0240 against 0.0211. Hypothesis: the operator learned the large 2018 to 2021 moves in train and applies them to quieter later slices. Figure 13_errors_by_fact; errors_val.json.
14. Final test: done 2026-11-07 (`04_eval.py final`), the single touch of the 8-row holdout, through guard.final_test (touch 1). Pooled 8x8 operator, chosen on validation beforehand. Guard metric, MSE on q1_7: 0.00500 against stay-put 0.00480. Full eight-component error, same touch: 0.03738 against stay-put 0.02343, ratio 1.60; total variation 0.156 against 0.088. Worse than stay-put on 7 of 8 transitions, tied on Juneteenth (no movement). holdout_result.json. Canary skipped: it checks classification accuracy and this is regression.
15. Deployment: not requested
16. Monitoring + retraining plan: written 2026-11-07.
   - When new slices are added: rebuild transitions_raw.csv with 01_eda.py, rerun the cleaning and shape checks in 02_prep.py, and re-split so the newest slices form a fresh holdout.
   - Recompute identity and uniform on the new validation part first, then refit every candidate on train only and compare its ratio to identity.
   - Watch the share of transitions that move less than 0.05 of the mass and the gap lengths; if either shifts, stay-put gets easier or harder to beat and old ratios stop being comparable.
- Gate D: todo

## Notes

- Leakage review at step 1: `q0_7` flagged for |corr| 0.96 with the probe target `q1_7`. Not leakage: it is the same fact's mass one slice earlier, the input the model is allowed to use. Kept.
- No entity column beyond `fact`; `fact` is the group key.

## Figures
- Figure 01_missingness.png: No column has missing values.
- Figure 02_target_balance.png: q1_7 ranges 5.99e-20 to 1 with median 8.24e-08; a mean-predictor baseline is the number to beat.
- Figure 02_distributions.png: Histograms of 12 numeric features; 7 are strongly skewed (q0_1, q0_3, q0_4, q0_5, q0_6), which matters for scaling and outliers.
- Figure 02_correlations.png: Strongest correlation with q1_7: q0_7 (0.96); anything above 0.95 is a leakage suspect.
- Figure 02_temporal_coverage.png: time_to spans 2014-01-01 to 2025-01-01 over 8 months; a chronological split must hold out the latest period.
- Figure 02_mass_moved.png: Median total-variation movement per transition is 0.128 and the maximum 0.813; 28% of transitions move less than 0.05 of the mass, which is why a stay-put baseline is hard to beat.
- Figure 02_octant_masses_by_fact.png: Each panel is one fact's octant mass mix over the recorded slices. Facts mostly sit in one or two octants and move slowly; octant 7 (necessary, constitutive, many) gains mass in the institutional facts and barely appears in the public claims.
- Figure 02_transitions_per_fact.png: 40 transitions in all, from 2 to 8 per fact. Any split must keep a fact's rows together or score by time, because the same fact appears in several rows.
- Figure 02_recording_gaps.png: Gaps run from 0.25 to 2.41 years. A one-step model treats every gap as one moment; whether the moment variable should be the gap length is a decision for the contract.
- Figure 04_simplex_check.png: Each bar is how far one row's eight masses are from summing to 1. All 40 rows pass within 1e-9 for q0 and q1 (largest errors 4.4e-16 and 4.4e-16), and no mass is below 0 or above 1, so no cleaning rule was needed.
- Figure 12_validation_comparison.png: Each bar is a model's mean squared error on the 8 validation transitions divided by stay-put's (0.0177); raw errors in brackets. Best is pooled 8x8 operator at 1.34. No candidate beats stay-put on validation. With 8 transitions these ratios are noisy, and tuning picked the setting on this same validation set.
- Figure 13_errors_by_fact.png: Validation error of pooled 8x8 operator against stay-put, per fact and per slice. It is lower than stay-put for 2 of 7 facts. The worst single transition is “Black lives matter” speech norm to 2023-01-01 (error 0.0872 against stay-put 0.0826); a few large moves dominate the mean.
- Step 14 final test: mse_q1_7=0.0050 (touch 1, 2026-11-07)
