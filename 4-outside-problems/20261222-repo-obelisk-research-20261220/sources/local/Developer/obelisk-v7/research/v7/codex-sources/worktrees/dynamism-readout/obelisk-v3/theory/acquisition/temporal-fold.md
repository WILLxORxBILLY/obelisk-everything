---
title: Temporal Fold (One Port, Two Times, and the Sign a Settled Reading Cannot See)
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/temporal_fold.py
  - engine/coherent_bridge/coherent_port_sign.py
  - engine/coherent_bridge/test_temporal_fold.py
  - theory/acquisition/probability-fold.md
  - engine/coherent_bridge/obelisk_system.py
breaks_ceilings:
  - equal-time-sign-blindness
---

# Temporal Fold

## 0. What was found

On two modes, with one of them open to a homodyne, the sign of the coupling is invisible in every settled reading and visible in the relation of two readings. The generator is the bridge split

```
T = |1⟩⟨2| + |2⟩⟨1|,    A(g) = k I + c(g) T,    c(g) = −g + iΩ,
```

`k > 0`, `|g| < k`. The noise is circular, `E[dW dW†] = I dt` and `E[dW dWᵀ] = 0`. The product of the off-diagonal entries is `(g − iΩ)²`. Its imaginary part `−2gΩ` flips with `g`.

This does not change the stationary overhead `𝓛`. That quantity prices fresh readings of a settled covariance. The protocol here keeps the field after the first tap.

## 1. The settled reading

Both eigenvalues of `A` have positive real part, so the anomalous moment `Z = E[α αᵀ]` is zero and the state is circular. The Lyapunov equation `A C + C A† = I` stays inside `span{I, T}` and gives

```
C = p I + q T,    p = k / (2(k² − g²)),    q = g / (2(k² − g²)).
```

Only `Re c = −g` enters, so `Ω` drops out. `C₁₁ = p` is even in `g`. A passive tap of retained power `ζ ∈ [0, 1)` reads

```
Y = √(1−ζ) Q + ξ,    Q = √2 Re(e^{−iφ} α₁),    ξ ~ N(0, 1/2).
```

`Var(Q) = p`, so `Y ~ N(0, (1−ζ)p + 1/2)`. The law depends on `g` only through `g²`. Hence `I(sign g; Y) = 0` at every phase, and any number of fresh draws from that law stays blind.

## 2. The symmetry

Let `(Φα)₁ = conj(α₁)` and `(Φα)₂ = −conj(α₂)`. If `α` solves the equation for `(g, Ω)`, then `Φα` solves it for `(−g, Ω)`, with noise of the same law. The tap multiplies mode 1 by the real factor `√ζ`, so it commutes with `Φ`.

Under `Φ`, the quadrature at phase `φ` becomes the quadrature at phase `−φ`. In particular `Q(0) ↦ Q(0)` and `Q(π/2) ↦ −Q(π/2)`. The joint law of a phase-`0` reading and a later phase-`π/2` reading at `+g` is the joint law of `(Y₁, −Y₂)` at `−g`. The regression is linear through the origin, so `κ(−g) = −κ(g)`. Both phases equal to `0` sends the pair to itself, so that regression is even in `g`.

If `Ω = 0`, the linear map `(α₁, α₂) ↦ (α₁, −α₂)` already intertwines `A(g)` with `A(−g)` and does not change mode 1. Every protocol that reads only mode 1 is then blind. A mixing reference is necessary.

## 3. The coefficient is nonzero

Take `k = Ω = 1`, `ζ = 1/2`, delay `1`, second phase `π/2`. Then `√(2(1−ζ)) = 1` and

```
κ(g) = Im( e^{−A(g)} S s(g) )₁,
```

with `S = diag(√ζ, 1)` and `s(g)` the Kalman slope of `α` on the first reading. At `g = 1/5`,

```
p = 25/48,    q = 5/48,    Var(Y₁) = 73/96,
```

and the retained slope is `v = (25/(73√2), 5/73)`. Since `A = I + c T`,

```
e^{−A} = e^{−1} ( cosh(c) I − sinh(c) T ),    c = −1/5 + i.
```

The imaginary part of the first component is

```
κ(1/5) = −e^{−1} sin(1) [ sinh(1/5) · 25/(73√2) + cosh(1/5) · 5/73 ].
```

Every factor in the brackets is positive, and `sin 1 > 0` because `1 ∈ (0, π)`. So `κ(1/5) < 0`, and `κ(−1/5) = −κ(1/5) > 0`. The checked value is `κ(1/5) = −0.036721`.

## 4. The same coin

The two readings are jointly normal and centered. The variances are positive and, by the symmetry, the same at `±g`, while the covariance flips. Their correlation `r_g` satisfies `r_{−g} = −r_g` and `r_g ≠ 0`. After normalizing each reading by its own standard deviation, the sum and difference are independent centered Gaussians conditional on the sign. Two independent repetitions of the whole two-time episode supply two readings on each of those derived ports. Their squared-energy comparison gives the coin ([`probability-fold.md`](probability-fold.md) §1):

```
Pr(plus wins | g) = (1 + r_g) / 2 ≠ 1/2.
```

At the witness, `g = −1/5` wins the plus side with probability `0.518442`. The log likelihood ratio of one episode is proportional to `Y_first Y_later`. Across independent resets, the sum of those products is the whole memory for the sign.

With a fair sign prior the comparison coin carries `0.000982` bits per coin, at four homodyne readings per coin. Lowering the retained power from `1/2` to `1/5`, at the same wait, raises that to `0.00126` bits per coin. Phase `π/2` is the quadrature that flips. The passive factor `e^{−t}` is why `|r|` stays near `0.037`.

## 5. Claim map

| claim | status |
|---|---|
| `C₁₁` even in `g` and independent of `Ω`; one homodyne blind to the sign | proved |
| `κ(−g) = −κ(g)` at phases `(0, π/2)`; even at `(0, 0)` | proved |
| `Ω = 0` makes every mode-1 protocol blind | proved |
| `κ(1/5) < 0` at `k = Ω = 1`, `ζ = 1/2`, delay `1` | proved (closed form) |
| fold coin `(1 + r_g)/2`, and the lag product is sufficient for the sign | proved; probability checked to `1e−6` |
| passive comparison-coin information about `0.001` bit per two independent episodes | checked |
| real `V`, real coherent cavity: phase-`π/2` mean odd, phase `0` record blind, lag slope even | proved; witness mean enclosed |
| vacuum phase-`π/2` record blind at every time | proved |
| vacuum: every qubit instrument and the cavity quadrature alone are blind; `σ_y` with the sign of `X` is not | proved (closed form) |
| coherent `⟨σ_y⟩` is the block series; the tap reads half of it; slope at `0` is `2α` | proved |
| `⟨σ_y X⟩` at amplitude `0` is the vacuum formula | proved |
| ideal `σ_y` information is `1 − h((1+⟨σ_y⟩)/2)`; the sign of `X` adds `0.015754` bits | proved; quadrants enclosed |
| full likelihood of `z = s X` beats `sign(z)` on repeated shots, vacuum and coherent | proved for the vacuum factor; errors checked |
| joint `(s, X)` equals that likelihood on the vacuum and beats it at amplitude `1` | checked |
| tested binned branch correction shows no mean-risk benefit under the two single-task allocations at budget 128 | checked |
| known joint likelihood loses at 123 decisions and wins at 124 against the 128-shot product | numerically checked on six matched grids and histograms |
| the same learner with one 32-shot calibration shows no mean-risk benefit for `M` in `{1, 8, 16, 32}` | checked |
| coherent witness: the second reading adds `0.012259` bits the slope does not see | proved; probabilities enclosed |
| Lean | `stationary_covariance`, `stationary_diagonal_even`, `kappaWitness_neg` in `lean/Mathlib/ObeliskMathlib/Acquisition.lean`. The symmetry that sends `g` to `-g`, and the coherent-cavity numerics, stay in this note |

## 6. One real coupling, coherent cavity

The ceiling in §1–3 is the bridge `A(g) = k I + (−g + iΩ) T`. It is not every real coupling. Take `H = g V` with `V` the two-qubit Tavis–Cummings operator, real and symmetric in the Fock basis, and a real coherent amplitude on the cavity. The initial vector is real, so the state at angle `−θ` is the entrywise conjugate of the state at `θ`.

Call a vector admissible when its `|01⟩` and `|10⟩` amplitudes are real and its `|00⟩` and `|11⟩` amplitudes are imaginary. `V` sends an admissible vector to one with the opposite pattern, and `dψ/dθ = −i V ψ` sends that back to an admissible vector. A real initial amplitude starts admissible and stays admissible. `σ_x` on the open qubit reads the real part of a real-times-imaginary coherence, so it is identically zero. `σ_x` is a real matrix, and conjugation sends `θ` to `−θ`, so conjugation preserves every phase-`0` outcome. The law of any number of phase-`0` readings, at any times, is the same at both signs. `σ_y` reads the imaginary part. Conjugation is `θ → −θ`, and it flips `σ_y`, so the phase-`π/2` mean is odd. That conjugation swaps the two eigenvalues of the quadrature, and the meter noise is symmetric, so the joint law of two readings at `−g` is the law of `(−Y₁, −Y₂)` at `+g`. Any statistic unchanged by flipping both readings is blind to the sign. The product is one, and so is the slope `κ`. `κ` is even. The conditional law can still move with the sign, so the second reading is not redundant.

Let `Π = (−1)^N` and let `K` be complex conjugation in the Fock basis. `V` is real and changes the photon number by one, so `K U(θ) K = U(−θ)` and `Π U(θ) Π = U(−θ)`. The antiunitary `S = Π K` therefore commutes with every `U(θ)`. It flips `σ_y`, because `K` does and `Π` does not touch the qubit. The vacuum initial vector is real and has no photons, so `S` fixes it and fixes the whole vacuum trajectory. A trajectory fixed by an antiunitary that flips the measured observable has a record equal to its own reflection. The opposite coupling is that same reflection. No phase-`π/2` record of the vacuum, at any times, carries the sign. The same symmetry covers every instrument on the qubit alone: on that factor `S` acts as conjugation, and conjugation is the opposite coupling, so the two signs have the same law. The cavity quadrature `X = (a + a†)/√2` is real, and photon parity sends it to `−X`, so its law is even and likewise blind. Neither reduction carries the sign.

The correlation does. In the vacuum block the state is exactly

```
(1 + cos φ)/2 |01, 0⟩ + (cos φ − 1)/2 |10, 0⟩ − i sin φ / √2 |00, 1⟩,
```

with `φ = θ √2`. Then

```
⟨σ_y X⟩ = (1 + cos φ) sin φ / 2,
```

odd in `θ`, and zero only when `sin φ = 0`. Read `σ_y` on the open qubit together with the sign of `X`. The probability that `+` lines up with `X > 0` and `−` lines up with `X < 0` is

```
1/2 + (1 + cos φ) sin φ / (2 √π).
```

That bit is the whole record: the four quadrants are two pairs, and the sign information is this coin. At `θ = 1/5` the correlation is `0.273541914349`, the agreement probability is `0.654329498739`, and the coin carries `0.069858` bits. One shot. No second reading of the qubit.

A coherent amplitude uses the same blocks. The state `|01, n⟩` stays in the block of frequency `ω_n = √(4n + 2)`, with phase `φ_n = θ ω_n`. The open-qubit mean is the sum of the two neighboring coherences,

```
⟨σ_y⟩ = Σ_{n≥1} e^{−α²} α^{2n−1}/(n−1)! [ (1 + cos φ_n) sin φ_{n−1}/ω_{n−1} + (1 − cos φ_{n−1}) sin φ_n/ω_n ],
```

`ω_{n−1} = √(4n − 2)`. The sum is odd in `θ`. Its slope at `θ = 0` is `2α`. On the tap `ζ = 1/2` the settled reading is half of it. At `α = 1`, `θ = 1/5` the sum is `0.369100332788`, and the terms past `n = 20` move it by less than `10^{-19}`, so the settled mean is `0.184550166394`.

`⟨σ_y X⟩` is the sum of the four adjacent coherences in those blocks. At `α = 0` it is the vacuum formula. At `α = 1`, `θ = 1/5` it is `0.771128315359`, still odd. The qubit mean turns on with `α`. The correlation is already there at `α = 0`.

The series fixes the ideal reading. A projective measurement of `σ_y` is the coin `(1 + ⟨σ_y⟩)/2`, and the opposite coupling carries the complementary probability, so the information is `1 − h` of that coin. At the witness that is `0.100635487` bits. The passive tap of the same bias is the `0.034885` bits below.

The sign of `X` is still not redundant. Conjugation flips the qubit and leaves `X`, so the opposite coupling flips the qubit label. Photons `0` through `27` are evolved exactly, and stopping at `19` moves each quadrant by less than `10^{-9}`. The four quadrants are

```
P(+, X>0) = 0.677664662,    P(+, X<0) = 0.006885504,
P(−, X>0) = 0.295212306,    P(−, X<0) = 0.020237527.
```

They carry `0.116389055` bits. The qubit alone carries `0.100635487`. The cavity adds `0.015753568`. The agreement coin, `+` with `X > 0` and `−` with `X < 0`, has probability `0.697902190` and carries `0.116159850` of those bits. A second reading of the qubit added `0.004656`.

The coin keeps only `sign(z)` for `z = s X`. The density of `z` is the likelihood. On the vacuum it is closed:

```
f(z) = π^{−1/2} e^{−z²} (1 − sin²φ/2 + sin²φ z² + (1 + cos φ) sin φ z),
```

`φ = θ √2`, and the opposite coupling replaces `z` by `−z`. The log likelihood ratio is `log q(z)/q(−z)` with that quadratic `q`, and `q(z) − q(−z) = 2 (1 + cos φ) sin φ z`. One shot therefore makes the same call as the coin. The size of `z` still counts once shots are added, because a large ratio outweighs several small ones. At `θ = 1/5` the density carries `0.107920239` bits and the coin `0.069858103`. After 1, 4 and 16 independent preparations the likelihood errors are `0.345670501`, `0.211257 ± 0.000001` and `0.053827 ± 0.000010`. The coin's errors on the same shots are `0.345670501`, `0.275857` and `0.106341`. The repeated-error tolerances are the spread between the quantile counts `20001` and `80001` and between `2048` and `8192` likelihood bins.

At coherent amplitude `1` and the same angle, the block expansion of `f` carries `0.19750420` bits, stable to `10^{-8}` under the Gauss–Hermite node count, against the coin's `0.116159850`. The ratio is no longer monotone, so one shot already improves on the coin: error `0.294419 ± 0.000010` against `0.302098`. After 4 and 16 preparations the likelihood errors are `0.13079 ± 0.00004` and `0.012095 ± 0.000010`, against the coin's `0.218649` and `0.051985`. Those tolerances are the change from `40001` to `160001` quadrature nodes and from `2048` to `8192` likelihood bins.

### Known-likelihood readout

The product identifies `(s, x)` with `(−s, −x)`. On the vacuum that identification is exact: `p(−s, x) = p(s, −x)`, so the joint log likelihood ratio is the signed-quadrature ratio of `z` and the repeated errors agree. At amplitude `1` the two preimages separate. The joint density carries `0.20516620` bits, stable to `10^{-8}`. The scalar record `log p(s, x) − log p(−s, x)` is wrong once with probability `0.28279694 ± 0.00000001`. After 4 and 16 preparations the errors are `0.12541 ± 0.00002` and `0.010706 ± 0.000002`, against the product errors above. The same grid refinement fixes the tolerances. This closes the known-likelihood comparison for the stated vacuum and coherent witnesses.

### Single-task calibration

Calibrating it spends preparations. Thirty-two equal bins on `[-4, 4]`, two tails, and a half-count in every bin have known-count one-shot errors `0.283349` and `0.295538`. Over 200 calibrations the plug-in errors at 512 labeled shots, 256 of each sign, are `0.300 ± 0.003` and `0.312 ± 0.004`. At 2048 labeled shots the joint error is `0.288`, within `0.005` of that bin ceiling. A budget of 64 cannot pay for this. Sixteen calibration shots and 48 decisions give `0.187 ± 0.036` and `0.179 ± 0.036`. Forty-eight and sixteen give `0.142 ± 0.014` and `0.151 ± 0.014`. Inside that budget the joint improvement does not survive.

At a budget of 128 the product classifier stays the baseline and is not re-learned. The joint record splits as the product log likelihood ratio of `z = s X` plus the branch correction `log π_+(s | z) − log π_−(s | z)`. The only quantities fit from labeled shots are, in each of eight bins on `[-4, 4]` and two tails, the probabilities `π_+(s = +1 | bin)` and `π_−(s = +1 | bin)`. A weight `α` mixes each of them with the pooled probability; `α = 0` restores the product rule. The weight is chosen from `{0, 1/4, 1/2, 3/4, 1}` by the log score of the known sign on a separate selection set. Fit shots, selection shots, and decision shots are all counted. The smallest such spend is four preparations, one fit and one selection of each sign, leaving 124 decisions. Over 30 independent repetitions that rule has error `7.52×10^{-7}`, with a standard error of `7.36×10^{-7}` across the numerically evaluated risks of the frozen rules. The product, spending all 128 shots on decisions, has error `8.64×10^{-11}`. The exact correction at 124 decisions would have error `7.33×10^{-11}` and would beat the product. The fitted rule selects a mean weight of `0.37`, and its mean error exceeds the product's. A wider spend of 32 preparations leaves 96 decisions and error `7.94×10^{-7} ± 4.76×10^{-7}`, still far above the product. After charging fit and selection shots to the budget, the tested binned, shrinkage-selected learner shows no average benefit over the known product rule under either single-task allocation.

### Known-likelihood boundary at budget 128

At coherent amplitude `1` and angle `0.2` with the same two-qubit Tavis–Cummings generator, compare the joint rule at 123 and 124 independent decisions with the product rule at 128. The joint rule uses the known conditional branch probabilities. Each of the six combinations of quadrature points (`20001` and `40001`) and likelihood histogram bins (`1024`, `2048`, and `4096`) gives the same ordering when both rules use matching settings.

| Rule | Decision shots | Finest-setting error | Full spread across settings |
|---|---:|---:|---:|
| Joint | 123 | `8.69577e-11` | `5.01113e-13` |
| Joint | 124 | `7.33077e-11` | `3.92372e-14` |
| Product | 128 | `8.63280e-11` | `3.40301e-14` |

The smallest matched excess at 123 shots is `9.57036e-14`, smaller than the full 123-shot spread. The smallest matched improvement at 124 shots is `1.30102e-11`, more than 300 times the full spread of either the 124-shot joint or the 128-shot product error. The observed crossover is specific to this witness and the tested discretizations. These spreads measure numerical variation across settings and provide no certified error bound.

### Shared calibration at budget 128M

Keep the same generator, amplitude `1`, and angle `0.2`. One stage uses 16 fit shots and 16 selection shots, evenly split between the two signs in each stage. It learns the two conditional branch probabilities per bin and selects a shrinkage weight as above. Each of the `M` independent targets gets `128 − 32/M` decision shots. The known product baseline spends all `128M` preparations on decisions and has estimated per-target error `8.63357e-11`.

Each of 30 independent calibrations gives one frozen rule, evaluated at all four decision counts. Its conditional risk is the numerically evaluated decision error given that calibration. The standard errors quantify uncertainty in the estimated mean risk from the 30 independent calibrations. The percentiles describe the empirical distribution of frozen-rule risks.

| Targets `M` | Decisions per target | Mean risk | Standard error | 10th percentile | Median | 90th percentile |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 96 | `3.46774e-7` | `2.67115e-7` | `4.19773e-10` | `1.61725e-8` | `1.97271e-7` |
| 8 | 124 | `1.79416e-8` | `1.57153e-8` | `1.55379e-12` | `1.65777e-10` | `4.35222e-9` |
| 16 | 126 | `1.45858e-8` | `1.28500e-8` | `1.04442e-12` | `1.19645e-10` | `3.32247e-9` |
| 32 | 127 | `1.31187e-8` | `1.15820e-8` | `8.61570e-13` | `1.02105e-10` | `2.91372e-9` |

Every tested mean and median exceeds the product baseline. At `M = 8, 16, 32`, the 10th percentile falls below the baseline, so some individual calibrations do better. The means exceed the 90th percentiles in all four cases, reflecting the effect of the highest-risk calibrations. The tested binned, shrinkage-selected learner therefore shows no average benefit at any of the four reuse counts after charging the shared calibration to the preparation budget. This finding applies to the stated generator, amplitude, angle, and calibration allocation. The boundary spreads and reuse statistics come from the original terminal outputs in Cursor session `2a29af70-6562-4a33-a504-c236431c5cae`.

### Coherent-cavity tap witness

The witness uses the same tap, `ζ = 1/2`, vacuum noise `1/2`, `g = ±1/5`, first reading at `t = 1`, cavity kept for one more unit, coherent amplitude `1`. The settled means are half the series above, `+0.184550166394` and `−0.184550166394`. One reading carries `0.034885` bits. The lag slope is `0.275848090054` at both signs.

The ideal phase-`π/2` outcomes, with photons `0` through `22` evolved exactly through both readings, are

```
P(+, +) = 0.643227287245,    P(+, −) = 0.041322879148,
P(−, +) = 0.007910184576,    P(−, −) = 0.307539649030.
```

The omitted mass, `n ≥ 23`, moves each probability by less than `10⁻¹⁰`. These four numbers carry `0.105292` bits about the sign, and the first outcome alone carries `0.004656` bits less. On the passive tap the pair carries `0.047145` bits and the first reading `0.034885`. The second reading adds `0.012259` bits. They sit in the conditional law. The even slope does not see them.
