# Predictions for own_target_pilot.py (tracker #55), to be committed before it runs

Written by quintus-prime on 2026-10-27. The head commits this file and the script, in a commit of their own, before
the run. The run prints this file's sha256, HEAD, the commit that last touched this file, its working directory, the
grid's blob id, and whether any input is uncommitted. Nothing in part 1 has been run on blurred looks. One smoke test
ran the script on 2 starts and 1 draw with its output discarded, only to check that it does not crash.

## 0. What the pilot is, in one paragraph

A stand settles on a target of its own short of the surface: it heads for a point at a writer-specific departure d*
between 0.1 and 0.5 and stops there. The pilot puts such stands through the real-motion scope's checks (window
exclusion W, motion M, not-a-constant-speed-line G1, rule-beats-line G2, batch rule 4 of 60) and its decision arms
(route only; timed with a per-cell rate; timed with a shared rate), all imported unchanged from pilot v4's candidate
(b). The bend test G3 is printed as a diagnostic only.

## 1. Design, declared (choices of mine, not theory)

| item | declared |
|---|---|
| starts | v4's: D seeds 0-59, `generate_flow_world` defaults; noise keys `rm43|seed|sigma|draw` (v4's draws exactly) |
| d* | per stand, `random.Random("own55|dstar|<seed>").uniform(0.1, 0.5)`, departure units `r - (1 - h)`; the same for every drawing, blur, draw and shape. Planning: min 0.100, median 0.272, max 0.498 |
| target H_X | the point of drawing X's own route from the stand's start (the package's lone-cell flow, speed law `gradient`) where departure first reaches d*. If d* is not below the start's departure, the target is the start: the stand is already at its target and does not move (planning: 7 of 60 stands, for every X) |
| nominal drawing | X, the drawing whose route holds the target. **Extension of the brief:** the brief asked for targets in the tent's direction; that is the tent column. The sector and sweep columns are the same construction in their directions, so that "which drawing is named" can be read against the target's direction rather than against one direction only |
| own_chord (shape a) | straight line from the start to H_X, `P_k = H + (P_0 - H) * 0.6^k`, k = 0..5 (each step 0.6 of the last, as the reviewer's slowing drift). Planning: first step median 0.15 (0.004 to 0.36), against the reviewer's fixed 0.06 |
| own_chord_08 | the same at factor 0.8, a gentler settling (a sensitivity variant I added) |
| own_route (shape b) | the package's own records under drawing X at the rule's pace, each record replaced by H_X once its departure is at or below d*. Planning, stands first held at look 1, 2, 3, 4, 5 and not held by look 5: tent 7, 6, 10, 11, 6 and 13; sector 3, 7, 6, 11, 9 and 17; sweep 15, 16, 11, 7, 4 and 0 |
| controls | v4's `equal` and `decel_in` worlds, rebuilt by v4's own functions and scored by the copied tally |
| "the same choice rule" | read as v4's decision rule: the batch rule (k_min(60) = 4 cells passing W, M, G1 and G2), the three arms and their tie-breaks. v4's candidate choice between (a) and (b) is not re-made; (b) is applied |
| added outputs | per nominal drawing, the 3 x 3 table of decided cells against the drawing named, per arm; and per kept batch the drawing named when its decided cells' misfits are summed (the form of SCOPE §3.3's conclusion) |
| part 2 | `obelisk.flow.run` on one cell from the D starts of seeds 4, 0 and 1 (start departure 0.442, 0.762, 1.145), both speed laws, all three drawings; speed and rate of fall of departure averaged where departure falls from 1.05 to 0.95 times each level |

Budget: at most 4 workers (the script refuses more). Planning puts the run at 2 to 5 minutes after the grid load.

## 2. Computed before writing (disclosed; noise-free planning, no blurred record scored)

`planning_targets.py` built the targets and the whole part 2 table; `planning_noise_free.py` scored every world with
blur set to zero and turned the noise-free statistics into expected pass counts with a noncentral chi-square model of
M and G1 (G2 approximated, see its docstring). Outputs: `planning-targets-output.txt`, `planning-noise-free-output.txt`.

**Calibration of the model on v4's own worlds** (predicted against v4's printed counts, cells passing all checks of
480): equal pace, 0.01, five windows, x1.0: tent 310 (v4: 320), sector 302 (320), sweep 452 (474); x1.25: 184 (197),
248 (265), 449 (472); 0.03, x1.0: 31 (33), 87 (98), 377 (407). The slowing inward drift, 0.01, five windows: 234
(249) at x1.0, 38 (36) at x1.25. The model runs about 5% low at a hundredth and is otherwise close.

**Noise-free decisions, five windows** (per-cell rate arm; route arm), of 60 stands including the 7 that do not move:

| shape | tent target | sector target | sweep target |
|---|---|---|---|
| own_chord | sweep 51, sector 7, tent 2; route: tent 58 | sector 60; route: sector 55 | sweep 52; route: sweep 53 |
| own_chord_08 | tent 33, sweep 20, sector 7; route: tent 58 | sector 60; route: sector 55 | sweep 52; route: sweep 53 |
| own_route | sweep 32, tent 20, sector 8; route: tent 58 | sector 60; route: sector 55 | sweep 52; route: sweep 53 |

With two windows the per-cell rate arm names the target's own drawing for most tent targets (own_chord: tent 52 of 60;
own_route: tent 42).

**What follows from the equations alone, labelled as such and not offered as findings.**
- E-a. The route arm names the drawing whose route holds the target. A chord to a point on route X, from X's start,
  departs from route X only by the route's bend, and over five looks the tent's and the sector's routes bend by a
  median 0.4 and 0.2 blur-units (v4 planning). So the route arm's answer is the target's direction by construction.
- E-b. own_route is the rule's true motion until the stop. The stands not held within the looks (tent 13, sector 17,
  sweep 0 of 60) are true motion throughout.
- E-c. The 7 stands already at their target do not move, so they are stationary looks plus blur, which check M rejects
  (v2).
- E-d. Part 2. At the same point, the speed under `gradient_x_departure` is the speed under `gradient` times the
  departure, so its local exponent is the other's plus one, up to the integrator's step error (the routes are the
  same, SCOPE E2). The near-surface exponent of 1/2 under `gradient` is the package's own note (flow.py lines 27-31);
  the table was computed in planning and is not a prediction test. Seen there: under `gradient` every drawing's speed
  exponent settles near 1/2 below a departure of about 0.05 (it is about 0.4 for the tent and 0.7 to 1.0 for the
  sector and the sweep at 0.3); every run lands, at rule time 0.9 to 3.9 from these starts. Under
  `gradient_x_departure` the exponent settles near 3/2, no run lands, and reaching a departure of 0.001 takes rule time
  46 to 156.

So the estimand that is not settled by the equations is this: **with blur, do the checks let these shapes through, and
what does the timed arm name?** That is predicted below.

## 3. Predictions (part 1)

"Cells" are cells passing W, M, G1 and G2, of 480 (475 or 472 at 0.03, as in v4), per nominal drawing; "batches" are
batches naming a drawing, of 8 per nominal drawing.

| id | prediction |
|---|---|
| Q0 | **Controls.** Every `equal` and `decel_in` line is character-for-character v4's candidate (b) line for the same setting (`timescale-v4-output.txt`), e.g. equal, 0.01, n 5, x1.0: batches 8/8/8, decided 1114, all 320/480, 320/480, 474/480; decel_in: batches 8/8/8, all 249/480 each, free_cell dec 0/747/0. |
| Q1 | **The adviser's prediction holds: the checks pass a writer settling on a target of his own.** own_chord, five windows: at 0.01, x1.0, cells 290-380 per nominal drawing and 8 of 8 batches for each; x1.25, 260-350 cells and 8 of 8; at 0.03, x1.0, 130-200 cells and 8 of 8; x1.25, 55-110 cells and 8 of 8. Two windows: 0.01, x1.0, 100-160 cells and 8 of 8; x1.25, 55-100 and 8 of 8; 0.03, x1.0, 5-20 cells and 0-2 of 8; x1.25, 0-3 cells and 0 of 8. |
| Q2 | **What own_chord's batches name** (0.01, five windows, x1.0). Route arm: the target's drawing in 80-97% of decided cells, for each nominal drawing. Per-cell rate arm: sector targets, sector in at least 90%; sweep targets, sweep in at least 90%; **tent targets, the sweep in 60-95% and the tent in at most 25%**. Pooled per batch: tent-target batches are named the sweep by the per-cell rate arm (at least 7 of 8) and the tent by the route arm (at least 7 of 8): the timed and route-only answers disagree. Sector and sweep targets: both arms name the target's drawing in 8 of 8. With two windows (0.01, x1.0), tent-target cells are named the tent by the per-cell rate arm in at least 60%. |
| Q3 | **own_chord_08 (gentler settling).** Five windows, 0.01: x1.0, 140-210 cells and 8 of 8 per nominal drawing; x1.25, 60-120 cells and 8 of 8. 0.03: x1.0, 5-25 cells and 0-3 of 8; x1.25, 0-3 cells and 0 of 8. Two windows: 0.01, x1.0, 2-15 cells and 0-1 of 8; every other two-window setting 0-3 cells and 0 of 8. Tent targets at 0.01, five windows, x1.0: per-cell rate arm names the tent in 55-90% of decided cells, the sweep in most of the rest. |
| Q4 | **own_route (the rule's motion, stopped at d*).** Five windows, 0.01: x1.0, cells tent 250-340, sector 290-370, sweep 330-420, batches 8/8/8; x1.25, tent 190-280, sector 250-340, sweep 320-400, 8/8/8. 0.03: x1.0, tent 60-110, sector 105-165, sweep 280-350, 8/8/8; x1.25, tent 4-20 with 0-3 of 8, sector 25-55 with 3-8 of 8, sweep 220-290 with 8 of 8. Two windows, 0.01: x1.0, tent 15-40 with 2-7 of 8, sector 55-85 with 8 of 8, sweep 250-330 with 8 of 8; x1.25, tent 3-15 with 0-2, sector 15-40 with 2-7, sweep 230-290 with 8. Two windows, 0.03: x1.0, tent 0-8 with 0-1, sector 2-12 with 0-1, sweep 60-100 with 8; x1.25, tent 0-2 with 0, sector 0-3 with 0, sweep 15-40 with 1-6. |
| Q5 | **Is the drawing named the true one, for own_route** (0.01, five windows, x1.0)? Sector: yes, per-cell rate arm in at least 90% of decided cells, pooled 8 of 8. Sweep: yes, at least 95%, pooled 8 of 8. **Tent: mostly not by the timed arm**: per-cell rate arm names the sweep in 55-85% and the tent in 10-35%; pooled, the sweep in at least 6 of 8 tent batches. Route arm: the true drawing in 80-97% for each. The stop makes the tent's path look like the sweep's fast slowing to the timed arm, while its direction stays the tent's. |
| Q6 | **The bend test would not catch it either** (diagnostic only). G3 passes at most 2% of cells for own_chord and own_chord_08 in every setting (they are straight), and at most 5% for own_route except under sweep targets, where at most 25% (v4: true sweep motion passed G3 in 22% at 0.01, five windows). |
| Q7 | **The shared-rate arm** follows the per-cell rate arm's majority drawing within each nominal drawing at 0.01, five windows, x1.0, with errors against the target's drawing no lower than the per-cell rate arm's minus 10 points. (Loose: no planning figure for it.) |

## 4. Counter-results, named in advance

- **K1, the checks catch it.** For any own-target shape, at 0.01 with five windows and x1.0, a nominal drawing with 0 of
  8 batches naming a drawing. That would contradict the adviser's prediction and Q1, Q3 and Q4: the scope's checks
  would then reject a writer settling on a target of his own, and row 12 would not need to say otherwise.
- **K2, the script is suspect.** Any `equal` or `decel_in` line differs from v4's. Then nothing else in this run is
  interpreted.
- **K3, the stop does not drive the timed answer.** own_chord's or own_route's tent targets named the tent by the
  per-cell rate arm in more than half of decided cells at 0.01, five windows, x1.0. Then my reading of Q2 and Q5 (that
  the settling profile, not the direction, sets the timed arm's answer) is wrong.
- **K4, direction does not set the route answer.** The route arm names the target's drawing in fewer than 70% of
  decided own_chord cells for some nominal drawing at 0.01, five windows, x1.0.

## 5. What the result wording would then be (drafted for RESULTS.md, not for SCOPE.md)

If Q1 to Q5 hold: a writer settling on a target of his own short of the surface passes every geometric check the scope
has, and a drawing is named; the route-only answer names the drawing in whose direction he settles, and the timed
answer names the drawing whose slowing best matches his settling, which for a target in the tent's direction is the
sweep. Row 12's class therefore contains real behaviour of the kind the lenses expect, not only reader artefacts. A
disagreement between the timed and route-only answers is one visible symptom for tent-direction targets, but not for
sector- or sweep-direction targets, where both answers agree on the wrong reason.
