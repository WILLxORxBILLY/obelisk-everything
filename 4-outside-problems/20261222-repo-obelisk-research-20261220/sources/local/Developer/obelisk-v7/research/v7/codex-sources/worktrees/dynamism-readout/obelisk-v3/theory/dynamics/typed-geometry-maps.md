---
title: Typed Maps from the Canonical Geometry (Swap, Fold Odds, and Charts That Are Not the Cone)
status: proved-theorem
layer: dynamics
sources:
  - canon/geometry.md
  - canon/rulings.jsonl
  - lean/Mathlib/ObeliskMathlib/FourChannels.lean
  - theory/dynamics/scale-covariance-of-the-apex-response.md
  - engine/coherent_bridge/test_typed_geometry_maps.py
breaks_ceilings: []
---

# Typed Maps from the Canonical Geometry

**Plain words.** The cone, the metric, and the swap are fixed. A probability is not. The same point-map can copy a number, push a mass, or sit under an inference, and those three operations disagree. Height orders points. It does not say which information lives at that height.

This is the scope already in canon. `[R-017]` leaves the meaning of `h` and `s` unspecified. Geometry 5.1 records that `Φ` preserves unsigned meridional area and multiplies cylindrical volume by `J_3D = D/r`. The `45°` ceiling says that equality of arms is not an acquisition advantage. What follows is the typed distinction those facts force, and two charts that look similar and are not the cone.

## 1. Three uses of the swap

Off the interface, `Φ(r, D, θ) = (D, r, θ)`. The ambient metric is `dr² + r² dθ² + dD²`. Its pullback is `dr² + D² dθ² + dD²`. The angular radius changed from `r` to `D`, so `Φ` is not a Euclidean isometry in three dimensions. The volume ratio is the canon factor

```
dV(Φ(x)) = (D/r) dV(x).
```

**Scalar copy.** `F_I(Φ(x)) = F_E(x)`. No Jacobian.

**Density push.** If `ρ_E` is a density against cylindrical volume, the pushforward density at `y = Φ(x)` is

```
ρ_I(y) = ρ_E(x) · r_x / D_x.
```

At `r = 3/5`, `D = 1/5`, a unit exterior density pushes forward to `3`, not to `1`.

**Inference.** An observation operator from exterior records to an interior field is a third map. Neither the copy nor the push defines it.

The centerline is not a place where `Φ` extends continuously (geometry 5.1). A density integral against cylindrical volume can ignore that null set. A pointwise field, a gradient, or an atom on the axis cannot. Those need their own rule.

`FourChannels.lean` already records the companion `L²` fact: the bare substitution is not an isometry of square integrals, and the half-density weight `√(D/r)` makes it one. That weight is a chosen convention for functions, not a probability.

## 2. Folded addresses and reference-sensitive odds

On the positive quadrant, `M = D I + r Q` with `Q² = I` and eigenvalues `±1` has spectral absolute value

```
|M| = max(D, r) I + min(D, r) Q.
```

The two addresses `(r, D)` and `(D, r)` become one folded address `(u, v) = (max, min)` when both are positive and unequal. At equality there is one point. If the domain has already declared the point exterior, the branch is known. The fold is not an inverse of normalization.

Declare the law by a density `ρ` against cylindrical volume `r dr dD dθ`. The exterior preimage is `(r, D) = (u, v)` and the interior preimage is `(v, u)`. Their infinitesimal masses are `u ρ(u, v, θ)` and `v ρ(v, u, θ)`, so

```
P(exterior | u, v, θ) / P(interior | u, v, θ) = u ρ(u, v, θ) / (v ρ(v, u, θ)).
```

The term `log(u/v)` is the volume weight. It is not a universal log-odds. Write the same measure against `√(r D) dr dD dθ` and the factor `u/v` moves into the density. At `(u, v) = (4/5, 1/5)` with cylindrical density `1`, the odds are `4`. The matching density against the square-root measure has ratio `4` as well. Reading that density as though it were cylindrical produces odds `16`.

For a joint law of the folded address `F` and the branch `B`,

```
KL(P ‖ Q) = KL(P_F ‖ Q_F) + E_{P_F}[KL(P(B|F) ‖ Q(B|F))].
```

The conditional entropy of a two-point branch is at most one bit. The conditional KL is not. If `P` is certain and `Q` puts mass `1/1024` on that branch, the conditional KL is `log 1024`, which exceeds one bit. One folded marginal admits many branch kernels. A readout that does not see the branch cannot recover it by postprocessing the fold.

## 3. Charts that are not the cone

**Power reparameterization.** Set `H = 1 − D^p` for `p > 0`. Transforming the metric gives

```
dD² = p^{-2} (1 − H)^{2/p − 2} dH².
```

Carrying the volume element with it preserves the original experiment. Giving `H` a fresh Euclidean metric does not. The old equal arms `r − D` become `r − D` and `r^p − D^p` in that fresh metric. At `r = 1/2`, `D = 1/4`, `p = 2` those lengths are `1/4` and `3/16`. The contraction `(r, D) ↦ (c r, c D)` becomes `(r, D^p) ↦ (c r, c^p D^p)`. At `c = 1/2` the second coordinate goes to `1/64`, not to `c D^p = 1/32`.

**Another slope.** For the ray `r = κ D` with Euclidean length, an exterior point has arms `r − κ D` and `r/κ − D`, and the band is `κ D ≤ r ≤ κ`. The arms agree for every cell only at `κ = 1`. The swap `(r, D) ↦ (κ D, r/κ)` is an involution, its meridional Jacobian has absolute value `1`, and its cylindrical volume factor is `κ D / r`. It is an isometry of `dr² + κ² dD²`. That metric is the canonical one only at `κ = 1`. Scaling `(r, D) ↦ (c r, c D)` preserves `r/D` for every `κ`. Equal arms are special to the canonical slope. Ratio preservation is not.

## 4. What the coordinates do not supply

`s = −log D` is a reparameterization of height. Shifts of `s` are the coordinate form of `T_c`. They are not an extra degree of freedom, an entropy, or a renormalization flow. The operator statement is the scale-covariance note: frequencies scale by `c^{-2}` only together with `α ↦ α/c`.

An address map from observations to locations may be chosen. No hierarchy of configurations follows from `h` alone. Full certainty is not a reason to send a configuration to the apex.

Agreement on the exterior does not determine an interior extension. Add a bump supported where `r < D`. Every exterior weight is unchanged and the interior density is not. Distances may be used to choose graph weights or an elliptic operator, once that rule is declared. A different weight rule is a competitor. Existence, uniqueness, identification, stability, and cost are obligations of the rule, not of the Euclidean metric.

Changing the reference `A` is a further operation. It relates two externally specified reference spaces. Updating evidence or a fitted parameter is not that operation. Canon already keeps `A` external.
