# Review of the #28 package fix (starscream)

```text
reviewer: starscream        owner: ratchet        tracker: #28
under review: ce59fb9 (git diff 21d28b5 ce59fb9 -- package/) and fix2/ at 314482f
scratch (outside the repo): old = git archive 21d28b5 package/src, new = git archive ce59fb9 package/src
(new is identical to the worktree's package/src)
```

## Verdict: pass with changes

All three diagnoses reproduce on the old package, and none of the three defects shows on the new one. The Ω and E series are correct against an independent 80-digit evaluation. `covered` and `essential` have the same semantics. The step bound terminates and is bit-identical when it does not bind. The near-point test holds up in the band around its threshold. The bit-identity claims I spot-checked hold, and the C12 start-1 tent pair finishes. The changes below are corrections to the record, plus one semantic point the lead should integrate. None of them blocks the v4 rerun.

## Findings, by severity

**1. Medium-low (shared semantics, for the lead): the zero gradient at the coverage edge is a convention, and with coincident cells it depends on their order.** `flow.gradient`'s comment says a covered cell's gradient is zero because "the gap does not depend on it". That holds only for a cell strictly inside its coverer's region. At the edge, including mutual coverage, which is the edge by definition, the gap has a nonzero one-sided derivative. I tested two coincident cells at (r, h) = (1.4, 0.45):
- Old code: both cells got half the lone pull, tent (0.1533, −1.7e-5, 0.1945), symmetric.
- New code: the first cell gets half the pull and the second gets exactly (0, 0, 0). Sector behaves the same way.

So in this degenerate case the dynamics now depend on cell order. They follow `essential`'s "keep the first" rule, and the coverer moves at half speed. No frozen protocol start has coincident cells: C11 and C12 places are distinct. I did not check whether any world drifts into mutual coverage. This is a choice at the kink, consistent with C11's "covered cells exactly 0" reading. It should be named as a choice in the `flow` docstring and in "What moved", not justified as independence. By CLAUDE.md principle 1 it is a shared-semantics point for integration, not something ratchet closes alone.

**2. Low (record and code comment): the old formula's error model is overstated by about 200 to 1000 times.** RESULTS (two places) and the `polar.tent_solid_angle` comment say the relative error is "about 1.5e-13/(R−1)²". My 80-digit evaluation of √2·atan(a) − 2·atan(a/√(2+u)) gives relative errors of:

| R − 1 | relative error | implied constant |
|---|---|---|
| 1e-8 | 2.58 | 2.6e-16 |
| 1e-10 | 6.7e4 | 6.7e-16 |
| 1e-4 | 9.4e-8 | 9.4e-16 |
| 4.4e-16 | 3.0e15 | — |

So the error is about (3 to 9)e-16/(R−1)². The record's own figures fit the smaller constant, not 1.5e-13: −9.5e-9 at R = 1 + 4.4e-16, and the 2.5e-5 C5 shift at departure 1e-5. No conclusion depends on the constant. Correct it.

**3. Low (test strength): the covered-edge regression test does not catch the old defect.** The record says so: `test_covered_cell_near_the_edge_has_zero_gradient` passes on the old package at its 3e-5 offset. I probed offsets 1e-6 to 9e-5 inside o's tent edge:
- At 1e-6 the old code gives gz = −3.7e-7. The new code gives exactly 0.
- Every other offset I tried gives 0 under the old code too.

Add the 1e-6 offset (tent), so the test fails on the defect it guards.

**4. Low: running out of shortenings is silent.** If `STEP_BOUND_ITERATIONS` (30) runs out, `run` advances with `dt = dt1` and the `v1` of the previous, longer midpoint. The move is still bounded by the reach, so the bound holds, but that step is no longer an exact midpoint step, and nothing records it. I did not check whether it ever happens. Count or flag it, or state in the record that it never happened in the checks.

**5. Info: there is a tiny step in Ω at the switch.** The retained expression has relative error 6e-14 at R = 1.1, while the series is better than 6e-16 everywhere below. So Ω(1.1 − 1 ulp) = 0.009656958234985793 > Ω(1.1) = …5247. That is non-monotone by 5e-16 absolute. It is far below anything a 1e-6 finite difference resolves. It is the cost of keeping R ≥ 1.1 bit-identical, and one line in the record would say so.

**6. Info: "What moved" leaves out two consumers outside the protocol.** `polar.shadow_gap_one_cell` now goes through `tan_minus_angle`, and it also feeds `drawing.py` (`shadow_closed`) and `worlds/planted.py`. Their outputs change at the old formula's error level for R < 1.1. No protocol job uses them, and the tests pass. List them for completeness.

**7. Info: a placeholder is still open.** RESULTS says "The final ids after the review's errata are in the review section below", and that section does not exist yet. Fill it when the errata are applied.

**8. C10 "riding the boundary": correctly characterised as a protocol question.** I traced every `velocity` call on the development pair under the sector. At step 49:
- p is covered at the step start, with velocity 0;
- at the midpoint it is uncovered, with |v| = 1.03;
- it moves, and is covered again at the next step start;
- later a midpoint lands back inside o's region with velocity 0.

This is the declared law's own behaviour at the coverage kink: the exact flow would slide along o's shrinking boundary, and the midpoint integrator chatters around that path. It is not the stencil, and not a package defect. Per the standing check: the v3 C10 sector result was PASS. On the frozen start v4 may now fail C10's "within one step" clause under the sector and the sweep for this reason alone. The protocol owner should write down the expected C10 outcome per drawing, and the reading of "uncovered" (step starts only, or midpoints too), before the v4 run, not after.

**9. Affected-jobs table: nothing missing.** All 151 job ids in `run_protocol.job_table()` fall into a row: C0, world-*, read-*, C2, C5, lone-*, C8, C9, C10, C11, C12, and step-world101 / step-C10 / step-C12. Criteria C3, C4, C13 and R1–R4b come from those jobs. C0 and C11 tent and sector are correctly marked unaffected (reproduced below). No declared setting or threshold changed:
- `FlowSetting` defaults are untouched;
- the three new constants (`OMEGA_STABLE_BELOW`, `NEAR_POINT`, `STEP_BOUND_ITERATIONS`) are internal numerics;
- the step bound makes `run` match the integrator PROTOCOL §2 already declares: "each step moves a cell at most `max_step`".

## What I ran (all outputs in scratch, nothing written in the repo except this file)

- **Default suite**, `run_tests.py test_polar test_regions test_flow test_flow_world`: `Ran 70 tests in 33.887s  OK (skipped=2)`.
- **The six new tests on the old package:** 4 FAIL, 1 ERROR, 1 pass, as recorded.
- **`devchecks.py` on old and new.** Every number matches `devchecks-output.txt` and the before column, timings aside:
  - (a) old −2.357e-9 / −1.09e-9 / −5.5e-12; new 7.8e-25 / 8.3e-23 / 8.3e-17;
  - (b) largest move over reach 1.2982 / 1.2998 old, 1.0000 new;
  - (c) 163 544 pieces, 17.6 s old; 1 210 pieces, 0.09 s new; same gap 0.0658555121003588.
- **Ω and E against an independent high-precision evaluation.** I wrote my own Decimal atan (prec 80, argument halving) on the atan identity, which I also derived from the acos/asin closed form, at 318 values of R in (1, 10].
  - Below 1.1 the new code's worst relative error is 5.7e-16 for Ω and 5.4e-16 for E.
  - At and above 1.1 it is bit-identical to the old code.
  - c₀ = 1/12 and c₁ = −11/160 hold.
  - Ω is monotone over the first 200 000 floats above 1.
  - The series converges: the radius in u is 1, and u < 0.21.
- **Adversarial near-point cases.** Equal-height pairs at d ≈ 1.17 and azimuth gaps 10°, 35.4°, 60° and 90°, with height offsets from 0 to 1e-5. These include offsets that put 2 to 47 sections at b/d between 1e-7 and 1e-6, just above `NEAR_POINT`.
  - New: 768 to 1 472 pieces everywhere, and the gap is linear in the offset.
  - Old: blew up across 7.8e-11 to 1e-8 (tent, up to 970 032 pieces, 105 s) and across 3e-8 to 1e-7 (sweep). Every one of those cases is cheap under the new code.
- **`covered` against `essential`.** By reading: same snapped places, same loop, the same mutual-coverage rule, and the same on-surface exclusion. The output equals the old one, consistent with C0 and C11 being bit-identical.
- **Step bound.** By reading: dt strictly decreases, at most 30 times. On the first pass `dt <= dt1` returns the old step bit for bit. The Euler fallback gives `dt1 = dt`.
- **Spot reruns against v3's `out/`** (own script, read-only on `out/`):
  - C0, C11-tent and C11-sector: identical;
  - C11-sweep: differs only in `g_fine`, at most 3.3e-11;
  - lone-sector-0.005-0.55: landing h within 1.29e-10, time 1.5e-7 relative, no status change;
  - C9-tent: differs (expected).
- **#21 report.** Diff of `fix2/report-output.txt` against `fix/report-output.txt`: only timings and section K's c2 landing time (0.369271383326589 → 0.36927138609637683). I did not regenerate the report.
- **C12 start 1, tent, run to completion:** landed, 172 steps, t = 2.405650090447311, final separation 32.8326666100209, largest increase 6.08e-9. All identical to `c12_1_tent-output.json`. Wall time 138.5 s. Import and startup took 0.08 s, so the timing is not steady-state only. Some of my other probes ran during part of this run.

## What I did not check

- The long suite (881 s) and the venv pytest run.
- The lone jobs (C2, C5, C8, C6/C7) beyond one job and C9-tent.
- The world, reading and step-level jobs.
- The other 11 C12 runs.
- The claimed v3 move overshoots in C12-1/2 sector and in sector worlds 102–109.
- Whether any world reaches mutual coverage (finding 1).
- The history of the threshold choice (1e-4 and 1e-6 changing C0 and C11 bits).
- Near-point geometries other than the d ≈ 1.17, h ≈ 0.075 family.
- The protocol re-dating and the v4 rerun, which are not part of this stage.
