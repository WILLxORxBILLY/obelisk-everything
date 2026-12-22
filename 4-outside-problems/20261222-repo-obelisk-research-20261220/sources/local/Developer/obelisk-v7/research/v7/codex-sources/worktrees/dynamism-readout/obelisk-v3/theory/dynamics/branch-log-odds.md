---
title: Branch Log-Odds Are the Coordinate ℓ (Volume versus the Swap)
status: proved-theorem
layer: dynamics
sources:
  - canon/geometry.md
  - lean/Mathlib/ObeliskMathlib/MirrorMeasure.lean
  - theory/dynamics/typed-geometry-maps.md
  - theory/dynamics/scale-covariance-of-the-apex-response.md
  - engine/coherent_bridge/test_branch_log_odds.py
breaks_ceilings: []
---

# Branch Log-Odds Are the Coordinate ℓ

**Plain words.** The metric already has a volume. On a folded address that volume does not treat the two branches equally. Its log-odds are exactly the coordinate `ℓ = log(r/D)`. Every swap-symmetric measure treats the branches as fair. The entire disagreement is `ℓ`, and contraction cannot change it. The apex response is the part contraction does change.

## 1. The identity

Restrict to one angle. Cylindrical volume has weight `r` in the coordinates `(r, D)`. The fold remembers only

```
(u, v) = (max(r, D), min(r, D)).
```

The exterior preimage is `(r, D) = (u, v)`. The interior preimage is `(v, u)`. Their volume weights are `u` and `v`.

**Theorem (volume log-odds).** For `u > v > 0`,

```
log P(exterior | u, v) / P(interior | u, v) = log(u/v) = ℓ,
```

where `ℓ = log(r/D)` is evaluated on the exterior preimage. Equivalently the exterior posterior is `u/(u+v)`.

For a cell `(a, b)` the same number is the scale separation already in the geometry:

```
ℓ = s(a) − s(b) = log(1 − b) − log(1 − a).
```

*Proof.* The infinitesimal masses are `u du dv` and `v du dv`. The ratio is `u/v`. On the exterior, `r = 1 − b` and `D = 1 − a`, so `log(r/D) = −log(1 − a) + log(1 − b) = s(a) − s(b)`. ∎

At `(a, b) = (1/2, 1/4)` the arms give `(r, D) = (3/4, 1/2)`, the odds are `3/2`, and the exterior posterior is `3/5`.

## 2. The swap says the opposite

`Φ` swaps the two preimages. Meridional area `dr dD` is preserved (`|det DΦ| = 1` on that plane). The cylindrical weight `r` is not: Lean records `|det DΦ| = D/r` for the Euclidean volume (`MirrorMeasure.det_mirrorDeriv`).

**Theorem (fair branches).** Let `σ(r, D) = σ(D, r) > 0` and let the measure be `σ dr dD`. Then at every folded address the two branches have equal mass. The odds ratio of cylindrical volume to this measure is exactly `u/v = e^ℓ`.

*Proof.* The coordinate swap has meridional Jacobian of absolute value `1`, so the masses are `σ(u, v)` and `σ(v, u)`. Symmetry makes them equal. Dividing the volume odds `u/v` by `1` leaves `u/v`. ∎

A symmetric factor in a cylindrical density cancels in the same way. An antisymmetric one does not. If the cylindrical density is `ρ`, the odds are

```
e^ℓ · ρ(u, v) / ρ(v, u).
```

The second factor is the swap-odd part of `log ρ`. It is zero precisely when `ρ` is symmetric as a function of the two preimages. The metric volume is the case `ρ = 1`, whose whole log-odds are `ℓ`.

The divergence of the volume branch law from a fair branch is the Bernoulli divergence of `p = 1/(1 + e^{-ℓ})` from `1/2`. It is a function of `ℓ` alone. On the interface `ℓ = 0`, the volume itself is fair and the divergence is zero. That is the one place the two measures agree.

## 3. What contraction can and cannot touch

`T_c` multiplies `r` and `D` by the same `c`, so it preserves `ℓ` and both posteriors. The branch bit is an invariant of the similarity.

The apex port kernel is not. From the scale-covariance theorem, the similar sector reproduces that kernel only after `α ↦ α/c`, with time and damping scaled by `c²` and `c^{-2}`. For any other finite `α` the kernel changes. Contraction moves the apex response and does not move the branch odds.

So the geometry forces a split, not a probability for every question:

- The scale-invariant information in the volume, given the fold, is the single number `ℓ`.
- The scale-breaking information in the same geometry is the apex boundary value, read through the port kernel.

No fitted density enters the first statement. Adding one changes the odds only by its swap-odd part. The swap-symmetric measures, including the half-density convention that makes `Φ` an `L²` isometry, are the fair-branch family. They are a different choice, and on `r ≠ D` they disagree with the metric volume by exactly `ℓ`.
