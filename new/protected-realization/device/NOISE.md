# Error budget and falsifiers

The numerical inputs come from [Ransford et al., Helios, Tables II, A5, A8 and equation A9](https://arxiv.org/abs/2511.05465). These are reported system averages. They do not bound an individual shot or the current calibration. The paper describes user-specified RZZ angles but reports the two-ion benchmark for π/2. Here π/4 and other angles are assigned the same error for planning only.

| Input | Reported estimate | Use |
|---|---:|---|
| Standard binary SPAM | 0.00048 ± 0.00006 | Combined preparation and read proxy, applied once |
| One-ion Clifford average infidelity | 0.000025 ± 0.000001 | Per driven rotation proxy, virtual Z treated as a frame update |
| Two-ion average infidelity | 0.00079 ± 0.00002 RB, 0.00081 ± 0.00002 CB | 15 gates for the interference test, one per standalone actor |
| Transport linear / quadratic | 0.0005 ± 0.0001 / 0.00007 ± 0.00002 | Memory infidelity m(d)=.0005d+.00007d² |
| System-level effective two-ion infidelity | 0.0020 ± 0.0003 | Cross-check only. Includes transport, so do not add it again |

The published transport data at depths 1,2,4,8 are .00060,.00128,.0034,.0084. The probe has logical two-ion depth nine (three preparation, six body). **Logical depth and physical transport depth are different.** The effective depth d below is a sensitivity parameter. Applying the reported fit beyond eight is extrapolation. The actual transport schedule, leakage and correlated dephasing could dominate. The reported transport leakage rate is about .00040 per step and already contributes to the fitted infidelity. We never infer a diamond-norm bound from the tables.

## Two independent stress calculations

**Terminal-error envelope.** Assume independent terminal bit flips of rate b=SPAM+m−2 SPAM·m, and a probability ε of any additional stochastic gate failure per setting. With n checked sites (10 or 28), the exact terminal model score is

    W_n(b) = (1−b)^n + b⁶(1−b)^(n−8)/4 + (1−2b)^8/2 − 1/2.

The second term is the opposite branch passing after six label flips. Its two targets are uniform in the wrong basis. The last positive term is the parity visibility. This particular formula assumes ideal angles. [noise.py](noise.py) also evaluates equal forward and reverse magnitude offsets on the two axes. With offsets f,r in radians, the miss and hit rotation angles are f−r and π/2+f+r. The parity contribution obtains factor cos² f. Basis tests are needed because the interference term alone can miss reverse errors.

For a Pauli fault model a gate's average infidelity u corresponds to nonidentity probability (D+1)u/D in dimension D. Using 64 driven one-ion rotations (actual maximum below 64) and 15 two-ion gates gives ε≤.0172125 at the reference values. A change of at most ε in total variation per setting can lower W by at most 4ε. This remains a valid sensitivity bound if ε is independently justified by another method. It is conditional on the model. For arbitrary memory faults instead of terminal flips, an additional per-setting contamination probability δ costs up to 4δ. A union bound on errors on all sites and all times can be too loose to certify anything.

Subtracting the main sampling radius .04405 from the already penalized **mean** gives a planning figure, not a promised observed lower bound. On the ten active sites it crosses the .6425 criterion at b≈.01475. At d=9 the projected figure is .7066. Raising all component inputs by their quoted single uncertainty simultaneously gives .6642. This stress point is not a joint confidence interval. The full-register planning figure at d=9 is only .5492.

**Noise distributed inside the circuit.** [transfer.py](transfer.py) independently propagates the actual witness Pauli expansion through the scheduled gates. The calculation keeps both Pauli branches of each fractional rotation. At each of the nine entangling layers apply single-site depolarizing contraction (1−2m)^(1/9), on every site. After each driven gate use 1−2u for nonidentity one-site axes and 1−4u/3 for nonidentity two-site axes. Finish with binary SPAM. These factors match average infidelity for isotropic depolarization. Treating leakage as depolarization and transporting all sites equally are explicit approximations. The 16 idle sites contribute analytically. The two settings in each row are mean scores before statistical penalties.

| Effective d | Ten active | Full 28 | Interpretation after .04405 sampling debit |
|---:|---:|---:|---|
| 4 | .9178 | .8585 | Both have margin |
| 8 | .8294 | .6974 | Full has little margin |
| 9 | .8026 | .6508 | Active has margin, full misses |
| 12 | .7126 | .5016 | Active has little margin |
| 15 | .6110 | .3466 | Both miss |

At d=9 a common +0.10 rad systematic RZZ quarter-angle overrotation shifts the means to .7895 and .6394. This is a sensitivity test, not a device measurement. The reported campaign should include a fit of the actual intermediate-angle scan. A high score on the small register together with a low full score points to storage or spectator-control limitations. A good population curve with weak XX suggests loss of the required coherence. Negative controls that pass like the main circuit would invalidate attribution.

**What would defeat the forecast.** Even if two implementations have equal RB infidelity, a coherent systematic offset can accumulate in phase instead of in probability. Leakage, compiler cancellation and data-dependent routing may also defeat the channel assumptions. An untrusted analyzer could manufacture the desired correlations. The [decision rule](PROTOCOL.md) works on independently observed outcomes and does not subtract predicted noise. In particular, the scores in the three SYNTHETIC examples are generated from ideal output distributions, independent terminal flips and an extra random-report event. They test software paths only.
