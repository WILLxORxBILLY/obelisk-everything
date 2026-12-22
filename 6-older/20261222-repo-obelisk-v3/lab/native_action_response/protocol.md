# Native action-response learning: protocol (revision 3, frozen before the pilot)

> **BLOCKED (pilot runner dead).** `run.py` now exits immediately with an explanation. The pilot loads its independent simulator (`build_hierarchical_network`, `_sep_cmaes`) from the oscillator-network benchmark, which is quarantined as INVALID under `lab/_invalid/`; quarantined code is not to be imported or repointed. It must be rebuilt on a valid `ObeliskSystem` arm (with the simulator re-implemented outside the quarantine) before any reuse. The saved `results.json` and `results_smoke.json` are a record of the unsealed pilot only. The manifest carries no ceiling claim.
>
> **"Frozen" is not accurate.** This protocol was called frozen before the pilot, but it was amended afterwards and none of that is sealed. Amendment 1 (§6) calibrated the success threshold on seeds 0 and 1, which are also pilot seeds, so the pilot's success rates are not out-of-sample with respect to that choice. The later `[R-037]` banner and the quarantine edits (including the path change in this protocol's links) were made after the pilot and are likewise unsealed. There is no `seal.sha256` for this folder.

> **Invalidated by `[R-037]` (2026-11-22), pending revision.** The L2 row declares a known gate `α_{j,k}` (commanded channel on, every other cell off) and applies it in the write `δa = α u g S e_j` outside `ObeliskSystem`. Under `[R-037]` activation is read from the state, `I_i = Tr(R E_i)`; the command may say where the action is applied, not which cells are activated. The pilot results in `results.json` predate this ruling.

Follow-up to [`../_invalid/native_boundary_observer/`](../_invalid/native_boundary_observer/README.md) (INVALID), a component benchmark that is not sufficient to validate the full model. That run had no write actions, and its probe schedule was fixed before any reading arrived. Here the effect of an action is unknown. The learner has to act, see the consequence, update its model of that action, and choose its next action from the result.

Revision 3 records Will's decisions on the two open questions of revision 2, made by pasting ChatGPT's answers. It also fixes the construction details those answers raised. It is frozen before any pilot result is seen.

## 0. Canon checklist (what is in the loop, and how)

| Canon element | How it enters |
|---|---|
| Fixed reference A, apex (`[R-001]`) | A is the fixed operative reference under which the space is compiled: the declared oscillator network, its actuator and sensor channels, and its declared expression catalog (§1). The apex designates A. It is a fixed assignment, not an operation, so nothing needs to sample it. A conditions what is compiled: the admissible cells, the catalog's channels, and the validity rules (L1 and the reading categories). **The rest target is the agent's objective inside A, not A** (`fields_and_state 4.6`). |
| Two fields | Exterior: the 12 placed cells, carrying the native amplitude `a`. Interior: the field `x(q) = Σ_j F_j(q) a_j`, read at each oscillator's interior location `q_i = Φ(P_i)`, the inner end of its own cell's axle. The decoder in §2 is built from these reads. |
| Paired bridge, joint state, informative phase | The main arm's forecaster is the bridge with declared attenuation: `da/dτ = (−γ − iωS) a`, `S = √G`. The mean amplitude is propagated by `ObeliskSystem.evolve`. Position is decoded from `Im a`, so phase carries the physical state. Pairing leakage of the joint state is logged. |
| `[R-025]` persistent re-emission | Evidence about actuator effectiveness is held at the actuator cells as retained sufficient statistics, in `engine/constraint_field/field.py` `GaussianField`. Its footprint operator `B_g` satisfies `B_gᵀ B_g = G`. After each new piece of evidence, the field relaxes (`relax_local`, RK4) and the gain belief is read back as `B_gᵀ x`. Relaxing re-emits stored evidence. It never counts as a new observation, and it acts only on the belief, never on the external system. |
| L1 | `L1 = 1` while the compiled reference is operative. A dead actuator does **not** make A inoperative. It can make a target harder to reach, and that is scored as an outcome. |
| L2 activation (`[R-026]`) | The gate `α_{j,k}` is **known**: the commanded channel is engaged (`α = 1`) and every other cell is unactivated (`α = 0`) and writes nothing. It is kept separate from the **inferred** signed effectiveness `g_j`. The write is `δa = α_{j,k} u_k g_j S e_j`. |
| L3 | Departure and scale span of the placed cells, reported only. |
| Two-setpoint cells, including wide-span | Smooth two-anchor profiles. Placement may choose wide-span cells. |
| Populated expression catalog | Declared before learning (§1). The admissible grid supplies the candidate locations. Placement then chooses which ones represent the catalog's entries. |
| Learned placement (`[R-027]`) | `(a_i, b_i, θ_i)` per oscillator, plus `ω, γ` and the process noise, fit on training episodes only. Frozen before testing. |
| Not a residual on a non-Obelisk model | The main arm's forecast, decoder, action response and gain-belief coupling all come from the construction. |

## 1. The populated expression catalog (declared before learning)

| Entry | Operational meaning | Native mapping |
|---|---|---|
| Actuator channel `j` (12) | One velocity impulse `u ∈ [−1.5, 1.5]` on oscillator `j` | A cast through cell `j`: `δa = α_{j,k} u g_j S e_j` |
| Sensor channel `i` (12) | Noisy position reading of oscillator `i` (σ = 0.08). 6 random channels are live per step | The likelihood row `C_i T`, from the decoder (§2) |
| Effectiveness hypotheses for each actuator | Normal (`g ≈ 1`), weak, reversed (`g < 0`), dead (`g = 0`) | Gaussian prior on `δg_j = g_j − 1` with sd 0.6, held in the R-025 gain field. Reversed and dead fall outside it: a declared misspecification |
| Prediction query | Every oscillator's position and velocity, one step ahead | The decoded forecast |
| Relationship | Actuators whose cells' footprints overlap share evidence | The gain field's coupling `B_gᵀ B_g = G` |

Each entry is a specified possibility with a prior, whether or not it has been observed. Evidence status (which actuators have actually been exercised) is tracked separately. The run reports the rank and conditioning of the 12 selected modes: the decoder `E` and `G`.

## 2. The native physical interface (derived)

Let `E_ij = F_j(q_i)` be the orthonormal interior basis evaluated at the oscillators' locations. Write `a = r + i s` (real and imaginary parts).

- **Decoder:** `p = −(1/ω) E S⁻¹ s`, `v = E r − γ p`.
- **Induced law:** differentiating gives `dp/dτ = v` and `dv/dτ = −2γ v − (γ² I + ω² E G E⁻¹) p`. Checked symbolically and numerically.
- **Action quadrature:** a real cast `δa = c S e_j` gives `δp = 0` and `δv = c E S e_j`, a velocity impulse whose direction is the sampled footprint.
- **Restrictions (declared):**
  - attenuation `γ` is uniform, so this is a restricted damped-oscillator family;
  - the native stiffness `E G E⁻¹` need not be symmetric;
  - `γ = 0` is the closed unitary bridge, and the bare bridge cannot reproduce damping.
- **Response Gram:** the sampled response Gram `Dᵀ D` with `D = E S` is reported. It is not `G`.

**The sensor law is physical.** It is `y = C_phys x + ε`, and it is the likelihood for every arm. Reconstructed native returns are predictions, not extra measurements.

**Three separate operations.**
- **Read:** the physical sensor likelihood.
- **Belief update:** the state Kalman correction, plus the gain field's evidence update and relaxation.
- **Physical write:** a cast through the commanded cell only.

## 3. External system (held fixed)

- **Network:** `build_hierarchical_network` from [`../_invalid/oscillator_network_benchmark/run.py`](../_invalid/oscillator_network_benchmark/run.py) (INVALID), tiered variant. The decoupled variant is deferred so the pilot fits one session. It is integrated by exact matrix exponential, step 0.45, and is independent of `G`.
- **Process noise:** sd 0.01.
- **Action ordering:** the impulse is applied **before** propagation, `x_{k+1} = Φ(x_k + u_k g_j e_{v,j}) + w_k`.
- **Training and validation episodes:** nominal gains (`g = 1`), random actions.
- **Test episodes:** hidden faults per episode:
  - 3 weak actuators, `g ~ U(0.3, 0.6)`;
  - 1 reversed, `g = −1`;
  - 1 dead, `g = 0`;
  - the rest `U(0.9, 1.1)`.
- **Episode:** initial state `~ N(0, 0.65²)`, step cap 25.
- **Success:** **true** energy `|x_true|² < 0.5`. Success is scored on the simulator state, for every arm alike.

## 4. Arms

**Shared machinery.** Every arm uses the same estimator: a state Kalman filter on the arm's forecast model, with gain uncertainty inflating the covariance at each action. Gain evidence from each step's innovation goes to a gain field, which relaxes, and the result is read back.

**Shared controller.** A one-step lookahead on expected energy `|m′|² + tr(P′)`, plus action cost `0.02|u|`, minus `β` times the expected gain information. `β ∈ {0, 0.2, 1}` is tuned per arm on validation episodes.

| Arm | Forecaster | Response directions | Gain-field coupling |
|---|---|---|---|
| `NF` (main) | native (§2) | native footprints `E S e_j` | `G` (R-025) |
| `NT` | native | learned template per actuator, frozen | independent |
| `OF` | ordinary learned second-order model (`K` symmetric, `C` diagonal) | `NF`'s footprints, frozen | `G` |
| `OT` | ordinary | learned template, frozen | independent |
| `TL` reference | true `Φ` | true local (correct family) | independent |
| `TF` component | true `Φ` | `NF`'s footprints | `G` |
| `KG` reference | true `Φ` | true local | true gains, no learning |
| `NA` | — | no action | — |

**Controls on `NF`.**
- `NF_frozen`: gain learning off, state tracking on.
- `NF_indep`: gain field uncoupled (`B_g = I`), which ablates the R-025 coupling.
- `NF_misaligned`: the oscillator-to-cell correspondence is permuted after training.
- **Adaptation check:** live actions vs actions with all readings zeroed.
- **Must tie:** reordering the cells inside the construction leaves the physical model unchanged.

**Fitting.** All forecasters are fit on the same training episodes by one-step prediction negative log-likelihood under the Kalman filter.
- The native forecaster is fit by separable CMA-ES (39 parameters, 300 evaluations).
- The ordinary forecaster is fit by L-BFGS (90 parameters, finite differences).
- Templates are fit by L-BFGS given the frozen forecaster.

Evaluation counts and wall time are reported, so the fits' resources are visible.

## 5. Metrics and reading (declared)

- **Per test episode:**
  - success by the cap;
  - steps to success;
  - true final energy;
  - action cost;
  - expected vs true energy;
  - one-step position prediction RMSE;
  - gain error on exercised actuators.
- **Pilot design:** 5 network seeds × N_train ∈ {25, 100}, 20 validation and 60 test episodes per seed. Paired per-episode comparisons on the same episodes.
- **Worth pursuing:** `NF` beats `NT`, `OF`, `OT` and `NF_misaligned` on success rate (ties broken by mean steps) in at least 4 of 5 seeds at some N_train.
- **Negative:** `NF` loses to `NT` or `OT`. That is expected in this locality world, where templates can learn the true local responses.
- Every outcome is reported, including negative and inconclusive ones.

## 6. Amendments (recorded before the pilot ran)

1. **Success threshold.** Under the frozen threshold (true energy below 0.5), even `KG` succeeded in 0 of 6 smoke episodes. With one impulse per step on a 24-dimensional state, 25 steps cannot reach an absolute 0.5. The threshold was recalibrated on the reference arms only (`KG`, `TL`, `NA`), before any comparison between learning arms. Success is now **true energy below 25% of the episode's own initial energy by step 25**. On 30 calibration episodes per seed (seeds 0 and 1), success rates were 63% and 80% for `KG`, 50% and 37% for `TL`, and 0% for `NA`.
2. **R-025 relaxation.** The gain field's loop `dx/dτ = −λx + B e` is linear, so the pilot uses its exact flow (`GaussianField.exact`) for the same duration. The cell-by-cell RK4 loop (`relax_local`) is run on the first 20 evidence events and compared with that flow: they agree to `8e-14` in the smoke run. This is a speed change only; the dynamics are the same.
3. **Engine audit.** `ObeliskSystem.construction_audit()` flags two items as missing, both by design:
   - **No exterior read at cell sites.** The sensor law is physical (Will's decision, revision 3 §2).
   - **No reciprocal-observer or instrument update.** The belief update is the state Kalman filter plus the R-025 gain field, following the earlier component result. The audit is reported unedited.
