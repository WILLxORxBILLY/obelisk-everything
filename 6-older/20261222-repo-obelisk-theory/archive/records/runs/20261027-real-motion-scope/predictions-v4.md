# Predictions for timescale_check_v4.py (tracker #43), to be committed before it runs

Written by quintus-prime on 2026-10-27 after starscream's final recheck (review.md, "Final recheck", S1).
To be committed by the lead in its own commit before the script runs. The run prints this file's
sha256, the HEAD commit, the commit that last touched this file, and its working directory. Nothing in
v4 has been run.

**Candidates, measured side by side on the same worlds and noise.**
- **(a)** Add G3, a timing-free bend test: the looks must bend away from the best straight line in
  space, ignoring time, by more than blur allows (99% point of chi-square with 2N - 4 dof).
- **(b)** No new test. Keep v3's W, M, G1, G2, and move "a straight drift that slows" into row 12's
  class, which no geometry can catch.

## Computed before writing (disclosed; noise-free planning only, no blurred record scored)

**SSE_perp / sigma^2 of the true rule paths, D seeds 0-59.** This is G3's noncentrality under true
motion (scratch script outside the repository):

| motion, windows | tent q10 / median / q90 at 0.01 | sector | sweep | medians at 0.03 (tent, sector, sweep) |
|---|---|---|---|---|
| equal, 5 | 0.04 / 0.41 / 0.8 | 0.02 / 0.23 / 1.3 | 0.11 / 4.04 / 18.0 | 0.05, 0.03, 0.45 |
| equal, 2 | 0.01 / 0.01 / under 0.05 (printed 0.0 at one decimal) | 0.00 / 0.00 / 0.2 | 0.08 / 0.64 / 1.4 | 0.00, 0.00, 0.07 |
| mixed, 5 | 0.02 / 0.28 / 1.4 | 0.01 / 0.32 / 2.4 | 0.06 / 3.03 / 16.7 | 0.03, 0.04, 0.34 |
| mixed, 2 | 0.00 / 0.02 / 0.1 | 0.00 / 0.01 / 0.2 | 0.04 / 0.53 / 2.4 | 0.00, 0.00, 0.06 |

**The reviewer's shapes, from one start, five windows** (their bend does not depend on the start):
- twoseg: 7.68 at 0.01, 0.85 at 0.03;
- bend: 5.81 at 0.01, 0.65 at 0.03;
- the slowing drifts: 0, because they are straight.

**What the planning figures already say.** Over five looks the rule's own paths, under the tent and
the sector, are nearly straight in space: median bend noncentrality below half a sigma^2, against
G3's 99% point of 20.09 with 8 dof. What v3's G1 detected in true motion was therefore mostly the
rule's slowing, not a bend. The reviewer's slowing straight drift has, by construction, the same two
features that G1 and G2 detect. A bend test strong enough to reject it is predicted to reject almost
all true tent and sector motion too.

## Predictions

| id | candidate | prediction |
|---|---|---|
| W1 | (a) | **The slowing drifts are rejected.** For each of decel_dd, decel_in and decel_down, at both blurs, both window counts and both check sigmas, G3 passes about 1% of cells (0.2-2.5%) at x1.0, and 0 of 8 independent batches name a drawing. Rejection rate of batches: 100%. |
| W2 | (a) | **The tent's motion is mostly rejected too.** Equal pace, a hundredth, five windows, x1.0: G3 passes 0.5-4% of tent-truth cells (2-20 of 480) and the same range for the sector. Cells passing all checks: tent 1-15 of 480. Tent-truth batches naming a drawing: 0-2 of 8. Sweep: G3 passes 8-30% of cells; 3-8 of 8 batches name a drawing. |
| W3 | (a) | **At x1.25:** tent cells passing all checks 0-5 of 480; tent batches naming a drawing 0 of 8. Sweep 2-15% of cells. |
| W4 | (a) | twoseg: cells passing all checks 5-40 of 480 at a hundredth, five windows, x1.0; 0-6 of 8 batches name a drawing. bend: 2-25 of 480; 0-4 of 8 batches. Both 0 of 8 at x1.25. Mixed paces: the tent's and the sector's rates within W2's ranges. |
| W5 | (b) | **Exactly v3** on v3's worlds: equal pace, a hundredth, five windows, x1.0, tent 320 of 480 cells pass all checks (v3 printed 321 passing G1 and 320 passing all), 8 of 8 tent batches name a drawing; x1.25: 197 of 480. Stationary and constant-speed drifts: 0 of 8 batches in every setting. |
| W6 | (b) | **Exactly the reviewer's probe** on the slowing drifts and the two shapes, since the code path is the same. At a hundredth, five windows, x1.0, cells passing all checks: decel_dd 243, decel_in 249, decel_down 235, twoseg 87, bend 54 (of 480 each), and every batch names a drawing (8 of 8). Per-cell-rate decisions: decel_in all sector, decel_down all sweep. At x1.25, 18, 18 and 21 of 24 nominal batches (6, 6 and 7 of 8 independent) for the slowing drifts; twoseg and bend 0. Rejection rate of slowing-drift batches at x1.0: 0%. |

## Which candidate is chosen, fixed now

**Choose (a)** only if both of these hold at a hundredth, five windows, check sigma x1.0:
1. under (a), 0 of 8 independent batches name a drawing for each of the three slowing drifts; and
2. under (a), at least 30% of tent-truth cells (144 of 480) pass all checks under equal pace, the
   same floor as v3's counter-result.

**Otherwise choose (b).** The predicted outcome is (b): W2 puts the tent's pass at 1-15 of 480,
far below 144.

If (b) is chosen, the scope will say:
- over the spans observed, the rule's motion is a slowing, nearly straight path whose direction
  differs by drawing;
- any drift with that shape cannot be told from it by geometry, whether a reader drift that
  saturates or a clause mix that shifts most at first;
- it belongs with row 12 and its non-geometric guards.
