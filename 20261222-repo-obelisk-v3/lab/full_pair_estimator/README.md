# Full-pair likelihood against the contrast estimator

Explore run. True coupling `g = 0.2` inside the signed bracket `(-0.75, 0.75)`. Equal allocation on the sum and difference ports. The baseline direction is the best homodyne at nominal `g = 0`, then frozen, and it receives the same number of fresh copies. Calibration readings: none. The declared model is evaluated, not sampled. 24 trials, seed 7.

The two-level control is `H = diag(1.5, -1.5)`. The total slope is small there, so the full pair and the contrast estimator carry almost the same local Fisher information. The three-mode row is `three_mode_family(4, 0.35)`, where the total slope is comparable to `q'` and the full-pair Fisher per reading is about `1.98` times the contrast Fisher. `1/sqrt(F)` is the large-budget scale of `rmse * sqrt(N)`.

| fixture | estimator | N | cal | bias | rmse | sd | boundary | fail | rmse·√N | 1/√F |
|---|---|---|---|---|---|---|---|---|---|---|
| two-level | contrast | 256 | 0 | -0.052 | 0.372 | 0.376 | 0.04 | 0 | 5.95 | 6.71 |
| two-level | full pair | 256 | 0 | -0.084 | 0.427 | 0.427 | 0.08 | 0 | 6.83 | 6.40 |
| two-level | best at 0 | 256 | 0 | 0.105 | 0.319 | 0.308 | 0.12 | 0 | 5.11 | 4.41 |
| two-level | contrast | 1024 | 0 | -0.013 | 0.188 | 0.192 | 0 | 0 | 6.02 | 6.71 |
| two-level | full pair | 1024 | 0 | -0.018 | 0.178 | 0.181 | 0 | 0 | 5.70 | 6.40 |
| two-level | best at 0 | 1024 | 0 | 0.041 | 0.149 | 0.147 | 0 | 0 | 4.78 | 4.41 |
| two-level | contrast | 4096 | 0 | 0.004 | 0.070 | 0.071 | 0 | 0 | 4.47 | 6.71 |
| two-level | full pair | 4096 | 0 | -0.002 | 0.062 | 0.063 | 0 | 0 | 3.96 | 6.40 |
| two-level | best at 0 | 4096 | 0 | -0.001 | 0.043 | 0.044 | 0 | 0 | 2.74 | 4.41 |
| three-mode | contrast | 256 | 0 | 0.046 | 0.548 | 0.557 | 0.42 | 0 | 8.76 | 21.5 |
| three-mode | full pair | 256 | 0 | -0.098 | 0.497 | 0.498 | 0.29 | 0 | 7.96 | 15.3 |
| three-mode | best at 0 | 256 | 0 | -0.052 | 0.352 | 0.355 | 0.08 | 0 | 5.62 | 5.83 |
| three-mode | contrast | 1024 | 0 | 0.013 | 0.428 | 0.437 | 0.17 | 0 | 13.7 | 21.5 |
| three-mode | full pair | 1024 | 0 | -0.078 | 0.375 | 0.375 | 0.12 | 0 | 12.0 | 15.3 |
| three-mode | best at 0 | 1024 | 0 | 0.003 | 0.177 | 0.180 | 0 | 0 | 5.65 | 5.83 |
| three-mode | contrast | 4096 | 0 | 0.007 | 0.253 | 0.259 | 0 | 0 | 16.2 | 21.5 |
| three-mode | full pair | 4096 | 0 | -0.014 | 0.154 | 0.157 | 0 | 0 | 9.86 | 15.3 |
| three-mode | best at 0 | 4096 | 0 | -0.018 | 0.076 | 0.075 | 0 | 0 | 4.86 | 5.83 |

On the two-level control the two port estimators stay together and the frozen best direction is tighter, in the order of the Fisher numbers. On the three-mode fixture the full pair pulls ahead of the contrast estimator once the estimates leave the bracket edge. At `N = 4096` its root-mean-square error is `0.154` against `0.253`. Both are still short of the Fisher scale; the best-at-0 row has already met it. No trial failed. The repeated ceiling-certificate processes from the earlier session were the same check, stopped while a division looped, and were not scored again.
