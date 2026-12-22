Superseded by `records/runs/20261025-ident-test-v4/` on 2026-10-25 (rerun under protocol v4: COMPLETE, every block finished). The text below is left as written.
# Results: the identifiability measurement, design A (tracker #29): STOPPED at the noise-free check

```text
owner: ratchet          reviewer: starscream (review.md)          tracker: #29
protocol: records/runs/20261024-ident-protocol/PROTOCOL.md version 3 (main 3a53aa4)
driver: run_ident.py + ident_report.py at 6319950; starscream driver check pass with changes,
  re-check: all items pass except two report-only leftovers, applied before the run (driver-review.md)
started 2026-10-25T14:23:58-0500 (START.txt); ended 14:26:35 (run.log)
```

## Outcome

**STOPPED** (PROTOCOL §8.5) at check **F1**, after blocks J0 (grid build), J1 (the noise-free worlds), V1 and J2 (the noise-free scoring). By §9.4's stop propagation no later block started. **No trial with blur was scored**, so there is no error rate at any blur, no confusion matrix, no "windows needed for 5%", and no stop-rule (S1) outcome. A stopped run is a result, kept as a record (§8.4).

## What ran, and what passed

| check | result |
|---|---|
| pins, interpreter, `obelisk.flow` resolution (§2.5, §13) | OK: package regions 6fff659ebe70, flow 694ee7f4f492, polar 18dc8c661cb8, others as pinned; lik.py 28d99db2b2fc, build_cache.py 9f6ead3aa121, _load.py c7c55fb3b956 (run.log) |
| gate (§10) | OK: every listed row of the flow test rerun's `criteria.json` PASS (brief.md); its pinned blobs equal §2.5 |
| J0 grid build | 75,438 nodes (42,159 by quadrature) in 65.5 s wall (protocol: 65–70 s) |
| **V1(a)** 200 grid nodes recomputed by the package | **PASS**, 200/200 bit-identical |
| J1 truth: 600 D worlds + 75 G worlds, with their runs to landing | DONE, 225 jobs, no timeout |
| **V1(b)** forward model against every noise-free window | **PASS**: worst tent 6.3e-12, sweep 6.6e-12 (bound 1e-9), sector 1.8e-5 (bound 1e-4) |
| **V1(c)** 300 noisy starts, σ = 0.1, sector, against the package | **PASS**: worst 1.8e-5 (bound 1e-4) |
| **V1(d)** landing forecasts against the package's landing records | **PASS**: worst 1.5e-5 (bound 1e-4), 675 runs |
| J2 σ = 0: 225 scoring jobs | DONE |
| **F1(ii)** zero errors where the hypotheses are well separated | **PASS**: 0 errors in 8,088 separated windows and prefixes (clock, route, route_dep, landing) |
| **F1(i)** the true drawing's σ = 0 score is near zero | **FAIL**: 34 of 10,800 bounds exceeded. All are in the route and route_dep arms; clock and landing pass every bound |
| F2, F3 | no failure (every job DONE; payloads checked in every job) |

**The violations** (`state.json.gz` → `checks.F1.violations`, `diag_f1-output.txt`) are confined to three grid-stratum starts, all with departure 2.0:
- start 4 (height 0.1), under the sector and the sweep;
- start 9 (height 0.3), under the sector;
- start 19 (height 0.7), under the sweep.

In each, the true drawing's route-arm score is 4.6e-3² to 1.4e-2² in **one window**, against the bound (2e-3)². It is then carried into every longer prefix, which accounts for the 34 counts.

## Diagnosis (PROTOCOL §8.4: "V1 or F1 fails … diagnose before anything else")

**Cause:**
- The route arm (§5.3) follows each hypothesis's route from the start "until its arc length reaches |R₁ − R₀| + 3σ + 0.01". That is the straight-line distance between the two records plus a margin, which at σ = 0 is 0.01.
- In the violating windows the true cell is a far cell (departure 2.0) that turns sharply near the floor during the window: it reaches the floor (sector cases) or comes within about 0.001 of it (sweep cases; review F1). Its path is then longer than the straight line by **0.0157 to 0.0242**, more than the 0.01 margin.
- The true drawing's route is cut off before it reaches the true end record. The noise-free end then lies 4.6e-3 to 1.4e-2 from the truncated route, so F1(i)'s bound of 2e-3 is exceeded.

**Evidence** (`diag_f1.py`, from the noise-free records only):
- Within the four violating (start, truth) cases, the windows with arc − chord > 0.01 are exactly the windows whose route distance exceeds 2e-3: start 4 window 0 (sector 0.0238, sweep 0.0242), start 9 window 1 (sector 0.0157), start 19 window 2 (sweep 0.0165). Each window's path is measured on a run restarted at its record, as the records were made (review F2).
- Across all worlds, three more windows exceed the 0.01 margin without violating the bound: G starts 3, 9 and 14, all under the sweep (review F3). So a margin overrun is necessary for the failure but not sufficient.
- The reviewer's independent test: lengthening only the route's arc-length target, with records, integrator and sector grid unchanged, brings all four violations under the bound. Three fall to essentially zero, and start 4 under the sector to 8.4e-4. Two of the four are sweep cases, which do not use the sector grid.
- Under the tent, the same starts have arc − chord 0.001 and route distance 0.

**Attribution:**
- **Not the forward model and not the package:** V1(b), (c) and (d) pass, and the clock and landing arms meet every F1 bound.
- **Not the driver:** the route distances are `lik.route_distance`'s own (the pinned decision side, called unchanged), and they were reproduced outside the run by `diag_f1.py`.
- **It is the frozen route statistic:** its arc-length target, chord plus 3σ + 0.01, is too short for windows where the path turns sharply. This is a cause §8.4's list does not name, since it is neither the forward model, the driver nor the package. It is the declared statistic itself.
- The protocol anticipated corner cutting near floor contact of about 1.2e-3 (§5.5 item 6, review A3). That is the polyline being slightly off the true path. This is a different effect, 4 to 12 times larger: the route stopping before the end of the path. The polyline offset alone, with no truncation, reaches 1.81e-3 in these worlds (review F5). That is above the anticipated 1.2e-3 and within 10% of F1's 2e-3 bound.
- **The truncation also changed decisions at zero blur.** On the grid stratum, the route arm decided wrongly in 3 of 75 trials at n = 1, and route_dep the same. On the default stratum, route made 0 errors in 600.
- F1 did its job. It is the check §8.3 lists for "a bug in the route, route_dep or landing arm".

**What would fix it** (for the protocol's owner; a new version, not mine to change):
- Lengthen the route arm's target so that a route can reach the end of a turning path. For example, a margin scaled to the step, or the arc length capped by the path to landing. Trade-off: a longer route also makes it easier for a wrong drawing's route to pass near the end point (review F6). And because the polyline offset alone reaches 1.81e-3, lengthening alone would pass F1 only narrowly.
- Or exempt from F1(i) the windows the record labels non-informative, while keeping the arm's statistic. This would **not** cover start 19 under the sweep: that window never reaches the floor and is labelled informative (review F1). It also leaves the route arm's statistic biased on exactly the windows where cells turn.
- Either is a criterion or rule change, and per §8.5 needs a new protocol version with a dated reason.

## Budget (PROTOCOL §9.4)

| | cap / estimate | measured |
|---|---|---|
| wall | cap 2 h; estimate about 25 min for the whole run | **157 s** (J0–J2, then stopped) |
| CPU | reported, not capped; estimate about 1.85 core-hours for the whole run | **0.16 core-hours**: parent 49 s, reaped children 526 s, including the grid build's workers and the 5 scoring workers |

Nothing hit a timeout or the cap. All 450 jobs that ran ended DONE.

## What this does and does not establish

- **Established:**
  - The forward model reproduces the pinned package on every noise-free window of the run's worlds (V1).
  - The sector grid matches the package.
  - With no blur, every arm decides correctly wherever the hypotheses are well separated (F1(ii), 8,088 checks).
  - The clock and landing arms score the truth at zero.
  - All of this is software fidelity (§8.1, kind F), not a measurement.
- **Not established:** anything Will asked to have measured. How much blur the identification survives is unmeasured, because the run stopped before any blurred trial was scored.
- No error rate of any arm on any blurred record of the run's starts has been computed. The only decisions formed were the noise-free ones of J2, which F1 prescribes.
- Nothing is adopted. Nothing here is about real systems or which drawing is right.
- `flow.LAW_STATUS` is still stale on "not ruled by Will". The current status is W-030's scope (PROTOCOL §0).

## Files

- `run.log`, `START.txt`, `run-stdout.txt`.
- `state.json.gz`: checks, job statuses, noise-free worlds and labels.
- `out/`: one gzip JSON per job, with the parent's id maps.
- `report.json` and `report.md`: generated. For this stopped run they carry the checks and the **zero-blur** decision tables (review F4). Those are F1's inputs, not the measurement. They include landing-arm errors of 30/600 (default) and 18/75 (grid) on starts whose landing places are too close to tell apart; F1(ii) does not require zero errors on those starts.
- `diag_f1.py` and `diag_f1-output.txt`: the diagnosis.
- `brief.md`, `driver-review.md`.
- The sector grid built in J0 is in `work/` and is not committed (3 MB; rebuilt by every run).

## Review (review.md, starscream: pass with changes) and what changed

Starscream confirmed the stop, the V1 numbers, the F1 counts and the budget. It recomputed all 6,750 zero-blur route window scores under the true drawing, and they are bit-identical to the in-job scores, which rules out a driver error in passing records or σ. It confirmed the cause by lengthening only the route target. Errata applied above:

- **F1:** "reaches the floor and slides" corrected to a sharp turn near the floor. The exemption fix would not cover start 19.
- **F2:** `diag_f1.py` now measures each window on a run restarted at its record (figures 0.0157 and 0.0165).
- **F3:** "exactly the windows" limited to the four cases. Three non-violating sweep windows also exceed the margin.
- **F4:** the zero-blur decision changes and the report's zero-blur tables are stated.
- **F5:** "4 to 12 times"; the polyline offset alone reaches 1.81e-3.
- **F6:** the lengthening fix's trade-off is stated.
- Attribution: a cause §8.4 does not list (the declared statistic).

No outcome moved: STOPPED at F1.
