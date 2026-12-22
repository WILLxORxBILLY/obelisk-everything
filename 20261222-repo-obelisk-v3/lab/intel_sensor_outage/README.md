# Intel lab sensor outage: ObeliskSystem on real spatiotemporal temperature data

**Verdict: FAIL.** All three tuned baselines beat the Obelisk arm on the pooled objective `J` on the sealed test days, with 99% intervals excluding 0 (per-metric exceptions: `diag_kalman` on `out20` and `out40`, see finding 1). Gate H0 also failed on dev: the arm did not beat static spatial-kernel interpolation.

- Real data: 52 motes, 10-minute bins, 2004-02-28 to 03-18.
- Dev-train: 6 days. Dev-val: 4 days. Test: 10 days, scored once after sealing (`seal.sha256`, seal digest `f955b5e0…`).
- Numbers: `results.json`. Design: `protocol.md` (revision 2). Rerun: `prepare.py`, then `run.py --phase dev`, then `run.py --phase test`. **A rerun now fails the engine-hash assertion; see "Engine state" below.**

## Findings first

1. **Obelisk loses to every tuned baseline on the pooled objective `J`; per-metric, two comparisons are not significant.** On test, the four-metric mean RMSE `J` is 1.485 °C:

   | Baseline | Its `J` | Obelisk − baseline | 99% interval |
   |---|---|---|---|
   | GP / graph Kalman | 0.883 | +0.60 | [+0.32, +0.86] |
   | Static spatial-kernel interpolation | 0.973 | +0.51 | [+0.23, +0.79] |
   | Uncoupled per-mote Kalman | 1.251 | +0.23 | [+0.08, +0.42] |

   It beats only climatology: 2.836, difference −1.35.

   Per-metric 99% intervals (`results.json` → `test_obelisk_minus_rival`; positive means Obelisk is worse). Obelisk is significantly worse than GP / graph Kalman and than static kernel interpolation on all four metrics. Against `diag_kalman`, `J`, `f1` (+0.44 [+0.27, +0.77]) and `f3` (+0.31 [+0.18, +0.62]) are significantly worse, but outage recovery is not: `out20` is a tie (+0.009 [−0.32, +0.27]) and the `out40` interval includes 0 (+0.17 [−0.04, +0.30]). So "loses to every tuned baseline" holds for `J` and for the forecasts, not for `diag_kalman` on outage recovery.
2. **Gate H0 failed on dev.** On dev-val, Obelisk `J` was 1.649 against 0.921 for static kernel interpolation; it needed to beat the kernel by 0.005. The propagated field is worse than interpolating the current readings with no dynamics at all.
3. **Inside Obelisk, propagation helps outage recovery but hurts forecasts.** Against the same arm with `H = 0` (damping only):
   - `J`: −0.48 [−0.77, −0.28].
   - Outage recovery: `out20` −1.39 and `out40` −0.97.
   - Forecasts: `f1` +0.21 and `f3` +0.24, with intervals excluding 0, so `H = 0` forecasts better. The tuned coherent rotation (`θ0 = 0.16 rad/h`, period ≈ 38 h, `θ1 = 0.70`) does not match the lab's diurnal cycle.
4. **Reciprocal tying beats the untied write.**
   - `J`: −0.35 [−0.53, −0.19].
   - Outage recovery: `out20` −0.69, `out40` −0.60.
   - Forecasts: `f1` ties at +0.01 [−0.06, +0.08]; `f3` −0.14.

   This is the one comparison that favours the Obelisk construction. It is internal (H3), not against a baseline.
5. **Where Obelisk is weakest: short-horizon forecasts.**
   - `f1`: Obelisk 0.887 °C. Static persistence 0.423, per-mote Kalman 0.444, GP Kalman 0.537.
   - Outage recovery: `out20` 1.72 against GP Kalman's 0.97; `out40` 2.12 against 1.10.
   - The dev-calibrated Gaussian NLL ranks the arms the same way (table below).
6. **State-derived activation (`[R-037]`) almost never switched a cell off.**
   - Tuned arm on test: 0 silent readings and 0 inactive cell-steps in every scenario.
   - `H = 0` arm: 22–32 silent readings per scenario.
   - So L2 activation was live in the loop but did not shape the outage handling here. Outages were handled by the observation mask plus the interior-field read.

### Test results (°C RMSE; NLL uses each method's dev-val RMSE as σ)

| Method | `J` | out20 | out40 | f1 | f3 | NLL out20 / out40 / f1 / f3 |
|---|---|---|---|---|---|---|
| **obelisk** | 1.485 | 1.721 | 2.116 | 0.887 | 1.216 | 2.02 / 2.17 / 1.30 / 1.61 |
| obelisk_H0 (`H = 0`) | 1.963 | 3.111 | 3.082 | 0.680 | 0.980 | 2.55 / 2.55 / 1.04 / 1.40 |
| untied (ablation, not an Obelisk run) | 1.839 | 2.409 | 2.714 | 0.880 | 1.352 | 2.40 / 2.44 / 1.29 / 1.72 |
| static_kernel (Gate H0) | 0.973 | 1.188 | 1.456 | 0.423 | 0.823 | 1.59 / 1.81 / 0.59 / 1.22 |
| gp_kalman (graph Laplacian, k = 3, chosen by search) | **0.883** | **0.969** | **1.095** | 0.537 | 0.932 | 1.43 / 1.54 / 0.81 / 1.35 |
| diag_kalman | 1.251 | 1.712 | 1.945 | 0.444 | 0.902 | 2.11 / 2.11 / 0.61 / 1.32 |
| climatology | 2.836 | 2.525 | 2.781 | 3.020 | 3.020 | 2.43 / 2.47 / 2.55 / 2.55 |

Per-metric bootstrap intervals for every pair are in `results.json` → `test_obelisk_minus_rival`. Dev-val numbers are under `val`.

## The "Obelisk actually used" preflight

| Check | Status |
|---|---|
| 1. Bridge propagation makes the forecast | **Yes.** Each bin, `ObeliskSystem.evolve(u = 1/6 h, H_θ = θ0 Π + θ1 L_norm, γ)`. Forecasts are further `evolve` steps, then `query_exterior_cells` / `query_interior_field`. No dense `X @ W` head; one readout gain `c` for interior reads. |
| 2. Interior field is actually used | **Yes.** Withheld motes are read as `c · Re x(q)` at their cell's partner point `Φ(P)` (`query_interior_field`, `x = Q a`). Writes go through `reciprocal_update`, which writes back through the observed cells' own footprints. Outages are the observation mask. Activation is read from the state (`[R-037]`), not supplied. |
| 3. Rival geometries through the same pipeline | **Not run.** `ObeliskSystem` builds only the 45° canon cone and has no host parameter. Running the 30°/60° cones, cylinder twin and flat slab would need a separate wrapper, which Will ruled out. Cone-derived rivals are also construction-relative (`[R-021]`). |
| 4. Matched-budget non-Obelisk baselines | **Yes.** 40 seeded configurations each on dev-train, the same chronological, causal splits and the same masks: static kernel (Gate H0), GP / graph-Laplacian Kalman, per-mote Kalman. The untied ablation got the same budget. |
| Engine audit | `construction_audit(n_scored_predictions=…)["valid_obelisk_run"]` is True for `obelisk` and `obelisk_H0` in every scenario, on dev-val and test. `run.py` asserts this before writing any result. Predictions issued: 2× the number scored, since both readouts are evaluated at every step. |

## What each Obelisk result used, and what it left out

| Element | Used? | How |
|---|---|---|
| A (`[R-001]`) | Declared | `axiom`: heat conduction makes lab temperature one continuous field. Apex role: the room centroid maps toward the apex. A does not otherwise enter the dynamics or the readout. |
| Two-setpoint native cells (`[R-033]`, `[R-034]`) | Yes | One `SmoothCell` per mote. Selected chart: `D_a = 0.215 + 0.365 ρ`, departure 0.325. 5 wide-span cells. |
| Placement (`[R-027]`) | Weakly | A seven-parameter chart (`D0`, `D1`, `dep`, `s_t`, `s_y` set placement and widths) from physical floor coordinates, searched on dev-train. Not a free learned embedding. |
| Paired state `R = ηρ`, `Ω = W R Wᵀ` | Yes (engine) | Pairing leakage is audited and stays below 1e-9. Phase is live: `max_phase_imag_norm` is 15.3–16.8 on test (`obelisk_extras_test`; about 14 on dev-val). |
| R-025 feedback | Via the reciprocal observer | The engine's new `relax_footprints` loop was **not** used. It accumulates evidence without forgetting, so its equilibrium is a long-run average per cell, which cannot follow a field that changes over the day. |
| L2 activation (`[R-037]`) | Yes, but almost never binding | See finding 6. |
| L3 | Reported, not scored | Tuned arm, end of test (`obelisk_extras_test`): mean departure 0.325, `N_eff` 8.6 (forecast), 8.6 (out20), 7.8 (out40), relative-entropy coherence 2.79 / 2.80 / 2.75. (An earlier version of this README quoted the dev-val values, `N_eff` ≈ 23 and coherence ≈ 3.4, as test values; those are in `obelisk_extras_val`.) |
| Instruments, `fire_cell`, `observe` | Not used | Readings are continuous temperatures. A categorical or Born-rule readout was not part of this design. |

## History (no score was seen before the protocol was fixed)

1. **Revision 1** gated cells by mote silence through `adapt(new_alpha)`. Its dev run died with no output (parent process lost), and `[R-037]` then removed that gate.
2. **Revision 2** reads activation from the state. Its first dev run finished tuning, then stopped on the audit assert: a concurrent, uncommitted engine edit had added the `n_scored_predictions` requirement.
3. `run.py` was updated to declare the count and to pin the hash of `obelisk_system.py` (`engine_sha256` in `results.json`). The dev phase was then rerun from scratch on that engine.
4. The test phase checked the seal and the engine hash before scoring.

**Engine state (reproducibility limitation).** `engine/coherent_bridge/obelisk_system.py` was uncommitted, being edited by another session, when these numbers were produced. `results.json` pins its sha256 (`engine_sha256` = `5c11243b…`), but that working-tree state was never committed: it matches no commit of that file in git history (checked against every commit that touched it). `seal.sha256` covers only `protocol.md` and `run.py`, not the engine. Consequently a rerun of `run.py --phase test` on any current checkout fails the `engine_sha256` assertion (`run.py` line 460), and the saved `results.json` cannot be regenerated bit-for-bit from git. The nearest commit before the run is `4ddab8e` (R-037, 2026-11-22 14:01; the experiment was committed in `6f0b57a` at 14:25), so the run most likely used `4ddab8e` plus uncommitted edits; this is an inference from timestamps, not verified. The next engine commit, `4a020be`, adds the Gaussian coherent-mixture state and is a later, different engine. Treat `results.json` as the record; do not expect a rerun to reproduce it.

## Not done

- **No 3D Hilbert replay (`[R-028]`)**, so the status stays `sealed`, not `completed`.
- **No rival geometries** (see the preflight table).
- **The interior-read gain `c` and the chart** were searched jointly with the dynamics. A failure here does not separate "the chart is poor" from "the dynamics are poor". The `H = 0` and untied ablations isolate only the propagation and the tying.
