# Runner decisions for the second noisy run, written before the run

Agent-written 2026-11-09, 12:59 CST. The plan (`NOISY-FIELD-SIMULATION-PLAN-2.md`, sha256 85651e57…) is unchanged. An independent review of `py/noise_sim2.py` against it (Opus 5.5, medium effort) found no bug that blocks the run or makes a declared criterion wrong.

The points below are where the plan is silent, and how the runner settles them, before any declared run.

## Carried forward from the first run

The decisions in `NOISY-FIELD-SIMULATION-RUNNER-DECISIONS.md`, as plan §2 says:
- undefined bootstrap values count against a criterion;
- ρ_fit is weighted by occupancy, with the stationary-law version reported beside it;
- intervals are percentile 95% intervals.

## Settled now

1. **S2b uses the quadrant lean only** (b = 1, ε = 0), as the first run's declared use did. S2a's quadrant interval at W = 290 is the same bootstrap draw that S2b uses at W = 290, so the two cannot disagree.
2. **S3, inside resamples.** The turn is unwrapped in the direction the full sample showed. The guard is not re-run inside each resample, as with the first run's B3. A resample with no turn counts against.
3. **S3 reported rows** get the same bootstrap interval as S3b wherever a guarded turn counted. This was added after the review found it missing.
4. **S3b's direction.** S3b passes on a guarded turn in either direction, as the plan words it. The direction is reported, and the result says it.
5. **A pooled C(1) of exactly 0** in a resample is given arg 0, meaning no direction. With 200 runs it does not occur.
6. **S1's resampling.** C1 and C3 are resampled independently, although they share seeds and placements. This is conservative, as in the first run's A3 and A4.
7. **Placements.** Over seeds 1000–1199 the drawn placements are uneven: cell 21 has 45, 22 has 31, 23 has 24, 0 has 39, 1 has 38 and 2 has 23.
   - The symmetry proposition holds over the draw, not for this sample.
   - The bootstrap resamples placement together with outcome, so S2a's interval is still valid for the balance over draws.
   - Part of any non-zero balance could come from placement, and the result will say so.
8. **Twins** carry D and Q at their seed's trigger cell. D is meaningless for them and is not used.
9. **The test suite before the run** is the 68 tests the plan names. Separate test files written since for other work (`test_kinetic_ising.py`, `test_persuadability.py`) are not part of this run.
