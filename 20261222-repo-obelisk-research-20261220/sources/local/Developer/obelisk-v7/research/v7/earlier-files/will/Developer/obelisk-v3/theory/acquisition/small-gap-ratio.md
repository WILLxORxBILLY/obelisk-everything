---
title: Sharp Small-Gap Acquisition Ratio in Every Finite Dimension
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/test_small_gap_ratio.py
  - lean/Mathlib/ObeliskMathlib/Acquisition.lean
  - theory/acquisition/coactivity-overhead-bound.md
---

# Sharp small-gap ratio in every finite dimension

**Theorem.** At `g = 0`, for every Hermitian `G` of spectral diameter at most `η ≤ 2√2` and every orthonormal complex pair `e,f` in any finite dimension,

```
R ≤ R_q ≤ 1 + η².
```

The opposite-endpoint pair attains both bounds. Thus both maxima are exactly `1 + η²`, including at `η = 2√2`. The three-mode violations for every larger gap make this threshold sharp for each ratio. See the [coactivity branch](coactivity-overhead-bound.md) and the [full-pair branch](probability-fold.md).

## From a cubic trace to the ratio

Write `T = ef† + fe†`, `P = T²`, and `X + i[G,X] = T`. The nonzero eigenvalues of `T` are `+1,−1`. Let `m = ‖X‖op > 0`, choose the sign of `D = ±X/m` so that `+1` is an eigenvalue, and put

```
H = D + i[G,D] = ±T/m,    l = Tr D²,    s = 1 + η².
```

Then `−I ≤ D ≤ I`, `Tr H³ = 0`, `Tr H² = 2/m²`, and `R_q = 2 Tr H² / l²`. The dimension-independent trace inequality proved below is

```
(3/2)(s Tr D² − Tr H²) ≥ s Tr D³ − Tr H³.                    (1)
```

If `l ≥ 2`, the resolvent in an eigenbasis of `G` gives `Tr H² = Σ (1 + (g_j−g_k)²)|D_jk|² ≤ s l ≤ s l²/2`. Otherwise remove one eigenvalue `+1` of `D` and set `z = √(l−1)`. The other eigenvalues have squared sum `z²`, so each has absolute value at most `z` and their absolute cubes sum to at most `z³`. Therefore `Tr D³ ≥ 1−z³`. The exact factorization

```
4(1−z³) − 3(1+z²)(1−z²) = (1−z)²(3z²+2z+1) ≥ 0
```

gives `Tr D³ ≥ 3l(2−l)/4`. Substitution in (1) gives `s l − Tr H² ≥ s l(2−l)/2`, hence `Tr H² ≤ s l²/2` again. This proves `R_q ≤ s`. The extra term `(Tr PX)²` in the denominator gives `R ≤ R_q`.

For equality take `e,f` on opposite levels separated by `η`. The only nonzero entries of `X` are the two conjugate port coherences of magnitude `1/√s`. Thus `m = 1/√s`, `Tr X² = 2/s` and `Tr(PX) = 0`. At zero gap the same calculation uses any orthonormal pair.

## Integer certificate for the trace inequality

First take `s = 9` and a centered Hermitian `G` with `G² ≤ 2I`. Define `d = D`, `b = iG`, `H = d + bd − db`, and

```
F = (3/2)(9 Tr d² − Tr H²) − 9 Tr d³ + Tr H³.
```

The [certificate](../../engine/coherent_bridge/test_small_gap_ratio.py) lists four integer symmetric matrices `Q` and their word polynomials `W_j(b,d)`. With the sign `σ` and middle factor `B` from each row, the identity is

```
48 F = Σ_blocks Σ_ij Q_ij Tr[(I + σd) W_i† B W_j].
```

| σ | B | Leading principal minors of Q, in order |
|---|---|---|
| +1 | I | 3, 6, 10, 46 |
| −1 | I | 17, 15, 445, 1500, 5480 |
| +1 | 2I + b² | 11, 43, 62, 596 |
| −1 | 2I + b² | 32, 423, 8536, 17936, 52360 |

All four `Q` are positive definite by Sylvester's criterion. Both possible `B` are positive semidefinite because `2I + b² = 2I − G²`. Also `I + σd ≥ 0`. In each block the trace entries are the Hilbert–Schmidt Gram matrix of `B^(1/2) W_j (I + σd)^(1/2)`. Its pairing with the real symmetric positive matrix `Q` is nonnegative. Hence `F ≥ 0`. To verify the identity, the checker distributes both sides as integer words, takes adjoints by reversing words and negating each `b`, and compares all coefficients up to cyclic rotation under the trace. This proves the identity for matrices of every size. Run `python3 engine/coherent_bridge/test_small_gap_ratio.py` from the repository root.

For the full interval, subtract the midpoint of the spectrum from `G`. For `η > 0` write `G = tK` with `t = η/(2√2)` and `K² ≤ 2I`. Set `A = i[K,D]` and let `F(t)` be the left side of (1) minus the right side with `H = D+tA` and `s = 1+8t²`. This is a polynomial of degree at most three. The constant vanishes, and the linear coefficient vanishes since `Tr(DA) = Tr(D²A) = 0` by cyclicity. It follows that

```
F(t) = (t²/2)[(1+t) F(1) + (1−t) F(−1)].
```

The certificate applies to both `K` and `−K`. The two weights are nonnegative for `0 ≤ t ≤ 1`, proving (1). At `η = 0` the commutator vanishes and (1) is equality.

## Scope

The argument controls the sum of the squares of the eigenvalues other than the chosen extremum. It establishes no individual negative-eigenvalue floor. The floor was proved separately, by a pure-state readout and by a dual Riccati probe that also covers repeated spectra and the endpoint. [Floor proof](negative-eigenvalue-floor.md) · [Riccati certificate](unrestricted-threshold.md)

Lean checks the scalar interpolation and tail comparison in `small_gap_cubic_interpolation` and `small_gap_tail_deficit`. The operator inequality (1) rests on the integer word identity and the Gram argument above.
