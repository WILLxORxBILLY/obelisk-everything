# Intel lab sensor outage: protocol

> **Revision 2 (2026-11-22, after `[R-037]`, before any dev or test score).** Revision 1 set activation from mote silence through an external gate (`α_i = 0` after `gate_bins` silent bins, via `adapt(new_alpha)`). `[R-037]` retired that gate. Activation is now read from the state, `I_i = Tr(R E_i)`, by the engine. A withheld or missing reading is simply absent from the observation mask. The `obelisk_nogate` arm and the `gate_bins` search dimension are removed. The revision-1 dev run died before writing any result (parent process lost), so no score from it exists.

**Status: frozen before any test-day score.** This file and `run.py` are sealed with `python3 tools/seal.py lab/intel_sensor_outage` after the dev phase and before `run.py --phase test`. `run.py --phase test` refuses to run if either file has changed since sealing.

**What a test day was before sealing:** the per-day mote coverage counts of the raw file, used only to choose the window. No model was run on test days, and no test-day error was computed.

## 1. Data

**Source.** The Intel Berkeley Research Lab deployment, <http://db.csail.mit.edu/labdata/labdata.html> (served over https):

| File | Size | sha256 |
|---|---|---|
| `data.txt.gz` | 34,422,518 B | `d99288c8f406ca6604d359ceaa0d8adfffa79e7095061a1e27dc4399f48c7225` |
| `mote_locs.txt` | 552 B | `3865c0263110c24c40e3377690cecaa552e0575cf56cdb9f5f8bd17130b6bf04` |

The raw files and the derived grid stay outside git, under `/tmp/intel_lab_raw` and `/tmp/intel_lab_work/grid.npz`.

**Preparation** (`prepare.py`):
- Readings are dropped if the temperature is outside [5, 45] °C or the voltage is below 2.3 V.
- Each mote's 10-minute bin is the median of its remaining readings. An empty bin is missing.
- Window: 2004-02-28 00:00 to 2004-03-18 23:50, as logged. That is 2,880 bins.
- 52 motes have both a location and data.

**Chronological splits.** Every method runs causally from bin 0: it sees bin `t` only at step `t`, and nothing after the end of the split it is being scored on.

| Split | Days | Use |
|---|---|---|
| dev-train | Feb 28 – Mar 4 (days 0–5) | Every tuning choice. Per-mote means `μ_i`. |
| dev-val | Mar 5 – Mar 8 (days 6–9) | Gate H0. Dev-calibrated σ for the NLL. |
| test (sealed) | Mar 9 – Mar 18 (days 10–19) | Scored once. |

## 2. Tasks

1. **Whole-mote outage recovery (nowcast)**, metrics `out20` and `out40`.
   - Each day has four 4-hour blocks, starting at 00:00, 06:00, 12:00 and 18:00.
   - In each block, a seeded random mote and its nearest neighbours are withheld: 10 motes (20%) or 21 motes (40%).
   - Seed: `[20261122, 20 or 40, day, block]`.
   - The withheld readings are never shown to the method.
   - Score: RMSE of the estimate at step `t` against the true reading, over withheld mote-bins that have a reading.
2. **Forecasts**, metrics `f1` and `f3`. With no scheduled outage, the 1-step (10 min) and 3-step (30 min) ahead prediction made after bin `t` is scored against the reading at `t+h`, for every mote that has one.

**Secondary metrics.**
- Gaussian NLL on test. σ for each (method, metric) is that method's dev-val RMSE.
- The tuning and gate objective `J` is the mean of the four RMSEs.

## 3. Obelisk arms

All Obelisk arms use `engine.coherent_bridge.obelisk_system.ObeliskSystem` with no local wrapper. No Obelisk number is reported unless `construction_audit()["valid_obelisk_run"]` is True. `run.py` asserts this.

| Element | How it is invoked |
|---|---|
| A (`[R-001]`) | `axiom` = heat conduction makes lab temperature one continuous field that each mote expresses at its location. Apex role: the room centroid maps toward the apex. |
| Cells (`[R-033]`, `[R-034]`) | One `SmoothCell` per mote: two setpoints, a native 3D profile, the genuine cone quadrature. |
| Placement (`[R-027]`) | A chart from the mote's floor position: floor angle → azimuth θ, floor radius → depth `D_a = D0 + D1 ρ`, shared departure `dep`, widths `s_t`, `s_y`. Its parameters are chosen on dev-train within the search budget. `placement_source = "learned"` in this sense only: a searched chart, not a free embedding. |
| Two fields, joint state | `R = η ρ` and `Ω = W R Wᵀ`, carried by the engine. Pairing leakage is audited. |
| Bridge propagation | Each bin, `sys.evolve(u = 1/6 h, H_θ, γ)` with `H_θ = θ0 Π + θ1 L_norm` (`build_hamiltonian`). Forecasts are further `evolve` steps from the current state, then readout. There is no learned map from state to output. |
| R-025 feedback / reciprocal observer | `sys.reciprocal_update(observed active cells, T − μ, η, r)`: native returns `Re(S a)_i`, write-back through the observed cells' own footprints. |
| L2 activation (`[R-037]`, `[R-026]`) | Read from the state by the engine: `I_i = Tr(R E_i)`, through `activation()`, which `query_exterior_cells` and `reciprocal_update` call. Only cells the state has activated read and write; readings at unactivated cells come back silent. The data never switch cells on or off. The initial state is the constructor's uniform direction `Π1`, scaled by `1e-3`. A zero state would activate no cell, and activation does not depend on scale. Silent readings and inactive cell-steps are reported. |
| Interior field | A mote that is not observed now, or whose cell is not activated, is read from the interior field: `c · Re x(q_i)` at its cell's partner point `Φ(P_i)` (`query_interior_field`). Observed, active motes read the exterior native return (`query_exterior_cells`). |
| L3 | `sys.readout()` at the end of each run. The departure, span, roughness, `N_eff` and `C_rel` are reported, not scored. |

**Engine note (revision 1, not used now).** `adapt()` stores the transferred state as `ρ` with `amplitude = None`, so a later `reciprocal_update` takes the leading eigenvector, whose global phase is arbitrary. This run never calls `adapt()`.

**Arms**

| Arm | What it is |
|---|---|
| `obelisk` | The full arm above. |
| `obelisk_H0` | The same, with `H_θ = 0`: damping only, no coherent propagation. |
| `untied` | Untied ablation. Reads like `obelisk`, but writes `δa_i = η v_i` on the observed cells' own coordinates, with `v = (r I + η S_MM)⁻¹ ν`, instead of `η S Mᵀ v`. It bypasses `reciprocal_update`, so the engine audit marks it **not a valid Obelisk run** by construction. It is reported as an ablation only. |

**Rival geometries (30° and 60° cones, cylinder twin, flat slab): not run.** `ObeliskSystem` builds only the 45° canon cone and has no host parameter. Running rivals would need a separate wrapper, which Will ruled out on 2026-11-22. Cone-derived rivals are also construction-relative (`[R-021]`).

## 4. Baselines

Every baseline uses the same per-mote dev-train means `μ_i` and the same masks.

| Baseline | Construction |
|---|---|
| `static_kernel` (Gate H0) | Gaussian-kernel (Nadaraya–Watson) interpolation of the current anomalies from the observed motes, using physical distance with a ridge `λ`. Forecasts are persistence. No propagation. |
| `gp_kalman` | Spatially coupled Kalman filter, `x ← φx + w`, with `Q = q (C + nug I)`. `C` is either a squared-exponential GP kernel in physical distance or the inverse of a k-NN graph Laplacian; the kind is part of the search. This is the real-valued GP/graph baseline. |
| `diag_kalman` | Independent per-mote local-level Kalman filter: no spatial coupling. |
| `climatology` | `μ_i` alone. Reference only. |

**Budget.** Each tuned method (the 3 Obelisk-type arms and the 3 tuned baselines) gets **40 seeded random configurations** on dev-train and keeps the best `J`.

## 5. Decisions (pre-registered)

**Gate H0.** On dev-val, `J(obelisk) ≤ J(static_kernel) − 0.005 °C`. Also reported: whether `obelisk` beats `obelisk_H0` by the same margin.
- If the gate fails, no claim that propagation helps is made.
- The test is still scored once, for the record.

**Test comparisons.** Paired day-block bootstrap over the 10 test days, with 5,000 resamples and 99% intervals. Each comparison is `J(obelisk) − J(rival)`, with each metric reported separately.

| Hypothesis | Comparison |
|---|---|
| H1 | `obelisk` vs `gp_kalman` |
| H2 | `obelisk` vs `diag_kalman` and vs `static_kernel` |
| H3 (tying) | `obelisk` vs `untied` |
| H4 (secondary) | Propagation (`obelisk` vs `obelisk_H0`) |

**Verdict**

| Verdict | Condition |
|---|---|
| `PASS` | Gate H0 holds, and `obelisk` beats all three tuned baselines on `J` with the interval below 0. |
| `FAIL` | Any tuned baseline beats `obelisk` on `J` with the interval above 0. |
| `MIXED` | It splits. |
| `NULL` | Anything else. |
