---
title: Pre-Benchmark Engineering Spec (Process Noise and R-026, the iJ Residual, End-to-End Placement, Refinement Invariance, Domain Criteria)
status: candidate-model
layer: dynamics
sources:
  - Will, 2026-11-22 (pre-benchmark research brief: the four blockers)
  - engine/coherent_bridge/obelisk_system.py (at 975fbb0)
  - engine/coherent_bridge/constitutive_memory.py
  - engine/coherent_bridge/smooth_profiles.py, roughness.py, code_interface.py
  - engine/learned_map/placement.py, relation_cells.py, learned_map.py
  - theory/dynamics/coherent-mixture-field-architecture.md
  - theory/DEAD_ENDS.md
  - lab/intel_sensor_outage/README.md
  - Van Loan 1978 (integrals of matrix exponentials); Gorini–Kossakowski–Sudarshan–Lindblad (GKSL) generators
breaks_ceilings: []
---

# Pre-Benchmark Engineering Spec

**Plain words.** Four things stand between `ObeliskSystem` and a fair real-data test. Here is what each one needs.

1. **Process noise.** The noise should be a declared source: it enters where something is already active, or where the domain declares that it drives the system. Isotropic noise switches on every dark port at once. R-026's instantaneous silence still holds, but every port is then active by fiat (corrected in §7).
2. **The residual in `H`.** Restricting it to `iJ` stops it cancelling `L`. Phase routing then comes from `L` alone. Two facts were not expected: the sign of `f(L)` cannot be identified from real readings, and the cone and cylinder spectral algebras nearly coincide in two directions.
3. **Placement.** `placement.py` fits `y` by ridge regression and then applies hand-written depth formulas, so it has to be replaced. The replacement is a smooth map into the open admissible set, scored only by the NLL of the native readings. It needs a log-det barrier, gradients through Sylvester solves rather than `eigh`, and a floor on the departure `d`.
4. **Refinement.** The predicted NLL is unchanged under refinement only if every object is a fixed field object compressed onto the span. Four engine defaults break this: `L/median`, `q·Π`, `cell_port`, and the uniform `refine_cells` weights.

On the domain question, neither ready candidate meets every criterion. The reasons are in §5.

**Proof status.** Every claim below is either a hand proof (marked ∎) or a floating-point check. The checks were run in two scratch scripts against the engine at `975fbb0`, at quadrature orders `(16, 12, 32)`. Nothing here is Lean-checked or canon. §7 records corrections from an independent review and the engine changes made since; where §7 corrects an earlier section, §7 governs.

---

## 1. Process noise `Q_proc` in `evolve()`

### 1.1 The failure today

`evolve` maps `P ← e^{−2γu} U_r P U_rᵀ`, and `passive_port_observe` only conditions and contracts. Two consequences follow:

- **Blind.** At a read port the gain decays slowly with the number of reads (it is not a clean `1/t`: the quoted values below are not proportional to `1/t`). On a 7-cell ring with 2 ports read every step, the excess predictive variance at a read port was 0.083, 2.4e-3, 1.0e-3 and 6.6e-4 after 1, 10, 200 and 400 steps. These values are from a scratch run that is not in the repo and could not be re-run here.
- **Silent.** With `γ > 0` and no writes, `η → 0`. After 400 steps of `u = 0.1, γ = 0.1`, `η = 3.4e-4`. Every port then goes dark, and by the silence theorem no reading can bring activity back. Under passive ports, data can move the mean only in proportion to `P`. Activity can enter only through `coherent_write`.

### 1.2 The exact Gaussian / GKSL update

Let `𝒢 = γΠ + iH` on `supp(G)`, `A_r = real_rep(−𝒢)`, `Φ = e^{−u𝒢}`, and let `N ⪰ 0` be the complex covariance rate of a circular random displacement. Then

`m ← Φ m`,  `P ← Φ_r P Φ_rᵀ + Q_d`,  `Q_d = ∫₀^u e^{A_r s} Q_r e^{A_rᵀ s} ds`,  `Q_r = Π_r real_rep(N) Π_r`.

`Q_d` is computed exactly by Van Loan's block exponential. A general Gaussian displacement noise may be non-circular. Then `Q_r` is any real PSD `2n × 2n` matrix on the real image of `supp(G)`.

- **Validity.** The P-function of a coherent mixture under random displacements diffuses: `∂_t p = Σ N_jk ∂²p / ∂α_j ∂ᾱ_k`. This is the GKSL generator `Σ_jk N_jk (𝒟_jk[a] + 𝒟_jk[a†])`, whose Kossakowski matrix is PSD exactly when `N ⪰ 0`. The single-mode check gives `d⟨a⟩ = 0` and `d⟨a†a⟩ = N`. Loss is `2γ 𝒟[a]`.
- **Vacuum floor.** `Q_d ⪰ 0` because it is an integral of PSD terms. So `P ⪰ 0`, and `V_phys = I/2 + P ≥ I/2` is kept. ∎

### 1.3 Which ports a noise term activates

A port `b` is dark iff `bᴴRb = 0`. Since `R ⪰ 0`, that is iff `b ∈ ker R`. R-026 is instantaneous: a port that is dark now neither updates nor disturbs at this reading, whatever the noise model. Noise that later activates a port is legitimate when it is a declared physical source. It is not legitimate when it was inserted only to keep the filter responsive (§7.1).

**Isotropic noise activates every port at once.** After `P += real_rep(qΠ)`, every port has `I_e = (1 − ζ) q > 0`.

- Check: `q = 0.05` on a port that was exactly dark (intensity −8e-18). The next read moved the mean by `2.1e-2` and `P` by `5.0e-2`.
- Its **equal-time** steady state ignores `H`. With `A_r = real_rep(−γΠ − iH)`, the Lyapunov steady state is exactly `P* = (q/2γ) I` for every `H` (residual `6e-16`, two different `H`). With `L`-coloured noise, `P*` depends on `H` (difference `4.6e-2`). This does not erase the geometry: the lagged covariance `e^{−(γ + iH)τ} C_∞` still carries `H` (§7.1).

**Proposition 1.1 (support).** Noise leaves every currently dark port dark through this step iff `ker R ⊆ ker N`, which is the same as `range N ⊆ range R`. The general form is then `N = R^{1/2} M R^{1/2}` with `M ⪰ 0`.

- The bound `bᴴNb ≤ ‖M‖ bᴴRb` makes this continuous: a port with intensity `ε` receives noise of order `ε`.
- In quadrature form, `real_rep(N)` kills `ξ(v)` and `ξ(iv)` for every `v ∈ ker N`. That is exactly the condition the engine's silence proof needs. ∎

**Theorem 1.2 (no state-independent fix).** Consider a state-independent passive noise of the random-linear kind, `α ↦ Kα` with `K` a random contraction. It preserves `ker R` for every state iff `K = g Π` almost surely, where `g` is a random complex scalar with `|g| ≤ 1`. So it is global loss composed with global phase diffusion.

*Proof.* Take `R = v vᴴ`. Then `E[K vvᴴ Kᴴ]` has range in `span{v}` iff `Kv ∈ span{v}` almost surely. Requiring this for a dense countable set of `v` and using continuity forces `K` to be scalar almost surely. Passivity gives `|g| ≤ 1`. ∎

Check: a non-scalar `K` sends `4.7e-3` of `vvᴴ` outside `span{v}`.

### 1.4 Three admissible forms, ranked

1. **Drive-supported noise (recommended).** `N = B_in M B_inᴴ`. The columns of `B_in` are the native ports of the cells the domain declares that the environment or actuators act through, and `M ⪰ 0`.
   - It is the unknown part of a declared drive, so it is state-independent and a GKSL channel. With `γ > 0` the Lyapunov equation has a finite steady state.
   - It is refinement-invariant (§4), because the field operator `Σ q_e φ_e φ_eᴴ` is trace-class and fixed.
   - It never activates a port that neither the state nor a declared drive reaches. Coherent transport by `H` then moves that activity, as R-037 allows.
   - Caveat: if every cell is declared driven, `range N` is all of `supp(G)` and R-026 never binds. It is not violated, but it is not tested either. The Intel run's finding 6 is this case.
   - The member with every cell driven at its region mass, `M = q diag(w)`, is `N = Σ_j q w_j b_j b_jᴴ = q S S = qG` (native synthesis `dα = √q √G dβ`). Its trace is `q Σ_j w_j`, set by the declared exterior measure and not by the cell count, and its field covariance `q Σ_j w_j φ_j φ_jᴴ` is a quadrature of a fixed trace-class operator (§7.1).
2. **Global phase diffusion.** GKSL `κ 𝒟[N̂]`, with `σ² = κu`, `k = e^{−σ²/2}`, applied as an exact moment map. Re-projecting onto the Gaussian family is the declared approximation (assumed-density filtering), because a phase-diffused coherent state is not Gaussian.

   `m' = k m`,  `C' = C + (1 − k²) m mᴴ`,  `Z' = e^{−2σ²}(Z + m mᵀ) − k² m mᵀ`

   - It keeps `R` exactly (`‖R' − R‖ = 8e-15`), so `η` and every port intensity are unchanged (`max |ΔI_e| = 3e-15`).
   - `P'` is PSD (`min eig −5e-16`). A Monte Carlo with 2e5 samples matches the first two moments to `1.3e-3`.
   - It restores gain only along the mean ring: excess predictive variance `2.3e-2` along `m`, `0` orthogonal to it.
   - Physically, it is drift of the homodyne phase reference.
3. **Activity-supported noise `N = q R^{1/2} g(L) R^{1/2}`.** Use it only as a declared assumed-density-filtering heuristic. It is not a linear channel, because it depends on the state. Two failure modes:
   - **Neutral stability.** The covariance dynamics are homogeneous of degree 1 in `R`, so there is no isolated nonzero fixed point. `η` grows or decays like `exp((q ḡ − 2γ)t)` with `ḡ ∈ [g_min, g_max]`. The noise collapses as the mean passes through zero, which is exactly when tracking is needed.
   - **Numerical leak.** Computing `R^{1/2}` with `eigh` leaks about `√ε`: a dark-port read moved the state by `1.2e-10` (with the `5e-2` noise of the `1.3` check). The product form `q R g R / η` keeps `range ⊆ range R` and gave `2.6e-15`.

---

## 2. Restricting the residual to `E = iJ`, `J` real antisymmetric

Write `S̃ = f_c(L)` (real symmetric, since `G`, `A`, `L` are real) and `J̃ = Π J Π`.

**Proposition 2.1.**
- (a) `(iJ)ᴴ = −iJᵀ = iJ`, so `H = S̃ + iJ̃` is Hermitian, with `Re H = f_c(L)` and `Im H = J̃` exactly. Check: residuals `0` and `1e-14`.
- (b) `pairing_generator` holds for every Hermitian `H` on `supp(G)`, so `K_H W = W H` still holds. Check: `2.4e-14`.
- (c) `real_rep(−iuH) = u [[J̃, S̃], [−S̃, J̃]]`. The coupling between the real and imaginary quadratures is generated by `S̃` alone, so `H = iJ` gives the real orthogonal flow `e^{uJ̃}`. Check: off-diagonal blocks of `U_r` exactly `0`.
- So routing from real readings into phase comes only from `f(L)`. With an anisotropic real circular prior, real-port reads moved `Im m` as follows:

  | `H` | `‖P_wu‖` after evolve | change in `Im m` |
  |---|---|---|
  | `f(L) + iJ` | 0.196 | 9.0e-2 |
  | `f(L)` | 0.364 | 2.7e-1 |
  | `iJ` | 0 | 0 |

  `J` modulates the routing but cannot create it. ∎

**Theorem 2.2 (transplant).** For native cells, `G` (hence `S`, `Π`, `W` and the native ports) is identical on the cone and on its cylinder twin. Check: `‖ΔG‖ = 0`.

- **Unrestricted residual.** For any `H_cone` take `E_cyl = H_cone − f'(L_cyl)`. Then `H_cyl = H_cone`, and every prediction agrees for every data set: zero separation.
- **Residual `iJ`.** Equality needs `J' = J` and `f'(L_cyl) = f(L_cone)`. That requires `f(L_cone) ∈ alg(L_cone) ∩ alg(L_cyl)`, where `alg(X)` is the span of the spectral projectors of `X`. ∎
- **Check** (7 native piecewise-linear cells, a 5-ring plus 2):
  - The cosines of the principal angles between the two algebras are `1, 0.9994, 0.9964, 0.876, 0.059`. So the intersection is the scalars alone, and only a constant `f` transplants exactly.
  - Two directions are within `sin θ = 0.035` and `0.085` of each other. Separation through `f(L)` exists but is weakly conditioned there.
  - It is necessary, not sufficient: port observability still has to be checked (the Fisher rank of `c`).

**Proposition 2.3 (sign gauge).** Assume real ports, phase `ϑ = 0`, real drives, a real mean, and a real-circular prior. Then `(f, J) ↦ (−f, J)` is an exact symmetry of the likelihood.

*Proof.* Conjugate everything: `ᾱ` evolves under `e^{−iu(−H̄)}`, and `−H̄ = −f(L) + iJ`. A real `b` gives `Re(bᴴᾱ) = Re(bᴴα)`. The tap `T_e` is real, and `h = (b, 0)` is invariant under `diag(I, −I)`. ∎

Check: `Δ loglik = 0.0` for `f ↦ −f`, and `6.46` for `J ↦ −J`. So the global sign of `f` is a convention, as in the `fixed-sensor-symmetry-blindness` row of the dead-end registry, and `J` keeps its sign. Fix the sign of `f` by convention, for example `c₁ > 0`.

**Residual hazards.**
- A free dense `J` has `n(n−1)/2` parameters and implements an arbitrary orthogonal mixing of cells unrelated to geometry. It is a bypass risk, and it is not refinement-invariant.
- Build `J` from compressed field operators instead: `J_θ = S⁺ M_θ S⁺` with `(M_θ)_ij = √(w_i w_j) ⟨φ_i, ∂_θ φ_j⟩`. This is real antisymmetric by integration by parts in periodic `θ`, it generates the cone's azimuthal Killing flow, and it adds a few learned coefficients.
- A polynomial `f` of degree at least `n − 1` spans all of `alg(L)`. Use low degree or a bounded spectral function (§4).

---

## 3. End-to-end placement (R-001, R-027)

### 3.1 Audit of `placement.py` and `learned_map.py`

1. `fit_linear_cone_map` ridge-regresses the training targets `y` on the features. That is a dense `X @ W` fit to `y` outside Obelisk's loss: a bypass, and it puts the target into the geometry through a non-Obelisk model.
2. `w_quad` is a permuted, sign-flipped copy of `w_depth`. It is neither learned nor orthogonal: `w = (1, 1, 0)` gives `w_quad = (1, 0, 1)` and a dot product of 1.
3. `d_apex = 0.02 + 0.96 tanh|u₁|` and `dep_frac = ½(1 + tanh(|u₂| − ½))` are hand-coded formulas, the registered dead end `hand-tuned-domain-coords`. `|·|` and `atan2` are not smooth at 0.
4. **The apex is a feature vector the analyst chooses.** R-001 says the model does not select A and A is not computed. And the pin does not pin: the pinned point maps to `D = 0.02`.
5. `learned_map.py` imports `surface_loop`, which is not in `engine/learned_map/`, so it cannot be imported here. It is also a development-stage stand-in: mask footprints, Gaussian rivals, CMA-ES, and no `ObeliskSystem`.

### 3.2 Parameterization (the open admissible set, by construction)

Per cell `i`, the unconstrained parameters are `(σ_i, τ_i, θ_i) ∈ ℝ³`. They are either free, or `g_φ(x_i)` from entity descriptors such as sensor coordinates. Then

`a_i = d_min + (a_max − d_min) sig(σ_i)`,  `b_i = (a_i − d_min) sig(τ_i)`,  `θ_i` used directly,

so that `0 < b_i < a_i − d_min < a_i < a_max = 1 − D_min < 1`. The profiles are periodic in `θ`, so no branch cut is needed.

The other parameters:
- the coefficients `c` of a bounded `f_c(L)` with `c₁ > 0`;
- the coefficients of `J` (§2);
- `γ = softplus`;
- the drive-noise `M = LLᵀ` (§1.4);
- per channel `e`: `ζ_e = sig`, `obs_var_e = softplus`, and a scalar calibration `y = s_e ŷ + c_e`.

Inputs enter only as `coherent_write(Σ_e κ_e u_{e,t} b_e)` through native ports, with scalar `κ_e`.

**Forbidden:**
- any path from `x` or raw inputs to `ŷ` or to `m` that skips cells, ports and `H`;
- any free `n × n` operator that is not compressed from the geometry;
- any formula for depth, or any feature-space apex.

**What A does.** A is fixed before fitting. It declares the channels, the drive ports, the catalog, and which readings are scored. It enters only by defining the loss.

### 3.3 The gradient path

`(σ, τ, θ) → φ_i` on a fixed quadrature (smooth, including wide-span cells) `→ G_raw, A_raw, M_θ → S = G^{1/2} → S⁻¹ → L, J_θ → H → Φ = expm(−u𝒢)` and `Q_d` (Van Loan) `→` Kalman, Joseph form and tap `→` NLL `Σ ½[log 2πs + ν²/s] + log s_e`.

For passive (optical) taps the vacuum floor gives `s ≥ ½ + obs_var > 0`, so `log s` and `1/s` are bounded on the whole parameter space of that mode. The classical nondestructive readout has no `½` floor: there `s = h P_cl hᵀ + obs_var` is positive only if `h P_cl hᵀ + obs_var > 0`, so positivity of the predictive variance (`S > 0`) must be required explicitly rather than inherited from a floor (the engine rejects `S = 0`; see §8).

### 3.4 Traps and the constraints that remove them

| Trap | Evidence | Constraint |
|---|---|---|
| Autodiff of `eigh` on symmetric layouts | 8-ring `G` has exactly degenerate pairs (gap `2.2e-16`); the `eigh` VJP factor `1/(λ_i − λ_j)` reaches `4.5e15` | Differentiate `S` by the Sylvester equation `S dS + dS S = dG` (conditioning `1/(√λ_i + √λ_j)`; relative error vs finite difference `3.6e-7`); polynomials or solves for `f(L)`; no `eigh` in the graph |
| Rank truncation (`tol`) makes `Π` jump | At `N = 48`, rank is `36/48` | Barrier `−μ log det G`; with `G` full rank, `Π = I` and truncation is inactive |
| Two cells coalescing in angle | `λ_min(G) ∝ Δθ²`: `2e-2` → `2e-4` → `2e-6` for `Δθ = 0.1, 0.01, 0.001`; `‖L‖` bounded (99.6), but by a first-order bound `∂L` grows like `λ_min^{-3/2}` | The same barrier; a `relation_cells`-style collision guard |
| Near the apex | 6-ring at `d = 0.2`: `κ(G)` = 1.4, 4.4, 30, 221, 603 at `a` = 0.5, 0.7, 0.85, 0.95, 0.99 (fixed widths lose angular distinguishability) | `a_max = 1 − D_min`, with `D_min` set from the `κ(G)` budget and the quadrature resolution |
| `d → 0` (R-008) | `G₁₂` = 0.807 at `d = 1e-6`, then exactly 0 at `d = 0`: the loss jumps | `d ≥ d_min` by construction; report cells pressing on `d_min` as **coalescence pressure** (the data want a silent cell to speak), a finding, not something to optimize through |
| `median_L` normalization | Not smooth (the median index switches); not invariant (§4) | Drop it; the scale lives in `c` |

---

## 4. Refinement invariance and its conditions

On R-004: "cell is a fixed place, the unit of space". So doubling `m` is invariant only when it splits places numerically. Adding new places changes the model by design.

**Setup.**
- `ℋ = L²(C, dV)` and `V_m = span{√w_j φ_j}`.
- `F_m` is an isometry: `F_mᴴ diag(w_q) F_m = Π`.
- A logical operator is admissible if it is a compression `X_m = F_mᴴ 𝒳 F_m` of a fixed field operator `𝒳`. A logical vector is admissible if it is `v_m = F_mᴴ ψ` for a fixed field function `ψ`.

**Theorem 4.1 (invariance).** Take a field model with generator `𝒢 = γ + i𝓗`, noise `𝒩`, ports `ψ_e`, initial mean `x₀` and initial covariance `𝒫₀`. Suppose `V_m` is invariant under `𝓗` and contains every `ψ_e` and the ranges of `𝒩`, `x₀` and `𝒫₀`. Then the Galerkin filter on `V_m` and on any `V_{m'} ⊇ V_m` give identical predictive laws, and so identical NLL.

*Proof.* In field terms the filter evolves `(x, 𝒫)`, and none of the data above leaves `V_m`. ∎

In general the NLL gap is controlled by `‖(I − Π_m)ψ_e‖`, `‖(I − Π_m)𝒩‖`, `‖(I − Π_m)𝓗Π_m‖ · u T`, and the quadrature error.

**Exact split** (duplicate each profile with `w/2`). `V_m` is unchanged.
- Rank `8 → 8`. The nonzero spectrum changes by `4e-16` for `G` and `1.5e-13` for `L`; `median_L` stays 51.07.
- The native port, as a field function, changes by `1.6e-15`.
- The Born cell probabilities split, `0.125 → 2 × 0.0625`. So `fire_cell`, `predict_categorical` and the activation `p_i` are per-place-count quantities. They are not invariant unless `q(y | i)` is shared across sub-places.

**Generic refinement** (ring `12 → 24 → 48`, `w = 2π/N`):
- The lowest Ritz values of `L` converge: 22.3621, then 22.3547, then 22.3547.
- `median_L` runs 67.6, 143.3, 276.2.
- The top of the `L` spectrum runs 143, 498, 2780.
- `κ(G)` on its support runs 25, then 6.5e4, then 1.8e9.

**One data stream.** It was generated by the invariant `N = 48` model: 40 steps, 3 ports, 120 readings. NLL at `N = 12, 24, 48`:

| Setup | NLL | Spread |
|---|---|---|
| Invariant: `m₀ = F_mᴴ W x₀`, `N = F_mᴴ W K W F_m` from a fixed kernel, raw `L`, native ports | 139.631 / 139.650 / 139.650 | **0.019** (quadrature and span) |
| Engine defaults: `Π·1`, `q·Π`, `L_norm`, `cell_port` | 152.0 / 153.3 / 155.5 | **3.51** |

Switching one default at a time into the invariant setup:

| Default switched in | Spread |
|---|---|
| `L/median` | 0.243 |
| `q·Π` | 0.322 |
| `cell_port` | 0.151 |
| `set_pure_state(Π·1)` | 0.010 here; it depends on the layout |

**The invariance conditions** (each one necessary):

- **(I1) Ports.** Use native ports of fixed places. A native port is the field function `φ_e`, because `F S e_j = Φ e_j` and `‖S e_j‖ = √w_j`. Otherwise use `b = F_mᴴ W ψ` without normalizing it. `_port_direction` renormalizes, which inflates a partly out-of-span port by `1/‖b‖`. Do not use whitened cell ports, which are Löwdin duals depending on every cell.
- **(I2) Noise.** `Q_proc` must be the compression of a trace-class `𝒩`; the drive-supported form of §1.4 is one. Do not use `q·Π`: its trace `q·rank` grew from 12 to 36 here.
- **(I3) Hamiltonian.** Use raw `L` with fixed physical coefficients, and `f` bounded on the spectrum. The top Ritz values diverge, and a polynomial with `deg ≥ 2` amplifies them. `J` must be compressed from a field operator. Do not use `L/median`.
- **(I4) Initial state.** `m₀ = F_mᴴ W x₀` from a physical field.
- **(I5) Weights.** `w_j = ν(E_j)`. The default uniform `new_weights` in `refine_cells` silently reweights a heterogeneous set, such as a ring plus sensor cells.
- **(I6) Quadrature and conditioning.** Fix the quadrature and make it fine enough. Treat refinement as a verification, not as the training regime: at `κ ≈ 1e9`, `S⁺` amplifies quadrature error.

---

## 5. Domain selection criteria and the two candidates

**The central fact.** The upgraded `ObeliskSystem` is a structured linear-Gaussian state-space model: inference is exact Kalman (registry §2, item 2). A tuned linear-Gaussian baseline of matched dimension contains it as a special case. Obelisk can therefore win only on **parsimony and transfer**, not on capacity, unless the constitutive (nonlinear) layer is in the loop.

**Criteria.** Each is checkable on training data only, before sealing.

- **D1, non-stationary.** First-half and second-half lag covariances differ beyond bootstrap error. Otherwise static interpolation is near-optimal (the Intel Gate H0).
- **D2, coupled beyond a fixed metric.** Cross-channel Granger dependence remains after the best graph-Laplacian GP-Kalman fit. If the coupling is exactly a fixed distance graph, the GP-Kalman model is the right model.
- **D3, partial observation.** Outages or withheld channels exist, so the interior field has to infer them.
- **D4, not diagonal in frequency.** `‖[Ĉ(τ₁), Ĉ(τ₂)]‖ / ‖Ĉ‖²` exceeds a bootstrap null, and the lag-1 operator has complex eigenvalues. Otherwise `H` is unidentifiable, and only `γ` matters.
  - Metric: compute `Ĉ(τ)` on channels whitened by their training-set covariance (or in a declared metric). The commutator's vanishing is invariant under orthogonal or unitary changes of coordinates, but not under arbitrary rescaling of heterogeneous sensors.
  - It is a structural diagnostic, not an eligibility gate (§7.2).
- **D5, placement can transfer.** Entities have descriptors, so `g_φ(x)` can be scored on held-out entities, where parsimony can pay.
- **D6, activity sources are declared.** There is a drive-port set that does not cover every cell. Otherwise R-026 never binds (§1.4).
- **D7, a fresh blind split.** The test data have never been scored.

**Intel Berkeley lab, re-run on the upgraded engine.**

| Criterion | Verdict |
|---|---|
| D1 | Holds (diurnal cycle, HVAC). |
| D2 | Partly. Coupling is largely distance-driven, and GP-Kalman already reaches 0.883. |
| D3 | Holds. |
| D4 | Likely fails. A shared diurnal common mode dominates, the earlier `H = 0` arm forecast better, and the tuned rotation period was 38 h. |
| D5 | Holds (floor coordinates). |
| D6 | Fails unless drive ports are declared; HVAC zones are the candidate. |
| D7 | **Fails on the old split.** The 10 test days were already scored. Any re-run needs data that has never been scored, for example after 2004-03-18, though motes degrade late in the record. |

Value: a real engineering validation that the fixes in this note close the 0.6 °C gap. It is not decisive for the cone. Pre-register the expected outcome: a tie or a loss against GP-Kalman.

**Active delayed-consequence / constitutive-memory task (N1).**

| Criterion | Verdict |
|---|---|
| D1 | Holds by construction. |
| D2 | Holds (native pairs). |
| D3 | Holds. |
| D4 | Holds. |
| Linear-Gaussian ceiling | Broken. `K(z)` depends on the history, so the class goes beyond linear-Gaussian models. This is the only route in the repo that escapes it. |
| Real data | **Fails.** The data are synthetic. If they are generated by `ConstitutiveMemorySystem` itself, the test is circular. |
| Other gaps | `native_action_response` is invalidated by R-037. The moment closure E4 is a declared approximation. |

Value: the right structure, but not a real-data test.

**Verdict.** Neither candidate is a valid non-stand-in real-data test of the cone's distinctive dynamics yet.
- Intel is real but probably sits under the linear-Gaussian ceiling and fails D4. It is worth running only as engineering validation, on a fresh window.
- The constitutive task has the needed structure but no real data.

The criteria point to a real **actuated** domain with delayed, history-dependent spatial response. There D6 and the constitutive layer both bind.

---

## 6. Implementation checklist *(historical — superseded by §§7–8)*

*Historical note (2026-11-22): this checklist was written before the §7 review corrections and the `e42774e` / `925a6fc` / `15c8949` implementation passes. Items such as treating isotropic noise as a silence violation or treating D1–D7 as universal eligibility gates were superseded by §7; see §8 for current implementation status.*

**Process noise (§1)**
- [ ] Add `process_noise` to `evolve`: drive-supported `N = B_in M B_inᴴ`, `Q_d` by Van Loan, real PSD `Q_r` on `supp(G)`. Log the max of `bᴴ N b` at ports declared dark.
- [ ] Add `phase_diffuse(σ²)`, the exact moment map of §1.4, labelled as assumed-density filtering.
- [ ] Do not add `q·Π`. If it is ever used as a control, label it non-admissible (Proposition 1.1) and audit it as a silence violation.
- [ ] Tests:
  - a dark port stays exactly dark under drive-supported noise when it is not reachable;
  - isotropic noise breaks silence (pinned as a negative test);
  - `R` is invariant under phase diffusion;
  - `P ⪰ 0` and `V_phys ≥ I/2` along 1e3 steps;
  - the Lyapunov steady state matches a long run.

**Hamiltonian (§2)**
- [ ] `build_hamiltonian`: replace `residual` with `antisym` (real `J`) and `theta_flow` (coefficient of `J_θ = S⁺M_θS⁺`). Reject complex or symmetric residuals.
- [ ] Drop `median_L`; take raw `L` and bounded spectral `f`. Convention `c₁ > 0` (Proposition 2.3).
- [ ] Tests:
  - `Re H = f(L)`;
  - `H = iJ` keeps `P_uw = 0` and makes no change to `Im m`;
  - the `(f, J) ↦ (−f, J)` likelihood symmetry;
  - `K_H W = W H`;
  - principal angles of `alg(L_cone)` and `alg(L_cyl)` reported in `construction_audit`.

**Placement (§3)**
- [ ] Retire `fit_linear_cone_map` / `project_to_admissible_cell` for benchmarks: mark them legacy and do not count them as R-027 placement.
- [ ] Fix or move `learned_map.py` (the missing `surface_loop`).
- [ ] New differentiable path in JAX or PyTorch (float64): the sigmoid chart of §3.2, Sylvester square root, `−μ log det G` barrier, no `eigh` in the graph, expm Fréchet derivative, Van Loan noise.
- [ ] Telemetry:
  - `placement_source = "learned_nll"`;
  - coalescence pressure;
  - `λ_min(G)`;
  - a parameter census proving there is no dense bypass.

**Refinement (§4)**
- [ ] Add `field_port(ψ)` (unnormalized `F_mᴴWψ`, reporting `1 − ‖b‖²`) and `field_operator(K)` (compression).
- [ ] Make `refine_cells` require explicit region masses.
- [ ] Add a refinement gate to `construction_audit`: NLL spread across `m` and `2m` below a declared tolerance on a held-out stream (0.019 nats per 120 readings here).

**Benchmark gate (§5)**
- [ ] Before sealing: compute D1–D7 on training data only and record them in `manifest.json`.
- [ ] Include matched-dimension linear-Gaussian baselines and the transfer-to-held-out-entities arm.
- [ ] Use a fresh test window for Intel.
- [ ] Produce the R-028 replay.

---

## 7. Corrections after an independent review, and engine changes (2026-11-22)

An independent pass (ChatGPT, pasted by Will) checked §§1–5 against the source at `975fbb0`. Each point below was re-checked here against the repository. Where a point is the reviewer's and was not re-run here, it says so.

### 7.1 Process noise

- **Gain is zero from the start.** The constructor sets `P_cl = 0`, and coherent writes and passive propagation keep it zero. So readings cannot move the state at all. Check: readings of `+10` and `−10` gave identical states (difference `0.0`). This is sharper than §1.1's gradual "blind".
- **Covariance updates ignore the readings.** In a known linear-Gaussian model, covariance updates depend on the port choices and the parameters, not on the values read. Adding fixed process noise therefore does not make port selection respond to data: an uncertainty-only probing schedule can still be computed in advance.
- **R-026 is instantaneous** (§1.3 now says so). The exact per-port test that added covariance `Q` keeps a specified port `b` dark is `Q c_b = Q d_b = 0`, for the two real quadrature directions `c_b`, `d_b` of `b`. Noise injected at one port may still reach another through `H`, and that transport is part of the model.
- **The geometry survives isotropic noise.** Isotropic `C_∞` has lagged covariance `e^{−(γ + iH)τ} C_∞`, which keeps `H`. The reviewer's check gave lagged responses of `0.347` and `0.558` for two models with the same `C_∞` (not re-run here). The §1.3 sentence is corrected.
- **`qG` noise** is the drive-supported member with every cell driven at its region mass (§1.4). It is a defensible first candidate, not a requirement.
- **Noise writes the constitutive relationship.** The N1 write law uses `Re(b_eᴴ R b_f)`, and `R = m mᴴ + C` includes the covariance. With `C = cI` the coactivity is `c γ_p`, so a covariance floor drives `z` even at zero mean.
  - Here, with `γ_p = 0.178`, `c = 0.4` and `z = −1`: force `g'(−1) c γ_p = 0.0298`.
  - The reviewer's case, with overlap `0.257`, gives `0.0432`. That is the same formula.
- **Candidate remedy (implemented as optional `R_bg`, off by default; see §8).** `𝓕_ref = ½ Tr[(R − R_bg) K(z)] + U(z)` writes only coactivity above a declared background `R_bg`, and keeps one potential for both write and response. Whether to use it, i.e. whether a relationship should learn total coactivity or excess coactivity, remains a modeling choice to declare.
- **Re-derive with `P ≠ 0`.** The N1 reset and the repeated-read arguments assumed `P_cl = 0`, so they must be re-derived:
  - a mean reset no longer returns the field to vacuum;
  - the common reference needs a covariance as well as a mean;
  - readings now change later states;
  - a hidden `z` driven by fluctuating amplitudes becomes correlated with them, so the common-`z` closure (E4) is an approximation.
- **Phase diffusion is not exact.** It keeps `R` but not Gaussianity (§1.4 already labels it assumed-density filtering), so it does not keep the exact Gaussian likelihood.

### 7.2 The Hamiltonian

- **`iJ` does not keep spectra apart.** The reviewer gives an exact `3 × 3` example in which two different roughness spectra give identical spectra for `H` after adding the same `iJ` (not re-run here). Theorem 2.2 is a statement about equality of `H`, not of spectra. Spectral separation, separation of the accessible response, and predictive advantage are three different claims.
- **The azimuthal flow is bounded by roughness.** The engine's `J_θ = S⁺ M_θ S⁺` is the compression `P ∂_θ P`. Since `r ≤ 1 − h ≤ 1` on the unit cone,

  `‖J_θ a‖² ≤ ‖∂_θ u‖² ≤ ∫ r² |∇u|² ≤ ⟨a, L a⟩`,  so `J_θᵀ J_θ ⪯ L`. ∎

  - The bound is against the **raw** `L` (`ObeliskSystem.L`, canon units); `J_θ` is also raw. In the normalized units `f` uses, it reads `J_θᵀ J_θ ⪯ L_scale · L_norm`. Equivalently, `J̃_θ = J_θ / √L_scale` satisfies `J̃_θᵀ J̃_θ ⪯ L_norm`.
  - What was measured: `c* = λ_max(L^{−1/2} J_θᵀ J_θ L^{−1/2})` on `supp(L)` (eigenvalues of `L` above `1e-8`). It is the smallest `c` with `J_θᵀ J_θ ⪯ c L` there, so the bound holds iff `c* ≤ 1`.
  - `c* = 0.156` on the 12-cell ring `(a, b) = (0.6, 0.3)`, uniform weights (a common weight cancels in `L` and `J_θ`), quadrature `(16, 12, 32)`. `c* = 0.0064` on the four-cell mixed layout `(0.9, 0.2, 0), (0.6, 0.3, 1.0), (0.7, 0.1, 3.0), (0.8, 0.5, 4.0)` at the same quadrature.
  - The quadrature's symmetric defects `‖M + Mᵀ‖ / ‖M‖` are `3e-7` and `4e-4`. Reproduced by `test_azimuthal_flow_is_bounded_by_roughness`.
  - Corollary: if `f(L) ⪰ c₀ I + c₁ L` with `c₁ > 0`, then `f(L) + iωJ_θ ⪰ (c₁/2) L + (c₀ − ω²/2c₁) I`. Directional transport cannot cancel the growth of arbitrarily rough modes. The near-apex form `∫|∇u|² ≥ ∫ |∂_θ u|² / (1 − h)²` makes angular variation costlier near A.
  - Pinned as a test.
- **Low-mode normalization discards absolute scale.** For profiles contracted self-similarly toward the apex by `c`, `G_c = G` and `L_c = L / c²`. Dividing by any scale read off the model's own spectrum cancels the `c⁻²`. Use raw `L` (`roughness_scale="none"`) or a fixed declared number for any claim about absolute scale or across hosts. `roughness_scale` now accepts a fixed positive float.
- **Disagreement on D4 (§5).** D4 was already basis-free: it uses the commutator `[Ĉ(τ₁), Ĉ(τ₂)]` of lag covariances, not diagonality in a chosen basis. The reviewer is right, though, that D1–D7 are not a universal eligibility list. A structured prior can pay off on sparse or short data even when the dynamics are spectrally simple, which is the parsimony route §5 names.

### 7.3 Placement and the square root

- **Fixed-support derivative.** `sqrt_gram_derivative` (support `"fixed"`) is exact only while the support stays fixed. For `G(t) = v vᵀ` with `v = (cos t, sin t)`, the rank stays 1, but `d√G/dt(0) = [[0, 1], [1, 0]]`. The fixed contract returns `0` and reports `off_support = √2`.
- **Moving-support derivative.** Support `"moving"` adds the cross block `X_na = E_na Λ^{−1/2}`, from `S X + X S = E` with `E_nn = 0`. It is exact on curves of constant rank: relative error `< 1e-7` against a rotating rank-3-of-5 curve with repeated eigenvalues. A first-order null block raises the rank, and `√` then has no derivative, so that case is rejected.
- **Learning ports on a fixed basis.** The reviewer's architecture fixes a resolved orthonormal basis `U_m` and learns port locations `e` through `p_m(e) = U_mᴴ φ_e`. A location is rejected when `ε_m(e)² = 1 − ‖p_m(e)‖²` is not small, rather than renormalized (the I1 point of §4). It avoids differentiating through rank changes while placement is learned. Recommended as the first trainer target.

### 7.4 Refinement: the whole state, not only the field

- **Bug, fixed.** `adapt` and `refine_cells` built a plain `ObeliskSystem`, so a `ConstitutiveMemorySystem` lost `z`, its pairs, `k0` and `α` on transfer.
  - The fix: transfers now build their target through `_new_system`, which `ConstitutiveMemorySystem` overrides to carry `z`, its running extremes, the counters and the pair identities.
  - Pairs follow places, not indices. Each cell of a pair must occur exactly once among the new cells, or the caller passes `pair_map`. A duplicated or missing place raises instead of silently creating or dropping memories.
- **Exact invariance.** Under an isometric identification `V`, invariance needs `m' = Vm`, `P' = V_r P V_rᵀ`, `b' = Vb`, `H'V = VH`, `K'(z)V = VK(z)` and `Q' = V_r Q V_rᵀ`, with the same `z`, ports, observation settings and clock. A genuine new grid is a contraction with erasure accounting, not an exact invariance. Doubling numerical cells grants no new physical observations.

### 7.5 Other defects found by the review, fixed

| Defect | Fix |
|---|---|
| `set_density_state` accepted a non-PSD `ρ` (it produced a `V_phys` violation of `0.5`) | Rejected |
| `predict_port_reading` accepted a negative `obs_var` (`passive_port_observe` rejected it) | Rejected, consistently |
| `κ = k₀ − α Σ(1 + \|γ\|)` passed a negative `α` | `\|α\|` is used, since `\|g\| ≤ \|α\|`; `retention_floor` likewise |
| `clamp_correction` with a cell shared by two pairs solved a singular system (cond `1.2e18`) | A shared cell is one port; conflicting targets raise; unreachable targets raise |
| `drive_energy = Σ‖f‖²` shrinks with the step size under a clamp | Added `drive_impulse = Σ‖f‖`, consistent across step sizes to `< 5%` between `dt = 0.02` and `0.01`. It is total displacement variation, an operational control cost, not an energy. The signed change in the modeled `η = ‖m‖² + Tr C` stays separate as `drive_delta_eta`, with per-write `Δη = 2 Re(mᴴf) + ‖f‖²`. The legacy `Σ‖f‖²` depends on how a clamp is partitioned into steps. |

### 7.6 Open interface decisions (not engine bugs)

- **What a reading does to the field.** `passive_port_observe` both conditions the state and attenuates the retained field by `T_e`. A thermometer does not drain the room. Each application must declare which applies:
  - the attenuation is a deliberate operation on Obelisk's internal state; or
  - the classical reading is nondestructive: condition on the reading without applying `T_e`, and keep any physical quantum realization apart.
- **Roughness in the default predictor.** `evolve(H=None)` uses the bridge generator `√G`. Roughness enters prediction only when an `H` built from `L` is passed. Benchmarks must pass it explicitly.
- **Handoff to the process-noise and placement work.** Each application, and each arm within it, must declare and record:
  1. its observation and disturbance semantics (attenuating tap or nondestructive reading);
  2. its process-noise source and what that source means, including whether the source's covariance is meant to enter the constitutive write statistic;
  3. its Hamiltonian, passed explicitly to `evolve`. The default `√G` must not stand in for a roughness-based model;
  4. its `residual_mode` (`"antisymmetric"` in the constrained arm; the default is still `"hermitian"`);
  5. its `roughness_scale` (`"none"` or a fixed number for any scale claim).

  The background-centered potential `𝓕_ref` (§7.1) stays a candidate, to be chosen or rejected by that work. It is not a numerical correction to be inserted automatically.
- **The accessible response law.** `𝒯_fe(τ; z) = b_fᴴ e^{−[K(z) + iH]τ} b_e` is the object that geometry constrains, that noise limits, that ports make accessible, and that `z` lets experience change. The substantive claim to test is that it is a compact family that needs fewer observations or interventions than a less structured model.

---

## 8. Implementation status (2026-11-22; commits `e42774e`, `925a6fc`, `15c8949`)

The pre-benchmark engine plumbing is implemented and verified on `main`:

- **Prerequisites & review fixes (`e42774e`, `925a6fc`):** `learned_map` import fix, Sylvester `d√G` (fixed and moving support), `J_θ` azimuthal generator with `J_θᵀ J_θ ⪯ L` pinned on raw `L`, `residual_mode="antisymmetric"`, fixed numeric `roughness_scale`, PSD/input validation, constitutive state carried across `adapt`/`refine_cells`, and `drive_impulse`.
- **Process noise, classical readout, optional `R_bg`, and fixed-basis trainer (`15c8949`):**
  - `ProcessNoise` (`from_sources`, `distributed` `q Re(G)`, complex/real PSD) integrated by Van Loan through one shared `_propagate_gaussian()` in both `ObeliskSystem.evolve()` (drift `γΠ + iH`) and `ConstitutiveMemorySystem.step()` (drift `K(z) + iH`), plus Hurwitz-checked `stationary_covariance()`.
  - Explicit classical nondestructive observation mode (`predict_classical_port_reading`, `classical_port_observe`) with required sensor-noise variance `obs_var` (`R_obs = σ_sensor²`), explicit noiseless `S > 0` support (`S = 0` rejected), `NaN`/`None` missing skip, and no `1/2` optical vacuum floor.
  - Optional `R_bg=None` constitutive reference in `ConstitutiveMemorySystem` (off by default; enters only `constitutive_force` and `potential`, never `R`, activations, or readouts; carried across transfers via `T R_bg Tᴴ`).
  - `engine/learned_map/port_trainer.py` (`PortTrainer`) on a fixed bulk basis `U_m` with fixed `roughness_scale`, explicit constrained `H = f_c(L_ref) + iωJ_θ`, stationary Lyapunov or required declared initial belief, hard `min_coverage` gate, candidate-specific continued causal validation selection, exact reverse-mode + `expm_frechet` gradients, and honest replay audit.

**Settled modeling decisions preserved:**
- R-026 concerns silence at the current reading; a declared noise source may legitimately activate a port later.
- Background subtraction (`R_bg`) is an optional modeling choice, off by default; noisy constitutive-memory guarantees must be re-verified separately from the `P_cl = 0` write–return–read result.
- Domain diagnostics (D1–D7) are structural diagnostics, not universal eligibility gates.
- `PortTrainer` implements a **reduced linear-Gaussian native-port model** on a fixed bulk basis; its current scope excludes constitutive-memory (`z`) feedback, explicit 3D spatial reconstruction / `[R-028]` replay (`query_interior_field`), bulk exterior cell-table reads (`query_exterior_cells`), and categorical Parseval cell reads (`activation()`).
