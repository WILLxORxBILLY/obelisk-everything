---
title: Noisy Constitutive Memory Contract (Which Model the Engine Runs, Stationary-Noise Centering, Coactivity Monotonicity, Finite-Horizon Retention Certificates)
status: candidate-model
layer: dynamics
sources:
  - Will, 2026-11-22 (pasted noisy-memory analysis and assignment; candidate mathematics, audited here)
  - engine/coherent_bridge/constitutive_memory.py
  - engine/coherent_bridge/noisy_memory.py
  - engine/coherent_bridge/test_noisy_memory.py
  - lab/noisy_memory_diagnostic/run.py
  - theory/dynamics/mediated-relations-and-reflection-memory.md (Part 3, N1, E4)
  - theory/dynamics/pre-benchmark-engineering-spec.md (§7.1, §7.6, §8)
  - theory/dynamics/coherent-mixture-field-architecture.md
breaks_ceilings: []
---

# Noisy Constitutive Memory Contract

**Plain words.** The constitutive memory `z` of N1 lives in a field that now carries ongoing process noise. This note settles four things for one declared native pair (revised 2026-11-22 after an independent review: §2.4, the model C wording, and the empty-field certificate case).

1. **What the engine computes.** `ConstitutiveMemorySystem` moves `z` from the field *moment* `R = mmᴴ + C`, not from a fluctuating sample of the field. Given that `z`, the Gaussian `(m, P_cl)` is the exact conditional law.
   - Without readings (model B), `z` is a deterministic function of the fixed inputs, so B cannot switch by chance.
   - With readings (model C), `z` is deterministic *given the record* but random across records. So C can switch with a record-dependent probability.
   - The sample-path memory (model A), where `z` follows the realized field, is now in the code as a separate reference.
2. **A correct noise-only reference.** The opt-in stationary-noise centering removes the frozen noise bias at *every* `z`. So `(±1, C_∞(±1))` are exact equilibria of the moment model. Their *stability* is not guaranteed: an explicit counterexample has an unstable complex pair. A sufficient criterion is derived (§2.4). The obvious shortcut of putting `C_∞(z)` into `½Tr[(R − C_∞)K]` is a constant and does nothing.
3. **The fixed reference has a definite sign.** A fixed background calibrated at `z = −1` never pushes toward `−1`, with or without `[H, T] = 0`. It pushes strictly toward `+1` whenever the noise excites the coactivity slope. Strong enough noise destabilizes the declared `−1` state, and this holds in the full moment model, not just the adiabatic one.
4. **Retention certificates.** For the sample-path memory there are explicit, exact finite-horizon bounds on false writes and erasures. Each bound has stated assumptions, and each is labeled informative, uninformative or unavailable. They are useful only for weak noise, and only from a declared field preparation. With an empty field subspace the reference alone can still switch the memory, and the certificate now says so.

The attached analysis was treated as candidate mathematics. §6 lists each claim and its verdict. See [`hysteresis-and-adaptation-tests.md`](hysteresis-and-adaptation-tests.md) for the Hopf–Lefschetz odd equilibrium-count theorem, coupled-patch multistability, Preisach representation test, and pairwise integral-regulation check.

## 1. Three systems, and the one the engine runs

With `B = T/2`, `T = b_e b_fᴴ + b_f b_eᴴ` on the native ports, `K(z) = k₀Π − g(z)T`, `g = α tanh`, `U = (z² − 1)²/4`, and `E[dW dWᴴ] = D dt`:

| | Field | Memory |
|---|---|---|
| **A** sample-forced | `dα = −(K(z) + iH)α dt + dW` | `ż = −U′(z) + g′(z)[αᴴBα − q_ref(z)]` |
| **B** unconditional moment | same law, but only its moments are carried | `ż = −U′ + g′[q(R) − q_ref]`, `R = E[ααᴴ]` |
| **C** observation-conditioned | same, conditioned on port readings | `ż = −U′ + g′[q(R_𝒴) − q_ref]`, `R_𝒴 = E[ααᴴ ∣ 𝒴]` |

`q(X) = Re(b_eᴴ X b_f) = ½Tr[TX]`. The engine uses ProcessNoise's quadrature rate `D_r` for `ξ = √2(Re α, Im α)`. Its complex part `D = complex_covariance(D_r)` is `E[dW dWᴴ]/dt` (`D_r = real_rep(D)` for circular noise).

**What the code does.** `ConstitutiveMemorySystem.step` runs Heun on `constitutive_force(z, R)` with the engine's `R`. The field takes one exact Van Loan step under the frozen midpoint generator `K(z_mid) + iH`. The update itself draws no random numbers, but that alone does not rule out chance switching:

- **B (no readings).** `z` is a deterministic function of the fixed inputs: the protocol, the drives and the declared noise law.
- **C (after `classical_port_observe` or `passive_port_observe`).** `R` is the conditioned moment, and `z` is an observation-adapted controller.
  - `z` is deterministic *given the record*. Across records, for example readings drawn from their predictive law, it is random (`test_model_c_is_random_across_observation_records`).
  - So C has a switching probability induced by the law of the records.
  - The value read moves `z` through `m`; the covariance update ignores it (`test_engine_moment_model_is_an_observation_adapted_controller`).

**Exactness, stated narrowly.** Three separate questions:

- **Closure** is whether `(m, P_cl)` is the right law: the points below.
- **Numerical accuracy** is whether Heun with a frozen-midpoint Van Loan step integrates the B/C ODE: it is step-size checked in §5 and is a separate matter.
- **Physical interpretation** is whether A or B/C is the intended memory: open (§7).

The closure points:

- *B and C are exact for themselves.* Given the realized `z` path, the field is linear with additive Gaussian noise.
  - In **B**, the law of `α` is therefore exactly `𝒩(m, P_cl)`.
  - In **C**, the readings are linear-Gaussian and the tap `T_e` is linear. `z` is a known, adapted function of past readings. So conditional Gaussian filtering is exact, and `(m, P_cl)` is the exact conditional law.
  - This needs `z` to be *known*. It is not an exact filter for an unknown, stochastic physical `z`.
- *Relation to A.* `R = mmᴴ + C` is an identity. At a fixed `z`, averaging model A's force over the field law gives exactly the engine force, because the force is linear in `ααᴴ` (`test_model_a_noise_shifts_mean_force_by_the_covariance`). The closure gap (E4) is the joint statistics. Once `z` is random and correlated with `α`, `E[g′(z)ααᴴ] ≠ g′(E z)E[ααᴴ]`.
- *Zero noise.* With `q = 0` and a known coherent field, A and B are the same ODE. Measured: `|Δz| = 0` and a field difference of `1e-17` after a write.

**Consequence.** The certificates of §3 are theorems about A and are **not** transferred to B or C.

- B's retention is deterministic: it is read off B's own trajectory and linearization (§2.3–2.4).
- C's switching probability is a question about the law of its observation records. It needs the observation operators, the sensor noise and the feedback law. Nothing about it is proved here.

## 2. Stationary-noise centering (opt-in, one pair)

### 2.1 Definition and potential

For frozen `z` and the declared noise-only `(D, H_ref)`, solve `A_z C_∞ + C_∞ A_zᴴ = D` on `supp(G)`, with `A_z = K(z) + iH_ref`. Then set `q_bg(z) = ½Tr[T C_∞(z)]`. The centered law is

```
ż = −U′(z) + g′(z)[q(R) − q_bg(z)],      F_c(R, z) = ½Tr[R K(z)] + U(z) + Ψ(z),
Ψ(z) = ∫_{g(−1)}^{g(z)} q(C_∞ at coupling u) du,       Ψ′(z) = g′(z) q_bg(z),  Ψ(−1) = 0.
```

`−∂_z F_c` is the centered force (finite-difference check to `1e-7`). The reference changes nothing in the field response: the same `K(z)`, `R`, activations and readouts.

**Implementation.**

- `ConstitutiveMemorySystem(..., noise_reference=ProcessNoise, reference_H=H)` turns it on, through `set_noise_reference`. The default (`none`) and `R_bg` (`fixed_background`) paths are byte-for-byte unchanged, and so are their tests.
- Passing both `R_bg` and `noise_reference` raises.
- A multi-pair system raises. One scalar `Ψ` per pair does not in general make a multi-variable reference integrable, which is a separate question.
- `C_∞` comes from a complex Lyapunov solve on an orthonormal basis of `supp(G)`. It matches `ObeliskSystem.stationary_covariance` to `1e-11`, including for **non-circular** real noise: the drift is complex-linear, so `C` decouples from `Z`.
- Each step whose `(H, D)` differs from the declared reference is counted in `reference_mismatch_steps`.
- On `adapt`/`refine_cells`:
  - a distributed `q Re(G)` reference is re-resolved on the new cells;
  - any other source, and `H`, is carried by the transfer as `T·Tᴴ`.
- `reprepare_field(m, P_cl, label)` is the declared, logged re-preparation, and it keeps `z`. A displacement only returns the mean, and nothing else in the code assigns a covariance under the name of a passive return.

**Failure mode, confirmed.** Stationarity gives `Tr[C_∞(z)K(z)] = Tr(D)/2` for every `z`. So putting `C_∞(z)` into `½Tr[(R − C_∞(z))K(z)]` adds a constant, and differentiating fully gives back the *uncentered* force (`test_naive_covariance_subtraction_is_a_constant`).

### 2.2 Coactivity is monotone in the coupling (exact; no commutation needed)

Let `A_g = k₀ − gT + iH`, `A_g C_g + C_g A_gᴴ = D`, `A_gᴴ S_g + S_g A_g = T`, and `q(g) = ½Tr[T C_g]`. Then

```
q′(g) = ½Tr[C_g(S_g T + T S_g)] = ½Tr[D S_g²] + Tr[C_g S_g K_g S_g] ≥ 0,
0 ≤ q′(g) ≤ ‖T‖² Tr D / (4 κ_g²),   κ_g = λ_min(K_g).
```

*Proof.*

- Differentiate: `A C′ + C′Aᴴ = TC + CT`. Use `T = AᴴS + SA` and cyclicity to get `Tr[TC′] = Tr[S(TC + CT)]`.
- Then `ST + TS = AᴴS² + S²A + S(A + Aᴴ)S`, with `A + Aᴴ = 2K`.
- Finally `Tr[C(AᴴS² + S²A)] = Tr[S²(AC + CAᴴ)] = Tr[DS²]`. Both terms are traces of products of PSD matrices.
- *Bound.* `Tr C ≤ Tr D / (2κ_g)` follows from `2Tr[KC] = Tr D`. `‖S‖ ≤ ‖T‖ / (2κ_g)` follows from `‖e^{−At}‖ ≤ e^{−κ_g t}`. So `q′ ≤ ½ Tr C · 2‖S‖‖T‖`. The attachment states this bound without this route; it holds. ∎

**Checked** on the native construction with `‖[H, T]‖ = 0.75`, for distributed and non-circular noise at four couplings: identity against finite differences to `1e-8`, both terms nonnegative, and the bound respected.

### 2.3 What a fixed reference calibrated at `z = −1` does

With `R_bg = C_∞(−1)`, the frozen drift is `F(z) = −U′ + h(z)`, `h(z) = g′(z)[q(g(z)) − q(g(−1))]`.

- Since `g` is monotone, §2.2 gives `h ≥ 0` for `z > −1` and `h ≤ 0` for `z < −1`, for either sign of `α`.
- So the right well is pushed outward, `F(+1) ≥ 0`, and the left well's restoring slope can only weaken: `F′(−1) = −2 + g′(−1)² q′(g(−1)) ≥ −2`.
- Strictness needs excitation: `q′ > 0` somewhere on `[g(−1), g(+1)]`. For example `Tr[D S_g²] > 0`, which holds when `D ≻ 0` on `supp(G)`, as for `q Re(G)` noise on a full-rank `G` (all native cases here).
- Barrier comparisons. `J(z) = ∫_{g_-}^{g(z)} [q(u) − q(g_-)] du ≥ 0`. So `V = U − J` has write barrier `≤ ¼` and erase barrier `≥ ¼ + ∫₀¹ h`. These are frozen-potential statements only.

**Exact transfer to the moment model B (instability direction only).**

- Linearize B's joint ODE `(z, C)` at an equilibrium `(z*, C*)`. Write `a = g′(z*)`, `𝓛_A X = AX + XAᴴ`, `ℓ(X) = ½Tr(TX)`. Then (§2.4)

  ```
  δĊ = −𝓛_A δC + a(TC* + C*T) δz,      δż = a ℓ(δC) − γ δz.
  ```

- The spectrum of `𝓛_A` is `{λ_i(A) + conj λ_j(A)}`, with real parts `≥ 2λ_min(K) > 0`. So **`−𝓛_A` is Hurwitz** (`𝓛_A` itself has positive-real-part spectrum).
- The Schur complement of the `C` block gives `det J = det(−𝓛_A) · (−γ + a² q′) = det(−𝓛_A) · F′(z*)`.
- Hence `F′(z*) > 0` forces a real positive eigenvalue of `J`: **the adiabatic instability is a genuine instability of the engine's moment model.**
- The converse, `F′(z*) < 0 ⇒ stable`, is **false** in general. A negative `F′` only excludes an odd number of positive real eigenvalues. A complex pair can still cross (§2.4).

| `q` (noise `q Re G`) | centering | `F(+1)` | `F′(−1)` | max Re eig `J` at `−1` | right equilibrium of `F` |
|---|---|---|---|---|---|
| 0.04 | none | 0.0068 | −1.998 | −1.996 | 1.0034 |
| 0.04 | fixed at `−1` | 0.0062 | −1.999 | −1.997 | 1.0031 |
| 0.04 | stationary | `1e-18` | −2.000 | −1.998 | 1.0000 |
| 100 | none | 16.9 | +2.452 | +1.720 | 1.904 |
| 100 | fixed at `−1` | 15.5 | **+0.303** | **+0.188** | 1.888 |
| 100 | stationary | `6e-15` | −2.000 | −1.009 | 1.0000 |

(`none` is not at a fixed point at `−1`: `F(−1) = 5.6e-4` at `q = 0.04`, so its Jacobian column is shown for comparison only.)

The stability entries in this table are numerical observations for this native fixture. The sufficient criterion of §2.4 holds at `−1` for both stationary rows (`2.001 > 0.0015` at `q = 0.04`; `4.303 > 3.82` at `q = 100`). At `+1`, `q = 100`, it is silent (`14.1 < 14.3`), although that Jacobian is numerically Hurwitz (max Re `−0.230`).

**Recommendation, unchanged from the attachment:** use the stationary-noise reference when both wells are meant to be unbiased, and check the stability of the operating point (§2.4) rather than assuming it. Keep the fixed reference only as a deliberate `+` bias.

### 2.4 Stationary centering: exact equilibria, conditional stability

**Exact equilibrium claim.** With stationary centering and the run's `(D, H)` equal to the declared reference, `q(C_∞(z)) − q_bg(z) = 0` for every `z`. So `(z*, C_∞(z*), m = 0)` is an exact equilibrium of model B wherever `U′(z*) = 0`, i.e. `z* ∈ {−1, 0, +1}`. The frozen drift is exactly `F(z) = −U′(z)`, so `F′(±1) = −2`.

**Jacobian.** At `z* = ±1`, `γ = U″(z*) + a·ref′(z*) = 2 + a²q′*`, with `q′* = q′(g(z*))`. The `g″` term vanishes because `q(C*) = q_bg(z*)`. The mean block `−A` decouples at `m = 0`, since the force is quadratic in `m`, and is Hurwitz.

**The stability claim is not universal. Counterexample** (the reviewer's, reproduced; `test_stationary_centering_counterexample_is_unstable`):

- **Fixture:** `b_e = (1, 0)`, `b_f = (0.257, √(1 − 0.257²))`, `T = b_e b_fᵀ + b_f b_eᵀ`, `k₀ = 1`, `g = 0.5 tanh`, `H = diag(0, 5)`, `D = 10⁴(b_e b_eᵀ + b_f b_fᵀ)`, `z* = −1`.
- **Equilibrium:** uniform `κ = 0.3715 > 0`, exact equilibrium, `F′(−1) = −2`.
- **Spectrum:** the centered coupled Jacobian has eigenvalues `−55.65950`, `0.92870 ± 1.70521i`, `−0.66793`, `−1.99797`. Unstable.
- **Independent check:** an independent central-difference Jacobian of the nonlinear moment ODE agrees to relative `1e-6`. The `C` block alone is Hurwitz with rate `≥ 2λ_min(K)`.
- **Mechanism:** the instability is the `z`–`C` coupling through the strongly rotating field (`H`), not a sign error in the centering.

**Sufficient stability criterion (proved).**

```
γ = 2 + a² q′*  >  a² ‖T‖_F ‖TC* + C*T‖_F / (4 λ_min(K(z*)))    ⟹   J is Hurwitz (z* exponentially stable in B).
```

*Proof.*

- Let `x = δC` (Hermitian), `y = δz` and `W = ½‖x‖_F² + (w/2)y²` with `w > 0`.
- `⟨x, 𝓛_A x⟩_F = 2 Re Tr(A x²) = 2 Tr(K x²) ≥ 2λ_min(K)‖x‖_F²`, since `Tr(Hx²)` is real.
- With `|ℓ(x)| ≤ ½‖T‖_F‖x‖_F` and `|⟨x, a(TC* + C*T)⟩| ≤ |a| ‖TC* + C*T‖_F ‖x‖_F`, this gives `Ẇ ≤ −2λ‖x‖² + (β + wc)‖x‖|y| − wγy²`, where `β = |a|‖TC* + C*T‖_F` and `c = |a|‖T‖_F/2`.
- This quadratic form is negative definite iff `8λγw > (β + wc)²`. Taking `w = β/c`, that reads `2λγ > βc`, which is the criterion. If `β = 0`, then `γ > 0` suffices. ∎

**Scope of the criterion.**

- It holds at any equilibrium for any centering, with that centering's `γ`.
- For the fixed reference at `−1`, `γ = 2`.
- In the counterexample it fails (`47.69 < 297.81`), as it must.
- It is sufficient only. Random 2 × 2 fixtures (60 draws × 3 equilibria) never violate it (`test_sufficient_criterion_implies_hurwitz`).
- The native diagnostic satisfies it at weak noise. It can be silent where the Jacobian is still stable (`+1`, `q = 100`).

## 3. Retention certificates for the sample-forced memory (model A)

`noisy_memory.retention_certificate(system, horizon, preparation=..., process_noise=..., H=...)`. One pair; one bound per initial well.

**3.1 Necessary crossing condition (exact, pathwise).**

- `z` is `C¹`. A path from `z₀ ≤ −x` that reaches `0` has a last time `σ` before then with `z(σ) = −x`, and `ż(σ) ≥ 0` there. There `ż = −x(1−x²) + a sech²x [Q̃ − β(−x)]`, with `a = |α|`, `Q̃ = sgn(α) αᴴBα` and `β = sgn(α) q_ref`.
- So `Q̃ ≥ β(−x) + ρ(x)/a`, where `ρ(x) = x(1−x²)cosh²x`, `h* = max ρ = 0.5627071537` at `x* = 0.6909609872`.
- On the accessible subspace `𝒱`, `Q̃ ≤ s₊‖α‖²`. So a write needs `sup‖α‖² ≥ L_w(x) = (ρ(x)/a + β(−x))/s₊`. Erasure needs `L_e(x) = (ρ(x)/a − β(x))/s₋`.
- Every `x ∈ (0, min(1, |z₀|)]` gives a valid threshold, and the best on a grid is used. **The reference is evaluated at the crossing point.** A state-dependent `q_bg` therefore gets its own thresholds; the fixed-background ones are not reused (`test_state_dependent_reference_gets_its_own_thresholds`).
- *Refinement.* `𝒱` is the smallest subspace containing the preparation's support and `range(D)` that is closed under `T` and `H`. It is invariant under every `A(z)`, so `α_t ∈ 𝒱` for all `t`, whatever `z` does, and `s±` are computed on `𝒱`.
- The inequality was checked against the engine's own force: 200 random fields per direction just below `L` all give the wrong crossing sign.

**3.2 Field-excursion bound (exact for the coupled process).**

- Let `V = e^{c‖α‖²}`, `d = ‖D_r‖_op` and `t_D = ½Tr D_r` (`= Tr D` for circular noise). Itô's formula, with `K(z) ⪰ κΠ` and quadratic variation `ξᵀD_rξ ≤ 2d‖α‖²`, gives `𝓛V ≤ cV[t_D − (2κ − cd)‖α‖²] ≤ λ(c)`.
- Stopping at the first passage gives `P(sup_{t≤𝒯} ‖α‖² ≥ L) ≤ (M₀(c) + 𝒯λ(c)) e^{−cL}` for every `0 < c < 2κ/d` with `M₀` finite.
- `M₀(c) = det(I − cP)^{−1/2} exp(½c μᵀ(I − cP)^{−1}μ)` for a Gaussian preparation.
- `c = κ/d` reproduces the attachment's `(M₀ + κ𝒯e^{r_D−1})e^{−κL/d}` exactly (test, `1e-12`). The minimum over `c` is never worse. It also covers `r_D < 1` (non-circular real noise), where `e^{r_D−1}` is not the supremum.
- `M₀(κ/d) ≤ 2^{r_D}` for a frozen stationary preparation (checked).
- With `d = 0`, `‖α‖²` is nonincreasing: the bound is exact for a known field, and a Chernoff bound on `‖α₀‖²` otherwise.

**3.3 Statuses.** Each direction reports one of:

| Status | When |
|---|---|
| `bounded` | `< 1` |
| `exact` | zero noise, known field |
| `pathwise_impossible` | zero coupling (`g′ ≡ 0`, so the reference cannot act either); or `𝒱 ≠ 0`, the accessible coactivity never has the needed sign, and the threshold numerator is positive |
| `deterministic_switch` / `deterministic_no_switch` | `𝒱 = 0`: the field is identically 0, and the reference-only ODE `ż = −U′(z) − g′(z)q_ref(z)` decides the event |
| `uninformative` | the bound is `≥ 1`, or the numerator is `≤ 0` (this says nothing about whether switching happens) |
| `initial_moment_unavailable` | no declared field law |

**Empty field, nonzero reference (corrected).**

- When `𝒱 = 0` (no noise, zero field) the field is identically 0, but the reference still forces `z`.
- *Example:* `α = 0.5` with `q_ref = 2` gives `ż = z − z³ − sech²z`. That is negative on `[0, 1]`, so from `+1` the memory is erased by the reference alone (`test_reference_alone_can_erase_with_zero_field_and_zero_noise`; the engine agrees).
- The same happens when a stationary reference declared for `q > 0` is run with no noise (a reference mismatch).
- The certificate therefore no longer reports `pathwise_impossible` because `𝒱 = 0`.
  - *Exact negative:* if the reference-only drift points away from 0, or vanishes, at any grid point between `z₀` and `0`, the path can never pass it, and the result is `deterministic_no_switch`.
  - *Otherwise:* the scalar ODE is integrated to the horizon with an event at `z = 0` (`rtol 1e-10`), and the result is reported as a numerical ODE outcome.

**3.4 Scope, and what is not covered.**

- **Passive intervals only.** No coherent drives, clamps, probes, taps or re-preparations inside the interval.
- **The proof extends verbatim to deterministic contractions inserted at fixed times.** `V` can only drop, so passive taps `T_e` on a realized field are covered in principle. Not implemented. Probes and clamps are not contractions, so a repeated-read protocol is **not** certified.
- **Compose across a protocol** by a union bound over intervals, each starting from a *declared* preparation.
- **After a write with only a mean reset at `q > 0`, model A's field law is not declared.** Applying `−m_engine` to a realized field leaves an unknown law, so the status is `initial_moment_unavailable`. The relaxed zero-mean bound is not assumed. At `q = 0`, A equals the engine, so the post-write law is exact.

**3.5 Scaling.**

- The exponent is `κL/d`, with `L ∝ (4ΔU h*/a)/s` for the barrier family `ΔU(z² − 1)²`. Write `D = εD₀`: the protection is `e^{−Θ(1/ε)}`.
- Lower bound, at the same `1/ε` order: Schilder's theorem plus the contraction principle. Additive noise makes the Itô map continuous. So a switching path of finite action `I` has probability `≥ e^{−(I+o(1))/ε}`.
- This is the standard argument, not formalized here. A universal `e^{−c/ε²}` claim for the fixed-time-scale system is false, as the attachment says.

**3.6 Noise can write but cannot erase (native form).**

- Take one declared source along `b_e + b_f`, `H = 0`, uncentered. `b_e + b_f` is an eigenvector of `T` (eigenvalue `1 + γ`), so `𝒱` is that line and `Q̃ ≥ 0` there.
- At `z = 1`, `ż = a sech²(1) Q̃ ≥ 0`, so `[1, ∞)` is invariant. Erasure is pathwise impossible, while writes are not.
- Sample paths at rate 2.0: 12/12 paths from `−1` crossed `0`; 0/12 from `+1` did, and `min z = 1.000`.
- A noncommuting `H` makes `𝒱` the whole support (dim 4), and the certificate is again `bounded` or `uninformative` in both directions.

## 4. Fast-field approximation (approximation only)

- With an explicit fast-field parameter `δ` (field rate `1/δ`, noise `1/√δ`, same frozen `C_∞`), the central-limit variance of `z` is `δ g′² Γ(z)`, where `Γ = 2∫₀^∞ Cov(Q_t, Q₀)dt`.
- **Checked:** for circular noise, `Γ = 2Tr(PDPC) = 2Tr(PCBC)` with `AᴴP + PA = B`, against direct Lyapunov evaluation (`1e-12`) and quadrature (`1e-5`). The bound `Γ ≤ ‖B‖²‖D‖ Tr D/(4κ³)` held in a spot check.
- Neither is a rare-event rate.
- The Riccati Hamiltonian of (43)–(45) was checked only to first order: `∂_p𝓗(z, 0) = F(z)`, since `Tr(DP) = q`. It is not implemented, and its branch and domain conditions are not established. No escape rate from any Gaussian or white-noise substitute is reported as exact.

## 5. Bounded native diagnostic

`PYTHONPATH=. .venv/bin/python lab/noisy_memory_diagnostic/run.py` takes about 2 minutes and writes `lab/noisy_memory_diagnostic/results.json`. Setup:

- **Cells and ports:** the four-cell layout of `test_constitutive_memory`, with native pair `(0, 1)`, `γ = 0.257`, `κ = 0.543`.
- **Hamiltonian:** `H = 0.3 L_norm + i·0.4 J_θ` (antisymmetric mode), `‖[H, T]‖ = 0.75`.
- **Noise:** `q Re(G)` at `q ∈ {0, 0.01, 0.04, 0.3}`.
- **Protocol:**
  1. declared preparation at the stationary law of `−1`;
  2. clamp `(1.2, 1.2)` for 6, then settle 6;
  3. **declared re-preparation** to the stationary law of the intended well;
  4. passive retention for 20;
  5. **declared common re-preparation** to the stationary law of `−1`;
  6. dual probe, `ε = 0.5`, `t_read = 0.7`, then a classical read.
- The reference arm runs the same protocol with the idle clamp `(0, 0)`.

| `q` | engine (B): `z` after retention, written / ref, per centering none · fixed · stationary | engine contrast (all centerings) | model-A certificate, write from `−1` / erase from `+1` (fixed · stationary) | model A (12 paths): writes held, ref or background switches |
|---|---|---|---|---|
| 0 | 1.0000 / −1.0000 · same · same | 0.1409 | deterministic no switch (`𝒱 = 0`; the reference is 0 at `q = 0`) | — (A = B exactly) |
| 0.01 | 1.0008 / −0.9999 · 1.0008 / −1.0000 · **1.0000 / −1.0000** | 0.1409 | `4.6e-21` / `1.5e-39` · `4.5e-21` / `2.5e-39` | 12/12; 0 observed |
| 0.04 | 1.0034 / −0.9997 · 1.0031 / −1.0000 · **1.0000 / −1.0000** | 0.1408–0.1410 | `4.3e-3` / `8.7e-7` · `4.2e-3` / `1.3e-6` | 12/12; 0 observed |
| 0.3 | 1.0240 / −0.9979 · 1.0222 / −1.0000 · **1.0000 / −1.0000** | 0.1405–0.1418 | **uninformative** (bound 1) in all four | 12/12; 0 observed |

**Observations (numerical, not proofs).**

- **Write success.** In the moment model the write is deterministic and succeeds at every noise level.
- **Reference and well bias.** The uncentered and fixed references shift the right well outward, by up to `+0.024` at `q = 0.3`. Only the stationary reference returns both wells to `±1` to `1e-9`, with zero `reference_mismatch_steps`.
- **Retained contrast.** The contrast is set by `z` through `K(z)`. It barely moves with noise, because the mean response ignores `C`.
- **Field mismatch.** Before the retention re-preparation, the written arm's field is `0.008` (mean) and `≤ 0.005` (covariance, Frobenius) away from the target stationary law. The uncentered and fixed arms are farthest from it at `q = 0.3`. The re-preparations are small here, but they are interventions, and they are declared and logged as such. Passive settling alone never matches the covariance exactly.
- **Seeded sample paths.** These show zero switches, which is a count and not a probability. At `q = 0.3` the certificate is uninformative even though no switch was seen, so nothing follows about rare events.
- **Post-write case.** "After write, mean reset only" is `initial_moment_unavailable` for every `q > 0`. At `q = 0` the post-write field is exactly `0` and the reference is 0, so the erase status is `deterministic_no_switch`.
- **Time step.** Engine `dt = 0.02 → 0.01` changes contrast by `≤ 2e-7` and `z` by `< 1e-6`. Coupled model-A paths on the same Brownian increments differ by `≤ 6.5e-3` in `z` after write and settle (`q = 0.04`), with 4/4 sign agreement. No conclusion above depends on the step.

## 6. Audit of the attached analysis

| Claim (attachment numbering) | Verdict |
|---|---|
| (2)–(5) closure defects; (6) energy decay | Correct as statements about model A versus moments. Not engine errors: the engine is B/C (§1). |
| (7)–(8) monotonicity identity | **Verified** analytically and numerically with noncommuting `H` (§2.2). |
| (9) uniform slope bound | **True**, proof route supplied (§2.2). |
| (10)–(13) sign of `h`, `F(+1) ≥ 0`, `F′(−1)` | **Verified** with non-strict inequalities (strict under excitation); strengthened to an exact instability of B via Schur (§2.3). |
| (implied) stationary centering stabilizes both wells in B | **False** in general: exact equilibrium only; counterexample with an unstable complex pair; sufficient criterion proved (§2.4). An earlier version of this note claimed universal stability, which was wrong. |
| (14)–(16) scalar example | The algebra checks (`q = d/(2(k₀−2g))`, `q′ = d/(k₀−2g)²`). It is not native (`b_e = b_f`). The native analogue at `q = 100` destabilizes `−1`. |
| (17)–(19) barrier comparisons | Correct from `J ≥ 0`. Frozen-potential statements only. |
| (21)–(23) thresholds | **Verified**; refined by the accessible subspace, the best crossing point, and the reference evaluated at the crossing (§3.1). |
| (24)–(27) excursion bound | **Verified** (`c = κ/d` case reproduced); generalized over `c`, to `r_D < 1`, and to non-circular noise (§3.2). |
| (28)–(31) initial moment, `β` range, positivity condition | Correct; `M₀ ≤ 2^{r_D}` tested. |
| (32)–(33) barrier and noise scaling | Correct for the stated family (the engine keeps `ΔU = ¼`). |
| (34)–(36) write-but-not-erase | **Correct**, realized natively by a singular source (§3.6). |
| (37)–(38), §5.1 small-noise order `1/ε` | Upper bound exact (§3.2); lower bound standard but not formalized here. |
| (40) `Γ = 2Tr(PDPC)` | **Verified** (equals `2Tr(PCBC)`); (41) spot-checked. |
| (43)–(45) Riccati Hamiltonian | First order verified only; not implemented. |
| (46)–(48) state-dependent reference | **Implemented** with the correct potential (§2.1). |
| (49) conditional identity | Correct. Conditioning does not change model A's unconditional switching law. |
| (50) retention criterion | Correct as a sufficient condition. The engine evaluates the sharper `c`-optimized form. |
| (51)–(52) write gate or force cap | Separate model variants; deliberately **not** implemented here. |

## 7. Open questions and limitations that matter for tasks

1. **The engine is model B or C, not A.**
   - B is deterministic under fixed inputs.
   - C is random across observation records, and its switching law is not derived here.
   - A retention probability for model A needs model A itself (the reference path class), or a proved link between A and the controller.
   - The physical choice between A and B/C is the Q1/Q2 question of mediated-relations §3.4.
2. **Stability of the centered wells in B is conditional.** Check the §2.4 criterion, or the Jacobian, at the operating `(D, H)`. A strongly rotating `H` with large noise can destabilize them.
3. **Certificates need a declared field law at the interval start.** In practice that means a declared re-preparation, or an interval that starts from a preparation the model fixes exactly. Read protocols with probes are not certified. Carrying exponential moments through displacements, a smaller `c` after each probe, is the next step.
4. **The certificates are conservative and informative only at weak noise.** Roughly `κL/d ≳ r_D + log(κ𝒯/p)`. Here `q ≤ 0.04` is informative over horizon 20, and `q = 0.3` is not. Sharper rates need a Freidlin–Wentzell action for the coupled `(α, z)` system.
5. **One pair.** Integrability of a multi-pair state-dependent reference is open.
6. **Model C switching laws** need the observation operators, the sensor noise and the feedback law. None are derived here.
