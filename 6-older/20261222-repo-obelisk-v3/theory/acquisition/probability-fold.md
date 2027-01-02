---
title: Probability Fold of Two Gaussian Ports (Signed Contrast, Sufficient Fraction and Total, and the Channel the Coactivity Statistic Drops)
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/probability_fold.py
  - engine/coherent_bridge/test_probability_fold.py
  - theory/acquisition/coactivity-overhead-bound.md
  - theory/acquisition/sharp-coactivity-asymptotic.md
  - theory/acquisition/full-pair-ceiling.md
  - theory/dynamics/noisy-memory-contract.md
  - theory/acquisition/temporal-fold.md
breaks_ceilings: []
---

# Probability Fold of Two Gaussian Ports

The sum port and the difference port are centered Gaussians,

```
V+ = a + q,        V- = a - q,        r = q / a,        |r| < 1.
```

`a` is their common level, including a common detector floor. `q` is the signed coactivity. Two exact reductions follow, and they do different jobs. A coin with success probability `(1 + r) / 2` carries the contrast and, with one fixed asymmetric reference, its sign. The fraction of the energy and the total energy together carry the whole likelihood. Ordinary binary entropy does neither job on its own.

The acquisition chain at calibrated `g = 0`, equal allocation, against the best direction in the whole space, is local Fisher information. It is the asymptotic reading count for efficient estimation, not a finite-sample error bound. Contrast alone, `q`, has worst-case leading coefficient `(3+2√2)/4 ≈ 1.457` ([`sharp-coactivity-asymptotic.md`](sharp-coactivity-asymptotic.md), from [`coactivity-overhead-bound.md`](coactivity-overhead-bound.md)). Keeping the total as well, the pair `(U, V)`, changes that coefficient to `1` and leaves the quadratic cost in place: `lim (R*(η) − η²) = 2` ([`full-pair-ceiling.md`](full-pair-ceiling.md)). The estimator that inverts only the coactivity identity is [`coactivity-acquisition.md`](../dynamics/coactivity-acquisition.md). The likelihood the ceiling prices is the one that also keeps `U` and `V`.

## 1. The contrast is a probability

Take two fresh readings on each port and set `U = Y+1² + Y+2²`, `V = Y-1² + Y-2²`. Then

```
P(U > V) = (1 + r) / 2.
```

*Proof.* `U / V+` and `V / V-` are independent `χ²` variables with two degrees of freedom, so `U` and `V` are independent exponentials with means `2 V+` and `2 V-`. For independent exponentials the one with mean `μ` exceeds the one with mean `ν` with probability `μ / (μ + ν)`. The factors of 2 cancel, and `V+ / (V+ + V-) = (1 + r) / 2`. ∎

So `r = -0.2, 0, +0.2` are the coins `40%`, `50%`, `60%`. Variances `2.4` and `1.6` are `a = 2`, `q = 0.4`, `r = 0.2`, and plus wins with probability `0.6`. Each comparison spends four readings. Repeating it gives a binomial count for `p`, and `r = 2p - 1`.

One reading on each side is not this coin. A single square is `χ²` with one degree of freedom, and the comparison probability is not `(1 + r) / 2`.

## 2. Entropy loses the side. One asymmetric reference keeps it

`H₂(0.6) = H₂(0.4)`. The deficit from a fair coin is even in `r`:

```
1 - H₂((1 + r) / 2) = r² / (2 ln 2) + O(r⁴).
```

*Proof.* `H₂ = h / ln 2` with `h` the entropy in nats. `h''(p) = -1 / (p(1 - p))`, so `h''(1/2) = -4` and `H₂''(1/2) = -4 / ln 2`. Set `p = 1/2 + r/2`. The first derivative vanishes at a fair coin, and the second derivative contributes `r² / (2 ln 2)`. ∎

The deficit starts at second order and treats the two sides alike. That is the whole content of "entropy cannot see the sign."

The signed comparison against two fixed references does see it. Let `Δ` be the difference of base-two KL divergences from the inferred coin to `Bern(1/4)` and to `Bern(3/4)`:

```
Δ = D₂(P ‖ Bern(1/4)) - D₂(P ‖ Bern(3/4)) = (2p - 1) log₂ 3 = r log₂ 3.
```

*Proof.* `D₂(Bern(p) ‖ Bern(q)) = p log₂(p/q) + (1 - p) log₂((1 - p)/(1 - q))`. Subtracting the two references, the terms in `p log p` cancel and what remains is `p log₂ 3 - (1 - p) log₂ 3`. ∎

Scoring a plus win as `+log₂ 3` and a minus win as `-log₂ 3`, the average estimates `Δ`. No density is reconstructed.

| coin | entropy deficit | signed contrast |
|---|---:|---:|
| 40/60 | 0.029049 bits | -0.316993 bits |
| 50/50 | 0 | 0 |
| 60/40 | 0.029049 bits | +0.316993 bits |

`Δ` is already a bijection from the coin to the contrast. Binary entropy is not needed to recover `r`, and it is a bad carrier for a small `r`: it is flat at its maximum, so rounding it and then inverting loses the imbalance. The signed score is the linear object. Entropy is the quadratic object.

## 3. The fraction and the total keep the likelihood

With `m` readings on each port, let `U` and `V` be the sums of squares and

```
R = U / (U + V),        S = U + V.
```

Then `U = R S` and `V = (1 - R) S`. The log likelihood of centered normal readings is

```
- (m/2) log(2 π V+) - U / (2 V+) - (m/2) log(2 π V-) - V / (2 V-).
```

It depends on the readings only through `U` and `V`. So `(R, S)` preserves every likelihood comparison between candidate pairs `(a, q)`, at every sample size. This is sufficiency, not a moment approximation.

`(H₂(R), sign(R - 1/2), S)` is an invertible encoding of the same record, because `H₂` is one-to-one on `[1/2, 1]`. It is the fragile encoding of §2. Store `R` and `S`.

Replacing `Y` by `Y²` drops the sign of a centered Gaussian. That sign is a fair coin independent of `Y²`, so the fold drops one bit of description and no information about the variance.

### What the fraction keeps, once the scale is unknown

`R` does not depend on `a`. Its Fisher information for `r`, and the efficient information in the full sample when `a` is a nuisance, are

```
F(R) = m² / ((m + 1) (1 - r²)²),        F_eff = m / (1 - r²)².
```

The ratio is `m / (m + 1)` at every allowed `r`.

| readings on each port | total readings | fraction of efficient contrast information in `R` |
|---:|---:|---:|
| 1 | 2 | 1/2 |
| 2 | 4 | 2/3 |
| 9 | 18 | 9/10 |
| 99 | 198 | 99/100 |

These are Fisher ratios, not fractions of Shannon bits. The four-reading comparison bit of §1 has Fisher `1 / (1 - r²)` per trial. At balance the efficient information of those four readings is `2`, so the bit keeps half. Away from balance it keeps `(1 - r²) / 2`, which is less.

*Proof of `F_eff`.* One centered normal has Fisher `1 / (2 v²)` for its variance. With `m` readings, `V+ = a(1 + r)` and `V- = a(1 - r)` contribute `m / (2 V+²)` and `m / (2 V-²)`. Transforming to `(a, r)` gives

```
F_aa = m / a²,        F_ar = - m r / (a (1 - r²)),        F_rr = m (1 + r²) / (1 - r²)².
```

The Schur complement for `r` is `F_rr - F_ar² / F_aa = m / (1 - r²)²`. At `r = 0` the cross term vanishes, so an unknown scale costs nothing there. ∎

*Proof of `F(R)`.* Let `W₁, W₂` be i.i.d. `χ²_m` and `ρ = (1 + r) / (1 - r)`. Then `R = ρ W₁ / (ρ W₁ + W₂)`. Differentiating the log density of `R` produces the score

```
s = [m / (1 - r²)] t,        t = (Z - 1) / (Z + 1),        Z = W₁ / W₂.
```

`Z` does not depend on `r`. With `B = W₁ / (W₁ + W₂) ~ Beta(m/2, m/2)`, one has `t = 2B - 1` and `E[t] = 0`. The beta variance `m² / (4 m² (m + 1))` gives `E[t²] = 1 / (m + 1)`. Therefore `F(R) = m² / ((m + 1) (1 - r²)²)`. ∎

Keeping only `R` loses `I(G; S | R)`. In general, if `Z` is a function of the readings `D`,

```
I(G; D) - I(G; Z) = I(G; D | Z),
```

and the local form of the same gap is the expected conditional variance of the likelihood score given `Z`. Sufficiency is the case where that gap is zero. `(R, S)` is that case. `R` alone is not.

## 4. The channel the coactivity statistic drops

For one centered port, `h = (1/2) log(2 π e V)` in nats and the Fisher information of one reading is

```
F = (1/2) (V' / V)² = 2 (h')².
```

On the sum and difference ports, equal allocation, the information per reading is `(F+ + F-) / 2`. At a balanced point, `V+ = V- = a`, this splits:

```
F_pair = (q'² + a'²) / (2 a²),        F_q = q'² / (2 a²),        F_common = a'² / (2 a²).
```

`F_q` is the coactivity-only estimator. `F_common` is what it drops. The best single port, with `C'` of operator norm `x₁`, has `F* = x₁² / (2 a²)`. The two overheads against that port are

```
L_q = x₁² / q'²,        L_pair = x₁² / (q'² + a'²).
```

*Why `L_pair ≥ 1`.* At balance, `u± = (e ± f) / √2` satisfy `u+† C' u+ = a' + q'` and `u-† C' u- = a' - q'`. So `a'² + q'²` is half the sum of the squares of those two quadratic forms. Each is at most `x₁` in absolute value, and half the sum of the squares is at most `x₁²`. ∎

An equal detector floor cancels in `V+ - V-`, so it does not have to be known to estimate `q`. It remains inside `a`, and it does not cancel from `S`.

`q(g)` itself is strictly increasing for the isotropic driving `2 k₀ c I`, `c > 0`, whether or not `H` commutes with the damping. The identity `q' ≥ 0` is [`noisy-memory-contract.md`](../dynamics/noisy-memory-contract.md) §2.2. Strictness: `q' ≥ (1/2) Tr(D S²)` with `D` positive definite and `S` Hermitian, so `Tr(D S²) = 0` forces `S = 0`, which forces the coupling template `T = 0`.

## 5. The full-pair overhead at zero coupling

[`coactivity-overhead-bound.md`](coactivity-overhead-bound.md) bounds the coactivity-only overhead `L_q` at `g = 0`. The constant `((1 + √2) / 2)² ≈ 1.457` is the leading worst-case coefficient of that ratio as the gap grows. It is not a penalty on every instance, and it is not the full-pair overhead. Keeping the total alongside the contrast changes that leading worst-case coefficient from `1.457` to `1`. It does not remove the quadratic cost. The comparison is against the best single direction in the whole space. Setting `G = H / (2 k₀)` with spectral diameter at most `η = h / k₀` and `s = 1 + η²`, the zero-coupling derivative `X` solves `X + i[G, X] = T` (`T = e f† + f e†`, `P = e e† + f f† = T²`), and the full-pair ratio is

```
L_pair(0) = R(G, e, f) = 4 ‖X‖_op² / [ (Tr X²)² + (Tr(P X))² ].
```

On the comb at `h = 30 k₀` with 12 middle levels, `|a'|` is about `8.9 |q'|` and `L_pair(0)` drops from `1.14 s` to about `13`. Does retaining the total restore `sup R(G, e, f) = 1 + η²` across every dimension `n ≥ 2`? **No. It fails for all `η > 2√2`, already at `n = 3`.** What it does change is the leading worst-case coefficient, from `(3+2√2)/4` down to `1`. The overhead is still asymptotic to `η²`.

### Structural mechanism and the escaping channel

Write the declared-plane compression `M := P X P = m₀ I₂ + m_x σ_x + m_y σ_y + m_z σ_z` on `span{e, f}`. Since `Tr([G, X]) = 0` and `Tr(X [G, X]) = 0`, testing `X + i[G, X] = T` against `1` and `X` gives `Tr(X) = 0` and `Tr(X²) = Tr(T X) = 2 m_x = 2 q'`, while `Tr(P X) = 2 m₀ = 2 a'`. In the sum/difference basis `u± = (e ± f) / √2`,

```
M_{u+, u-} = [ m₀ + m_x        m_z + i m_y ]
             [ m_z - i m_y     m₀ - m_x    ],        R(G, e, f) = ‖X‖_op² / (m₀² + m_x²),
```

with Frobenius conservation (`Q := I - P`)

```
m₀² + m_x² + m_y² + m_z² + ‖P X Q‖_F² + ½ ‖Q X Q‖_F² = m_x ≥ 1 / (1 + η²).
```

Both retained scalars `(R, S)` see only the diagonal `m₀ ± m_x` of `M_{u+, u-}`; the **off-diagonal cross-port coherence** `z_{+-} := u_+† X u_- = m_z + i m_y = ½(e† X e - f† X f) - i Im(e† X f)` and the hidden-mode block `P X Q` escape completely. At `n = 2`, `P = I₂` forces `2 m₀ = Tr(X) = 0` and `Q = 0`, locking `X`'s spectrum to `±√m_x` so `R(G, e, f) = 1 / m_x ≤ 1 + η²`. For `n ≥ 3`, weak coherent occupation of an interior eigenvalue dumps opposite trace `Tr(Q X) = -2 m₀` into `Q`, unlocking `m₀ = O(η⁻³)` while `|z_{+-}| = O(η⁻¹)`. The linear cross term `2 |m₀| |z_{+-}|` in `‖X‖_op²` (plus Rayleigh–Schrödinger repulsion through `P X Q`) outruns the quadratic denominator penalty `m₀²`, producing a positive excess approaching `+1` as `η → ∞`.

To close the declared-plane gap completely, one needs **both remaining** mutually unbiased bases of `span{e, f}` (`{e, f}` for `m_z` and `(e ± i f) / √2` for `m_y`, not just one of them, since rotating inside `span{e, f}` trades `m_y` and `m_z`): equal allocation across all three MUBs collects `m₀² + (m_x² + m_y² + m_z²)/3` and caps `‖P X P‖_op²` at `≤ 4` times that Fisher rate for every `η ≥ 0` (`(|m₀| + r)² ≤ 4(m₀² + r²/3)`). By contrast, against an unrestricted ambient port in `ℂⁿ` (`n ≥ 3`), `G = (η/2)(e w† + w e†)` sets `m₀ = m_y = m_z = 0`, `m_x = 1/(1 + η²/4)`, and parks the `O(η⁻¹)` signal in `P X Q`, giving `‖X‖_op² / [m₀² + (m_x² + m_y² + m_z²)/3] = 3(1 + η²/4)`: no readout confined to `span{e, f}` can see hidden-mode coherences directly.

### Theorem (Certified failure above `2√2`, sharp asymptotics, and corrected bounds)

Let `R*(η) := sup_{n ≥ 2, diam σ(G) ≤ η, e ⊥ f} R(G, e, f)`. Then:

1. **Exact `n = 2` bound:** For `n = 2`, `sup_{G, e, f} R(G, e, f) = 1 + η²` for every `η ≥ 0`.
2. **Certified counterexample (`n = 3, η = 5`):** On `G = diag(-η/2, 0, η/2)` with `e = (1, 0, 1)ᵀ / √2` and `f = (i c / √2, s, -i c / √2)ᵀ` (`c² + s² = 1`),
   ```
   Tr(X²) = 2c²/(1 + η²) + 8s²/(4 + η²),    Tr(PX) = 3cs²η³ / [(1 + η²)(4 + η²)],    det(X) = 4cs²η³ / [(1 + η²)(4 + η²)²].
   ```
   At `η = 5`, `s² = 1/200`, `c² = 199/200`, exact rational arithmetic gives `S = Tr(X²) = 235/3016`, `(Tr PX)² = 1791/291,080,192`, and `det(X)² = 199/15,299,902,592`. Setting `y* = (26/4)(S² + (Tr PX)²)` gives `y* - S/2 = 24,351/44,781,568 > 0` and `y*(y* - S/2)² < det(X)²`; by strict monotonicity of `y(y - S/2)²` on `[S/2, ∞)`, `‖X‖_op² > y*`, certifying `R(G, e, f) = 26.0196283… > 26 = 1 + η²`. Complex phases in `(e, f)` are not required either: the purely real pair `e = (50, 1, 0)ᵀ / √2501`, `f = (-1, 50, 2500)ᵀ / √6,252,501` on `G = diag(0, 5/2, 5)` gives `R(G, e, f) = 26.0099124176… > 26`, because `(1 + i(θ_j - θ_k))⁻¹` generates the quadrature phase internally.
3. **Bifurcation threshold `η_c = 2√2` and `η → ∞` asymptotics:** Perturbing `e⁽⁰⁾ = (1, 0, 1)ᵀ / √2`, `f⁽⁰⁾ = i(1, 0, -1)ᵀ / √2` on `G = diag(-η/2, 0, η/2)` into `|1⟩` with real amplitudes `(α, β)` (orthogonalizing `f` against `e`), `(Tr PX)² = O(4)` vanishes at second order and `R(G, e, f)/(1 + η²) - 1 = (α, β) Q_{2×2}(η) (α, β)ᵀ + O(4)`, where
   ```
   Tr Q_{2×2}(η) = -6η² / (4 + η²),    det Q_{2×2}(η) = η⁴(8 - η²) / (4 + η²)²,    λ_max(Q_{2×2}) = η²(√(1 + η²) - 3) / (4 + η²),
   ```
   which is strictly positive iff `η > 2√2`. *(Note: negative definiteness of the second variation for `η < 2√2` is local stability of the two-mode endpoint. Global maximality through `2√2` follows from the dimension-free [cubic trace proof](small-gap-ratio.md).)* Choosing `α = 2⁻¹/⁴ η⁻³/²` and `β = -2⁺¹/⁴ η⁻³/²` yields `R(G, e, f) - (1 + η²) = (2 a₀ b₀ - a₀² b₀²) - (2 b₀² + 4 a₀²)/η + O(η⁻²)` at `a₀ = 2⁻¹/⁴, b₀ = 2¹/⁴`, proving
   ```
   R*(η) ≥ η² + 2 - 4√2 / η + O(η⁻²)        (η → ∞).
   ```
   The `−4√2/η` term is this branch. Together with the ceiling `R* < η² + 2` it yields `lim (R*(η) − η²) = 2`. It need not be the next term of the supremum. *(The `√2` factors in `2√2` and `4√2` come from `(1 + i η/2)⁻¹` resolvent algebra and AM–GM, with no proved connection to the cone's 45° geometric `√2`.)*
4. **Proved dimension-independent upper bounds:**
   - *Declared-plane bound:* From `m₀² + (m_x² + m_y² + m_z²) ≤ m_x`, setting `|m₀| = √m_x sin θ` and `ϕ = 2θ` gives `‖P X P‖_op² / (m₀² + m_x²) ≤ 2(1 + sin ϕ) / (1 + 2m_x - cos ϕ) ≤ 1/m_x + 1/(1 + m_x)`, hence for every `n ≥ 2`,
     ```
     4 ‖P X P‖_op² / [ (Tr X²)² + (Tr(P X))² ] ≤ 1 + η² + (1 + η²) / (2 + η²) < 2 + η².
     ```
   - *Full-space bound:* Since `Tr(X) = 0`, Cauchy–Schwarz on the remaining `n - 1` eigenvalues gives `Tr(X²) ≥ (n / (n - 1)) ‖X‖_op²`. Combining with `Tr(X²) ≥ 2 / (1 + η²)` and `R(G, e, f) ≤ L_q(0) ≤ U(1 + η²)` gives
     ```
     R(G, e, f) ≤ min{ U(1 + η²),  2(n - 1)/n · (1 + η²) } < 2(1 + η²).
     ```
5. **Trace reduction.** `Tr(X) = 0`, so the eigenvalue `λ = ‖X‖_op` and the other `n − 1` eigenvalues, which sum to `−λ`, give `y = Tr(X²) ≥ λ² + λ²/(n−1)`. Hence `λ² ≤ ((n−1)/n) y` and, with `y = 2 q'`,
   ```
   R = 4 λ² / (y² + (Tr P X)²) ≤ 4(n−1) / (n y).
   ```
   The floor `y ≥ 2/s` returns the known `R ≤ 2(n−1)s/n`. The two-mode ceiling is forced as soon as `y ≥ 4(n−1)/(n s)`. For `n = 2` that threshold equals the floor `2/s`, so no two-level symbol exceeds `1 + η²`. For `n ≥ 3` a ratio above `1 + η²` is possible only in the band `2/s ≤ y < 4(n−1)/(n s)`. At `n = 3` the upper end is `8/(3s)`, one third the width of the band `y < 4/s` that uses only `λ² ≤ y`. The real `η = 5` witness is inside it: `y ≈ 0.0771`, while `2/s ≈ 0.0769` and `8/(3s) ≈ 0.1026`.

### Full-space ceiling `R ≤ 2 + η²`

Proved, in every dimension, for a readout anywhere in the ambient space. The argument is the trace inequality in [`full-pair-ceiling.md`](full-pair-ceiling.md), not the joint estimate `‖X‖_op ≤ |a'| + √s |q'|`. That estimate is stronger: Cauchy–Schwarz would turn it into the ceiling, but the proof does not establish it, and a counterexample to it would not by itself refute the ceiling. What the trace argument uses is `‖X‖_op` itself, so directions outside `span{e, f}` are included.

The declared-plane half is the separate bound below. With `r² = m_x² + m_y² + m_z²` and `q' = m_x`, `a' = m_0`, the conservation identity gives `r² ≤ q' − a'²`. The eigenvalues of `P X P` are `a' ± r`, so

```
‖P X P‖_op = |a'| + r ≤ |a'| + √(q' − a'²) ≤ |a'| + √q' ≤ |a'| + √s |q'|,
```

where the last step is `q' ≥ 1/s`. Equality holds on the two-mode symbol: `a' = 0`, `q' = 1/s`, `r = 1/√s`, and both sides equal `1/√s = ‖X‖_op`. The same comparison with `‖X‖_op` in place of `‖P X P‖_op` is the joint estimate above. It is not how the ceiling is proved.

The additive `2` is sharp from below. The real family `e₀ = (1, r, 0)`, `f₀ = (r², −r, 1)` with `r² = η⁻³` gives `R(η) = η² + 2 − 6 η⁻¹ + O(η⁻²)`, and the analytic branch of item 3 reaches `η² + 2 − 4√2/η`.

Discarding `(Tr PX)²` does not restore a multiplicative `η²` law. For `n = m+2` and the symmetric real comb with mass `u_m* = √(1 + m/(m+2)) − 1` on the interior,

```
lim_{η→∞} R_coact(η) / (1+η²) = (1+u_m*)² / (1 + (1+2/m)(u_m*)²)²,
```

which is `7/12 + 1/√3 ≈ 1.1607` at `n = 3` and rises to `c_∞ = (3+2√2)/4` as `n → ∞`. On that family `Tr(PX) = Θ(η⁻¹)`, so the full-pair ratio stays bounded while the contrast-only ratio grows like `η²`. That family is not the worst full-pair case. The worst case still grows like `η²`, with leading coefficient `1`.

Below the threshold the leakage goes the other way. For `G = η H` with `‖H‖_op ≤ 1/2`,

```
R(G, e, f) ≤ 1 + η² − 2 max(p₊, p₋) η² + O(η³),
```

where `p± = ‖P_⊥ H u±‖²`. Auxiliary modes lower `R` at small `η`. Both maxima equal `1 + η²` in every finite dimension on `0 ≤ η ≤ 2√2` ([`small-gap-ratio.md`](small-gap-ratio.md), [`unrestricted-threshold.md`](unrestricted-threshold.md)). The [negative-eigenvalue floor](negative-eigenvalue-floor.md) holds throughout the same interval, including repeated spectra and the endpoint. A symbol that breaks the floor need not break `R`. Just above threshold, the full-pair supremum exceeds `1 + η²` by `δ²/784 + o(δ²)` for `δ = η² − 8 ↓ 0` ([sharp unrestricted onset](sharp-unrestricted-onset.md)).

**Further rational witnesses, all certified by `det(X₀)² > L_req² (L_req² − ½ Tr(X₀²))²`.** On `G = diag(−η/2, 0, η/2)`, with `e₀ = (1, r, 0)`, `f₀ = (−r z, z, 1)`:

| `η` | `(r, z)` | `R` | excess |
|---|---|---|---|
| `6` | `(1/25, (−4+3i)/125)` | `37.19052956…` | `+0.19053` |
| `6` | `(1/25, −1/25)` | `37.08251853…` | `+0.08252` |
| `3` | `(1/30, (−5+12i)/390)` | `10.00114870…` | `+0.001149` |

The middle row is real. The last row is the first certified violation above `2√2`. Complex phases are not required.

### The disk

Center `G = H / (2 k₀)` so its eigenvalues lie in an interval of length `η` centered at `0`. Then `‖G‖ ≤ η/2`. Let `T = uu† - vv†` with `u, v` orthonormal, and let `b` be any unit vector. Write

```
x = |⟨b, u⟩|²,        y = |⟨b, v⟩|²,        x + y ≤ 1,
```

and let `f(t) = ⟨b, e^{-i G t} T e^{i G t} b⟩`, so `f(0) = x - y`.

**Disk.** `f(0)² + (f'(0) / η)² ≤ 1`.

*Proof.* `G u = θ u + w` with `θ = ⟨u, G u⟩` real, `w ⊥ u` and `‖w‖ ≤ η/2`, because `‖G u‖ ≤ η/2`. Then

```
Im( conj(⟨b, u⟩) ⟨b, G u⟩ ) = Im( conj(⟨b, u⟩) ⟨b_⊥, w⟩ ),
```

and the right side is at most `(η/2) √(x(1 - x))`. The same bound holds for `v`, with `y`. Differentiating the orbit gives

```
f'(0) = 2 (I_u - I_v),
```

where `I_u` is that imaginary part, so `|f'(0)| / η ≤ √(x(1 - x)) + √(y(1 - y))`. The claim reduces to the scalar inequality

```
(x - y)² + (√(x(1 - x)) + √(y(1 - y)))² ≤ 1
```

for `x, y ≥ 0` and `s_0 = x + y ≤ 1`. Set `d = x - y` and `u = s_0² - d²`. The left side equals

```
s_0 - u/2 + (1/2) √(u (u + 4(1 - s_0))).
```

The square root is at most `u + 2(1 - s_0)`, because `(u + 2(1 - s_0))²` exceeds the radicand by `4(1 - s_0)²`. Hence the expression is at most `s_0 + (1 - s_0) = 1`. ∎

### The chord

Let `S_ch = T - i[G, T]`. This is Hermitian, and `b† S_ch b = f(0) + f'(0)`. The disk and Cauchy–Schwarz give

```
|f(0) + f'(0)| = |f(0) + η (f'(0)/η)| ≤ √(1 + η²) √(f(0)² + (f'(0)/η)²) ≤ √s,
```

so `‖S_ch‖_op ≤ √s`. Splitting the multiplier as

```
1/(1 + iδ) = (1 - iδ)/s + (η² - δ²)/(s (1 + iδ)),        |δ| ≤ η,
```

writes `X = S_ch / s + W`, where the chord `S_ch / s` satisfies `‖S_ch / s‖_op ≤ 1/√s ≤ √s |q'|` (since `q' ≥ 1/s`). However, `‖W‖_op` is not separately bounded by `|a'| + √s (q' - 1/s)` (on small-detuning ports `‖W‖_op` is much larger because `b† (S_ch / s) b = O(1/s)` rather than `1/√s` there), so closing `‖X‖_op ≤ |a'| + √s |q'|` requires bounding both pieces on the same eigenvector `b`.

## 6. Two phases, when the covariance is not circular

A homodyne at phase `0` and an independent homodyne at phase `π/2`, on the same port direction, have state variances whose average equals `b† C b`. The anomalous covariance `Z` moves the two phases in opposite directions and cancels in the average. Feeding `(Y₀, Y_{π/2})` into the fold as one effective reading therefore costs two physical readings, and it discards whatever else the phase-resolved record contained. A claim that the fold is optimal for the physical experiment has to be made against that richer record.

The same coin is not tied to two ports. On one port of `A(g) = k I + (−g + iΩ) T`, a settled reading is blind to `sign g`, and a later phase-`π/2` reading is not. After each reading is divided by its own standard deviation, `Pr(plus wins | g) = (1 + r_g)/2` with `r_{−g} = −r_g` ([`temporal-fold.md`](temporal-fold.md)).

## 7. Claim map

| claim | status |
|---|---|
| `P(U > V) = (1 + r) / 2` for two squares on each side | proved; simulated at `r = 0.2`, 40,000 trials, within `0.01` of `0.6` |
| `Δ = r log₂ 3`, entropy deficit even and quadratic | proved; table values checked |
| `(R, S)` sufficient for the centered two-port likelihood | proved; raw and folded log likelihoods agree |
| `F(R) / F_eff = m / (m + 1)` for every `r` | proved |
| comparison bit keeps half the efficient information at balance | proved |
| `F = 2 (h')²`, and `a'² + q'² ≤ x₁²` at balance | proved |
| two-mode `a'(0) = 0`, so `L_pair(0) = 1 + h²/k₀²` on the detuned family | proved (`P = I₂ ⇒ m₀ = 0`, symmetric `±λ` spectrum) |
| comb: the factor `1.457` is mostly the dropped common-power channel | checked at `h = 30 k₀`; coactivity-only asymptotic `c_∞ = (3+2√2)/4` proved ([`sharp-coactivity-asymptotic.md`](sharp-coactivity-asymptotic.md)) |
| certified rational witness at `n = 3, η = 5` (`s² = 1/200`) giving `R = 26.0196283… > 26`, and real witness `(50, 1, 0)/√2501`, `(-1, 50, 2500)/√6252501` on `diag(0, 5/2, 5)` giving `R = 26.0099124… > 26` | proved by exact rational arithmetic (`Fraction` test) and direct evaluation |
| `lim (R*(η) − η²) = 2` | proved from `R* < η² + 2` and the three-mode branch. The `−4√2/η` coefficient is that branch, not necessarily the next term of `R*`. For `0 ≤ η ≤ 2√2`, `R* = 1 + η²` ([`small-gap-ratio.md`](small-gap-ratio.md), [`unrestricted-threshold.md`](unrestricted-threshold.md)) |
| declared-plane bound `4 ‖P X P‖_op² / Den ≤ 1 + η² + (1 + η²)/(2 + η²) < 2 + η²` | proved; checked on 60 random instances |
| unconditional full-space bound `R(G, e, f) ≤ min{U(1 + η²), 2(n - 1)/n · (1 + η²)} < 2(1 + η²)` | proved; checked on 60 random instances |
| disk `f(0)² + (f'/η)² ≤ 1`, and the chord is at most `1/√s` | proved |
| plane half of the norm comparison, `‖P X P‖_op ≤ \|a'\| + √s \|q'\|` | proved from the conservation identity and `q' ≥ 1/s`; equality on the two-mode symbol |
| trace reduction: `y ≥ 4(n−1)/(n s)` implies `R ≤ s` | proved (`Tr X = 0` gives `λ² ≤ ((n−1)/n) y`, so `R ≤ 4(n−1)/(n y)`); for `n = 2` the threshold is the floor and the band is empty; for `n ≥ 3` this reduction alone leaves `2/s ≤ y < 4(n−1)/(n s)` |
| full-space `R < η² + 2`, readout anywhere in `ℂⁿ`, and `lim (R* − η²) = 2` | proved ([`full-pair-ceiling.md`](full-pair-ceiling.md)). The `O(η⁻¹)` term of a branch is not the next term of `R*`. The joint estimate `‖X‖_op ≤ \|a'\| + √s \|q'\|` is not the argument |
| both ratios equal `1 + η²` on `0 ≤ η ≤ η₀` | proved (Theorem 8 of [`coactivity-overhead-bound.md`](coactivity-overhead-bound.md)); `η₀` solves `η⁶ + 16η² − 64 = 0` |
| `R ≤ 1 + η²` on the middle ray and for incoherent symbols, through `η = 2√2` | proved (Theorems 9 and 10 of [`coactivity-overhead-bound.md`](coactivity-overhead-bound.md)) |
| `R ≤ 1 + η²` for every complex port on `η₀ < η ≤ 2√2` | proved in every finite dimension, including repeated spectra and the endpoint ([`small-gap-ratio.md`](small-gap-ratio.md), [`unrestricted-threshold.md`](unrestricted-threshold.md)) |
| dropping `(Tr PX)²`, or comparing Laplace transforms of harmonics of frequency at most `η`, proves `R* = 1 + η²` | **false**; those correlations need not be positive-definite, and the `n = 3`, `η = 5` witness has `R > 26` |
| `q' > 0` for isotropic positive driving | one line on top of the existing identity in `noisy-memory-contract.md` §2.2 |
| two phases average to `b† C b` | checked on a noncircular covariance |
| the same coin, across time on one port, sees `sign g` | proved in [`temporal-fold.md`](temporal-fold.md) |
| Lean | `disk_scalar`, `declared_plane_trig`, `declared_plane_ceiling`, `joint_estimate_implies_ceiling`, `witness_trace`, `witness_total_sq`, `witness_det_sq`, `witness_gap`, `traceless_radius`, `ratio_from_square`, `excess_tendsto_of_sandwich`, `constant_below_two_fails`, `branch_excess_tendsto`, `quadratic_cost_tendsto`, `cInf_gt_one` in `lean/Mathlib/ObeliskMathlib/Acquisition.lean`. The resolvent that produces the closed forms, and the cofactor chart of `R < η² + 2`, stay in `test_full_pair_ceiling.py` |
