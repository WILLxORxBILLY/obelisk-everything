# Independent 12-Oscillator Hierarchical Network Benchmark

Status: `explore`, manifest verdict `INVALID`: **not a valid test of Obelisk** (Will, 2026-11-22; the folder is quarantined under `lab/_invalid/`). The Obelisk arms invoked only two normalized 12×12 matrices from native cells:
- the bridge never forecast, and a learned linear readout did;
- no interior field was read at a location;
- there was no A, apex role, two fields, `R`, `[R-025]` feedback or `L2`/`L3`;
- the rivals were derived from the canon cone.

The results below describe that reduced model only: with the search budget matched, a model with no geometry beats it in all 30 runs. There is no 3D replay yet (`[R-028]`), so this is not marked completed. Code: [`run.py`](run.py). Numbers: [`results.json`](results.json). Protocol source: `chatgpt:6b0321a0` Turn 244.

## Results (full run: 5 seeds × N_train ∈ {25, 100, 400}, 120 held-out test episodes each)

**Superseded in part.** This first table is the original seven-arm comparison, where bold marks the best of those seven arms only. It predates the matched-budget controls: `searched_diag_ssm` (no geometry, same search budget) beats every arm in this table in 15 of 15 runs on this network (see "Matched-budget results" below), so learned placement is not the best arm at any N.

Held-out NMSE at horizon 3, mean ± std over seeds (lower is better, best of these seven arms in bold):

| N_train | geo_tied (hand tiers) | **learned_place** | scrambled | untied | graph_ssm | complex_latent_ssm | phase_erased |
|---|---:|---:|---:|---:|---:|---:|---:|
| 25 | 0.664 ± 0.026 | **0.498 ± 0.095** | 0.735 | 0.580 | 0.554 | 0.576 ± 0.057 | 0.911 |
| 100 | 0.587 ± 0.008 | 0.298 ± 0.045 | 0.625 | 0.525 | 0.444 | **0.285 ± 0.013** | 0.890 |
| 400 | 0.514 ± 0.029 | 0.239 ± 0.005 | 0.529 | 0.429 | 0.378 | **0.227 ± 0.012** | 0.870 |

1. **Learned placement beats the hand-placed tiers in 14 of 15 runs**, by a wide margin (0.66 → 0.50, 0.59 → 0.30, 0.51 → 0.24). The declared tier heights make the Obelisk model worse.
2. **Among the original seven arms, learned placement is best at 25 training episodes** (3 of 5 seeds, largest spread ±0.095); at 100 and 400 it ties the unconstrained complex latent model within about one standard deviation and beats the graph SSM. This ranking does not survive the matched-budget control: the no-geometry `searched_diag_ssm` arm is best in 15 of 15 runs on this network (30 of 30 across both networks; `results.json`, `results_decoupled.json`), at 0.357 / 0.220 / 0.175 against learned placement's 0.498 / 0.298 / 0.239. The earlier "structure helps most when data are scarce" reading is not supported.
3. **The hierarchy is not recovered.** Below, ρ is the Spearman correlation between learned scale span and hub rank (positive means hubs got the wider spans):

   | N_train | mean span: tier 1 / 2 / 3 | ρ per seed |
   |---|---|---|
   | 25 | 0.82 / 0.25 / 0.20 | all 5 positive (0.12–0.72) |
   | 100 | 0.15 / 0.18 / 0.30 | mixed |
   | 400 | 0.10 / 0.17 / 0.28 | mostly negative |

   Hubs get the widest spans only at 25 episodes. The smoke test's +0.64 was that low-data case. With more data the order reverses, and the fast leaves get the wider spans. Learned height alone shows no consistent order.
4. **This benchmark cannot separate hierarchy from time scale.** The tiers are also the frequency bands (slow hubs, fast leaves), so "hubs wide-span" and "slow oscillators wide-span" are the same claim here. The reversal at larger N says span is tracking each oscillator's own time scale, which `H = scale · L` needs, rather than its position in the hierarchy. A decisive test needs a network where tier and frequency are decoupled (slow leaves, fast hubs).

**Limits.**
- **Search budget (resolved).** In the original seven-arm table the learned arm got 301 placement evaluations (CMA-ES) while the other arms tuned only a 3-point propagation grid and ridge penalties, so that table is not budget-matched. The matched-budget controls below (`learned_place_sqrtG`, `searched_diag_ssm`, 24 parameters and 301 evaluations each) supply the control, and `searched_diag_ssm` wins.
- **The simulator is synthetic.** It is independent of Obelisk, but it is not real data.

## Experimental Design
- **Independent simulator (zero circularity):** 12 coupled damped harmonic oscillators organized into 3 hierarchical tiers (2 slow global hubs, 4 mid-tier bridges, 6 fast local leaves), integrated by exact matrix exponential — **not** generated from Obelisk's native profiles, Gram matrix $G$, or stiffness $A$.
- **Task:** Given `T_hist = 6` partial, noisy sensor readings (6 of 12 sensors observed per step with explicit missingness mask + $\sigma = 0.08$ noise) and known impulse disturbances, predict sensor readings **3 updates** (and immediately **1 update**) after a known next disturbance across `N_train ∈ {25, 100, 400}` and `5` independent seeds (`n_test = 120` held-out episodes per seed).
- **Real Obelisk engine:** Places the 12 oscillators onto the 45° cone via [`smooth_profiles.py`](../../../engine/coherent_bridge/smooth_profiles.py) (`SmoothCell` + 3D cone-volume quadrature, including wide-span near-apex hubs), computes $G, A, S, L$ via [`roughness.py`](../../../engine/coherent_bridge/roughness.py), and uses the soft prior $f_\theta(L) + E_\theta$ with reciprocal tied updates.

## Seven Contender Arms
| Arm | What it tests |
|---|---|
| `obelisk_geo_tied` | Full Obelisk (3D smooth cone $G, L$ + soft prior + reciprocal tied observer + complex phase) |
| `obelisk_scrambled` | Same Obelisk architecture with scrambled oscillator-to-cell mapping (geometry ablation) |
| `obelisk_untied` | Same Obelisk geometry with separately learned/untied update gain (reciprocity ablation) |
| `graph_ssm` | Strong graph-Laplacian state-space baseline receiving the exact same interaction graph |
| `complex_latent_ssm` | Strong unstructured complex latent-state model (same 24 real DOF) |
| `phase_erased` | Real-only / phase-erased diagnostic (tests whether hidden phase memory is needed) |
| `obelisk_learned_place` | Same as `obelisk_geo_tied`, but each oscillator's setpoint heights `(a_i, b_i)` are **learned from training episodes** instead of read from the declared tiers (see below) |

## Learned placement: A enters as the objective
- **Why this arm.** The Obelisk arms above assign heights by hand from the declared tiers (tier 1 hubs near the apex with wide span). That is the hand-placement pattern `[R-027]` rules out. This arm tests whether placement learned against A's questions finds the hierarchy on its own.
- **A for this instance** is the task's question family: forecast the sensors after a known disturbance.
- **Starting point.** All 12 oscillators start at one shared neutral height, `(a, b) = (0.5, 0.25)`. The tiers are never read.
- **What is fixed.** Angles are the same graph-derived angles `obelisk_geo_tied` uses, so heights are the only difference between the two arms.
- **How heights are fit.** On training episodes only, by 2-fold cross-validated horizon-3 forecast error. The optimizer is a separable CMA-ES (12 per generation, 25 generations in the full run), with parameterization `0 < b < a < 0.95`.
- **Fair comparison.** The arm then goes through the same train/validation/test protocol as every other arm. Test episodes never enter the placement fit.
- **What is reported** per run:
  - the learned `a_i`, `b_i` and scale span `log((1 − b_i)/(1 − a_i))`;
  - the mean span and height by tier;
  - the Spearman correlation of span and of height with hub rank (positive means hubs got wider spans or sit higher).
- **How to read it.** If hubs end up wide-span without being told, that supports A-as-objective placement and the scale-span reading of height ([`smooth-profiles-and-paired-code-interface.md`](../../../theory/dynamics/smooth-profiles-and-paired-code-interface.md) §3).

## Matched-budget results (9 arms, both networks; 5 seeds × N_train ∈ {25, 100, 400})

Held-out NMSE at horizon 3, mean ± std (lower is better). The three searched arms have identical budgets: 24 parameters, the same CV objective, 301 CMA-ES evaluations.

| Network | N | hand tiers | learned place (L) | learned place (√G) | **searched diag (no geometry)** | complex latent | graph SSM |
|---|---|---:|---:|---:|---:|---:|---:|
| tiered | 25 | 0.664 | 0.498 ± 0.095 | 0.546 | **0.357 ± 0.028** | 0.576 | 0.554 |
| tiered | 100 | 0.587 | 0.298 ± 0.045 | 0.329 | **0.220 ± 0.014** | 0.285 | 0.444 |
| tiered | 400 | 0.514 | 0.239 ± 0.005 | 0.272 | **0.175 ± 0.012** | 0.227 | 0.378 |
| decoupled | 25 | 0.710 | 0.488 ± 0.051 | 0.540 | **0.436 ± 0.053** | 0.585 | 0.586 |
| decoupled | 100 | 0.599 | 0.304 ± 0.030 | 0.324 | **0.248 ± 0.017** | 0.321 | 0.454 |
| decoupled | 400 | 0.505 | 0.245 ± 0.018 | 0.260 | **0.194 ± 0.014** | 0.240 | 0.386 |

1. **With search matched, the cone adds nothing here.**
   - The no-geometry control (`searched_diag_ssm`: 12 frequencies plus 12 gains) is the best arm in **all 30 runs**, on both networks and at every N. It beats learned placement by 0.05–0.14 NMSE.
   - It also recovers the true frequencies (Spearman with ω: 0.70–0.86).
   - So the learned-placement advantage reported above came from the extra search, not from the cone.
   - Caveat: this simulator is a set of coupled oscillators, each with its own natural frequency, which is close to the diagonal model's form. A domain without that structure could come out differently.
2. **Within Obelisk, stiffness beats overlap.** With identical placement search, the stiffness generator `L` beats the `√G` generator in 24 of 30 runs, by 0.015–0.05 NMSE. This is consistent with theorems N1–N2: geometry reaches the model only through the metric. The effect is real but small.
3. **Span does not track the hierarchy.**
   - On the decoupled network, the Spearman correlation of learned span with hub rank is −0.11, −0.04 and −0.12 at N = 25, 100 and 400. The OLS coefficients on hub rank are −0.15, −0.14 and −0.24.
   - Frequency explains more, but not consistently. At N = 25 slow oscillators get the wider spans (ρ = −0.52); at N = 400 fast ones do (ρ = +0.31).
   - Per-seed values swing widely, so span is being used as a free tuning knob, not as a stable code for either property.
   - This test gives no support for reading height (as scale span) as hierarchy. (On the tiered network, tier and frequency are collinear, Spearman −0.92, so its OLS coefficients are not interpretable.)
4. **Learned placement still beats the hand-declared tiers by a wide margin** on both networks (decoupled: 0.49 / 0.30 / 0.25 against 0.71 / 0.60 / 0.51). The declared tier heights are harmful. That does not make learned placement better than an equally searched model without geometry.

## Decoupled network and matched-budget controls
- **Decoupled network (`--network decoupled`).** Same topology and tiers, but the 12 natural frequencies (4 slow, 4 mid, 4 fast) are spread across the tiers: tier 1 gets one slow and one fast; tier 2 gets slow, mid, mid, fast; tier 3 gets two of each. Tier and frequency then have rank correlation ≈ 0.04 (it is about −0.92 in the tiered network). Damping follows frequency, not tier. Here, "span tracks the hierarchy" and "span tracks the oscillator's own time scale" make different predictions. Each run reports Spearman correlations of span with hub rank and with ω, and standardized OLS coefficients of span on both.
- **Matched-budget controls.** Both get the same 24 parameters, the same 2-fold CV objective on training episodes and the same 301-evaluation CMA-ES as `obelisk_learned_place`:
  - `learned_place_sqrtG`: the same placement search, but the dynamics and readout use `√G` instead of the stiffness `L`. It tests whether the metric is what helps; overlap alone cannot see geometry (theory N1–N2).
  - `searched_diag_ssm`: no geometry. Twelve searched frequencies plus twelve write gains, starting at `complex_latent_ssm`'s operators, with the same soft-prior readout. It tests whether the search budget alone explains the gain. Its CMA step size is 0.3 rather than 1.0, because at 1.0 every perturbation was far worse than the start and the search never moved. That choice makes the control stronger, not weaker.

## How to Run
```bash
PYTHONPATH=. .venv/bin/python lab/_invalid/oscillator_network_benchmark/run.py --smoke
PYTHONPATH=. .venv/bin/python lab/_invalid/oscillator_network_benchmark/run.py                      # tiered -> results.json
PYTHONPATH=. .venv/bin/python lab/_invalid/oscillator_network_benchmark/run.py --network decoupled  # -> results_decoupled.json
```
