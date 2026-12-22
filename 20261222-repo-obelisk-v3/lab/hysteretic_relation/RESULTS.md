# Held-out write–return–probe result

**The prespecified criterion failed.** Active Obelisk improved the primary causal predictive score over independently refitted frozen Obelisk in all five replicates. The controlled Kalman and echo-state rivals each beat active Obelisk in all five. Success required active Obelisk to beat each of the three in at least four replicates.

The run covered 80 held-out episodes across five replicates. Every arm received six identical interventions and 240 scalar readings per episode. The terminal forecast used the first five probe windows and the known sixth kick, with all readings from the sixth window hidden. The models began from a common prior after physical conditioning. This comparison measures recovery from post-return probes.

| Arm | Causal NLL, nats per scalar ↓ | Terminal RMSE ↓ | Terminal decisions correct |
|---|---:|---:|---:|
| Active Obelisk | −1.02548 | 0.05656 | 41/80 |
| Refitted frozen Obelisk | −0.99755 | 0.04913 | 37/80 |
| Same-fit frozen diagnostic | — | 0.05647 | 41/80 |
| Echo-state rival | −1.36094 | 0.16718 | 53/80 |
| Controlled Kalman rival | −1.80211 | 0.05307 | 53/80 |
| Physics-informed Bouc–Wen reference | −2.42644 | 0.02339 | 56/80 |

The Bouc–Wen reference used the generating equation and parameters. Both Obelisk arms passed the Apex construction audit on all held-out episodes. The records include the live audit and per-step likelihood and final-state parity checks. All 22 focused tests passed.

- [Frozen protocol](protocol.md), [forecast](forecast.md), and [seal](seal.sha256). The pre-scoring commit is `be523e3e19e44d51c0d25f333ec932d5030e3d8f`.
- [Episode-level scores, training fit digests, and construction audits](results.json). SHA-256 `4d2c0c60db899ad57ac9fbd84052c9eb9281ce3438c6808a7f1da4cdd181a4f7`.
- [Focused test receipt](focused-tests.log) and [3D Hilbert replay](replay.html).
