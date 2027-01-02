# Held-out seam selection and phase retention

**Neither adoption criterion cleared.** The guarded selector chose phase π/2, and the fixed rival used π/4. The mean next-bit log-loss difference favored the selector, with a paired interval spanning zero. The full-history predictor also scored lower than the snapshot-only predictor, with its paired interval spanning zero. The policy remains experimental on this chart.

Both arms passed the native Apex construction audit. Each ran the same 4,096 paired simulated episodes, taking 12,288 homodyne reads. Both extracted 0.375 units of excitation before the scoring probe for either preparation. Calibration used the population law of the declared simulator.

| Paired difference | Mean bits per episode | Normal 95% Monte Carlo interval |
|---|---:|---:|
| Selected guarded minus fixed guarded | −0.000531 | [−0.001814, 0.000752] |
| Selected guarded minus selected full history | 0 | [0, 0] |
| Selected forced cut minus selected full history | +0.000781 | [−0.001588, 0.003150] |
| Selected full history minus snapshot-only | −0.002837 | [−0.006714, 0.001039] |

The guard refused to drop the first read in either scored arm. The population cost of that cut was 0.002053 bits for π/2 and 0.002710 bits for π/4, both above the declared 0.001-bit allowance. The zero guard cost comes from keeping both observations. This run supplies no validation of an accepted reduction.

The fixed phase-retention fixture reproduces equal pre-wait cell probabilities and next positive-read probabilities of 0.481860 and 0.616244. Reloading the complete state reproduces the uninterrupted forecast in the development check. This is mechanistic evidence on the declared chart, with a separate inconclusive held-out comparison of the history-based predictors.

[Sealed protocol](protocol.md) · [Full result and construction audit](results.json) · [3D Hilbert replay](replay.html)

The scored source is `4f4518a`. The result SHA-256 is `e68fd72e2ab0d59ecb36c1095027a84c5134201e16e471170652773590444119`.
