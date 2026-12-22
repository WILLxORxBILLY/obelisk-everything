---
title: Finite synchronized-cut checks for one parity family
status: conditional-result
layer: acquisition
sources:
  - engine/canon_geom/obelisk_canon/synchronized_cuts.py
  - engine/canon_geom/tests/test_synchronized_cuts.py
  - theory/acquisition/boundary-response-and-missing-observation.md
---

# Finite synchronized-cut checks for one parity family

Two finite families are checked exactly. This is not a theorem about every angular measure, and it is not a theorem about every adaptive protocol.

## The binary parity family

On `{-1,+1}^m`,

```
P_θ(x) = 2^{-m} (1 + θ ∏ x_i),    θ ∈ [-1, 1].
```

Every proper-subset marginal is uniform. The conditional mutual information of the two endpoints given the middle coordinates equals

```
g(θ) = ((1+θ)/2) log(1+θ) + ((1-θ)/2) log(1-θ),
```

with the convention `0 log 0 = 0`. The test checks `m ∈ {2,3,4,5}` and `θ ∈ {0, 0.4, 1}`.

## One synchronized cut on the four-angle family

On the alphabet `{0, π/2, π, 3π/2}^m`, let `f = +1` on `{0, π}` and `f = -1` on `{π/2, 3π/2}`, and

```
P_θ(u) = 4^{-m} (1 + θ ∏ f(u_i)).
```

For `m = 3`, every one of the `8^3 = 512` orientation triples gives the same joint law of the three half-circle cuts at `θ = 0` and at `θ = 1`. Marginalizing over the middle coordinate kills the parity term, so the endpoints have unconditional mutual information `0`, while their mutual information **given the middle angle** is `log 2` at `θ = 1`. A single synchronized cut does not see that interaction. Two retained cuts, at `0` and `π/2`, recover `f` on each of the four angles by `-(2b_0-1)(2b_2-1)`.

The Walsh product of a fixed 3-coordinate pattern on `{-1,+1}^6` correlates with itself and with none of the other 19 patterns of that size. That is orthogonality on the cube. It does not identify a minimal sufficient statistic.

The episode count `n = 429` is the value of `ceil(8 log(2/δ) / (a θ_min)^2)` at `m = 4`, `θ_min = 0.4`, coordinate error `0.05`, and `δ = 0.05`. The test checks the arithmetic. It does not derive a confidence theorem.
---
