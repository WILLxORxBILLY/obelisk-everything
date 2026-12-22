---
title: Mediated Relations and Reflection Memory (Hidden-Mediated Stiffness, Finite Relational Write, Minimal Hidden Dimension rank(I - Q²), Scale-Dependent Echo)
status: candidate-model
layer: dynamics
sources:
  - research/mediated-relations-2026-11-16/REPORT.md (not in repo; provenance unavailable; local ChatGPT-project research report, 16 Nov 2026)
  - research/reflection-memory-2026-11-16/REPORT.md (not in repo; provenance unavailable; local ChatGPT-project research report, 16 Nov 2026)
  - note: the proofs in this file are self-contained and do not depend on those two reports
  - engine/coherent_bridge/test_mediated_and_reflection.py
  - engine/canon_geom/tests/test_contract_reflection_memory.py
  - engine/checks_2031/check_mediated_acquisition_and_reflection.py
  - lean/Mathlib/ObeliskMathlib/MediatedAcquisition.lean
  - theory/dynamics/stationary-identifiability-and-loop-sign.md
  - theory/dynamics/order3-contextuality-holonomy.md
  - theory/dynamics/coherent-mixture-field-architecture.md
  - theory/dynamics/smooth-profiles-and-paired-code-interface.md
  - engine/coherent_bridge/obelisk_system.py (read only; native_port, cell_port, passive_port_observe, coherent_write, evolve)
  - canon/geometry.md
  - canon/fields_and_state.md
breaks_ceilings: []
---

# Mediated Relations and Reflection Memory

**Plain words.** Two short research reports from 16 November 2026 ask the same question from two sides: *how can something you cannot see in the present configuration change what you will see next?*

- **Part 1 (mediated relations).** Two exterior amplitudes `q₁, q₂` are joined by an effective direct coupling `−α tanh(z) q₁q₂`, and a hidden constitutive coordinate `z` sets its sign. That term alone does not show propagation *solely through* a hidden mediator. §3.2 supplies a genuine interior mediator `x` that reproduces it by exact static elimination. One scalar potential gives both the relation (how pushing `q₁` moves `q₂`) and the rule that writes it. Holding `q₁ = q₂ = a` long enough flips `z` from `−1` to `+1`. You then put the exterior back exactly at `(0, 0)`. Nothing visible has changed, but the sign of the cross-response `q̇₂(0⁺) = α tanh(z) ε` has flipped for good. In the linear version of the same setup, the hidden part shows up as a stiffness correction `Σ_hid = B H⁻¹ Bᵀ`. That correction equals the integral of the memory kernel.
- **Part 2 (reflection memory).** Suppose the expressed response `Q` must be the visible corner of a single full-state operation `R` with `R² = I`, applied the same way out and back with no reset. Then exactly `rank(I − Q²)` hidden coordinates are needed. This holds for every real square `Q`, including non-diagonalizable ones. A write that returns the configuration, followed by a fixed read, sees exactly `(I − Q²)x`. With a tolerance `ε` and a scale-indexed response `Q_ℓ = e^{−ℓL}`, the count becomes `m_ε(ℓ) = #{i : 1 − e^{−2ℓλᵢ} > ε}`.

- **Acquisition and recovery (§1.10, §2.11).** With `z` frozen and a declared paired-Poisson source and factorized detector, a sign-count ratio returns `c/k₀` (Theorem M1). Its conditions are explicit: a non-freezing read moves `z`, five readout settings plus a blank recover the symmetric association only, and endpoint-specific detectors need the nonsymmetric invariant. On the geometry side, the positive uniform-reference KL numbers under Φ are reference mismatches, not erasure. A hidden remainder is forced only by a declared recovery task (`|𝓜| ≥` largest fibre), equivariance alone retains nothing, and endpoint cocycles are flat.
- **Part 3 (candidate contract).** This part places the two toys inside the engine's paired coherent-mixture state. It covers four things:
  - what returns and what remembers;
  - an exact interior mediator for the adaptive potential;
  - one native constitutive update from a shared potential on the native ports `S e_e/‖S e_e‖`;
  - an available, phase-locked homodyne read that reveals the changed relation after full field return.

  It also proves that separate population reads are blind in the symmetric toy (§3.6), and it ends with a handoff table (§6).

**What this does not claim.** Geometry alone does not force memory. The swap `Φ` commutes with apex contraction `T_c`, and a memoryless dissipative model obeys every symmetry in sight (§2.2). Memory comes from the extra **retained-return** contract. In Part 1 it comes from an explicitly added potential that is not derived from the cone. **Proof status (§5):** everything below is hand-proved here and checked numerically or exactly in [`test_mediated_and_reflection.py`](../../engine/coherent_bridge/test_mediated_and_reflection.py) (45 stdlib tests). None of it is Lean-checked, and none of it is canon.

**Notation.** Block letters are local to each part. In Part 3, sans-serif `𝖱 = E[αα†]` is the field moment; italic `R` is always Part 2's reflection operation. Part 1 uses `F, B, H` for exterior stiffness, coupling, and hidden stiffness. Part 2 writes `R = [[Q, U], [V, Y]]`. `D = 1 − h` is canon's apex depth (canon/geometry §4.1). The return defect is written `D_Q := I − Q²` so the two never collide. Chronological time `t, T` is an added realization parameter and is never the log-scale `ℓ` or the height `h`.

---

## Part 1 — Mediated relations

### 1.1 Declared linear reciprocal model

Take finite exterior expressed coordinates `q ∈ ℝⁿ` and interior response coordinates `z ∈ ℝᵐ`. Here `q` is configuration and `z` is a hidden part of the complete state. This is a declared model, not an identification of canon's whole interior field with storage. The potential is

```
E(q, z) = ½ qᵀFq − qᵀBz + ½ zᵀHz,     J = [[F, −B], [−Bᵀ, H]] ≻ 0.
```

So `H ≻ 0` and the Schur complement `F − BH⁻¹Bᵀ ≻ 0`. Unit-mobility gradient dynamics `(q̇, ż) = −∇E + (u, 0)` read

```
q̇ = −Fq + Bz + u,      ż = −Hz + Bᵀq.
```

For `u = 0`, `Ė = −‖∂_q E‖² − ‖∂_z E‖² ≤ 0`. *Reciprocity* is the substantive input here. The forward coupling `B` and the return coupling `Bᵀ` are transposes because both come from one scalar `E`. Non-reciprocal couplings or general mobilities need other formulas.

One possible local origin is interface springs `½ Σ_{(i,j)} γᵢⱼ (qᵢ − zⱼ)²` with `γᵢⱼ > 0`, plus within-field and pinning terms. Expanding them gives the blocks above. The cone can *index* the two domains and say which contacts are allowed. It does not supply `γ`, the pinning, the mobility, or access.

### 1.2 Static mediation (hidden-mediated stiffness correction)

**Proposition M1.** Write `Σ_hid := BH⁻¹Bᵀ ⪰ 0`. Then

```
E(q, z) = ½ (z − H⁻¹Bᵀq)ᵀ H (z − H⁻¹Bᵀq) + ½ qᵀ(F − Σ_hid) q.
```

For the Gibbs law `∝ exp(−E/τ)` with `τ > 0`, the exterior marginal is Gaussian with `Cov(q) = τ (F − Σ_hid)⁻¹`. This law is stationary for the Langevin realization `dX = −JX dt + √(2τ) dW`.

*Proof.* Expand the first square: `½zᵀHz − zᵀBᵀq + ½qᵀBH⁻¹Bᵀq`. Adding `½qᵀ(F − Σ_hid)q` gives back `E`. Integrating out `z` (a Gaussian in `z` with `q`-independent normalizer `det(2πτH⁻¹)^{1/2}`) leaves `exp(−qᵀ(F − Σ_hid)q / 2τ)`. For the Langevin process the stationary covariance `P` solves `JP + PJ = 2τI`, so `P = τJ⁻¹`. By block inversion the `q`-block of `J⁻¹` is `(F − BH⁻¹Bᵀ)⁻¹`. ∎

`Σ_hid` is a **stiffness/precision correction, not a covariance**. It can couple exterior coordinates that have no direct exterior edge. In `test_schur_complement_covariance`, `F = diag(3, 2)` is diagonal, yet the mediated precision is not. Recovering `Σ_hid` from `Cov(q)` needs `F` and `τ`. Marginal covariance alone does not separate direct from mediated interaction.

### 1.3 Dynamic mediation (reduced exterior equation)

**Proposition M2.** With `M(t) := B e^{−Ht} Bᵀ`,

```
q̇(t) = −F q(t) + ∫₀ᵗ M(t − s) q(s) ds + B e^{−Ht} z(0) + u(t).
```

*Proof.* The hidden equation is linear with constant coefficients, so `z(t) = e^{−Ht}z(0) + ∫₀ᵗ e^{−H(t−s)} Bᵀ q(s) ds` (variation of constants). Substitute into `q̇ = −Fq + Bz + u`. ∎

The memory kernel and the initial-hidden-state term come from the **same** coupling `B`. They are not chosen independently. (This is ordinary projection-operator elimination. Per [`DEAD_ENDS.md`](../DEAD_ENDS.md) §"Rediscovering Mori–Zwanzig", it is known linear algebra, not new physics.)

### 1.4 Sum rule

**Proposition M3.** `∫₀^∞ M(t) dt = Σ_hid`. Hence `τ Cov(q)⁻¹ = F − ∫₀^∞ M(t) dt`.

*Proof.* `H ≻ 0` gives `∫₀^∞ e^{−Ht} dt = H⁻¹`. Then apply M1. ∎

This is the exact association–memory relation **in this model**. It compares a calibrated precision correction with a memory integral. It is not a claim that an arbitrary correlation matrix equals memory.

### 1.5 Returning write in the linear model

Assume an ideal exterior clamp can prescribe `q` while `z` keeps its own equation. Prepare `(q, z) = (0, 0)`. Hold `q = v` for a duration `T > 0`, then reset `q = 0` without touching `z`. At release the configuration is `0`, but `z_T = H⁻¹(I − e^{−HT}) Bᵀ v`. A reference preparation stays at `(0, 0)`. Release both into the same unforced dynamics. The velocity contrast is

```
Δq̇(0⁺) = W(T) v,     W(T) := B H⁻¹ (I − e^{−HT}) Bᵀ = ∫₀ᵀ M(t) dt.
```

**Theorem M4 (collocated write/read positivity).** For every `T > 0`: `vᵀ Δq̇(0⁺) > 0  ⇔  Bᵀv ≠ 0`.

*Proof.* `G_T := H⁻¹(I − e^{−HT})` is a function of the symmetric `H ≻ 0`. Its eigenvalues are `(1 − e^{−λT})/λ > 0`, so `G_T ≻ 0`. Then `vᵀW(T)v = (Bᵀv)ᵀ G_T (Bᵀv)`, which is positive exactly when `Bᵀv ≠ 0`. ∎

So every directly coupled write direction is visible in its *matching* exterior response. Reciprocity rules out the writable-but-unobservable cancellation that a general, separately specified write/read pair allows. A separately chosen sensor `O` can still miss the response; its criterion is `O W(T) v ≠ 0`. Over a finite read window, `Δq(t) = t W(T) v + O(t²)`.

**Proposition M5 (monotone approach, bounds).** `W′(T) = M(T) ⪰ 0`, so `W` increases in Loewner order and `W(T) → Σ_hid`. If `λ_min I ⪯ H ⪯ λ_max I`, then

```
(1 − e^{−λ_min T}) Σ_hid  ⪯  W(T)  ⪯  (1 − e^{−λ_max T}) Σ_hid  ⪯  Σ_hid.
```

*Proof.* `W(T) = X (I − e^{−HT}) Xᵀ` with `X = BH^{−1/2}`, and `Σ_hid = XXᵀ`. Also `(1 − e^{−λ_min T}) I ⪯ I − e^{−HT} ⪯ (1 − e^{−λ_max T}) I`, and congruence by `X` preserves `⪯`. ∎

This is **fading** memory. With `J ≻ 0` every written response eventually relaxes. Persistent memory needs added structure (§1.8). This agrees with [`DEAD_ENDS.md`](../DEAD_ENDS.md) item "Hidden memory ≠ hysteresis".

### 1.6 Same static association, arbitrary dynamic memory

**Proposition M6.** Fix scalar `F = f > s > 0` and `τ > 0`. Take any `m ≥ 1`, distinct rates `λᵢ > 0`, and weights `wᵢ > 0` with `Σ wᵢ = s`. Set `H = diag(λᵢ)` and `B = (√(λ₁w₁), …, √(λ_m w_m))`. Then

```
Σ_hid = s,   Cov(q) = τ/(f − s),   M(t) = Σᵢ λᵢwᵢ e^{−λᵢt},   W(T) = Σᵢ wᵢ (1 − e^{−λᵢT}).
```

Every choice has the same exterior equilibrium law and the same integrated memory. Any finite-dimensional LTI realization of this `M` needs at least `m` hidden coordinates, and the displayed one uses exactly `m`.

*Proof.* The formulas are direct: `Bᵢ²/λᵢ = wᵢ`, and so on. The Laplace transform `M̂(p) = Σ λᵢwᵢ/(p + λᵢ)` has `m` distinct poles with nonzero residues, so its McMillan degree is `m`. By standard realization theory, any `(A, b, c)` with `c e^{At} b = M(t)` has dimension at least `m`. ∎

So `rank Σ_hid = 1` does not bound the dynamic memory dimension. The minimality claim holds within finite-dimensional linear time-invariant realizations only. For vector `q`, replace `wᵢ` by PSD residues `Rᵢ` with `Σ Rᵢ` fixed.

### 1.7 Identifying the memory spectrum (Hankel rank)

Sample `W` at the hold durations `jδ`. Define `dⱼ := W((j+1)δ) − W(jδ) = Σᵢ wᵢ(1 − rᵢ) rᵢʲ`, where `rᵢ = e^{−λᵢδ} ∈ (0, 1)`.

**Proposition M7.** The `p × p` Hankel matrix `(H_p)_{jk} = d_{j+k}` factors as `V_p diag(wᵢ(1 − rᵢ)) V_pᵀ`, where `(V_p)_{ji} = rᵢʲ`. Hence `rank H_p = min(p, m)`. If an estimate satisfies `‖Ĥ_p − H_p‖_op ≤ η`, then every singular value of `Ĥ_p` above `η` certifies a nonzero true singular value (Weyl), and so a lower bound on the dynamic dimension.

*Proof.* `d_{j+k} = Σᵢ wᵢ(1 − rᵢ) rᵢʲ rᵢᵏ`. `V_p` is a Vandermonde matrix with distinct nodes, so it has rank `min(p, m)`. The middle factor is positive diagonal, so `rank(V D Vᵀ) = rank(V D^{1/2}) = rank V`. For the certificate, use `|σ_k(Ĥ) − σ_k(H)| ≤ ‖Ĥ − H‖`. ∎

Exact identifiability does not mean cheap finite-sample recovery. Close rates or tiny weights make the problem ill-conditioned.

**Checked example (exact rationals).** Take `f = 2`, `s = 1`, `τ = 1`, `δ = 1`. One mode with `r = ½`, `w = 1` gives `W(1) = ½`. Three modes with `r = (½, ⅓, ⅕)` and `w = (⅙, ⅓, ½)` give `W(1) = 127/180`. Both have exterior variance `1` and integrated memory `1`. Their Hankel ranks are `1` and `3` for `p ≥ 3` (`test_exact_hankel_rank_counts_hidden_modes`). An RK4 integration of the coupled clamp phase reproduces `W(1)` to `10⁻⁹` and the M5 bounds (`test_sum_rule_and_returning_write_response`).

**Limit of the linear model.** In this model the declared constitutive coefficients `F, H, B` stay fixed whatever the history. The unforced generator `−J` and the bath `τ` are unchanged, so the equilibrium law `∝ exp(−E/τ)` is unchanged too. This is narrower than "only means shift": conditioning on observations, or a clamp schedule, can and does change the *conditional* covariance. What history cannot do here is **write the relation itself**, i.e. change the generator or its equilibrium. §1.8 adds that.

**Exact vs. bounded-horizon dimension & cocycle no-go.** Even when fixed-size Hankel matrices have uniformly bounded singular values as `m` grows (e.g., `d_n = (1/m) Σ_{i=1}^m r_i^n` with distinct `0 < r_i < 1`), the exact realization order remains `m` (Vandermonde rank), though not all `m` modes matter at a given approximation tolerance. Separately, any invertible normalized interval-composition operator `U(a, b) = U(a, c) U(c, b)` (`b ≤ c ≤ a`) depending only on bare endpoints reduces to a cocycle `U(a, b) = Q(a) Q(b)⁻¹` and therefore cannot store path memory (this does not forbid driven or constitutive state `z`; see also [`hysteresis-and-adaptation-tests.md`](hysteresis-and-adaptation-tests.md) for Preisach representation and pairwise integral-regulation tests).

### 1.8 History writes the relation: the adaptive mediated potential

Take two expressed amplitudes `q₁, q₂` and one hidden constitutive coordinate `z`, with `k₀ > α > 0`. As written, `−α tanh(z) q₁q₂` is an **effective direct** exterior coupling whose coefficient `z` controls; §3.2 shows when it is the static image of a genuine interior mediator.

```
E(q₁, q₂, z) = (k₀/2)(q₁² + q₂²) − α tanh(z) q₁q₂ + (z² − 1)²/4.
```

Unit-mobility gradient dynamics give

```
q̇₁ = −k₀q₁ + α tanh(z) q₂ + u₁,
q̇₂ = −k₀q₂ + α tanh(z) q₁ + u₂,
ż  = z − z³ + α sech²(z) q₁q₂.
```

The last term is a correlation-dependent **write rule**. It comes from differentiating the *same* potential that supplies the expressed cross-coupling `c(z) := α tanh(z)`. It is not an appended learning equation.

**Lemma A1 (confining).** `E ≥ ((k₀ − α)/2)‖q‖² + (z² − 1)²/4 ≥ 0`, so sublevel sets are bounded.

*Proof.* `|tanh z| < 1` and `|q₁q₂| ≤ ½‖q‖²` give `α tanh(z) q₁q₂ ≤ (α/2)‖q‖²`. ∎

**Lemma A2 (two stored states with identical configuration).** `(0, 0, ±1)` are equilibria. The Hessian there is block-diagonal: the `q`-block `[[k₀, −c], [−c, k₀]]` has eigenvalues `k₀ ± α tanh 1 > 0`, and the `z`-block is `3z² − 1 = 2`. Both are strict local minima, hence stable. Their whole configuration `(q₁, q₂) = (0, 0)` agrees, while `c(±1) = ±α tanh 1` have opposite signs.

*Proof.* At `q = 0` the mixed partials `∂²E/∂qᵢ∂z = −α sech²(z) q_j` vanish. The rest is direct differentiation. ∎

**Theorem A3 (finite configuration-returning write).** Prepare `(0, 0, −1)` and clamp `q₁ = q₂ = a`. Define

```
η := α a² sech²(1) − 2/(3√3).
```

If `η > 0` and the hold lasts `T > 1/η`, then `z(T) > 0`. After the reset `q₁ = q₂ = 0`, the released state has `q ≡ (0, 0)` for all later times and `z → +1`. The unwritten reference stays at `(0, 0, −1)`.

*Proof.* Under the clamp, `ż = g(z) := z − z³ + αa² sech²(z)`.

(i) On `[−1, 0]`, `z − z³` has minimum `−2/(3√3)`, at `z = −1/√3`, because `(z − z³)′ = 1 − 3z²`. Also `sech²(z) ≥ sech²(1)` since `|z| ≤ 1`. So `g ≥ η > 0` on `[−1, 0]`.

(ii) The trajectory cannot leave `[−1, 0]` downward, since `g(−1) ≥ η > 0`. While `z ∈ [−1, 0)`, comparison gives `z(t) ≥ −1 + ηt`. So `z` reaches `0` at some `t* ≤ 1/η`.

(iii) `g(0) = αa² > 0`. A scalar autonomous ODE cannot cross `0` downward where its velocity is positive, so `z(t) > 0` for all `t > t*`, and in particular at `T > 1/η ≥ t*`. Strictness matters: at `T = t*` the state `z = 0` would be the unstable equilibrium after reset.

(iv) After reset, `q = 0` gives `q̇ = 0` identically, so `q ≡ 0` and `ż = z − z³`. Every `z(T) > 0` flows to `+1`.

(v) The reference is an equilibrium. ∎

*Reverse write.* By the symmetry `(q₂, z) ↦ (−q₂, −z)` of `E`, the anticorrelated clamp `q₁ = a, q₂ = −a` writes `+1 → −1` under the same `η` condition.

*Energy.* Under free release `Ė = −‖∇E‖²`. The write needs external work through the clamps. Bistability, the nonlinearity, and the boundary coupling are explicit **additions**, not consequences of geometry. The exact configuration reset assumes ideal declared controls.

**Theorem A4 (a common read reveals the written sign).** Apply the same small perturbation `q₁ = ε, q₂ = 0` to either returned preparation. Then exactly

```
q̇₂(0⁺) = α tanh(z) ε,
```

which is positive in the written state (`z ≈ +1`) and negative in the reference (`z = −1`). To first order in `ε` about `z = ±1`, with `c = α tanh 1`:

```
q₁(t)/ε = e^{−k₀t} cosh(ct),     q₂(t)/ε = ± e^{−k₀t} sinh(ct).
```

*Proof.* The first identity is the `q̇₂` equation at `q = (ε, 0)`. For the second, the forcing of `z` is `α sech²(z) q₁q₂ = O(ε²)`, so `z` stays at `±1 + O(ε²)` and the `q`-system is linear: `q̇ = [[−k₀, c(z)], [c(z), −k₀]] q`. The eigenvectors `(1, ±1)` with eigenvalues `−k₀ ± c` give the cosh/sinh formulas. The sign of `c(±1)` selects the sign. ∎

So a **controlled cross-response**, and not just an unobserved hidden coordinate, changes permanently in the noiseless model.

*Conditional Gibbs law.* If `z` is held fixed and `q` is sampled from `∝ exp(−E/τ)`, then `Cov(q | z) = τ/(k₀² − c(z)²) · [[k₀, c(z)], [c(z), k₀]]`, so its off-diagonal sign is learned too. This is **not** an unconditional equilibrium statement for freely fluctuating `z`: mixing the two wells can erase the sign, and noisy switching limits retention. Theorems A3–A4 need neither Gibbs sampling nor a time-scale separation.

**Numerics (`k₀ = 2`, `α = 1`, `a = 1`).** `sech²(1) ≈ 0.41997 > 2/(3√3) ≈ 0.38490`, so `η ≈ 0.03507` and `1/η ≈ 28.51`. A hold of `T = 30` writes: under the clamp `z` first reaches `0` at `t ≈ 2.36` (so the bound is conservative) and sits at `z(30) ≈ 1.139`. After reset, `q` stays exactly `(0, 0)` and `z → 1` to `10⁻⁹`. A hold of `0.25` leaves `z ≈ −0.909`, which relaxes back to `−1`. So the write is a real threshold event, not automatic. The read signs and the cosh/sinh law match to `10⁻⁶`. (`TestMediatedAdaptiveWrite`, 8 tests.)

### 1.9 Honest scope of Part 1

- **Not derived from the cone.** The potential, its coefficients, the bistable `(z² − 1)²/4`, the mobility, and the clamp/reset controls are all declared. No 45° advantage is asserted.
- **The open question** is which local boundary realizations support the §1.8 potential (or a justified analogue), and what the conical geometry constrains in its learnable relational patterns.
- **Not Acq's `K` without a declared acquisition model.** `Σ_hid` is a PSD Gaussian precision correction, and `c(z)` is a response coefficient. Acq's `K` is an entrywise-nonnegative detected association matrix that need not be PSD. §1.10 connects them only under its declared frozen law, source-mark model and detector factorization.
- **Pairwise.** The model's relation `q₁q₂` is order-2. It does not produce the order-3 statistical structure that pairwise marginals miss in unrestricted distributions (row (d) of the table in [`stationary-identifiability-and-loop-sign.md`](stationary-identifiability-and-loop-sign.md) §2, and the `order3-non-pairwise` ceiling in [`DEAD_ENDS.md`](../DEAD_ENDS.md)). That limits what a `lab/` use may *claim*. It is not a mandate that every relational test use an order-≥3 mechanism: under a common law the normalized coupling `c/k₀` (and the three-site loop sign) is pairwise-identifiable (§1.10; loop-sign note §1), while a response coefficient additionally needs the declared `k₀`, temperature, mobility and input/output calibration (§1.10).
- **Prior art.** Hidden-variable Schur complements: Chandrasekaran, Parrilo & Willsky, arXiv:1008.1290. Kron reduction of interior nodes: Dörfler & Bullo, arXiv:1102.2950. Reciprocity and relaxation: van der Schaft, arXiv:2401.00305. **Bistable activity-written couplings are established**: Indiveri, *Neuromorphic Bistable VLSI Synapses with Spike-Timing-Dependent Plasticity*, NIPS 2002 ([proceedings](https://papers.neurips.cc/paper_files/paper/2002/hash/273448411df1962cba1db6c05b3213c9-Abstract.html)). §1.8 does not claim to invent that mechanism. The contribution is the assembly and the explicit threshold/read derivations.
- `T` is chronological duration, never `ℓ`. The geometric gap `G` and L2/L3 are not assigned.

### 1.10 From the potential to an acquired association to a calibrated response (conditional theorem)

**Plain words.** Freeze the memory `z`. The §1.8 potential then fixes a Gaussian law for `(q₁, q₂)`. A sign-counting instrument that records which side of zero each site is on sees a 2 × 2 table. One ratio of that table returns `c/k₀`, whatever the detector gains. Knowing `k₀` turns that ratio into `c` and a predicted static response. Four conditions are part of the theorem, not footnotes. The law must be the frozen Gibbs law. The emission and detection model must be declared. The memory must not drift during the read. The detector must be the pooled symmetric kind, or the invariant must be changed.

Status labels as in [`stationary-identifiability-and-loop-sign.md`](stationary-identifiability-and-loop-sign.md): **Proved**, **Lean** ([`MediatedAcquisition.lean`](../../lean/Mathlib/ObeliskMathlib/MediatedAcquisition.lean)), **Checked** ([`check_mediated_acquisition_and_reflection.py`](../../engine/checks_2031/check_mediated_acquisition_and_reflection.py), class `TwoSiteAcquisitionTheorem`). Write `c(z) = α_c tanh z`, with `k₀ > |α_c|`. `α_c` is §1.8's `α`; the subscript keeps it apart from other uses of `α` in the repository.

*Local notation for this subsection* (chosen to avoid the note's other letters): `𝒬_z` is the frozen-`z` Hessian of `E` in `q` (not Part 2's `Q`); `τ` is the bath temperature, as in §1.8's conditional Gibbs law (not the bridge parameter); `𝒥` is the sign-mark table (not §1.1's `J`); `ω` is its asin coordinate (not time `t`); `Γ = diag(γ₊, γ₋)` holds detector gains (not `D = 1 − h`, nor Part 3's pair overlaps `γ_ef`); `Λ` is the expected number of pair events; `𝓡` is the sign-odds ratio (italic `R` stays Part 2's reflection); `μ_q` is a mobility (not canon's joint law `μ`).

**(a) Frozen-`z` law (Proved, Lean, Checked).** At fixed `z`, `E` is exactly quadratic in `q`, with Hessian `𝒬_z = [[k₀, −c], [−c, k₀]] ≻ 0`. So the conditional Gibbs law `∝ exp(−E/τ)` is

```
q | z ~ N(0, Σ),   Σ = τ𝒬_z⁻¹ = τ/(k₀² − c²) · [[k₀, c], [c, k₀]],   ρ = c/k₀.
```

`two_site_inverse` checks the inverse entrywise.

**(b) Sign marks (Proved, Checked).** With fixed thresholds at `0`, Sheppard's orthant law gives the mark table

```
𝒥_ab = P(sgn q₁ = a, sgn q₂ = b) = ¼ [[1 + ω, 1 − ω], [1 − ω, 1 + ω]],   ω = (2/π) asin ρ.
```

`𝒥` has eigenvalues `½` on `(1, 1)` and `ω/2` on `(1, −1)` (**Lean** `sign_table_eig_even`, `sign_table_eig_odd`).

**(c) Source-mark and detector factorization (declared, not implied).** Gibbs sampling gives a law for `q`. It does not give an event stream. The theorem adds a **declared** acquisition model:
- *Source.* Paired events form a Poisson process with mean count `Λ` over the read window. Each event's mark pair `(sgn q₁, sgn q₂)` is an independent draw from (a) at the event time. That requires the law to stay fixed over the window and inter-event times to exceed the `q`-correlation time, or else an explicit dependence correction.
- *Detector.* Each mark is detected independently, with probability `γ_a` depending only on its category `a ∈ {+, −}`, independently across the two ends and of everything else given the mark.
- *Pooled symmetric instrument.* Both ends use the same two category gains.

Then the expected detected-coincidence matrix is

```
K_acq = Λ · Γ𝒥Γ,   Γ = diag(γ₊, γ₋),
```

(**Checked** by simulation, `test_paired_poisson_emission_with_factorized_detection_gives_K_acq`). `K_acq` is an association matrix. It is not the engine's constitutive damping `K(z)`. It is entrywise positive but **need not be PSD**. For `c < 0`, `ω < 0`, so `𝒥`, and by Sylvester congruence every `Γ𝒥Γ`, has one negative eigenvalue (**Lean** `sign_table_indefinite`, **Checked**).

**Theorem M1 (acquired association → coupling ratio; Proved, Lean, Checked).** Under (a)–(c),

```
𝓡 := K₊₊ K₋₋ / K₊₋²  =  ((1 + ω)/(1 − ω))²,     c/k₀ = sin[(π/2) tanh(log 𝓡 / 4)].
```

*Proof.* `K_ab = Λ γ_a 𝒥_ab γ_b`, so the gains cancel in `𝓡` (`pooled_invariant_gain_free`). Then `log 𝓡 = 2 log((1+ω)/(1−ω)) = 4 artanh ω`, and `ρ = sin(πω/2) = c/k₀`. ∎

**What M1 identifies, and what it does not.**
- It identifies only the ratio `c/k₀`. Absolute `c` needs a separately known `k₀`. Scaling `(k₀, c)` together leaves `𝓡` unchanged but changes the static response `(𝒬_z⁻¹)₁₂ = c/(k₀² − c²)` (`test_calibrated_response_needs_k0_and_mobility`).
- A *transient* response such as `q̇₂(0⁺) = c ε` (A4) or `e^{−μ_q𝒬_z t}` also needs a declared mobility `μ_q`, a time unit, and an input/output calibration (force per drive unit, readout per `q` unit).
- The law must be centered and nondegenerate, the thresholds fixed at the centre, and `z` frozen or controlled. A shifted threshold or a nonzero mean breaks Sheppard's formula.

**(d) A nondestructive sensor does not freeze the memory (Proved, Lean, Checked).** Under (a),

```
E[q₁q₂ | z] = τ c / (k₀² − c²),
```

so the mean write force in `ż = z − z³ + α_c sech²(z) q₁q₂` is `α_c sech²(z) τc/(k₀² − c²)`. It is nonzero whenever `c(z) ≠ 0` (`mean_coactivity_ne_zero`), and it has the sign of `z`. So `z = ±1` are not zeros of the mean drift while `q` fluctuates, and the stored state moves during a read that does not touch `q`. M1 therefore needs **either** an explicit freeze of `z` during acquisition, **or** a justified separation: the read window must be short against the memory drift time set by that force (and by noisy switching, [`noisy-memory-contract.md`](noisy-memory-contract.md)), while still long enough for the count statistics. Without one of these, the acquired `𝓡` averages over a moving `c(z(t))`.

**(e) The five-setting readout (Proved, Lean, Checked).** Suppose a declared scalar readout is exactly quadratic in a two-category setting `g`, with `v(0) = 0` and symmetric `K`:

```
v(g) = −aᵀg + gᵀKg.
```

Then the five **distinct settings** `he₁, (h/2)e₁, he₂, (h/2)e₂, h(e₁ + e₂)` (`h ≠ 0`) reconstruct

```
a₁ = [v(he₁) − 4v((h/2)e₁)]/h,         K₁₁ = 2[v(he₁) − 2v((h/2)e₁)]/h²,
a₂ = [v(he₂) − 4v((h/2)e₂)]/h,         K₂₂ = 2[v(he₂) − 2v((h/2)e₂)]/h²,
K₁₂ = [v(h(e₁+e₂)) − v(he₁) − v(he₂)]/(2h²)
```

(`five_setting_K11`, `five_setting_a1`, `five_setting_K22`, `five_setting_a2`, `five_setting_K12`).

- These are five separate experimental configurations, each with its own readout estimate. They are not five samples of one configuration. The source law, the gains and the background must stay fixed across all five.
- If `v` carries an unknown constant offset `v₀`, the five formulas are biased. A **blank** setting `g = 0`, run under the same source law and background, removes it exactly (`blank_removes_offset`; the bias is checked to be nonzero).
- One readout that has exactly this form is the paired-Poisson void functional. Let `v(g) = log P(no detection)` when each category-`a` mark passes with probability `g_a`. Then `v(g) = Λ Σ_ab 𝒥_ab[(1 − γ_a g_a)(1 − γ_b g_b) − 1]`, so `K = Λ Γ𝒥Γ` and `a = Λγ` (**Checked**, exact identity plus Monte Carlo at one setting, `test_paired_poisson_void_functional_is_exactly_quadratic`). With `K = K_acq`, M1 then follows from five settings.

**(f) Endpoint-specific detectors need a different invariant (Proved, Lean, Checked).** If the two ends have their own gains, `K₁₂ = Λ Γ₁𝒥Γ₂` is in general **nonsymmetric**. The gain-free invariant is then

```
𝓡 = K₊₊ K₋₋ / (K₊₋ K₋₊)        (endpoint_invariant_gain_free).
```

The five-setting claim does **not** transfer to this interface. A pooled quadratic readout `gᵀK₁₂g` depends on `K₊₋` and `K₋₊` only through their sum (`quadratic_form_blind_to_antisymmetric`), so it cannot return the product `K₊₋K₋₊`. An endpoint-resolved design (separate settings per endpoint, so that the bilinear cross block `g₁ᵀK₁₂g₂` is probed entry by entry) must be derived and checked before it is used.

*Failure case.* True `𝒥_ab = ¼` (zero coupling), endpoint gains `(1, ½)` and `(½, 1)`. Then `K₊₊ = K₋₋ = 1/8`, `K₊₋ = 1/4`, `K₋₊ = 1/16`, and the correct invariant is `1`. Pooling the cross entries gives `(K₊₋ + K₋₊)/2 = 5/32`, and the squared-denominator ratio is `(1/64)/(25/1024) = 16/25`. That reads as a spurious negative coupling, `c/k₀ ≈ −0.17`, from zero true coupling (`pooling_failure`). By AM–GM, pooling always biases `𝓡` downward unless `K₊₋ = K₋₊`.

This closes the §1.9 "Not Acq's `K`" gap conditionally. Under (a)–(c), a detected association determines `c/k₀`. Without a declared emission/detection model, no link is asserted. The three-site extension, with its hidden-variable and snapshot limits, is [`stationary-identifiability-and-loop-sign.md`](stationary-identifiability-and-loop-sign.md).

---

## Part 2 — Reflection memory

### 2.1 Geometry: the swap commutes with apex contraction

On the off-axis, below-apex domain at fixed `θ`, put `D = 1 − h`, `s = −log D` (canon/geometry §4.1), and `ℓ = log(r/D)`. The domain `r ≤ 1, D ≤ 1` is `s ≥ 0, ℓ ≤ s`, with exterior `ℓ ≥ 0` and interior `ℓ < 0`.

**Proposition G1.** In `(s, ℓ)` coordinates, `T_c(s, ℓ) = (s − log c, ℓ)` and `Φ(s, ℓ) = (s − ℓ, −ℓ)`. Hence `Φ T_c = T_c Φ` wherever both sides are defined. With `u := s − ℓ/2`, the domain is `u ≥ |ℓ|/2`, `T_c(u, ℓ) = (u − log c, ℓ)`, and `Φ(u, ℓ) = (u, −ℓ)`.

*Proof.* `T_c` multiplies both `r` and `D` by `c` (canon/geometry §4.2–4.3), so `s ↦ s − log c` and `ℓ` is unchanged. `Φ` swaps `(r, D)` (canon/geometry §5.1), so `s′ = −log r = s − ℓ` and `ℓ′ = −ℓ`. Both composites send `(s, ℓ)` to `(s − ℓ − log c, −ℓ)`. Equivalently, scaling both entries of a pair by `c` commutes with swapping them. For `u`: `(s − ℓ) − (−ℓ)/2 = s − ℓ/2`. For the domain: `s ≥ 0 ⇔ u ≥ −ℓ/2` and `ℓ ≤ s ⇔ u ≥ ℓ/2`. ∎

So reflection reverses the **signed separation** `ℓ` of the endpoint scales. It does not reverse their **common shift** `u`. Contractions are one-sided maps of a bounded domain, not a global group. The existing identities `ℓ(ΦP) = −ℓ(P)` and `J_Φ = e^{−ℓ} = (1 − h)/r` (= canon's `J_3D`, §5.1 item 6) remain valid. Since `Φ` is a bijection, **neither is an information-loss theorem.**

### 2.2 Geometry alone does not force memory

**Proposition G2 (memoryless dissipative countermodel).** Give each geometric site a two-component probability vector, all of it configuration, with no hidden remainder. Apply, independently at each site,

```
Q_t = Π + e^{−t}(I − Π),     Π = ½ [[1, 1], [1, 1]],     t ≥ 0,
```

and let the swap act by relabeling sites, `(Rf)(P) = f(ΦP)`. Then `R² = I`, `RQ_t = Q_tR`, `Q_tQ_s = Q_{t+s}`, and each `Q_t` is stochastic and relaxes to uniform.

*Proof.* `Π² = Π` gives the semigroup law. `R` permutes sites while `Q_t` acts identically on each site, so they commute. The columns of `Q_t` sum to `1`. ∎

So reflection covariance, two domains, and dissipation together **do not force hidden state**. The idempotent `Π` erases the sitewise distinction in one step while still commuting with `R`. The memory in §§2.3–2.8 comes from the stronger contract below, not from `Φ`. (`TestGeometryDoesNotForceMemory`.)

### 2.3 The retained-return contract

Declare the expressed space `E = ℝⁿ`, the hidden space `H = ℝᵐ`, and the complete state `E ⊕ H`. Configuration is `q ∈ E`. `H` is a non-configuration remainder; it is not automatically canon's historical trace or the whole interior field. Require one full-state operation `R` with:

1. **(C1)** `R` linear and `R² = I`.
2. **(C2)** In the fixed splitting `R = [[Q, U], [V, Y]]`. Equivalently, preparing hidden state `0` and applying `R` gives expressed output `Qq`.
3. **(C3)** The **same** `R` and the same identification of expressed coordinates apply on the return, with **no reset of `H`** in between.

This is stronger than geometric covariance (§2.2). Identifying `R` with a realization of `Φ` is an extra model commitment. It is also stronger than allowing different outward and return maps. If `Q` is invertible and the return is `Q⁻¹`, no hidden coordinates are needed: halving and then doubling a real amplitude is exactly reversible. **Attenuation alone is not loss of information.**

**Proposition R0 (distinct out/back maps).** If full-state maps `M, N` with `NM = I` have expressed blocks `Q, P`, then `dim H ≥ rank(I − PQ)`.

*Proof.* The expressed block of `NM = I` reads `PQ + N_{EH} M_{HE} = I`. The second term factors through `H`. ∎

### 2.4 Exact minimal hidden dimension

**Theorem R1.** For any real square `Q`, among all finite-dimensional linear involutions `R` on `E ⊕ H` whose expressed compression is `Q`,

```
m_min = min dim H = rank(I − Q²).
```

No symmetry, positivity, stochasticity, passivity, norm bound, or diagonalizability is assumed.

*Lower bound.* The upper-left block of `R² = I` is `Q² + UV = I`. So `rank(I − Q²) = rank(UV) ≤ dim H`, because `UV` factors through `H`.

*Attainment.* Put `D_Q := I − Q²` and let `H := im D_Q`, kept as a separate copy of a subspace of `E`. Since `QD_Q = D_QQ`, `Q` maps `H` into `H`. Define

```
R(q, z) = (Qq + z,  D_Q q − Qz),     z ∈ H.
```

The hidden output lies in `H`, because `D_Q q ∈ im D_Q` and `Qz ∈ H`. Applying `R` twice:

```
q″ = Q(Qq + z) + (D_Q q − Qz) = (Q² + D_Q) q = q,
z″ = D_Q(Qq + z) − Q(D_Q q − Qz) = (D_Q Q − Q D_Q) q + (D_Q + Q²) z = z.
```

So `R² = I`, the compression is `Q`, and `dim H = rank D_Q`. ∎

*Coordinates (used in the tests).* Let `P` (`n × r`) hold a basis of `im D_Q` (the pivot columns of `D_Q`), and let `P⁺ = (PᵀP)⁻¹Pᵀ`. Then `PP⁺` is the projector onto `im D_Q` and

```
R = [[Q, P], [P⁺D_Q, −P⁺QP]].
```

Its four block identities reduce to `PP⁺D_Q = D_Q`, `PP⁺QP = QP`, `D_QQ = QD_Q`, and `P⁺(D_Q + Q²)P = I`.

*Non-diagonalizable cases.* The proof never uses an eigenbasis. Examples checked exactly: `[[1, 1], [0, 1]]` gives `I − Q² = [[0, −2], [0, 0]]`, rank `1`. `[[½, 1], [0, ½]]` gives rank `2`. The nilpotent `[[0, 1], [0, 0]]` gives `Q² = 0` and rank `2`. `[[−1, 1], [0, −1]]` gives rank `1`. The nonsymmetric `Q` with `Q² = I` gives rank `0`. Twenty-five random rational non-symmetric `Q`s also pass. The lower bound is checked on 30 random exact involutions `R = S diag(±1) S⁻¹` (`test_lower_bound_on_random_exact_involutions`).

`m_min` counts **real linear coordinates**, not bits. One ideal real coordinate carries unbounded precision, so this is not a Shannon-capacity theorem. The construction does not control `‖R‖`.

### 2.5 Symmetric contraction: the orthogonal dilation

If `Q = Qᵀ` and `−I ⪯ Q ⪯ I`, let `S = (I − Q²)^{1/2}` and `H = im S`. Then `R(q, z) = (Qq + Sz, Sq − Qz)` is an **orthogonal** involution on `E ⊕ H`, since `SQ = QS` and `S² + Q² = I`. It has the same hidden dimension `rank(I − Q²)` and conserves the declared norm `‖q‖² + ‖z‖²` (a declared quadratic, not a derived energy). On an eigenvalue `k` with `|k| < 1` the block is

```
[[k, √(1 − k²)], [√(1 − k²), −k]].
```

Eigenmodes `k = ±1` need no hidden partner. Even when `0 < |k| < 1`, so that `q ↦ kq` is injective, a partner is required by the same-operation contract. Its necessity is a consequence of (C1)–(C3), not proof that the one-step map erased anything.

### 2.6 Writable, observable echo

Fix the intervention menu **before** choosing observations:

- prepare `(q, 0)`;
- add a prescribed `u` to `q`, leaving `z` unchanged;
- apply `R`;
- read a fixed linear observable `Oq`;
- identity waiting is allowed for the reference.

The additive control and `R` are stipulated. Geometry does not provide them.

**Theorem R2 (write–return–read identity).** For any `x ∈ E`, start at `(Qx, 0)`, displace by `(I − Q)x`, then apply `R`:

```
(Qx, 0) → (x, 0) → (Qx, Vx).
```

The **whole expressed vector returns** to `Qx`. Apply the same continuation `R` to this written state and to the unchanged reference `(Qx, 0)`. The expressed outputs are `x` and `Q²x`, so

```
Δq = (I − Q²) x,     Δy = O (I − Q²) x.
```

*Proof.* The first arrows come from the menu and (C2). The written continuation is `R(Qx, Vx) = R²(x, 0) = (x, 0)`. The reference gives `Q(Qx)`. Subtract. Equivalently, the hidden contribution is `UVx = (I − Q²)x`. ∎

*Common-preparation variant.* Run `(0, 0) → (x, 0) → (Qx, Vx) → (0, Vx)`, using displacements `x` and `−Qx`. Then `R` outputs `UVx = (I − Q²)x` against `0` for the untouched reference. Every contrast is writable from one preparation. An exact return needs calibrated knowledge of `Q`.

*Detectability.* If writes are restricted to a subspace `𝒱`, a detectable write exists iff `O(I − Q²)𝒱 ≠ {0}`. The number of independent one-read contrasts is `rank(O(I − Q²)|_𝒱)`, which is generally smaller than `m_min`. This is the discrete counterpart of the writable-space versus unobservable-space criterion. The two preparations have **identical configuration**, a **different hidden remainder**, and a **common future operation that tells them apart**. Within this declared model, that remainder plays canon's historical-trace role.

`O` is a declared linear read, not Acq's `K`. Nothing here assigns the geometric gap `G` unless a configuration-dependent drawing is separately supplied.

### 2.7 Dimension at a return tolerance

Exact rank jumps when a tiny defect becomes nonzero. The robust question: for a fixed symmetric contraction `Q` and `ε ≥ 0`, what is the least `m` such that some block operator `R` with expressed block exactly `Q` has `‖R² − I‖_op ≤ ε` (Euclidean direct-sum norm)? `R` need not be orthogonal; requiring orthogonality would change the problem.

**Theorem R3.** With eigenvalues `kᵢ` of `Q`, `m_ε = #{i : 1 − kᵢ² > ε}`.

*Lower bound.* Compressing `R² − I` to `E` gives `‖(I − Q²) − UV‖ ≤ ε` with `rank UV ≤ m`. Let `𝒱_ε` be the span of the eigenvectors with `1 − kᵢ² > ε`. If `dim 𝒱_ε > m`, then `UV|_{𝒱_ε}` has a nonzero kernel vector `v`. For it, `‖((I − Q²) − UV)v‖ = ‖(I − Q²)v‖ > ε‖v‖`, which is a contradiction.

*Attainment.* Use the exact `2 × 2` block of §2.5 for each mode with `1 − kᵢ² > ε`, and the bare `[kᵢ]` otherwise. Each discarded mode contributes a defect `kᵢ² − 1` with `|kᵢ² − 1| ≤ ε`. The direct sum has `‖R² − I‖ ≤ ε` and exactly `m_ε` hidden coordinates. ∎

`ε` is a worst-case deterministic return error on unit states. It is not a p-value or a sample budget. The strict inequality matters at thresholds (`test_tolerance_count_and_sharpness` checks that dropping any kept partner violates `ε`).

**Proposition R4 (estimation robustness).** If `‖Q‖, ‖Q̂‖ ≤ 1` and `‖Q − Q̂‖ ≤ δ`, then `‖(I − Q²) − (I − Q̂²)‖ ≤ 2δ`. So, if a model meets tolerance `ε`, the number of singular values of `I − Q̂²` above `ε + 2δ` is a certified lower bound on `dim H`.

*Proof.* `Q² − Q̂² = Q(Q − Q̂) + (Q − Q̂)Q̂`. Then rerun R3's kernel argument on the right singular vectors of `I − Q̂²` with total error `ε + 2δ`. ∎

### 2.8 Scale-dependent spectrum

As a further **model**, take symmetric `L ⪰ 0` with eigenvalues `λᵢ ≥ 0`, and stipulate the reset-hidden response

```
Q_ℓ = e^{−ℓL},     ℓ = log(r/(1 − h)) ≥ 0   (exterior relational separation).
```

This response is indexed by relational separation. It is not chronological evolution and not `T_c`.

**Corollary R5.** With `dᵢ(ℓ) := 1 − e^{−2ℓλᵢ}`:

```
m_exact(ℓ) = rank L  (ℓ > 0),     m_ε(ℓ) = #{i : 1 − e^{−2ℓλᵢ} > ε} = #{i : λᵢ > −log(1 − ε)/(2ℓ)}  (0 ≤ ε < 1).
```

At `ℓ = 0` both counts are `0`, and for `ε ≥ 1` no hidden coordinate is needed. `m_ε(ℓ)` is nondecreasing in `ℓ`. In the R2 protocol with full readout, a unit write along eigenmode `i` has contrast exactly `dᵢ(ℓ)` along that mode.

*Proof.* `Q_ℓ` is a symmetric contraction with eigenvalues `e^{−ℓλᵢ}`. Apply R1 and R3. The threshold rewrite is `e^{−2ℓλ} < 1 − ε ⇔ λ > −log(1 − ε)/(2ℓ)`. Monotonicity holds because each `dᵢ` is nondecreasing in `ℓ`. The contrast follows from R2 with `x = uᵢ`. ∎

The same spectrum governs **both** the minimal reversible completion and the amplitude of an accessible memory witness, under the declared operations. All exact lifts for `ℓ > 0` can share the hidden space `im L`. The lifts are **not** claimed to satisfy `R_{ℓ₁+ℓ₂} = R_{ℓ₁}R_{ℓ₂}`. The reduced `Q_ℓ` compose, but they describe zero-hidden preparations, and reusing hidden state changes the reduced dynamics; that is exactly what the echo shows. The test uses the Hadamard-rotated spectrum `λ = (0, ¼, 1, 3)` at five exterior cells (`test_scale_dependent_count`).

### 2.9 Checked example

`Q = diag(1, 3/5, 0, −1)` gives `I − Q² = diag(0, 16/25, 1, 0)` and `m_exact = 2`. The hidden couplings are `4/5` and `1`. The blocks are rational, so the involution, orthogonality, norm conservation, and R2 are checked in exact `Fraction` arithmetic. The tolerance count is `2` for `0 ≤ ε < 16/25`, `1` for `16/25 ≤ ε < 1`, and `0` for `ε ≥ 1`. The `(1, 3/5)` corner with coupling `4/5` is the same fixture as `ExactReflectionEchoRealization` in [`test_contract_reflection_memory.py`](../../engine/canon_geom/tests/test_contract_reflection_memory.py). The rank formula `m_min = rank(I − Q²)` is the one quoted in row 4 of [`order3-contextuality-holonomy.md`](order3-contextuality-holonomy.md); this note supplies its proof.

### 2.10 Honest scope of Part 2

- **Prior art.** Reversible completion is established dilation theory. Halmos's unitary dilation, in its self-adjoint specialization, is the §2.5 construction: P. L. Robinson, *Julia operators and Halmos dilations*, arXiv:1803.09329, Thm 2. General doubled-space involution completions: J.-C. Bourin & E.-Y. Lee, *Involutions and angles between subspaces*, arXiv:2602.19599, Prop 3.3. Also Bourin & Lee, *Dilating contractions into involutions and projections*, Linear Algebra Appl. 732 (2026) 26–32, [doi:10.1016/j.laa.2025.11.022](https://doi.org/10.1016/j.laa.2025.11.022) (abstract only inspected). The rank minimization, the tolerance count, the configuration-returning protocol, and the scale-spectrum reading are proved here. **No originality is claimed**; the search behind the reports was targeted, not exhaustive.
- **Not from the cone.** Obelisk contributes the relational coordinate `ℓ` and a candidate involutive operation. `Q`, `L`, the additive control, and the retained-return contract (C1)–(C3) are assumptions. A generic interval system with the same response and controls obeys the same formulas.
- **Still open.** (a) A field-side response law that realizes one full-state involution in both directions. (b) Why a particular `Q` or `L` is realized. (c) The availability and cost of the write/read operations. (d) A link to Acq's detected association. (e) Any advantage unique to the conical geometry.
- **Sharp next commitment.** *Does the system implement a retained full-state return while its reset-hidden expressed response has a nonzero round-trip defect?* If yes, the defect bounds the missing state and specifies an observable contrast. Coordinate symmetry alone does not answer this.

### 2.11 Reference measures, invertibility, and what recovery actually requires

**Plain words.** Φ is a bijection, so it erases nothing. Two positive KL numbers that look like "reflection loss" only compare the reflected uniform law with a *different* uniform law. A hidden remainder is needed only once a later recovery or prediction is *required*, and then its size is fixed by how much the visible part collapses. Symmetry of an operation proves nothing about retention. Path memory needs more than endpoint composition.

Status labels as in §1.10. The checks are class `ReflectionAndRecovery` in [`check_mediated_acquisition_and_reflection.py`](../../engine/checks_2031/check_mediated_acquisition_and_reflection.py).

**Proposition G3 (log coordinates; Proved, Lean, Checked).** This restates G1 (§2.1) with its proof in Lean and adds the Jacobian and exclusions. On `{0 < r, 0 ≤ h < 1}`, with `0 < c ≤ 1` (`geometry 4.2`), put `D = 1 − h`, `s = −log D` and `ℓ = log(r/D)`. Then

```
T_c(s, ℓ) = (s − log c, ℓ),     Φ(s, ℓ) = (s − ℓ, −ℓ),     ΦT_c = T_cΦ,     ΦT_cΦ = T_c.
```

(`s_contract`, `ell_contract`, `s_swap`, `ell_swap`, `swap_contract_comm`, `swap_contract_swap`, on canon's `contract` and `swap`.)
- Reflection reverses `ℓ`. It does **not** turn apex contraction into its inverse: conjugating `T_c` by Φ gives `T_c`, not `T_{1/c}`.
- The physical volume element is `r dr dθ dh = e^{2ℓ − 3s} ds dℓ dθ`. Φ has unit coordinate Jacobian in `(s, ℓ)`, and its physical volume Jacobian is `e^{−ℓ} = (1 − h)/r`, canon's `J_3D` (`geometry 5.1` item 6; **Checked** by finite differences).
- *Coordinate exclusions.* `ℓ` is undefined on the axis `r = 0`, where `ℓ → −∞` and `θ` is non-unique (`geometry 1.3`, `5.1` item 4). `s` is undefined at the apex, where `s → +∞` (`geometry 4.1`). `Γ₀` is `ℓ = 0`, `E°` is `ℓ > 0`, `I°` is `ℓ < 0`, and the outer bound `r ≤ 1` is `ℓ ≤ s`.

**Proposition G4 (uniform-reference KL identities; Proved, Checked).** Let `U_E` and `U_I` be the uniform probability laws on `E` and `I` (volumes `2π/3` and `π/3`). Then

```
D_KL(Φ_* U_E ‖ U_I) = 1 − log 2 ≈ 0.3069,        D_KL(Φ_* U_I ‖ U_E) = log 2 − ½ ≈ 0.1931.
```

*Proof.* `Φ_*U_E` has density `e^{ℓ(y)}/vol(E)` at `Φ(y)`, `y ∈ E`, because Φ multiplies volume by `e^{−ℓ}`. So `D_KL(Φ_*U_E ‖ U_I) = E_{U_E}[ℓ] − log(vol E/vol I) = E_{U_E}[ℓ] − log 2`. In `(r, D)` with weight `2πr`, `∫_D^1 (log r − log D) r dr = −¼ + D²/4 − ½ log D`. Integrating over `D ∈ (0, 1)` gives `1/3`, so `E_{U_E}[ℓ] = 3 · (1/3) = 1`. Likewise `D_KL(Φ_*U_I ‖ U_E) = E_{U_I}[ℓ] + log 2`, and `∫_0^D (log r − log D) r dr = −D²/4`, so `E_{U_I}[ℓ] = 6 · (−1/12) = −½`. ∎ (**Checked** by quadrature along two routes, `test_uniform_reference_kl_identities_are_reference_mismatches`.)

**These are reference mismatches, not erased information.** For any measurable bijection `F` with measurable inverse, `D_KL(F_*μ ‖ F_*ν) = D_KL(μ ‖ ν)`. The density ratio is transported unchanged. So `D_KL(Φ_*U_E ‖ Φ_*U_E) = 0`, and both numbers above equal a divergence with the reference pulled back instead, e.g. `D_KL(U_E ‖ Φ_*U_I)` (checked by an independent quadrature). They are positive only because the *separately chosen* reference `U_I` is not `Φ_*U_E`: Φ is not volume-preserving. The same thing happens with no geometry at all. Take `X ~ U(0, 1)` and `Y = X²`, an exact bijection of `(0, 1)`. Then `D_KL(law(Y) ‖ U(0, 1)) = 1 − log 2` exactly (`test_square_map_has_positive_kl_despite_exact_invertibility`). The KL numbers are therefore never evidence that Φ discards information, and no hidden-dimension count may be read off them.

**Proposition H1 (a hidden remainder is required only by a declared recovery task; Proved, Lean, Checked).** Let `C : X → Z` be the retained (configuration) map and `M : X → 𝓜` a remainder. If a decoder exists with `Decoder(C(x), M(x)) = x` for every `x`, then `x ↦ (C(x), M(x))` is injective (`decoder_forces_injective`). For finite `X` it follows that

```
|𝓜| ≥ max_z |C⁻¹(z)|,
```

(`fibre_card_le` proves `≤`). It is attained by numbering the points of each fibre, which the brute-force check `test_finite_recovery_needs_fiber_sized_side_memory` confirms as minimal on small cases. For a declared future observation `f(x)` in place of `x`, the same argument gives `|𝓜| ≥ max_z |f(C⁻¹(z))|`, the number of distinct `f`-values on a fibre.
- *Conditional, not universal.* The requirement exists only once a recovery or prediction target is declared. With no target, nothing forces `M`.
- *Not a continuous-dimension bound.* For uncountable `X`, injectivity alone bounds no dimension: measurable bijections such as `ℝ² ≅ ℝ` exist. A dimension count needs extra structure, such as linearity (R1's `rank(I − Q²)`), smoothness with a rank condition, or a metric/tolerance (R3).

**Proposition H2 (equivariance is not retention; Proved, Checked).** Let `𝒜f(r, h) = (2π)⁻¹ ∫ f(r, θ, h) dθ` be angular averaging. Φ and `T_c` both fix `θ`, so `𝒜(f ∘ Φ) = (𝒜f) ∘ Φ` and `𝒜(f ∘ T_c) = (𝒜f) ∘ T_c`. `𝒜` is fully equivariant under the canon symmetries, and it annihilates every angular mode `m ≠ 0`. Two fields that differ by `r h cos 3θ` have the same average (`test_angular_average_is_equivariant_but_discards_angular_modes`). Equivariance alone therefore guarantees no retention.

Note also the difference between two tasks. *Reversing dynamics on the retained quotient* means Φ acting on `𝒜`-averaged fields, which is again an involution there and perfectly reversible. *Reconstructing the discarded original state* is impossible from the quotient alone, by H1.

**Proposition H3 (endpoint cocycles carry no path memory; Proved, Lean, Checked).** Suppose an invertible interval composition satisfies `U(a, b) = U(a, c)U(c, b)` for `b ≤ c ≤ a`, and a least element `o` exists. Then `U(a, b) = Q(a)Q(b)⁻¹` with `Q(a) = U(a, o)` (`cocycle_flat_ordered`). For a composition defined on all triples, `U(b, b) = 1`, `U(o, b) = U(b, o)⁻¹`, and every closed loop composes to the identity (`cocycle_flat`, `cocycle_loop`). This is the §1.7 cocycle no-go with its proof. Hysteresis therefore needs additional structure. Examples are a memory update (the §1.8 `z`, whose value depends on the path), a state-dependent `U`, or a reset of hidden state that breaks invertibility. In the check, a rotation whose angle depends on an accumulated `z` gives a nontrivial `0 → 2 → 0` loop.

---

## Part 3 — Candidate contract: write → retention → changed response → available readout

**Plain words.** Parts 1–2 are toy models. This part says what they would have to mean inside the paired construction that `ObeliskSystem` actually carries ([`coherent-mixture-field-architecture.md`](coherent-mixture-field-architecture.md)). It pins down four things:

1. what returns and what remembers;
2. a genuine interior mediator behind the adaptive potential;
3. one native constitutive update from a shared potential;
4. a readout that the engine's declared menu can perform.

Every genuinely new modeling assumption is labeled **E1–E8**. None is implemented, and none is canon.

### 3.1 State contract: what returns and what retains memory

The paired code in compact coordinates is `W a = (Q a, a)/√2`, with `a ∈ supp(G)` and `W = (Q; Π)/√2` ([`smooth-profiles-and-paired-code-interface.md`](smooth-profiles-and-paired-code-interface.md) §4). The exterior block is `a/√2`. So **the complete exterior component determines `a`**: if the whole exterior field returns, `a` returns, and so does the paired interior `Qa`. Memory therefore cannot sit in the paired interior field while the whole exterior returns. Only two readings are consistent:

- **(I) Projected configuration.** The configuration is a declared linear projection `q = P_conf a`. Memory lives in other paired logical degrees of freedom, `δa ∈ ker P_conf`, e.g. the unresolved modes of [`coherent-mixture-field-architecture.md`](coherent-mixture-field-architecture.md) §5. The elementary operational condition is

  ```
  P_conf δa = 0   and   O T δa ≠ 0
  ```

  for some permitted continuation `T` and declared linear read `O`. The present configurations of `a` and `a + δa` agree, but a permitted common continuation separates them by `O T δa`.

- **(II) Enlarged model.** The pairing applies to the field component `(m, P_cl)` only. A retained constitutive variable `z` is an explicit, separate component of the complete state. The configuration whose return is claimed is the whole field.

*(Apex realization, added 2026-12-05.)* The two-reading argument above predates the adopted apex realization (`[R-038]`; [`apex-reference-extension.md`](apex-reference-extension.md) §7; `engine/coherent_bridge/obelisk_system.py`). There the state is `(c, y)`: Löwdin cell coordinates `c` plus interior-only directions `y`, and the exterior rows of `W` are `[Π_cell/√2, 0]`. So the exterior does not see `y`, and a third reading exists: a difference held in the unpaired interior directions `y` while the whole exterior returns. The conclusion still holds, for a reason the argument above does not give: damping. `ConstitutiveMemorySystem` builds `K(z) = J K_cell(z) Jᵀ + k_⊥(Π − P_c)` and refuses to run unless the floor `min(κ, k_⊥)` is positive on the whole enriched support, so any difference held in `y` decays. A linear interior therefore gives only fading memory (the kernel of Proposition M2, §1.3), and retained memory through a return still needs the explicit constitutive variable `z` of reading (II).

**The native candidate below (N1) uses (II).** Part 2's reflection memory, if placed inside `W`, must use (I): its hidden space `H` would be unresolved logical modes, never the paired interior `Qa`. The five objects stay distinct:

| Object | Native candidate N1 | Exists in the engine? |
|---|---|---|
| Complete state `X` | `(m, P_cl; z)`, where `z = (z_ef)_{(e,f)∈𝒫}` is one constitutive coordinate per declared native pair | `(m, P_cl)` yes; `z` **no** (**E1**) |
| Expressed configuration whose return is claimed | the complete field state `(m, P_cl)`, so both the exterior `a` and the paired interior `Qa` | yes |
| Retained constitutive state | `z` only | no |
| Available observations | declared menu: homodyne passive port on a native port `b_e` or a cell port `Πe_e` at reference phase `ϑ`; one-particle cell effects `E_i` | yes (`passive_port_observe`, `observe`, `fire_cell`) |
| Classical controller state and record | the transcript `y_{1:k}` and a controller state `c_k = π(y_{1:k}, ω)` | lab code; not physical field state |

`A` stays fixed, and so does the admissible cell space `E` (canon `fields_and_state` 2.4). Learning changes the declared state `z`, and through it an operator in a declared family `K(·)`. A finite cell or sample-site set is a numerical truncation of that fixed space; changing it is not learning. The realization parameter `t` (and the engine's step `u`) is not physical time unless indexed per canon `fields_and_state` 4.1. It is never the height `h` or the separation `ℓ`.

### 3.2 A genuine interior mediator for the adaptive potential

**Lemma M8 (exact static elimination).** Let `c(z) = α tanh z`, `X = [[0, 1], [1, 0]]`, `Σ(z) = βI + c(z)X` with `β > α`, `H(z) = Σ(z)⁻¹`, and `U(z) = (z² − 1)²/4`. Introduce an interior response coordinate `x ∈ ℝ²` with the fixed boundary coupling `−qᵀx`:

```
𝓔(q, x, z) = ((k₀ + β)/2) ‖q‖² − qᵀx + ½ xᵀ H(z) x + U(z).
```

`𝓔` has no direct `q₁q₂` term. Then:

1. `Σ(z)` has eigenvalues `β ± c(z) ∈ [β − α, β + α]`, so `Σ(z) ⪰ (β − α)I ≻ 0` and `(β + α)⁻¹ I ⪯ H(z) ⪯ (β − α)⁻¹ I`, uniformly in `z`.
2. `min_x 𝓔` is attained at `x = Σ(z) q`, where exactly `𝓔 = (k₀/2)‖q‖² − c(z) q₁q₂ + U(z)`. This is the §1.8 potential.
3. The constitutive force on the minimizing interior state is `−∂_z 𝓔 = −U′(z) + c′(z) q₁q₂`. This is the §1.8 write law.

*Proof.*
1. `X` has eigenvalues `±1` with `|c| < α`.
2. `∂_x 𝓔 = −q + Hx = 0` gives `x = Σq`, and `H ≻ 0` makes it the unique minimizer. Substituting, `−qᵀΣq + ½ qᵀΣHΣq = −½ qᵀΣq = −(β/2)‖q‖² − c q₁q₂`, since `qᵀXq = 2q₁q₂`.
3. Differentiating `HΣ = I` gives `H′ = −HΣ′H`. So `∂_z 𝓔 = ½ xᵀH′x + U′ = −½ (Hx)ᵀ Σ′ (Hx) + U′ = −½ qᵀΣ′q + U′`, using `Hx = q`. With `Σ′ = c′X` this is `−c′ q₁q₂ + U′`. ∎

So the write law and the effective exterior relation come from **one** interior stiffness `H(z)`: the same `x` that carries the relation is what the constitutive force acts through.

**Dynamical scope (E2).** Give the mediator its own rate `ν`: `ẋ = ν(q − H(z)x)`, `q̇ = −(k₀ + β)q + x`, `ż = −U′ + ½ xᵀHΣ′Hx`.

- *Exact* only as a static elimination.
- A *quasi-static* realization of §1.8 when the mediator equilibrates fast, `ν ≫ k₀ + β`. The singular-perturbation limit is not proved here.
- At finite `ν`, the mediator has transients and **retains** `x`. Resetting `q` does not reset `x`: after the reset, `x` keeps driving `q` until `ẋ = −νHx` decays (`test_resetting_q_does_not_reset_x`).
- A read from a relaxed mediator `x = 0` has **no immediate cross-slope**: `q̇₂(0⁺) = 0`, and Taylor expansion gives

  ```
  q₂(t) = ν² c ε t³ / (6(β² − c²)) + O(t⁴),
  ```

  with the sign of `c` but cubic onset (`test_finite_speed_mediator_has_no_immediate_cross_slope`).

A3–A4 are **not** transferred to the finite-`ν` system; that would need a separate argument. The mediator `x` is not the paired interior field `Qa`. That field is fixed by `a` and cannot lag behind it, so `x` is an added interior variable.

### 3.3 What makes a native mediation restrictive

In Part-1 orientation the general form is `K_eff(z) = F − B H(z)⁻¹ B†`. Natively, `B = B_nat†`, where `B_nat e_j = √w_j φ_j` samples the native profiles. Its entries are `≥ 0`, because `φ_P = √p_P` (canon `fields_and_state` 2.10).

**Warning.** If `B` is square and invertible, then for **any** target `Σ ≻ 0`,

```
H = B† Σ⁻¹ B   ⇒   B H⁻¹ B† = B B⁻¹ Σ B⁻† B† = Σ.
```

Unrestricted `H` can realize any mediation target, and fitting it is not evidence of native structure. **Proposed restriction (E3):**

- (i) `B = B_nat†` is fixed (no fitted coupling);
- (ii) `H(z) = H₀ + Σ_x h(z_x) e_x e_xᵀ`, where `H₀` is a fixed local interior stiffness (a discretized gradient energy with pinning, as in the existing stiffness `A`) and `h` is a bounded scalar modulation at each interior site;
- (iii) `H(z) ⪰ h_min I > 0` uniformly.

The reachable family `{F − B H(z)⁻¹B†}` is then a `#sites`-parameter image of a fixed local operator, not the PSD cone. Whether it reaches a given target is a question to answer, not an assumption.

### 3.4 One native constitutive update from a shared potential (candidate N1)

**Elementary area write, a different declared mechanism.** The steering session's turn 75 writes a scalar trace by signed area, `dz = (κ / 2) (a db − b da)`. A rectangular loop returns `(a, b)` to its start and changes `z` by `κ` times the enclosed signed area. A later probe that depends on `z` can tell the two orientations apart. Geometry does not force this law, and it is not the gradient below. The engine's N1 force is `g'(z) Re(b_e† R b_f)`, the coactivity of a pair. Part 2's `m_min = rank(I − Q²)` counts hidden coordinates needed to complete a visible linear map to an involution. `constitutive_memory.py` implements N1. It does not implement the area two-form.



**Ports.** The engine's native ports are `b_e = S e_e / ‖S e_e‖` (`native_port`, the native footprint direction). The whitened cell port `Π e_e/‖Π e_e‖` (`cell_port`, the coordinate read) is a different direction. N1 uses **native ports for both the write and the read**, never swapping one for the other. Overlapping footprints give a nonzero native overlap

```
γ_ef := b_e† b_f = G_ef / √(G_ee G_ff),
```

which is real for real profiles.

**Family (E1, E5).** For a declared set `𝒫` of unordered native pairs, define

```
T_ef = b_e b_f† + b_f b_e†,     K(z) = K₀ − Σ_{(e,f)∈𝒫} g_ef(z_ef) T_ef,     K₀ ⪰ k₀ Π.
```

The field moment is `𝖱 = E[αα†] = m m† + C`, the engine's `R`. Sans-serif `𝖱` is the field moment; italic `R` is the reflection operation of Part 2. The shared potential is

```
𝓕(𝖱, z) = ½ Tr[𝖱 K(z)] + Σ_{(e,f)} U(z_ef).
```

Since `∂_{z_ef} ½Tr[𝖱K] = −½ g′_ef Tr[𝖱 T_ef] = −½ g′_ef (b_f†𝖱b_e + b_e†𝖱b_f)`,

```
ż_ef = −∂_{z_ef} 𝓕 = −U′(z_ef) + g′_ef(z_ef) Re(b_e† 𝖱 b_f).
```

**Reduction to §1.8.** Take `b₁ = e₁`, `b₂ = e₂` orthonormal (`γ = 0`), a real deterministic field `α = (q₁, q₂, 0, …)` so that `𝖱 = qqᵀ`, `K₀ = k₀I`, and `g = α tanh`. Then `½Tr[𝖱K] = (k₀/2)‖q‖² − α tanh(z) q₁q₂` and `Re(b₁†𝖱b₂) = q₁q₂`. This recovers exactly `E(q₁, q₂, z)` and `ż = z − z³ + α sech²(z) q₁q₂` (`test_reduces_to_committed_potential`). For `γ ≠ 0` the `z`-law is unchanged in the port amplitudes `q_e = b_e†m`. A3 therefore holds verbatim under a clamp holding `q_e = q_f = a`. The field response does change (§3.6).

**Proposition N1 (structure).**

1. *Uniform positivity.* `T_ef` has nonzero eigenvalues `Re γ ± √(1 − (Im γ)²)`. For real `γ` these are `γ ± 1`, with eigenvectors `b_e ± b_f`, so `‖T_ef‖ ≤ 1 + |γ_ef|`. If `Σ_{ef} ‖g_ef‖_∞ ‖T_ef‖ < k₀`, then `K(z) ⪰ (k₀ − Σ‖g‖_∞‖T‖) Π ≻ 0` on `supp(G)` for all `z`, and `𝓕 ≥ 0`.
   *Proof.* `Tr T = 2 Re γ` and `Tr T² = 2|b_e|²|b_f|² + 2 Re(γ²)` determine the two eigenvalues; then Weyl. ∎
2. *Activity silence.* With `I_e = b_e†𝖱b_e`, Cauchy–Schwarz for `𝖱 ⪰ 0` gives `|b_e†𝖱b_f|² ≤ I_e I_f`. The activity-driven write therefore **vanishes when either port has zero activity**. This is the constitutive counterpart of R-026 (canon `fields_and_state` 2.5), derived rather than gated. The autonomous retention term `−U′` keeps acting; it is relaxation within the well, not a write by a cell.
3. *Phase.* `α ↦ e^{iφ}α` leaves `𝖱`, and so every write, invariant. The relative phase is retained: for a coherent field, `b_e†𝖱b_f = q_e q̄_f`, so a quadrature offset `q_f = i q_e` gives zero write.
4. *Coactivity, not covariance.* Distinguish `𝖱` from the centered `C = 𝖱 − mm†`. A known coherent field has `C = 0` but a nonzero write `g′ Re(q_e q̄_f)`. A filtering update (exact conditioning of `(m, P_cl)` on a record) changes belief. A plasticity update changes the generator `K`. They are different operations.

**Closure (E4).** The equations above drive one common `z` by the moment `𝖱`. This is exact when the field is a known coherent state (`P_cl = 0`) or when `z` is independent of the field fluctuations. If `z` is uncertain and correlated with `α`, then in general

```
E[K(z) αα†] ≠ K(E z) E[αα†].
```

Example: `z = ±1` equiprobable with `q₁q₂ = z` gives `E[tanh(z) q₁q₂] = tanh 1`, while `tanh(E z) E[q₁q₂] = 0`. A joint state or conditional law of `(α, z)` is then required. The common-`z` moment model is **not** the exact average of arbitrary coupled stochastic trajectories.

**Gradient realization.** Under (E4) and with the passive generator `−K(z)` (**E5**):

```
ṁ = −K(z) m,     𝖱̇ = −K(z)𝖱 − 𝖱K(z),     ż = −∇_z 𝓕,
d𝓕/dt = ½Tr[𝖱̇ K] + ∇_z𝓕 · ż = −Tr(𝖱K²) − ‖∇_z 𝓕‖² ≤ 0,
```

since `Tr(𝖱K²) = Tr(K𝖱K) ≥ 0` (`test_lyapunov_decrease_along_gradient_flow`).

*What this establishes:*

- `𝓕` is a Lyapunov function, bounded below under N1.1.
- At fixed `z`, `e^{−K(z)t}` with `K ⪰ 0` is a contraction. On coherent states it is a passive linear-loss (attenuation) channel with a beam-splitter dilation, like the port's `T_e`.

*What it does not establish:*

- It is **not** the engine's Hamiltonian evolution `α ↦ e^{−iuH}α`. Adding `−iH` contributes `½ α† i[H, K] α` to `d𝓕/dt`, which is sign-indefinite unless `[H, K(z)] = 0`.
- An update driven by the moments of the true, unknown quantum state is nonlinear in `ρ`. It is therefore not a deterministic quantum channel, and as a quantum model it is a mean-field approximation.
- Two valid routes remain open. (Q1) `z` is driven by the **measurement record**, giving an instrument followed by a classically controlled channel, which is linear in `ρ` overall. (Q2) An explicitly modeled quantum mediator plus environment. Neither is retrofitted into the engine here.

### 3.5 Locality: the pair template is not local mediation

N1's `T_ef` is a **generic** template. It is native in its directions, but `g`, `U` and `𝒫` are chosen. The genuinely local restriction is

```
K_loc(z) = K₀ − B_nat† M_{g(z)} B_nat,     M_g = diag(g_x(z_x)),
𝓕_loc = ½Tr[𝖱K₀] − ½ Σ_x g_x(z_x) (B𝖱B†)_{xx} + Σ_x U(z_x),
ż_x = −U′(z_x) + ½ g′_x(z_x) E|(B_nat α)_x|²,
|(Bα)_x|² = Σ_j B_xj² |α_j|² + 2 Σ_{j<k} B_xj B_xk Re(ᾱ_j α_k).
```

The local write is driven by **local intensity**, which contains self-terms as well as interference terms. It does not reproduce the coincidence-only rule `q₁q₂`: one active cell alone writes wherever its profile is nonzero. The reachable family is `K₀ − Σ_x g_x β_xβ_x†`, built from the local rows `β_x = B_nat† e_x`.

**Lemma L1.** If `B_nat ≥ 0` entrywise and all `g_x` share one sign, then `(B†M_gB)_{ef} ≠ 0` implies `(B†M_gB)_{ee} ≠ 0` and `(B†M_gB)_{ff} ≠ 0`. A sign-definite local plasticity cannot be coincidence-only.

*Proof.* `Σ_x g_x B_xe² = 0` is a sum of same-signed terms, so `g_x B_xe = 0` for every `x`, and then `Σ_x g_x B_xe B_xf = 0`. ∎

Cancelling the self-terms requires *signed* multipliers tied to one `z` (**E6**). For example, rows `(1, 1), (1, 0), (0, 1)` with `g = (1, −1, −1)` give exactly `[[0, 1], [1, 0]]` (`test_sign_definite_local_plasticity_carries_self_terms`).

**Choice for this pass.** The simplest native candidate the current definitions support is **N1 on one declared overlapping native pair `(e, f)` with `K₀ = k₀Π`**. It is documented as generic within native ports. The local `K_loc` (with or without E6) is the genuinely native restriction, and it is kept separate.

### 3.6 The retained relationship is accessible to the declared interface

**Additive echo versus learned relation.** For a fixed linear response `y(u, h) = Au + Bh`, the baseline-subtracted susceptibility `∂_u[y(u, h) − y(0, h)] = A` does not depend on the retained `h`. Part 2's echo is of this kind: `R` is fixed and linear, so it **certifies accessible hidden state** but not a changed relation (`test_additive_echo_versus_changed_susceptibility`). The adaptive potential additionally changes the **local response operator**. Its local cross-susceptibility is `∂q̇₂/∂q₁|_{q=0} = α tanh z`, and for a declared small impulse preparation `P`, a linear observation `O` and a stored equilibrium `z`, the first-order response is

```
χ_z(t) = O e^{−K(z)t} P.
```

**A changed susceptibility is not yet a changed operator.** Suppose the generator `K` is fixed and only a retained residual field `r` differs. An intensity read `I = |O e^{−Kt}(r + εf)|²` has `∂_ε I|₀ = 2 Re(conj(O e^{−Kt} r) · O e^{−Kt} f)`, which depends on history through `r` alone. A linear read has `∂_ε = O e^{−Kt} f`, which depends on `K` only (`test_intensity_susceptibility_tracks_residual_under_fixed_generator`). The stronger operator-learning claim therefore needs three things:

- a **fixed readout** (`O`, `ϑ`, `ζ`);
- a **fixed preparation** `P`;
- an **accounted residual field**: either the complete field has returned (`m = 0` and `C = 0`), or the residual is handled with a linear read.

A displacement reset returns `m` but not `C`. Residual `C` decays only asymptotically under `−K`, and while it lasts it keeps writing through `Re(b_e†Cb_f)`.

**Theorem S1 (intensity blindness of the toy).** The §1.8 equations are equivariant under `σ: (q₁, q₂, z) ↦ (q₁, −q₂, −z)`: `f₁∘σ = f₁`, `f₂∘σ = −f₂`, `f₃∘σ = −f₃`, because `tanh` is odd and `sech²` even. The read initializations `(ε, 0, ±1)` are exchanged by `σ`. By uniqueness, the `−` trajectory is the `σ`-image of the `+` trajectory, so

```
|q₁⁺(t)|² = |q₁⁻(t)|²,   |q₂⁺(t)|² = |q₂⁻(t)|²,
```

exactly, **including when the read perturbs `z`** (checked bit-exactly at `ε = 1`, `test_intensity_blindness_is_exact_even_when_read_moves_z`). The signed A4 response is not readable through separate population measurements.

**Reads that break the symmetry.**

- *Toy interference port.* `I₊(q) = ½|q₁ + q₂|²` gives the exact contrast `ΔI₊(t) = 2 q₁⁺(t) q₂⁺(t)`, with initial slope `2α tanh(1) ε²`. It requires a declared interference port `(e₁ + e₂)/√2`, an extra instrument in the toy.

- *Native route available now: homodyne on a native port.* `passive_port_observe(b_f, ϑ)` returns `y ~ N(√(2(1−ζ)) Re(e^{−iϑ} q_f), ½ + σ_d²)`. It is signed relative to the phase reference `ϑ`.
  - **Required reference:** the read preparation `P` (a `coherent_write`) and the homodyne reference must share the software phase convention `ϑ`. That convention is not the apex `A` and does not derive `L1`.
  - **Disturbance:** the tap retains `T_e` with power `ζ` and adds the vacuum `½`.
  - **Per-shot cost:** separating the stored states needs a Bhattacharyya exponent of `(1−ζ)|q_f⁺ − q_f⁻|² / (4(½ + σ_d²))` per shot. That is `∝ ε²`, so the number of shots for error `δ` grows as `ε⁻² log(1/δ)`.
  - **Read back-action:** each shot needs a fresh preparation of energy `‖f‖²`. Each read's own coactivity perturbs `z` by `O(ε²)`, and the cumulative back-action must stay below the write threshold of A3.
  - Normalizing a weak signal does not make its information cheap.

- *Native route needing a new instrument: overlapping ports (Theorem S2).* For `γ = b₁†b₂ ≠ 0` (real), `K₀ = k₀Π`, frozen `z`, and the dual preparation `f` (`b₁†f = ε`, `b₂†f = 0`, `‖f‖² = ε²/(1 − γ²)`), set `s = g(z) t`. Then

  ```
  q₁(t) = ε e^{−k₀t} e^{γs} cosh s,     q₂(t) = ε e^{−k₀t} e^{γs} sinh s,
  |q₁⁺|² − |q₁⁻|² = 2ε² e^{−2k₀t} cosh²(s) sinh(2γs),     initial slope 4γ g ε².
  ```

  *Proof.* On `span{b₁, b₂}`, `T u_± = (γ ± 1) u_±` with `u_± = b₁ ± b₂`, and `T` vanishes on the complement. Expand `f` in `u_±`. Flipping the sign of `z` sends `s ↦ −s`. ∎

  For `γ = 0` this reduces to A4 and to S1's blindness. For `γ ≠ 0`, no unitary `U` with `U K(z) U† = K(−z)` exists at all, because the spectra `k₀ − g(γ ± 1)` and `k₀ + g(γ ± 1)` differ. The overlap of the native footprints is itself the reference. Reading a native-port **intensity**, however, needs counting at the port, which the engine does not implement: photon counting leaves the Gaussian family (**E7**). The whitened cell effects `E_i` read different directions, and their contrast depends on `G` and is not computed here.

**Operational equivalence (Proposition S3).** Two complete preparations are *operationally equivalent* if every permitted finite adaptive policy produces the same transcript distribution. Let `σ` be a bijection of complete states such that every permitted operation commutes with `σ` (as a Markov kernel) and every permitted observation has a `σ`-invariant likelihood, `P(y | σX) = P(y | X)`. Then `X` and `σX` are operationally equivalent.

*Proof.* Induct on the step `k`. Claim: the joint law of `(y_{1:k}, X_k)` started from `σX` equals the law started from `X` pushed forward by `id × σ`. The base case is trivial. At each step the policy chooses its next operation from `y_{1:k}` and private randomness, so it chooses with the same law from both starts. Equivariance carries the push-forward through the operation, and invariance makes the next outcome's law equal. ∎

A **useful configuration-returning memory** needs an allowed common continuation that breaks this equivalence. In the toy, drives on `q₁` alone, waiting, resets, and observations of `(q₁, q₂²)` are all `σ`-symmetric. An adaptive policy over them produces identical transcripts (`test_adaptive_policy_cannot_separate_symmetric_menu`). This is the general form of the blind spots in the rotating-polarity/staircase research. In N1 the relevant symmetry is the global `U(1)` phase. A phase-locked preparation together with phase-locked homodyne breaks it, and the engine already has both.

**Controller learning is not physical access.** A controller state `c_k = π(y_{1:k}, ω)` is a function of the transcript. By S3 (equivalently, data processing) it cannot manufacture a distinction absent from the law of its whole observation history. A learned constitutive `z` can alter future interactions, but only through operations in the declared menu. S3 applies with `z` inside `X`.

### 3.7 Reflection and quantum precision

**Corollary R6.** Let `R = [[Q, U], [V, Y]]` be unitary or orthogonal with expressed block exactly `Q`. The upper-left block of `R†R = I` is

```
Q†Q + V†V = I,   so   dim H ≥ rank(I − Q†Q)
```

(Halmos's dilation attains this for `‖Q‖ ≤ 1`). If `R` is moreover an involution, `R = R⁻¹ = R†`, so `Q` must be self-adjoint, and the bound coincides with R1's `rank(I − Q²)` (`test_orthogonal_completion_column_identity`).

R3's approximate count uses **nonunitary** scalar blocks `[kᵢ]` on the omitted modes. It remains correct for the class it states (block operators with `‖R² − I‖ ≤ ε`). A tolerance count for unitary completions would be a different optimization, not studied here.

**Frozen constitutive state.** The same-operation contract (C3) requires one `R_z` for both applications, so `z` must be frozen across them, or its drift modeled. Applying `R_{z₁}` and then `R_{z₂}` is a different problem. The rank theorem at fixed `z` does not count the complete adaptive model's memory, since `z` itself is additional retained state.

**Finite to continuum.** For an unbounded positive stiffness with `λᵢ → ∞`, `1 − e^{−2ℓλᵢ} → 1`. The full operator-norm count `m_ε(ℓ)` is therefore **infinite** for every `ℓ > 0` and `ε < 1` (`test_unbounded_stiffness_has_unbounded_count`). A finite count requires a specified restriction:

- a band-limited write subspace `𝒱`;
- a finite-rank read, counting `rank(O(I − Q²)|_𝒱)` as in §2.6;
- or a weaker norm.

A numerical cell count is not an intrinsic memory capacity.

### 3.8 Scope and qualifications of Part 3

- **Acq's Poisson `K` is not `𝖱`.** Take conditionally independent Poisson channels with rates proportional to port intensities `|b_e†α|²`. Their cross-count coincidences `E[n_e n_f] = E[|q_e|² |q_f|²]` (`e ≠ f`) are **fourth-order** in the amplitudes and phase-blind. The plasticity term `Re(b_e†𝖱b_f)` is **second-order and phase-sensitive**: `q_f ↦ i q_f` zeroes the write but leaves the coincidences unchanged. Any identification needs an explicit event-generation and readout model.
- **Susceptibility versus operator.** A changed measured susceptibility alone does not prove that the coupling operator changed (§3.6). The readout must be fixed and the residual field accounted for.
- **Pairwise.** `T_ef` is pairwise. A sequence of pairwise updates does not by itself establish irreducible order-≥3 structure (the `order3-non-pairwise` ceiling, [`order3-contextuality-holonomy.md`](order3-contextuality-holonomy.md)).
- **Stability is not task improvement.** `𝓕` is a physical potential, and decreasing it does not improve any application objective. This is a candidate **association** mechanism; task-directed learning needs its own objective and update argument.
- **Controls (E8).** The ideal clamp (holding `m`) and the displacement reset (which requires a known `m`) are declared controls.
- The sharper constant-clamp switching threshold is optional and not pursued.

---

## 4. How the parts meet (observation, not a theorem)

Both parts use the same experimental template: **write, return the configuration exactly, apply a common read**. Both locate the contrast in a hidden factorization of the coupling:

| | Part 1 (linear, §1.5) | Part 1 (adaptive, §1.8) | Part 2 (§2.6) |
|---|---|---|---|
| Hidden contrast | `W(T) = ∫₀ᵀ B e^{−Ht} Bᵀ dt` | sign of `c(z) = α tanh z` | `UV = I − Q²` |
| Why the read sees the write | reciprocity `B` / `Bᵀ` (M4) | same potential writes and reads | same `R` out and back (C3) |
| Persistence | fades (M5) | persists (bistable, A3) | retained under the declared identity wait; reversed by the stipulated involution |

In the reflection column, the protocol keeps the hidden state only because the waiting operation is declared to be the identity, and the stipulated `R` reverses it. Drift, noise, or read disturbance during the wait each need their own model. A general nonorthogonal involution (e.g. the Jordan completion of §2.4) does **not** conserve the Euclidean norm; only the orthogonal dilation of §2.5 does. The table is a reading aid. No identification of `W(T)` with `I − Q²` is claimed, since one is continuous gradient flow and the other a discrete involution.

## 5. Proof status

| Result | Proof | Machine check | Lean | Canon |
|---|---|---|---|---|
| M1–M3 (Schur complement, reduced equation, sum rule) | hand proof above | exact `Fraction` Schur check; ODE sum rule | **no** | **no** |
| M4–M5 (collocated positivity, bounds) | hand proof above | ODE + quadratic-form checks | **no** | **no** |
| M6 (same statics, `m` modes) | formulas by hand; minimality cites standard LTI realization theory | — | **no** | **no** |
| M7 (Hankel rank) | hand proof (Vandermonde factorization, Weyl) | exact ranks `1` and `3` | **no** | **no** |
| A1–A4 (finite write, return, read sign flip) | hand proof (comparison principle, Hessian, linearization) | RK4 write/release/read, reverse write, short-hold failure | **no** | **no** |
| G1–G2 (`ΦT_c = T_cΦ`; memoryless countermodel) | hand proof | float checks | G1: **yes** (`swap_contract_comm`, see G3); G2 **no** | **no** |
| R0–R1 (`m_min = rank(I − Q²)`, all real square `Q`) | hand proof | exact `Fraction`, incl. 4 non-diagonalizable `Q`, 25 random `Q`, 30 random involutions | **no** | **no** |
| R2 (write–return–read, both protocols) | hand proof | exact `Fraction` | **no** | **no** |
| R3–R5 (tolerance count, robustness, `m_ε(ℓ)`) | hand proof | exact thresholds; float spectrum checks | **no** | **no** |
| M8 (exact interior-mediator elimination; constitutive force; finite-`ν` cubic onset) | hand proof; quasi-static limit **not** proved | elimination, `H′ = −HΣ′H`, force, `t³` coefficient, retained `x` | **no** | **no** |
| N1 (positivity, coactivity bound and silence, phase, coactivity ≠ covariance), closure counterexample, Lyapunov identity | hand proof | gradient, Cauchy–Schwarz, silence, phase, `d𝓕/dt` along RK4 | **no** | **no** |
| L1 (sign-definite local plasticity carries self-terms) | hand proof | random nonnegative `B`; signed-cancellation example | **no** | **no** |
| S1–S3 (exact toy intensity blindness; overlapping-port contrast; operational equivalence) | hand proof (equivariance and uniqueness; spectral expansion; induction) | bit-exact mirrored trajectories; `ΔI₊` and slope; native closed forms; adaptive policy | **no** | **no** |
| Additive echo vs changed susceptibility; residual-field qualification | hand proof | reflection additivity; linear vs intensity susceptibility | **no** | **no** |
| R6 (unitary completion bound), continuum count | hand proof | orthogonal column identity; non-orthogonal Jordan involution; unbounded spectrum | **no** | **no** |
| §1.10 (a)–(f): frozen-`z` law, sign marks, M1, nonzero mean write force, five settings + blank, endpoint invariant and pooling failure, indefinite `K_acq` | hand proof; Sheppard's law cited; source/detector model **declared** | `TwoSiteAcquisitionTheorem` (9 tests: exact `Fraction` five-setting and failure case, Monte Carlo of the paired-Poisson model and void functional) | **algebraic steps** (`MediatedAcquisition.lean` §§1–4) | **no** |
| G3 (log coordinates, `ΦT_cΦ = T_c`, volume Jacobian `e^{−ℓ}`) | hand proof | finite-difference Jacobians, 200 random points | **maps and commutation** (§6); Jacobian **no** | **no** |
| G4 (uniform-reference KL `1 − log 2`, `log 2 − ½`; `Y = X²`) | hand proof | two-route quadrature | **no** | **no** |
| H1–H3 (injectivity and fibre bound; equivariant angular averaging loses modes; cocycle flatness) | hand proof | brute-force minimal `|𝓜|`; averaged commutation; chain-generated cocycles | **H1, H3** (§§7–8); H2 **no** | **no** |

The rows through R6 are tested in [`test_mediated_and_reflection.py`](../../engine/coherent_bridge/test_mediated_and_reflection.py): 45 pure-stdlib tests, run by `python3 tools/check.py`. The §1.10 and §2.11 rows are tested in [`check_mediated_acquisition_and_reflection.py`](../../engine/checks_2031/check_mediated_acquisition_and_reflection.py) (NumPy/SciPy, run by `python3 tools/check.py --strict`), and their algebra is in [`MediatedAcquisition.lean`](../../lean/Mathlib/ObeliskMathlib/MediatedAcquisition.lean). They check **selected cases**, not the general proofs. Neither source report claims independent review or formal verification, and this note adds neither. Natural Lean targets, in order of ease: R1 (pure linear algebra), R2, A3 (scalar comparison principle).

## 6. Handoff table for the live engine session

This is a **candidate** contract, not an implementation request. Labels E1–E8 mark new assumptions.

| # | Item | Candidate N1 (this note) |
|---|---|---|
| 1 | Complete state and retained variables | `X = (m, P_cl; z)`. The Gaussian coherent mixture is as in the engine. `z = (z_ef)` is one constitutive scalar per declared native pair, held **outside** the paired field (E1, interpretation II of §3.1). |
| 2 | Configuration whose return is claimed | The complete field `(m, P_cl)`, i.e. the exterior `a` and hence the paired interior `Qa`. The protocol returns it to vacuum: `m = 0` by displacement and `C = 0`, which a displacement cannot do, so it needs waiting or must be declared. |
| 3 | Native read and write port maps | Both use `native_port(e) = S e_e/‖S e_e‖`, never `cell_port` (`Π e_e`). Write: `T_ef = b_e b_f† + b_f b_e†`. Read: homodyne `passive_port_observe(b_f, ϑ)`. Overlap `γ_ef = G_ef/√(G_ee G_ff)`. |
| 4 | Quantity driving constitutive change | The second-order, phase-sensitive coactivity `Re(b_e†𝖱b_f)`, with `𝖱 = mm† + C` uncentered, under the moment closure E4. It is **not** Acq's Poisson coincidence (fourth order). |
| 5 | Operator that changes | `K(z) = K₀ − Σ g_ef(z_ef) T_ef`, a passive generator `ṁ = −K(z)m` (E5). It is not the Hamiltonian `H_θ`; combining the two needs `[H, K] = 0` or a new stability argument. |
| 6 | Retention and waiting assumptions | A double well `U(z_ef)` with barrier `U(0) − U(±1) = ¼`. `z` is frozen during any reflection pair (C3). The wait is declared, and noise-induced switching is not modeled. Ideal clamp and reset (E8). |
| 7 | Allowed preparation and measurement that reveal the change | Available now: a phase-locked `coherent_write` of the dual vector `f` (`b_e†f = ε`, `b_f†f = 0`), then a phase-locked homodyne on `b_f`, with fixed `ϑ` and `ζ`. Cost: `∝ ε⁻² log(1/δ)` shots, each with read back-action `O(ε²)` on `z`. Needs a new instrument: counting at native ports, which uses the overlap contrast `4γgε²` (E7). Not available: separate populations in a σ-symmetric menu (S1). |
| 8 | Stability, closure, and approximation conditions | `Σ‖g‖_∞ (1 + abs(γ_ef)) < k₀`. The common-`z` closure is exact only for a known coherent field or independent `z` (E4). `d𝓕/dt = −Tr(𝖱K²) − ‖∇_z𝓕‖²`. Finite cells are a truncation, and counts are not capacities (§3.7). |
| 9 | Candidate assumptions still awaiting a native derivation | E1 `z` and `U`. E2 the interior mediator and its rate `ν`. E3 the restricted `H(z)` (local `H₀`, site-wise `h`). E4 closure. E5 the passive `−K`. E6 signed tied local multipliers (only for a local coincidence rule). E7 port counting. E8 ideal controls. Also open: the quantum-valid update route (Q1 record-controlled, or Q2 explicit mediator). |
| 10 | Claims the construction actually establishes | One shared potential gives a write law, retention, and a changed response operator `χ_z = O e^{−K(z)t}P`. Activity silence follows (R-026 counterpart). A3's threshold transfers under a port-amplitude clamp. An available phase-locked homodyne read distinguishes the stored states after full field return, with the stated cost. The toy's separate populations are provably blind. With a generic-template caveat (L1), §3.5. **Not** established: native locality, any task advantage, order-≥3 structure, a quantum-channel realization, or finite-`ν` transfer of A3–A4. |
