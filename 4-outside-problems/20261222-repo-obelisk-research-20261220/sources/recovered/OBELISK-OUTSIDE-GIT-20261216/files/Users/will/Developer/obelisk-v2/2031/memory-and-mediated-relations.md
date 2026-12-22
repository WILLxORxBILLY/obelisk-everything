# Memory and mediated relationships

Research synthesis, 2026-11-16. Conditional finite-dimensional constructions
above canon; no novelty claim. The immediate question is how a controlled
history can change a relationship that a later observation can recover.

Three constructions contribute different answers. Eliminating reciprocal hidden
dynamics produces both static association and fading memory. An adaptive
potential lets history change the coupling itself. Requiring a retained
full-state involution gives an exact lower bound on hidden dimension. Their
assumptions and meanings of dimension remain separate.

## 1. One hidden subsystem supplies association and fading memory

Declare expressed configuration `q ∈ R^n`, hidden state `z ∈ R^m`, a symmetric
positive-definite block matrix, and unit-mobility gradient dynamics:

```text
J = [[F, -B], [-Bᵀ, H]] ≻ 0
E(q,z) = ½qᵀFq - qᵀBz + ½zᵀHz
qdot = -Fq + Bz + u
zdot = -Hz + Bᵀq
```

Here `H ≻ 0` and `F - BH⁻¹Bᵀ ≻ 0`. Reciprocity comes from the single
potential; the cone does not fix this potential, its coefficients or the controls.
Chronological time is an added realization parameter, distinct from height and
logarithmic scale.

Completing the square in `z` gives the hidden-mediated precision correction
`Σ_hid = BH⁻¹Bᵀ`. Under a separately declared Gibbs preparation with density
proportional to `exp(-E/τ)`, `τ > 0`,

```text
Cov(q) = τ(F - Σ_hid)⁻¹.
```

Solving the hidden differential equation and substituting it into the expressed
equation gives

```text
qdot(t) = -Fq(t) + ∫₀ᵗ M(t-s)q(s) ds + B exp(-Ht)z(0) + u(t)
M(t) = B exp(-Ht) Bᵀ
∫₀∞ M(t) dt = Σ_hid.
```

Thus a static precision correction equals integrated dynamic memory in this
model. Estimating that correction from covariance requires calibration of `F`
and `τ`, or equivalent identifying structure. An arbitrary covariance matrix
is not a memory kernel. [M1 §§2–3](archive/README.md#source-keys).

## 2. A returning write exposes the hidden dynamics

Prepare `(q,z)=(0,0)`. Clamp `q=v` for duration `T>0`, then reset the entire
expressed configuration to zero while retaining `z`. These are ideal controls.
The written hidden state and the initial release response are

```text
z_T = H⁻¹(I-exp(-HT))Bᵀv
Δqdot(0+) = W(T)v
W(T) = BH⁻¹(I-exp(-HT))Bᵀ = ∫₀ᵀ M(t) dt.
```

Every eigenvalue of `H⁻¹(I-exp(-HT))` is positive. Consequently
`vᵀΔqdot(0+) > 0` exactly when `Bᵀv ≠ 0`: a coupled write direction is
visible in its matching read direction. A different sensor `O` can still miss
it when `OW(T)v=0`.

At small positive read time `t`, the configuration difference is
`tW(T)v + O(t²)`. This is a deterministic response, or a response of the mean
under suitable noise assumptions; a Langevin sample path has no instantaneous
velocity. Stability makes this memory fade eventually. [M1 §4](archive/README.md#source-keys).

## 3. Static association does not determine temporal complexity

With one expressed coordinate, fix `F=f>s>0`. Choose any number `m` of
distinct positive rates `λ_i` and weights `w_i>0` summing to `s`. Set
`H=diag(λ_i)` and `B_i=sqrt(λ_i w_i)`. Then

```text
Σ_hid = s                         Cov(q) = τ/(f-s)
M(t) = Σ_i λ_i w_i exp(-λ_i t)   W(T) = Σ_i w_i(1-exp(-λ_i T)).
```

The static law is unchanged as the number of relaxation modes grows. Each
distinct rate contributes a noncanceling pole, so its exact finite-dimensional
linear time-invariant realization needs at least `m` dynamic coordinates.
Static matrix rank, dynamic dimension and storage bits are different quantities.

Measure returning-write responses at hold durations `jδ`. Their increments are

```text
d_j = W((j+1)δ)-W(jδ) = Σ_i w_i(1-r_i)r_i^j,   r_i=exp(-λ_iδ).
```

The `p × p` Hankel matrix `(d_(j+k))` factors as
`V diag(w_i(1-r_i)) Vᵀ`, where `V_ji=r_i^j`. Distinct rates and positive
weights give rank `min(p,m)`. With a certified operator-norm estimation error
`η`, singular values above `η` certify a lower bound on the true rank. Close
rates and small weights can make recovery expensive despite exact identifiability.

This suggests a concrete experiment: vary write duration, return configuration,
apply a common read, and ask which temporal modes improve a specified forecast.
Acq's empty/nonempty bits do not automatically provide this response curve.
[M1 §§5–6](archive/README.md#source-keys).

## 4. A potential in which history changes the relationship

The linear model's deterministic writes change means while leaving its coupling
coefficients fixed. For a learned coupling, declare `k0>α>0` and

```text
E(q1,q2,z) = (k0/2)(q1²+q2²) - α tanh(z)q1q2 + (z²-1)²/4
q1dot = -k0 q1 + α tanh(z)q2 + u1
q2dot = -k0 q2 + α tanh(z)q1 + u2
zdot  = z-z³ + α sech²(z)q1q2.
```

These are gradient dynamics of one confining potential. At `q1=q2=0`, the
states `z=±1` are stable local minima with identical configuration and opposite
cross-response coefficients. Starting at `z=-1`, clamp `q1=q2=a`. On `[-1,0]`,

```text
zdot ≥ η = αa² sech²(1) - 2/(3sqrt(3)).
```

If `η>0`, a hold longer than `1/η` crosses zero. Resetting both expressed
coordinates to zero leaves the hidden state in the positive basin, approaching
`+1`. Anticorrelated clamping supplies the reverse write by symmetry.

A common small read `q1=ε, q2=0` gives
`q2dot(0+)=α tanh(z)ε`. Around the settled memories, the linear response is

```text
q2(t)/ε = ± exp(-k0 t) sinh(α tanh(1)t).
```

One potential therefore supplies the relational coefficient, its write rule,
retention after configuration return, and a read whose sign records history.
The result assumes ideal clamps and noiseless basin retention; noisy switching
requires a retention-time analysis. The learned coefficient is not Acq's Poisson
association matrix. An event-generation and observation law is still needed to
join the models. [M1 §9](archive/README.md#source-keys).

## 5. Reflection gives a separate hidden-dimension criterion

Declare a linear operation `R=[[Q,B],[C,F]]` on expressed and hidden state,
with `R²=I`. The same operation acts on the return, and the hidden state is
retained between applications. This is an operational assumption beyond the
canonical coordinate swap.

The expressed block of `R²=I` gives `BC=I-Q²`, hence
`dim H ≥ rank(I-Q²)`. Equality is attainable: put `D=I-Q²`, take a separate
hidden copy of `im D`, and define

```text
R(q,z) = (Qq+z, Dq-Qz).
```

Because `QD=DQ`, this preserves the hidden subspace and squares to identity.
Thus the exact minimum hidden dimension is `rank(I-Q²)` in this class of
real linear operations. No positivity, passivity or noise guarantee follows.

With an allowed expressed displacement, the write
`(Qx,0) → (x,0) → (Qx,Cx)` returns configuration. Applying `R` to it and
to the unchanged reference gives an expressed contrast `(I-Q²)x`, or
`O(I-Q²)x` through sensor `O`.

For symmetric contraction `Q` with eigenvalues `k_i`, the least hidden
dimension allowing `||R²-I||op ≤ ε` while keeping its expressed block exactly
`Q` is `#{i: 1-k_i²>ε}`. A lower bound follows because rank-`m` `BC`
cannot approximate more than `m` defect eigenvalues above `ε`. Attainment uses
an exact two-dimensional reflection block for each retained eigenmode and the
scalar block `[k_i]` for each discarded mode. Orthogonality is not required in
this approximate class. This counts coordinates at a deterministic return
tolerance, rather than bits or empirical detection thresholds.
[M2 §§2–5](archive/README.md#source-keys).

## 6. Connection to the 2031 program

The models identify candidate state distinctions and protocols that expose
them. [Predictive state](predictive-state.md) asks which of those distinctions
affect the future target under allowed actions. [Adaptive acquisition](adaptive-acquisition.md)
asks how to read them within a budget. The [scale/location example](scale-location-information.md)
shows why the sign of a relationship can matter even when scalar dependence
strength is identical.

The next mechanism question is to derive a readout for the adaptive potential
and compare its predictive value with configuration-only, accessible-history
and equally informed generic predictors. Model assumptions must specify which
boundary contacts are possible and how measurements disturb them. These
constructions do not yet derive that law from the conical geometry.

## Provenance and checks

M1 is the archived mediated-relations report; M2 is the reflection-memory
report. The [archive source keys](archive/README.md#source-keys) identify their
exact paths and retrieval commands. This synthesis carries their conditional
constructions into the active lane without promoting them into the root source
map. Historical novelty statements and execution instructions are not adopted.

Run `python3 2031/check_memory_and_mediation.py`. It checks exact rational
reflection echoes, same-static/different-temporal examples, Hankel ranks and the
scalar write inequality, with a numerical forward/reverse write at two step
sizes. General results rest on the derivations above; these checks do not
validate physical controls, a Poisson bridge, or empirical forecasting.
