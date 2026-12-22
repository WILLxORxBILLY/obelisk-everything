# Generalization test: the BLM findings on four unseen movements (agent-written 2026-11-08)

Billy, 2026-11-08: "I want you to work until you find robustness that generalizes and don’t come back to me with caveats or mistakes. And fucking prove it". Pre-registration: `../PREREGISTRATION.md`, written before any data for these movements was built. Nothing is fitted in this run: every setting is frozen from BLM, and the tests are rank correlations and sign tests. Chronologies: `../chronology/` (gun 142 rows, abortion 88, immigration 113, Israel–Palestine 107), built by agents barred from the series. Protest data: the CCC files already downloaded for the first run, read through its cleaning rules.

## Results

**Run 1, the pre-registration as written** (`run_test.py`, `results.json`). Pooled over gun, abortion, immigration and Israel–Palestine:

| Hypothesis | Result | Holm p | Movements with the predicted sign | Passes |
|---|---|---|---|---|
| H1, countermovement lags | 31 after, 22 before, 23 same week | 0.54 | 3 | no |
| H2, tension predicts size | rho -0.19 (n 141) | 1.0 | 1 | no |
| H3, tension predicts persistence | rho +0.08 (n 108) | 0.66 | 3 | no |
| H4, the law beats persistence | better on 61 episodes, worse on 81 | 1.0 | 1 | no |

**Sanity check after run 1** (the peak weeks of each movement's series) found the construction bugs recorded in Amendment 1:
- immigration's pattern caught "police" and "justice", so its largest weeks were the George Floyd protests;
- gun's pattern caught police shootings;
- multi-issue days counted for every movement they mentioned.

**Run 2, amended data** (`run_test_amended.py`, `results_amended.json`, log `run_amended.log`). Peaks now fall where the history puts them:
- gun: the March and April 2018 walkouts, June 2022;
- abortion: Dobbs, Texas SB 8;
- immigration: the 2025 Los Angeles raids;
- Israel–Palestine: the 2024 encampments.

| Hypothesis | Result | Holm p | Movements with the predicted sign | Passes |
|---|---|---|---|---|
| H1 | 26 after, 29 before, 22 same week | 1.0 | 1 | no |
| H2 | rho -0.22 (n 141) | 1.0 | 0 | no |
| H3 | rho -0.07 (n 109) | 1.0 | 1 | no |
| H4 | law better on 61, persistence on 81 | 1.0 | 1 | no |

**Verdict.** None of the four BLM findings generalizes to the four movements the model had not seen, in either run. Every setting was frozen and every prediction written down before the data existed. On 142 episodes the law forecasts worse than persistence, the countermovement does not lag, and tension does not predict size or persistence.
