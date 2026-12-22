---
title: Global Full-Pair Ceiling (Additive Limit of the Supremum Is 2)
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/probability_fold.py
  - engine/coherent_bridge/test_full_pair_ceiling.py
  - theory/acquisition/probability-fold.md
  - theory/acquisition/coactivity-overhead-bound.md
breaks_ceilings: []
---

# Global Full-Pair Ceiling

This is the step of the chain in [`probability-fold.md`](probability-fold.md) that keeps both contrast and total. The contrast-only coefficient it replaces is [`sharp-coactivity-asymptotic.md`](sharp-coactivity-asymptotic.md). The certificate is [`test_full_pair_ceiling.py`](../../engine/coherent_bridge/test_full_pair_ceiling.py).

In the stationary, calibrated experiment at `g = 0`, the equally allocated two-port record, retaining both contrast and total power, has local Fisher-information overhead strictly below `η² + 2` relative to the best single direction in the whole space, not merely the best direction in the port plane. That is the asymptotic reading-count overhead for efficient estimation near the calibrated value. It is not a guarantee for a specified finite number of readings, an error tolerance, or a confidence level.

Let `R*(η)` be the supremum over all admissible finite-dimensional configurations. The ceiling and the three-mode branch together give

```
lim_{η → ∞} ( R*(η) − η² ) = 2.
```

Every bound of the form `R ≤ η² + C` with `C < 2` eventually fails, already in three modes. The coefficient `−4√2/η` belongs to the exhibited branch. It need not be the next term of `R*`.

Cauchy–Schwarz from the joint estimate to this shape is `joint_estimate_implies_ceiling` in [`Acquisition.lean`](../../lean/Mathlib/ObeliskMathlib/Acquisition.lean). The limit `lim (R* − η²) = 2`, once a branch tends to `2` and the ceiling holds, is `excess_tendsto_of_sandwich` together with `branch_excess_tendsto`. The trace argument below is not the joint estimate. Lean also checks the scalar sandwich: a quantity at most `2` and at least a branch that tends to `2` itself tends to `2` (`excess_tendsto_of_sandwich`), the exhibited excess `2 − 4√2/η` tends to `2` (`branch_excess_tendsto`), any constant below `2` is eventually beaten (`constant_below_two_fails`), and `(η² + 2) / η²` tends to `1` (`quadratic_cost_tendsto`, with `cInf_gt_one`). The resolvent identification and the cofactor chart stay in the Python certificate.

## Statement

Let `G` be Hermitian with spectral diameter at most `η`, let `e, f` be orthonormal, and let `X` solve `X + i[G, X] = T` with `T = ef† + fe†` and `P = ee† + ff†`. Then, in every finite dimension,

```
R(G, e, f) = 4 ‖X‖_op² / [ (Tr X²)² + (Tr(P X))² ]  <  η² + 2.
```

Every finite instance is strict, so the bound is `R < η² + 2`, not a claim that a fixed finite `η` attains `η² + 2`. The two-level theorem is unchanged and stricter: on at most two eigenvalues, the ratio is at most `1 + η²`. For `0 ≤ η ≤ 2√2`, the sharp maximum of each ratio over all finite-dimensional symbols is `1 + η²` ([`small-gap-ratio.md`](small-gap-ratio.md)). Just above that threshold the full-pair supremum exceeds `1+η²` by `δ²/784 + o(δ²)`, with `δ = η² − 8` ([`sharp-unrestricted-onset.md`](sharp-unrestricted-onset.md)).

## What the record keeps

For the centered Gaussian two-port experiment, keep the two measured powers separately,

```
U = Σ_j Y+j²,    V = Σ_j Y−j²,
```

or equivalently `R_split = U / (U + V)` and `S_total = U + V`, with the sample counts and the calibration. Those two statistics preserve the two-port likelihood. Compressing the record to the contrast alone discards the common-power channel. The acquisition estimator should consume the full pair.

Keeping the total alongside the contrast changes the leading worst-case coefficient from `(3 + 2√2) / 4 ≈ 1.457` to `1`. It does not remove the quadratic cost: the overhead is still asymptotic to `η²`, against the best direction in the whole space. The constant `1.457` is that coactivity-only worst case as `η → ∞`. It is not a penalty paid by every instance.

The [bounded finite-data comparison](../../lab/port_likelihood_comparison/README.md) fits the Gaussian likelihood of the pair and the exact marginal likelihood of its contrast on the same readings. At 4,096 readings per dataset, the selected three-mode fixture at `η=4` had lower paired mean squared error with the full record. The commuting control and the 200-read reference reproduction showed differences within Monte Carlo uncertainty. The exact finite-sample contrast can carry common-scale information through its distribution. The local Fisher ratio for mean-based coactivity describes the leading large-budget comparison.

## What is not claimed

A scalar inequality offered in place of this ceiling, with a right-hand side below `1`, fails on an admissible three-mode symbol with orthonormal ports. The ceiling itself is unchanged. The joint estimate `‖X‖_op ≤ |Tr(P X)|/2 + √(1+η²) · (Tr X²)/2` implies the ceiling by Cauchy–Schwarz, since

```
(|a'| + √K |q'|)² ≤ (K + 1)(a'² + q'²),    K = 1 + η²,
```

with `a' = Tr(P X)/2` and `q' = Tr(X²)/2`. It is a stronger intermediate statement. The argument below does not prove it. A counterexample to the joint estimate would not, by itself, refute the ceiling.

## Proof

Write `λ = ‖X‖_op`, `t = Tr(X²)`, `c = Tr(P X)`, `K = 1 + η²`. The claim is `4λ² ≤ (K+1)(t² + c²)`.

Shift `G` by a scalar, which does not change the commutator, so that its eigenvalues lie in `[-η/2, η/2]`. In an eigenbasis of `X` the diagonal of the commutator vanishes, so `T_jj = λ_j`, and off the diagonal `T_jk = i(λ_k − λ_j) G_jk`. Frobenius norm `‖T‖_F² = 2` and `Tr(P X) = Tr(T² X)` become

```
2 = t + Σ_{j ≠ k} (λ_j − λ_k)² |G_jk|²,
c = Tr(X³) + Σ_{j ≠ k} λ_j (λ_j − λ_k)² |G_jk|².
```

On `[-L, L]` with `L = λ` (flip `X → −X`, hence `T → −T`, if the top eigenvalue is the negative one),

```
½(x+y)(x−y)² ≥ (L/3)(x−y)² − (2/3)[x²(L−x) + y²(L−y)].
```

Both sides scale as `L³`. At `L = 1`, with `s = x+y` and `d = x−y`, the difference reduces to `s²(1 − s/2)`, which is nonnegative for `s ≤ 2`. Summing against `|G_jk|² ≥ 0` and using `Σ_{k ≠ j} |G_jk|² ≤ ‖G v_j‖² ≤ η²/4` (the diagonal of `G` only shrinks the off-diagonal mass) gives

```
c ≥ ((K+2)/3) Tr(X³) + (L/3)(2 − K t).
```

The tail of the spectrum after removing `λ` has `ℓ³` norm at most its `ℓ²` norm, so `Tr(X³) ≥ L³ − (t − L²)^{3/2}`. With `a = L/√t` and `b = √(1−a²)`,

```
c ≥ c_* = ((K+2)/3) t^{3/2} (a³ − b³) + (a √t / 3)(2 − K t).
```

If `4a² ≤ (K+1) t`, then `4λ²/t² ≤ K+1` and the claim holds with `c` discarded. The remaining set is

```
a² ≥ (K+1) t / 4,    t ∈ [2/K, 4a²/(K+1)].
```

It forces `a ≥ b`. Parametrize it by `(p, s, u) ∈ [0, 1]³`:

```
K = (1+p²)/(1−p²),    z = s p,    a² = 1/(1+z²),
ρ = K t = 2(1 + γ p²)/(1 + p² s²),    γ = u + (1−u) s².
```

As `(p, s)` runs over the square, `(K, a)` runs over `K ≥ 1` and `a² ≥ (K+1)/(2K)`. As `u` runs over `[0, 1]`, `ρ` runs over `[2, 4 a² K/(K+1)]`. Let `Φ` be the bracket in `c_* = √t Φ / 3`, and let

```
Slack = Φ² + 9ρ/K − 36 a²/(K+1).
```

A direct expansion gives `c_*^2 − (4λ²/(K+1) − t²) = (t/9) Slack`, and

```
P := 2(A + u B)² − C(1−u) = Slack · ½ (1+p²)² (1 + p² s²)^5,
```

where `A, B, C` are the polynomials in [`test_full_pair_ceiling.py`](../../engine/coherent_bridge/test_full_pair_ceiling.py). The rational factor is positive on the open square, so `Slack ≥ 0` if and only if `P ≥ 0`. The same chart gives `S = A + u B` as a positive multiple of `Φ`, and the Bernstein coefficients of `S` on the unit cube are nonnegative, so `S ≥ 0`, hence `Φ ≥ 0`, hence `c_* ≥ 0`.

`P` is quadratic in `u`: `α₂ = 2B² ≥ 0`, `α₀ = 2A² − C`, `α₁ = 4AB + C`. The constant term `α₀` is the slice `u = 0`, which is `ρ = 2`. In coordinates `y ∈ [0, 1]` and `0 ≤ z ≤ y` it is the polynomial

```
D₂(y, z) = 2(3−y²)²(1−z³)² − 9(1−y⁴)(y²−z²)(1+z²)².
```

Bernstein subdivision certifies `D₂ ≥ 0` off the corner `y, z ≥ 1 − 1/256`. On that corner, with `α = 1−y`, `β = 1−z` and `β ≥ α`, the degree-2 and degree-3 jet is

```
L = 72(2α−β)² − 144(α−β)(4α² + 5αβ − β²),
```

and the degree `≥ 4` remainder is bounded by `M ρ^4` with `ρ = α+β ≤ 1/128` and `M` the weighted sum of absolute coefficients. The inequality `L ≥ M ρ^4` reduces to a quadratic in one variable on `[0, 1/2]`, whose minimum at `ρ = 1/128` is positive and whose value at `ρ = 0` is a square. Thus `D₂ ≥ 0` on the corner as well, so `α₀ ≥ 0`.

Factor `α₁ = p²(s²−1)(1+p²s²) Q₁` and `8B(A+B)+C = p²(1+p²)(s²−1) Q`. For `s ∈ [0, 1)` the signs give: `α₁ ≥ 0` precisely when `Q₁ ≤ 0`, and the discriminant `α₁² − 4α₂α₀` has the sign of `−Q`. The sign chart of `Q(p, ·)` and `Q₁(p, ·)` is constant on each open interval of `p²` between `0`, `7/9`, and the three real roots in `(0, 1)` of the discriminant factors recorded in the test, because a real root in `s` is born only at a discriminant zero and two roots from `Q` and `Q₁` can cross only at a common root, which the resultant excludes on `(0, 1)`. On each such interval the chart says that `Q < 0` forces `Q₁ ≤ 0`. Therefore:

- if `Q ≥ 0`, the discriminant of `P` in `u` is nonpositive and `α₀ ≥ 0`, so `P ≥ 0` for every `u`;
- if `Q < 0`, then `α₁ ≥ 0`, so the vertex in `u` lies at or left of `0`. On `[0, 1]` the quadratic is increasing and its value at `0` is `α₀ ≥ 0`.

Hence `P ≥ 0`, `Slack ≥ 0`, and `c_*^2` meets `4λ²/(K+1) − t²`. Combined with `c ≥ c_* ≥ 0`,

```
4λ² ≤ (K+1)(t² + c²).
```

The polynomial comparisons (Bernstein of `S`, subdivision of `D₂`, the corner jet, and the sign chart) are checked exactly in `test_full_pair_ceiling.py`.

## Claim map

| claim | status |
|---|---|
| `R < η² + 2` for every finite instance; the readout is `‖X‖_op`, so it may leave the port plane | proved. Local Fisher ratio at calibrated `g = 0`, equal allocation, against the best direction in the whole space. Asymptotic reading count for efficient estimation, not a finite-sample error bound |
| `lim (R*(η) − η²) = 2` | proved from the ceiling plus the three-mode branch. Any `C < 2` fails for large `η`, already at `n = 3`. The `−4√2/η` term is the branch, not necessarily the next term of `R*` |
| joint estimate `‖X‖_op ≤ \|a'\| + √K \|q'\|` | not claimed; sufficient for the ceiling, not necessary to the argument |
| `R ≤ 1+η²` on `0 ≤ η ≤ η₀`, on the middle ray through `2√2`, and for incoherent symbols through `2√2` | proved (Theorems 8–10 of [`coactivity-overhead-bound.md`](coactivity-overhead-bound.md)) |
| `R ≤ 1+η²` for every complex port through `2√2`, in every finite dimension | proved ([`small-gap-ratio.md`](small-gap-ratio.md)); the endpoint pair attains equality |
| Lean | `excess_tendsto_of_sandwich`, `constant_below_two_fails`, `branch_excess_tendsto`, `quadratic_cost_tendsto`, `cInf_gt_one`, `joint_estimate_implies_ceiling` in `lean/Mathlib/ObeliskMathlib/Acquisition.lean`. The resolvent identification and the cofactor chart of `R < η² + 2` stay in `test_full_pair_ceiling.py` |
