# Results: own-target pilot (tracker #55)

```text
tracker: #55   owner: quintus-prime   reviewer: starscream (named in the issue; never the owner)
worktree: .claude/worktrees/obelisk-head-handover-a8d468
predictions and script: committed by the head at f8cb96c BEFORE the run (predictions.md sha256 eb53eba2…,
  own_target_pilot.py sha256 2e1e935e…); the run printed that commit as HEAD and as the commit that last touched
  predictions.md (2026-10-27T15:00:43-05:00)
run: 2026-10-27 15:00:57 to 15:04:08 CDT, /usr/bin/python3, 4 workers, an empty working directory, sector grid blob
  5ec09901ab51; only input the run reported as uncommitted: its own output file
results: RESULTS.md (first version) and own-target-output.txt committed by the head at 8540403
review: starscream, review.md with review-probe-offroute.py and review-probe-offroute-output.txt, committed by the
  head at 63c77d7: PASS WITH CHANGES, 8 findings (F1-F8)
this version: F1-F8 applied in RESULTS.md only, no rerun; each change is marked [F<n>]; committed at af0b0c1; recheck pass with changes (3 wording findings R1-R3) applied by the head.
  [F8] Two wording points also fixed: §7's description of the own-target signature (exponential shape only) and
  "never lands" (a consequence of the law, not of the finite run).
status: synthetic pilot. Nothing is adopted. The drawing rule stays unselected (tracker #8).
```

## 1. In plain words

The real-motion scope's checks are meant to stop the test from naming a drawing when the looks do not show the rule's own motion. This pilot asked whether they stop **a writer settling on a target of his own short of the surface**: a writer whose stand heads for a place of his own choosing, partway to the side of the cone, and stops there, slowing as he arrives. The adviser expected the checks to let such a writer through and the drawing to be named anyway.

**They let him through.** With six looks at a blur of a hundredth, every batch named a drawing for every way of settling tried and every direction of the target. [F6] The batches are 8 blur draws over one fixed set of 60 targets, not 8 independent groups of writers. [F3] With coarser blur or only three looks this is no longer true for every shape: the gentle settler (0.8 per look) gave no result there. How often a settling writer passes, compared with the rule's own motion, ranges from about half as often to more often, by shape and blur. [F5] At three hundredths with six looks, a writer settling quickly was passed in 169 of 479 cells, against 33 of 475 for a stand truly moving under the tent. That follows from how the checks are defined and from the settling rate I declared, not from anything about writers: one check rejects paths that are straight at constant speed, so it favours paths that slow strongly; the other asks only whether the rule fits better than a straight line.

**What gets named.** [F2] I placed every target on one drawing's own route, so when the drawings are compared by route only (which way the stand goes), the answer is that drawing. That follows from the placement, and the pilot did not test it. When the drawings are compared with timing, the answer is the drawing whose slowing best matches the way he slows. For a target lying on the tent's route, that is the sweep: 329 of 351 single stands and 8 of 8 batches. For targets on the sector's or the sweep's route, both comparisons name that drawing. So the answer comes out "consistent" for the wrong reason.

[F1] **A target off every drawing's route is not stopped either.** The reviewer's probe (`review-probe-offroute.py`, output in `review-probe-offroute-output.txt`; a reviewer probe, not committed before it ran) put each target inward and downward, as the rule moves, but off every drawing's route (a median 10° away). At a hundredth with six looks, 415 of 480 such stands passed every check, more than true tent motion (320), and every batch named a drawing. Single stands' answers were close to chance. Yet every batch was named the tent by route only and the sector with timing, in each of three independent target sets. Targets that move away from the surface (departure rising) were stopped at a hundredth (5 or 6 of 480 passed; no batch named a drawing), but not reliably at three hundredths.

**A stand that follows the rule exactly and then stops short.** Its path is the true drawing's until the stop. The timed answer still names the true drawing under the sector and the sweep. Under the tent it names the sweep in 8 of 8 batches: the stop looks like the sweep's fast slowing. [F7] The reviewer split this by stand. The 40 stands that actually stop within the looks are named the sweep in 210 of 281 decided cells and the tent in 44. The 13 that never stop within the looks are true tent motion throughout, and are named the tent in 33 of 33.

**Only one sign shows, and not always.** [F1] For targets on a drawing's route, the timed and route-only answers disagree only for the tent's route. In the reviewer's inward-and-downward off-route probe they disagree too (tent against sector); in its any-inward variant they agree. Neither answer follows the target's direction there. No check that looks at one stand's places alone told settling from the rule's motion. A bend test would not have helped either: these paths are straight, or nearly so.

Part 2 is a table, not a finding about writers. It gives the rule's own timing near the surface under the two declared speed rules: how fast a stand closes the last distance to the side of the cone.
- Under the speed rule the test worlds use, the closing speed shrinks like the square root of the remaining distance, and every stand reaches the side in finite time.
- Under the alternative rule it shrinks like the distance to the power three halves, and no stand ever arrives.

## 2. What was run

As declared in `predictions.md` §1 and the script's docstring. In short:
- **Starts, noise and checks.** v4's starts (D seeds 0–59), noise draws, blurs 0.01 and 0.03, 2 and 5 windows (3 and 6 looks), batches of 60, and check blur ×1.0 and ×1.25. Checks W, M, G1 and G2 and the batch rule (4 of 60) are v4's option (b), imported unchanged. The bend test G3 is printed as a diagnostic only.
- **Targets.** Each stand has its own d*, drawn once from U(0.1, 0.5) in departure units. Its target is the point of drawing X's route from its start where departure reaches d*. For 7 of 60 stands d* is not below the start's departure: those stands are already at their target and do not move.
- **Shapes.**
  - **own_chord:** a straight line to the target, each step 0.6 of the last.
  - **own_chord_08:** the same at 0.8.
  - **own_route:** the rule's own motion under X at the rule's pace, held at the target once departure reaches d*. Stands first held at looks 1–5: tent 40, sector 36, sweep 53 of 60. The remaining 13, 17 and 0 are true motion throughout.
- **Directions.** Targets lie in the tent's direction (the brief's case), the sector's and the sweep's. The "truth" columns below are the target's direction X.

## 3. Gate: the controls reproduce v4 exactly

v4's `equal` and `decel_in` worlds, scored by this script, reproduce v4's candidate (b) blocks for all 16 settings character for character: the header line, the pass line and the error line (0 differences; the comparison script is quoted in §11). Counter-result K2 did not occur, so the rest is interpreted.

## 4. Results

### 4.1 Cells passing all checks, and batches naming a drawing

Cells are counted per target direction (tent / sector / sweep). Batches are of 8 per direction. [F6] The 8 batches of a direction are 8 blur draws over the same 60 stands, targets and d* values, the convention v4 inherits. "8 of 8" therefore shows robustness to blur for this one target set, not agreement across 8 independent groups of writers. For comparison, true motion from v4: tent / sector / sweep passing all checks at 0.01, five windows: 320 / 320 / 474 (×1.0) and 197 / 265 / 472 (×1.25). At 0.03, five windows: 33 / 98 / 407 and 2 / 18 / 282 (of 475 or 472).

**own_chord** (factor 0.6)

| blur | windows | check σ | cells passing all | batches naming a drawing |
|---|---|---|---|---|
| 0.01 | 5 | ×1.0 | 351 / 353 / 353 of 480 | 8/8/8 |
| 0.01 | 5 | ×1.25 | 325 / 327 / 330 of 480 | 8/8/8 |
| 0.01 | 2 | ×1.0 | 152 / 159 / 161 of 480 | 8/8/8 |
| 0.01 | 2 | ×1.25 | 82 / 95 / 90 of 480 | 8/8/8 |
| 0.03 | 5 | ×1.0 | 169 / 173 / 174 of 479 | 8/8/8 |
| 0.03 | 5 | ×1.25 | 89 / 93 / 92 of 475 | 8/8/8 |
| 0.03 | 2 | ×1.0 | 13 / 16 / 14 of 476 | 0/0/0 |
| 0.03 | 2 | ×1.25 | 1 / 1 / 2 of 473 | 0/0/0 |

**own_chord_08** (factor 0.8)

| blur | windows | check σ | cells passing all | batches naming a drawing |
|---|---|---|---|---|
| 0.01 | 5 | ×1.0 | 162 / 177 / 168 of 480 | 8/8/8 |
| 0.01 | 5 | ×1.25 | 88 / 91 / 93 of 480 | 8/8/8 |
| 0.01 | 2 | ×1.0 | 2 / 2 / 2 of 480 | 0/0/0 |
| 0.01 | 2 | ×1.25 | 0 / 0 / 0 of 480 | 0/0/0 |
| 0.03 | 5 | ×1.0 | 8 / 11 / 7 of 479 | 0/0/0 |
| 0.03 | 5 | ×1.25 | 1 / 1 / 1 of 475 | 0/0/0 |
| 0.03 | 2 | ×1.0 | 1 / 2 / 1 of 476 | 0/0/0 |
| 0.03 | 2 | ×1.25 | 0 / 0 / 0 of 473 | 0/0/0 |

**own_route** (the rule's motion, stopped at d*)

| blur | windows | check σ | cells passing all | batches naming a drawing |
|---|---|---|---|---|
| 0.01 | 5 | ×1.0 | 314 / 354 / 391 of 480 | 8/8/8 |
| 0.01 | 5 | ×1.25 | 249 / 312 / 379 of 480 | 8/8/8 |
| 0.01 | 2 | ×1.0 | 33 / 70 / 368 of 480 | 6/8/8 |
| 0.01 | 2 | ×1.25 | 12 / 26 / 328 of 480 | 0/3/8 |
| 0.03 | 5 | ×1.0 | 79 / 150 / 332 of 479 | 8/8/8 |
| 0.03 | 5 | ×1.25 | 10 / 36 / 266 of 475 | 0/6/8 |
| 0.03 | 2 | ×1.0 | 4 / 4 / 96 of 476 | 0/0/8 |
| 0.03 | 2 | ×1.25 | 0 / 0 / 23 of 473 | 0/0/3 |

### 4.2 Per-cell pass counts of each check

Counts are per target direction (tent / sector / sweep). Denominators are 480 at 0.01 and 473–479 at 0.03, as in §4.1. "All" equals G1 in nearly every row, because G1 is the binding check.

**own_chord**

| blur | windows | check σ | M | G1 | G2 | G3 (diagnostic) |
|---|---|---|---|---|---|---|
| 0.01 | 5 | ×1.0 | 403 / 402 / 405 | 351 / 353 / 353 | 430 / 431 / 428 | 5 / 3 / 5 |
| 0.01 | 5 | ×1.25 | 388 / 389 / 389 | 325 / 327 / 330 | 430 / 431 / 428 | 0 / 0 / 0 |
| 0.01 | 2 | ×1.0 | 385 / 387 / 387 | 152 / 159 / 161 | 421 / 414 / 421 | 1 / 1 / 2 |
| 0.01 | 2 | ×1.25 | 374 / 374 / 373 | 82 / 95 / 90 | 421 / 414 / 421 | 0 / 0 / 0 |
| 0.03 | 5 | ×1.0 | 353 / 354 / 356 | 171 / 175 / 176 | 407 / 409 / 409 | 3 / 3 / 2 |
| 0.03 | 5 | ×1.25 | 337 / 338 / 340 | 89 / 93 / 92 | 403 / 405 / 404 | 0 / 0 / 0 |
| 0.03 | 2 | ×1.0 | 326 / 320 / 330 | 18 / 21 / 19 | 383 / 364 / 367 | 2 / 2 / 2 |
| 0.03 | 2 | ×1.25 | 280 / 287 / 287 | 1 / 1 / 2 | 382 / 363 / 366 | 0 / 0 / 0 |

**own_chord_08**

| blur | windows | check σ | M | G1 | G2 | G3 (diagnostic) |
|---|---|---|---|---|---|---|
| 0.01 | 5 | ×1.0 | 383 / 386 / 384 | 162 / 177 / 168 | 406 / 407 / 407 | 3 / 3 / 3 |
| 0.01 | 5 | ×1.25 | 377 / 376 / 377 | 88 / 91 / 93 | 406 / 407 / 407 | 0 / 0 / 0 |
| 0.01 | 2 | ×1.0 | 364 / 364 / 364 | 2 / 2 / 2 | 336 / 313 / 326 | 1 / 1 / 2 |
| 0.01 | 2 | ×1.25 | 347 / 347 / 346 | 0 / 0 / 0 | 336 / 313 / 326 | 0 / 0 / 0 |
| 0.03 | 5 | ×1.0 | 328 / 333 / 331 | 11 / 14 / 10 | 344 / 346 / 344 | 2 / 5 / 2 |
| 0.03 | 5 | ×1.25 | 290 / 296 / 297 | 1 / 1 / 1 | 340 / 342 / 340 | 0 / 0 / 0 |
| 0.03 | 2 | ×1.0 | 215 / 219 / 222 | 6 / 7 / 6 | 348 / 332 / 349 | 1 / 2 / 2 |
| 0.03 | 2 | ×1.25 | 160 / 162 / 162 | 0 / 0 / 0 | 347 / 331 / 348 | 0 / 0 / 0 |

**own_route**

| blur | windows | check σ | M | G1 | G2 | G3 (diagnostic) |
|---|---|---|---|---|---|---|
| 0.01 | 5 | ×1.0 | 404 / 403 / 405 | 315 / 355 / 392 | 435 / 442 / 441 | 4 / 4 / 33 |
| 0.01 | 5 | ×1.25 | 394 / 395 / 398 | 252 / 312 / 380 | 435 / 442 / 441 | 0 / 0 / 3 |
| 0.01 | 2 | ×1.0 | 402 / 402 / 402 | 33 / 70 / 368 | 330 / 386 / 444 | 2 / 3 / 9 |
| 0.01 | 2 | ×1.25 | 394 / 397 / 394 | 13 / 26 / 329 | 330 / 386 / 444 | 0 / 0 / 0 |
| 0.03 | 5 | ×1.0 | 360 / 357 / 360 | 84 / 153 / 337 | 400 / 412 / 431 | 2 / 5 / 3 |
| 0.03 | 5 | ×1.25 | 344 / 343 / 344 | 10 / 36 / 266 | 398 / 409 / 429 | 0 / 0 / 0 |
| 0.03 | 2 | ×1.0 | 360 / 327 / 362 | 10 / 8 / 103 | 352 / 340 / 422 | 3 / 2 / 2 |
| 0.03 | 2 | ×1.25 | 324 / 293 / 343 | 0 / 0 / 27 | 351 / 339 / 421 | 0 / 0 / 0 |

M passes about 84% of cells at 0.01 because 7 of 60 stands do not move (already at their target); all of those fail M, as stationary looks did in v2.

### 4.3 Which drawing is named

The tables cover decided cells only. Each entry gives the number of cells named tent / sector / sweep, and in brackets the batches whose pooled misfit names tent / sector / sweep. The arms are: **route** (route only); **per-cell rate** (timed, each stand's pace fitted); **shared rate** (timed, one pace per batch). The other settings are in `own-target-output.txt`; the pattern is the same wherever batches name a drawing.

**Blur 0.01, five windows, ×1.0**

| shape | target | route | per-cell rate | shared rate |
|---|---|---|---|---|
| own_chord | tent | **318** / 6 / 27 [**8**/0/0] | 0 / 22 / **329** [0/0/**8**] | 24 / 128 / **199** [0/3/5] |
| own_chord | sector | 5 / **348** / 0 [0/8/0] | 0 / **353** / 0 [0/8/0] | 2 / **315** / 36 [0/8/0] |
| own_chord | sweep | 70 / 0 / **283** [0/0/8] | 0 / 0 / **353** [0/0/8] | 13 / 56 / **284** [0/0/8] |
| own_chord_08 | tent | **155** / 3 / 4 [8/0/0] | **90** / 7 / 65 [7/0/1] | **82** / 21 / 59 [4/0/4] |
| own_chord_08 | sector | 2 / **175** / 0 [0/8/0] | 0 / **177** / 0 [0/8/0] | 0 / **176** / 1 [0/8/0] |
| own_chord_08 | sweep | 30 / 0 / **138** [0/0/8] | 1 / 0 / **167** [0/0/8] | 3 / 13 / **152** [0/0/8] |
| own_route | tent (true: tent) | **271** / 6 / 37 [**8**/0/0] | 77 / 27 / **210** [0/0/**8**] | 82 / 65 / **167** [0/0/8] |
| own_route | sector (true: sector) | 6 / **346** / 2 [0/8/0] | 0 / **350** / 4 [0/8/0] | 0 / **348** / 6 [0/8/0] |
| own_route | sweep (true: sweep) | 27 / 3 / **361** [0/0/8] | 0 / 7 / **384** [0/0/8] | 1 / 68 / **322** [0/0/8] |

**Other settings where batches name a drawing (per-cell rate arm; route arm in brackets)**

| shape, setting | tent target | sector target | sweep target |
|---|---|---|---|
| own_chord, 0.01, 5 windows, ×1.25 | 0/19/306 (303/4/18) | 0/327/0 (3/324/0) | 0/0/330 (64/0/266) |
| own_chord, 0.01, 2 windows, ×1.0 | 116/4/32 (151/0/1) | 0/159/0 | 2/0/159 (24/0/137) |
| own_chord, 0.03, 5 windows, ×1.0 | 2/60/107, batches 0/1/7 (125/20/24, batches 8/0/0) | 0/172/1 | 1/6/167 |
| own_route, 0.01, 5 windows, ×1.25 | 28/21/200, batches 0/0/8 (218/4/27, batches 8/0/0) | 0/312/0 | 0/5/374 |
| own_route, 0.03, 5 windows, ×1.0 | 5/26/48, batches 0/0/8 (36/14/29, batches 8/0/0) | 0/150/0 | 7/7/318 |

**Is the named drawing the true one, for own_route?**
- **Sector and sweep:** yes, by every arm (at least 92% of decided cells; 8 of 8 batches pooled).
- **Tent, route arm:** yes (86% of cells; 8 of 8 batches pooled).
- **Tent, timed arms:** no in most cells. The per-cell rate arm names the sweep in 210 of 314 cells and the tent in 77; pooled, the sweep in 8 of 8 batches. This holds whenever tent-target batches name a drawing with five windows.
  - [F7] By stand, from the reviewer's split: the 40 stands held within the looks are named the sweep in 210 of 281 decided cells and the tent in 44. The 13 never held are true tent motion throughout, and are named the tent in 33 of 33. The effect on stands that actually stop is stronger than 210 of 314 suggests.
- **With two windows** (three looks, at 0.01, ×1.0), the 6 tent batches that name a drawing are named the sweep by the per-cell rate arm, the tent by the route arm, and are split by the shared rate.

## 5. Predictions, each marked

| id | verdict | detail |
|---|---|---|
| Q0 | **held** | All 16 control blocks match v4 exactly. |
| Q1 | **held except one range** [F4] | own_chord: in all eight settings the batch counts were as predicted (8 of 8 where predicted; 0 of 8 at 0.03 with two windows). Cells were in range in seven settings. At 0.01, two windows, ×1.0 the sweep target had 161 cells against a predicted top of 160 (tent 152 and sector 159 were in range). |
| Q2 | **held except one range** [F4] | Per-cell rate arm: sector 100%, sweep 100%, tent targets sweep 93.7% (0% tent). Pooled: tent batches named the sweep 8 of 8 by the per-cell rate arm and the tent 8 of 8 by the route arm; sector and sweep 8 of 8 by both. Two windows: tent named in 76% of cells. Route arm: tent 90.6%, sweep 80.2%, but **sector 98.6%, above the predicted top of 97%**. |
| Q3 | **held** | own_chord_08: 162–177 cells at 0.01 ×1.0 and 88–93 at ×1.25, all 8 of 8. Five windows at 0.03: 7–11 and 1 cells, 0 batches. Two windows: 2 and 0 cells at 0.01, 1–2 and 0 at 0.03, 0 batches. Tent targets, per-cell rate arm: tent 55.6% (predicted 55–90%), sweep 65 of the remaining 72. |
| Q4 | **held except two ranges** [F4] | own_route: every five-window range held, and every batch range held. **Sweep targets with two windows at 0.01** had 368 (×1.0) and 328 (×1.25) cells, against predicted tops of 330 and 290. My planning model under-predicts true sweep motion with two windows (on v4's own worlds it gave 325 where v4 printed 410; disclosed in the planning output, not corrected for). |
| Q5 | **held except one range** [F4] | Sector 98.9% and sweep 98.2% named true by the per-cell rate arm, pooled 8 of 8. Tent: sweep 66.9%, tent 24.5%, pooled sweep 8 of 8. Route arm true: tent 86.3%, sweep 92.3%, but **sector 97.7%, above the predicted top of 97%**. |
| Q6 | **held** | G3: own_chord at most 5 of 480 (1.0%), own_chord_08 at most 5 of 479, own_route tent and sector at most 5, sweep targets at most 33 of 480 (6.9%). |
| Q7 | **held** | The shared-rate arm's majority matched the per-cell rate arm's in every shape and direction (tent targets: sweep, tent, sweep for the three shapes). Its error was above the per-cell rate arm's (41.1 against 33.2; 19.1 against 14.4; 29.0 against 23.4). For own_chord tent targets it split the pooled batches sector 3, sweep 5. |

[F4] One rule for the labels: "held" when every stated range in the prediction contains the result; "held except N ranges" otherwise, with the missed ranges given in the detail. The two exceeded upper bounds in Q2 and Q5 (route arm on sector targets) are in the direction of a stronger effect than predicted, not a weaker one.

## 6. Counter-results, checked

- **K1, the checks catch it:** did not occur. Every own-target shape, at 0.01, five windows, ×1.0, had 8 of 8 batches naming a drawing for every target direction.
- **K2, the script is suspect:** did not occur (§3).
- **K3, the stop does not drive the timed answer:** did not occur. Tent targets were named the tent by the per-cell rate arm in 0 of 351 (own_chord) and 77 of 314 (own_route) decided cells. K3 was defined on those two shapes only. The gentler own_chord_08, outside it, named the tent in 90 of 162 (56%): with slower settling the timed arm drifts back toward the target's own direction.
- **K4, direction does not set the route answer:** did not occur. The lowest route-arm share was 80.2% (sweep targets).

## 7. Part 2: timing near the surface (a table, not a finding)

These are the package's own lone-cell routes (`obelisk.flow.run`). "Fall" is the rate at which departure falls per unit of rule time, averaged where departure goes from 1.05 to 0.95 times the level. The exponent is the slope of log fall against log departure between the levels named. Full rows, including speed and the time at each of ten levels, are in `own-target-output.txt` (PART 2).

| speed law | drawing | seed (start departure) | fall at 0.3 | 0.1 | 0.01 | 0.001 | exponent 0.3–0.1 | 0.1–0.01 | 0.01–0.001 | time to 0.1 | time 0.1 → 0.001 | lands at |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| gradient | tent | 4 (0.44) | 0.521 | 0.322 | 0.106 | 0.0339 | 0.44 | 0.48 | 0.49 | 0.72 | 0.54 | 1.32 |
| gradient | tent | 0 (0.76) | 0.554 | 0.347 | 0.116 | 0.036 | 0.42 | 0.48 | 0.51 | 1.13 | 0.50 | 1.69 |
| gradient | tent | 1 (1.15) | 0.505 | 0.313 | 0.102 | 0.0322 | 0.44 | 0.49 | 0.50 | 1.74 | 0.56 | 2.37 |
| gradient | sector | 4 (0.44) | 0.351 | 0.188 | 0.0606 | 0.0193 | 0.57 | 0.49 | 0.50 | 1.11 | 0.95 | 2.16 |
| gradient | sector | 0 (0.76) | 0.245 | 0.123 | 0.0393 | 0.0123 | 0.63 | 0.50 | 0.50 | 2.25 | 1.46 | 3.87 |
| gradient | sector | 1 (1.15) | 0.302 | 0.159 | 0.0512 | 0.016 | 0.59 | 0.49 | 0.51 | 2.20 | 1.13 | 3.45 |
| gradient | sweep | 4 (0.44) | 0.867 | 0.437 | 0.132 | 0.0412 | 0.62 | 0.52 | 0.51 | 0.46 | 0.43 | 0.93 |
| gradient | sweep | 0 (0.76) | 1.00 | 0.508 | 0.153 | 0.0485 | 0.62 | 0.52 | 0.50 | 0.58 | 0.37 | 0.98 |
| gradient | sweep | 1 (1.15) | 0.696 | 0.35 | 0.104 | 0.033 | 0.63 | 0.53 | 0.50 | 1.01 | 0.53 | 1.60 |
| gradient_x_departure | tent | 4 (0.44) | 0.156 | 0.0321 | 0.00104 | 3.31e-05 | 1.44 | 1.49 | 1.50 | 3.39 | 54.2 | never (run to 64) |
| gradient_x_departure | tent | 0 (0.76) | 0.166 | 0.0346 | 0.00114 | 3.62e-05 | 1.43 | 1.48 | 1.50 | 3.95 | 50.2 | never (run to 64) |
| gradient_x_departure | tent | 1 (1.15) | 0.151 | 0.0311 | 0.00102 | 3.29e-05 | 1.44 | 1.49 | 1.49 | 4.88 | 56.3 | never (run to 64) |
| gradient_x_departure | sector | 4 (0.44) | 0.105 | 0.0189 | 0.000602 | 1.91e-05 | 1.56 | 1.50 | 1.50 | 5.37 | 95.1 | never (run to 256) |
| gradient_x_departure | sector | 0 (0.76) | 0.0735 | 0.0123 | 0.000391 | 1.24e-05 | 1.63 | 1.50 | 1.50 | 9.09 | 146.8 | never (run to 256) |
| gradient_x_departure | sector | 1 (1.15) | 0.0903 | 0.0157 | 0.000494 | 1.57e-05 | 1.59 | 1.50 | 1.50 | 7.67 | 113.4 | never (run to 256) |
| gradient_x_departure | sweep | 4 (0.44) | 0.26 | 0.0439 | 0.00132 | 4.15e-05 | 1.62 | 1.52 | 1.50 | 2.24 | 43.8 | never (run to 64) |
| gradient_x_departure | sweep | 0 (0.76) | 0.301 | 0.0505 | 0.0015 | 4.72e-05 | 1.62 | 1.53 | 1.50 | 2.24 | 37.5 | never (run to 64) |
| gradient_x_departure | sweep | 1 (1.15) | 0.209 | 0.0351 | 0.00105 | 3.32e-05 | 1.62 | 1.52 | 1.50 | 3.43 | 54.8 | never (run to 64) |

[F8] "never" in the last column is the law's consequence (under `gradient_x_departure` departure falls roughly as one over time squared, so it reaches zero only as time grows without bound), not something the finite runs (to rule time 64 or 256) show by themselves.

From the equations alone (predictions E-d), the fall under `gradient_x_departure` is the fall under `gradient` times departure at the same point. The table bears this out: for example, sector seed 4 at 0.1 gives 0.188 × 0.1 = 0.0188 against 0.0189 printed.

**The signature a look sequence would have to show.** Below a departure of about 0.1, both declared speed rules close on the surface by a power law, with the same exponent for all three drawings: departure falls at a rate proportional to its square root under `gradient` and to its power three halves under `gradient_x_departure`.

That gives three straight-line plots against the looks' dates:
- **Lands:** if the stand lands, the square root of departure falls on a straight line that reaches zero at a finite date. Between equally spaced looks, the steps shrink only as the square root of departure: a threefold fall in departure shrinks the step about 1.7-fold.
- **Only approaches:** one over the square root of departure rises on a straight line. The same threefold fall shrinks the step about 5.2-fold.
- **Own target:** a writer settling on a target of his own shows neither. His departure levels off at a positive value. [F8] With the exponential settling of own_chord, the gap to that value shrinks by a fixed fraction per look; with the rule stopped short (own_route), the stand moves as the rule does and then halts abruptly.

Three practical limits apply:
- Telling these apart needs at least three dated looks of one stand inside the band where the exponent has settled (departure below about 0.1) and well above the blur. At a blur of 0.01 that is departures between about 0.1 and 0.03.
- The rule's time scale is unknown on real data (SCOPE §3.2), so only the exponent, not the speed, can be read.
- The exponent does not change if all departures are multiplied by a constant, so the height-to-departure conversion's scale does not matter. A shift of the surface's position does matter: an error in where the conversion puts the surface reads as a target short of it, or beyond it.

This is a description of the rule's numbers. It makes no claim about real writers.

## 8. What this establishes and what it does not

**Establishes, in the declared synthetic system only:**
- The scope's per-stand checks W, M, G1 and G2 do not reject a writer settling on a target of his own short of the surface. With six looks at a hundredth, every batch names a drawing, for each settling shape and target direction tried. [F6] "Every batch" means 8 blur draws over one fixed set of 60 targets per direction. [F3] With coarser blur or only three looks this is no longer true for every shape: the gentle settler (0.8 per look) gave 0 of 8 at 0.03, and with three looks at either blur; own_chord gave 0 of 8 at 0.03 with three looks.
- [F3] How often they pass such a writer, compared with the rule's own motion, ranges from about half as often to more often, by shape and blur. At a hundredth with six looks: own_chord 351–353 and own_route 314–391 of 480, against true motion's 320 / 320 / 474; own_chord_08 162–177, about half. [F5] At three hundredths own_chord passed 169 of 479 against true tent motion's 33 of 475. That comparison is conditional on the declared settling factor (0.6) and step size (first step median 0.15). It follows from the checks' definitions: G1 rejects paths straight at constant speed, so it favours strongly slowing paths; G2 asks only whether the rule beats a straight line, so a path the line fits badly passes it easily.
- **The timed answer reflects how the writer slows.** For targets on the tent's route it names the sweep (329 of 351 cells for own_chord); with gentler settling (0.8) it shifts back toward the tent (90 of 162). This was a genuine test (counter-result K3).
  - For targets on the sector's or the sweep's route both answers name that drawing, so agreement between them is no guard.
  - For targets on the tent's route they disagree (sweep against tent).
- **A stand that follows the true rule and stops short** is named correctly under the sector and the sweep. Under the tent the timed arms name the sweep. [F7] Split by stand: the stands that actually stop are named the sweep in 210 of 281 cells; those that never stop within the looks (true tent motion) are named the tent in 33 of 33.
- **The bend test would not have caught any of this** (at most 7% of cells).
- [F3] Row 12's class ("a drift shaped like the rule's own motion over the observed span") therefore contains, besides reader artefacts, behaviour the adviser's lenses expect of real writers (#53; not observed).

**[F2] Follows from the construction (predictions E-a), not established by the run:**
- **The route-only answer names the drawing whose route holds the target.** Every target was placed on a drawing's own route, and a chord between two points of route X departs from route X only by the route's bend. The pilot measured nothing about the checks by this. [F1] It does not hold off-route (below).

**[F1] Contradicted by the reviewer's off-route probe (not part of this run; not committed before it ran):**
- The first version of this section said that a target off every route "would show as a stand moving against the rule, the case the scope's rule-fit check addresses (§3.4)". **That is true only for targets that move outward or rise.**
- **Inward-and-downward targets off every route pass.** The probe placed each target inward and downward, the signs the rule-fit check accepts, a median 10° from the nearest drawing's route (quartiles 3.9° and 21.3°, maximum 36.5°). At a hundredth, six looks, ×1.0, 415 / 410 / 415 of 480 cells passed W, M, G1 and G2, more than true tent motion's 320, and 24 of 24 batches named a drawing.
- **What those batches named.** Single stands' answers were close to chance (route arm 64% "error" against the probe's arbitrary column labels). Yet every batch was named the tent by the route-only arm and the sector by the per-cell rate arm, in each of three independent target sets. So the timed and route-only answers disagree here too, and the confident pooled answer reflects neither the targets' directions nor any drawing in force.
- **Targets that move away from the surface (departure rising)** (the probe's off_out; targets that rise while their departure still falls were a different variant and passed in 24 of 24 batches) were stopped at a hundredth (5 / 6 / 5 of 480 cells, 0 batches), by G2. They leaked at three hundredths (9 of 24 batches with six looks, ×1.0).
- **Probe files:** `review-probe-offroute.py` and `review-probe-offroute-output.txt` (committed with review.md at 63c77d7). It used one settling factor (0.6), one length range and one target set per column. It is a reviewer probe, not committed in advance of its runs, and its numbers have not been reproduced by the owner.

**Does not establish:**
- Anything about real writers, real readers or the ratification corpus. No reader was called, and nothing here shows that writers do settle on targets of their own.
- That the shapes tried exhaust the class. Exponential settling at two rates and the rule stopped short are three members of it; the reviewer's probe adds off-route settling at one rate. Overshoot, a return after a disturbance and steps were not tried.
- That the targets' directions are realistic. In this run they were put on the drawings' own routes by construction (see [F2] above; for off-route targets see [F1] above).
- Anything about how often the real test would err. The pilot measures whether the checks reject this adversary, not a decision error rate over a realistic mix of writers.
- Anything about H1. Part 2 is the declared rule's own timing.

**The rule's standing.** The motion rule is W-030, whose recorded scope reads, word for word from `theory/APPROVALS.jsonl`:

> Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

Will's words were "okay agreed". Nothing in this pilot is adopted, and no theory text changes. The own-target shapes, the d* range and the target construction are my declared simulation choices, not theory.

## 9. Drafted wording for the scope (drafted here, NOT applied to SCOPE.md)

[F1, F3] Rewritten after the review. The first version held only because the targets sat on the drawings' routes, gave no blur or look count, and promoted the adviser's expectation to a fact.

**SCOPE §3.3, the parenthesis in the conclusion's first sentence.** Replace "(each with at least three dated looks; a straight drift that slows is not excluded by it)" with:

> (each with at least three dated looks; neither a straight drift that slows nor a writer settling on a target of his own short of the surface is excluded by it: in a synthetic pilot at a blur of a hundredth with six looks, such writers passed these checks from about half as often as the rule's own motion to more often, by how fast they settled, and every batch named a drawing; for targets on a drawing's own route the timed answer followed the shape of the writer's slowing, and for targets inward and downward but off every route, in a reviewer's probe, both answers were confident and reflected neither the targets' directions nor any drawing in force)

**SCOPE §3.3, a sentence after "The route-only answer is [...]":**

> Agreement between the timed and route-only answers is not evidence against a writer settling on a target of his own: in the pilot, for targets on a drawing's own route, they agreed whenever the target lay on the sector's or the sweep's route and disagreed when it lay on the tent's; for targets inward and downward but off every route (a reviewer's probe) they disagreed, while in the probe's any-inward variant they agreed. Disagreement is a symptom worth reporting; agreement clears nothing.

**SCOPE §5.3, row 12.** Add to the adversary column:

> ...; and a writer settling on a target of his own short of the surface (an approach that slows to a stop at a writer-specific departure above zero; behaviour the adviser's lenses expect of real writers, #53, not observed).

Replace the tested column with:

> **yes, and not caught** (own-target pilot, #55; predictions committed at f8cb96c before the run; reviewer's off-route probe at 63c77d7, not pre-committed). At a blur of a hundredth with six looks, every batch named a drawing for settling at 0.6 and 0.8 per look and for the rule's own motion stopped short, with targets on each drawing's route, and for settling at 0.6 per look toward targets inward and downward but off every route. Batches are blur draws over one fixed target set. At three hundredths, or with three looks, the slower settling gave no result. For on-route targets the timed answer named the sweep for tent-route targets; for off-route targets every batch was named the tent by route only and the sector with timing, while single stands were near chance. Targets moving away from the surface (departure rising) were stopped at a hundredth (by G2) but not reliably at three hundredths. A bend test caught at most 7% of cells. Still not bounded beyond these shapes.

## 10. What was not run

- **Shapes not tried:** overshoot, return after a disturbance, step-like settling (Bach), and a mix of settling and true-motion stands within one batch. [F1] Targets off the rule's routes were not tried by this run. The reviewer's probe tried them at one settling factor and one length range; the owner has not rerun them under predictions of its own.
- **Other designs not run:** mixed paces (v2's 2^U(−1, 1)) with own targets; batches of 10; and the matched synthetic twin (SCOPE §3.3), which runs only after real looks exist.
- **No new guard was designed or tested.** Two candidates were not attempted:
  - a fit whose end level is left free, set against one forced to end on the surface (ADVICE §6);
  - the near-surface exponent of §7 as a per-stand test.

  Either would need its own predictions.
- **Not touched:** no reader call, no real data, no Founding Reader fetch; no edit to SCOPE.md, CLAUDE.md or the tracker.
- **Review:** done (starscream, review.md, pass with changes, 8 findings; committed at 63c77d7). F1–F8 are applied in this file only; nothing was rerun for them. [F7] The by-stand split is the reviewer's figure, not recomputed by the owner.

## 11. Runtime and how to reproduce

- **Whole process:** 190.9 s wall, 620.9 s user CPU, on 4 workers, on a machine shared with two other simulations.
- **Part 1** (worlds and scores: 5 modes, the two controls and three own-target shapes, × 960 jobs): 161.5 s after the grid load. Targets were built in 5.6 s.
- **Part 2:** 0.1 s.
- Within the brief's budget of 30 minutes on at most 4 workers.

```bash
W=/path/to/worktree; P=$W/records/runs/20261027-own-target-pilot
/usr/bin/python3 -u $W/records/runs/20261024-ident-protocol/build_cache.py 0.005 0.005 1.9 5 /tmp/cache.json   # blob 5ec09901ab51
mkdir -p /tmp/own55-empty && cd /tmp/own55-empty
/usr/bin/python3 -u $P/own_target_pilot.py /tmp/cache.json 4 > own-target-output.txt
```

The control comparison used for §3 (scratch, not kept in the repository). It parses every `[equal]` and `[decel_in]` block, meaning the header line plus its 4-space-indented lines, from `timescale-v4-output.txt` and from `own-target-output.txt`, and compares them as strings: 16 blocks each, 0 differences, nothing extra.

## Files

- `brief.md`: the brief as received.
- `predictions.md`: predictions, committed at f8cb96c before the run.
- `own_target_pilot.py`: the pilot. It imports `timescale_check_v4.py` unchanged.
- `planning_targets.py`, `planning_noise_free.py`, `planning-targets-output.txt`, `planning-noise-free-output.txt`: noise-free planning, before the predictions (disclosed in predictions.md §2).
- `own-target-output.txt`: the run's output. Its first line prints HEAD f8cb96c and the predictions' sha256.
- `RESULTS.md`: this file (first version committed at 8540403; this version applies review findings F1–F8 at af0b0c1 and the recheck's R1–R3).
- `review.md`, `review-probe-offroute.py`, `review-probe-offroute-output.txt`: starscream's review and off-route probe (the reviewer's files; committed at 63c77d7).

STATUS: done, not run: other settling shapes (overshoot, return, steps), off-route targets under the owner's own predictions, mixed paces, batches of 10, the matched twin, any new guard; review applied (F1-F8, RESULTS.md only, no rerun); paths records/runs/20261027-own-target-pilot/RESULTS.md (this revision uncommitted; first version and own-target-output.txt at 8540403)
*Status correction (2026-10-29, tracker #104):* this revision is committed at af0b0c1, and the recheck's R1-R3 at ac24218 (both on main).
