# Package fix for the three numerics defects of the flow test (tracker #28, stage 1)

```text
owner: ratchet          reviewer: starscream (fix-review.md)          tracker: #28
base: main 21d28b5 (protocol v3; the v3 run's record merged)       branch: claude/flow-test-run-f86d00
Will, 2026-10-25: "Yes: fix the three numerics defects, re-date the protocol, and rerun only the affected jobs."
changed: package/src/obelisk/polar.py, regions.py, flow.py (+ tests). No declared setting or threshold changed.
```

The three defects are those of `../RESULTS.md` (v3 run): R5, C10, and the C12 start-1 tent timeout. Every development check below uses hand-made or development configurations, or configurations recorded by the v3 run. The new code ran on protocol starts only in two places: the C12 start-1 tent pair, which the lead asked to have measured to completion, and the lone-cell, C0 and C11 jobs, whose outcomes v3 had already recorded. Those reruns were made to list what the fix moves; they are not the v4 rerun.

## Causes (one sentence each) and fixes

**(a) R5.** The sector's one-cell solid angle Ω(R) = √2·acos(1/R) + 2·asin(√(1+R²)/(√2R)) − π cancels two terms of size √(R−1) down to a value of size (R−1)^{3/2}. Its relative error was about 1e-15/(R−1)², it turned negative below R − 1 ≈ 1e-9 (−9.5e-9 at R = 1 + 4.4e-16), and `flow.drawn_gap` did not clamp while the reading did.
- *Fix:* below R = 1.1 (`polar.OMEGA_STABLE_BELOW`), Ω is summed as its exact power series in u = R² − 1. The coefficients are rational, derived from √2·atan(√u) − 2·atan(√(u/(2+u))) (`polar._omega_series`; c₀ = 1/12, c₁ = −11/160), 40 terms, no cancellation. Above R = 1.1 the original expression is kept, bit for bit.
- The tent and sweep closed forms have the same cancellation in E(R) = √(R²−1) − acos(1/R): −1.2e-16 at R = 1 + 1e-10, against +9.4e-16. Same treatment in the new `polar.tan_minus_angle`, used by `regions._e_fun` and `polar.shadow_gap_one_cell`.
- `flow.drawn_gap` now *is* `regions.drawing_gap` (one function, `regions._group_terms`). So the gap the flow descends and the gap a reading reports agree by construction, up to the reading's cone-volume round trip (≤ 1e-15).

**(b) C10.** Two causes:
- A covered cell's gradient was a central difference whose ±1e-4 stencil straddled the coverage edge, so it received part of its own pull while still covered.
- `flow._step_size` bounded only cells moving at the start of a step, so a cell pulled only at the midpoint moved up to 1.3 `max_step`.

*Fix:*
- `flow.gradient` sets a covered cell's gradient to exactly zero. Coverage is decided at the cell's own place by the new `regions.covered`, the same rule `essential` uses; `essential` now calls it.
- `flow.run` bounds every cell's move, dt·|v₁|, by the same reach dt was chosen with. If the midpoint velocity exceeds it, the step is shortened and the midpoint recomputed, at most 30 times (`STEP_BOUND_ITERATIONS`).
- The integrator is still explicit midpoint, with `max_step` and `fd_step` unchanged. When the bound does not bind, the step is the same as before, bit for bit.

**(c) C12 start-1 tent timeout.** Two cells at equal height drift apart in height by rounding (8e-11). That puts two z cuts 8e-11 apart, with about 48 Gauss nodes between them. There one section's inner disc is nearly a point (radius about 1e-9 at centre distance 1.17). The ray-disc hit test computed b² − (d² − (c·u)²), and its cancellation, about 1e-16·d², swamped b² ≈ 1e-18. So the hit was random, the radius jumped between 1.17 and 0.92 (real jumps, not ties), and the theta splitter recursed to its depth limit.
- *Fix:* for discs with b < 1e-7·d (`regions.NEAR_POINT`), the hit test uses the perpendicular distance c × u directly, which is accurate. Elsewhere the original expression is kept.
- The near-point floor case of v3's record (inner radii 0 and 1.7e-8) is the same mechanism.
- The threshold was first 1e-4, then 1e-6. At 1e-4 it changed C0 and C11 bits; at 1e-6 it still changed C11's. 1e-7 still leaves b² at least 100× above the cancellation noise.

## Before and after

| case | before (v3 package) | after |
|---|---|---|
| sector Ω at R = 1 + 4.4e-16 | −9.47e-9 | 0 |
| sector one-cell gap, landed cell (R = 1 + 4.4e-16, as in v3's R5 records), `drawn_gap` / reading | −2.357e-9 / 0 | 7.8e-25 / 0 (the reading's cone-volume round trip rounds it to 0) |
| sector one-cell gap at R − 1 = 1e-14, 1e-10, 1e-8 | −1.09e-9, −5.5e-12, 2.97e-13 | 8.3e-23, 8.3e-17, 8.3e-14 (≥ 0; the series) |
| tent E(R) at R − 1 = 1e-10 | −1.18e-16 | 9.43e-16 (u^{3/2}/3 to 1e-10) |
| development tucked pair (o (2.6, 0, 0.85), p (1.8, 0, 0.55)), largest move / reach | 1.298 (sector), 1.300 (sweep) | 1.0000 |
| covered cell 3e-5 inside o's tent edge: gradient | (0, 0, 0) by chance of the stencil | (0, 0, 0) by construction |
| C12 start 1 sweep path, step 40 / 45 / 57: tent pieces per volume | 166 370 / 523 852 / 530 522 | 1 312 / 1 306 / 1 296 |
| same, one tent volume | 17.8 / 56.9 / 34.9 s | 0.096 / 0.091 / 0.083 s; gaps bit-identical |
| near-equal heights test pair | 163 544 pieces, 17 s | 1 210 pieces, 0.09 s; value bit-identical |
| **C12 start 1, tent, run to completion** (`c12_1_tent.py`, final code) | timed out at 5400 s | **161 s** wall (160 s CPU), 172 steps, landed at t = 2.4057; separation 40° → 32.83°; largest increase 6.1e-9° |
| #21 report section J, tent pair to landing | 2182 s | 219 s (sweep 768 → 322 s) |
| long test suite | 3187 s | 881 s |

## A remaining C10 behaviour, not a package defect (needs the protocol owner's reading)

On the development tucked pair under the sector (`devchecks.py <package src>`, output `devchecks-output.txt`, final code), p is covered at the start of step 49. The covering cell then shrinks away, so **at the midpoint p is genuinely uncovered**: its margin is −4e-3, 40 times the old stencil. p moves under its own pull, by 0.0076, and ends the step *inside* o's region again. It is first uncovered at a step start two steps later.
- This is p riding o's shrinking boundary: the declared law plus the declared midpoint integrator, not the stencil.
- C10's clause, "first step at which p moves within one step of the first step at which p is uncovered", reads coverage at step starts only, so it can still miss by two on such a run.
- Whether C10 passes on the frozen start (3, 0, 0.9) / (2, 0, 0.6) under v4 is not known; I did not run it.
- The protocol owner may want to define "uncovered" to include the midpoint, or accept the two-step slack. That is a protocol question.

## What moved elsewhere (every number that changed, and why)

- **Unchanged, bit for bit:** C0 (all three drawings) and C11 tent and sector, recomputed on the fixed code (`other_compare-output.txt`); `flow.drawn_gap` arithmetic (it is the same sum); every section volume whose discs stay above 1e-7 of their centre distance; Ω and E above R = 1.1.
- **C11 sweep:** only the finer-step (5e-5) gradients, which C11 uses for its noise floor, changed by ≤ 3e-11. That is the equal-height pair (0.6, 0.9)/(0.6, 2.0), whose ±5e-5 height shift creates near-point discs.
- **Every lone-cell job** (C2, C5, the C6/C7 grid, C8, C9) changed, because every lone cell's closed form is evaluated near R = 1 before it lands (`lone_compare-output.json`, `lone_compare-stdout.txt`):
  - landing heights by at most 1.8e-10 (sector) and 1.6e-11 (tent and sweep);
  - landing times by at most 1.2e-6 relative (sector) and 3e-8 (tent and sweep);
  - no status changed;
  - C2 gradients by ≤ 9.7e-8 relative (33 of 100 starts, those with R < 1.1);
  - C5 sector ratios by up to 2.5e-5 relative (3.163684 → 3.163763 at h = 0.2; tent and sweep ≤ 1e-6). These are the old formula's errors at departure 1e-5;
  - C9 end points by ≤ 6e-11.
  - All of this is far inside every C2–C9 threshold. Whether a verdict could change: none is within orders of magnitude of its threshold in v3's numbers.
- **#21's report** (`report-output.txt`): every printed number identical except section K's landing time for cell c2, 0.369271383326589 → 0.369271386096377 (2.8e-9; a lone tent cell's landing, the E(R) series). Timings differ.
- **Sector** `drawing_rule`/`drawn_gap` for lone cells with R < 1.1: changed at the old formula's error level (relative 1e-15/(R−1)²).
- **Outside the protocol:** `obelisk.drawing` (its `shadow_closed` and `sector_closed` report columns) and `obelisk.worlds.planted` (one-cell shadow and sector sums) call `polar.shadow_gap_one_cell` and `polar.sector_gap_one_cell`. Their values change below R = 1.1 at the same sizes (review F5).

## Jobs of the protocol the fixes affect (for v4's rerun set)

| job family | affected? | through |
|---|---|---|
| C0 | **no**: bit-identical, verified | — |
| C11 tent, C11 sector | **no**: bit-identical, verified | — |
| C11 sweep | yes, noise-floor input only (≤ 3e-11) | near-point hit test |
| C2, C5, C6/C7 grid (`lone-*`), C8, C9, all drawings | yes, at the sizes above (verified) | near-surface Ω and E series |
| C10, all three drawings | **yes**, the intended change | covered gradient, step bound |
| C12, all 12 runs | yes | Ω/E series at landing; step bound (sector C12-1, C12-2 had overshoots in v3); near-point test (equal-height starts 1, 2, 4) |
| worlds, all 24, and so their readings and the seed-101 step-level checks | yes: every world lands cells, so its lone closed forms near R = 1 change at least at rounding level, and later steps follow. Sector worlds 102, 103, 105, 106, 107 and 109 also had move overshoots (≤ 1.0009×) that the step bound now shortens. | Ω/E series; step bound; near-point test |
| step-level checks for C10 and C12 | yes | follow their runs |
| R5 (in every reading) | yes, the intended change (sector entries) | Ω series; `drawn_gap` = `drawing_gap` |

So apart from C0 and C11 tent and sector, every job's numbers can change, mostly at rounding to 1e-6 relative. The intended changes are in C10, C12-1 tent (and its step check, the C1 tent strata), and R5. For v4 the protocol owner may want either the narrow set (C10, C12, their step checks, readings for R5) with the rest declared "unchanged to the printed precision", or simply a full rerun. The v3 run took 2.0 h and 4.8 core-hours; the full run should now be cheaper (the 1.5 h timeout job takes 161 s).

## Tests (verbatim summaries; outputs here)

- New modules, default (`run_tests.py test_polar test_regions test_flow test_flow_world`): `Ran 70 tests in 33.192s  OK (skipped=2)` (`tests-output.txt`).
- New modules, `OBELISK_LONG=1` (`run_tests.py`): `Ran 49 tests in 881.217s  OK` (`tests-long-output.txt`).
- All package tests, uninstalled: `Ran 179 tests  FAILED (failures=6, errors=13, skipped=31)` (`tests-all-output.txt`). The FAIL/ERROR set is identical to #21's recorded run: the CLI and installed-package tests.
- `python -m pytest package/tests --ignore=package/tests/repository` (venv, `PYTHONPATH` set to this worktree): `1 failed, 176 passed, 2 skipped, 38 subtests passed` (`pytest-output.txt`). The failure is the pre-existing editable-install example test. The repository folder still needs the outside `oversight` module.
- The six new tests, on the v3 package: 4 FAIL, 1 ERROR, and 1 passes (the covered-cell-at-the-edge gradient happened to be zero there for this stencil). On the fix: all 6 pass. New tests:
  - `test_polar.NearSurfaceSolidAngleTests` (2);
  - `test_flow.TrackerTwentyEightTests` (3): landed cell, covered-edge gradient, step reach;
  - `test_regions.NearPointSectionTests` (1).

## New blob ids

```text
regions.py 6fff659ebe70   flow.py 1d36daa85511   polar.py d18bc5f8dae6
window.py 7b034de22895   normalize.py df955819509d   cells.py d38ca69ad3b9   geometry.py bfa15e79a747
worlds/flow_world.py cb0d33e1a421   worlds/reading.py 47b0e0d817c6   (these six unchanged)
```

These are the blobs all checks above ran on (`blobs-at-checks.txt`), before review. The final ids, after the review's errata, are in the next section.

## Review (fix-review.md, starscream: pass with changes) and what changed

Starscream reproduced the three diagnoses on the old package and their absence on the new. It checked the two series against its own 80-digit evaluation at 318 values of R (worst relative error 6e-16 below R = 1.1; bit-identical at and above). It tried equal-height pairs with height offsets from 0 to 1e-5: the new code stays at 768–1 472 pieces, while the old code blew up up to 970 032. It confirmed C0 and C11 tent/sector bit-identity, reran C12 start 1 under the tent (138.5 s, same end state), and found no job wrongly marked unaffected. Errata:

- **F1 (for the lead to integrate):** the covered-cell gradient's zero is a *declared convention* at the coverage edge, not a consequence of the gap. With coincident cells it makes the motion depend on cell order: essential keeps the first, which moves, and the others are held. The comment in `flow.gradient` now says so. No frozen start has coincident cells; whether a world drifts into that case was not checked. This is a semantic choice in the law's implementation, so it goes to the lead and, if needed, to Will.
- **F2:** the old formula's error is about 1e-15/(R−1)², measured (3–9)e-16/(R−1)², not 1.5e-13/(R−1)²; corrected in `polar.py` and here.
- **F3:** the covered-edge test now uses an offset of 1e-6, where the v3 package gives (0, 0, −3.7e-7) and fails, and the fix gives zero.
- **F4:** `FlowRun.bound_exhausted` now counts steps where 30 shortenings did not bring every move within its reach. It is 0 on the development tucked pair under all three drawings and on C12 start 1 tent (141 s, 172 steps). The test asserts 0.
- **F5:** the 5e-16 meeting step at R = 1.1 is noted in `polar.py`; the consumers outside the protocol are listed above; the final blob ids are below.
- The long suite, #21's report and the job comparisons above ran on the pre-errata blobs. The errata change comments, the docstring, a test offset and the new counter only; no arithmetic changed.
- The default suite after the errata: `Ran 70 tests  OK (skipped=2)`.

**C10:** the review agrees the remaining "riding the boundary" behaviour is a protocol question. It recommends that the protocol owner write down the expected C10 outcome per drawing before the v4 run, and say whether "uncovered" includes midpoints. v3's sector C10 passed; under v4 it may fail the "within one step" clause for this reason alone.

## Final blob ids (after the review errata)

```text
regions.py 6fff659ebe70   flow.py 694ee7f4f492   polar.py 18dc8c661cb8
window.py 7b034de22895   normalize.py df955819509d   cells.py d38ca69ad3b9   geometry.py bfa15e79a747
worlds/flow_world.py cb0d33e1a421   worlds/reading.py 47b0e0d817c6
```
