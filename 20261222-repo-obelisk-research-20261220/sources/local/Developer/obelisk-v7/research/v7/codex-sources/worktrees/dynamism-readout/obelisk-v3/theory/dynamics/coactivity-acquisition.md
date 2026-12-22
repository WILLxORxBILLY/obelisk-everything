---
title: Two-port and three-port acquisition of one stationary coactivity
status: conditional-result
layer: dynamics
sources:
  - engine/coherent_bridge/coactivity_acquisition.py
  - engine/coherent_bridge/test_coactivity_acquisition.py
  - engine/coherent_bridge/obelisk_system.py
breaks_ceilings: []
---

# Acquiring one stationary coactivity from port readings

`q = Re(b_e† C b_f)` for the declared template of one native pair. Two combinations of intensities `I(u) = u† C u` recover it.

The sum-and-difference form uses `u± = (b_e ± b_f) / ‖b_e ± b_f‖`:

```
q = (‖b_e + b_f‖² I(u+) − ‖b_e − b_f‖² I(u−)) / 4.
```

The three-intensity form, kept as a comparison, is

```
q = (‖b_e + b_f‖² I(u+) − I(b_e) − I(b_f)) / 2.
```

Either sum or difference having zero norm is degenerate. The identity is checked on `ConstitutiveMemorySystem.stationary_covariance` with non-circular noise, where the anomalous moment is nonzero. One homodyne phase is then not `I(u)`. The average of phases `0` and `π/2`, with the vacuum `1/2` and the detector variance removed, is `I(u)`.

For independent centered Gaussian readings of variances `V_j`, the second-moment estimator has variance `2 V_j² / n_j`. If `q = Σ a_j I_j`, then `Var(q̂) = 2 Σ a_j² V_j² / n_j`. At a fixed total count the minimum is at `n_j ∝ |a_j| V_j`, and then `N Var(q̂) = 2 (Σ |a_j| V_j)²`. When both ports are unit vectors and each reading variance equals `I(u) + ν`, the overlap terms cancel for any inner product `b_e† b_f`: `‖b_e+b_f‖² + ‖b_e−b_f‖² = 4`, and the `±q` pieces of `I(u±)` cancel, leaving

```
N Var(q̂) = 2 [(I_e + I_f) / 2 + ν]².
```

Orthonormality is not required. A homodyne reading's variance is that quadrature form plus the vacuum `1/2` plus detector noise, so `ν` includes the vacuum. Averaging two phases whose variances differ is not the same as one Gaussian of the average variance. With `n` readings of each phase, the second-moment variance of that average is `(V_0² + V_1²) / (2n)`. A single variance `V_avg` on the pooled `2n` readings would have variance `V_avg² / n`. The two-phase figure is larger unless the two phases match. The allocation above is for one variance per direction. A pilot estimates those variances from fresh readings and the allocation is then frozen. The shots in the pilot are part of the budget. The delta-method step from `q̂` to `g` divides by `q′(g)` and is an approximation. It is not a confidence theorem.

The estimator in `coactivity_acquisition.py` receives samples and the declared coefficients, floor, and gain. The test harness draws the samples from `predict_port_reading`. The estimator does not receive `C` or the coupling. It inverts the coactivity identity, so the record it uses is the contrast. The likelihood that also keeps the two port powers is the probability fold ([`probability-fold.md`](../acquisition/probability-fold.md)). That is the statistic whose local Fisher overhead satisfies `lim (R*(η) − η²) = 2` ([`full-pair-ceiling.md`](../acquisition/full-pair-ceiling.md)). A finite-sample comparison of the two estimators, equal budget, is `lab/full_pair_estimator` (explore). It is not a confidence theorem.
