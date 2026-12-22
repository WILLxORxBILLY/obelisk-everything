# Inventory: the model folders and the handoff package, 2026-11-08

Agent-written 2026-11-08; rewritten from about 22:40 CST after the verification reports in `handoffs/obelisk-handoff-20261108/verification/` (V2 and V4 flagged rows of the first version). Read-only over the four model folders: this inventory changed nothing in them. Files in them did change after the provisional freeze of 21:35 CST: the 15 files the Three-axis session wrote from 21:51 to 21:56, and five files in `notes/ontology-handoff-20261107/` written by the Raphael Rooms session from 21:39 to 22:29 (`handoffs/obelisk-handoff-20261108/FREEZE-20261108.md` gives the times). Their rows below carry their present sizes and times. Paths are relative to `/Users/wrm/Developer/billy/`; a bare file name in a table belongs to the folder named in the heading above it. Sizes in bytes (KB = 1024). Modification times are CST (America/Chicago, UTC-6), from the file system, as read at about 22:40 CST.

Descriptions come from each file's own header (first heading, docstring, opening comment or title); data files give their shape. Statuses: **current** (part of the model or work as it stands), **history** (a record of an earlier state, kept), **superseded by** a named path, **raw data** (inputs as received), **generated** (written by a script in the same folder). Statuses are agent-assigned from the package's START-HERE, the capsule (§3, §10) and each file's own banner; they are not rulings. Raw data folders, pickles, figures, screenshots, Python bytecode and Finder metadata are listed as one line per folder with a count and total size. Since 22:31 CST `handoffs/obelisk-handoff-20261108/check_package.py` checksums every file in the four folders, raw data, pickles, figures and logs included (only Finder metadata and bytecode excluded).

## `notes/cone-model/` (268 files, 219.5 MB, plus 12 bytecode files)

### `notes/cone-model/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `FORMAL-MODEL.md` | 92492 | 2026-11-08 16:41 | The cone model of a localized social system: definitions, theorems, proofs | history (versions 1 to 6; its own banner points to THE-SPACE.md) |
| `PROOF-DYNAMICS.md` | 30096 | 2026-11-08 21:56 | The law of motion: how the collective moves in the space | current (the law of motion; §14, the generalization test, added 21:56 by the Three-axis session after the freeze) |
| `PROOF-HORIZONTAL-PLANE.md` | 9714 | 2026-11-08 18:17 | Proof: the horizontal plane is the compass of a system's exchange loop, and A is its centre | current |
| `notes/cone-model/README.md` | 6175 | 2026-11-08 16:41 | Cone model | current (folder guide; its line 3 still names THE-SPACE version 7; fix is OW-28) |
| `THE-SPACE.md` | 16940 | 2026-11-08 18:17 | The space: what it is, what every coordinate means, and what is proved | current (the model, version 8) |
| `asymptote.html` | 17331 | 2026-11-08 15:58 | HTML page, title "Cone cut through" | current (the cut-through view; byte-identical to the copy in `notes/cone-model/legacy/`) |
| `blm-dynamics.html` | 31894 | 2026-11-08 18:26 | HTML page, title "BLM in Motion" | current (BLM 2013-2025 run on PROOF-DYNAMICS, event sizes by hand) |
| `cone-model-figure.svg` | 27584 | 2026-11-07 18:26 | SVG figure 1500x760; first text "Cone model, FORMAL-MODEL.md v2. Slices: hyperbolic plane (Poincare disc picture)" | history (static figure of 2026-11-07) |
| `cone-model-page-20261108.html` | 140403 | 2026-11-08 15:26 | HTML page, title "Cone model" | history (single-file page at SPEC version 10) |
| `space.html` | 14406 | 2026-11-08 16:41 | HTML page, title "The space" | history (draws THE-SPACE version 7; across directions labelled firmness and bearer) |
| `space3d.html` | 21638 | 2026-11-08 17:50 | HTML page, title "The space, version 8" | current (draws THE-SPACE version 8) |

### `notes/cone-model/dynamics-test/chronology/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `BRIEF.md` | 3498 | 2026-11-08 18:51 | Chronology brief (agent-written 2026-11-08) | current |
| `organisation-NOTES.md` | 7073 | 2026-11-08 19:17 | organisation strand: notes (agent-written 2026-11-08) | current |
| `organisation.csv` | 66757 | 2026-11-08 19:16 | CSV, 71 rows x 9 columns (date, date_precision, type, event, actors, scope, status, sources, ...) | raw data (sourced chronology, agent-built) |
| `outcomes-NOTES.md` | 6572 | 2026-11-08 19:22 | outcomes strand: notes (agent-written 2026-11-08) | current |
| `outcomes.csv` | 84812 | 2026-11-08 19:21 | CSV, 102 rows x 9 columns (date, date_precision, type, event, actors, scope, status, sources, ...) | raw data (sourced chronology, agent-built) |
| `triggers-NOTES.md` | 10174 | 2026-11-08 19:37 | triggers strand: notes (agent-written 2026-11-08) | current |
| `triggers.csv` | 420884 | 2026-11-08 19:37 | CSV, 413 rows x 10 columns (date, date_precision, type, event, actors, scope, status, sources, ...) | raw data (sourced chronology, agent-built) |

### `notes/cone-model/dynamics-test/ml_pipeline/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `.gitignore` | 5 | 2026-11-08 18:31 | gitignore: raw/ | current |
| `.guard_state.json` | 203 | 2026-11-08 18:48 | JSON object, 6 keys (test_fingerprint, n_test, test_touches, duplicates_dropped, split, created) | generated |
| `01_eda.py` | 9615 | 2026-11-08 18:34 | Steps 1-2 of the dynamics run: inspect the raw sources, build the raw weekly counts, profile, draw EDA figures. | history |
| `02_prep.py` | 7404 | 2026-11-08 18:48 | Steps 4-8 of the dynamics run: cleaning, weekly channels, chronological split, features, preprocessing. | history |
| `03_model.py` | 8187 | 2026-11-08 19:39 | Steps 9-12 of the dynamics run. | history |
| `PIPELINE.md` | 19753 | 2026-11-08 19:43 | ML pipeline: the law of motion on weekly BLM channels (dynamics run) | history (run record) |
| `baselines_val.json` | 1375 | 2026-11-08 18:52 | JSON object, 9 keys (validation_weeks, stays_put_mse, hawkes_mse, hawkes_ratio, train_mean_mse, train_mean_r...) | generated |
| `data_profile.json` | 2787 | 2026-11-08 18:34 | JSON object, 14 keys (schema_version, created, shape, target, columns, duplicates, constant_columns, ...) | generated |
| `events.csv` | 7934 | 2026-11-08 19:39 | CSV, 28 rows x 7 columns (date, rule, type, status, n, file, event) | generated |
| `events_s1.csv` | 11283 | 2026-11-08 19:39 | CSV, 43 rows x 7 columns (date, rule, type, status, n, file, event) | generated |
| `guard.py` | 22487 | 2026-11-08 18:31 | Runtime guard for the ml-pipeline skill: a leakage-safe split and a single-use test set. | history (ml-pipeline skill guard copy) |
| `inspection.json` | 2390 | 2026-11-08 18:34 | JSON object, 16 keys (ccc_rows, ccc_cols_used, ccc_date_range, ccc_unparsed_dates, ccc_valence_counts, ccc_si...) | generated |
| `law_run_primary.log` | 381 | 2026-11-08 19:39 | run log, 6 lines | generated |
| `law_run_s1.log` | 473 | 2026-11-08 19:39 | run log, 6 lines | generated |
| `law_val.json` | 3210 | 2026-11-08 19:39 | JSON object, 7 keys (events_file, directed_dur1, directed_dur2, directed_dur4, undirected_dur1, undirected_d...) | generated |
| `law_val_s1.json` | 3571 | 2026-11-08 19:39 | JSON object, 7 keys (events_file, directed_dur1, directed_dur2, directed_dur4, undirected_dur1, undirected_d...) | generated |
| `peak_order_val.json` | 1514 | 2026-11-08 19:40 | JSON array of 9 items | generated |
| `prep_log.json` | 1366 | 2026-11-08 18:48 | JSON object, 17 keys (rule C1 exact duplicate rows dropped, the CCC file name, rule C1 exact duplicate rows...) | generated |
| `weekly.csv` | 82711 | 2026-11-08 18:48 | CSV, 469 rows x 12 columns (week, input, output, counter, outer, counter_search, ccc_phase, input_next, ...) | generated |
| `weekly_raw.csv` | 16726 | 2026-11-08 18:34 | CSV, 470 rows x 8 columns (week, input_killings, output_events, output_size_known, output_events_size_missing, counter_events, counter_size_known, output_events_next) | generated |

### `notes/cone-model/event-study/ml_pipeline/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `.gitignore` | 5 | 2026-11-08 19:45 | gitignore: raw/ | current |
| `.guard_state.json` | 201 | 2026-11-08 20:05 | JSON object, 6 keys (test_fingerprint, n_test, test_touches, duplicates_dropped, split, created) | generated |
| `01_eda.py` | 7838 | 2026-11-08 19:47 | Steps 1-2 of the event-study run: weekly channels 2012-2025, the episodes, inspection and figures. | history |
| `02_prep.py` | 3678 | 2026-11-08 19:47 | Steps 4-8 of the event-study run: one row per episode, its response window per channel, the split by episode date. | history |
| `03_model.py` | 9617 | 2026-11-08 19:59 | Steps 9-12 of the event-study run. | history |
| `03b_tune.py` | 1062 | 2026-11-08 20:00 | Step 11: widen the grid for both law versions (the step-10 optimum sat on the grid edge). | history |
| `04_eval.py` | 5795 | 2026-11-08 20:05 | Steps 13-14 of the event-study run. | history |
| `PIPELINE.md` | 14351 | 2026-11-08 20:05 | ML pipeline: the law of motion as an event study, 2012-2025 | history (run record) |
| `data_profile.json` | 2483 | 2026-11-08 19:47 | JSON object, 14 keys (schema_version, created, shape, target, columns, duplicates, constant_columns, ...) | generated |
| `episodes.csv` | 4464 | 2026-11-08 19:47 | CSV, 31 rows x 4 columns (start, n_events, first_event, week0) | generated |
| `episodes_windows.csv` | 29588 | 2026-11-08 19:47 | CSV, 31 rows x 66 columns (start, week0, n_events, first_event, outer_-2, outer_-1, outer_+0, outer_+1, ...) | generated |
| `errors_val_by_episode.csv` | 1879 | 2026-11-08 20:05 | CSV, 10 rows x 7 columns (start, first_event, no_response, persistence, average_response, law_directed, law_undirected) | generated |
| `guard.py` | 22487 | 2026-11-08 19:45 | Runtime guard for the ml-pipeline skill: a leakage-safe split and a single-use test set. | history (ml-pipeline skill guard copy) |
| `holdout_result.json` | 4559 | 2026-11-08 20:05 | JSON object, 8 keys (no_response, persistence, average_response, law_directed, law_undirected, per_episode, ...) | generated |
| `inspection.json` | 910 | 2026-11-08 19:47 | JSON object, 7 keys (weeks, range, trends_join, wte2018, episodes, missing_share, episodes_by_period) | generated |
| `prep_log.json` | 452 | 2026-11-08 19:47 | JSON object, 9 keys (episodes with a full outer window, episodes with a full counter_search window, episodes...) | generated |
| `results_val.json` | 5334 | 2026-11-08 19:59 | JSON object, 12 keys (validation_episodes, training_episodes, average_response_learnable, no_response, persis...) | generated |
| `results_val_tuned.json` | 1454 | 2026-11-08 20:01 | JSON object, 2 keys (law_directed, law_undirected) | generated |
| `run_03.log` | 785 | 2026-11-08 19:59 | run log, 27 lines | generated |
| `weekly_raw.csv` | 71307 | 2026-11-08 19:47 | CSV, 709 rows x 8 columns (week, outer, counter_search, output, output_source, counter, input, output_next) | generated |

### `notes/cone-model/examples/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `blm-2020-06.json` | 1337 | 2026-11-07 18:31 | JSON object, 4 keys (v, range, settings, objects) | history (copy of notes/ontology-cube/layouts/blm-2020-06.json; old axes) |
| `blm-density.json` | 14135 | 2026-11-07 18:31 | JSON object, 4 keys (v, range, settings, series) | history (copy of notes/ontology-cube/layouts/blm-density.json; old axes) |

### `notes/cone-model/generalization/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `PREREGISTRATION.md` | 6017 | 2026-11-08 21:55 | Pre-registration: do the BLM findings generalize to movements the model has never seen? | current (Amendment 1 added 21:55, after run 1's data were seen; the test ran, see the run record below) |

### `notes/cone-model/generalization/chronology/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `BRIEF.md` | 2072 | 2026-11-08 21:01 | Chronology brief, generalization test (agent-written 2026-11-08) | current |
| `immigration-NOTES.md` | 7478 | 2026-11-08 21:32 | Immigration chronology: notes (agent-written 2026-11-08) | current |
| `immigration.csv` | 150493 | 2026-11-08 21:30 | CSV, 113 rows x 9 columns (date, date_precision, type, event, actors, scope, status, sources, ...) | raw data (sourced chronology, agent-built) |
| `israel_palestine-NOTES.md` | 7494 | 2026-11-08 21:32 | Israel-Palestine chronology: notes (agent-written 2026-11-08) | current |
| `israel_palestine.csv` | 140412 | 2026-11-08 21:30 | CSV, 107 rows x 9 columns (date, date_precision, type, event, actors, scope, status, sources, ...) | raw data (sourced chronology, agent-built) |
| `gun.csv` | 281429 | 2026-11-08 21:51 | CSV, 142 rows (gun violence prevention chronology) | raw data (sourced chronology, agent-built after the freeze) |
| `gun-NOTES.md` | 7076 | 2026-11-08 21:52 | Gun chronology: notes (agent-written 2026-11-08) | current |
| `abortion.csv` | 176635 | 2026-11-08 21:53 | CSV, 88 rows (abortion rights chronology) | raw data (sourced chronology, agent-built after the freeze) |
| `abortion-NOTES.md` | 6678 | 2026-11-08 21:53 | Abortion chronology: notes (agent-written 2026-11-08) | current |

### `notes/cone-model/generalization/ml_pipeline/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `PIPELINE.md` | 2560 | 2026-11-08 21:56 | Generalization test: the BLM findings on four unseen movements (run record) | current (both runs failed all four hypotheses; no gate line in Billy's words; OPEN-ITEMS D-3) |
| `run_test.py` | 10361 | 2026-11-08 21:02 | The pre-registered generalization test, as written | history (run 1, 21:54; do not rerun: it overwrites run 1's results) |
| `results.json` | 2200 | 2026-11-08 21:54 | Run 1 results, H1 to H4 | generated |
| `episodes_all.csv` | 29880 | 2026-11-08 21:54 | Run 1 episodes | generated |
| `law_errors.csv` | 8352 | 2026-11-08 21:54 | Run 1 law errors per episode | generated |
| `run_test_amended.py` | 10774 | 2026-11-08 21:55 | Run 2 script, patterns changed under Amendment 1 | history (run 2, exploratory: patterns changed after run 1's data were seen) |
| `results_amended.json` | 2172 | 2026-11-08 21:55 | Run 2 results | generated |
| `episodes_all_amended.csv` | 29893 | 2026-11-08 21:55 | Run 2 episodes | generated |
| `law_errors_amended.csv` | 8357 | 2026-11-08 21:55 | Run 2 law errors per episode | generated |
| `run_amended.log` | 2231 | 2026-11-08 21:55 | Run 2 log | generated |

### `notes/cone-model/legacy/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `FORMAL-MODEL-v2.md` | 45677 | 2026-11-08 13:47 | The cone model of a localized social system: definitions, theorems, proofs | superseded by notes/cone-model/FORMAL-MODEL.md |
| `FORMAL-MODEL-v3.md` | 60406 | 2026-11-08 14:09 | The cone model of a localized social system: definitions, theorems, proofs | superseded by notes/cone-model/FORMAL-MODEL.md |
| `FORMAL-MODEL-v4.md` | 74769 | 2026-11-08 15:19 | The cone model of a localized social system: definitions, theorems, proofs | superseded by notes/cone-model/FORMAL-MODEL.md |
| `FORMAL-MODEL-v5.md` | 84978 | 2026-11-08 16:12 | The cone model of a localized social system: definitions, theorems, proofs | superseded by notes/cone-model/FORMAL-MODEL.md |
| `SPEC-v2.md` | 16751 | 2026-11-08 13:47 | Cone model page: rebuild specification | superseded by notes/cone-model/model/SPEC.md |
| `SPEC-v3.md` | 26536 | 2026-11-08 14:09 | Cone model page: rebuild specification | superseded by notes/cone-model/model/SPEC.md |
| `THE-SPACE-v7.md` | 13527 | 2026-11-08 17:41 | The space: what it is, what every coordinate means, and what is proved | superseded by notes/cone-model/THE-SPACE.md |
| `asymptote-v2.html` | 17331 | 2026-11-08 16:12 | HTML page, title "Cone cut through" | history (byte-identical copy of notes/cone-model/asymptote.html) |
| `model-v1.html` | 39630 | 2026-11-07 18:54 | HTML page, title "Cone model" | superseded by notes/cone-model/model/index.html |
| `space3d-v8a.html` | 17743 | 2026-11-08 17:49 | HTML page, title "The space, version 8" | superseded by notes/cone-model/space3d.html |

### `notes/cone-model/ml_pipeline/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `.guard_state.json` | 201 | 2026-11-07 19:24 | JSON object, 6 keys (test_fingerprint, n_test, test_touches, duplicates_dropped, split, created) | generated |
| `01_eda.py` | 7815 | 2026-11-07 18:58 | ml-pipeline steps 1 to 3 for the cone model's octant-transition problem. | history |
| `02_prep.py` | 4811 | 2026-11-07 19:10 | ml-pipeline steps 4 to 8 for the cone model's octant-transition problem. | history |
| `03_model.py` | 8189 | 2026-11-07 19:14 | ml-pipeline steps 9 to 12 for the cone model's octant-transition problem. | history |
| `04_eval.py` | 5567 | 2026-11-07 19:18 | ml-pipeline steps 13 and 14 for the cone model's octant-transition problem. | history |
| `CONTRACT-DYNAMICS-DRAFT.md` | 4182 | 2026-11-08 18:30 | Draft prediction contract: the law of motion on weekly BLM activation (awaiting Gate A) | history (contract of the dynamics-test run, closed after step 12) |
| `CONTRACT-EVENT-STUDY-DRAFT.md` | 4806 | 2026-11-08 19:45 | Draft contract: the law of motion tested as an event study, 2012-2025 (awaiting Gate A) | history (contract of the event-study run, holdout touched once) |
| `CONTRACT-TENSION-DRAFT.md` | 3677 | 2026-11-08 20:33 | Draft contract: does tension predict how long a surge lasts? | current (contract of the tension-test run) |
| `PIPELINE.md` | 13678 | 2026-11-07 19:25 | ML pipeline: octant transitions of the BLM density series (cone model) | history (2026-11-07 octant run; holdout spent) |
| `RESULTS-20261107.md` | 3501 | 2026-11-07 19:25 | Results, 2026-11-07 (agent-written). | history (2026-11-07 run; holdout spent) |
| `baselines_val.json` | 217 | 2026-11-07 19:15 | JSON object, 2 keys (identity, uniform) | generated |
| `best_model.json` | 1520 | 2026-11-07 19:23 | JSON object, 9 keys (candidate, restarts, iters, params, val_mean_sq_err, val_mean_tv, val_ratio_to_identity, ...) | generated |
| `canary.py` | 1898 | 2026-11-07 18:57 | A dataset with a known ceiling: beat it and you leaked. | history (ml-pipeline skill file, unused: regression task) |
| `data_profile.json` | 5868 | 2026-11-07 18:58 | JSON object, 14 keys (schema_version, created, shape, target, columns, duplicates, constant_columns, ...) | generated |
| `errors_val.json` | 2630 | 2026-11-07 19:24 | JSON object, 3 keys (rows, by_fact, by_period) | generated |
| `guard.py` | 22487 | 2026-11-07 18:57 | Runtime guard for the ml-pipeline skill: a leakage-safe split and a single-use test set. | history (ml-pipeline skill guard copy) |
| `holdout_result.json` | 1759 | 2026-11-07 19:24 | JSON object, 10 keys (candidate, n, guard_mse_q1_7, identity_mse_q1_7, model_mean_sq_err_8, identity_mean_sq_...) | generated |
| `runs_log.csv` | 13550 | 2026-11-07 19:23 | CSV, 51 rows x 9 columns (step, candidate, restarts, iters, train_sum_sq_err, val_mean_sq_err, val_mean_tv, val_ratio_to_identity, ...) | generated |
| `transitions_raw.csv` | 16280 | 2026-11-07 18:58 | CSV, 40 rows x 22 columns (fact, time_from, time_to, slice_index, gap_years, q0_0, q0_1, q0_2, ...) | generated |
| `validation_summary.json` | 2060 | 2026-11-07 19:23 | JSON object, 4 keys (default, tuned, baselines, chosen) | generated |

### `notes/cone-model/model/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `SPEC.md` | 91064 | 2026-11-08 15:27 | Cone model page: rebuild specification | current (page at SPEC version 10; predates THE-SPACE) |
| `index.html` | 30591 | 2026-11-08 15:25 | HTML page, title "Cone model" | current (page at SPEC version 10; predates THE-SPACE) |
| `model.js` | 43383 | 2026-11-08 15:23 | model.js: the mathematics of the cone model, ported from notes/cone-model/py/cone_model.py and notes/cone-model/py/wave_facet.py. | current (page at SPEC version 10; predates THE-SPACE) |
| `scene.js` | 23713 | 2026-11-08 15:24 | scene.js: the three-js layers. | current (page at SPEC version 10; predates THE-SPACE) |
| `state.js` | 5142 | 2026-11-08 15:25 | state.js: the one state object, its defaults and its persistence. | current (page at SPEC version 10; predates THE-SPACE) |
| `test.html` | 2613 | 2026-11-08 13:56 | HTML page, title "Cone model tests" | current (page at SPEC version 10; predates THE-SPACE) |
| `ui.js` | 37271 | 2026-11-08 15:25 | ui.js: controls, panel readouts, status line, import and export. | current (page at SPEC version 10; predates THE-SPACE) |

### `notes/cone-model/model/tests/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `checks.js` | 19008 | 2026-11-08 15:25 | notes/cone-model/model/tests/checks.js: every check notes/cone-model/model/test.html runs, as one function so that it can also run outside a browser. | current (page at SPEC version 10; predates THE-SPACE) |
| `gen_vectors.py` | 18687 | 2026-11-08 15:25 | Write notes/cone-model/model/tests/vectors.json: reference values from notes/cone-model/py/cone_model.py and notes/cone-model/py/wave_facet.py for the page's notes/cone-model/model/model.js. | current (page at SPEC version 10; predates THE-SPACE) |
| `vectors.json` | 171401 | 2026-11-08 15:26 | JSON object, 19 keys (generated, cellMasses, wave, hamming, polar, arc, rayRule, ...) | current (page at SPEC version 10; predates THE-SPACE) |

### `notes/cone-model/py/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `EVALUATION-20261107.md` | 2189 | 2026-11-07 18:44 | Evaluation record, 2026-11-07 (agent-written). | superseded by notes/cone-model/ml_pipeline/RESULTS-20261107.md |
| `cone_model.py` | 32299 | 2026-11-08 15:22 | Cone model of a localized social system: the mathematics of notes/cone-model/FORMAL-MODEL.md as code. | current |
| `dynamics.py` | 14876 | 2026-11-08 20:28 | The law of motion of the cone model (notes/cone-model/PROOF-DYNAMICS.md). | current |
| `evaluate_operator.py` | 3127 | 2026-11-07 18:44 | Held-out evaluation of the octant operator on a density series. | history (produced EVALUATION-20261107.md) |
| `slice_wave.py` | 13889 | 2026-11-08 15:07 | Expression waves on the inspected slice (SPEC "Version 7", as revised the same day). | current |
| `test_asymptote.py` | 7757 | 2026-11-08 15:18 | Numerical checks for FORMAL-MODEL §12: reality's levels share an asymptotic surface with the ordinal space. | current |
| `test_cone_model.py` | 35684 | 2026-11-08 15:23 | Tests of the theorems in notes/cone-model/FORMAL-MODEL.md, run with: python3 -I -m unittest -v test_cone_model Agent-written 2026-11-07; the version 3 classes (Theorems 10.2, 10.5, 10.... | current |
| `test_dynamics.py` | 12824 | 2026-11-08 20:28 | Checks for notes/cone-model/PROOF-DYNAMICS.md. | current |
| `test_plane.py` | 9486 | 2026-11-08 17:44 | Checks for notes/cone-model/PROOF-HORIZONTAL-PLANE.md. | current |
| `test_slice_wave.py` | 6579 | 2026-11-08 15:07 | Tests of the expression waves (SPEC "Version 7", revised; the accord and direction readout of "Version 8"). | current |
| `test_space.py` | 6784 | 2026-11-08 16:39 | Checks for notes/cone-model/THE-SPACE.md (its docstring still says model version 7; fix is OW-28). | current |
| `test_wave_facet.py` | 4494 | 2026-11-07 20:10 | Tests of the wave facet (notes/cone-model/FORMAL-MODEL.md section 6C). | current |
| `wave_facet.py` | 6085 | 2026-11-07 18:52 | The wave facet: a unitary walk of complex amplitudes on the eight octant cells (notes/cone-model/FORMAL-MODEL.md section 6C). | current |

### `notes/cone-model/survey-20261108/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `BRIEF.md` | 5273 | 2026-11-08 15:41 | Survey brief: is the cone model sound? | current (research record) |
| `S1-causal-order-conformal.md` | 26395 | 2026-11-08 15:51 | S1: causal order and conformal geometry, checked against the literature | current (research record) |
| `S2-ml-cones-hyperbolic.md` | 31066 | 2026-11-08 15:50 | S2: cones and hyperbolic geometry for hierarchies, entailment and partial orders in machine learning | current (research record) |
| `S3-ordinal-measurement.md` | 20879 | 2026-11-08 15:49 | S3. | current (research record) |
| `S4-social-ontology-deontic.md` | 28334 | 2026-11-08 15:49 | S4. | current (research record) |
| `S5-waves-dynamics.md` | 33483 | 2026-11-08 15:49 | S5. | current (research record) |
| `S6-red-team.md` | 35706 | 2026-11-08 15:48 | S6, red team: is the cone model coherent, and are its physics and geometry imports earned? | current (research record) |
| `SYNTHESIS.md` | 8693 | 2026-11-08 16:13 | Survey synthesis: is the cone model sound? | current (research record) |

### `notes/cone-model/survey-20261108/pass2-standing/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `BRIEF.md` | 4095 | 2026-11-08 16:17 | Research pass 2 brief: what decides a fact's standing? | current (research record) |
| `P1-pedigree-vs-content.md` | 25535 | 2026-11-08 16:23 | P1. | current (research record) |
| `P2-supervenience.md` | 23977 | 2026-11-08 16:22 | P2: does normative standing supervene on descriptive position? | current (research record) |
| `P3-formal-models.md` | 21037 | 2026-11-08 16:23 | P3. | current (research record) |
| `SYNTHESIS.md` | 5126 | 2026-11-08 16:24 | Pass 2 synthesis: what decides a fact's standing? | current (research record) |

### `notes/cone-model/survey-20261108/pass3-primitives/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `BRIEF.md` | 5224 | 2026-11-08 16:53 | Research pass 3 brief: the right primitives, generalized beyond the social (agent-written, 2026-11-08) | current (research record) |
| `Q1-constitutive-pole.md` | 32902 | 2026-11-08 17:01 | Q1: the constitutive pole in philosophy of science and epistemology | current (research record) |
| `Q2-material-pole.md` | 28825 | 2026-11-08 17:00 | Q2: the material pole | current (research record) |
| `Q3-axis-independence.md` | 37826 | 2026-11-08 17:01 | Q3: are the three primitives independent once "constitutive" means unfalsifiable, fundamental and self-evident? | current (research record) |
| `Q4-cosmic-constitutive.md` | 34277 | 2026-11-08 17:00 | Q4: what is constitutive in the cosmos, and how physics itself grades it | current (research record) |
| `Q5-red-team-primitives.md` | 28566 | 2026-11-08 17:00 | Q5: red team on the vertical axis, and candidate primitive sets | current (research record) |
| `SYNTHESIS.md` | 8782 | 2026-11-08 17:03 | Pass 3 synthesis: the right primitives, generalized | current (research record) |

### `notes/cone-model/survey-20261108/pass4-horizontal/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `BRIEF.md` | 3744 | 2026-11-08 17:08 | Research pass 4 brief: the two horizontal axes (agent-written, 2026-11-08) | current (research record) |
| `H1-candidates.md` | 30883 | 2026-11-08 17:17 | H1: candidate pairs of horizontal axes | current (research record) |
| `H2-red-team.md` | 29057 | 2026-11-08 17:15 | H2: red team on the two horizontal axes | current (research record) |
| `SYNTHESIS.md` | 5119 | 2026-11-08 17:17 | Pass 4 synthesis: the horizontal plane | current (research record) |

### `notes/cone-model/survey-20261108/pass5-dynamics/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `BRIEF.md` | 3986 | 2026-11-08 17:56 | Research pass 5 brief: the rules of motion (agent-written, 2026-11-08) | current (research record) |
| `D1-free-energy-flows.md` | 29701 | 2026-11-08 18:07 | D1: free-energy flows on a Markov-blanket partition, and the law of motion they give the compass | current (research record) |
| `D2-spectral-cells-cycles.md` | 31594 | 2026-11-08 18:08 | D2: spectral cells, cycles and phase in a Markov dynamics on the cone | current (research record) |
| `D3-finite-speed-waves.md` | 37646 | 2026-11-08 18:08 | D3. | current (research record) |
| `D4-movement-cycles.md` | 37593 | 2026-11-08 18:07 | D4: Movement cycles. | current (research record) |

### `notes/cone-model/survey-20261108/pass6-background/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `B1-why-2020.md` | 41456 | 2026-11-08 20:26 | B1: why 2020 was bigger and lasted longer, and which reasons are about the country's background state | current (research record) |
| `B2-background-series.md` | 23700 | 2026-11-08 20:20 | B2: public weekly series for the background state, 2012-2025 | current (research record) |
| `BRIEF.md` | 2334 | 2026-11-08 20:11 | Research pass 6 brief: the missing background variable (agent-written 2026-11-08) | current (research record) |

### `notes/cone-model/tension-test/ml_pipeline/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `.gitignore` | 5 | 2026-11-08 20:33 | gitignore: raw/ | current |
| `01_tension.py` | 8014 | 2026-11-08 20:33 | The tension test (contract ../../ml_pipeline/CONTRACT-TENSION-DRAFT.md, Gate A approved 2026-11-08). | current |
| `02_law.py` | 5038 | 2026-11-08 20:38 | The law with and without tension, scored on the event study's validation episodes. | current |
| `03_law_norm.py` | 4261 | 2026-11-08 20:58 | The law with normalized tension (Billy, 2026-11-08: "You can just normalize tension"). | current |
| `03b_law_norm_parts.py` | 1974 | 2026-11-08 20:58 | Variant (post hoc, labelled): normalize each part of tension on training weeks, as the correlation test built it. | current |
| `PIPELINE.md` | 7757 | 2026-11-08 20:58 | ML pipeline: does tension predict how long a surge lasts? | current (run record) |
| `data_profile.json` | 4171 | 2026-11-08 20:33 | JSON object, 14 keys (schema_version, created, shape, target, columns, duplicates, constant_columns, ...) | generated |
| `episode_predictors.csv` | 10253 | 2026-11-08 20:34 | CSV, 31 rows x 14 columns (start, first_event, priming, load_claims, load_epu, load_vix, tension_claims, tension_epu, ...) | generated |
| `guard.py` | 22487 | 2026-11-08 20:33 | Runtime guard for the ml-pipeline skill: a leakage-safe split and a single-use test set. | current (ml-pipeline skill guard copy) |
| `law_norm_parts_val.json` | 725 | 2026-11-08 20:58 | JSON object, 4 keys (note, load_train_sd, directed, undirected) | generated |
| `law_norm_val.json` | 1632 | 2026-11-08 20:58 | JSON object, 6 keys (K_train_mean_raw_tension, raw_tension_at_floyd, raw_tension_max, persistence_ratio, law...) | generated |
| `law_tension_val.json` | 2740 | 2026-11-08 20:39 | JSON object, 6 keys (validation_episodes, persistence_ratio, law_directed, law_directed_tension, law_undirec...) | generated |
| `load_series.csv` | 30110 | 2026-11-08 20:38 | CSV, 783 rows x 3 columns (date, claims_index, load_per_week) | generated |
| `tension_results.json` | 8518 | 2026-11-08 20:34 | JSON object, 4 keys (dropped_no_rise, persistence, peak_control, warning) | generated |

### Grouped folders in `notes/cone-model/`

| Folder or pattern | Files | Total size | Latest modified (CST) | Status |
|---|---:|---:|---|---|
| `.DS_Store files` | 2 | 14.0 KB | 2026-11-08 14:36 | Finder metadata, not content |
| `notes/cone-model/dynamics-test/ml_pipeline/__pycache__/` | 3 | 69.1 KB | 2026-11-08 19:47 | generated (Python bytecode) |
| `notes/cone-model/dynamics-test/ml_pipeline/figures/*.png` | 12 | 757.0 KB | 2026-11-08 19:40 | generated (EDA and evaluation figures listed in notes/cone-model/dynamics-test/ml_pipeline/PIPELINE.md) |
| `notes/cone-model/dynamics-test/ml_pipeline/raw/` | 8 | 211.6 MB | 2026-11-08 18:47 | raw data (downloaded sources, not tracked) |
| `notes/cone-model/dynamics-test/ml_pipeline/split_*.pkl` | 3 | 48.8 KB | 2026-11-08 18:48 | generated (frozen train/validation/holdout split frames) |
| `notes/cone-model/event-study/ml_pipeline/__pycache__/` | 2 | 56.8 KB | 2026-11-08 20:00 | generated (Python bytecode) |
| `notes/cone-model/event-study/ml_pipeline/figures/*.png` | 9 | 550.2 KB | 2026-11-08 20:05 | generated (EDA and evaluation figures listed in notes/cone-model/dynamics-test/ml_pipeline/PIPELINE.md) |
| `notes/cone-model/event-study/ml_pipeline/raw/` | 8 | 216.7 KB | 2026-11-08 19:46 | raw data (downloaded sources, not tracked) |
| `notes/cone-model/event-study/ml_pipeline/split_*.pkl` | 3 | 25.5 KB | 2026-11-08 19:47 | generated (frozen train/validation/holdout split frames) |
| `notes/cone-model/ml_pipeline/figures/*.png` | 12 | 384.4 KB | 2026-11-07 19:24 | generated (EDA and evaluation figures listed in notes/cone-model/dynamics-test/ml_pipeline/PIPELINE.md) |
| `notes/cone-model/ml_pipeline/split_*.pkl` | 3 | 13.7 KB | 2026-11-07 19:07 | generated (frozen train/validation/holdout split frames) |
| `notes/cone-model/py/__pycache__/` | 1 | 28.5 KB | 2026-11-08 20:38 | generated (Python bytecode) |
| `notes/cone-model/screenshots-20261108/` | 21 | 1.3 MB | 2026-11-08 17:50 | raw data (browser screenshots of every view shown to Billy on 2026-11-08) |
| `notes/cone-model/generalization/ml_pipeline/__pycache__/` | 2 | 41.4 KB | 2026-11-08 21:55 | generated (Python bytecode, written by the generalization runs) |
| `notes/cone-model/tension-test/ml_pipeline/__pycache__/` | 4 | 73.3 KB | 2026-11-08 21:54 | generated (Python bytecode; one file written by the generalization run, 21:54) |
| `notes/cone-model/tension-test/ml_pipeline/figures/*.png` | 7 | 233.6 KB | 2026-11-08 20:38 | generated (EDA and evaluation figures listed in notes/cone-model/dynamics-test/ml_pipeline/PIPELINE.md) |
| `notes/cone-model/tension-test/ml_pipeline/raw/` | 3 | 473.5 KB | 2026-11-08 20:33 | raw data (downloaded sources, not tracked) |

## `notes/reconciliation-20261107/` (5 files, 73.4 KB)

### `notes/reconciliation-20261107/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `CONFLICTS.md` | 7840 | 2026-11-07 20:33 | Conflicts and overlaps between the cone model and Obelisk | history (preliminary, 2026-11-07; C2 and C3 decided in DECISIONS.md) |
| `CROSSWALK.md` | 14603 | 2026-11-07 20:32 | Crosswalk: the cube and cone model (2026-11-07) against Obelisk | history (version 2 of 2026-11-07, against obelisk-research-preview; the zip crosswalk is notes/ontology-handoff-20261107/obelisk-theory-reconciliation/CROSSWALK.md) |
| `DECISIONS.md` | 20890 | 2026-11-08 21:01 | Decisions in the reconciliation, Billy's words verbatim (headings agent-written) | current (Billy's rulings, verbatim) |
| `INVENTORY-obelisk-research-preview.md` | 9853 | 2026-11-07 20:28 | Inventory: obelisk-research-preview (read-only, 2026-11-07) | current |
| `OBELISK-LOCAL-SOURCES.md` | 21976 | 2026-11-07 20:31 | Obelisk: local descriptions of the model (read-only crosswalk report) | current |

## `notes/ontology-handoff-20261107/` (55 files, 586.7 KB)

### `notes/ontology-handoff-20261107/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `DYNAMICS-PRINCIPLES-SYNTHESIS-20261108.md` | 10726 | 2026-11-08 20:04 | Euler-Lagrange, far from equilibrium, teleodynamics: synthesis of the research pass (2026-11-08, agent-written) | current |
| `HANDOFF-CAPSULE-20261107.md` | 64985 | 2026-11-08 22:08 | Handoff capsule: the three-axis ontology and the cone model, 2026-11-07 | current |
| `IDEA-deacon-dynamics.md` | 5228 | 2026-11-08 20:04 | Idea: Deacon's homeodynamics, morphodynamics and teleodynamics, applied to the law of motion | current |
| `IDEA-euclidean-core-hyperbolic-space.md` | 2080 | 2026-11-07 20:25 | Idea: marrying a Euclidean core cone with hyperbolic space (2026-11-07, agent-written) | current |
| `IDEA-far-from-equilibrium.md` | 7206 | 2026-11-08 20:04 | Idea: Schrödinger's far-from-equilibrium conjecture, applied | current |
| `IDEA-hoffman-deacon-levin.md` | 5190 | 2026-11-08 17:46 | Idea: what Hoffman, Deacon and Levin would say about the cone model | current |
| `IDEA-lattice-chiral-reading.md` | 3444 | 2026-11-08 19:25 | Idea: the lattice-chiral reading (Witten, arXiv 2611.05051) | current |
| `IDEA-light-cone-reading.md` | 1968 | 2026-11-07 20:14 | Idea, unexamined: the cone as a light cone (2026-11-07, agent-written) | current |
| `IDEA-novelty-and-papers.md` | 5486 | 2026-11-08 22:08 | Novelty of the model, and how it would become papers | current |
| `IDEA-starred-repos-for-the-model.md` | 5615 | 2026-11-08 19:41 | Billy's starred GitHub repositories: the ones to consider applying to the model | current |
| `IDEA-test-cases.md` | 4872 | 2026-11-08 20:23 | Test cases beyond Black Lives Matter: pairs, transfers, polarity, and agentless systems | current |
| `IDEA-tilted-cuts-dandelin.md` | 1994 | 2026-11-07 20:22 | Idea, unexamined: tilted cuts of the cone and Dandelin spheres (2026-11-07, agent-written) | current |
| `INTERVENTION-20261108.md` | 5749 | 2026-11-08 21:39 | Intervention in the model session, 2026-11-08, 21:08 CST | history (the one message sent, 21:08 CST) |
| `MEMORY-SYNTHESIS-20261108.md` | 21829 | 2026-11-08 21:02 | Memory across moments: synthesis of the research pass (2026-11-08, agent-written) | current |
| `NOTE-on-prior-thread.md` | 8787 | 2026-11-08 17:46 | Note on the prior thread (2026-10-31 to 2026-11-01) | current (its axis crosswalk overtaken by THE-SPACE v8, capsule §10 update 2) |
| `PROMPT-FOR-NEXT-SESSION.md` | 859 | 2026-11-07 20:11 | The prompt Billy sends to the next session (agent-written draft, 2026-11-07) | history (sent 2026-11-07; started the Three-axis session) |
| `RECONCILIATION-PROTOCOL.md` | 5370 | 2026-11-07 20:08 | Protocol for reconciling the cube/cone model with Billy's prior model repository | current |
| `RECONCILIATION-TWO-CLOCKS-20261108.md` | 9699 | 2026-11-08 20:09 | The cone's speed limit and the law's: one space, two parameters, reconciled | current |
| `RULINGS-20261107-this-thread.md` | 19294 | 2026-11-08 22:29 | Billy's rulings in the Raphael Rooms session, 2026-11-07, verbatim (agent-written headings only) | current (corrected readings appended 22:29 after the verification) |
| `SOURCE-prior-thread-20261031-to-1101.md` | 67543 | 2026-11-08 13:41 | Source: Billy's earlier thread with another model, 2026-10-31 to 2026-11-01 | raw data (Billy's paste, verbatim) |
| `notes/ontology-handoff-20261107/START-HERE.md` | 9389 | 2026-11-08 21:43 | Start here: the three-axis ontology, the cone model, and what comes next | current |
| `inventory-cone-model.md` | 13164 | 2026-11-08 15:58 | Inventory: /Users/wrm/Developer/billy/notes/cone-model/ (read-only, 2026-11-07) | superseded by handoffs/obelisk-handoff-20261108/INVENTORY.md (describes version 2) |
| `inventory-ontology-cube.md` | 9367 | 2026-11-07 20:11 | Inventory: notes/ontology-cube/ (read-only, 2026-11-07) | superseded by handoffs/obelisk-handoff-20261108/INVENTORY.md |

### `notes/ontology-handoff-20261107/memory-check/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `MEMORY-CHECK-20261108.md` | 3107 | 2026-11-08 15:13 | Memory check on the BLM record, 2026-11-08 (agent-written) | current |
| `persistence.py` | 3868 | 2026-11-08 15:07 | Descriptive memory check on the BLM record, development rows only (time_to <= 2021-01-01, the pipeline's first part). | current |

### `notes/ontology-handoff-20261107/obelisk-theory-reconciliation/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `CROSSWALK.md` | 22790 | 2026-11-08 20:56 | Crosswalk: `obelisk-theory` against the model as it stands (reference) | current |
| `INVENTORY-LEAN.md` | 20029 | 2026-11-08 20:45 | Inventory: the Obelisk Lean development, read against THE-SPACE version 8 | current |
| `INVENTORY-REPOSITORY.md` | 10288 | 2026-11-08 20:38 | Inventory: Billy's `obelisk-theory` repository (zip of 2026-11-08) | current |
| `INVENTORY-RUNS-RESEARCH.md` | 20043 | 2026-11-08 20:46 | Inventory: Obelisk's run records, research reviews, design and software | current |
| `notes/ontology-handoff-20261107/obelisk-theory-reconciliation/README.md` | 1542 | 2026-11-08 20:46 | Obelisk-theory reconciliation (2026-11-08) | current (carries claims V3 corrected; see the package's CROSSWALK-TO-OBELISK) |
| `dictionary_check.py` | 2301 | 2026-11-08 20:38 | Check the dictionary between Obelisk's Euclidean pairing from A and THE-SPACE's Minkowski form. | current |

### `notes/ontology-handoff-20261107/playground-handover-notes/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `ontology-cube-built.md` | 11730 | 2026-11-07 20:11 | Ontology cube playground: built 2026-11-07 (agent-written) | history (copies of the playground handover notes) |
| `rigorous-spec-handover.md` | 3588 | 2026-11-07 20:11 | Hand-over: the "rigorous geometric-scientific visualization" spec for the playground cube page (2026-11-07 ~18:00, agent-written, from the session that built the page) | history (copies of the playground handover notes) |
| `rigorous-spec-patch-cube.py` | 7525 | 2026-11-07 20:11 | 'use strict'; | history (copies of the playground handover notes) |
| `rigorous-spec-series-operator-block.js` | 26304 | 2026-11-07 20:11 | time series: a fact's standing as a density over the cube ---------- | history (copies of the playground handover notes) |

### `notes/ontology-handoff-20261107/research-reports/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `A-legal-hierarchy.md` | 5934 | 2026-11-07 20:08 | A. | current |
| `B-branching-math.md` | 5468 | 2026-11-07 20:08 | B. | current |
| `C-entropy-information.md` | 5510 | 2026-11-07 20:08 | C. | current |
| `D-adversarial-cone.md` | 5663 | 2026-11-07 20:08 | D. | current |
| `E-arxiv-law-and-institutions.md` | 6517 | 2026-11-07 20:08 | E. | current |
| `F-arxiv-branching-entropy.md` | 6343 | 2026-11-07 20:08 | F. | current |
| `G-emergentmind-for-horn.md` | 7012 | 2026-11-07 20:08 | G. | current |
| `H-emergentmind-against-horn.md` | 6955 | 2026-11-07 20:08 | Emergent Mind pass: the case against the horn | current |
| `I-memory-cell-biology.md` | 9498 | 2026-11-08 15:08 | I. | current |
| `J-memory-institutions.md` | 9176 | 2026-11-08 15:11 | J. | current |
| `K-memory-ocean-atmosphere.md` | 10125 | 2026-11-08 15:07 | K. | current |
| `L-memory-mathematics.md` | 12335 | 2026-11-08 15:10 | L. | current |
| `M-waves-hyperbolic-memory.md` | 12294 | 2026-11-08 15:58 | M. | current |
| `N-emergentmind-memory-crosscut.md` | 11946 | 2026-11-08 15:13 | N. | current |
| `O-euler-lagrange.md` | 11224 | 2026-11-08 20:01 | O. | current |
| `P-far-from-equilibrium.md` | 12004 | 2026-11-08 20:00 | P. | current |
| `Q-teleodynamics-formal.md` | 11923 | 2026-11-08 20:02 | Q. | current |
| `R-red-team-principles.md` | 12165 | 2026-11-08 20:01 | R. | current |
| `notes/ontology-handoff-20261107/research-reports/README.md` | 6178 | 2026-11-08 20:04 | Research reports behind the cone verdict (2026-11-07, agent-written) | current |
| `S-emergentmind-principles-crosscut.md` | 9572 | 2026-11-08 19:57 | S. | current |

## `notes/ontology-cube/` (28 files, 361.9 KB)

### `notes/ontology-cube/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `BLM-DYNAMICS-RESEARCH.md` | 33168 | 2026-11-07 16:52 | Modelling the dynamics of Black Lives Matter in the ontology cube | history (playground record, 2026-11-07) |
| `FORMAL-FOUNDATIONS-PASS-2.md` | 34928 | 2026-11-07 17:27 | Formal foundations, pass 2: metrics for x, measurements for z, and the proof that y saturates at the reference pole | history (playground record, 2026-11-07) |
| `notes/ontology-cube/README.md` | 8443 | 2026-11-07 18:13 | Ontology cube | current (contradicts code on presets and grids; capsule §6 item 14) |
| `RULINGS-cone-20261107.md` | 1374 | 2026-11-07 17:53 | Rulings on the cone, 2026-11-07 (Billy's words, verbatim; headings agent-written) | history (playground record, 2026-11-07) |
| `cube.html` | 89474 | 2026-11-07 18:13 | HTML page, title "Ontology Cube" | current (Billy's playground page, port 8931; old axes) |

### `notes/ontology-cube/layouts/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `DENSITY-MODEL.md` | 4791 | 2026-11-07 18:00 | The density model: why clouds, and the rules behind `blm-density.json` | history (playground record, 2026-11-07) |
| `blm-2013.json` | 527 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-2014.json` | 936 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-2016.json` | 934 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-2018.json` | 937 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-2020-06.json` | 1337 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-2020-09.json` | 1337 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-2021.json` | 1506 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-2023.json` | 1509 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-2025.json` | 1514 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-coordinates.csv` | 3001 | 2026-11-07 16:51 | CSV, 47 rows x 7 columns (fact, label, colour, time, x, y, z) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-density.json` | 14135 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, series) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-series.json` | 3838 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, series) | generated (by make_layouts.py / make_density.py; old axes) |
| `blm-trajectories.json` | 12602 | 2026-11-07 17:55 | JSON object, 4 keys (v, range, settings, objects) | generated (by make_layouts.py / make_density.py; old axes) |
| `make_density.py` | 8399 | 2026-11-07 17:55 | Black Lives Matter as densities over the ontology cube. | history (old axes) |
| `make_layouts.py` | 3285 | 2026-11-07 17:55 | Turn a table of fact coordinates over time into notes/ontology-cube/cube.html layouts. | history (old axes) |

### `notes/ontology-cube/research/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `01-axis-measures.md` | 17194 | 2026-11-07 16:44 | Strand 1: measures for the three axes: research notes, 2026-11-07 (agent-written) | history (playground research pass, 2026-11-07) |
| `02-sociophysics-models.md` | 19074 | 2026-11-07 16:48 | Strand 2: formal models of social dynamics ('social physics'): research notes, 2026-11-07 (agent-written) | history (playground research pass, 2026-11-07) |
| `03-blm-evidence.md` | 26414 | 2026-11-07 16:50 | Strand 3: the Black Lives Matter movement, 2013 to 2025: evidence base, 2026-11-07 (agent-written) | history (playground research pass, 2026-11-07) |
| `04-movement-and-norm-theory.md` | 17720 | 2026-11-07 16:43 | Strand 4: social movement theory and norm change as standing-dynamics: research notes, 2026-11-07 (agent-written) | history (playground research pass, 2026-11-07) |
| `05-metrics-on-worlds-for-x.md` | 20639 | 2026-11-07 17:13 | Strand 5: provable metrics on worlds for x (degree of necessity): research notes, 2026-11-07 (agent-written) | history (playground research pass, 2026-11-07) |
| `06-measuring-z-beyond-headcounts.md` | 21330 | 2026-11-07 17:09 | Strand 6: provable measurements for z (irreducible plurality) beyond head counts: research notes, 2026-11-07 (agent-written) | history (playground research pass, 2026-11-07) |
| `07-goal-directed-systems-and-y.md` | 20289 | 2026-11-07 17:24 | Strand 7: goal-directed systems and the saturation of y at pure status facts: research notes, 2026-11-07 (agent-written) | history (playground research pass, 2026-11-07) |

## External inputs (read, never edited)

| Input | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `/Users/wrm/Downloads/obelisk-theory-main.zip` | 202258991 (192.9 MiB) | 2026-11-08 20:29 | Billy's `obelisk-theory` repository; its current-state file is dated 2026-11-07. Read as text; extracted read-only only into session scratch folders; nothing run. Inventoried in `notes/ontology-handoff-20261107/obelisk-theory-reconciliation/`; corrected reading in `handoffs/obelisk-handoff-20261108/CROSSWALK-TO-OBELISK.md`. No checksum is recorded for it; its size is the check. | raw data |
| `/Users/wrm/Developer/obelisk-research-preview/` | 244 KB on disk, 8 files outside `.git` | 2026-11-07 20:26 | Git clone of the public obelisk-research-preview, HEAD `e390e9a160c8f98e99378d859fc0777cb8f0ad7b` (2026-10-30). Inventoried in `notes/reconciliation-20261107/INVENTORY-obelisk-research-preview.md`. | raw data |
| `/Users/wrm/Developer/boyd-jeff/.venv/bin/python` | | | Python 3.13 with pandas, numpy and matplotlib; the interpreter the pipelines used | tool |
| github.com/WILLxORxBILLY/Obelisk_real | 17 GB, as the zip records it | unknown | Billy's private repository. The zip records it as a raw archive of 176,178 recovered records, with two branches of the restored Obelisk git repository pushed to it; the zip gives no date for the push. Since 2026-11-06 that repository lives in the folder `~/Developer/obelisk` on the machine the zip came from; there is no such folder on this Mac and "backup only" an open owner question. Not on this Mac; a clone failed on 2026-11-07 (no `gh`; GitHub refused this Mac's SSH key). Whether it holds anything the model needs is Billy's question (OPEN-ITEMS D-4). | not read |

## `handoffs/obelisk-handoff-20261108/` (the package)

The package's text files were rewritten from about 22:35 CST; their sizes and times are recorded by the final checksums (`handoffs/obelisk-handoff-20261108/CHECKSUMS.sha256`), which the coordinating session writes after the rewrite, so they are not repeated here.

| File | What it is | Rewritten by |
|---|---|---|
| `START-HERE.md` | Entry point, reading order, rules, what is determined and open | this agent |
| `PROMPT.md` | The short message Billy may send, in his voice | this agent |
| `handoffs/obelisk-handoff-20261108/README.md` | Folder guide | this agent |
| `OPEN-ITEMS.md` | Open decisions in the order to ask; work items; research questions | this agent |
| `FIRST-ACTIONS.md` | The one order of first actions | this agent |
| `CROSSWALK-TO-OBELISK.md` | The relation to the zip, corrected against the zip | this agent |
| `FREEZE-20261108.md` | True times of the freeze, later writes, re-seal, verification and rewrite | this agent |
| `INVENTORY.md` | This file | this agent |
| `STATE-OF-THE-MODEL.md` | The model as it stands, every claim tagged | another agent, at the same time |
| `TIMELINE.md` | What happened when | another agent, at the same time |
| `RULINGS-ALL.md`, `rulings.csv` | Billy's words, verbatim, dated, sourced | another agent, at the same time |
| `VERIFICATION.md` | What is determined and how it was checked | the coordinating session, after the rewrite |
| `CHECKSUMS.sha256` | The recorded state of the four folders and the package | the coordinating session, after the rewrite |
| `check_package.py` | The read-only check (rewritten 22:31 CST after V4's audit; changed again at 23:04 and after the fifth check, see `FREEZE-20261108.md`) | the coordinating session |
| `path-exceptions.tsv` | Paths quoted verbatim in the package that cannot resolve on this Mac, each with its reason; the checker prints every one | the coordinating session |
| `tools/` | Scripts that rebuild `RULINGS-ALL.md`, `rulings.csv` and `TIMELINE.md` from the transcripts (`tools/build.py`); `tools/old-notes-based/` keeps the earlier builder | another agent; corrected by the coordinating session after the fifth check |

### `handoffs/obelisk-handoff-20261108/verification/`

| File | Size | Modified (CST) | What it is | Status |
|---|---:|---|---|---|
| `V1-billys-words.md` | 22208 | 2026-11-08 22:26 | V1: Billy's words in the package, checked against the raw transcripts | current (read-only record) |
| `V2-numbers-and-claims.md` | 28507 | 2026-11-08 22:25 | V2: numbers and claims, checked against their sources | current (read-only record) |
| `V3-obelisk-claims.md` | 24644 | 2026-11-08 22:28 | V3: the package's claims about the zip, checked against the zip | current (read-only record) |
| `V4-adversarial-and-checker.md` | 21130 | 2026-11-08 22:20 | V4: adversarial read and checker audit | current (read-only record) |
| `V5-recheck.md` | 27500 | 2026-11-08 23:29 | V5: a fresh agent's re-check of the rewritten package against V1 to V4, plus its own checks | current (read-only record) |
| `V6-fixes-check.md` | 20656 | 2026-11-08 23:51 | V6: a check of the fixes made after V5 | current (read-only record) |
| `package-as-verified-20261108-2235.tar.gz` | 159669 | 2026-11-08 22:29 | Snapshot of the package's 15 files and its tools folder as the four reports verified them (its name says 2235; its file time is 22:29) | history |

## Counts

- `notes/cone-model/`: 268 files, plus 12 Python bytecode files; `notes/reconciliation-20261107/`: 5; `notes/ontology-handoff-20261107/`: 55; `notes/ontology-cube/`: 28. Total 356 files in the four folders, not counting bytecode and Finder metadata.
- Written into the four folders after the 21:35 freeze: 20 files (the 15 of the Three-axis session; five in `notes/ontology-handoff-20261107/`), and 3 bytecode files.
- Package: 16 files and the `tools/` and `verification/` folders.
- External inputs: 4 (the zip, the preview clone, the interpreter, and `Obelisk_real`, not read). Of these, only the zip is in the checksum list.

## Not resolved here, and why

- Package file sizes and times are left to the final checksums, because three agents were writing package files at the same time as this inventory.
- Rows in the frozen model folders that describe files whose own text is stale (for example `notes/cone-model/FORMAL-MODEL.md` line 1, `notes/cone-model/README.md` line 3 and `notes/cone-model/py/test_space.py` line 1 naming version 7) are marked, not fixed: fixing them waits on Billy's word on the freeze (OPEN-ITEMS BG-7).
- Statuses are agent-assigned; whether a page is the model page is Billy's (OPEN-ITEMS D-21).
