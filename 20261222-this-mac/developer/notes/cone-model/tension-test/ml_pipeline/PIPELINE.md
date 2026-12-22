# ML pipeline: does tension predict how long a surge lasts? (exploratory)

Started 2026-11-08 (agent-written). Contract: `../../ml_pipeline/CONTRACT-TENSION-DRAFT.md`.
- Gate A: approved 2026-11-08
  Billy, 2026-11-08, asked "Should I approve-and-run this test (Gate A plus those three downloads), or hold it?", answered: "Approve Gate A".

Sources downloaded 2026-11-08 into `raw/fred/` (HTTP/2 failed; fetched over HTTP/1.1): ICSA.csv (56,238 bytes, weekly from 1967-01-07), USEPUINDXD.csv (266,761 bytes, daily from 1985-01-01), VIXCLS.csv (161,867 bytes, daily from 1990-01-02). Episodes and weekly channels are read from `../../event-study/ml_pipeline/` without change.

## Steps

1-2. Inspection and figures: done 2026-11-08 (`01_tension.py`, `episode_predictors.csv`, `tension_results.json`). Predictors and outcomes built exactly as the contract declares. Episodes with no measurable rise were dropped: 17 of 29 for public attention (searches barely moved), 4 of 19 for protest events.

**Results (exploratory; Spearman rank correlation, one-sided permutation p, 10,000 permutations).**
- **Protest persistence (15 episodes):**
  - tension (priming + jobless claims) +0.56 (p 0.018), without Floyd +0.51 (p 0.031);
  - priming alone +0.19 / +0.33;
  - claims alone +0.31 / +0.19;
  - tension with the VIX +0.37 / +0.41 (p 0.08 / 0.06);
  - uncertainty (EPU) load alone -0.37 / -0.61, the wrong sign.
- **Attention persistence (12 episodes):** nothing clear; the best is tension with EPU at +0.33 (p 0.15).
- **Peak-size control:** tension (claims) predicts the size of the protest rise at +0.66 (p 0.002), without Floyd +0.60. That is stronger than persistence, which the contract named as counting against the slowing-recovery reading.
- **Pre-wave warning:** lag-1 autocorrelation of weekly attention in the 26 weeks before the three largest protest episodes (2020-03-13, 2020-05-25, 2020-09-23) was -0.11, 0.19 and 0.91, against a median of 0.54 for the other 21. No early warning.
- **Which episodes drive it:**
  - priming carries 2014-2015 (priming 5-8, about 45% of the rise left);
  - the claims load is near zero for every episode except Floyd (1.16);
  - low-tension episodes mostly fell back below their start.
- **Cautions:**
  - 14 persistence tests were run; adjusted for the six tension tests, p 0.018 is about 0.11;
  - ratios with small rises are unstable;
  - high tension clusters in 2014-15 and 2020.

**Reading.** Accumulated grievance (recent triggers) goes with bigger and longer protest responses across years. The economic shock is what set Floyd apart. Anxiety and uncertainty as measured by EPU do not. The critical-slowing specifics (persistence beyond size, early warning) are not supported.

**Prepared for the law comparison (step 8):** `load_series.csv`, the declared outside load, with figure 04_outside_load.

Model rationale:
- traits: episode-level regression, 31 episodes (16 train, 10 validation), 4 channels x 12 scored weeks, exploratory
- baseline: the event-study law without tension (its selected size and lag-scale), persistence, no response
- candidates: the same law with the tension term (declared eta 0.9, tau 52 weeks, load = jobless-claims index scaled to 0.04 per week at its peak); only per-channel gains refitted on training episodes
- ruled out: tuning eta, tau or the load (they are declared); refitting size or lag-scale; any choice made on validation scores; any further look at the event study's used holdout (that needs an override line only Billy may write)
- metric: mean squared error over scored episode-weeks and channels as a ratio to no response, on the 10 validation episodes
- Gate B: approved 2026-11-08
  Billy, 2026-11-08, asked "Approve Gate B to score the law with tension against the law without it?", answered: "Approve Gate B".

9-12. The law with and without tension: done 2026-11-08 (`02_law.py`, `law_tension_val.json`). Validation, 10 episodes, ratio to no response:
- directed law 0.797 without tension, 0.628 with it;
- undirected law 0.751 without tension, 0.756 with it;
- persistence 0.594.

The directed law's improvement is not evidence for the mechanism:
- with the declared eta = 0.9 and a 52-week memory, the 53 chronology events (dense in 2014 and 2020) push tension to 5.59 at Floyd and 9.83 at most, far past the critical level of about 2.45, so the network spends long stretches self-cycling;
- the refitted gains shrink and turn negative (protests -1.86), so the law's predicted changes run against what happened, and tension helps only by pulling its forecasts toward persistence.

Rescaling eta or the memory to suit 53 events would be tuning on episodes already seen, so it was not done. The event study's used holdout was not looked at again; that would need an override line, which only Billy may write.

**Result of the tension run.**
- **Supported (exploratory):** tension (recent triggers plus the job-loss shock) goes with larger and longer protest responses across years.
- **Not supported:**
  - anxiety or uncertainty (EPU) as the variable;
  - the critical-slowing signature;
  - the law with tension, at its declared settings, as a better forecaster than persistence.
- The variable is real in the correlations. How it enters the law's equations is not yet right.

13. Normalised tension: done 2026-11-08. Billy, 2026-11-08: "You can just normalize tension", then "Did you really not fucking think to maybe normalize or log transform variables or any of these standard methods? ????". The raw version should not have been the first one tried; the outcome channels were log-transformed from the start, the tension input was not.
- **As one quantity** (`03_law_norm.py`):
  - effective background = 0.95 x the network's critical level x T/(T + K), with K the training-week mean (3.57);
  - directed 0.663, undirected 0.682;
  - Floyd at 61% of the ceiling, because the dense 2014-16 triggers set K high and the job-loss shock is small in raw units.
- **Each part standardised on training weeks** (`03b_law_norm_parts.py`; post hoc, run after the first):
  - background = ceiling x logistic(z priming + z load);
  - directed 0.663, undirected 0.641;
  - Floyd at the ceiling.
- **Persistence 0.594 beats every version.** Normalisation was needed and narrows the gap, but the directed law's protest response stays negative (-1.25): its predicted changes still run against what happened.

## Figures
- Figure 01_missingness.png: 4 of 12 columns have missing values; worst is persist_outer at 61.3%.
- Figure 02_target_balance.png: persist_outer=0.7436990482184938 is 8.3% of 31 rows, so a majority-class dummy scores 8.3%; the minority share is 8.3%.
- Figure 02_distributions.png: Histograms of 10 numeric features; 3 are strongly skewed (rise_outer, rise_output, persist_output), which matters for scaling and outliers.
- Figure 02_correlations.png: Strongest correlation with persist_outer: rise_output (0.65); anything above 0.95 is a leakage suspect.
- Figure 02_temporal_coverage.png: start spans 2012-02-26 to 2025-07-21 over 29 months; a chronological split must hold out the latest period.
- Figure 02_tension_vs_persistence.png: Each point is one episode: tension at the trigger (declared: priming + jobless-claims load) against how much of its rise was left 4-12 weeks later. Attention: rho +0.13 (n 12), without Floyd +0.02. Protests: rho +0.56 (n 15), without Floyd +0.51. Exploratory: these episodes were already used.
- Figure 04_outside_load.png: The declared outside load fed into tension: weekly initial jobless claims as a log ratio to the previous 52 weeks, floored at 0 and scaled to 0.04 per week at its peak (2020-03-28). It is near zero everywhere except spring 2020, so in the law it matters for the 2020 episodes only.
