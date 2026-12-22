# ML pipeline: the law of motion on weekly BLM channels (dynamics run)

Started 2026-11-08 (agent-written). Lives in `cone-model/dynamics-test/ml_pipeline/` (moved there the same day so the pipeline guard checks this run's own files). A new run, separate from `../../ml_pipeline/PIPELINE.md` (the spent 2026-11-07 octant run, whose gates and overrides do not carry over). Contract: `../../ml_pipeline/CONTRACT-DYNAMICS-DRAFT.md` with its 2026-11-08 revision. Billy's words: "Approve Gate A" (2026-11-08), then "Yes, download and run" (2026-11-08) to the revision and the downloads. Python: `/Users/wrm/Developer/boyd-jeff/.venv/bin/python` (pandas, numpy, matplotlib; no openpyxl, so the workbook is read with a standard-library xlsx reader). No marimo on this machine; plain scripts write the same artifacts.

- Gate A: approved 2026-11-08
  Billy, 2026-11-08: "Approve Gate A" (to the contract), then "Yes, download and run" (to its revision and the downloads).

Order note: Gate A was approved on the contract before the data existed. Steps 1–2 run now on the downloaded data; if they show the contract cannot be met as written, the contract goes back to Billy.

Sources downloaded 2026-11-08 into `raw/` (not tracked by git):
- `raw/ccc/df_10808404.tab` (ccc_compiled_20172020, 36,596,016 bytes), `raw/ccc/df_10822959.tab` (ccc_compiled_20212024, 128,356,718 bytes), `raw/ccc/ccc-phase3-public.csv` (47,231,658 bytes), Harvard Dataverse, CC0 1.0.
- `raw/mpv/MPVDatasetDownload.xlsx` (9,670,571 bytes), Mapping Police Violence, private analysis only.
- Google Trends: the trends.google.com page answered "429 Too Many Requests"; a scripted request to Trends' own endpoints was refused by the session's safety check as bot-check circumvention and was not repeated. Billy, 2026-11-08: "You need to figure out a way to google trends data. Don’t just say oh well and move on". Obtained instead through the Supermetrics connector (data source GT, InterestOverTime, US, web), four queries, written verbatim to `raw/trends/` (blm_2017_2021.csv, blm_2021_2025.csv, counter_2017_2021.csv, counter_2021_2025.csv) with count and spot checks. "Black lives matter" is queried apart from the countermovement terms so its 2020 peak does not flatten them.
- Countermovement: kept in two forms, CCC events with right valence (2) whose claims mention police, blue lives, back the blue, law enforcement or first responders, and the Trends searches.

## Steps

1. Data inspection: done 2026-11-08 (`01_eda.py`, `inspection.json`). CCC: 275,151 events in 3 files, 2017-01-01 to 2026-05-31, all dates parse; valence 0/1/2 with 66 missing and 1 invalid (24); participant size missing for 63%; 158 exact duplicate rows across files (143 + 15 + 0). MPV: 16,639 rows of which 1,089 are entirely empty; 15,550 killings 2013-01-01 to 2026-08-18. Raw weekly counts: 470 weeks, 2017-01-02 to 2025-12-29. Profile traits: regression, 470 rows (small), has_datetime, no groups; no leakage suspects.
2. EDA: done 2026-11-08. Figures 01_missingness, 02_target_balance, 02_distributions, 02_correlations, 02_temporal_coverage, 02_channels_over_time, 02_lagged_correlations (training weeks only), 02_weekly_change_tails. Findings: (a) protest events step up about tenfold at the end of May 2020 and stay up, which coincides with a change of CCC phase in 2021, so part of it may be coverage; (b) weekly killings are flat (median 22) and do not mark triggers; (c) in training weeks the lead-lag correlations are weak (at most 0.15) but lean to positive lags; (d) weekly changes are heavy-tailed (kurtosis 22.9).
3. Define the prediction problem: done 2026-11-08 (the contract and its revision)
4. Data cleaning: done 2026-11-08 (`02_prep.py`, `prep_log.json`). Rules and counts: C1 exact duplicate rows dropped (72,181 to 72,038; 139,823 to 139,808; 63,147 unchanged); C2 valence outside {0,1,2} set to unknown (67 events, counted in neither channel); C3 movement events = claims match the declared pattern and valence 0 or 1 (37,264); C4 countermovement events = claims mention police, blue lives, back the blue, law enforcement or first responders and valence 2 (978); C5 participant size not used as a weight (missing for 63.6% of movement events), so the output channel counts events; M1 entirely empty MPV rows dropped (16,639 to 15,550); M2 no row has a name but no date. The patterns were written before the weekly counts were looked at.
5. Data engineering: done 2026-11-08. One row per week (Monday start), 2017-01-02 to 2025-12-22: channels input = log(1 + killings), output = log(1 + movement events), counter = log(1 + pro-police events), each with its next-week value as target; a ccc_phase marker (1 before 2021, 2 for 2021-2024, 3 from 2025). W1: last week dropped (470 to 469). Checks: weeks unique and increasing, no negative values. `weekly.csv`.
6. Train / validation / test split: done 2026-11-08. `guard.split(W, target='output_next', time_col='week')` with the contract's cut points: train 157 weeks (2017-01-02 to 2019-12-30), validation 104 (2020-01-06 to 2021-12-27), holdout 208 (2022-01-03 to 2025-12-22), fingerprint frozen. Figure 04_channels_after_cleaning: the 2020 jump and the raised level after it lie wholly outside training.
   Trends added the same day (rules T1-T5 in `prep_log.json`): empty Trends values are 0; Sunday weeks move to the following Monday; countermovement search = back the blue + blue lives matter; each query's two windows are joined by the median ratio over their overlap (public attention x 0.0435 on 51 weeks, coarse because the 2017-2021 window reports 2021 only as whole numbers 1-4; countermovement x 0.3846 on 53 weeks). Channels now: outer (public attention), input, output, counter (events), counter_search. The split was re-run and the holdout fingerprint re-frozen after adding the columns; the holdout had not been touched. Known limit: each Trends window is scaled to its own maximum, which falls in 2020 (validation), so one scale constant from validation weeks enters the training values of the two Trends channels; no week-to-week information does.
7. Feature engineering: done 2026-11-08. No engineered features: the law reads the channels' own past (its state is the network's activation and recovery), and the baselines read last week's values. Nothing is computed from validation or holdout weeks.
8. Preprocessing: done 2026-11-08. Only log(1 + x), which is stateless; no scaler, encoder or imputer is fitted. Each model's per-channel scale and offset are model parameters, fitted on training weeks only at step 10.
- Gate B: approved 2026-11-08
  Billy, 2026-11-08, asked "Approve Gate B: keep the 2017–19 training cut and drive the law with a dated event list?", answered: "Approve Gate B".
Event rule, declared 2026-11-08 before the chronology came back and before any model was scored. Billy, 2026-11-08: "you must be hypervigilant about capturing the facts of the movement." The full chronology is built in `../chronology/` by three strands that may not open this folder.
- E1, outside events (shock to the outer cell): national-scope entries of type trigger_killing, trigger_video_release or verdict_or_charging_decision, with status established, listed in at least two of the independent chronologies the strands checked. For a killing that became public through a later video, the shock date is the earlier of the video's release and the first national coverage recorded; otherwise the entry's date.
- E2, countermovement events (shock to the countermovement cell): entries of type org_finance or org_legal about any organisation using the movement's name, with status established or reported by two reliable outlets, plus countermovement entries of national scope with status established.
- E3, never shocks: entries with status alleged, disputed or refuted. They stay in the chronology as facts about what was claimed.
- E4, size: every shock has the same height h, with one h for each of E1 and E2, fitted on training weeks only. No event is sized by hand.
9. Baseline model: done 2026-11-08 (`03_model.py baselines`, `baselines_val.json`). Validation, 104 weeks, error summed over the five channels: stays-put 1.093 per week; self-exciting per-channel model (fitted on training weeks: next = mu + a*last + b*memory) 8.93 (8.2 times stays-put); training mean 13.0 (11.9 times). The self-exciting model wins only on killings (0.057 against 0.091). Lesson recorded before fitting the law: a model fitted on the quiet years reverts to them, so the law is scored as stays-put plus the weekly change it predicts.
Event lists drawn 2026-11-08 from `../chronology/` (586 sourced rows: triggers 413, organisation 71, outcomes 102), before any law was scored; built by script, not by hand.
- Reading of E1's "national-scope": the strands used `scope` for where an event happened (George Floyd's killing is "local (Minneapolis)"), so national reach is read from the chronology test (listed in at least two independent chronologies). Recorded as a reading of the declared rule, made after seeing the chronology and before any score.
- Primary list (`events.csv`): E1 9 events, all in 2020-2021 (Arbery, Taylor, Floyd killing and video, the Chauvin charges, the Brooks killing, the Chauvin verdict and sentence); none in training or holdout. E2 as declared: established organisation-finance and organisation-legal entries (including neutral ones such as filings, a grant fund and the FEC finding of no DNC receipts), plus national countermovement entries (none qualify; the countermovement entries are local).
- Sensitivity S1 (`events_s1.csv`), declared now, before scoring: E1 with at least one chronology listing. This adds Damond (2017) and Clark (2018) to training and Nichols, Wright, Keenan Anderson and the Hankison rulings to later years.
- Expected and stated in advance: with no training events under the primary list, the law cannot identify its gains on training weeks and reduces to stays-put.
10. Model training: done 2026-11-08 (`03_model.py law`, `law_val.json`, `law_val_s1.json`, logs `law_run_*.log`). The law's network keeps the declared parameters of PROOF-DYNAMICS; fitted on training weeks only: the two event heights (grid 4-12) and one gain per channel (least squares on weekly changes, set to 0 when the law's predicted change does not vary on training weeks). Forecasts use only events known by the end of the forecast week's predecessor.
11. Hyperparameter tuning: done 2026-11-08. Shock length {1, 2, 4} weeks, chosen on validation; event heights chosen on training error.
12. Model evaluation: done 2026-11-08. Figure 12_validation_comparison. Validation, 104 weeks, ratio to stays-put: primary event list, directed and undirected, all shock lengths: 1.000 (no training events, gains 0: the law equals stays-put, as stated in advance). Sensitivity list S1: directed 1.016 / 1.129 / 1.210 and undirected 1.006 / 1.658 / 1.119 (shock length 1 / 2 / 4 weeks). Self-exciting baseline 8.17. No version of the law beats stays-put on validation. Secondary, descriptive (`peak_order_val.json`): after the Floyd killing, the Ellison charges, the Brooks killing, the Chauvin verdict and sentence, pro-police street events peak 2-4 weeks after protest events, the direction the law predicts; countermovement searches and public attention peak in the same week as protests, so weekly data cannot separate the faster links. The windows around the Floyd cluster overlap, so these are not independent tests.

## Gate C report (for Billy; agent-written 2026-11-08)

**What was done.** The law and its undirected twin were fitted on 2017-2019 and scored on 2020-2021, with events drawn by a declared rule from a 586-row sourced chronology.

**What was found.** The test cannot judge the law on this split.
- Under the declared event list there are no qualifying events in the training years, so the law has nothing to learn from and equals stays-put.
- With a looser list there are two training events, and every version is slightly worse than stays-put.
- The one directional fact visible in the data agrees with the law: the countermovement's street events follow the movement's output by 2-4 weeks.

**Recommendation.** Do not spend the holdout on this. The model chosen on validation is the law under the primary list, which is exactly stays-put, so touching 2022-2025 would test stays-put and use up the last untouched data.

**A test that can judge the law.** An event study across every trigger in the chronology, 2012-2025 (72 killings, 29 video releases, 162 charging decisions and verdicts):
- the law's predicted response shape and order are fitted on the early events and scored on later ones, rolling forward;
- weekly protest counts before 2017 would need a second source.

This is a new contract and needs Gate A again.
- Gate C: not approved. Billy, 2026-11-08, asked "Keep the holdout untouched and redesign the test as an event study across 2012–2025?", answered: "Yes, redesign". This run stops after step 12. The holdout (2022-01-03 to 2025-12-22) was never loaded or scored; its frozen fingerprint stays in `.guard_state.json`.
13–16: not run (run closed by redesign)

## Gate B report (for Billy; agent-written 2026-11-08)

**What was done.** Five public sources were downloaded, read and cleaned into one row per week, 2017-01-02 to 2025-12-22 (469 weeks), with five channels: public attention, police killings, protest events, pro-police events and countermovement searches. The weeks were split by date as the contract says.

**What was found.**
- Protest events and public attention jump in the week of June 1, 2020 and protest events stay about ten times higher afterwards. Countermovement searches peak the same week, and pro-police events three weeks later.
- Police killings run flat at about 22 a week, so as a count they do not mark the triggers.
- In the training years (2017-2019) everything is quiet. Lead-lag correlations there are weak (at most 0.15), though they lean the way the law predicts.
- Weekly changes are heavy-tailed (kurtosis 22.9). That is why stays-put is hard to beat a week ahead, and the law predicts it.

**Decisions made, and why.**
- Participant size is not used as a weight, because it is missing for 64% of events.
- Countermovement is kept in two forms, events and searches.
- Google Trends came through Supermetrics after the Trends page refused.
- The holdout fingerprint was re-frozen after adding the Trends columns, before anything touched it.

**Two decisions that are Billy's.**
1. **Where the cut falls.** The contract trains on 2017-2019, which has no uprising in it, so 2020 lies wholly in validation. That is the strictest test, but a fitted law may never see the excitable regime it claims to describe. Keeping the contract is the honest default; moving the training cut to include mid-2020 would need Billy's words.
2. **What drives the law.** The law needs dated outside events. Proposed:
   - a list declared from the public chronology before any scoring (killings that drew national coverage, verdicts);
   - organisation scandals as separate countermovement events, dated from court and press records, not from the series.

   Weekly killings stay a channel but are not the trigger.

**What comes next (steps 9-12).**
- Baselines: stays-put, and a self-exciting (Hawkes) model per channel.
- The law: a directed excitable network with a countermovement cell, mapped to the five channels.
- The same law with the loop direction removed.
- Each is fitted on training weeks and compared on validation. The holdout is untouched until Gate C.

Model rationale:
- traits: regression on five weekly channels, 469 rows (small), has_datetime, no groups, heavy-tailed weekly changes (kurtosis 22.9), a level shift inside validation
- baseline: stays-put (last week's value per channel) and a univariate self-exciting (Hawkes) model per channel
- candidates: the law of motion (directed excitable network: cohesion, loop drive, countermovement inhibition, recovery; driven by a declared event list; per-channel linear readout), and the same law with the loop drive replaced by its undirected average
- ruled out: neural nets (469 rows); random split (temporal); any event chosen after looking at validation or holdout weeks; tuning on the holdout
- metric: mean squared error over the five channels one week ahead as a ratio to stays-put (primary); sign tests on the order of peaks after each declared event and on the countermovement's lag (secondary)


## Figures
- Figure 01_missingness.png: 3 of 8 columns have missing values; worst is counter_size_known at 67.4%.
- Figure 02_target_balance.png: output_events_next ranges 1 to 3.59e+03 with median 57; a mean-predictor baseline is the number to beat.
- Figure 02_distributions.png: Histograms of 6 numeric features; 5 are strongly skewed (output_events, output_size_known, output_events_size_missing, counter_events, counter_size_known), which matters for scaling and outliers.
- Figure 02_correlations.png: Strongest correlation with output_events_next: output_events (0.68); anything above 0.95 is a leakage suspect.
- Figure 02_temporal_coverage.png: week spans 2017-01-02 to 2025-12-29 over 108 months; a chronological split must hold out the latest period.
- Figure 02_channels_over_time.png: The three observed channels week by week. Protest events peak in the week of 2020-06-01 (3590 events); killings run at a steady 22 a week (median) with no comparable spike, so input is a trigger stream, not a wave; pro-police events total 975.
- Figure 02_weekly_change_tails.png: Weekly changes in protest activity: kurtosis 22.9 (3 for a normal curve). Most weeks barely move and a few jump, which is why stays-put is hard to beat at one-week horizons.
- Figure 02_lagged_correlations.png: Descriptive lead-lag on the training weeks only (2017-2019, 157 weeks; validation and holdout weeks are not looked at): killings-to-protests correlation peaks at lag 7 weeks, protests-to-pro-police at lag 8 weeks. The law predicts both peaks at positive lags; the formal test runs on held-out weeks only.
- Figure 04_channels_after_cleaning.png: The three channels after cleaning, on a log scale; protest events coloured by split (blue train 157 weeks, orange validation 104, grey holdout 208). Dotted lines mark where the protest data changes phase (2021, 2025). Median protest events per week: 6 in training, 208 in the second half of 2020, so the 2020 jump and its raised level lie wholly outside training.
- Figure 04_five_channels.png: All five weekly channels after cleaning (log scale); dotted lines mark the validation (2020-21) and holdout (2022-25) cuts. Peak weeks: public attention 2020-06-01, protest events 2020-06-01, pro-police events 2020-06-22, countermovement searches 2020-06-01. In training weeks public attention is near the floor (median 1.0 on the Trends scale), so the training years carry little signal for that channel.
- Figure 09_baselines.png: Baselines on the 104 validation weeks (2020-21). Stays-put: total error 1.093 per week. The self-exciting model fitted on the quiet 2017-19 weeks is 8.2 times worse, because it pulls every channel back toward pre-2020 levels; it beats stays-put only on police killings, which vary as noise around a steady mean. The training mean is 11.9 times worse.
- Figure 12_validation_comparison.png: Validation error over the five channels as a ratio to stays-put (1.0, black line), 104 weeks of 2020-21. Under the primary event list the law has no training events, its gains are not identifiable and it equals stays-put (1.000). Under the sensitivity list (two training events) the best directed version scores 1.016 and the best undirected 1.006: neither beats stays-put. The self-exciting baseline scores 8.2.
