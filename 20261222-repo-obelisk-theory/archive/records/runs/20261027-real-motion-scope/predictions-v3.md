# Predictions for timescale_check_v3.py (tracker #43), to be committed before it runs

Written by quintus-prime on 2026-10-27 after starscream's recheck (review.md, "Recheck", R1 and R3).

**Order.** This file is to be committed by the lead in its own commit before `timescale_check_v3.py`
is run. The run prints this file's sha256, the HEAD commit, and the commit that last touched this
file, and says "NOT COMMITTED" if there is none. Nothing in v3 has been run.

**What was computed before writing (disclosed).** Noise-free planning figures only, on the same D
seeds 0-59: the least-squares straight-line residual SSE_L of the true rule paths, with no blur,
divided by sigma^2. That is the noncentrality of G1's statistic under true motion. The script for it
is a scratch file outside the repository. Its figures (SSE_L / sigma^2):

| motion | windows | tent: q10 / median / q90 at 0.01 | sector | sweep | medians at 0.03 (tent, sector, sweep) |
|---|---|---|---|---|---|
| equal pace | 5 | 9.3 / 20.8 / 68.7 | 2.3 / 40.0 / 174.5 | 148.7 / 328.8 / 587.4 | 2.3, 4.4, 36.5 |
| equal pace | 2 | 0.1 / 0.2 / 1.0 | 0.1 / 2.1 / 9.6 | 9.5 / 28.3 / 55.5 | 0.0, 0.2, 3.1 |
| mixed pace | 5 | 1.6 / 39.1 / 195.5 | 3.0 / 40.0 / 196.6 | 61.5 / 319.0 / 954.7 | 4.3, 4.4, 35.4 |
| mixed pace | 2 | 0.0 / 0.5 / 4.2 | 0.1 / 1.8 / 13.8 | 3.1 / 26.3 / 102.1 | 0.1, 0.2, 2.9 |

No decision was formed and no blurred record was scored for these figures.

The 99% points are 11.345 for dof 3 (two windows) and 26.217 for dof 12 (five windows). The
conservative sigma (1.25 x) divides the statistic by 1.5625.

## Predictions

| id | prediction |
|---|---|
| V1 | **Drift is rejected.** For each of the three straight drifts (diagonal, mostly inward, mostly downward), at both blurs, both window counts and both check sigmas: G1 passes 0.2-2.5% of cells at check sigma x1.0, and fewer at x1.25. Of the 8 independent batches per setting, 0 name a drawing (24/24 nominal batches report "0/24"). |
| V2 | **Stationary looks are rejected.** Of the 8 independent batches, 0 name a drawing in every setting (as v2, now with G added). |
| V3 | **True motion passes at a hundredth with five windows, equal pace, check sigma x1.0.** G1 passes 55-80% of tent-truth cells, 60-90% of sector-truth cells and at least 97% of sweep-truth cells. G2 passes at least 95% of the cells that pass G1. All 24 batches name a drawing. Among decided cells, the per-cell-rate error is 2-9% (v2 without G: 8.0%), because G keeps the more curved, more informative paths. |
| V4 | **The same with check sigma x1.25.** G1 passes 15-40% of tent-truth cells, 45-75% of sector-truth cells and at least 95% of sweep-truth cells. All 24 batches still name a drawing. |
| V5 | **Three hundredths, five windows, x1.0.** G1 passes 2-15% of tent-truth cells, 5-25% of sector-truth cells and 75-95% of sweep-truth cells. Tent-truth batches that name a drawing: 3-8 of 8. Sweep-truth batches: 8 of 8. G therefore selects strongly by the drawing in force at this blur; this is to be stated as a cost, not hidden. |
| V6 | **Two windows (three looks), a hundredth, x1.0.** G1 passes 1-5% of tent-truth cells, 3-15% of sector-truth cells and 70-95% of sweep-truth cells. Tent-truth batches that name a drawing: 0-3 of 8. Three dated looks are too few for G to pass the tent's motion at this blur. |
| V7 | **Mixed paces, a hundredth, five windows, x1.0.** G1 pass rates within 15 points of V3's for the sector and the sweep, and 55-90% for the tent. All batches name a drawing. Per-cell-rate error among decided cells 2-10%. Shared-rate error: no prediction of its size beyond "above the per-cell rate's". |
| V8 | Under true motion, error rates among decided cells at 0.03 are not compared with v2, because the decided subset is a drawing-dependent selection (V5). |

**What would count against the guard.** Any drift setting in which one or more of the 8 independent
batches names a drawing (V1). Or tent-truth G1 pass below 30% at a hundredth with five windows,
x1.0 (V3), which would mean G discards most true motion at the bar's own blur.

**Not tested by v3, and stated in SCOPE.** A drift that curves and slows like the rule's own motion.
No per-cell geometry can tell that from the rule. The guards against it are two readers agreeing on
each cell's direction of travel, a fixed mix of clauses per look, and the height-to-departure
conversion declared before reading and varied.
