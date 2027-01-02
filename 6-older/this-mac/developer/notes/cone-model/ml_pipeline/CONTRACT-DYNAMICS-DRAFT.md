# Draft prediction contract: the law of motion on weekly BLM activation (awaiting Gate A)

Agent-written 2026-11-08. This is a draft for Billy's approval at Gate A of a new ml-pipeline run. No data has been downloaded and nothing has been fitted. The 2026-11-07 run's holdout is spent and is not reused.

- **The law under test:** `../PROOF-DYNAMICS.md`. That is the activation network (directed loop drive, cohesion, countermovement inhibition and recovery), driven by dated outside events.
- **Data, to be assembled (each download needs Billy's yes):** one series per compass channel per week, 2013-07 to 2025-12, about 650 weeks (D4 §3c).
  - **input:** Mapping Police Violence events times media coverage.
  - **inner:** first-time hashtag users; the share of strong supporters (Civiqs).
  - **output:** Crowd Counting Consortium events weighted by participants; hashtag volume.
  - **outer:** Civiqs net support anchored to Pew; NCSL state laws enacted.
  - **countermovement:** Google Trends for "blue lives matter" and "back the blue".
  - Each series is log-scaled or rank-normalised within itself.
- **Unit and target:** one week. Predict the five channel activations of the next week from the past only.
- **Split:** chronological. Train 2013-07 to 2019-12, validation 2020-01 to 2021-12, holdout 2022-01 to 2025-12, touched once.
- **Baselines:** stays-put (last week); a univariate self-exciting (Hawkes) model per channel; a symmetric network (the law with the loop drive replaced by its undirected average).
- **Metric:** mean squared error over the five channels as a ratio to stays-put, plus three sign tests:
  - the order of peaks after each trigger;
  - the countermovement's lag;
  - the direction of current round the compass.
- **What a result means:** the law is supported only if it beats stays-put and the symmetric network on validation, and then on the single holdout touch, with the loop-order and lag signs correct.
- Gate A: approved 2026-11-08
  Billy, 2026-11-08, asked "Approve the draft test contract (Gate A) and the data downloads?", answered: "Approve Gate A". Each data download is still asked for separately, with file, source and size.

## Proposed revision after locating the data (2026-11-08, agent-written; needs Billy's yes before it replaces anything above)

Checked 2026-11-08 without downloading anything (listings and headers only):
- **Protest events (output):** Crowd Counting Consortium, Harvard Dataverse, CC0 1.0.
  - `ccc_compiled_20172020.tab`: 36.6 MB (doi:10.7910/DVN/6OPP7H).
  - `ccc_compiled_20212024.tab`: 128.4 MB (doi:10.7910/DVN/9MMYDI).
  - `ccc-phase3-public.csv`: 47.2 MB (2025 onward, doi:10.7910/DVN/RI9JFU).

  The data starts in 2017, so the 2014 Ferguson wave has no protest series.
- **Police killings (input):** Mapping Police Violence. The download link now redirects to a Google Sheet, and the size is unknown until fetched. Its site says no reproduction without the owner's permission; private analysis only, nothing redistributed.
- **Countermovement:** Google Trends, United States, weekly interest in "blue lives matter" and "back the blue". These are CSV exports from the Trends page, a few KB each. Weekly resolution needs two windows of at most 5 years, stitched on their overlap.
- **Inner and outer:** no open weekly series was found.
  - Civiqs shows dashboards only, with no export.
  - Pew gives about 6 points.
  - Hashtag first-users and NCSL law counts are not available as weekly downloads.

**The revised scope:**
- **Weeks:** 2017-01-02 to 2025-12-29, about 470 weeks.
- **Observed channels:** input (killings), output (racial-justice and police protest events weighted by size), countermovement (search interest).
- **Inner and outer:** left latent. The law runs them as cells but they are not scored. Pew is used only as a check on the sign of outer change.
- **Split:**
  - train 2017-01 to 2019-12;
  - validation 2020-01 to 2021-12;
  - holdout 2022-01 to 2025-12, touched once.
- **Baselines and tests:** the metric, baselines and sign tests are as above, restricted to the observed channels. The loop-order test becomes "output follows input; the countermovement follows output".
