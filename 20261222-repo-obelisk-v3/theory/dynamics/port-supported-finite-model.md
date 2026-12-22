---
title: Port-Supported Boundary Residuals and Port-Block Finite-Model Comparison
status: conditional-result
layer: dynamics
sources:
  - lab/native_finite_model_certificate/run_port_block_62_to_60.py
  - lab/native_finite_model_certificate/run_paired_witness_62_to_60.py
  - lab/native_finite_model_certificate/run_port_energy_forecast.py
  - lab/native_finite_model_certificate/run_projected_port_mean_forecast.py
  - lab/native_finite_model_certificate/run_port_mean_forecast.py
  - lab/native_finite_model_certificate/run_native_verification.py
  - lab/native_finite_model_certificate/results.json
  - lab/native_finite_model_certificate/port_mean_forecast_results.json
  - engine/coherent_bridge/certified_finite_model.py
  - researchpass/integrated_finite_model/certificate_breakthrough_case1_analysis/prefix/OBSERVATION_BLOCK_DERIVATION.md
breaks_ceilings: []
---

# Port-Supported Boundary Residuals and Port-Block Finite-Model Comparison

**Plain words.** On the composed even-ambient native chart the omitted complement couples into the retained span only through the ports. Port Kalman updates therefore see only the port block of the retained error. The accepted rank-62 chart has a public mean budget of about `1.5e-6`. The paired-witness proof in §7 also certifies the rank-60 chart. Both budgets are relative to a fixed coarse 96-dimensional model (resolution `(3, 6)`, window `40`), whose own measured window error on the certified trajectory is about `4.6e-3`; see the scope note in §4.

## 1. Port-supported boundary

Let `W` be the retained basis, `U` an orthonormal complement, `V` the ports with `range(V) ⊆ range(W)`, `V_r = WᵀV`, and `B = Uᵀ J W`.

**Definition.** The boundary is *port-supported* when `B(I − V_r V_rᵀ) = 0` up to a proved residual.

On the composed `N = 62 → r = 60` chart with `V_r = [I_d; 0]`,

```
‖B(:, d:)‖_F ≤ 2×10⁻¹⁴,     β₂ = ‖B‖₂ = ‖B V_r‖₂.
```

Proved in `lab/native_finite_model_certificate/run_port_block_62_to_60.py` (`prove_port_supported_boundary`) by outward AI. Every mode drop tested kept `‖B_off‖ ~ 1e-14`: this is a property of the even chart with ports first, not of one energy index.

## 2. Port-mean observation jump

Retained mean error `e = V_r e_port + e_off` with `V_rᵀ e_off = 0`. Ideal update:

```
e⁺ = (I − K₁ H) e + (K₁ − K̃) ν̃,     K₁ − K̃ = A E Hᵀ S⁻¹,     H = C V_rᵀ.
```

Port readout collapses to

```
e_port⁺ = (I_d − V_rᵀ K₁ C) e_port + (I_d − V_rᵀ K̃ C) E_π Cᵀ S⁻¹ ν̃,
```

with `E_π := V_rᵀ E V_r`. Off-port mean never enters. Directional `‖Hᵀ S_r⁻¹ ν‖` plus the frozen `S`-vs-`S_r` remainder replace `μ h ‖ν‖` (native spectral jump).

## 3. Skew transfer into the port covariance

Partition the retained drift `F` and symmetric covariance error `E` into port (`p`) and off-port (`o`) blocks. With `E_π = E_pp`, the retained drift contributes

```
(F E + E Fᵀ)_pp = F_pp E_π + E_π F_ppᵀ + F_po E_op + E_po F_poᵀ.
```

The last two terms are transposes. They contribute `4⟨E_π, F_po E_op⟩_F` to the derivative of the squared port norm, even when `F_op = −F_poᵀ`. For any singular pair `F_po v = σu` with `σ > 0`, take `E = [u; v][u; v]ᵀ` and zero omitted cross covariance `X`. The contribution is `4σ > 0`. Thus port support restricts the **direct omitted forcing** to `X_p`, while retained off-port covariance can still feed the ports through `E_op`.

For the **whole retained block**, a skew generator `J` gives `⟨E, JE − EJ⟩_F = 0`. Its orthogonal flow also preserves the spectral norm. The implemented comparison bounds the whole block and uses `‖E_π‖₂ ≤ ‖E‖₂ ≤ s₁₁` at observations. At the first observation its charge is about `4.5e-4`, versus a trajectory value of `7.39e-5` for `‖E_π‖₂`. Replacing `‖X‖` by `‖X_p‖` in this comparison requires a separate estimate of retained transfer.

## 4. What is certified and what is operable

| Object | Status | Public port-mean budget |
|---|---|---|
| `N = 96 → r = 62` reflection-even | `CERTIFIED_FINITE_MODEL` | `≤ 1.483×10⁻⁶` |
| Composed `62 → 60` (spectral + directional jump) | refused at `1e-3` | cert `~2.3×10⁻³`; **true** `4.64×10⁻⁴` |
| Paired `62 → 60` | `CERTIFIED_FINITE_MODEL` | `≤ 4.667×10⁻⁴` |
| Triangle `96 → 60` | `CERTIFIED_FINITE_MODEL` | `≤ 4.695×10⁻⁴` |

**Scope: these are bounds against a coarse fixed model.** Every bound in this table, and the `96→60` bounds of §7, is relative to one declared 96-real-dimensional finite model: the engine's apex realization at resolution `(3, 6)` with window `40` (`configuration_identity` in [`results.json`](../../lab/native_finite_model_certificate/results.json)). They are not bounds on the A-enabled native dynamics at a finer resolution. The certificate's own diagnostic (`underlying_resolved_space_error_separate` in the same file) measures this model on the certified trajectory against the unwindowed `(3, 6)` model and the `(5, 8)`/window-200 model. The window error is about `4.6×10⁻³` (`4.47×10⁻³` in `y0_pred`, `4.59×10⁻³` in the non-cell fraction), the resolution refinement `(3, 6) → (5, 8)` adds up to `4.63×10⁻³` in `y4_pred`, and the total distance is up to `5.68×10⁻³`. That is about 3,800× the `96→62` bound, about 12× the `96→60` bound, and above the `1e-3` public tolerance that `PublicErrorBudget.clears()` enforces. It is a measurement on one trajectory, not a proved bound, and no combined continuum guarantee is claimed. Under the accuracy rule of [`apex-reference-extension.md`](apex-reference-extension.md) §7 ("claims at a stated accuracy must use a window whose measured error meets it"), window 40 does not meet `1e-3` on this fixture. The certified numbers are therefore finite-model statements about this fixture.

**Operation.** The rank-62 chart remains the default. The engine also supports `operate_certified_native(rank=60)` on the certified schedule.

## 5. A covariance-only refinement cannot close the existing mean comparison

The port-only energy comparison fails at the transfer term in §3. Keeping that term and inserting cross covariances from the full trajectory gives a first-observation diagnostic of `1.662e-4` at both tested step sizes (0.005 and 0.0025). The direct omitted forcing contributes `1.339e-4` and retained transfer contributes `3.227e-5`. This clears the forecast target of `2.7e-4` with trajectory inputs that would themselves need certified enclosures.

One alternative keeps the whole retained block and subtracts the freely decaying isotropic omitted prior `c(t)I`, with `c(t) = 0.02 exp(−2γt)`. This keeps the cancellation in the cross source `B(P_r − cI)`. A floating-point forecast gives `s₁₁ = 1.863e-4` before the first observation and a mean budget of `8.842e-4` just after it. The forecast mean reaches `1.317e-3` **before** the second observation.

There is also a rigorous obstruction independent of that forecast. Let `r` and `o` denote the validator's retained and omitted mean radii. Start both at zero, discard the covariance, memory and numerical charges, use the identity at the first jump (its retained multiplier is at least one), and damp both coordinates at the faster rate `γ`. On each step retain only a lower bound `f` on the validator's omitted-mean source `max_k ‖B_c m_k‖₂`, from its first Bernstein control point. With `b = 0.58765 ≤ β₂`, the resulting positive comparison has the following stepwise lower bounds:

```
r_next ≥ (1 − γh) (r + bh o + bh² f/2)
o_next ≥ (1 − γh) (o + bh r + h f).
```

Indeed the off-diagonal exchange matrix has nonnegative entries, so retaining its constant and linear exponential terms underestimates both transport and forcing. The scalar factor `1 − γh` underestimates the damping exponential across each step. Rounding down after every update gives a retained radius of at least **0.0010742075031087** at `t = 1⁻`. The validator charges at least this radius to the public port mean. This lower bound applies to the **budget**. The trajectory's maximum port-mean error is `0.00046384`: the scalar comparison charges the magnitude of each boundary forcing and the entire retained radius, losing direction and the effect of port projection. Closing the triangle with these tolerances therefore requires a sharper mean comparison even if covariance were enclosed exactly. [Reproducible forecast and lower bounds](../../lab/native_finite_model_certificate/port_energy_forecast_results.json)

## 6. Signed mean forcing and projected jump uncertainty

An earlier vector-omit heuristic suggested a smaller continuous port-mean budget. It prescribed a radial direction for the retained-to-omitted disturbance, omitted the skew drift within the omitted plane, and carried the first post-observation radius directly to the second pre-observation state. Its reported radius is a heuristic. [Earlier forecast](../../lab/native_finite_model_certificate/port_mean_forecast_results.json)

For a signed continuous comparison, let `c` solve `c' = F(z_r)c + (J W − W J_r)m_r` in the even ambient chart. Here `F(z_r)` is the ambient drift with reduced memory, `m_r` is the reduced mean, and the common port embedding identifies the drive and constitutive matrix. Any chart or witness defect belongs in a separate residual radius. This equation keeps both the direction of the boundary forcing and the skew drift. At each observation apply the nominal ambient map `A = I − WK_rH` to `c`. The existing observation identity supplies a retained gain radius `g_r` and an omitted gain radius `g_o` around the updated center. If `Φ` propagates the nominal ambient drift from the first observation, their port contribution before the second is bounded by

```
g_r ‖Vᵀ Φ W‖₂ + g_o ‖Vᵀ Φ U‖₂.
```

After the second observation the same contributions use `Vᵀ A Φ`. The residual radius propagates with dissipativity and is fed by the memory mismatch. The memory comparison uses the resulting port-mean radius and the spectral covariance radius. The covariance comparison retains the centered omitted prior of §5.

At `t = 1⁻`, the forecast port-mean radius is **6.362e-4**. The center contributes `4.655e-4`, the projected uncertainty from the first gain contributes `1.618e-4`, and the memory remainder contributes `8.97e-6`. The second observation then charges **4.448e-4** in retained gain uncertainty, driven by `s₁₁ ‖Hᵀ S_r⁻¹ ν‖₂` with `s₁₁ = 1.503e-4` and directional factor `2.9373`. Only **3.646e-4** remains for that charge after the other post-observation terms and the parent budget. Holding those terms fixed, break-even requires `s₁₁ ≤ 1.232e-4` in this comparison.

The sampled public `96→60` triangle forecasts are `1.080e-3` for mean, `1.89e-4` for covariance, `4.34e-4` for writes, and `1.70e-4` for memory. The forecast uses the same observations as the `96→62` certificate, midpoint coefficient freezing at two resolutions, and zero numerical sources. The gate refuses at the second mean update, so the full validation run was skipped. [Projected forecast and input observations](../../lab/native_finite_model_certificate/projected_port_mean_forecast_results.json)


## 7. Signed Bernstein differences between certified witnesses

The forecast in §6 spends a separate radius on the covariance gain at the second observation. The paired comparison integrates each finite chart on the declared schedule and retains the signed difference of the two polynomial proposals. At each observation both charts use the same input values. Each posterior is enclosed by validating its own Kalman jump, with the exact-arithmetic observation formulas and numerical endpoint residual from the native checker.

On each continuous step the port-mean and port-covariance differences are cubic Bernstein polynomials. The maximum norm of their difference controls bounds the full step by convexity. The write difference is formed before taking its interval hull using
`(m₆₂ − m₆₀)ᵀ Q (m₆₂ + m₆₀) + tr(Q(P₆₂ − P₆₀))`, with both means and covariances in port coordinates. The checker includes the left and right observation limits separately. This retains the cancellation between signed covariance and mean contributions to the posterior.

For each public observable, let `D` bound the difference of the two proposals. The exact `62→60` reduction is bounded by `D + ε₆₂ + ε₆₀`, where `εᵢ` is the full-horizon numerical enclosure for the proposal on its identity chart. The `96→62` leg uses the certified parent bound plus `ε₆₂` to pass from the parent proposal to the exact rank-62 model. The parent proof is replayed against the same rank-62 proposal and the accepted artifact is retained. The conditional KL estimate is recomputed from the composed pre-observation mean and covariance gaps and the observation-noise lower bound. Resolved-space error is separate.

The Bernstein gap forecast opens full validation with a composed mean budget of `4.70e-4`. The second observation's proposal mean differences are `4.562e-4` before the update and `4.638e-4` after it. [Paired computation and bounds](../../lab/native_finite_model_certificate/paired_witness_62_to_60_results.json)

The independent identity-chart checks and the parent replay passed all 200 steps and both resets. The certified `96→60` port-mean bounds at the second observation are `4.6051e-4` before the update and `4.6830e-4` after it. Multiplying the port covariance gap by the fixed candidate innovation direction costs at most `2.094e-5` there, including both covariance integration radii. The maximum composed mean bound over the whole horizon is `4.695e-4` (relative to the fixed `(3, 6)`/window-40 model; see the scope note in §4). Covariance, write and memory bounds are `9.044e-5`, `2.032e-5` and `5.557e-6`, respectively. The composed conditional KL sum is bounded by `3.064e-6`.

The lab runner forecasts by default. Use `--validate` to validate the two identity charts, `--replay-parent /path/to/replay.json` for a separately saved parent replay, and `--compose-parent /path/to/replay.json` to check witness fingerprints and assemble the certificate. [Paired verifier](../../lab/native_finite_model_certificate/run_paired_witness_62_to_60.py)
