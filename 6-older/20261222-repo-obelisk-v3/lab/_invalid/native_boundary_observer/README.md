# Native boundary observer: tracking a hidden kick through cell readings

**Status: explore, manifest verdict `INVALID` (quarantined under `lab/_invalid/`): a component benchmark, not sufficient to validate the full model.** It has the same gaps Will named for the oscillator and umpire benchmarks (2026-11-22):
- the 12 cells were hand-laid, not drawn from a populated expression space;
- there is no role for A or the apex;
- the interior field was never read at a location;
- there is no `[R-025]` feedback, L2 gate or L3 readout.

Here the earlier `NULL` label and the manifest's `INVALID` both mean "not admitted as a full Obelisk test"; the manifest's `INVALID` is the current status, and it claims no ceiling break. The component results below still stand for the estimator they actually ran: one fixed-gain estimator on a 12-cell `G`. They include the negative result that this update loses to an equally informed Kalman filter.

**Original status: explore, negative result.** Synthetic. The source is simulated from the same equations, except in the mismatch arm. Run with `.venv/bin/python lab/_invalid/native_boundary_observer/run.py` (about 10 s). Numbers are in `results.json`.

## Findings first

1. **The implementation is consistent.** Relabeling every cell consistently changes no metric (difference `7e-16`).
2. **R4 holds on the real 12-cell model.** `G` has the mirror symmetry `θ → −θ` to `2e-16`.
   - Two kicks that are mirror images (cell at `π/2` vs `3π/2`) give readings that agree to `4e-15` on every mirror-fixed cell, at all 40 stages. A single cell at `π/2` separates them by 0.56.
   - Observation rank is 24 of 24 real dimensions with all cells, and 18 with the six mirror-fixed cells.
   - Restricting the observer to those cells costs real accuracy: pre-kick error 0.144 vs 0.111.
3. **The current reciprocal update loses substantially to an equally informed Kalman filter.** Both learners use the same geometry, readings, action set and budget, and both use uncertainty-based probe choice.
   - It wins 1 of 30 runs in the matched model and 1 of 30 under model mismatch.
   - Its prediction error is about twice Kalman's: 0.098 vs 0.047 before the kick, 0.117 vs 0.079 in the 30 steps after.
   - Its Gaussian log score is lower: 0.64 vs 1.55 before the kick, −0.35 vs 0.29 after.
   - **Why:** the engine update is exactly a Kalman update with a fixed prior covariance `ηI` on `Re a` and zero on `Im a` (checked to `2e-16`).
   - **What that does and does not imply:** between kicks the model is linear with Gaussian noise, and there Kalman gives the best conditional estimate of the state. That guarantee does not cover the whole episode. The kick's sign, cell and timing make the true state a mixture, not one Gaussian, and greedy sensor choice is not optimal over a whole episode. So this run shows that this observer loses this benchmark. It does not show that every learner or sensing policy built on the native representation must lose.
4. **The probe schedule is fixed in advance.** The covariance update does not depend on the returned values, so the adaptive schedule is the same with every reading zeroed: 60 of 60 runs, both learners. This is **uncertainty-based sensor scheduling**. It beats round-robin in 24 of 30 runs for the reciprocal observer and 19 of 30 for Kalman. It is not adaptation to what the readings reveal.
5. **What Kalman gives up: write-back through the read cell's own footprint.** For the reciprocal observer, the interior correction lies in the read cell's footprint `B e_i` (off-footprint fraction `9e-15`, Theorem R1). For Kalman, 93% of it lies outside, because the covariance spreads the correction to other cells. Both keep the pairing `x = Q a` automatically, since both store `a`. Being local is a structural property, not an accuracy gain on this task.
6. **Native operator alignment showed no large effect here, except through its symmetry.** Rotating `G` to `O G Oᵀ` (same spectrum, ports fixed) moves the main metrics by under 10%. The one large change: the mirror-fixed subset stops being blind (0.106 vs 0.144), because the rotation removes the symmetry. Here this changes the simulated system along with the observer, so it measures how hard each system is, not which representation is better. It does not rule out alignment effects in other tasks.
7. **Model mismatch, with comparable tuning.** The true widths are 0.20, and both learners assume 0.16.
   - **Tuning:** each learner got one knob tuned on the same 10 separate seeds: the reciprocal trust η (0.01), and Kalman's process-noise inflation (×5).
   - **Accuracy:** Kalman still predicts better, 0.061 vs 0.109 pre-kick, with log score 1.27 vs 0.26.
   - **Calibration:** the earlier "reciprocal stays calibrated, Kalman does not" contrast was mostly an untuned-Kalman artifact. With inflation, Kalman's pre-kick normalized innovation is 0.51 (conservative), and the reciprocal observer's is 1.09.
   - That number is the pre-kick normalized innovation squared only. It checks one consistency property of the predicted readings, not full calibration of the state estimate.

**Verdict.**
- **Pass:** the mechanism and identifiability claims.
- **Fail:** the advantage claim for the current reciprocal update on this benchmark.
- **Not tested:** response-dependent adaptation and native write actions. The schedule here is fixed in advance, and the only action is choosing which cell to read.

## Construction (what each result used)

| Piece | Choice | Source |
|---|---|---|
| Cells | 12 smooth native profiles: height pairs (0.42,0.12), (0.68,0.34), (0.88,0.59) × angles 0, π/2, π, 3π/2 | `engine/coherent_bridge/smooth_profiles.py` |
| Gram `G` | Genuine cone quadrature, cond 38.8 | same |
| Evolution law (declared) | Coherent bridge `a ↦ e^{−iωΔτ√G} a`, ω = 1, Δτ = 0.25 (an algorithm step, not physical time). Stiffness `L` is not tested | `coherent-polar-bridge.md` |
| Readout (declared) | One real native return `Re(S a)_i` per step, Gaussian noise σ = 0.02. A declared amplitude return, not a quantum measurement with backaction | `reciprocal-observer.md` §1 |
| Process noise | Isotropic, variance `1e-4` per real component per step | declared |
| Hidden unknown | State `a`, plus one kick `a_k += ±0.6` at a hidden step in [40, 60) and a hidden cell `k` | declared |
| Reciprocal learner | `ReciprocalObserver` (engine update, unchanged). η tuned on 10 separate seeds: 0.002 matched, 0.01 mismatch | `engine/coherent_bridge/reciprocal.py` |
| Probe choice | The cell minimizing the learner's own tracked posterior error trace. For the reciprocal observer this is a Joseph-form covariance of its fixed-gain update. That covariance is an **addition**: the observer carries none, and its implied `ηI` makes all cells look identical (`G_ii = 1`) | `run.py` |
| Kalman learner | Same real 24-dim model, same readings, actions and budget. Process-noise inflation tuned on the same separate seeds under mismatch | `run.py` |

**Metrics.**
- **Held-out response prediction:** RMS error of every cell's noiseless return at each step, taken before that step's reading.
- **Gaussian log score:** of every cell's reading, under the learner's predictive mean and variance.
- **Pre-kick NIS:** normalized innovation squared, averaged before the kick.
- **Recovery:** steps after the kick until prediction RMSE is under the common threshold 0.12.

## Arms (30 evaluation seeds, means; matched model)

| Arm | pre-kick RMSE | 10 after | 30 after | log score pre / post | recovery (median) | pre-kick NIS |
|---|---|---|---|---|---|---|
| R round-robin | 0.111 | 0.149 | 0.127 | 0.62 / −0.04 | 4 | 0.97 |
| R scheduled | 0.098 | 0.136 | 0.117 | 0.64 / −0.35 | 3 | 1.02 |
| K round-robin | 0.053 | 0.112 | 0.083 | 1.48 / 0.30 | 3 | 0.94 |
| K scheduled | 0.047 | 0.106 | 0.079 | 1.55 / 0.29 | 3 | 1.01 |
| R mirror-fixed cells only | 0.144 | 0.174 | 0.161 | 0.35 / −0.24 | 8 | 1.10 |
| K mirror-fixed cells only | 0.112 | 0.151 | 0.136 | 1.06 / 0.32 | 3 | 1.06 |

The matched-spectrum rotation and the mismatch arm are in `results.json`.

## What this does not settle

- **Response-dependent adaptation.** The probe schedule here is fixed in advance. A schedule that reacts to readings needs a model whose uncertainty depends on the data: a mixture over kick hypotheses, or unknown parameters.
- **Native write actions.** In a known linear model, a drive through a footprint adds no information about the state, so writes are left out. They matter once the effect of an action is itself unknown. That is the follow-up in [`../native_action_response/protocol.md`](../../native_action_response/protocol.md).
- **Independent data.** A stronger advantage claim needs a source from independent dynamics or external measurements.
- **No 3D Hilbert replay yet;** required before this moves to `completed` (`[R-028]`).
