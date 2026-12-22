---
title: Quadratic Onset of the Worst-Case Acquisition Excess
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/unrestricted-threshold.md
  - theory/acquisition/coactivity-overhead-bound.md
  - theory/acquisition/probability-fold.md
---

# The first excess above the endpoint law is quadratic

At `g=0`, let `w=√(1+η²)` and `δ=w−3`. Let `F` and `Fq` be the supremums of the full-pair and coactivity-only overheads, respectively, over all finite dimensions, symbols and generators of diameter at most `η`. Immediately to the right of the threshold,

```
F(η)−w² = Θ(δ²),             Fq(η)−w² = Θ(δ²)      (δ ↓ 0).
```

The exponent is sharp; this does not say that the two leading coefficients coincide, or even that either normalized excess has a limit. Equivalently the excess is of order `(η−2√2)²`. Both worst-case curves are differentiable **at** the threshold and tangent to `1+η²` there. No analyticity of a dimension-dependent maximizing branch or interchange of limits and supremums is assumed.

## Dimension-free upper bound for every diameter

The envelope below suffices for the quadratic exponent. In the variable `η²−8`, the [tail concentration proof](riccati-onset-coefficient.md) gives `1/96` for the squared dual cost. The [actual readout theorem](sharp-unrestricted-onset.md) gives the strictly smaller sharp coefficients `1/384` and `1/784` by matching the two constructions below.

Use the dual probe from the [unrestricted threshold proof](unrestricted-threshold.md), with `h=η/2`. Its existence does not require simple spectrum, so the envelope covers repeated eigenvalues and arbitrary complex ports. In its notation `r(1+r)≤h²`. Inequalities (3) and (4) there come from the generator norm; their derivation does not require `h²≤2` (only the later inference `r≤1` and scalar closure require it). For `r=0` the cost is one. For `r>0`, set `x=1+2r`, so `1≤x≤w`. The cost `(1+r)(1+Tr Y)` is at most

```
B(x,w) = x + (x²−1)(w²−x²)/(16x).
```

Hence the negative and positive eigenvalue floors in magnitude are at least `1/M(w)`, where `M(w)=max_{1≤x≤w} B(x,w)`. Exactly as in the threshold proof, `Tr X² ≥ ‖X‖²+1/M² ≥ 2‖X‖/M`. Consequently `F ≤ Fq ≤ M(w)²`. This is an upper envelope, not a claim of attainment. Far above threshold, other bounds are better.

Since `16B=(17+w²)x−x³−w²/x`, the second derivative in `x` is negative. For `w≤3` the maximum is `w`, attained at `x=w`. For `w>3` the maximum is at the unique interior critical point

```
x_*² = [17+w² + √((17+w²)²+12w²)]/6.
```

To extract the onset set `u=w−x`. The exact difference is

```
B(w−u,w)−w = u [ (x−1/x)(w+x)/16 − 1 ],    x=w−u.
```

The critical point above is analytic from the right, with `u_*=(9/14)δ+O(δ²)`. Expanding the bracket gives `(3/4)δ−(7/12)u+O((|δ|+|u|)²)`. Thus

```
M(3+δ) = 3+δ + (27/112)δ² + O(δ³),
limsup (Fq(η)−w²)/δ² ≤ 81/56.
```

## Why a three-mode lower bound has the same order

Use the middle-level ray of Theorem 2a of [the coactivity note](coactivity-overhead-bound.md), with squared lean amplitude `z=ε²`. Its growing extremal eigenvalue branch gives the normalized coactivity excess to first order in `z` as `k(w)z`, where `k(w)=2(w²−1)(w−3)/(w²+3)=(4/3)δ+O(δ²)`. At zero lean `Tr(PX)=0`; on this ray it is `O(z)`, so the full-pair normalization changes only at order `z²`. The remainder constants can be taken uniform near `(w,z)=(3,0)`: the signed endpoint eigenvalues `±1/w` are individually simple, the normalized port entries are analytic in `ε,w`, and reversing `ε` is conjugation by the middle-coordinate sign flip. One may use the favorable signed eigenvalue as a lower bound for the norm without differentiating a maximum at a tie. The trace denominator at zero lean is nonzero. Hence for some finite `C>0`, in a fixed right neighborhood of the threshold,

```
R/w² − 1 ≥ [(4/3)δ + O(δ²)]z − C z².
```

Take `z=bδ` with any sufficiently small fixed `b>0`. The coefficient of `δ²` on the right is strictly positive. This proves the required three-mode lower bound for `F`, and thus for `Fq`. The dimension-free upper bound proves the other half. In measurement terms the overhead still has the ordinary linear change of `1+η²`; only the extra cost relative to that benchmark starts quadratically.

**Explicit constants on this ray.** For `w=3`, write `S=Tr X²`, `C=Tr(PX)`, `J=det X`. Substitution of the normalized ports of Theorem 9 into the three-by-three resolvent gives, up to terms `O(z³)`,

```
S=2/9+8z/9−40z²/81,    C=40z/27−104z²/27,    J=4z/27−116z²/243.
```

The positive simple root of `λ³−Sλ/2−J=0` starts at `1/3`; it realizes the norm for small positive `z` since `J>0` there. Inserting it into the ratios, and using the mixed `δz` coefficient `w² k(w)/δ → 12`, gives the joint expansions

```
Rq−w² = 12δz−384z² + O((|δ|+z)³),
R −w² = 12δz−784z² + O((|δ|+z)³).
```

Thus `z=δ/64` gives `liminf (Fq−w²)/δ² ≥ 3/32`, and `z=3δ/392` gives `liminf (F−w²)/δ² ≥ 9/196`. These are separately tuned lower bounds, not supremum coefficients. The [symbolic checks](../../engine/coherent_bridge/test_quadratic_threshold_onset.py) reconstruct `S,C,J` from the ports, rather than treating the fitted growth of any optimizer as an expansion.
