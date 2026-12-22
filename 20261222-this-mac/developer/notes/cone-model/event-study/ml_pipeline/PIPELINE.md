# ML pipeline: the law of motion as an event study, 2012-2025

Started 2026-11-08 (agent-written). Contract: `../../ml_pipeline/CONTRACT-EVENT-STUDY-DRAFT.md`. Billy's words: "Yes, redesign" (2026-11-08), then "Approve Gate A" (2026-11-08) to the contract and its two data pulls. The earlier weekly-split run is `../../dynamics-test/ml_pipeline/` (closed after step 12, holdout untouched); its cleaning code and raw files are reused read-only.

Sources added 2026-11-08 into `raw/` (not tracked by git):
- `raw/wte2018/BLM_protests_2014.08.09-2015.08.09.tab` (139,601 bytes) and `codebook_protests.docx` (57,618 bytes), Harvard Dataverse doi:10.7910/DVN/L2GSK6 (Williamson, Trump & Einstein 2018), CC0 1.0.
- `raw/trends/blm_2012_2017.csv`, `raw/trends/counter_2012_2017.csv`: Google Trends via Supermetrics (GT, InterestOverTime, US, web), 2012-06-01 to 2017-05-31, with count and spot checks; plus copies of the four 2017-2025 files of the first run.

## Steps

- Gate A: approved 2026-11-08
  Billy, 2026-11-08, asked "Approve the event-study contract (Gate A) and its two data pulls?", answered: "Approve Gate A".

1. Data inspection: done 2026-11-08 (`01_eda.py`, `inspection.json`). 709 weeks, 2012-05-28 to 2025-12-22. Williamson-Trump-Einstein file: 780 protests, 2014-08-09 to 2015-08-09, all dates parse (matches the paper's count). Trends windows joined to the 2017-2021 scale on their overlaps (2012-2017 window: public attention x 0.267 and countermovement x 0.902 on 22 weeks; 2021-2025 window as in the first run). Missing shares: protest events 26% (no source 2015-08 to 2016-12 and before 2014-08), pro-police events 34% (CCC only from 2017), killings 4% (MPV from 2013).
2. EDA: done 2026-11-08. Figures as listed below. The 2012-2017 Trends window is scaled to its July 2016 peak, so the August 2014 Ferguson weeks read as 0 in public attention; protest counts carry that wave.
3. Define the prediction problem: done 2026-11-08 (the contract).
4. Data cleaning: done 2026-11-08. The first run's rules C1-C5 and M1-M2 (CCC and MPV) reused unchanged; Trends T1-T3 as in the first run; the 2014-15 file needed no rule (no missing dates).
5. Data engineering: done 2026-11-08 (`02_prep.py`, `episodes.csv`, `episodes_windows.csv`). Episodes by script from the chronology: 53 qualifying events (trigger types, established, at least one independent-chronology listing), merged when under two weeks apart, give 31 episodes. One row per episode with weeks -2 to +12 for four channels (public attention, countermovement searches, protest events, pro-police events). Full windows: attention 29, searches 29, protests 19, pro-police 15. 15 episodes start inside an earlier episode's 12-week window (2014 and 2020 clusters).
6. Split: done 2026-11-08. `guard.split` by episode start date: train 16 episodes (2012-02-26 to 2016-09-16), validation 10 (2017-07-15 to 2021-12-15), holdout 5 (2022-02-24 to 2025-07-21), fingerprint frozen.
7. Feature engineering: done 2026-11-08. None beyond the windows; the law's state comes from running its network through every earlier episode.
8. Preprocessing: done 2026-11-08. log(1 + x) only; nothing fitted.

## Gate B report (for Billy; agent-written 2026-11-08)

**What was found.**
- 31 episodes: 16 to train on, 10 to check, 5 held back.
- In training, protest counts jump in the week after the trigger and decay over months, and countermovement searches barely move on average.
- Pro-police street events exist only from 2017, so the countermovement lag can be learned in training from searches alone.

**One clarification of the contract, for Billy's approval with this gate.** The contract's strongest rival scales the average response to "the episode's first-week jump", which needs the trigger week itself. So every model predicts weeks +1 to +12 standing at the end of the trigger week, knowing the trigger and what that week looked like. The contract's other rule, using only what was known before, applies from there.

**Next (steps 9-12):**
- baselines: no response, and the average training response;
- the law: its declared network driven by the episode's events, with per-channel gains and one lag-scale fitted on training episodes;
- the law with its loop direction removed.

All are scored on the 10 validation episodes; the holdout waits for Gate C.

Model rationale:
- traits: episode-level regression, 31 episodes (16 train, 10 validation, 5 holdout), 4 channels x 12 scored weeks each, missing channels by period, heavy overlap of 2014 and 2020 windows
- baseline: no response (pre-episode level) and the average training response per channel scaled to the trigger week's jump
- candidates: the law of motion (declared excitable network with loop drive and countermovement, per-channel gains and one lag-scale fitted on training episodes) and the same law with the loop drive undirected
- ruled out: neural nets and any flexible curve model (16 training episodes); choosing episodes after seeing responses; any use of holdout episodes before the single final test
- metric: mean squared error over scored episode-weeks and channels as a ratio to no response (primary); sign tests across episodes on peak order (secondary), with episode counts reported
- Gate B: approved 2026-11-08
  Billy, 2026-11-08, asked "Approve Gate B, with models predicting weeks +1 to +12 from the end of the trigger week?", answered: "Go on!".
- Declared before scoring, 2026-11-08: a persistence reference (every scored week holds the trigger week's value) is reported beside the contract's baselines; the law is run with trigger events only (primary) and with the organisation finance and legal entries added as countermovement events (reported separately, as the contract says).
9. Baselines: done 2026-11-08 (`03_model.py`, `results_val.json`). Validation, 10 episodes, 4 channels x 12 weeks (480 cells), ratio to no response: persistence 0.594, average response 0.857. Pro-police events have no training episodes, so no model can learn them; every model's error there is that of its fallback.
10. Training: done 2026-11-08. The law's declared network, driven by all 53 qualifying events (and, in a reported variant, the established organisation finance and legal entries as countermovement events), event size and lag-scale by grid on training error, one gain per channel by least squares. First grid (size 4-12, lag-scale 0.5-4): directed 0.573, undirected 0.751, with organisation events 0.573 and 0.753.
11. Tuning: done 2026-11-08 (`03b_tune.py`, `results_val_tuned.json`). The directed optimum sat on the first grid's edge (size 4, lag-scale 4), so both versions were refitted on a wider grid (size 1-6, lag-scale 2-12) and the best training error over both grids chosen. Directed: size 4, lag-scale 12, training error 201.5 (from 236.1), validation 0.797, with a negative protest gain (-7.06). Undirected: the first grid's size 4, lag-scale 1 kept (training error 226.2), validation 0.751. The first-grid directed result (0.573) does not survive.
12. Evaluation: done 2026-11-08. Figure 12_validation_comparison. Selected versions: directed 0.797, undirected 0.751, persistence 0.594, average response 0.857. By the contract's letter the directed law beats its named rival (the average response) on validation; it beats neither persistence nor its undirected twin. Sign tests on validation episodes: protests peak after public attention in 6 of 10 (1 before, 3 same week); countermovement searches after attention in 4 (1 before, 5 same week); pro-police events after protests in 4 (4 before, 2 same week). In training episodes, countermovement searches peak after attention in 9 of 14 (3 before, 2 same week).

## Gate C report (for Billy; agent-written 2026-11-08)

**Found.**
- The law's loop direction does not earn its keep on validation. Tuned fairly, the undirected version is slightly better than the directed one, and "it stays where the trigger week put it" (persistence) beats both.
- The first, narrower grid gave the directed law a win (0.573 against persistence 0.594). It came from the grid's edge and is reported, not used.
- What does hold across episodes:
  - attention leads protests: 6 of 10 later, 1 earlier;
  - countermovement searches follow attention: 9 of 14 in training, 4 of 10 later and 1 earlier in validation.

  Those are the law's predicted orders, but a simpler model with no loop would predict them too, as long as it had the same lags.

**Decision.** The contract says the law is judged on the holdout only if it beats the average response on validation. By that letter it does (0.797 against 0.857), so the single holdout touch is due. The holdout is 5 episodes (2022-2025); the result will be reported with that size attached, against all baselines and the undirected twin. Nothing else needs these episodes.
- Gate C: approved 2026-11-08
  Billy, 2026-11-08, asked "Should I run the holdout test now (Gate C), or hold it?", answered: "Yes".
13. Error analysis: done 2026-11-08 (`04_eval.py errors`, `errors_val_by_episode.csv`, figure 13_errors_by_episode). Almost all of the directed law's gap to persistence on validation is the George Floyd episode (5.59 against 2.70 per cell). The law predicts the surge decays as activation fades; protest activity instead stayed about ten times higher, a permanent raised baseline (the ratchet), which the law places only in presupposition heights, not in activity levels. On most other episodes the law and persistence are within a few percent.
14. Final test: done 2026-11-08 (`04_eval.py final`, `holdout_result.json`), one touch through guard.final_test. 5 holdout episodes (2022-02-24 to 2025-07-21), 4 channels x 12 weeks (240 cells), ratio to no response: law directed 0.961 (the guard's logged number), law undirected 0.820, persistence 0.894, average response 1.015. Order checks across the 5 episodes: countermovement searches peak after public attention in 5 (0 before); pro-police events after protests in 4 (1 before); protests after attention in 2 (3 before).
15. Deployment: not requested.
16. Monitoring and retraining plan: written 2026-11-08. When new triggers enter the chronology, append them by the same script rule; refit only on episodes before a fresh cut and keep the newest episodes as a new holdout; watch the share of episodes whose activity does not return to its pre-episode level within 12 weeks (the ratchet), since it decides whether persistence keeps winning.

## Gate D report: what the event study says (agent-written 2026-11-08)

**Supported.**
- The countermovement follows: searches for "blue lives matter" and "back the blue" peak after public attention to "black lives matter":
  - training: 9 of 14 episodes (3 before);
  - validation: 4 of 10 (1 before);
  - holdout: 5 of 5.
- Pro-police street events follow protests in 4 of 5 holdout episodes.
- These are the law's countermovement link, and they hold on data the law never saw.

**Not supported.**
- The loop's direction: the undirected version beat the directed one on validation (0.751 against 0.797) and on the holdout (0.820 against 0.961).
- Beating persistence: the directed law never did, once tuned fairly.
- "Attention before protests": 6 of 10 in validation, but 2 of 5 in the holdout.

**By the contract's letter.** The directed law beats its named rival, the average response, on validation (0.797 against 0.857) and on the holdout (0.961 against 1.015). One of the three order signs fails in the holdout, so the contract's condition is not fully met. The honest reading is that the data back the countermovement lag and do not back the loop direction or the law's decay.

**What the data point to.** The largest miss is the permanent raised baseline after 2020. A revision would add the ratchet to activity, not only to heights. That revision would be a new model, and testing it needs new episodes the data have not shown yet.

**Sizes.** 16 training, 10 validation and 5 holdout episodes; all numbers carry those sizes.
- Gate D: wrap-up written 2026-11-08; awaiting Billy.

## Figures
- Figure 01_missingness.png: 4 of 7 columns have missing values; worst is counter at 33.9%.
- Figure 02_target_balance.png: output_next ranges 0 to 8.19 with median 3.53; a mean-predictor baseline is the number to beat.
- Figure 02_distributions.png: Histograms of 5 numeric features; 2 are strongly skewed (outer, counter), which matters for scaling and outliers.
- Figure 02_correlations.png: Strongest correlation with output_next: output (0.87); anything above 0.95 is a leakage suspect.
- Figure 02_temporal_coverage.png: week spans 2012-05-28 to 2025-12-22 over 164 months; a chronological split must hold out the latest period.
- Figure 02_channels_and_episodes.png: The five weekly channels, 2012-2025 (log scale), with the 31 episodes marked in gold and the train / validation / holdout cuts dotted. Protest counts exist only for 2014-08 to 2015-08 and from 2017; in the 2012-2017 Trends window 'black lives matter' is scaled to its July 2016 peak, so the August 2014 Ferguson weeks read as 0 there.
- Figure 04_episode_responses.png: Each line is one episode's response in one channel, as the change from its two pre-episode weeks (log scale); blue = training episodes (2012-2016), orange = validation (2017-2021), thick = their mean. Holdout episodes are not drawn. Training episodes have no pro-police event data and protest counts only for 2014-08 to 2015-08, so the countermovement's lag can be learned from searches only.
- Figure 12_validation_comparison.png: Validation error over 10 episodes (2017-2021), four channels, weeks +1 to +12, as a ratio to no response. Persistence 0.594 (dashed) is the best of all. Selected by training error over both grids, the directed law scores 0.797 and the undirected law 0.751; both beat the average response (0.857) but neither beats persistence. On the first, narrower grid the directed law scored 0.573, the only result below persistence, but its settings sat on the grid's edge and did not survive widening it.
- Figure 13_errors_by_episode.png: Validation error per episode for persistence and the two selected law versions. The directed law loses most to persistence on the episode starting 2020-05-25 (5.59 against 2.70) and gains most on 2020-09-23 (1.67 against 1.69).
- Step 14 final test: directed_law_ratio_to_no_response=0.9608 (touch 1, 2026-11-08)
