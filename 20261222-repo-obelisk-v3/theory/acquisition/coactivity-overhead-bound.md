---
title: Sampling Overhead of Sum/Difference Coactivity Reconstruction (Exact Two-Mode Law, Its Failure From Three Modes On, and the Dimension-Free Bound)
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/coactivity_overhead.py
  - engine/coherent_bridge/test_coactivity_overhead.py
  - lab/coactivity_overhead_search/run.py
  - theory/dynamics/stationary-identifiability-and-loop-sign.md
  - theory/dynamics/noisy-memory-contract.md
breaks_ceilings: []
---

# Sampling Overhead of Sum/Difference Coactivity Reconstruction

This note prices the contrast-only statistic. The record that also keeps the total, and the chain those two statistics sit in, is [`probability-fold.md`](probability-fold.md). The full-pair ceiling is [`full-pair-ceiling.md`](full-pair-ceiling.md).

## 0. What was found

The question: in the stationary calibrated experiment at `g = 0`, how large is the local Fisher-information overhead of the sum/difference coactivity estimator against the best single homodyne port, in the worst case, when the coupling is rank two and the Hamiltonian is only known to have spectral diameter `2h`? The overhead is the asymptotic reading-count ratio for efficient estimation near that calibration. It is not a bound for a fixed finite sample, a fixed error tolerance, or a confidence level.

Write `η = h/k₀`, `s = 1 + η²`, `μ = ν/c`, `γ = |g|/k₀`.

1. **Two modes: exact.** Every two-mode instance has `𝓛(g) = ρ² φ(γ/ρ, μ)²` with one number `ρ ∈ [1, √s]` read off `H`. The worst case is the pure detuning `H = h(eeᴴ − ffᴴ)`, and at `g = 0` it is `𝓛 = 1 + h²/k₀²`.
2. **That law is not dimension-free.** A third mode beats it. At `g = 0` it does so as soon as `h > 2√2 k₀`, and to second order not before. At `g ≠ 0` an ancilla on the soft mode beats it at small `h` and large `ν/c`.
3. **`g = 0`, every dimension, coactivity only: sharp.** `1 + η² ≤ sup 𝓛(0) ≤ U(s)`, with `U` explicit, and `sup 𝓛(0) / η² → c_∞ = (3 + 2√2)/4 ≈ 1.45710678` as `η → ∞`. An explicit comb of levels attains that constant. Founder-verified compression: [`sharp-coactivity-asymptotic.md`](sharp-coactivity-asymptotic.md). This is the overhead of the coactivity-only statistic. The full two-port likelihood also uses the common-power slope, which this statistic drops. On the comb that slope carries most of the information, so the factor `1.457` is not a per-instance penalty and does not apply to the full likelihood. Retaining the total changes the leading worst-case coefficient from `c_∞` to `1` and does not remove the quadratic cost. The comparison is against the best direction in the whole space. For the full-pair ratio `R`, [`probability-fold.md`](probability-fold.md) §5 proves failure of `1 + η²` for every `η > 2√2`, the asymptotic lower envelope `R*(η) ≥ η² + 2 − 4√2/η + O(η⁻²)`, the declared-plane bound `< 2 + η²`, and the unconditional bound `< 2(1 + η²)`. The global ceiling `R ≤ η² + 2` is proved in [`full-pair-ceiling.md`](full-pair-ceiling.md). On `0 ≤ η ≤ 2√2` the opposite-endpoint pair maximizes both ratios in every finite dimension ([`small-gap-ratio.md`](small-gap-ratio.md)).
4. **Every `g`, every dimension:** `𝓛` is bounded by an explicit function of `(g*/k₀, h/k₀, ν/c)` alone, of order exactly `1 + h²/k₀²`. That bound is far from sharp in `g*/k₀`. When `H` commutes with `T` the detuning drops out and `𝓛 < 4` in every dimension, up to the wall (Theorem 4c). One leaked mode has an exact wall: `𝓛_∞(η) < 5(1+η²)`, and `4(1+η²)` already fails there (Theorem 4d). Two coupled dark modes can exceed every value of that ancilla formula. Theorem 4e gives their exact wall on an explicit family and proves the factor 5 there for every noise ratio. Theorem 4l proves the wall `limsup 𝓛(g) ≤ 5(1+η²)` for arbitrary finite dark space at every diameter and noise level. The soft covariance and its inverse supply the joint constraint that closes the middle interval.

The sharp floor `λ_min(X) ≤ −1/√(1+η²)` holds for every complex port in every finite dimension through `2√2`, including repeated eigenvalues of `G` and the endpoint. One proof prescribes the leading eigenvector of a pure-state adjoint resolvent. An independent proof builds a dual Riccati probe and bounds its cost by `√(1+η²)`; the same cost also yields both ratios. The cubic trace argument proves the ratios without the floor. [Floor proof](negative-eigenvalue-floor.md) · [Riccati certificate](unrestricted-threshold.md) · [Ratio proof](small-gap-ratio.md)

## 1. Setup

Orthonormal `e, f ∈ ℂⁿ`, `T = efᴴ + feᴴ`, `K_g = k₀I − gT`, Hermitian `H` with `λ_max(H) − λ_min(H) ≤ 2h`, and

```
(K_g + iH) C_g + C_g (K_g − iH) = 2 k₀ c I,        |g| ≤ g* < k₀.
```

One fresh copy gives one reading `Y_b ~ N(0, bᴴC_g b + ν)` on a unit port `b`. With `q(g) = Re(eᴴC_g f)`, `I_e = eᴴC_g e`, `I_f = fᴴC_g f`,

```
F*(g) = ½ sup_b [ bᴴC′_g b / (bᴴC_g b + ν) ]²,        𝓛(g) = 2 [ (I_e + I_f)/2 + ν ]² F*(g) / q′(g)².
```

`2[(I_e + I_f)/2 + ν]²/N` is the variance of the optimally allocated sum/difference estimate of `q` ([`stationary-identifiability-and-loop-sign.md`](../dynamics/stationary-identifiability-and-loop-sign.md) §8), so `𝓛` is the ratio of its delta-method shot count to the shot count of the best fixed port. The noise is isotropic, `D = 2k₀cI`. The engine fixture of that section has distributed noise and lies outside this class.

**Facts used throughout.**

- **F1 (scaling).** Replacing `(H, g)` by `(H/k₀, g/k₀)` and `C` by `C/c` leaves `𝓛` unchanged. So `𝓛` depends on `(g/k₀, H/k₀, ν/c)` only, and proofs set `k₀ = c = 1`, `ν = μ`. Adding a multiple of `I` to `H` changes nothing, so `‖H‖ ≤ η`. The map `f ↦ −f` sends `g ↦ −g`, so `g ≥ 0` without loss.
- **F2 (`𝓛 ≥ 1`).** The sum/difference estimate is unbiased for `q` from single-port readings. Its variance is at least the Cramér–Rao bound `q′²/(N F*)`.
- **F3.** `1/(1 + γ) ≤ C_g ≤ 1/(1 − γ)`. With `A = K_g + iH`, `C = 2∫₀^∞ e^{−At}e^{−Aᴴt}dt` and `d/dt ‖e^{−Aᴴt}v‖² = −2⟨·, K_g ·⟩ ∈ [−2(1+γ), −2(1−γ)]‖·‖²`.
- **F4.** `C₀ = I` for every `H`. The floor `bᴴC₀b + μ` is then the same on every port.

`φ(x, μ) = (1 + x)(1 + μ(1 − x²)) / [(1 + x²)(1 + μ(1 − x))]` for `0 ≤ x < 1`.

## 2. Theorem 1 — two modes, exact

**Theorem 1.** Let `n = 2`. Then

```
𝓛(g) = ρ² φ(|g|/(k₀ρ), ν/c)²,      ρ² = 1 + [ ¼(H_ee − H_ff)² + (Im H_ef)² ] / [ k₀² + (Re H_ef)² ].
```

`ρ φ(γ/ρ, μ)` is strictly increasing in `ρ`, and `ρ² ≤ 1 + h²/k₀²` with equality exactly when `Re H_ef = 0` and the diameter is `2h`. Hence, for two modes,

```
𝓛(g) ≤ (1 + h²/k₀²) φ( |g|/√(k₀² + h²), ν/c )²,
```

with equality for `H = h(eeᴴ − ffᴴ)`. At `g = 0` this is `1 + h²/k₀²`. Uniformly over `|g| ≤ g*` the two-mode supremum is `s · max_{0 ≤ x ≤ x*} φ(x, μ)²`, `x* = g*/√(k₀² + h²)`. For every `μ`, `φ(·, μ)` increases on `[0, √2 − 1]`, so the worst coupling is `g*` whenever `g* ≤ (√2 − 1)√(k₀² + h²)`.

*Proof.* Use the basis `u_± = (e ± f)/√2`, where `T = σ_z`. A phase rotation about `σ_z` keeps `T` and `K_g`, so the traceless part of `H` is `aσ_z + bσ_x` with `a = Re H_ef` and `b² = ¼(H_ee − H_ff)² + (Im H_ef)²`. Put `C = c₀ + c·σ`. The Lyapunov equation is `2C − g{σ_z, C} + i[aσ_z + bσ_x, C] = 2`, that is

```
c₀ − g c_z = 1,    c_x + a c_y = 0,    c_y − a c_x + b c_z = 0,    c_z − g c₀ − b c_y = 0.
```

With `σ_a = 1 + a²`, `S = 1 + a² + b²`, `Δ = S − g²σ_a`:

```
C = [ S + g (ab σ_x − b σ_y + σ_a σ_z) ] / Δ.
```

The vector `(ab, −b, σ_a)` has length `√(σ_a S)` and does not depend on `g`. So `C` and `C′` commute, with eigenvalues

```
C_± = √S / (√S ∓ g√σ_a),        C′_± = ± √(S σ_a) / (√S ∓ g√σ_a)².
```

The Rayleigh quotient `bᴴC′b/(bᴴCb + μ)` is extremal on common eigenvectors, and for `g ≥ 0` the `+` branch is larger. Also `q = c_z = gσ_a/Δ`, `q′ = σ_a(S + g²σ_a)/Δ²`, `(I_e + I_f)/2 = c₀ = S/Δ`. Substituting, with `ρ² = S/σ_a` and `x = g/ρ`, gives `√𝓛 = ρ φ(x, μ)`.

Monotonicity: `d/dρ [ρ φ(g/ρ)] = φ(x) − xφ′(x)`, and

```
xφ′/φ = x/(1+x) − 2x²/(1+x²) + μx[(1 − 2x) + μ(1 − x)²] / [(1 + μ(1−x))(1 + μ(1−x²))].
```

The last term is at most `x/(1+x)`: cross-multiplying, the difference of the two sides is `1 + μ(1 + x²) > 0`. So `xφ′/φ ≤ 2x(1 − x)/[(1 + x)(1 + x²)] ≤ ½ < 1`. On `[0, √2 − 1]` both `1 − 2x − x²` and `(1 − 2x) + μ(1 − x)²` are nonnegative, so `φ′ ≥ 0`. ∎

In plain words: detuning acts on the two eigen-branches like a larger damping, `C_± = cρk₀/(ρk₀ ∓ g)`, exactly the `H = 0` form with `k₀ → ρk₀`. The slope `q′` is a further factor `ρ` smaller than in that `H = 0` model, because the eigen-branches are tilted away from `u_±`. That factor, squared, is the `ρ²`.

## 3. Theorem 2 — the two-mode law fails from three modes on

**Theorem 2.**

(a) Let `g = 0` and start from the two-mode optimum: `e` on the `H`-level `−h`, `f` on the level `+h`. Add one level `ω ∈ (−h, h)` and lean `e, f` into it with amplitudes `(e_j, f_j)`. Then

```
log 𝓛(0) = log(1 + η²) + 2 Q(e_j, f_j) + O(4),
Q = d_e|e_j|² + d_f|f_j|² + Re(ω̃ e_j f̄_j),
d_e = ½[1 − s/(1 + (θ − a)²)],   d_f = ½[1 − s/(1 + (θ + a)²)],   ω̃ = √s τ / (1 − τ − iη),
```

with `a = η/2`, `θ = ω/(2k₀)`, `τ = a² − θ²`. `Q` is negative definite when `τ < 2` and has a positive direction when `τ > 2`. Several added levels contribute independently. Consequently:

- if `h > 2√2 k₀`, three modes with the same spectral diameter give `𝓛(0) > 1 + h²/k₀²`, with the best rate at the middle level, `log 𝓛(0) = log(1+η²) + 2η²(√(1+η²) − 3)/(4 + η²) ε² + O(ε⁴)` for `|e_j| = |f_j| = ε`;
- if `h < 2√2 k₀`, the second variation is negative definite in every added level: the two-mode optimum is second-order stable in every dimension.

The threshold `η = 2√2` is `√s = 3`.

(b) Let `g ≠ 0`. Take three modes `(u_+, u_−, w)` and `H = h(u_+wᴴ + wu_+ᴴ)`, eigenvalues `−h, 0, h`. At `k₀ = c = 1`, `g = 0.9`, `h = 0.3`, `ν = 100` this gives `𝓛 = 4.3353`, while the two-mode law gives `4.0469`.

*Proof of (a).* Work at `k₀ = c = 1` in the eigenbasis of `G = H/2`, eigenvalues `θ_∓ = ∓a` on `|∓⟩` and `θ_j` elsewhere. By F4 and §4 (i)–(iii), `𝓛(0) = (x₁/(½‖X‖_F²))²` with `X_jl = T_jl/(1 + i(θ_j − θ_l))` and `x₁ = ‖X‖_op`. Write `e = e_−|−⟩ + Σ_j e_j|j⟩ + ε_e|+⟩` and `f = f_+|+⟩ + Σ_j f_j|j⟩ + ε_f|−⟩`, tails first order. Orthonormality gives, to second order, `e_− = 1 − E/2`, `f_+ = 1 − F/2`, `ε_f + ε̄_e = −Σ_j ē_j f_j`, with `E = Σ|e_j|²`, `F = Σ|f_j|²`. Then

```
T_−+ = 1 − (E+F)/2,   T_−− + T_++ = 2Re(ε_e + ε_f) = −2Re Σ ē_j f_j,   T_j+ = e_j,   T_j− = f_j,
X_−+ = T_−+/(1 − iη),   X_j+ = A_j e_j,   X_j− = B_j f_j,   A_j = 1/(1 + i(θ_j − a)),   B_j = 1/(1 + i(θ_j + a)).
```

So `½‖X‖_F² = (1 − E − F)/s + Σ_j (|A_j|²|e_j|² + |B_j|²|f_j|²) + O(4)`. The unperturbed top eigenvector is `v = (|−⟩ + ζ̄|+⟩)/√2`, `ζ = (1 + iη)/√s`, eigenvalue `1/√s`, and the levels `j` have eigenvalue `0`. Second-order perturbation theory gives

```
x₁ = (1 − (E+F)/2)/√s − Re Σ ē_j f_j + (√s/2) Σ_j |B_j f_j + ζ̄ A_j e_j|² + O(3).
```

Subtracting the two logarithms gives `Σ_j Q(e_j, f_j)`. The cross coefficient is `−√s + s ζ̄ A_j B̄_j`, and `A_j B̄_j = 1/(1 − τ − iη)`, which gives `ω̃`. Since `|θ ∓ a| ≤ 2a`, both `d_e, d_f ≤ 0`, strictly inside the interval. `Q` has a positive direction iff `|ω̃|² > 4 d_e d_f`. Using `(1 + (θ−a)²)(1 + (θ+a)²) = (1 − τ)² + η²` and `(4a² − (θ−a)²)(4a² − (θ+a)²) = τ(8a² + τ)`, this reads `sτ² > τ(8a² + τ)`, that is `τ > 2`. Some level has `τ > 2` iff `a² > 2`, that is `η > 2√2`. At `θ = 0`: `d_e = d_f = −3a²/(2(1+a²))` and `|ω̃| = √s a²/(1+a²)`, which gives the stated rate. Rotations of `e, f` inside `span(|−⟩, |+⟩)` stay within two modes and strictly lower `ρ` (Theorem 1). They do not mix with the tails at second order, because each added level carries its own phase symmetry. ∎

(b) is an exact evaluation. On `(u_+, w)` the block is `C = c₀ + c_yσ_y + c_zσ_z` with `κ = 1 − g/2`, `Δ = 1 − g + η²`, `c₀ = (κ² + η²)/(κΔ)`, `c_z = g/(2Δ)`, `c_y = −ηg/(2κΔ)`, and `u_−ᴴCu_− = 1/(1 + g)`.

**Checked.** `test_third_mode_beats_two_modes_exactly_above_two_root_two` compares the second-variation rate with the exact `𝓛(0)` at seven `(h, level)` pairs, both signs of the rate, and exhibits `𝓛(0) = 11.2518 > 11.24` at `η = 3.2`. `test_soft_mode_ancilla_beats_the_two_mode_law` checks (b).

## 4. Theorem 3 — `g = 0` in every dimension

**Theorem 3.** Let `g = 0`. For every `n`, every admissible `H` and every `ν, c`:

```
𝓛(0) ≤ U(s),      U(s) = max_{0 ≤ t ≤ 1} (s + t²) · min{ (1 + t)², s + t² } / (1 + t²)²,      s = 1 + h²/k₀².
```

Moreover `𝓛(0) ≤ 2(n−1)/n · s`, which for `n = 2` is the sharp value `s`. The function `U` satisfies `s ≤ U(s) ≤ min{s², 2s, c_∞(s + 1)}`, `U(1) = 1`, and `U(s) ≥ c_∞ s` for `s ≥ 2`, where

```
c_∞ = max_{0≤t≤1} (1+t)²/(1+t²)² = (3 + 2√2)/4 = ((1 + √2)/2)² ≈ 1.4571.
```

Evaluated on a grid, `U(s)/s` peaks at `1.621` near `η = 1.03`, so `U(s) ≤ 1.63 s` throughout. The constant `c_∞` is sharp: there are instances with `𝓛(0)/η² → c_∞` as `η → ∞`. Hence

```
1 + η²  ≤  sup_{n, H} 𝓛(0)  ≤  U(1 + η²),        sup_{n, H} 𝓛(0) = c_∞ η² (1 + o(1)).
```

*Proof of the upper bound.* `k₀ = c = 1`, eigenbasis of `G = H/2` with eigenvalues `θ_j` in an interval of length `η`.

(i) At `g = 0`, `C′ = X` with `X + i[G, X] = T`, so `X_jl = T_jl/(1 + i(θ_j − θ_l))` and `X = ∫₀^∞ e^{−τ} e^{−iGτ} T e^{iGτ} dτ`.

(ii) `q′(0) = ½Tr(TX) = ½ Σ |T_jl|²/(1 + (θ_j − θ_l)²) = ½‖X‖_F²`. Write `y = ‖X‖_F²`.

(iii) By F4, `F* = ½ x₁²/(1 + μ)²` with `x₁ = ‖X‖_op`, so `𝓛(0) = 4x₁²/y²`. Neither `ν` nor `c` remains.

(iv) With `m_jl = 1 + (θ_j − θ_l)² ∈ [1, s]`: `Σ m_jl|X_jl|² = ‖T‖_F² = 2`. Hence `2/s ≤ y ≤ 2`.

(v) Three bounds on `x₁`. First `x₁ ≤ 1`, since `X` is an average of unitary conjugates of `T`. Second `x₁² ≤ y`. Third, let `b` be a unit top eigenvector and `w_jl = 1 − (1 − t)(m_jl − 1)/(s − 1)` for a `t ∈ (0, 1]`, which runs from `1` at `m = 1` to `t` at `m = s`. Cauchy–Schwarz gives

```
x₁² = |Σ b̄_j X_jl b_l|² ≤ ( Σ |b_j|²|b_l|² / w_jl ) · ( Σ w_jl |X_jl|² ).
```

The second factor is `y − (1 − t)(2 − y)/(s − 1)` by (iv). For the first, `1/w` is convex in `m`, so it lies below its chord, `1/w ≤ 1 + (1/t − 1)(m − 1)/(s − 1)`, and

```
Σ |b_j|²|b_l|² (m_jl − 1) = 2 Var_b(G) ≤ 2 (η/2)² = (s − 1)/2.
```

So the first factor is at most `(1 + t)/(2t)`. This is where the product structure of a port enters: a port spends at most half of its weight on the far coherences. Choosing `t` with `y = 2(1 + t²)/(s + t²)`, which covers `y ∈ (2/s, 4/(1+s)]`, the two factors multiply to

```
x₁² ≤ (1 + t)² / (s + t²).
```

(vi) Assemble. For `y ≤ 4/(1+s)`: `𝓛(0) = 4x₁²/y² ≤ min{1, (1+t)²/(s+t²)} (s+t²)²/(1+t²)²`. For `y ≥ 4/(1+s)`: `𝓛(0) ≤ 4 min{1, y}/y²`, which decreases in `y` and at `y = 4/(1+s)` equals the `t = 1` value. The case `y = 2/s` is the limit `t → 0`. This is `U(s)`.

(vii) `X` is traceless Hermitian, so `x₁² ≤ (n−1)/n · y`, and `𝓛(0) ≤ 4(n−1)/(n y) ≤ 2(n−1)s/n`.

The envelopes: `t = 0` gives `U ≥ s`. `(1+t)² ≤ 2(1+t²)` and `s + t² ≤ s(1+t²)` give `U ≤ 2s`. `min{·} ≤ s + t²` and `(s+t²)/(1+t²) ≤ s` give `U ≤ s²`. `s + t² ≤ s + 1` gives `U ≤ c_∞(s+1)`. At `t₀ = √2 − 1`, `(1+t₀)² = 2 ≤ s + t₀²` once `s ≥ 2`, which gives `U ≥ c_∞ s`. ∎

*Proof of sharpness (the comb).* Take `H`-levels `−h`, `+h` and `m` equally spaced levels in `[−h/2, h/2]`. With `p = t/√s`,

```
ẽ = |−⟩ + (p/2)|+⟩ + √(p/m) Σ_j |j⟩,        f̃ = |+⟩ + (p/2)|−⟩ − √(p/m) Σ_j |j⟩.
```

These are exactly orthogonal, `⟨ẽ, f̃⟩ = p/2 + p/2 − p = 0`, with common norm `1 + p/2`. The unnormalized entries are `T̃_−− = T̃_++ = p`, `T̃_−+ = 1 + p²/4`, `T̃_j± = ±√(p/m)(1 − p/2)`, `T̃_jl = −2p/m`. With the test port `v = (|−⟩ + ζ̄|+⟩)/√2`:

```
(1 + p/2)² vᴴXv = p + (1 + p²/4)/√s,
(1 + p/2)⁴ ½‖X‖_F² ≤ p² + (1 + p²/4)²/s + 2p/(1 + η²/16) + (2p²/m)(1 + 4π²(m−1)²/(3η²)).
```

The third term uses that every middle level is at least `h/2` from both ends. The fourth uses `Σ_{k≥1} k⁻² = π²/6` on the spacing. Therefore

```
𝓛(0) ≥ s · [ (1 + p/2)² (1 + t + p²/4) / ( t² + (1 + p²/4)² + 2t√s/(1 + η²/16) + (2t²/m)(1 + 4π²(m−1)²/(3η²)) ) ]².
```

With `m = ⌈√η⌉` and `η → ∞` the bracket tends to `(1 + t)/(1 + t²)`, and `t = √2 − 1` gives `c_∞`. ∎

The mechanism, in plain words. The middle levels carry a thin, evenly spread negative diagonal of `T`. It costs almost nothing in `‖X‖_F²`, because it is spread. Tracelessness then puts a positive diagonal `p` on the two end levels. A diagonal entry is not suppressed by detuning, while the end-to-end coherence is suppressed by `1/√s`. So `p ≈ 0.41/√s` raises the best port's signal by a factor `1 + t` while the slope `q′` rises only by `1 + t²`.

| `η = h/k₀` | 1 | 2 | `2√2` | 5 | 10 | 30 | 10² | 10³ | 10⁴ | ∞ |
|---|---|---|---|---|---|---|---|---|---|---|
| `U(s)/s` (proved upper bound) | 1.620 | 1.514 | 1.487 | 1.467 | 1.460 | 1.457 | 1.457 | 1.457 | 1.457 | 1.457 |
| best instance found, `𝓛(0)/s` | 1 | 1 | 1 | 1.022 | 1.097 | 1.226 | 1.338 | 1.436 | 1.453 | → 1.457 |

The second row is the two-mode law up to `2√2`, the six-mode search for `5 ≤ η ≤ 30`, and `comb_family` at `(m) = (20, 63, 251)` for `η = 10², 10³, 10⁴`. It is the coactivity-only overhead. At `g = 0` the common level of a two-mode model is even in `g`, so that case loses nothing by dropping it. On the comb the common-power slope is several times `q′`, and the equal-split full-pair overhead falls from `1.14 s` to about `13` at `η = 30`.

**Checked.** `test_dimension_free_bound_holds_on_random_instances`, `test_upper_function_is_squeezed_between_its_stated_envelopes`, `test_comb_family_reaches_the_sharp_large_detuning_constant` (that comb reaches `1.453 s` at `η = 10⁴` and stays above its proved lower bound).

**Theorem 5 (two eigenvalues).** Let `g = 0` and suppose `H` has at most two distinct eigenvalues. Let `γ` be the gap of `G = H/(2k₀)`. Then `γ ≤ η` and, for every `n` and every orthonormal pair, `𝓛(0) ≤ 1 + γ² ≤ 1 + η²`.

*Proof.* Set `k₀ = c = 1`. Let the two eigenvalues of `G` differ by `δ`, and write `t = 1/√(1+δ²)`. Let `P±` project onto the eigenspaces and let `J = P_− − P_+`, a unitary involution. Split

```
T_∥ = (T + J T J)/2,    T_× = (T − J T J)/2.
```

A diagonal unitary, constant on each eigenspace, removes the phase of the crossing factor without changing the spectrum of `X`, and leaves

```
X̃ = T_∥ + t T_× = ((1+t)/2) T + ((1−t)/2) J T J.
```

`‖T‖_op = 1`, so the same is true of `J T J`. On the eigenvectors `ψ± = (e ± f)/√2` of `T`,

```
⟨ψ_+, X̃ ψ_+⟩ ≥ (1+t)/2 − (1−t)/2 = t,    ⟨ψ_−, X̃ ψ_−⟩ ≤ −t.
```

Thus `λ_max(X̃) ≥ t` and `λ_min(X̃) ≤ −t`. Let `M = ‖X̃‖_op`. The eigenvalue of size `M` and an eigenvalue of the opposite sign of size at least `t` are distinct, so

```
y = ‖X̃‖_F² ≥ M² + t² ≥ 2 t M.
```

Therefore `𝓛(0) = 4 M² / y² ≤ 4 M² / (2 t M)² = 1/t² = 1 + δ²`. A shorter gap than the problem allows only lowers the bound. Equality at nonzero gap forces `T_∥ = 0`: the symbol crosses and has no same-eigenspace block. The opposite-endpoint pair does this. ∎

`X` need not have rank two, and its spectrum need not be a single opposite pair. On `G = diag(−√3/2, −√3/2, √3/2)` with `e = (1/√2, 1/2, 1/2)` and `f = (1/√2, −1/2, −1/2)`, `spec(X) = {1, −3/4, −1/4}`, `y = 13/8` and `𝓛(0) = 256/169`. The formula `𝓛 = 1/x₁²` would give `1` and is false here. The bound still holds: the gap is `√3`, so `1 + δ² = 4 > 256/169`.

**Corollary (two eigenvalues obey the floor).** The same split gives `μ_min(X) ≤ −1/√(1+δ²)`. The gap satisfies `δ ≤ η`, so

```
μ_min(X) ≤ −1/√(1+δ²) ≤ −1/√(1+η²).
```

Equality holds for the opposite-endpoint pair at gap `η`. A symbol with `λ_min(X) > −1/√(1+η²)` needs three or more distinct eigenvalues of `G`. By Theorem 6, so does a symbol with `𝓛(0) > 1 + η²`.

The configurations that can still beat `1 + η²` are those that charge three or more eigenvalues.

**Theorem 6 (the only open window).** Let `s = 1 + η²`, `λ = ‖X‖_op`, `y = Tr(X²)`, and orient `X` by the sign flip `f ↦ −f` if necessary so that `+λ` is an eigenvalue. Let `μ_min` be its smallest eigenvalue in that orientation. Then

```
4 λ² / y² ≤ s
```

whenever any one of the following holds: `λ ≤ 1/√s`, `λ ≥ 2/√s`, or `μ_min ≤ −1/√s`. So a ratio above `s` is possible only when

```
1/√s < λ < 2/√s  and  μ_min > −1/√s,
```

together with `y < 2λ/√s`. This last inequality is equivalent to `R_q > s`; the spectral window alone is necessary. On that set the full-pair ratio `R = 4λ² / (y² + c_P²)`, with `c_P = Tr(P X)`, exceeds `s` if and only if `L/s − 1 > (c_P / y)²`.

*Proof.* Two facts hold for every admissible symbol: `y ≥ λ²`, because the eigenvalues of `X` lie in `[−λ, λ]` and sum in square to `y`, and `y ≥ 2/s`, because `‖T‖_F² = 2` and each factor `1/(1+δ²)` is at least `1/s`.

If `λ ≤ 1/√s`, then `4λ² / y² ≤ (4/s) / (4/s²) = s`. If `λ ≥ 2/√s`, then `4λ² / y² ≤ 4λ² / λ⁴ = 4/λ² ≤ s`. If `μ_min ≤ −1/√s`, the spectral radius forces `λ ≥ 1/√s` and `y ≥ λ² + 1/s`, so the claimed bound is `(s λ² − 1)² ≥ 0` after clearing the positive denominator `(λ² + 1/s)²`. ∎

At `η = 2√2` one has `√s = 3`, so the window is `1/3 < λ < 2/3` with no eigenvalue `≤ −1/3`. The two-mode optimum sits on the boundary `λ = 1/3`, `y = 2/9`. The second variation about that point vanishes, and the first nonzero term along the middle-level lean of `three_mode_family` (`|e_j|² + |f_j|² = 2ε²`) is

```
L(0) = 9 − 384 ε⁴ + O(ε⁶) = 9 (1 − (128/3) ε⁴) + O(ε⁶).
```

The lean lowers the ratio. Past `2√2` the same family does enter the window. At `η = 2.9` and `ε = 0.03` the excess `𝓛(0)/s − 1` is about `4.5·10⁻⁵`. At `ε = 0.05` on the same levels the bottom has already risen through `−1/√s` while `𝓛(0)` is back under `s`.

**Proposition (a global floor caps both ratios).** Let `a = (1+η²)^{−1/2}`, `m = ‖X‖_op`, `y = Tr X²`, and `R_q = 4m²/y²`, which is `𝓛(0)`. Suppose `λ_min(X) ≤ −a` for every admissible symbol of diameter at most `η`. Replacing `f` by `−f` replaces `T` by `−T` and `X` by `−X`, so the same bound holds for `−X`. Whichever sign realizes `m`, some eigenvalue of the opposite sign has magnitude at least `a`. Those two eigenvalues are distinct, and

```
y ≥ m² + a² ≥ 2 a m,        R_q ≤ a^{−2} = 1 + η².
```

The full-pair ratio has the same numerator and a larger denominator,

```
R = 4m² / (y² + (Tr PX)²) ≤ R_q.
```

The opposite-endpoint pair attains `m = a`, `y = 2a²`, and `Tr(PX) = 0`, so both ratios equal `1 + η²`. The [floor theorem](negative-eigenvalue-floor.md) supplies the hypothesis of this proposition through `2√2`.

The floor is stronger than either maximum. A symbol with `λ_min(X) > −a` refutes the floor. It refutes `R_q ≤ 1+η²` only when it also lies in the window of Theorem 6, `y < 2 a m`. It refutes `R ≤ 1+η²` only when, in addition, `R_q/(1+η²) − 1 > (Tr(PX)/y)²`. Theorem 7 does not close the floor: the second derivative at a fully degenerate Hamiltonian does not rule out another symbol with `λ_min(X) > −a`.

**Theorem 7 (the floor is a local maximum).** Let `T` be a signature, `G₀` Hermitian of spectral diameter `D`, `G(τ) = τ G₀`, and `X(τ)` the solution of `X + i[G(τ), X] = T`. Set

```
ρ(τ) = μ_min(X(τ)) + (1 + τ² D²)^{−1/2}.
```

Then `ρ(0) = ρ'(0) = 0` and `ρ''(0) ≤ 0`. Equality holds if and only if the `±1` eigenvectors of `T` are equal-weight superpositions of two eigenvectors of `G₀` separated by `D`.

*Proof.* At `τ = 0`, `X = T` and `μ_min = −1`, while the added term equals `1`. In the eigenbasis of `G₀`, `X_jl(τ) = T_jl / (1 + i τ δ_jl)`, so `X'(0) = −i[G₀, T]` and `X''(0) = −2[G₀, [G₀, T]]`. The eigenvalue `-1` of `T` is simple on its eigenvector `w`. Its first derivative vanishes because `⟨w, [G₀, T] w⟩ = 0`. The same expansion for `-T`, whose `+1` eigenvector is `w`, has second derivative

```
λ₂ = −2 (Var_w(G₀) + |⟨u, G₀ w⟩|²),
```

where `u` is the `+1` eigenvector of `T` and `Var_w` is the variance of `G₀` in the state `w`. Any state of a Hamiltonian of diameter `D` has variance at most `(D/2)²`, and `|⟨u, G₀ w⟩|²` is at most that variance, so `λ₂ ≥ −D²`. Since `μ_min(X_T) = −λ_max(X_{−T})`, one has `μ_min''(0) = −λ₂ ≤ D²`. The scalar term `(1 + τ² D²)^{−1/2}` has second derivative `-D²` at `τ = 0`. Adding these, `ρ''(0) = −λ₂ − D² ≤ 0`. Equality needs variance `(D/2)²` and no mass of `w` off the extreme eigenvectors, and the same for `u`, so both live on a single pair of levels separated by `D`. ∎

The threshold `2√2` does not enter this second derivative. The floor bends down for every diameter. What `2√2` controls is whether a finite interior occupation can bend it back up. The three-mode lean crosses the floor once `η` exceeds `2√2`. That crossing is not the threshold formula: at `η = 2.9`, `ε = 0.05`, `λ_min(X) + 1/√s ≈ 2.5·10⁻⁵` while `𝓛(0)/s − 1 ≈ −5.0·10⁻⁵`. At `η = 3.2`, `ε = 0.07`, the same lean has `𝓛(0)/s − 1 ≈ 1.08·10⁻³` and `(c_P/y)² ≈ 1.74·10⁻³`, so `R` is still under `s`.

**Theorem 8 (global floor up to `η₀`).** Let `a = (1+η²)^{−1/2}` and let `η₀` be the positive root of `η⁶ + 16η² − 64 = 0`, so `η₀ = 1.6520627153…`. For every finite dimension, every Hermitian `G` of diameter at most `η`, and every orthonormal pair, if `0 ≤ η ≤ η₀` then `λ_min(X) ≤ −a`. Hence both ratios equal the two-mode value:

```
R ≤ R_q = 4 ‖X‖_op² / (Tr X²)² ≤ 1 + η².
```

The [pure-state spectral gap argument](negative-eigenvalue-floor.md) extends the floor through `2√2` in every finite dimension.

*Proof.* Write `T = uu† − vv†` and `Φ = (I + i ad_G)^{−1}`, so `X = Φ(T)`. Since `Φ` is a unital average of unitary conjugations, `X ⪯ I − 2 Φ(vv†)`. The floor `λ_min(X) ≤ −a` follows if `λ_max(Φ(vv†)) ≥ (1+a)/2`. Center the spectrum at `x_j ∈ [−h, h]`, `h = η/2`. The nonzero eigenvalues of `Φ(vv†)` are those of the Gram operator

```
B = Σ_j |v_j|² |k_{x_j}⟩⟨k_{x_j}|,    k_x(t) = e^{i x t}  in  L²([0, ∞), e^{−t} dt).
```

Test `B` on the normalized top vector of the balanced endpoint mixture,

```
g(t) = cos(ht − α) / cos α,    α = ½ arctan(2h).
```

With `r = √(1+4h²)`, `d = (1+r)/2`, and `D(x) = (1+h²−x²)² + 4x²`,

```
|⟨g, k_x⟩|² − (1+a)/2 = (h² − x²) [1 − d(h² − x²)] / (r D(x)).
```

The identity is algebraic. With `Δ(x) = (1+ix)² + h²` and `D(x) = |Δ(x)|²`,

```
⟨k_x, g⟩ = (d + ix)/Δ(x),    |⟨k_x, g⟩|² = (d² + x²)/D(x),    (1+a)/2 = d/r.
```

When `d h² ≤ 1` the right side is nonnegative on the whole interval `|x| ≤ h`, so every spectral measure of `|v|²` stays above the floor. The cutoff `d h² = 1` is `z³ + z = 1` in `z = h²`, which is the polynomial for `η₀`. The same argument on `−T` gives the opposite floor, so `y ≥ m² + a² ≥ 2 a m` and both ratios are at most `1+η²`. The endpoint pair attains them. ∎

The cutoff is exact for this test, not for the floor. Just above `η₀`, an infinitesimal mass at `x = 0` on the balanced endpoint mixture makes the top eigenvalue of `Φ(vv†)` fall below `(1+a)/2`. Replacing `uu†` by `I − vv†` is what fails. It is not a counterexample to `λ_min(X) ≤ −a`.

The signed endpoint comparison reaches the original threshold and does not finish the proof. The floor and both ratios are settled by the [dual Riccati certificate](unrestricted-threshold.md), including degenerate spectra and `η = 2√2`. For `g_−(t) = sin(ht − α)/sin α`,

```
|⟨g, k_x⟩|² − |⟨g_−, k_x⟩|² − a = (h² − x²) [2 − (h² − x²)] / (r D(x)),
```

which stays nonnegative through `h² = 2`, that is `η = 2√2`. Both numerator identities are algebraic: `⟨k_x, g_−⟩ = (d_− − ix)/Δ(x)` with `d_− = (r−1)/2`, so the difference of squares is `r/D(x)`, and subtracting `a = 1/r` produces the displayed factor `(r² − D(x))/(r D(x))`.

The same-frequency bound does not pass to the actual second port. Pull `g` back along `v` by `ξ_j = v_j ⟨k_{θ_j}, g⟩` and let `u ⊥ v` be arbitrary. The comparison `⟨g, B_v g⟩ − ⟨ξ̂, Φ(uu†) ξ̂⟩ ≥ a` is false on `η₀ < η ≤ 2√2`. At `η = 2√2`, with masses `(49/100, 1/50, 49/100)` on `(−√2, 0, √2)` and

```
u ∥ (1, i/10, −1 − i√2/70),
```

the normalized pullback has

```
⟨ξ̂, X ξ̂⟩ + 1/3 = 144448/110084925 > 0.
```

The symbol itself does not lift the floor. Its characteristic polynomial is

```
λ³ − (63735584201/545862380625) λ − 2045493013642099/1209890320095796875,
```

and the value at `−1/3` is `233197387521101/1209890320095796875 > 0`. Since the polynomial tends to `−∞` as `λ → −∞`, one root is strictly less than `−1/3`. Theorem 6 then keeps both ratios at most `9`. An independent-frequency reading fails earlier and still does not lift the floor: at `η = 2`, with `v` on `0` and `u` on `+1`, `|⟨g, k_0⟩|² − |⟨g_−, k_1⟩|² − 1/√5 = √5/40 − 1/8 < 0`, while `X` is diagonal and `λ_min(X) = −1`.

The port plane is the same kind of failure. On the middle ray of Theorem 9, at `η = 2√2` and amplitude `0.2`, the compression of `X` to `span{e, f}` lies about `0.011` above `-1/√s`, while `λ_min(X)` lies about `0.0028` below it. Variationally `λ_min(X) ≤ λ_min(PXP)`, so the component outside the plane is what keeps the floor there. `g` and `g_−` span only the endpoint frequencies `e^{±iht}`. Matching them as exact time signals kills every interior amplitude and returns the two-mode case.

A search is not a theorem. In dimensions 3 and 4, at `η ∈ {1.7, 2, 2.5, 2√2}`, differential evolution drives `λ_min(X) + 1/√(1+η²)` up to `0` and not past it. The value `0` is the opposite-endpoint pair.

**Theorem 10 (incoherent ports).** Let `a = (1+η²)^{−1/2}` and let `h = η/2`. Write `T = uu† − vv†` and suppose `ū_j v_j = 0` at every eigenvalue of `G`. If `0 ≤ η ≤ 2√2`, then `λ_min(X) ≤ −a`.

*Proof.* A basis phase at each level multiplies `u_j` and `v_j` by the same unit. That preserves `ū_j v_j = 0` and the spectrum of `X`, and it makes every `v_j` real and nonnegative. The signed identity gives `|⟨k_x, g⟩|² ≥ a` for every `|x| ≤ h`, since `|⟨k_x, g_−⟩|² ≥ 0` and the difference of squares is at least `a` through `h² = 2`. Let `w_j = v_j²`, `P = Σ_j w_j |k_{x_j}⟩⟨k_{x_j}|`, and `ξ_j = v_j ⟨k_{x_j}, g⟩`. Then `‖ξ‖² = ⟨g, P g⟩`. The supports are disjoint, so `uu† ξ = 0` and the `u` term of `X` drops out:

```
⟨ξ, X ξ⟩ + a ‖ξ‖² = −‖P g‖² + a ⟨g, P g⟩.
```

`P` is self-adjoint, so `⟨g, P g⟩² ≤ ‖P g‖²`. The weights sum to `1` and each overlap is at least `a`, so `⟨g, P g⟩ = Σ_j w_j |⟨k_{x_j}, g⟩|² ≥ a`. Therefore `‖P g‖² ≥ ⟨g, P g⟩² ≥ a ⟨g, P g⟩`, and the right side is at most `0`. Hence `⟨ξ, X ξ⟩ ≤ −a ‖ξ‖²`. The vector `ξ` is nonzero because every overlap is at least `a > 0` and `v` is a unit vector. ∎

**Lemma (what coherence adds on this pullback).** Keep the same `c(x) = ⟨k_x, g⟩` and the same real nonnegative gauge of `v`. Let `β_j = ū_j v_j`, `w_j = v_j²`, and let `S(b) = Σ_j b_j k_{x_j}`. Then

```
⟨ξ, (X + a I) ξ⟩ = ‖S(β c)‖² − ‖S(w c)‖² + a ‖ξ‖²,
```

and `−‖S(w c)‖² + a ‖ξ‖² ≤ 0` by the same Cauchy–Schwarz as Theorem 10. So the pullback along `v` alone lies under the floor exactly by the incoherent argument, plus the nonnegative defect `‖S(β c)‖²`. That defect is zero if and only if `β = 0`, which is Theorem 10. When `β` is not zero the defect can push this one diagonal above zero. The second pullback `ζ_j = u_j ⟨k_{x_j}, g_−⟩` is then required, and the determinant of that pencil is not proved.

**Lemma (the endpoint mode has positive real part).** In the normalization above, for `|x| ≤ h` and `h² ≤ 2`,

```
Re ⟨k_x, g⟩ = [ d(1+h²) + (2−d) x² ] / D(x) > 0.
```

Indeed `Δ(x) = 1 + h² − x² + 2ix` and `⟨k_x, g⟩ = (d+ix)/Δ(x)`, so the real part is the displayed ratio. Here `1 < d ≤ 2`, hence `2−d ≥ 0` and the numerator is at least `d(1+h²) > 0`.

**Lemma (the corrected witness cannot vanish).** Let `v` be real and nonnegative, `ξ_j = v_j ⟨k_{x_j}, g⟩`, and `φ = Xξ`. Then `⟨v, ξ⟩ = Σ_j v_j² ⟨k_{x_j}, g⟩` has positive real part, so `⟨v, ξ⟩ ≠ 0`. Therefore `Tξ = u⟨u, ξ⟩ − v⟨v, ξ⟩ ≠ 0`. For the last step, the [overlap disk bound](three-level-witness.md#why-the-witness-is-nonzero) gives `⟨ξ,Tξ⟩ ≤ −a ‖ξ‖² < 0`. If `Xξ = 0`, the defining equation for `X` would give `⟨ξ,Tξ⟩ = 0`. Hence `φ ≠ 0`.

**Theorem 11 (witness form on the threshold levels when `u` misses the middle).** Let `η = 2√2`, so `a = 1/3`, and let every eigenvalue of `G` lie in `{−√2, 0, √2}`. Suppose the `+1` eigenvector `u` vanishes at `0`. Let `v` be the `−1` eigenvector, `ξ_j = v_j ⟨k_{x_j}, g⟩`, and `φ = Xξ`. Then

```
⟨φ, (X + a I) φ⟩ = −4 Q / 729 ≤ 0,
```

with equality only for the balanced opposite-endpoint pair. Hence `λ_min(X) ≤ −1/3` on this class, and both ratios equal `9`.

*Proof.* A common phase of `u` cancels, and endpoint basis phases make `v` real. Write `q = v_0² ∈ [0, 1)` and split the endpoint masses `(1−q)/2 ± δ`, with `δ² ≤ ((1−q)/2)²`. Set `s = δ² / ((1−q)/2)² ∈ [0, 1]`. Expanding the resolvent and cancelling the positive factor coming from `729(q−1)³` in the denominator leaves

```
⟨φ, (X + a I) φ⟩ = −4 Q(q, s) / 729,
Q = A s² + B s + C,
A = 9(q−2)³(q−1),
B = (q−1)(34q³ − 86q² + 39q − 9),
C = q(20q³ + 12q² + 19q + 3).
```

On `[0, 1)` one has `A > 0` and `C ≥ 0`. The cubic `34q³ − 86q² + 39q − 9` equals `−9` at `0` and `−22` at `1`, and its only critical value in the interval is negative, so the cubic stays negative and `B > 0`. The sum of the roots in `s` is `−B/A < 0` and their product is `C/A ≥ 0`, so both roots are negative when they are real. Thus `Q(q, s) ≥ C ≥ 0` for every `s ≥ 0`. At `q = 0` this is the two-endpoint evaluation

```
⟨φ, (X + a I) φ⟩ = −(4/81) δ_•² (1 + 8 δ_•²),    δ_• = (v_−² − v_+²)²,
```

which vanishes only for equal endpoint weights. ∎

**Theorem 13 (the same ports, middle level free).** Keep `η = 2√2`, `u = (1, 0, −1)/√2`, and equal endpoint masses of `v`, so the middle mass `q = v_0²` lies in `[0, 1)`. Let the third eigenvalue of `G` be any real `s` with `s² ≤ 2`, the endpoints staying at `±√2`. Then

```
⟨Xξ, (X + I/3) Xξ⟩ = N(q, s²) / (81 (s⁴ − 2s² + 9)²),
```

where `N = −q P` and

```
P = (16q³ − 32q² + 20q − 4) z⁴ + (−79q³ + 245q² − 140q + 28) z³
  + (313q³ − 551q² + 410q − 64) z² + (−636q³ + 648q² − 114q + 156) z
  + (720q³ + 432q² + 684q + 108),
```

with `z = s²`. The denominator is at least `81 · 8²`. On `q ∈ [0, 1]` and `z ∈ [0, 2]`, the degree-`(4, 4)` Bernstein coefficients of `P(q, 2v)` are nonnegative, so `P ≥ 0` and the witness form is at most `0`. It vanishes at `q = 0`, which is the two-level symbol. Checked in `test_off_center_symmetric_witness`.

**Theorem 12 (symmetric endpoints, any real positive port).** Keep `η = 2√2` and the levels `{−√2, 0, √2}`. Let the endpoint masses of `v` be equal, and let `u` be any real unit vector orthogonal to `v`. Then

```
⟨φ, (X + a I) φ⟩ = −4 P / 729 ≤ 0,
```

where `q = v_0²` and `z = sin²ψ` is the angle from the endpoint-supported direction of `u` toward the cross-product direction, and

```
P = (20q⁴ − 130q³ + 226q² − 122q + 6) z³
  + (60q⁴ − 132q³ − 30q² + 96q + 6) z²
  + (60q⁴ + 10q³ − 21q² − 55q + 6) z
  + q(20q³ + 12q² + 19q + 3).
```

In the Bernstein basis of degree 10 in `q` and degree 6 in `z`, every coefficient is nonnegative, so `P ≥ 0` on `[0, 1]²`. Equality holds for the balanced opposite-endpoint pair (`q = z = 0`). The certificate is recomputed in `test_threshold_floor_chain`.

**Theorem 12b (arbitrary endpoint masses, cross-product positive port).** Keep `η = 2√2` and the levels `{−√2, 0, √2}`. Let `v = (v_−, v_0, v_+)` be a real unit vector with middle mass `q = v_0² ∈ [0, 1)` and arbitrary endpoint imbalance `s = ((v_+² − v_−²)/(1 − q))² ∈ [0, 1]`, and let `u` lie along the cross-product direction `v × n₁ = (−v_0 v_−, 1 − q, −v_0 v_+) / √(1 − q)` orthogonal to both `v` and the endpoint-supported orthogonal direction `n₁ = (v_+, 0, −v_−) / √(1 − q)`. Then

```
⟨φ, (X + a I) φ⟩ = −4 R(q, s) / 729 ≤ −16 / 1215 < 0,
```

where

```
R(q, s) = (72 q⁴ − 180 q³ + 162 q² − 63 q + 9) s²
        + (272 q⁴ − 660 q³ + 625 q² − 291 q + 54) s
        + (160 q⁴ − 240 q³ + 194 q² − 78 q + 18).
```

In the Bernstein basis of degree 6 in `q` and degree 4 in `s`, every exact rational coefficient of `R(q, s) − 12/5` is nonnegative (minimum `0` at `(2, 4)`), so `R(q, s) ≥ 12/5` on `[0, 1]²`. Checked in `test_cross_product_unequal_mass_witness`.

The [endpoints-and-midpoint certificate](three-level-witness.md) proves the corrected witness inequality on `{−η/2, 0, η/2}` throughout the interval, with arbitrary complex ports, unequal endpoint masses, and arbitrary level multiplicities. The [off-center witness certificate](off-center-witness.md) covers any third level between the endpoints, including arbitrary multiplicities. Four or more distinct active levels remain open for general ports. On the explicit symbol with a middle component of `u`, `ξ` misses by `144448/110084925` and `φ` still meets the floor by `1763167642622653/1999889231441811750`.

**Theorem 9 (the middle ray, every amplitude).** Let `φ = (4 − η² + 4iη)/(4 + η²)` and `D = 1 + t²/2`. On the levels `(−η/2, 0, η/2)`, the orthonormal pair

```
e = (1, t, −(t²/2) φ̄) / D,    f = (−(t²/2) φ, t φ, 1) / D
```

is the middle-level second-variation direction of Theorem 2a, extended to a finite amplitude `t ≥ 0`. It is the pair returned by `three_mode_family` at level `0`. For every `t`,

```
μ_min(X) ≤ −1/√(1+η²)    whenever    0 ≤ η ≤ 2√2.
```

For every `η > 2√2` the same ray crosses the floor at small positive `t`.

*Proof.* Let `s = 1+η²`, `p = η²+4`, and `v = t²`. Clearing the positive denominator of `X` produces a Hermitian polynomial matrix `Z = X · p³ (t²+2)² s`. With `D₀ = p³ (t²+2)²`,

```
E = det(Z + D₀ √s I) = D₀³ s³ det(X + s^{−1/2} I).
```

The prefactor is positive, so `E ≤ 0` means some eigenvalue of `X` is at most `−1/√s`. Expanding the determinant gives

```
E = 8 η² t² s p⁴ L,    L = s F − 3 R p² (v+2)² √s,
```

where `u = η²`, `R = p²(v+2)² + 2uv(u−4)²`, and `F` is the product of the conjugate endpoint factors

```
Even = u²v² + 8u²v − 4u² − 48uv − 32u − 16v² − 64v − 64,
O = −4v(u² + uv − 2u + 4v + 8),    F = Even² − u O².
```

Thus `8 η² t² s p⁴ > 0` for `t > 0`, and `E` has the sign of `L`. At `t = 0` the ray is the opposite-endpoint pair and the floor holds with equality. Set `σ = √s`, so `u = σ² − 1`. Then `L = σ M(σ, v)`, and as a polynomial in `v`

```
M = c₄(σ) v⁴ + c₃(σ) v³ + c₂(σ) v² + c₁(σ) v + c₀(σ),
c₀ = 16(σ−3)(σ²+3)⁴,
c₁ = −8(σ²+3)²(3σ⁶ + 8σ⁵ − 21σ⁴ − 64σ³ + 177σ² − 8σ + 33),
c₂ = −8(2σ¹¹ + 3σ¹⁰ − 25σ⁹ − 6σ⁸ + 224σ⁷ + 42σ⁶ − 766σ⁵ + 744σ⁴ + 182σ³ + 1467σ² − 385σ + 54),
c₃ = −2(σ²+3)²(3σ⁶ + 8σ⁵ − 21σ⁴ + 177σ² − 72σ + 33),
c₄ = (σ²+3)²(σ⁵ − 3σ⁴ − 26σ³ − 18σ² + 41σ − 27).
```

On `1 ≤ σ ≤ 3` one has `c₀ ≤ 0`. Each of the four polynomials in parentheses has no root in `[1, 3]`: a Sturm count gives none, and the endpoint values are `−32` and `−768` for the degree-5 factor, and positive for the other three (`128` and `3840`, `1536` and `411648`, `128` and `2304`). So `c₁,…,c₄ ≤ 0` on that interval, hence `M ≤ 0`, `L ≤ 0`, and `E ≤ 0`.

For `σ > 3` the constant term `c₀` is positive, so `L > 0` for small `v`. At `t = 0` the spectrum is `(−1/√s, 0, +1/√s)`. For small `t` the two larger eigenvalues stay above `−1/√s`, and `E > 0` forces the smallest one above the floor as well. ∎

Theorems 8–10 give the floor on their stated classes. For arbitrary coherent ports the ratio bound through `2√2` follows from the cubic trace inequality in [`small-gap-ratio.md`](small-gap-ratio.md).

## 5. Theorem 4 — every `g`, every dimension

**Theorem 4.** For every `n`, every admissible `H`, and `γ = |g|/k₀ < 1`:

```
𝓛(g) ≤ 2 (1+γ)⁵ (1 + μ(1−γ))² / [ (1−γ)⁵ (1 + μ(1+γ))² ] · [ (1+γ)² + η² + γη ].
```

The right side increases in `γ`, so `γ = g*/k₀` bounds the whole class. At `γ = 0` it is `2(1 + η²)`. Together with Theorem 1,

```
(1 + η²) max_{x ≤ x*} φ(x, μ)²  ≤  sup 𝓛  ≤  B(g*/k₀, ν/c) · (1 + η²),
```

where `B` is the displayed prefactor at `γ = g*/k₀` times `(1+γ)² + γ/2` (use `γη ≤ γ(1+η²)/2`). So the worst-case overhead is of order exactly `1 + h²/k₀²` for fixed `g*/k₀ < 1`, in every dimension.

**Theorem 4b (two modes, up to the damping wall).** For every two-mode system, every noise ratio, and every `|g| < k₀`,

```
𝓛(g) < 4 (1 + η²).
```

The constant 4 is sharp. It is approached as `η → 0`, `ν/c → ∞`, and `g → k₀`. The reading budget therefore stays finite all the way to the damping wall, and the wall costs at most a factor 4 over the zero-detuning, zero-noise law `𝓛 = 1`.

*Proof.* Theorem 1 gives `𝓛 = ρ² φ(x, μ)²` with `ρ² ≤ 1+η²` and `x = |g|/(k₀ ρ) < 1`. The noise fraction satisfies `(1+μ(1−x²))/(1+μ(1−x)) ≤ 1+x`, because the difference of `(1+x)` times the denominator and the numerator is `x ≥ 0`. Hence `φ ≤ (1+x)²/(1+x²)`. For `x < 1`, `(1+x)² < 2(1+x²)`, since the difference is `(1−x)² > 0`. Thus `φ < 2` and `𝓛 < 4ρ² ≤ 4(1+η²)`. Sending `μ → ∞` makes the noise inequality an equality, and sending `x → 1` makes `(1+x)²/(1+x²) → 2`. Reaching `x → 1` forces `ρ → 1`, hence `η → 0`. ∎

**Theorem 4c (the Hamiltonian commutes with the port).** If `[H, T] = 0`, then in every dimension, for every spectrum of `H`, and for every noise ratio,

```
𝓛(g) ≤ ((1+γ)² / (1+γ²))² < 4.
```

Zero noise is the smaller endpoint `((1+γ)/(1+γ²))²`. The detuning does not appear.

*Proof.* `k₀ = c = 1`. Then `T = |u⟩⟨u| − |v⟩⟨v|`, and commuting forces `Hu = ω_u u`, `Hv = ω_v v`, with `H` preserving the dark complement. The generator is diagonal in that basis. A diagonal entry with damping `α` and frequency `ω` solves `(α+iω)C + C(α−iω) = 2`, so `C = 1/α`: the frequency cancels. Hence `u†Cu = 1/(1−γ)`, `v†Cv = 1/(1+γ)`, and every dark mode has `C = 1`. Differentiating the same way, `u†C′u = 1/(1−γ)²`, `v†C′v = −1/(1+γ)²`, and `C′` vanishes on the dark complement, so those modes contribute no Fisher information. Then `q = γ/(1−γ²)` and `q′ = (1+γ²)/(1−γ²)²`. At zero noise the best Rayleigh quotient of `C′` against `C` is `1/(1−γ)`, the mean port intensity is `1/(1−γ²)`, and `𝓛 = ((1+γ)/(1+γ²))²`. At infinite noise `‖C′‖_op = 1/(1−γ)²` and `𝓛 = ((1+γ)²/(1+γ²))²`. The noise-endpoint principle puts every finite ratio in between, and the infinite-noise value is the larger one. Finally `2(1+γ²) − (1+γ)² = (1−γ)² > 0` for `γ < 1`, so the square is strictly less than 4. ∎

**Theorem 4d (one leaked mode, at the wall).** The constant 4 does not survive a leak. On the soft ancilla of Theorem 2(b), `k₀ = c = 1`, the stationary covariance in the `(u₊, u₋, w)` basis is diagonal in the port modes plus one imaginary coupling,

```
C₀₀ = (2 − g + 2η²)/((2−g)(1+η²−g)),    C₁₁ = 1/(1+g),
C₂₂ = (g² − 3g + 2 + 2η²)/((2−g)(1+η²−g)),    C₀₂ = i g η/((2−g)(1+η²−g)).
```

As `g → 1` the infinite-noise overhead tends to the finite value

```
𝓛_∞(η) = 16 (4η⁴ + 3η² + 1 + √(16η⁶ + 17η⁴ + 6η² + 1))² / (9η⁴ + 8η² + 4)²
```

for `η > 0`, and `𝓛_∞(0) = 4`. At `η² = 9/100` this already exceeds `4(1+η²)`. For every `η`,

```
𝓛_∞(η) < 5(1+η²).
```

*Proof.* The displayed `C` is the unique solution of the Lyapunov equation; substituting it back is a 3×3 identity, checked in `test_ancilla_wall_is_exact_and_between_four_and_five`. Differentiating and setting `g = 1` gives `q′ = (9η⁴ + 8η² + 4)/(8η⁴)` and a `C′` whose largest eigenvalue is `(4η⁴ + 3η² + 1 + √Δ)/(2η⁴)` with `Δ = 16η⁶ + 17η⁴ + 6η² + 1`. The ratio of those two is the displayed `𝓛_∞`. At `η² = 9/100` write `𝓛_∞ − 4(1+η²)` through the isolated square root as `A + B√r²` with `A < 0`. Then `B² r² − A² = 5121769327836519325239 / 10²⁰ > 0`.

For the factor 5, set `z = η²`, `a = 4z² + 3z + 1`, `d = 9z² + 8z + 4`, `r² = 16z³ + 17z² + 6z + 1`, and `P = 16(a² + r²) − 5(1+z)d²`. Then `P = −(z+1)(405z⁴ + 464z³ + 296z² + 160z + 48)`, negative for `z ≥ 0`, and

```
P² − (32a)² r² = 164025z¹⁰ + 703890z⁹ + 1370761z⁸ + 1428096z⁷ + 866864z⁶
  + 298880z⁵ + 49440z⁴ + 12800z³ + 15360z² + 7680z + 1280,
```

every coefficient positive. Hence `P + 32a √r² < 0`, which is `𝓛_∞ < 5(1+z)`. ∎

**Theorem 4e (two dark modes coupled to the same port).** A scalar effective damping does not determine the wall. In units `k₀ = c = 1`, take the basis `(u₊, u₋, w₁, w₂)` and the Hermitian Hamiltonian

```
B = t [[1, 0], [1, 1]],     H = [[0, −iB], [iBᵀ, 0]],     t > 0.
```

Both dark modes participate since `B` has rank two. The spectral half-diameter is `η = (1+√5)t/2`, the largest singular value of `B`. At `t = 2` the infinite-noise wall is

```
𝓛∞ = (788768 λ / 585725)² = 9.686875906974…,
```

where `λ` is the unique root in `(9/4, 5/2)` of

```
116654054592 λ⁴ − 290090235756 λ³ + 29473813321 λ² + 40004536552 λ + 2941480128 = 0.
```

Every value of the soft-ancilla formula in Theorem 4d is strictly below 9. Along this entire four-mode family the wall nevertheless satisfies, for every noise ratio and `z = t²`,

```
lim_{g ↑ 1} 𝓛(g) < [11(1+2z)/(5(1+z))]² < 5(1+η²).
```

*Eliminating the dark modes.* Write `A = I − T + iH` for the drift at the wall. The dark block of `sI+A` is `(s+1)I`. Its Schur complement on the port plane is

```
S(s) = diag(s, s+2) + z [[1, 1], [1, 2]]/(s+1).
```

The shared dark mode couples the slow and fast ports through `z/(s+1)`. At zero frequency, eliminating the fast port as well gives the positive scalar `z − z²/(2+2z)`, equal to `12/5` at the witness. The covariance integrates the transfer over frequency, including the noise entering through the eliminated modes. The following wall calculation retains that dependence.

*Closed Lyapunov solution.* All eigenvalues of `A` have positive real part. Indeed, an eigenvector with zero real part would lie in the kernel of `I−T`, spanned by `u₊`, and `Bᵀu₊ ≠ 0` in port coordinates. Thus the covariance and its derivative extend continuously to `g = 1`. At the wall they uniquely solve

```
AC + CAᵀ = 2I,                 AD + DAᵀ = TC + CT,       D = ∂_g C|₁.
```

The determinant of `sI+A` is `(s+1)⁴ + (3z−1)(s+1)² − z(s+1) + z²`. Write its coefficients in descending order as `(1,a,b,c₁,d) = (1,4,5+3z,2+5z,z(z+2))`. Define the four coefficients of its adjugate by

```
J₃ = I,   J₂ = aI − AJ₃,   J₁ = bI − AJ₂,   J₀ = c₁I − AJ₁.
w = 2d(abc₁ − a²d − c₁²) = 2d(19z² + 72z + 36),
     ⎛ ab−c₁   0   −ad       0       ⎞
W =  ⎜   0     ad    0      −c₁d     ⎟
     ⎜  −ad    0    c₁d      0       ⎟
     ⎝   0   −c₁d    0   d(bc₁−ad)   ⎠
G(V) = Σ_{j,k=0}³ W_jk J_j V J_kᵀ,     N = G(2I),     E = G(TN+NT).
```

These matrix polynomials give `C = N/w` and `D = E/w²`. Indeed, in the list `(J₀,J₁,J₂,J₃)`, left multiplication by `A` has coefficient matrix `F` with superdiagonal `−1`, last row `(d,c₁,b,a)` and all other entries zero. This follows from `AJ₀ = dI` and the three adjugate recurrences. Multiplication gives `FW+WFᵀ = diag(0,0,0,w)`. Since `J₃ = I`, this yields `AG(V)+G(V)Aᵀ = wV`. Equivalently, the two numerator identities are `AN+NAᵀ = 2wI` and `AE+EAᵀ = w(TN+NT)`.

This gives the exact wall at any strength and noise. Put `p = (E₀₀−E₁₁)/2`, `m = (N₀₀+N₁₁)/2`. For finite `μ`, take `(V,f) = (N+μwI,m+μw)`. For infinite noise take `(V,f) = (I,1)`. The wall is the square of the largest absolute root of the explicit quartic `det(x p V − f E)`, by the Rayleigh quotient in §1.

<details>
<summary>Scalar closed form for the four-root expression</summary>

Make the quartic monic and set `x = ℓ+y`, choosing `ℓ` to remove its cubic term. Write the result as `y⁴+P y²+Q y+R`. Put `a₂=2P`, `a₁=P²−4R`, `a₀=−Q²`, and `s=√(a₂²−3a₁)`. Define

```
v = [−a₂ + 2s cos(⅓ arccos((9a₂a₁−2a₂³−27a₀)/(2s³)))]/3,     u = √v.
```

At `s=0` use `v=−a₂/3`. This is the largest root of `v(v+P)²−4Rv−Q²=0`. Its three roots are the squared pair sums of the four real centered roots, one per pairing. Factoring the depressed quartic into quadratics with linear coefficients `±u` gives

```
√𝓛_wall = max_{σ=±1} ( |ℓ+σu/2| + ½√(−2P−v−2σQ/u) ).
```

At `u=0` all four centered roots vanish and the expression is `|ℓ|`.

</details>

At `t=2`, substitution gives `q′ = p/w² = 585725/788768` and the displayed integer quartic for the eigenvalues of `D` itself. Its signs at `−1, −1/5, 0, 9/4, 5/2` alternate starting with positive. Hence its largest absolute root exceeds `9/4 > 3q′`, giving `𝓛∞ > 9`. To compare with every possible ancilla parameter, write `y = η_eff²` and use `a₀ = 4y²+3y+1`, `d₀ = 9y²+8y+4`, `r₀² = 16y³+17y²+6y+1` from Theorem 4d. Then `3d₀−4a₀ = 11y²+12y+8 > 0` and

```
(3d₀−4a₀)² − 16r₀² = 121y⁴ + 8y³ + 48y² + 96y + 48 > 0.
```

Thus the ancilla has `4(a₀+r₀)/d₀ < 3`, as claimed.

*Budget for the family.* It suffices to bound the zero- and infinite-noise pencils by the noise-endpoint principle below. For each endpoint `(V,f)`, form

```
M± = 11(1+2z)pV ± 5(1+z)fE.
```

Both matrices are positive definite for every `t > 0`. For each sign and each leading minor of order `k=1,…,4`, expand its determinant in `t` using the integer polynomials above. The table gives the degree of each expansion and the smallest nonzero coefficient across its four minor orders.

| Endpoint | Degree | Minimum for `M+` | Minimum for `M−` |
|---|---:|---:|---:|
| Infinite noise | `18k` | 5336 | 2056 |
| Zero noise | `26k` | 228224 | 97024 |

Sylvester's criterion now gives the claimed strict bound on both endpoint pencils (`p > 0` also follows by adding the two infinite-noise margins). Finally `121(1+2z) < 125(1+z)²` and `2z < η²`. This proves the budget on the stated family. ∎

**Checked.** `test_two_dark_wall_lyapunov_and_budget_certificate` verifies both Lyapunov identities and all sixteen minor signs over the integer polynomials. It also compares the wall with `overhead()` at three noise levels. `test_two_dark_wall_exceeds_every_soft_ancilla_wall` checks the isolated root against the large-noise, near-wall evaluator.

**Theorem 4f (full port response, two dimension-free ranges).** For every finite dark space and every noise ratio, the wall obeys
`limsup_{g ↑ k₀} 𝓛(g) < 5(1+η²)` if `η ≤ 1/2` or `η ≥ 27`. For all `η`, the same limsup is at most `max{3600, 5(1+η²)}`. Theorem 4l treats the intervening interval.

*Full-frequency identity.* Use the units of F1. Write `B = [u₊,u₋]`, `J = diag(1,−1)`, `T = BJBᴴ`, `K = I−T`, and `A = K+iH` at the wall. If `Hu₊` is not proportional to `u₊`, all eigenvalues of `A` have positive real part by the kernel argument of Theorem 4e. Both Lyapunov solves then extend analytically to the wall. In port and dark coordinates, for `s=iω` put

```
G = ((1+s)I + iH_dd)⁻¹,
S = sI + I−J + iH_pp + H_pd G H_dp,
U = S⁻¹,              V = [ I ; −iG H_dp ] U.
```

Here `U=Bᴴ(sI+A)⁻¹B` and `V=(sI+A)⁻¹B`. The lower rows restore the response of a readout in the dark space. Write `∫` for integration over the entire real frequency axis with measure `dω/π`, and `Re U=(U+Uᴴ)/2`. The endpoint covariance shift `X=C−I`, slope `D=C′`, and measured slope `q′` satisfy

```
X = ∫ V J Vᴴ,          D = X + P,          P = 2 ∫ V J (Re U) J Vᴴ ⪰ 0,
Tr P = 2q′,            Tr(C⁻¹ P C⁻¹) = Tr(I−C⁻¹)² ≤ 2.
```

Indeed, for the interior drift write `R=(sI+A_g)⁻¹`. Since `Re R = R K_g Rᴴ = Rᴴ K_g R` and `C_g=∫RRᴴ`, one has `C_g−I=g∫ R T Rᴴ` (the Lyapunov equation for the shift has forcing `2gT`). Differentiate using `R′=RTR`, then set `g=1`. This yields the two integrals, with `Re U=VᴴKV`. On a stable neighborhood of the wall the differentiated integrands have an integrable majorant by the resolvent expansion at infinity. Taking traces of the stationary equation gives `Tr(C_g−I)=g Tr(TC_g)`. Differentiation at the wall gives `Tr(D−X)=2q′`.

Put `Z=C⁻¹`. The Riccati identity `Z A_g + A_gᴴ Z=2Z²`, with `Z=C_g⁻¹` in the interior, gives `Tr Z=Tr K_g=n` after multiplication by `Z⁻¹`. Hence `Tr ZDZ=0` at the wall. Subtracting `ZXZ=Z−Z²` gives the second trace identity. In a covariance eigenbasis, `1/c_j=1−⟨T⟩_j` by the diagonal stationary equation, so `Tr(I−Z)²=Σ⟨T⟩_j² ≤ Tr T²=2`.

The optimal readout, including its dark component, can also be recovered from the two-by-two function `U` alone. On `L²(dω/π; ℂ²)`, define `Ff=∫V(ω)f(ω)` and `G₀=FᴴF`. Its integral kernel is
```
G₀(ω,ξ) = [U(ω)ᴴ + U(ξ) + 2U(ω)ᴴ J U(ξ)] / [2+i(ξ−ω)].
```
This follows by sandwiching `R(ω)⁻ᴴ+R(ξ)⁻¹=[2+i(ξ−ω)]I−2T` between `V(ω)ᴴ` and `V(ξ)`. In particular `q′=∫Tr[J(Re U)J G₀(ω,ω)]` and `m=1+½∫Tr(UJUᴴ)`. By polar decomposition of `F`, the covariance shift and slope on its range are unitarily equivalent to `G₀^{1/2} J G₀^{1/2}` and `G₀^{1/2}(J+2J(Re U)J)G₀^{1/2}` on the support of `G₀`, with the middle factors acting by pointwise multiplication. On the orthogonal complement both shifts vanish. Thus the two-frequency kernel retains the information needed for the Fisher optimum.

*Two estimates for all readouts.* Set `k=√q′`, `m=Tr(BᴴCB)/2`, and let `r∞=‖D‖/q′` and `r₀=m‖Z^{1/2} D Z^{1/2}‖/q′` be the square roots of the two noise-endpoint overheads. Unsubscripted norms here are operator norms. Writing `𝒜(Y)=AY+YAᴴ`, one has `𝒜(X)=2T` and `𝒜(D)=TC+CT`. Multiplying out `𝒜(X²)` gives
`P=X²/2+𝒜⁻¹(XKX) ⪰ X²/2`. In particular `‖X‖_F ≤ 2k`, and `k>0` since `T≠0`. The two trace identities yield

```
r∞ ≤ 2 + ‖X‖/k²,             r₀ ≤ m(1+2k)/k²,             m ≤ 1+√2 k.
```

For the middle estimate, `ZX=I−Z` has norm at most 1. The positive matrix `Z^{1/2}PZ^{1/2}` has norm at most its trace, and `Tr ZP ≤ √(Tr P · Tr ZPZ) ≤ 2k`. The last estimate is Cauchy–Schwarz against the rank-two port projection. Monotonicity of the noise factor on each fixed readout bounds every noise ratio by the larger endpoint.

*Small diameter.* Let `c` be the largest covariance eigenvalue, `w` an associated unit eigenvector, and `y=c−1`. The soft diagonal of the stationary equation gives `1 ≤ η‖(I−u₊u₊ᴴ)Cu₊‖`. Also `|⟨w,u₊⟩|² ≥ ⟨w,Tw⟩ = 1−1/c`. The variance of `C` on `u₊` is at most `‖(C−cI)u₊‖² ≤ (c−1/2)²/c < c`, using `C ⪰ I/2`. Thus `y > η⁻²−1 ≥ 3` for `0<η≤1/2`, and `‖X‖=y`.

Set `W=P−X²/2 ⪰ 0`. The soft diagonal of `𝒜(W)=XKX` gives a second variance constraint. Its right side on `u₊` is at least `‖(I−u₊u₊ᴴ)Xu₊‖² ≥ η⁻²`, since `K ≥ I−u₊u₊ᴴ`. The absolute value of the left side is at most `2η √Var_{u₊}(W) ≤ η Tr W` (center the spectrum of the positive matrix `W` at its midpoint). Consequently `Tr W ≥ η⁻³`. Write `t=√(2/η³) ≥ 4`. Taking the trace of `P=X²/2+W` gives `4k² ≥ y²+t²`, and therefore `r∞ ≤ 2+4y/(y²+t²) ≤ 2+2/t`. The first bound on `4k²` is strict since `Tr Z=n` and `X≠0` force both signs in `X`.

The positive diagonal entries of `T` in any basis sum to at most 1 since `T≤u₊u₊ᴴ`; the absolute values of its negative entries likewise sum to at most 1. The entry of `w` in the covariance eigenbasis is `y/(1+y)`. The remaining positive entries thus sum to at most `1/(1+y)`, giving a second covariance eigenvalue at most `1+1/y` and
`Tr(I−Z)² ≤ 1+(y²+1)/(1+y)²`. Hence `m≤(1+y)²/(2y)`. Retain this bound on the second trace in the zero-noise estimate to obtain
```
r₀/2 ≤ (y+1)²/[y(y²+t²)] + (y+1)√(y²+y+1)/[y√(y²+t²)] < 1+1/t.
```
For the scalar inequality, put `a=y(y²+t²)(t+1)−t(y+1)²`. Clearing the denominator and squaring requires `a>0` and `a²−t²(y+1)²(y²+y+1)(y²+t²)>0`. To check on the entire quadrant `y≥3, t≥4`, substitute `(y,t)=(3+v+x,4+v)` and `(3+v,4+v+x)` with `v,x≥0`. In both expansions each polynomial has positive constant term and smallest nonzero coefficient 1. The numbers of nonzero coefficients are respectively `(14,40)` and `(14,42)`. Finally `2/t=√(2η³)≤η` in this range and `5(1+η²)−(2+η)²=(1−2η)²`. Both noise endpoints satisfy the strict budget.

*Small slope.* Suppose `k≤1/24` and put `a=2k≤1/12`. Since `‖X‖≤a`, the spectrum of `C` lies in `[1−a,1+a]`. Write `P=X²/2+W` with `W⪰0`. The second trace identity gives `Tr ZWZ=Tr(ZX)²/2`, hence `Tr W ≥ (1−a)²‖X‖_F²/[2(1+a)²]`. Using `Tr P=2k²` gives
`‖X‖_F ≤ Fk` with `F=√2(1+a)/√(1+a²)`.

Stationarity gives `TC+CT = 2X+i[H,X]`. The two summands on the right are orthogonal in the Frobenius inner product. Their squared norms sum to at most `4(1+η²)‖X‖_F²`. In a covariance eigenbasis the left side has Frobenius norm at least `2(1−a)‖T‖_F = 2√2(1−a)`. Consequently `1/k ≤ F√(1+η²)/[√2(1−a)]`. On any readout, the noise factor relative to infinite noise is at most `(1+a/√2)/(1−a)`, using the bound on `m`. Combining with `r∞≤(F+a)/k` gives

```
√𝓛 / √(1+η²) ≤ (1+a/√2) F(F+a) / [√2(1−a)²]
              ≤ (17/16) · 13(13√2+1)/121 < √5.
```

Here `1+a/√2 ≤ 17/16` and `F≤13√2/12`; the final strict inequality also follows with `√2<17/12`.

*Remaining slopes.* For `1/24 ≤ k ≤ 1/4`, the noise factor relative to infinite noise is at most `(1+2k)/(1−2k)`, while `r∞≤2+2/k`. Their product is at most 60 because `−124k²+54k−2 ≥ 0` by concavity and the two endpoints. For `k≥1/4`, the initial estimates give `r∞≤10` and `r₀≤(1/k+2)²≤36`. Hence `√𝓛≤60` throughout the remaining slopes, and `60² < 5(1+27²)`.

If `Hu₊` is proportional to `u₊`, including `η=0`, the soft variance and slope are `(1−g)⁻¹` and `(1−g)⁻²`. The complementary drift has damping at least 1, so its covariance and slope stay bounded, and its covariance stays above `I/2`. The soft port thus gives the leading eigenvalue at both noise endpoints. Their overheads tend to 1 and 4, respectively. This completes the endpoint cases. ∎

**Checked.** `test_full_frequency_wall_identity_with_complex_dark_couplings` integrates the full-frequency Schur response on a fixed complex five-mode leak and compares its wall with `overhead()`. `test_small_diameter_wall_scalar_certificate` checks both polynomial identities on their full quadrants.

**Theorem 4g (excess total power).** In the units of F1, put `τ=Tr(C−I)` at a stable wall. For arbitrary finite dark space and every noise ratio,
```
𝓛_wall ≤ max{(26/3)², 5(1+η²)}.
```
In particular the factor of five holds if `η ≥ √(631/45)` or `τ ≤ 9/70`. Together with Theorem 4f this leaves `1/2 < η < √(631/45)` for leaks with both `τ > 9/70` and `q′ > 1/576`.

*Power and slope.* Keep the full-frequency identities for `X,D,P` in Theorem 4f. Write `Cᵣ=2∫₀^∞ e^{−Aᴴt}e^{−At}dt` for the covariance of the adjoint drift. Cyclicity gives `Tr Cᵣ=Tr C`, and the inverse trace identity of Theorem 4f gives `Tr Cᵣ⁻¹=Tr C⁻¹=n`. For either covariance, the eigenvalues `c_j` therefore satisfy
```
Σ (c_j−1)²/c_j = τ.
```
The shift is nonzero, so `τ>0`. Define `0<a<1` by `τ=a²/(1−a)` and write `d=1−a`. Each summand is at most `τ`, giving `dI ≤ C,Cᵣ ≤ I/d`. Also `C ≥ I/2` by F3. Write `N=Tr X²` and `k=√q′`. In the eigenbasis of `C` the diagonal damping is `1/c_j`. Consequently `Tr XKX=τ`. The integral solution for `W=P−X²/2=𝒜⁻¹(XKX)` gives `2 Tr W=Tr(Cᵣ X K X)`, whence
```
4k² = N+Tr(Cᵣ X K X) ≥ N+dτ = N+a².
```

*Endpoint readouts.* For an arbitrary unit readout let `c_b=bᴴCb`, `p_b=bᴴPb`. The slope is `c_b−1+p_b`, with `0≤p_b≤2k²`. Let `y=λ_max(C)−1` and `m=Tr(BᴴCB)/2` as in Theorem 4f. The positive slope divided by `k²` at infinite noise is at most `2+y/k² ≤ 2+2/a`, since `4k²≥y²+a²`. A negative slope has magnitude at most `1−c_b`, and likewise has ratio at most `2/a`.

For a positive zero-noise slope the ratio is at most `m[2+(c_b−1)/k²]/c_b`. If `k²≤1/2`, this increases with `c_b`. Its value at `1+y` is at most `2+2/a`, since `m≤1+y`. If `1/2≤k²≤1` it decreases with `c_b≥1/2`. Using `m≤1+√2 k` gives the bound `(1+√2 k)(4−1/k²)≤3(1+√2)`. For `k≥1`, Theorem 4f gives `r₀≤(1+√2 k)(1+2k)/k²≤3(1+√2)`.

For the negative zero-noise slope put `l=λ_min(C)`, `b₀=1−l≤a`, and `v=√(N−b₀²)`. Since `D=(C²−I)/2+W` and `W⪰0`, the normalized negative response is bounded by `m(l⁻¹−l)/(2k²)`. Cauchy–Schwarz on the positive part of `X` gives `m≤1+v/√2`. Thus the negative ratio is at most
```
2(1+1/l) b₀ (1+v/√2)/(b₀²+v²+a²)
    ≤ (1+1/l)(1+√(1+a²))/(2a).
```
Indeed, the maximum of `(1+v/√2)/(e+v²)` for `v≥0` is `(1+√(1+e/2))/(2e)`; use `e=b₀²+a²≤2a²` and `b₀/e≤1/(2a)`.

*Bandwidth.* In a covariance eigenbasis the stationary equation gives `T_{jj}=1−1/c_j` and `|T_{ij}|=|H_{ij}| |c_i−c_j|/(c_i+c_j)` for `i≠j`. The latter scalar fraction is at most `|log c_i−log c_j|/2` by `|tanh x|≤|x|`. Since `‖[H,log C]‖_F≤2η‖log C‖_F` and `(log c)²≤(c−1)²/c` by `|x|≤|sinh x|`,
```
2 = Tr T² ≤ Tr(I−C⁻¹)² + η² Tr(log C)² ≤ τ/d + η²τ.
```
Equivalently `a²(1+η²) ≥ 2(1−a)−a³/(1−a)`.

If `a≤3/10`, the negative zero-noise bound above is at most `2+2/a`. Indeed `l≥1−a`, `√(1+a²)≤1+a²/2`, and `2(1−a²)−(2−a)(1+a²/4)=a(1−5a/2+a²/4)>0`. The other bounds are also at most `2+2/a`. Finally `4(1+a)² < 5[2(1−a)−a³/(1−a)]` throughout this interval: the left side increases, the right side decreases, and the strict inequality at `a=3/10` is `169/25 < 953/140`. This proves the factor of five when `τ≤9/70`.

If `a≥3/10`, the positive endpoint bounds and the infinite-noise negative bound are at most `26/3`. For the negative zero-noise bound on `3/10≤a≤1/2`, use `(1+1/l)/a ≤ 2/a+1/(1−a)`, which decreases there. The bound is at most `(1+√(5/4))(20/3+10/7)/2 <26/3`. On `1/2≤a<1`, use `l≥1/2`; the function `(1+√(1+a²))/a` decreases, so the bound is at most `3(1+√(5/4))<26/3`. The noise-endpoint principle finishes the proof. When the soft mode is invariant the two endpoint limits from Theorem 4f apply directly. ∎

**Checked.** `test_excess_power_wall_with_distinct_adjoint_covariance` verifies the trace identities for a directed chain at `η=4`, where the forward and adjoint covariance determinants differ by `64512/5640625`. It compares both noise endpoints with `overhead()` from the stable side.

**Corollary 4h (negative slopes).** In every finite dimension and at every spectral diameter, a readout with negative covariance slope satisfies the factor-of-five budget at both noise endpoints. Thus any strict violation must have a readout whose variance *increases* with the coupling.

*Proof.* It suffices to treat `1/2≤η≤15/4` by Theorems 4f and 4g. Take `b=1−λ_min(C)∈[0,1/2]`, `l=1−b`, `y=λ_max(C)−1`, and `z=√(N−b²)` with the notation of Theorem 4g. The eigenvector for `l` has diagonal entry `−b/l` in `T`, so its port projection weight is at least `b/l`. The weights on the positive eigenspace of `X` belong to `[0,1]` and sum to at most `2−b/l`. Their sum of squares is at most `1+(1−b/l)²` by convexity. Consequently
```
m ≤ M+√c z,      M=1−b²/(2l),       c=[1+(1−b/l)²]/4,       M≥l.
```
The soft variance bound `Var_u(C)≥η⁻²` and the spectral width bound `Var_u(C)≤(y+b)²/4` give `y≥y₀=max(0,2/η−b)`. The two extremal summands of the excess power and the bandwidth inequality give
```
τ ≥ τ₀ = max{b²/l + y₀²/(1+y₀), 2/(η²+2)}.
```
Indeed `Tr(I−Z)²≤2τ` because `l≥1/2`. Define `a₀=2/(1+√(1+4/τ₀))`, `s=max(2/η³,a₀²)`, `e=b²+s`. Combining the soft flux inequality `Tr W≥η⁻³` of Theorem 4f with Theorem 4g yields `4k²≥z²+e`; the flux inequality itself used only `K≥I−u₊u₊ᴴ` and holds for all `η>0`. From `D⪰(C²−I)/2`, a negative zero-noise ratio is at most `2b(1+1/l)(M+√c z)/(e+z²)`. The same bound covers infinite noise since `M≥l`. Maximizing the displayed fraction over `z≥0` gives the common bound
```
R₋(η,b) = b(1+1/l) [ M+√(M²+ce) ] / e.
```
A rational interval certificate proves `R₋²<5(1+η²)` on the entire rectangle. Here are its bounds and stopping rule. On `[h,H]×[u,v]`, bound `y₀,τ₀,a₀,s,e` successively from below using `y₀≥max(0,2/H−v)`, `b²/l≥u²/(1−u)`, and `e≥u²+s_lower`. In `R₋`, use `v` for its leading `b`, `1−v` for `l`, the values of `M,c` at `u` for their upper bounds, and the lower bound for `e`. The whole quotient `[M+√(M²+ce)]/e` decreases in `e`. Round square roots outward to multiples of `2⁻¹⁶`. Accept a rectangle when the squared upper bound is less than `5(1+h²)`; otherwise bisect its longer side relative to the starting rectangle, choosing the `η` side on ties. The exact certificate has 299 accepted rectangles, all at depth at most 12. The test `test_negative_wall_slope_interval_certificate` recomputes the covering with rational arithmetic. ∎

**Theorem 4i (zero detector noise).** At zero detector noise every readout in every finite dimension satisfies `𝓛_wall ≤ 5(1+η²)`.

*Positive readouts.* By Corollary 4h it suffices to bound the positive response `m b₁ᴴD b₁/(q′ b₁ᴴCb₁)` of a unit readout `b₁`. Keep `y=λ_max(C)−1`, `b=1−λ_min(C)`, `c=1+y`, `l=1−b`, `w=Tr W`, so `4q′=N+2w`. Write `f=c−1/c`. Positivity of the Lyapunov inverse gives the operator bound
```
0 ≤ W = 𝒜⁻¹(XKX) ≤ τ C/2,
```
because `XKX⪰0` has trace `τ` and `𝒜⁻¹(I)=C/2`. It follows that the positive ratio is at most `2m(f+τ)/(N+2w)`.

There is a second bound when the trace `w` is small. The spectral inequality `C² ≤ (c+l)C−cl I` and `W≤wI` imply
```
b₁ᴴD b₁ / b₁ᴴCb₁ ≤ [c+l+(2w−cl−1)/(b₁ᴴCb₁)]/2.
```
If `2w≤cl+1`, use `b₁ᴴCb₁≤c` on the right. The normalized ratio is then at most `(m/c)[2+2(c²−1−N)/(N+2w)]`. If `2w≥cl+1`, the first bound is at most `2m(f+τ)/(N+cl+1)`. This split keeps the contribution of `W` in the numerator tied to its contribution to the measured slope.

*Scalar bounds used in the certificate.* Put `y₂=min(y,1/y)` and `l₂=(1−b)/(2−3b)`. The diagonal entries of `T` in a covariance eigenbasis have total positive mass and total negative mass each at most one. Removing the largest positive eigenvalue of `X` leaves positive eigenvalues at most `y₂`. Removing its most negative eigenvalue leaves covariance eigenvalues at least `l₂` on the remaining space, by applying the same mass bound to the negative entries of `T`. Since the port projection has weight at least `b/l` on the minimum eigenvector and trace two,
```
m ≤ 1+[y+(1−b/l)y₂−b²/l]/2,    τ ≤ (y²+y₂)/(1+y)+b.
```
For the second inequality use `τ=Σ x_j t_j`, with `x_j=c_j−1` and `t_j=x_j/c_j`, and bound the total remaining positive mass by `1/(1+y)`. The two extremal eigenvalues contribute `Nₑ=y²+b²` and `τₑ=y²/c+b²/l`. Every remaining summand of `N` is at least `l₂` times the corresponding summand of `τ`, so `N≥Nₑ+l₂(τ−τₑ)`. We also have
```
τ ≥ max(τₑ, 2/(η²+2), 1/η²),       2w ≥ max(2/η³, a²).
```
Here `τ=Tr XKX ≥ ‖(I−u₊u₊ᴴ)Xu₊‖² ≥ 1/η²`; the other bounds were proved above. To apply the first readout bound, the function `(f+τ)/(Nₑ+2w_lower+l₂ max(0,τ−τₑ))` takes its maximum over a bounded `τ` interval at the breakpoint or an endpoint, since each piece is linear-fractional.

Three necessary bandwidth conditions shorten the certificate:
```
η(y+b) ≥ 2,     η²(y+b)² ≥ 4(1+2y)(1−2b),
η² y(y+b)² ≥ (1+y)²   if y>1.
```
The first follows from the soft variance bound. For the second, put `d_v=u₋ᴴCu₋`; the fast stationary equation gives `2d_v−1≤η√((c−d_v)(d_v−l))`. Maximizing the squared fraction `(c−d_v)(d_v−l)/(2d_v−1)²` gives `(c−l)²/[4(2c−1)(2l−1)]` when `l>1/2`; at `l=1/2` the claimed condition is automatic. For the third, the soft port has weight at least `y/(1+y)>1/2` on the top eigenvector. Its variance is consequently at most `y(y+b)²/(1+y)²`, by the spectral interval variance bound and its mean lower bound.

*Exact coverage.* Theorem 4f's estimate `r₀≤2(1+1/y)³` holds whenever `y>1` (it uses `k≥y/2` and the second-eigenvalue bound). This is less than `5/2` for `y≥13`. It remains to cover `[1/2,15/4]×[0,1/2]×[0,13]` in `(η,b,y)`. The test `test_positive_zero_noise_wall_interval_certificate` evaluates the preceding rational bounds on whole boxes, using an outward-rounded upper square root in the lower bound on `a`. It either excludes the box by the bandwidth conditions or proves a strict upper bound below `5(1+η_min²)` for the squared ratio. It bisects the widest side in units `(2,1/2,2)` with ties in coordinate order. The certificate closes at depth 24 with 7,207 terminal boxes. Combined with Corollary 4h and the diameter ranges of Theorems 4f–4g, this proves the zero-noise endpoint. ∎

**Theorem 4j (positive slopes at infinite detector noise).** In every finite dimension the factor of five holds for every noise ratio when `η ≥ 3/2`. For all `η` and every noise ratio, `𝓛_wall ≤ (21/4)(1+η²)`.

*The positive slope at infinite noise.* By Theorems 4g–4i this is the only endpoint and sign to check, on `3/2 ≤ η ≤ 15/4`, at a stable wall. Keep the full response of Theorem 4f. In the notation of Theorem 4i let `B₂=Tr(I−Z)²`, `R=√(5(1+η²))`, `t=Rq′+1/2`. Since `D=(C²−I)/2+W`, the desired inequality is `W ≤ tI−C²/2`. For `t>c²/2` it suffices that `Tr[W(tI−C²/2)⁻¹] ≤ 1`, by congruence and positivity. The function `z ↦ z/(tz−1/2)` is convex on `[c⁻²,l⁻²]`. Bound it by its endpoint chord at each eigenvalue of `Z²` and use `Tr W=w`, `Tr Z²W=B₂/2`. After multiplying by the positive endpoint denominators, the sufficient condition is
```
(t−c²/2)(t−l²/2) − wt + B₂ c²l²/4 ≥ 0.
```
The budget also holds whenever `2+2 max(0,2y−b²)/(N+2w) ≤ R`, since `W≤wI`, `4q′=N+2w` and `N≥y²+b²`. In particular `y≥13` is covered by `2+4/y<R`.

*Lower bounds on the traces.* For the two port diagonals of `X` their difference is `τ`. Including the off-diagonal soft row and column gives `N≥τ²/2+2/η²`. Also `2w≥τ/2` since `Cᵣ≥I/2`. One more bound retains the direction of the soft coupling. Write `u=u₊`, `v=u₋`, `Q=I−uuᴴ`, `h=QHu`, `ℓ=‖h‖>0`, `p=|vᴴh|²/ℓ²`, and `F=XKX`. Since `|Im(hᴴQXu)|=1`, weighted Cauchy–Schwarz on `Q` gives
```
f=uᴴFu ≥ 1/[ℓ²(1−p/2)].
```
Put `M=I−K/3` and `G=i[uuᴴ,H]`. The soft diagonal of `𝒜(W)=F` gives `f=Tr GW`. Since `G` has just the soft-to-complement blocks, `‖M⁻¹ᐟ²GM⁻¹ᐟ²‖=ℓ√(3(1+p)/2)`. Now `Tr KW=τ/2`, so positivity gives `f≤ℓ√(3(1+p)/2)(w−τ/6)`. Using `(1−p/2)²(1+p)≤1` and `ℓ≤η` proves
```
w ≥ τ/6 + √(2/3)/η³.
```

*Exact coverage.* The test `test_positive_infinite_noise_wall_interval_certificate` covers `[3/2,15/4]×[0,1/2]×[0,13]` in `(η,b,y)`. It uses the bandwidth exclusions and trace bounds of Theorem 4i, the two extra trace estimates above, and `B₂≥(y/c)²+(b/l)²`. Within each box let `n₀,w₀` be the lower bounds on `N,w`, and let `r` be a dyadic lower bound on `R`. Write `w=w₀+s`. Use `t=(r(n₀+2w)+2)/4` in the sufficient condition. This choice lowers the target matrix in the congruence argument. Check `t(0)>c²/2` first. The polynomial is quadratic in `s≥0` with positive leading coefficient `A=r(r−2)/4`. For lower bounds `B,C₀` on its linear and constant coefficients it suffices that `C₀>0` and either `B≥0` or `4AC₀>B²`. All comparisons use rational enclosures, including `40/49<√(2/3)`. With the bisection rule of Theorem 4i, 4,082 terminal boxes cover the entire domain at depth at most 24. This proves the remaining endpoint on this diameter range.

For `1/2≤η≤3/2`, run the same certificate with `R=√((21/4)(1+η²))`. The large-`y` bound still applies, and 62,293 boxes cover the remaining domain at depth at most 30. Together with Theorems 4f–4i and noise-endpoint monotonicity, this gives the stated all-dimensional factor of `21/4`. ∎

**Theorem 4k (alignment of the correction with the covariance).** Write `s₃(X)` for the third singular value of `X=C−I`, with missing singular values set to zero. The factor of five holds at every noise level in every finite dimension if `s₃(X)≤1/128` at a stable wall. For the remaining positive infinite-noise endpoint, the matrix inequalities below retain the directions in which the same drift generates `W`. In particular a violation requires `λ₂(W)>1/114688`, with the eigenvalues in decreasing order.

*The joint constraint.* Use `X,D` from the full frequency integral of Theorem 4f and `W=D−(C²−I)/2`. Center the spectrum of `H` at zero, which translates the frequency variable. Let `F=XKX`. For every real `a>0` put
```
Rₐ=(aI+A)⁻¹,     Jₐ=(A−aI)Rₐ,     Lₐ=2a Rₐ F Rₐᴴ.
W=Lₐ+Jₐ W Jₐᴴ.
```
The identity follows by multiplying on the left by `aI+A` and on the right by its adjoint and using `AW+WAᴴ=F`. Thus `W≥Lₐ` as matrices. In particular every readout `b` leaves at least `Tr[(I−bbᴴ)Lₐ]` of the trace of `W` outside its direction. The bound depends on the complex phases of the covariance, drift, and readout. Evaluation at `a` is an identity for the Gramian of the full response in 4f.

There is also an alignment identity on each distinct covariance eigenspace. Let `E_i` be its orthogonal projector, `c_i` its eigenvalue, `n_i=rank E_i`, and `t_i=1−1/c_i`. The common covariance equation fixes `E_i K E_i=E_i/c_i` and `E_i A E_j=−2c_i E_i T E_j/(c_i−c_j)` for `i≠j`. Taking the trace of the `E_i` block of `AW+WAᴴ=F` gives
```
Tr(E_i W)/c_i² − n_i t_i²/2 = 2 Σ_{j≠i} Re Tr(E_i T E_j W)/(c_i−c_j).
```
The right sides cancel in pairs upon summation, yielding the scalar moment of 4j. Before summation they fix how much diagonal weight `W` can transfer between covariance eigenspaces through its off-diagonal blocks.

For a scalar consequence, `F≥X²−XuuᴴX` with `u=u₊`, so rank-one interlacing gives `λ₂(F)≥s₃(X)²`. Taking `a=2+η≥‖A‖` and using the smallest singular value of `Rₐ` gives
```
λ₂(W) ≥ λ₂(Lₐ) ≥ s₃(X)² / [2(2+η)].
```

*A false obstruction with exact traces.* In the relaxation of 4j take `η=3/4` and take the following blocks, adjoining `C=I,W=0` on any extra coordinates:
```
C=diag(4,4/7),          W=[[181/80,1/2],[1/2,11/80]].
```
Here `det W=391/6400` on the block. The traces are `w=12/5`, `Tr Z²W=9/16=B₂/2`, `τ=18/7`, `N=450/49`, and `q′=(N+2w)/4=1713/490`. They satisfy both soft flux bounds `w≥η⁻³` and `w≥τ/6+√(2/3)/η³`. Even the reference slope can be matched. Choose the diagonal of `K` to be `(1/4,7/4)` on the block, with `Re K₁₂=537/1120` and `|K₁₂|²=7/16`. Then `K` has eigenvalues zero and two and `Tr KW=τ/2`, so `Tr(TD)/2=q′`. With `D=(C²−I)/2+W` and readout proportional to `(20,1)`, the squared ratio exceeds `5(1+η²)=125/16` by exactly `780228893461/30198366052416`.

No drift realizes this pair, even at larger bandwidth or with additional dark modes. Let `E=ran X`. In the block from `E` to `E⊥`, the equation for `W` gives `A_{E⊥,E} W_E=0` because `F` is supported on `E`. Invertibility of `W_E` gives `A_{E⊥,E}=0`; the same block of `AC+CAᴴ=2I` gives `A_{E,E⊥}=0`. The drift therefore reduces `E`. In the covariance eigenbasis let `t_i=1−1/c_i=T_{ii}` and `𝒜(Y)=AY+YAᴴ`. Expanding `𝒜(X²/2)={T,X}−F` gives
```
[𝒜(W−X²/2)]_ii=0,
[𝒜(W−X²/2)]_ij=−c_i c_j(t_i+t_j)T_ij    (i≠j).
```
On the two-dimensional block `t₁+t₂=0`, and the blocks to the other coordinates vanish. Uniqueness of the stable Lyapunov solve forces `W=X²/2`, contrary to `W₁₂=1/2`. This excludes every correction supported and invertible on a two-dimensional covariance shift except that forced value. At the declared bandwidth even this covariance exceeds the physical bandwidth allowance, as the rank-two calculation below shows with `ε=0`. The covariance itself is realizable at `η=√7/3`: keep the displayed `K`, take `H₁₂=−4iK₁₂/3` and both diagonal frequencies zero. The physical correction then gives `D=CX`, `q′=225/49` and an actual infinite-noise wall of `(196/75)²<80/9=5(1+η²)`. The displayed excess at `η=3/4` belongs only to the relaxation.

In fact `W` cannot have rank one at any stable wall. A unit vector in `ker W` has zero quadratic form against `AW+WAᴴ=F≥0`, hence lies in `ker F`. Rank one would imply `rank F≤1`. Since `rank F=rank(K¹ᐟ²X)≥rank X−1` and `Tr C⁻¹=n` forces both signs in the nonzero shift, this requires `rank X=2` and `u∈ran X`. On the neutral covariance space `E⊥`, the stationary equation gives `T_{E⊥,E⊥}=0`. Since `u∈E`, also `v∈E` for the fast port `v=u₋`. Then `K` reduces `E`, and the covariance equation makes `H` reduce it as well. The two-dimensional calculation above gives `W=X²/2` of rank two.

Exact commutation `[C,W]=0` also forces `rank X=2`. In this case the equation on each covariance eigenspace is `2W_i/c_i+i[H_i,W_i]=(c_i−1)²I/c_i`. Its unique solution gives `W=X²/2`. The off-diagonal defect above then permits couplings in `T` only between shifts with opposite `t_i` of equal magnitude. On the sum of the eigenspaces for `t_i=±t`, `t>0`, the diagonal blocks of `T` are `tI,−tI`, so its square is at least `t²I` there. Thus `rank X≤rank T=2`, and both signs in `X` give equality. In particular, every remaining obstruction needs nonzero covariance–correction commutator.

*A uniform neighborhood of rank two.* By 4f–4j it suffices to treat `1/2≤η≤3/2` at positive slope and infinite noise. Assume `s₃(X)≤ε=1/128`. The spectral width bound in 4i gives `y≥2/η−b≥5/6`, where `y=λ_max(X)` and `b=−λ_min(X)≤1/2`. By 4j, `y≥13` is already covered. Write `t=y/(1+y)∈[5/11,13/14]`. Remove the two covariance eigenvectors with the largest absolute shifts, including the one at `y`, and denote their orthogonal complement by `E₀`. Use subscript 0 for compression to this space. Then `‖C₀−I‖≤ε`. The stationary equation on this spectral subspace gives
```
{T₀,C₀}=2(C₀−I)+i[H₀,C₀−I],       ‖T₀‖≤d=(1+η)ε/(1−ε).
```
For the norm bound apply the integral inverse of `Y↦C₀Y+YC₀`, whose norm is at most `1/[2(1−ε)]`. Since `rank T₀≤2`, its absolute trace is at most `2d` and `Tr T₀²≤2d²`. From `Tr T=0` the second removed direction has diagonal entry `−r` with `|t−r|≤2d`. In particular `r≥5/11−5/127>ε/(1−ε)`. Its covariance eigenvalue `l=1/(1+r)` is the minimum, and `b=r/(1+r)`.

Put `c=1/(1−t)`. The off-diagonal stationary equation gives `|T_ij|=|H_ij||c_i−c_j|/(c_i+c_j)`. For the extremal pair, the top-to-complement block, and the bottom-to-complement block, the respective scalar multipliers are bounded by
```
k=(c−l)/(c+l),   p=(c−1+ε)/(c+1−ε),   m=(1+ε−l)/(1+ε+l).
```
In each extremal row of `H`, the squared norm available to the complement is at most `η²−|H₊₋|²`. Expanding `Tr T²=2` over the three blocks and bounding `Tr T₀²` gives the joint bandwidth condition
```
1−(t²+r²)/2−d² ≤ k²|H₊₋|²+(p²+m²)(η²−|H₊₋|²)
                ≤ η² max(k²,p²+m²).
```
It holds for arbitrary complement dimension and arbitrary relative phases.

The test `test_wall_with_small_third_covariance_shift` verifies the remaining scalar inequality over the entire rectangle in `(η,t)`. On each box it encloses `r` by `[t_min−2d_max,t_max+2d_max]∩[0,1]` and excludes the box if the bandwidth condition fails throughout. Otherwise it uses `N≥y²+b²`, `τ≥yt+br`, and the trace bounds of 4j in
```
λ_max(D)/q′ ≤ 2+2 max(0,2y−b²)/(N+2w).
```
Bisect the longer side, choosing the `t` side on ties. With rational arithmetic the 4,258 accepted boxes cover the rectangle at depth at most 21. The two noise endpoints and their finite-noise consequence follow from 4h–4j. The bound for invariant soft modes is already in 4f.

*Remaining alignment test.* Put `R=√(5(1+η²))`, `S=(C²−I)/2`, and `Q_b=I−bbᴴ` for a unit readout. A physical violation requires, and for that readout is equivalent to,
```
bᴴ S b − RN/4 > (R/2−1)w + Tr(Q_b W).
```
The last term measures the forced correction outside the proposed readout. It can be bounded from the same finite model before solving for `W` or `q′`. For fixed `a>0` let `L_m=Σ_{j=0}^{m−1}Jₐʲ Lₐ (Jₐᴴ)ʲ`, `w_m=Tr L_m`, and define the Hermitian margin
```
E_m = R(N+2w_m)I/4 − S − L_m.
```
Since `R>2`, the map `Y↦(R/2)(Tr Y)I−Y` preserves positive semidefiniteness. Thus `E_m` increases in matrix order to the physical margin `Rq′I−D`. In particular `E_m≥0` is a finite-order budget certificate. For a certificate in the other direction, `ρ=‖Jₐ²‖²<1` at a stable wall. Indeed `I−JₐᴴJₐ=4aRₐᴴKRₐ≥0` has kernel spanned by `(A+aI)u`. Its image under `Jₐ` is spanned by `(A−aI)u`, a different direction because `Hu` is not parallel to `u`. Equality in `‖Jₐ²x‖≤‖Jₐx‖≤‖x‖` is therefore impossible for nonzero `x`. At even order `m=2k`, tracing the exact remainder gives `w−w_m≤ρ^k w`, hence
```
E_m ≤ Rq′I−D ≤ E_m + (R/2) w_m ρ^k/(1−ρ^k) I.
```
A negative eigenvalue of the upper matrix certifies an actual violation. These two finite matrices converge to the same margin, so they decide every strict case for a specified physical model.

For example, let `K=diag(0,2,1,1)` and
```
5H = [[0,3,0,4],[3,0,−4,0],[0,−4,0,3],[4,0,3,0]].
```
Here `H²=I`, `Tr H=0`, so `η=1`. All four covariance shifts have magnitude greater than `1/128` by Sylvester's criterion on `X²−I/128²`. The order-zero margin has negative determinant even with `R=16/5>√10`. With `a=1` and the smaller `R=3`, the integer parts of 100 times the four leading minors of `E₁` are `213,1356,9529,8595`. Thus a single forced term certifies the positive endpoint. Independently, the exact Lyapunov solve gives `τ=338/153`, `q′=2349401/944163`, and an infinite-noise wall strictly between `(28053/10000)²` and `(28054/10000)²` against the budget of 10. The test `test_one_term_wall_alignment_certificate` verifies the matrix signs with rational arithmetic and checks the bracket against `overhead()`.

The two trace constraints can tighten the enclosure when `w` is available. Write `v=Rq′+1/2`, `M=vI−C²/2`, `d_v=(v−c²/2)(v−l²/2)`. Throughout the remaining interval `M>0`. Indeed `4q′≥y²+2/η³`, and `R(R−2)≥1/2+3η²>2η³` by `2R≤(2/5)R²+5/2`. Hence `(R−2)y²−4y+2R/η³>0`.

Put `L=L_m` and `V=M⁻¹ᐟ² L M⁻¹ᐟ²`. The actual positive endpoint exceeds the budget exactly when `λ_max(M⁻¹ᐟ² W M⁻¹ᐟ²)>1`. This eigenvalue lies in the following interval for every `m≥1`:
```
[ λ_max(V),  λ_max(V) + {v(w−Tr L)−(c²l²/2)(B₂/2−Tr Z²L)}/d_v ].
```
To prove it, iterate the joint identity and apply the convex chord of 4j only to the positive remainder `W−L`. The spectral radius of `Jₐ` is below one by stability, so both endpoints converge to the true eigenvalue. In particular an upper endpoint at most one certifies the physical budget; a strict violation for a specified model must give a lower endpoint above one at some finite order. Theorem 4l supplies the uniform factor-five bound for these models. ∎

**Theorem 4l (the dimension-free damping wall).** For every fixed finite-dimensional admissible Hamiltonian, every readout and every detector noise ratio,
```
limsup_{g ↑ k₀} 𝓛(g) ≤ 5(1+η²).
```
Use the wall units of 4f. By 4f–4j it suffices to prove `Rq′I−D≥0` on the stable wall for `1/2≤η≤3/2`, where `R=√(5(1+η²))`. All covariances and corrections below come from the same full-frequency two-port response of 4f.

*Physical margin and its remainder.* Keep `S=(C²−I)/2`, `F=XKX`, `N=Tr X²`, and the Cayley matrices of 4k. For any order `m≥0`, including `L₀=0`, put `Δ=Jₐᵐ W (Jₐᴴ)ᵐ` and `F_m=Jₐᵐ F (Jₐᴴ)ᵐ`. Iteration and commutation of `Jₐ` with `A` give the exact identities
```
E = Rq′I−D,                         E_m = R(N+2 Tr L_m)I/4−S−L_m,
W = L_m+Δ,                          AΔ+ΔAᴴ = F_m,
E−E_m = (R/2)(Tr Δ)I−Δ ≥ 0.
```
For the distinct eigenspaces of `C` write `Y_ij=E_i Y E_j` and `b_i=E_i b`. The readout contribution of the remainder is `(R/2)Σ_i Tr Δ_ii−Σ_{ij} b_iᴴ Δ_ij b_j` for unit `b`. Before taking any traces, its blocks obey
```
(1/c_i+1/c_j)Δ_ij + i(H_ii Δ_ij−Δ_ij H_jj)
  = (F_m)_ij − Σ_{k≠i} A_ik Δ_kj − Σ_{k≠j} Δ_ik A_jkᴴ,
A_ik = −2c_i T_ik/(c_i−c_k)    (k≠i).
```
This uses the directional covariance identity in 4k and retains complex phases within and between degenerate eigenspaces. Tracing each diagonal block gives
```
Tr Δ_ii / c_i² = Tr (F_m)_ii / (2c_i)
                 + 2 Σ_{j≠i} Re Tr(T_ij Δ_ji)/(c_i−c_j).
```
Summation cancels the transfers in pairs. At order zero this gives `Tr Z²W=B₂/2` in 4j. Weighting by `c_i²` instead gives `Tr W−N/2=i Tr H[C,W]`. There is also a positive quadratic identity. Put `B=W−X²/2`, `t_i=1−1/c_i`. Then
```
Σ_{ij} (c_i+c_j)‖B_ij‖_F²/(c_i²c_j²)
  = −Σ_{i≠j} (t_i+t_j) Re Tr(T_ij B_ji).
```
Indeed `C⁻¹ᐟ² A C¹ᐟ²` has Hermitian part `Z` by the covariance equation. Conjugate the defect equation of 4k by `C⁻¹ᐟ²` on both sides and pair with `C⁻¹ᐟ² B C⁻¹ᐟ²`. The skew-adjoint part of the drift contributes zero. Thus a negative eigenvalue of `E_m` alone leaves the sign of the physical margin undecided.

*The additional positive constraint.* Let `u=u₊`, `u_i=E_i u`, and denote expectation on `u` by brackets. The soft diagonal of `AC+CAᴴ=2I` and of its inverse-covariance identity `ZA+AᴴZ=2Z²` gives, respectively,
```
i Σ_{ij}(c_j−c_i) u_iᴴ H_ij u_j = 2,
i Σ_{ij}(1/c_i−1/c_j) u_iᴴ H_ij u_j = 2⟨Z²⟩.
```
Both sums use the same `H_ij` and `u_i`. For Hermitian `Y`, the absolute soft commutator expectation is at most `2η√Var_u(Y)` by Cauchy–Schwarz after centering `H`. Hence `Var_u(C)≥η⁻²`. For `μ=⟨Z⟩`, `σ²=Var_u(Z)`, the second equation gives `μ²+σ²≤ησ`, so `μ≤η/2`.

Write `c=λ_max(C)`, `d=⟨C⟩`, and `a=1/η`. The following identity uses the forward and inverse moments of that single soft direction:
```
c²/4−c/(2η)−1/η²
  = ⟨(cI−C)(C−aI)² C⁻¹⟩ + (d−c/2−a)²
    + c a²(η/2−μ) + (Var_u(C)−1/η²).
```
The first term is `Σ_i ‖u_i‖²(c−c_i)(c_i−a)²/c_i≥0`; the other three terms are nonnegative by the two soft equations. Expanding gives the identity. In particular every stable physical wall satisfies
```
η λ_max(C) ≥ 1+√5.
```
The relaxed witness of 4k has `ηc=3` at its declared bandwidth and violates this necessary condition.

*Sign on the remaining interval.* Let `y=c−1`, `l=λ_min(C)=1−b`, and `w=Tr W`. The direct and chord bounds of 4j certify the positive margin if either
```
2+2 max(0,2y−b²)/(N+2w) ≤ R,
```
or, with `v=Rq′+1/2>c²/2`,
```
(v−c²/2)(v−l²/2)−wv+B₂c²l²/4 ≥ 0.
```
The second inequality bounds `Tr[W(vI−C²/2)⁻¹]` by one using the moment obtained above; congruence then gives `W≤vI−C²/2`, equivalently `E≥0`. Both criteria apply directly to the physical margin without a truncation error.

The 4j checker `test_positive_infinite_noise_wall_interval_certificate` now covers `[1/2,3/2]×[0,1/2]×[0,13]` at factor five. It has just one additional box exclusion. If `H,Y` are the upper endpoints for `η,y`, let `p=H(1+Y)`. Discard the box when `p<1` or `(p−1)²<5`, by the positive constraint above. All remaining comparisons, including the quadratic over the full half-line of traces `w≥w₀`, are those of 4j. The certificate has 67,783 terminal boxes at depth at most 30. For `y≥13`, the direct bound `2+4/y<R` already suffices. The checker retains the separate global `21/4` certificate.

This proves the positive infinite-noise endpoint. Corollary 4h covers negative slopes, Theorem 4i covers zero noise, and noise-endpoint monotonicity on each readout covers every finite noise ratio, including optimization over readouts. Theorem 4f supplies the invariant-soft-mode limits. ∎

**The factor `(1−γ)⁻⁵` is not the cost.** If the slow mode is an eigenvector of `H`, F3 is saturated on that mode. As shown in Theorem 4f, the overhead tends to 1 for fixed finite noise even when the fast mode couples to the dark space. The powers of `1−γ` in Theorem 4 come from comparing the Frobenius norm of `C′` with a lower bound on `q′` that does not grow. They are not the shot count.

*Proof.* `k₀ = c = 1`. On matrices with the Frobenius inner product put `𝒩Z = ½(KZ + ZK)`, `𝒟Z = [H, Z]`, `𝒯Z = ½(TZ + ZT)`. Then `𝒩 = 1 − g𝒯` is self-adjoint with `1 − γ ≤ 𝒩 ≤ 1 + γ`, `𝒟` is self-adjoint with `‖𝒟‖ ≤ 2η`, and `AZ + ZAᴴ = (2𝒩 + i𝒟)Z`. Let `𝒟̃ = 𝒩^{−½}𝒟𝒩^{−½}` and `Φ̃ = (1 + i𝒟̃/2)⁻¹`, a normal contraction, so `‖Φ̃Z‖ = ‖Φ̃*Z‖`.

*Step 1, the derivative.* From `(2𝒩 + i𝒟)C = 2` and `(2𝒩 + i𝒟)1 = 2K = 2 − 2gT`: `C = 1 + 2g(2𝒩 + i𝒟)⁻¹T`. Differentiating, with `χ = Φ̃𝒩^{−½}T`,

```
C′ = 𝒩^{−½} (1 + g Φ̃ 𝒯𝒩⁻¹) χ,        ‖C′‖_F ≤ (1−γ)^{−½} (1 + γ/(1−γ)) ‖χ‖ = ‖χ‖ / (1−γ)^{3/2}.
```

*Step 2, the slope.* With `S` solving `AᴴS + SA = T`, [`noisy-memory-contract.md`](../dynamics/noisy-memory-contract.md) §2.2 gives `q′ = Tr S² + Tr[C S K S]`. By F3, `q′ ≥ (1 + (1−γ)/(1+γ)) ‖S‖_F² = 2‖S‖_F²/(1+γ)`. Here `S = ½𝒩^{−½}Φ̃*𝒩^{−½}T`, so `‖S‖ ≥ ‖χ‖/(2√(1+γ))` by normality. Hence `q′ ≥ ‖χ‖²/(2(1+γ)²)` and

```
‖C′‖_F² ≤ 2(1+γ)²/(1−γ)³ · q′.
```

*Step 3, the slope from below.* `2 = ‖T‖_F² = ‖(2𝒩 − i𝒟)S‖² ≤ [4(1+γ)² + 4η² + 2‖[𝒩, 𝒟]‖]‖S‖²`, and `[𝒩, 𝒟]Z = −(g/2)([T, H]Z + Z[T, H])` has norm at most `2γη`. So `‖S‖² ≥ 1/(2[(1+γ)² + η² + γη])` and `q′ ≥ 1/((1+γ)[(1+γ)² + η² + γη])`.

*Step 4.* For every unit `b`, `|bᴴC′b| ≤ ‖C′‖_F`, and by F3 `((I_e + I_f)/2 + μ)/(bᴴCb + μ) ≤ (1/(1−γ) + μ)/(1/(1+γ) + μ)`. Multiply: `√𝓛 ≤ floor · √(2(1+γ)²/(1−γ)³) / √q′`, and insert Step 3. ∎

**The noise ratio.** For a fixed instance and port, `((I_e+I_f)/2 + ν)/(bᴴCb + ν)` is monotone in `ν`. So `𝓛(ν) ≤ max{𝓛(0⁺), 𝓛(∞)}`: the worst noise ratio is always an endpoint. In the two-mode law `φ(x, μ)` rises with `μ` from `(1+x)/(1+x²)` to `(1+x)²/(1+x²)`, a factor of at most `2` in `√𝓛`.

**Checked.** `test_universal_bound_and_its_two_lemmas_on_random_instances` (Steps 2–3 and the final bound), `test_noise_ratio_endpoint_principle`.

**The middle factor.** Let `Z = C⁻¹` and `M = Z (C + g ∂_g C) Z`, which is also `Z − g ∂_g Z`. With `A = I − g T + iH`,

```
(Z − A†/2) M + M (Z − A/2) = ½ {Z, Z + g T}.
```

Equivalently, for `D = M − I` and `R = Z − I + (g/2) T`,

```
(R + (I + iH)/2) D + D (R + (I − iH)/2) = R² − (g²/4) Π,
```

where `Π = T²` is the port projector. The powers of `1 − γ` in Theorem 4 are the norm of `𝒩⁻¹`. They are not the spectrum of `M`.

*Proof.* `AC + CA† = 2I` gives `ZA + A†Z = 2Z²`. Differentiate in `g`, using `∂_g A = −T` and `∂_g Z = −Z (∂_g C) Z`:

```
(∂_g Z) A + A† (∂_g Z) − {T, Z} = 2 {Z, ∂_g Z}.
```

Set `∂_g Z = (Z − M)/g`. Clear the factor `g` and replace `ZA + A†Z` by `2Z²`:

```
2{Z, M} − (MA + A†M) − 2Z² = g {T, Z}.
```

Insert `A = I − gT + iH`, so `MA + A†M = 2M − g{M, T} + i[M, H]`. Divide by 2:

```
{Z, M} − M + (g/2){M, T} − (i/2)[M, H] − Z² = (g/2){T, Z}.
```

The first four terms are `{Z + (g/2)T − I/2, M} − (i/2)[M, H]`, which is `PM + MP†` for `P = Z − A†/2`. Moving `Z²` to the right gives `Z² + (g/2){T, Z} = ½{Z, Z + gT}`. For the defect, `P + P† = 2Z − K` with `K = I − gT`, and

```
½{Z, Z + gT} − (2Z − K) = (Z − I)² + (g/2){Z − I, T} = R² − (g²/4)Π. ∎
```

On the soft ancilla of Theorem 2(b), the eigenvalues of `M` are exactly

```
1 ± g² h / ((2 − g)² + 4h²),
```

with `1` on the untouched mode. By AM–GM the deviation is at most `g² / (4(2 − g))`, and `g² < 2 − g` on `[0, 1)`, so every eigenvalue lies in `(3/4, 5/4)`. The value `g² / (4(2 − g))` is attained at `h = (2 − g)/2`.

**The defect identity.** Let `D = M − I`, let `v` be a unit eigenvector with eigenvalue `λ`, and write `z = ⟨v, Z v⟩`, `t = ⟨v, T v⟩`. The quadratic form of the defect equation gives `2λ ⟨X⟩ = ‖R v‖² − (g²/4)⟨Π⟩` with `X = R + I/2`. Substituting `R = Z − (I + K)/2` and the Riccati identity `‖Z v‖² = Re⟨Z v, K v⟩ − Im⟨Z v, H v⟩` cancels the port term and leaves

```
λ = (1 − z − g t − Im⟨Z v, H v⟩) / (2z − 1 + g t),
```

whenever the denominator is positive. It is positive for every `λ > 0`: otherwise `⟨X⟩ ≤ 0`, while the same substitution gives a strictly positive right-hand side for `g < 1`. On the ancilla the right-hand side equals `± g² h / ((2−g)² + 4h²)`.

**Counterexample to the general middle-factor cap.** In the orthonormal basis `(e,f,w)`, take `T = ef† + fe†` and `H = i(we† − ew†)`. This couples the third mode directly to the port `e`. At `g = 1/5` the Rayleigh quotient of `D = M − I` on `w` exceeds `g²/(4(2−g))` by exactly `4847531/43597254420`.

*Proof.* Keep `H` fixed, write `s = g²` and `p = (2−s)(5−s)`. The real drift and the numerator of the covariance are

```
    ⎛ 1  −g   1 ⎞          ⎛ 2(5−s)   g(8−s)       3s      ⎞
A = ⎜−g   1   0 ⎟,     N = ⎜ g(8−s)   10+s       g(s+4)    ⎟.
    ⎝−1   0   1 ⎠          ⎝   3s     g(s+4)    s²−4s+10   ⎠
```

Multiplication gives `AN + NAᵀ = 2pI`, so uniqueness of the stationary covariance gives `C = N/p`. The leading two-by-two minor of `N` is `(2−s)(s²−12s+50)` and its determinant is `p(2−s)(s²−5s+50)`. The cofactor formula therefore gives

```
z_w(s) = ⟨w, Z w⟩ = (s²−12s+50)/(s²−5s+50) = 1 − 7s/(s²−5s+50).
```

Since `g ∂_g = 2s ∂_s`, the definition of `M` gives

```
⟨w, D w⟩ = z_w(s) − 2s z_w′(s) − 1 = 7s(5−s)(3s+10)/(s²−5s+50)².
```

At `s = 1/25` this yields `‖D‖_op ≥ ⟨w, D w⟩ = 1372525/242206969 = 1/180 + 4847531/43597254420`. The proposed cap at `g = 1/5` is `1/180`. ∎

**Directional quarter cap on left-eigenvector directions (Codex `01a20c18`).** For any unit left eigenvector `w` of `A`, shift `H` by a scalar so that `A† w = a w` with `a = 1 − g ⟨w, T w⟩ > 0`. The Lyapunov equation gives `u = a C w − w = (a I − A)(a I + A)⁻¹ w ⊥ w`, with `‖u‖ ≤ 1` since `A + A† = 2 K ≻ 0`. Pairing the differentiated Lyapunov equation with `w` gives `⟨C w, D C w⟩ / ‖C w‖² = (g Re⟨T w, u⟩ − ‖u‖²) / (1 + ‖u‖²)`. For `u ≠ 0` and `x = u / ‖u‖`, taking the real inner product with `u` in `(A + a I) u = 2 g (T − ⟨w, T w⟩ I) w` reduces the quotient to `−(g/2)(⟨w, T w⟩ + ⟨x, T x⟩) ‖u‖² / (1 + ‖u‖²)`. Because `⟨w, T w⟩ + ⟨x, T x⟩` is the trace of `T` on an orthonormal pair (magnitude `≤ 1`) and `‖u‖ ≤ 1`, `|⟨C w, D C w⟩| / ‖C w‖² ≤ g/4` (vanishing at `u = 0`).

**Operator-norm quarter cap through 601/1000.** Write `c=(1−√(1−g²))/2`. Each negative eigenvalue `−b` with unit eigenvector `v` satisfies `b ≤ c ⟨v,T²v⟩`. Summing gives `Tr D₋ ≤ 2c`. With `W=T+2(Z−I)/g`, differentiating `Tr W²=2` gives `Tr(WD)=0`. These two constraints and the rank-one positive port yield `‖D‖_op ≤ g/4` for `0 ≤ g ≤ 601/1000`. The lower inequality `D ⪰ −(g/4)I` extends through `g=6−3√3`. The upper inequality above `601/1000` and the lower inequality above `6−3√3` remain open. [Proof and exact interval certificate](middle-factor-defect-cap.md#8-two-sided-cap-through-6011000).

## 6. Dependence on the three controls

| control | proved | sharp? |
|---|---|---|
| `h/k₀` | `sup 𝓛 ≍ 1 + h²/k₀²` for fixed `g*/k₀`. At `g = 0`: between `1 + η²` and `U(1 + η²)`, and `c_∞η²(1 + o(1))` | yes at `g = 0` as `η → ∞`; yes for two modes at every `η` |
| `ν/c` | enters only through the port floor; the worst value is an endpoint; absent at `g = 0` | exact for two modes (`φ`) |
| `g*/k₀` | lower bound `max_x φ(x, μ)²`, a factor in `[1, 4)`; upper bound `B`, which grows like `(1 − g*/k₀)⁻⁵` | exact for two modes; **not** sharp in general |

## 7. What is open, and the evidence

1. **The prescribed direction `Xξ`.** The floor itself is proved, by the pure-state readout and independently by the [dual Riccati probe](unrestricted-threshold.md). Whether `Xξ` itself meets the floor for arbitrary levels and complex ports remains open. The [off-center witness certificate](off-center-witness.md) covers the endpoints and any third level, with arbitrary complex ports and multiplicities. With equal endpoint masses at the threshold, the [signed-tilt identity](signed-tilt-witness.md) gives both real branches explicitly and allows any relative phase without interior orthogonality. The [endpoint coherence certificate](three-level-witness.md#coherence-confined-to-the-endpoints) allows unequal endpoint masses and one interior level of the negative port whose projection is orthogonal to the positive port there. The positive port may occupy further levels. [Disjoint port supports](three-level-witness.md#disjoint-port-supports-on-arbitrary-levels) also give the prescribed sign. The [four-level certificate and stability bound](four-level-witness.md) cover the equispaced grid and arbitrary splitting of its inner levels into two sufficiently narrow bands. For unrestricted spectra, the [spectral criterion](prescribed-witness-spectrum.md) proves the prescribed sign through an interval strictly above $\eta_0$. The [nonsymmetric spacing certificate](four-level-witness-spacing.md) gives explicit bands of half-width $h/14000000$ about either inner pair $h(-1/3,1/2)$ or $h(1/3,2/3)$ and their reflections. The [free fourth-level certificate](fourth-level-pullback.md) removes interior orthogonality for arbitrary spacings whenever the negative port is supported on the endpoints and one interior level, while the case where it occupies both interior levels remains open in general. The three-mode lean at `η = 2.9`, `ε = 0.05` is past the threshold: the floor has already failed while `𝓛(0) < s`. The lean at `η = 3.2`, `ε = 0.07` has `𝓛(0) > s` and `R < s`. The [amplitude-segment certificate](four-level-amplitude-segment.md) covers every ordered four-level spacing when the four negative-port amplitudes are proportional to $(1,1,\tau,1)$ for any $0\le\tau\le1$. The [two-amplitude certificate](four-level-amplitude-square.md) allows both interior amplitudes to vary independently up to the common endpoint amplitude, at every spacing and throughout the diameter interval. At the critical diameter, the [all-spacings certificate](critical-all-spacings-pullback.md) covers all ordered four-level spacings for negative-port amplitudes proportional to `(1, σ, τ, κ)` with `σ, τ, κ ∈ [0,1]` and arbitrary complex orthogonal positive port. Also at the critical diameter, the [three-negative-level closure](critical-three-budget-closure.md) proves the sufficient quartic `𝒫 = F₉ + (11/2700)D ≤ 0`, and through the transfer `F ≤ 𝒫` the prescribed sign, whenever the negative port occupies three levels, at arbitrary spacings, masses, complex coherences and compatible finite-dimensional positive completions, for `1/2 ≤ s ≤ 2/3`: `𝒫 ≤ −(1−χ)/750` for `χ ∈ [1/2, 1]` and the established low-budget cut `𝒫 < −1/1000` for `χ ≤ 1/2`. Its evidence is a local receipt (checker SHA-256 `971f370a…`, all 4,642,785 Arb-checked Bernstein controls pass), preserved on main in `41fa21e`, with no independent audit yet. The unrestricted-support sufficient quartic and smaller diameters remain open.
2. **The exact supremum for `2√2 < η < ∞`.** Just above the threshold, with `δ = η² − 8`, the coactivity-only supremum is `1+η² + δ²/384 + o(δ²)` and the full-pair supremum is `1+η² + δ²/784 + o(δ²)` ([`sharp-unrestricted-onset.md`](sharp-unrestricted-onset.md)). Those are leading coefficients, not values at a fixed gap. At diameter three, [`eta3-three-mode-certificate.md`](eta3-three-mode-certificate.md) and [`eta3-four-mode-equality.md`](eta3-four-mode-equality.md) (`[R-048]`) establish exact four-mode equality `F₄(3) = F₃(3) = Q*` (`10.001174053854020 < Q* < 10.001174053854021`, unique up to an unused fourth eigenline in `[−3/2, 3/2]`); `F_n(3)` for `n ≥ 5` and the contrast-only optimum at `η = 3` remain open. Away from the threshold the coactivity-only supremum still lies strictly between `s` and `U(s)`, and the gap against `η²` closes only as `η → ∞` at the proved constant `c_∞`.
3. **Full-pair global ceiling.** `R ≤ η² + 2` is proved in every dimension, for a readout anywhere in the ambient space ([`full-pair-ceiling.md`](full-pair-ceiling.md)). The constant `2` is sharp from below. The argument is the trace inequality there. It does not imply `R ≤ 1 + η²` on `[0, 2√2]`, and it does not imply the joint estimate `‖X‖_op ≤ |a'| + √s |q'|`. `R > 1 + η²` for every `η > 2√2` remains the separate fact from [`probability-fold.md`](probability-fold.md) §5. The coactivity-only constant `c_∞` does not transfer.
4. **`g ≠ 0`.** The bound of Theorem 4 is loose by orders of magnitude at moderate `g` (at `g = 0.5k₀`, `h = k₀`, `ν = c/2` it gives `930` against `3.42` for the two-mode law). The constant `4(1 + η²)` is the two-mode wall and does not extend: Theorem 4d gives the exact ancilla limit `g → k₀`, finite, above `4(1+η²)` at `η² = 9/100`, and under `5(1+η²)` for every `η`. Theorem 4c is the case with no leak, where the same limit is 4 and the detuning cancels in every dimension. Theorem 4e rules out reducing all leaks to a scalar effective ancilla. Its two-dark-mode family stays under the factor 5 for every coupling strength at the wall. For arbitrary finite dark space, Theorem 4f proves the factor 5 for `η ≤ 1/2` and `η ≥ 27`. Theorem 4g improves the upper cutoff to `√(631/45)` and settles every stable wall with excess total power `τ ≤ 9/70`. Corollary 4h settles every negative-slope readout. Theorem 4i settles the zero-noise endpoint. Theorem 4j settles infinite noise for `η ≥ 3/2`. Theorem 4k settles `s₃(C−I)≤1/128` and excludes the above-budget relaxed correction by the shared Lyapunov equation. Theorem 4l closes the positive-slope, infinite-noise case throughout the intervening interval. Thus the factor-five wall holds in every finite dimension at every detector noise level. The factor 5 is not known to be sharp. The soft ancilla of Theorem 4d attains `sup_η 𝓛_∞(η)/(1+η²) = 4.675972…` at `η ≈ 0.57273`, and the 2026-12-05 review's adversarial searches in `n = 3, 4, 5` at both noise endpoints found nothing higher (a search gives only lower bounds), so the best dimension-free wall constant lies in the open gap `[4.67597…, 5]` (about `[4.676, 5]`). The ancilla at large noise still beats the two-mode law by the factor `1.071` at `(0.9, 0.3, 100)`. `comb_family` at `η = 10³`, `m = 63` is about `1.436` times the two-mode law at `g/k₀ ∈ {0, 0.5, 0.9}` with `ν = c`. On this ancilla the middle factor stays inside `(3/4, 5/4)` for every `g` and `h`, so the powers of `1 − γ` are not the size of `M`.

A search gives lower bounds on a supremum. Agreement with the two-mode law is evidence, not proof.

## 8. Claim map

| claim | status |
|---|---|
| Theorem 1 (two modes, all `g`) | hand proof; closed form checked against Lyapunov solves on 40 random instances |
| Theorem 2a (second variation, threshold `2√2`) | hand proof; rate checked against the exact value at 7 levels |
| Theorem 2b (ancilla instance) | exact evaluation, checked |
| Theorem 3 (upper bound `U`, sharp constant `c_∞`, comb) | hand proof, founder-verified ([`sharp-coactivity-asymptotic.md`](sharp-coactivity-asymptotic.md)); bound checked on 300 random instances and against every maximum the lab search found; comb checked to `η = 10⁴` |
| sharp onset just above `2√2` | proved ([`sharp-unrestricted-onset.md`](sharp-unrestricted-onset.md)). With `δ=η²−8`, the coactivity supremum exceeds `1+η²` by `δ²/384+o(δ²)` and the full-pair supremum by `δ²/784+o(δ²)`. The dual cost coefficient `1/96` is larger and is not the overhead. Not a value at fixed `η` |
| `F3(3)` three-mode full-pair maximum at diameter 3 | proved bracket `10.001174053854020 < F3(3) < 10.001174053854021` ([`eta3-three-mode-certificate.md`](eta3-three-mode-certificate.md)). Not a four-mode bound |
| four-mode neighborhood of a removable mode at diameter 3 | superseded by exact four-mode equality $F_4(3) = F_3(3) = Q^*$ ([`eta3-four-mode-equality.md`](eta3-four-mode-equality.md), §7.2) |
| auxiliary four-mode Riccati cost at diameter 3 | `C4* < 3163881/1000000`, hence the readout satisfies `F4(3) < 10.010142982161`. Superseded for `F4(3)` by `[R-048]` below |
| exact four-mode full-pair equality at diameter 3 (`[R-048]`) | `F₄(3) = F₃(3) = Q*` (`10.001174053854020 < Q* < 10.001174053854021`, unique up to an unused fourth eigenline in `[−3/2, 3/2]`); [`eta3-four-mode-equality.md`](eta3-four-mode-equality.md), audited PASS, automated in `test_eta3_four_mode_equality.py` |
| full-pair global ceiling `R ≤ η² + 2` | proved ([`full-pair-ceiling.md`](full-pair-ceiling.md)); coactivity-only `c_∞` does not transfer |
| Theorem 4 (all `g`) | hand proof; Steps 2–3 and the bound checked on 150 random instances |
| Theorem 4b (two modes, `𝓛 < 4(1+η²)` up to the wall) | hand proof from `φ < 2`; the factor 4 is approached at `η → 0`, `ν/c → ∞`, `g → k₀` |
| Theorem 4c (`[H, T] = 0`, `𝓛 < 4` in every dimension) | hand proof; the frequency cancels and dark modes drop out. Checked at dimension 5 against both noise endpoints |
| Theorem 4d (ancilla wall) | closed covariance and `𝓛_∞`; `4(1+η²)` fails at `η² = 9/100` by the integer `5121769327836519325239`; `𝓛_∞ < 5(1+η²)` by a degree-10 polynomial with positive coefficients |
| Theorem 4e (two dark modes at the wall) | exact four-mode Lyapunov solution exceeds every effective soft-ancilla wall at `t=2`. Polynomial minor certificates give `𝓛 < 5(1+η²)` on the full family at every noise ratio |
| Theorem 4f (full-frequency wall) | positive port integral and two trace identities. The factor 5 holds in every finite dimension for `η ≤ 1/2`, `η ≥ 27`, or normalized wall slope `q′ ≤ 1/576` |
| Theorem 4g (excess-power bound) | adjoint covariance and log-spectrum bandwidth bound. Both noise endpoints satisfy the factor 5 for `η ≥ √(631/45)` or `τ ≤ 9/70` |
| Corollary 4h (negative slopes) | rational interval certificate for both noise endpoints in every finite dimension |
| Theorem 4i (zero detector noise) | all diameters and readouts by the Lyapunov order bound and a rational interval certificate |
| Theorem 4j (infinite detector noise) | covariance moment and weighted soft flux certify the factor 5 for `η ≥ 3/2` and `21/4` for every `η` |
| Theorem 4k (covariance and correction alignment) | exact relaxed obstruction and its exclusion, factor 5 for `s₃(C−I)≤1/128`, convergent joint matrix bounds on the remaining endpoint |
| Theorem 4l (dimension-free damping wall) | **Proved and independently audited.** For every fixed admissible finite model and detector noise ratio, `limsup_{g ↑ k₀} 𝓛(g) ≤ 5(1+η²)`. The closing certificate covered 67,783 rational boxes. [Audit and replay receipt](../../reports/20261124-damping-wall-audit.md) |
| middle factor `M = Z − g ∂_g Z` | The soft ancilla attains `g²/(4(2−g))` at `h=(2−g)/2`. The general cap is false. At `g=1/5` a three-mode symbol exceeds it on the third basis vector by `4847531/43597254420`. |
| `𝓛(∞) ≤ 4(1+η²)` | **false.** Ancilla at `g=9/10`, `h=3/10`: `(15655+√241518121)²/14543² > 109/25` |
| Theorem 5 (at most two eigenvalues) | hand proof by the crossing split and `y ≥ M² + t²`; the same split gives the floor `μ_min ≤ −1/√(1+η²)`. The rank-two formula `𝓛 = 1/x₁²` is false (`spec(X) = {1, −3/4, −1/4}`, `𝓛 = 256/169`) |
| Theorem 6 (only the open window can beat `s`) | hand proof from `y ≥ λ²` and `y ≥ 2/s`; quartic coefficient `-384` checked by Richardson extrapolation on `three_mode_family` |
| Proposition (global floor ⇒ `sup R_q = sup R = 1+η²`) | hand proof from the sign flip `f ↦ −f` and `y ≥ m² + a²`; endpoint `Tr(PX) = 0` checked. The ceiling `R ≤ η² + 2` is not this argument |
| Theorem 7 (`μ_min + 1/√(1+η²)` has a local maximum at degeneracy) | hand proof by the variance bound `(D/2)²`; curvature checked on the detuned pair and on random symbols. Local only |
| Theorem 8 (both ratios equal `1+η²` on `0 ≤ η ≤ η₀`) | hand proof by the Gram floor; both overlap identities are algebraic. `η₀` solves `η⁶ + 16η² − 64 = 0` |
| Theorem 9 (middle ray obeys the floor for every amplitude on `η ≤ 2√2`) | hand proof by the sign of `det(X + s^{−1/2} I)`; the four coefficient polynomials have no root in `[1, 3]` |
| signed pullback of `g` along `v`, tested on the actual `u` | **false** as a floor witness. At `η = 2√2` the excess is `144448/110084925 > 0`, while the same symbol has a root of its characteristic polynomial below `−1/3` |
| port-plane compression on the middle ray at `η = 2√2`, amplitude `0.2` | above the floor by about `0.011`, while `λ_min(X)` is below it by about `0.0028`. The exterior of the plane is what holds the floor there |
| Theorem 10 (incoherent ports, `ū_j v_j = 0`, obey the floor through `η = 2√2`) | hand proof: `|⟨k_x, g⟩|² ≥ a` and Cauchy–Schwarz `‖P g‖² ≥ ⟨g, P g⟩²` |
| Theorem 11 (witness form ≤ 0 at `η = 2√2` when `u` misses level `0`) | exact quotient `−4Q/729`; `Q = As²+Bs+C` has both `s`-roots negative |
| Theorem 12 (equal endpoint masses of `v`, any real `u`, same three levels) | exact quotient `−4P/729`; Bernstein coefficients of `P` in degree `(10, 6)` are nonnegative |
| Theorem 12b (arbitrary endpoint masses of `v`, cross-product `u ∝ v × n₁`, same three levels) | exact quotient `−4R/729`; exact rational Bernstein coefficients of `R − 12/5` in degree `(6, 4)` are nonnegative (`test_cross_product_unequal_mass_witness`) |
| full midpoint sufficient quartic `𝒫 = F₉ + (11/2700)D ≤ 0` | **Closed and independently audited.** At `η = 2√2`, the hypotheses are a centered spectrum in `[−√2, √2]`, negative-port support in `{−√2, 0, √2}`, unit orthogonal ports in the critical gauge and `1/2 ≤ s ≤ 2/3`. All admissible masses, complex coherences, finite multiplicities and compatible positive completions are covered. Frozen proof `critical-midpoint-closure-cc69ff9727d3`. The [audit receipt](../../reviews/20261124-critical-midpoint-audit.md) records the dependency revisions, fingerprints and exact replays. **Three negative levels at arbitrary spacings: claimed proved by the note, on a local receipt, with no independent audit yet.** [`critical-three-budget-closure.md`](critical-three-budget-closure.md) extends the midpoint hypotheses to negative-port support on any three levels in `[−√2, √2]`, with arbitrary masses, complex coherences, finite multiplicities and compatible positive completions, at `η = 2√2` and `1/2 ≤ s ≤ 2/3`. It gives `𝒫 ≤ −(1−χ)/750` for `χ ∈ [1/2, 1]`, with the low-budget cut `𝒫 < −1/1000` for `χ ≤ 1/2`. The receipt is the note's own replay (checker SHA-256 `971f370a…`; identities plus 3 × 17 slabs, 4,642,785 Arb-checked controls), preserved on main in `41fa21e`. Unlike the midpoint closure, no independent audit receipt covers its analytic chain (half-budget chord and completion Schur bound, core-square Gram, zero-spare saturation at `χ = 1`, filter transfer). The unrestricted-support sufficient quartic and smaller diameters remain open. |
| coherence defect on the `v` pullback | `⟨ξ, (X+aI) ξ⟩ = ‖S(β c)‖²` plus the nonpositive Theorem 10 form. The defect vanishes exactly when `β = 0` |
| `Re ⟨k_x, g⟩ > 0` for `h² ≤ 2`, hence `Xξ ≠ 0` | proved from `⟨k_x, g⟩ = (d+ix)/Δ(x)` |
| `⟨Xξ, X² ξ⟩ ≤ −a ‖Xξ‖²` | **open** for a general spectrum. The [four-level certificate](four-level-witness.md) allows arbitrary numbers of interior levels in two uniform neighborhoods of $\pm h/3$. The [nonsymmetric spacing proof](four-level-witness-spacing.md) and its [integer checker](../../engine/coherent_bridge/verify_four_level_spacing.py) give $F\le-m/100000$ for normalized interior pairs $(-1/3,1/2)$ and $(1/3,2/3)$, where $m$ is total interior port mass. Arbitrary finite splitting into bands of normalized radius $1/14000000$ preserves the sign. The [spectral criterion](prescribed-witness-spectrum.md) gives a dimension-independent sufficient condition for arbitrary spacings. Proved on the endpoints and any third level through `2√2`, for arbitrary complex ports and finite multiplicities, by the [phase-matrix certificate](off-center-witness.md) and its [integer checker](../../engine/coherent_bridge/verify_off_center_witness.py). The same sign holds for arbitrary endpoint masses when `v` has at most one interior level and its projection there is orthogonal to that of `u`. Convexity in the exterior mass and an [integer certificate](../../engine/coherent_bridge/verify_endpoint_coherence_witness.py) cover arbitrary remaining levels of `u`. [Disjoint port supports](three-level-witness.md#disjoint-port-supports-on-arbitrary-levels) follow by a spectral moment inequality. The pure-state readout and the Riccati probe are different vectors. On the explicit coherent symbol the deficit is `1763167642622653/1999889231441811750` |
| both ratios at most `1+η²` for every complex port in ambient dimension three, `η ≤ 2√2` | proved ([`three-mode-threshold.md`](three-mode-threshold.md)); the endpoint pair attains both. That note is not the floor and stops at dimension three. The dimension-independent statement is the [Riccati certificate](unrestricted-threshold.md) |
| both ratios at most `1+η²` for every complex port in every finite dimension, `η ≤ 2√2` | proved ([`small-gap-ratio.md`](small-gap-ratio.md)); the endpoint pair attains both. Cubic trace identity and positive Gram matrices checked exactly in [`test_small_gap_ratio.py`](../../engine/coherent_bridge/test_small_gap_ratio.py). |
| `μ_min(X) ≤ −1/√(1+η²)` for every complex port in every finite dimension, `η ≤ 2√2` | proved. Pure-state gap and diagonal scaling ([`negative-eigenvalue-floor.md`](negative-eigenvalue-floor.md)); independent dual Riccati probe, including repeated spectra and the endpoint ([`unrestricted-threshold.md`](unrestricted-threshold.md)). Sharp on the opposite-endpoint pair. Theorem 9 gives failure above the threshold |
| Lean | `ObeliskMathlib.Acquisition`: `cInf_ratio`, `cInf_attained`, `cInf_gt_one`, `phi_log_slope_le`, `phi_at_zero`, `rho_sq_le`, `two_mode_coefficients`, `traceless_radius`, `ratio_from_square`, `joint_estimate_implies_ceiling`, `excess_tendsto_of_sandwich`, `constant_below_two_fails`, `branch_excess_tendsto`, `quadratic_cost_tendsto`, `small_gap_cubic_interpolation`, `small_gap_tail_deficit`, `soft_mode_inverse_mean_le`, `soft_mode_moment_identity`, `soft_mode_eta_cmax_ge`, `relaxed_witness_below_soft_mode_floor`, `small_gap_resolvent_frobenius_le`, `spectral_cube_tail_lower`, `spectral_trace_cube_ge_quad`, `small_gap_ratio_of_cubic_trace`, `full_pair_pair_ineq`, `full_pair_common_power_lower`, `theorem_11_witness_nonneg`, `theorem_12_symmetric_endpoints_nonneg`, `theorem_12b_cross_product_ge`, `theorem_13_off_center_nonneg`, `directional_quarter_cap_scalar`, `middle_factor_counterexample_exceeds`, `sharp_onset_ratio_identity`, `sharp_onset_contrast_quad_le`, `sharp_onset_full_pair_quad_le`, `sharp_onset_schur_cancellation`, `damping_wall_soft_flux_factor`, `damping_wall_fast_bandwidth_max`, `damping_wall_chord_convexity`, `damping_wall_false_obstruction_excess`. The remaining analytic Bernstein chart and resolvent identifications stay in [`full-pair-ceiling.md`](full-pair-ceiling.md) and `test_full_pair_ceiling.py` |
