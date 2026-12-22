# intel_port_forecast

A real-data forecasting comparison of `PortTrainer`'s **reduced linear-Gaussian native-port model** against two rivals: the same model with its stiffness swapped for the cylinder twin's, and a generic Kalman state-space model of the same latent size.

**This is not a test of Obelisk.** The run left out most of the construction (table below). What ran is a linear Kalman filter whose matrices are built from Obelisk's cell overlaps and stiffness. The FAIL below is a result about that reduced model only. It says nothing about Obelisk as constructed, and nothing about the cone geometry. `construction_audit()` returns `valid_obelisk_run: false`.

## What was and was not invoked

Checked against `canon/` and `canon/rulings.jsonl` after the run (the checklist should have come before it).

**Ran:**
- the 45° cone quadrature;
- smooth two-setpoint native profiles peaked at `P_r` and `P_v` (`[R-034]`);
- the overlap `G`, roughness `L` and azimuthal generator `J_θ`;
- Gaussian propagation through `ObeliskSystem.evolve`;
- classical port conditioning;
- an affine learned map from mote coordinates to port locations (`[R-027]`, ports only).

**Left out or nominal:**

| Element | Status in this run |
|---|---|
| Apex and fixed axiom `A` (`[R-001]`) | `A` is a constructor string; nothing in the dynamics or readout refers to the apex |
| `L1` operativity, reading-validity categories (measurement 3.1, 5) | Never evaluated |
| Two fields with their own dynamics, shared boundary `Γ` (`[R-003]`, `[R-009]`) | One 16-mode state, one evolution; `Γ` plays no role |
| Interior field `x(q) = Q m` | Never queried (0 calls) |
| Exterior field at cell sites | Never read (0 calls) |
| Paired coherent bridge (`[R-031]`) | Nominal: `evolve` steps the single-space state `(m, P_cl)`; no `K_H`, no paired joint state, no `R`, no `P_+`, no `N² = I + η` or commutant rule; the 2.6e-15 pairing leakage holds trivially |
| Bridge Hamiltonian `√G` | Replaced by a fitted `H = c0 Π + c1 L + i ω J_θ`; `c0 Π` is a global phase, not geometry |
| Dynamics derived, not picked (`[R-006]`) | Process noise `q G` is a declared prior |
| Constitutive-memory `z` feedback | Absent |
| Cast-footprint feedback loop (`[R-025]`) | Absent: 0 reciprocal updates, 0 coherent writes; readings only condition a Gaussian belief |
| State-derived activation `I_i = Tr(R E_i)`; unactivated cells do not write (`[R-037]`, `[R-026]`) | Activation read 0 times; every port updated the state regardless |
| Passive beam-splitter port instrument (quantum path, `T_e`, exact silence) | Bypassed: `classical_port_observe` only (plain Kalman conditioning) |
| Informative phase | Every read used phase 0; the state's imaginary part (norm up to 0.72) was never observed |
| Polarity readout/determination loop (`[R-020]`) | Absent: the environment is read, never determined |
| Setpoint information reading (`[R-022]`) | Absent |
| Learned placement of the bulk cells (`[R-027]`) | Not learned: one hand-laid ring of 16 cells at `(a, b) = (0.65, 0.30)`. The telemetry's `placement_source: "learned"` in `results.json` is a mislabel: the sealed `run.py` and, at run time, `PortTrainer.verify_against_obelisk_system` passed that flag for a declared ring. The engine is fixed since (`ObeliskSystem` defaults to `"declared"`, accepts only `"declared"`/`"learned"`, and the trainer's replay inherits the bulk system's label); the sealed `run.py` is left as run |
| Varied departure, wide-span cells, scale structure (`D`, `s`, `T_c`) | Every cell has `d = 0.35`; 0 wide-span cells; ports stay within ±0.04 of the ring |
| `L2`/`L3` primary pair (`[R-013]`, `[R-035]`) | Neither computed |
| Geometric gap `G`, enclosing region `S` (measurement 2) | Never evaluated |
| Adaptation (`adapt`, `refine_cells`) | Never called |
| Agents (fields_and_state 4.6) | Not used |
| 3D Hilbert replay (`[R-028]`) | Not produced |

Even the learned parts barely moved: every arm's selected model is from L-BFGS-B steps 0–3, so the port map stays near its declared initial value.

## Data

Intel Berkeley lab motes (`prepare.py`, same raw files and checksums as [`intel_sensor_outage`](../intel_sensor_outage/README.md)). The window is 2004-03-19 00:00 through 2004-03-22 23:50. It starts after that experiment's last day, so these four days had never been fitted or scored.

- **Bins.** Ten-minute medians, 576 bins. Readings outside `[5, 45] °C` or below 2.3 V are dropped. A bin with no reading is NaN, never zero.
- **Motes.** The 37 motes with a reading in at least half of the Day 0–1 bins and half of the Day 2 bins, fixed for every fold.
- **Dying-mote rule** (Will, 2026-11-22, before sealing). The first dev run showed motes 24, 37 and 51 drifting upward as their battery voltage sagged; mote 24 read 64 °C while the floor median was about 20 °C. No voltage cutoff separated these readings cleanly: 2.35 V removed 8% of bins and still left 47 outlier bins, and 2.4 V removed 47% of bins. So any bin more than 8 °C from the same-bin median of the kept motes is set to NaN. In train and validation this blanked 84 of 15,253 bins.
  - **Added after the dev run, applied to the held-out fold.** The rule was written after seeing dev data and is applied in every fold, including Day 3 test. It therefore trims the largest Day 3 deviations from the floor median (the hardest targets) before scoring. The number of Day 3 bins it blanked is not recoverable from the committed files (the pre-filter grid is not saved). Post-filter, the maximum absolute deviation of any retained reading from the recomputed same-bin median of retained motes is 6.30 °C (train), 8.02 °C (validation) and 8.31 °C (Day 3); the bound is exactly 8 °C only against the pre-filter median. Day 3 scores are for this filtered target set, not for all readings, and are optimistic relative to an unfiltered target.
- **Folds.** Days 0–1 train (bins 0–287, 10,300 readings), Day 2 continued validation (288–431, 4,869 readings), Day 3 held-out test (432–575). Each mote is standardized by its own training mean and standard deviation.

## Arms

All arms see the same standardized readings and missingness and score the same causal Kalman predictive NLL: each reading's density before it is assimilated, so the per-step sum is the joint one-step-ahead NLL. Each starts from its own stationary law with mean 0 and runs L-BFGS-B for `MAXITER = 200` on the training NLL only. Each picks, among its accepted iterates, the one with the lowest continued-validation NLL: the filter runs through train and then scores Day 2.

1. **`obelisk` (45° cone).** A fixed populated `ObeliskSystem`: one 16-cell ring at `(a, b) = (0.65, 0.30)`, weights `2π/16`, `roughness_scale="none"`, quadrature orders `(20, 16, 40)`.
   - **Ports.** Continuous native ports mapped from the motes' standardized floor coordinates through an affine map, `(σ, τ, θ)_e = [x_e, y_e, 1] W_loc`: 9 parameters for all 37 ports. Lowest port coverage after fitting is 0.96.
   - **Dynamics.** `H = c0 Π + c1 L_ref + i ω J_θ` (`poly_degree=1`; the antisymmetric residual mode). Loss `γ ≥ 0` and `ProcessNoise.distributed(q)`.
   - **Readout.** `classical_port_observe` with a learned `obs_var`, scale and offset per port (`learn_calibration=True`), `min_coverage=0.5`. 125 parameters in all.
   - **Replay.** The winner is replayed step by step through a fresh `ObeliskSystem` (`evolve` + `classical_port_observe`) and must match the trainer's NLL to `< 1e-10`. The cone arm's `H` also equals `build_hamiltonian((c0, c1), residual_mode="antisymmetric", theta_flow=ω)` exactly.
2. **`cylinder` (matched-G twin).** Identical system, `G`, `U_m`, ports, config, init rule and budget. Only `(L_ref, J_θ)` is swapped, for `ObeliskSystem.cylinder_twin_operators()`: the volume-preserving twin with `R = 1`, added to the engine for this run with a test. The twin map fixes the angle and preserves volume, so `J_θ,cyl = J_θ` exactly (difference 0.0); within this reduced model only the stiffness differs (`‖L_cyl − L‖/‖L‖ = 4.98`, lowest mode 180 against 18). A rival derived from the cone is construction-relative (`[R-021]`): the contrast describes this reduced model, never the canon geometry.
3. **`kalman` (regularized linear-Gaussian SSM).**
   - **Model.** Latent dimension 32, the real dimension of the 16-cell Obelisk state. `A = expm(F dt)` with `F = (K − Kᵀ) − (MMᵀ + 1e-3 I)`, which covers every dissipative drift. `Q = LLᵀ`, `C` is 37 × 32, `R` is diagonal, and `P0` solves the discrete Lyapunov equation.
   - **Ridge.** `λ = 1` on `‖C‖² + ‖K‖² + ‖M‖²`. 3,834 parameters.
   - **Capacity is not matched.** The Kalman arm has 3,834 parameters against 125 for each Obelisk-model arm (`n_params` in `results.json`), and the same L-BFGS-B iteration budget. Only the latent dimension (32) is matched. The FAIL is therefore a comparison against a far higher-capacity arm.
   - **Gradients.** Exact, from the Fisher identity (RTS smoother moments) plus the Lyapunov adjoint for `P0`. They match central differences to `5e-9`.

**Declared initial values.**

| Arm | Initial values |
|---|---|
| All | Time unit: hour, `dt = 1/6` |
| Obelisk arms | `c0 = 2π/24` (diurnal), `c1 = 0.05 / λ_low(L_host)`, `ω = 0`, `γ = 0.1`, `q = 0.05`, `obs_var = 0.1`; per-port scale set so each port's stationary variance before sensor noise is 0.9; ports `a = 0.65 + 0.04 y`, `b = 0.30`, `θ = π + 0.85π x/max\|x\|` |
| Kalman | Drift `−0.1 I` plus a `2π/24` rotation in each coordinate pair; `Q` set for stationary `P0 = I`; `C` from the top-32 eigenvectors of the training covariance (complete pairs, scaled to 0.9 of the variance); `R = 0.1` |

**Test scoring.** The test phase refits deterministically and must reproduce the dev validation NLL to `1e-8`. It then runs each filter causally through train, validation and test, and scores Day 3 on:

- **Primary:** joint predictive NLL per reading, in °C units (the standardized NLL plus `log sd_e`).
- RMSE (°C) and 95% interval coverage of the marginal 10-minute-ahead prediction, taken before any Day-3 reading in that bin is assimilated.
- Fit and scoring runtime.

Confidence intervals for Obelisk minus each rival come from a circular time-block bootstrap: 12-bin (2 h) blocks, 4,000 resamples, seed 20261122.

## Dev results (train + continued validation only)

| Arm | Train NLL / reading | Val NLL / reading | Iterate selected | Fit time |
|---|---|---|---|---|
| `obelisk` | −0.043 | 0.311 | 3 of 201 | 255 s |
| `cylinder` | −0.025 | 0.295 | 2 of 201 | 254 s |
| `kalman` | −0.139 | 0.297 | 1 of 201 | 32 s |

- **Replay parity:** `|ΔNLL|` between the trainer and the `ObeliskSystem` replay on the training stream is `3.7e-11` (cone) and `3.1e-11` (cylinder).
- **Early stopping everywhere:** every arm's validation optimum sits within the first three L-BFGS-B steps (selected iterates in `results.json`: obelisk 3, cylinder 2, kalman 1, out of 201 candidates). Training gains after that do not carry over to Day 2, so the selected models stay close to their declared initial values.

## Seal, inputs and reproducibility

`seal.sha256` covers `run.py` only (seal `031716dd…`, file sha256 `5a8911be…`). No protocol document was sealed. `run.py --phase test` itself does not check the seal or any input hash.

- **`grid.npz` is not in git.** `*.npz` is gitignored, so a clean checkout has no data. Recorded hashes (as of 2026-11-23, matching the working files used for the sealed run): `grid.npz` `a18fcbd2c25f2d3aa0befa4e2ee07d73f05e37ea279b6a71c5172492a782a61e`, `prepare.py` `08c2c5e9335f9882915f57b29c63d5a36aebdda7d1dc2b5a1cd2c71f703b7542`, `run.py` `5a8911be8de3109a7045a701d4ce28bf327446e5923fc835a0e2659e5a4f199c`. Machine-readable copy: `data_hashes.json`. The README's earlier statement of these hashes as "at seal time" is not independently verifiable from git; they are the hashes of the files that produced `results.json`.
- **Regenerating `grid.npz`.** Download the Intel Berkeley lab files `data.txt.gz` and `mote_locs.txt` from `http://db.csail.mit.edu/labdata/labdata.html` (raw sha256 pinned in `prepare.py`, which refuses mismatched inputs), then run `.venv/bin/python lab/intel_port_forecast/prepare.py <raw_dir> lab/intel_port_forecast/grid.npz`. Compare the result to the recorded hash; if the bytes differ, compare the arrays instead of the file.
- **Hash-checked test launcher.** Because `run.py` is sealed it was left unmodified. `run_test_checked.py` verifies `run.py` against `seal.sha256` and `run.py`, `prepare.py` and `grid.npz` against `data_hashes.json`, refuses to run on any mismatch, and otherwise executes `run.py --phase test` unchanged. It was added after the sealed run and was not used for it.

## Test results (Day 3, run once after sealing)

**Verdict: FAIL, for the reduced port model only.** On the primary metric the reduced port model on the cone's operators is worse than both rivals, and both 95% intervals exclude zero. That is all the result shows. It is not evidence about Obelisk as constructed, since most of the construction never ran (table above). The cylinder-twin variant scoring better is not evidence about the cone geometry either: the twin is a rival derived from the cone, and with the bridge, both fields, the feedback loop and activation all absent, the only thing compared is two stiffness matrices inside a linear filter.

Day 3 has 3,132 scored readings (observed fraction 0.588; motes keep dying through the day). The deterministic refit reproduced every arm's dev validation NLL exactly (gap 0.0).

| Arm | Joint NLL / reading (°C) | Marginal NLL / reading (°C) | RMSE (°C) | 95% coverage | Fit | Score |
|---|---|---|---|---|---|---|
| `obelisk` | 3.625 | 3.021 | 2.049 | 0.779 | 258 s | 2.5 s |
| `cylinder` | 3.476 | 2.879 | 2.011 | 0.800 | 255 s | 2.6 s |
| `kalman` | **3.018** | **2.874** | **1.937** | 0.763 | 30 s | 0.1 s |

Obelisk minus each rival, with 95% block-bootstrap intervals (positive means Obelisk is worse):

| Contrast | NLL / reading | RMSE (°C) | \|coverage − 0.95\| |
|---|---|---|---|
| obelisk − cylinder | +0.149 [0.057, 0.244] | +0.038 [0.008, 0.065] | +0.021 [0.004, 0.039] |
| obelisk − kalman | +0.607 [0.325, 0.954] | +0.113 [−0.001, 0.241] | −0.015 [−0.044, 0.022] |

- **Replay parity.** On the full 576-step stream (18,301 readings), the `ObeliskSystem` replay matches the trainer to `1.09e-10` (cone) and `1.5e-11` (cylinder). The cone figure is just over the `1e-10` target. It is an absolute gap on a sum of 18,301 terms, so it is floating-point accumulation (relative size about `1e-14`), not a modeling difference. On the training stream alone parity is `3.7e-11`.
- **Under-coverage everywhere.** All arms are overconfident on Day 3 (76–80% inside the 95% intervals).
- **Joint NLL is worse than marginal NLL.** For every arm, conditioning on the other motes' same-bin readings makes the scores worse. The learned cross-mote correlations do not hold on Day 3. The gap is largest for the two Obelisk arms (+0.60 nats for both), smallest for the Kalman baseline (+0.14).
- **What was tested.** The reduced linear-Gaussian port model, selected within its first three L-BFGS-B steps (see Dev results). See "What was and was not invoked" for every element left out. This is not a test of Obelisk.
- **Not done.** No 3D Hilbert replay (`[R-028]`), so the status stays `sealed`.

## Same-data follow-up (`followup_constitutive.py`, 2026-11-22)

An unsealed same-data follow-up (`followup_constitutive.py`, results in `followup_results.json`) reran **only** the Obelisk arm on the exact same `grid.npz`, splits (`Days 0–1` train, `Day 2` continued val, `Day 3` held-out test), standardization, `MAXITER = 200` budget, and Day 3 scoring definitions, without modifying `run.py`/`prepare.py`/`seal.sha256` or rerunning the saved baselines in `results.json`. Because it uses the same `Day 2`/`Day 3` folds, it is a same-data follow-up rather than a new blind validation.

**Configuration.** `ConstitutivePortTrainer` (`165` parameters) with `learn_bulk=True` (operator-level central-FD bulk gradients contracted against the exact reverse-mode trajectory adjoints) starting from `multiscale_bulk_cells(12)` (`8` wide-span cells), `n_components=2` with fixed initial weights `[0.5, 0.5]` and fixed initial component means in initial basis coordinates from cool/warm training-bin projections, `pairs=((0, 6), (1, 7), (2, 8))` (declared, attached to bulk cells), fixed zero `R_bg` (`fixed_zero_R_bg`; not 1-pair stationary-noise centering), `P0` stationary at fixed `z0`, causal state continuation across `train -> val -> test`, and `ConstitutiveCoherentMixture` replay (`|ΔNLL| = 1.49e-11` on train, `3.04e-10` on full 576-step stream; `|Δz| = 6.66e-16`, `|Δw| = 1.44e-15`). `A` (`axiom="45deg"`) remains the declared fixed geometric reference, distinct from the temperature encoding and NLL objective; `L2`/`L3` remain open in `canon/measurement.md`.

| Arm | Joint NLL / reading (°C) | Marginal NLL / reading (°C) | RMSE (°C) | 95% coverage | Fit |
|---|---|---|---|---|---|
| `obelisk_constitutive` (follow-up) | 3.684 `[3.243, 4.092]` | **2.586** | 2.045 | 0.810 `[0.760, 0.857]` | 1664 s |
| `obelisk` (saved reduced) | 3.625 | 3.021 | 2.049 | 0.779 | 258 s |
| `cylinder` (saved) | 3.476 | 2.879 | 2.011 | 0.800 | 255 s |
| `kalman` (saved) | **3.018** | 2.874 | **1.937** | 0.763 | 30 s |

- **Joint vs marginal NLL (observed differences):** On Day 3, `obelisk_constitutive` (selected at early-stopped iterate `29/201`) has a `-0.004 °C` RMSE difference vs the saved reduced Obelisk arm (`2.045` vs `2.049 °C`), `+0.031` higher 95% coverage (`0.810` vs `0.779`), `+0.059` higher primary joint NLL (`3.684` vs `3.625`), and `-0.435` lower marginal NLL (`2.586` vs `3.021`). It still trails Cylinder (`3.476`, `2.011 °C`) and Kalman (`3.018`, `1.937 °C`) on joint NLL and RMSE.
- **Joint-dependence diagnosis (`joint_dependence_analysis.json`, frozen-forecast comparison):**
  - *Product-of-marginals comparison (exact from `followup_results.json`):* Holding the original model's forecast means, marginal distributions, and realized filtering history fixed, the product of its pre-bin marginals $q_t(y_{O_t} \mid \mathcal{F}_{t-1}) = \prod_{j \in O_t} p_{tj}(y_j \mid \mathcal{F}_{t-1})$ scores **`2.586` nats/reading**, versus **`3.684` nats/reading** for the original joint forecast (`+1.099` nats/reading net dependence cost; frozen-forecast comparison, not a retrained filter or fresh validation result).
  - *Gaussian dependence decomposition (joint dependence miscalibration, dominated by marginal overconfidence):* From the prior `maxiter=29` deterministic replay (`val_nll_diff = 0.0` vs `followup_results.json`), the net gap decomposes as `+1.099 = -0.2104 (0.5 log det C_t) + 1.3092 (0.5 u_t^T (C_t^-1 - I) u_t)` nats/reading, corresponding to `~5.48` units of standardized squared error per observed dimension (`2.866 + 2 * 1.3092 = 5.4844`) against a calibrated expectation of `1`. Because marginal standardized squared error is already `2.866` (marginal overconfidence) and `C_t` has many eigenvalues around `0.45–0.55`, $u_t^\top (C_t^{-1} - I) u_t$ amplifies that marginal scale error: in an independent Day 3 check on the `maxiter=29` replay, rescaling each sensor's standardized residual by its own Day 3 RMS (leaving `C_t` untouched) reduced the dependence excess from `1.099` to `0.142` nats/reading (a single global rescale `1.691` gave `0.247`), indicating roughly `78–87%` of the dependence cost is marginal overconfidence rather than correlation orientation alone. As descriptive evidence, pooled pairwise predicted vs. empirical residual correlation across `344` pairs (`>= 20` co-obs) has `corr = 0.0007` (mean `|C_pred| = 0.373`, `|C_emp| = 0.388`, sign agreement `60.5%`).
  - *Leave-one-out (LOO) deletion diagnostics (not additive shares):* Within-bin LOO conditioning shrinks conditional variance to `58.4%` of marginal variance (`mean_cond_var_ratio = 0.5845`) — a normal property of correlated models that becomes costly only because observed conditional errors are too large (`mean_loo_cond_z_sq = 6.240`). High-error motes show large LOO deletion conflicts $\ell(y_i \mid y_{O \setminus i}) - \ell(y_i) = \Delta(O) - \Delta(O \setminus i)$ (e.g., mote `10`: `+24.1` nats/reading, `n=17`; mote `54`: `+15.1`, `n=24`; mote `14`: `+6.56`, `n=87`), without inferring hardware failure. Excess loss is spread across timestamps (top 10 of 144 bins hold `12.5%`; `1.293` vs `0.914` nats/reading in the second vs first half of Day 3) and correlates weakly with per-bin observation count (`r = -0.065`).
  - *Recorded limitations:* `followup_results.json` was generated before the `followup_checkpoint.npz` and `ConstitutiveCoherentMixture.construction_audit()` fixes (so its `audit` block still shows `classical_port_reads: 0`, `ci95_self.rmse_C` is `null`, and `followup_checkpoint.npz` is not checked into the repo). The committed `joint_dependence_analysis.json` comes from the earlier `analyze_joint_dependence.py` run before the checkpoint-only and eigenvector/mask-count update.
- **Mechanism trace (wired correctly; fitted model found little use for the new mechanisms):**
  - *Learned geometry:* heights moved by `<= 0.003` and departures by `<= 0.01`, so the bulk geometry barely moved from its initial multiscale scaffold (`rank_G = 12/12`, `cond_G = 32.41`, `min_port_coverage = 0.748`).
  - *Mixture representation:* collapsed legitimately on training data to `K=1` in effect (`w_test_end = [0.99999994, 6.2e-8]`, `effective_components = 1.0000001`, max Day 3 component spread `1.02e-6`).
  - *Constitutive memory & writing:* `z0 ≈ -0.800` relaxed into the `-1.0` well (`[-1.001, -0.844]`) and never switched (`||K(z_t) - K(z_0)||_F <= 0.00111`, `kappa = 0.129 > 0`; mean-activity coactivity max `1.750`, covariance coactivity max `0.131`, `reference_term = 0.0`). Linear stability around `m = 0` at both solved passive fixed points (`z_eq ≈ ±1.000`, residual `~1e-14`) is certified (`max_real_eig = -0.276`, `-0.282`). At the early-stopped iterate `29/201`, `alpha = -0.0040`: `d(train_nll)/d(alpha) = -526.65` pushes toward stronger coupling on training, while validation NLL is slightly worse at the fitted parameters (`2291.15`) than at `alpha = 0` (`2285.11`), so the early-stopped model retains negligible, unhelpful coupling.
