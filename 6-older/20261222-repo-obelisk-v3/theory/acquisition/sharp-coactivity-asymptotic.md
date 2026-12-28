---
title: Sharp Coactivity-Only Asymptotic (c_∞ = (3+2√2)/4)
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/coactivity-overhead-bound.md
  - engine/coherent_bridge/coactivity_overhead.py
  - engine/coherent_bridge/test_coactivity_overhead.py
breaks_ceilings: []
---

# Sharp Coactivity-Only Asymptotic

Founder-verified compression of Theorem 3 in [`coactivity-overhead-bound.md`](coactivity-overhead-bound.md). This is the contrast-only step of the chain in [`probability-fold.md`](probability-fold.md). The full pair, which also keeps the total, is [`full-pair-ceiling.md`](full-pair-ceiling.md).

The scalar maximum is `cInf_ratio` and `cInf_attained` in [`Acquisition.lean`](../../lean/Mathlib/ObeliskMathlib/Acquisition.lean).

## Settled statement

With `𝓛(0) = 4 ‖X‖_op² / (Tr X²)²` the coactivity-only overhead at zero coupling,

```
lim_{η → ∞}  (sup 𝓛(0)) / η²  =  c_∞  =  (3 + 2√2)/4  ≈ 1.45710678.
```

## Key steps (independently checked)

1. With `m_jl = 1 + (θ_j − θ_l)²`,
   ```
   Σ_{j,l} m_jl |X_jl|² = ‖T‖_F² = 2.
   ```
2. For a top eigenvector `b` of `X`,
   ```
   Σ_{j,l} |b_j|² |b_l|² (m_jl − 1) = 2 Var_{|b|²}(θ) ≤ (s − 1)/2,      s = 1 + η².
   ```
3. Affine weights `w_jl ∈ [t, 1]` and weighted Cauchy–Schwarz give the scalar bound `U(s)`.
4. Its limiting scalar maximization is
   ```
   max_{0 ≤ t ≤ 1} (1 + t)² / (1 + t²)² = (3 + 2√2)/4,
   ```
   attained at `t = √2 − 1`.
5. The explicit comb approaches that value from below.

## What this prices

`c_∞ ≈ 1.457` is the leading coefficient of the worst-case coactivity-only ratio as `η → ∞`. It is not a penalty paid by every instance. Keeping the total alongside the contrast changes that leading worst-case coefficient from `c_∞` to `1`. The quadratic cost remains: `R*(η) = η² + 2 + o(1)`, against the best direction in the whole space ([`full-pair-ceiling.md`](full-pair-ceiling.md)).

```
R(G, e, f) = 4 ‖X‖_op² / [ (Tr X²)² + (Tr(P X))² ].
```

## Full-pair status

The exact real witness at `n = 3`, `η = 5` proves `R > 1 + η²`. The ceiling and that three-mode branch give `lim_{η → ∞} (R*(η) − η²) = 2`. The `−4√2/η` term is the exhibited branch, not necessarily the next term of the supremum.

Both ratios have maximum `1 + η²` on `0 ≤ η ≤ 2√2` in every finite dimension. The opposite-endpoint pair attains equality. See the [small-gap ratio theorem](small-gap-ratio.md). For `δ = η² − 8 ↓ 0`, the two supremums exceed `1 + η²` by `δ²/384 + o(δ²)` and `δ²/784 + o(δ²)`, respectively (coactivity only, then full pair; [sharp unrestricted onset](sharp-unrestricted-onset.md)). These are threshold coefficients, not large-gap coefficients.
