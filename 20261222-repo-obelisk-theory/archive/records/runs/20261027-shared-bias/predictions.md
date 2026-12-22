# Predictions: shared-bias sensitivity of the pooled decision (tracker #73)

```text
tracker: #73   owner: quintus-prime   reviewer: to be named by the head (never the owner)
written: 2026-10-27, worktree obelisk-head-handover-a8d468 at HEAD 3272cca, before any distorted record was scored
status: synthetic pilot in the declared system (W-030). Nothing is adopted. The drawing rule stays unselected (#8).
script: shared73.py (this folder); machinery copied from #64's pilot64.py (blob e63ac53f...), not edited
```

**What was run before these predictions were written (disclosed).** Only `shared73.py plan`
(`plan-output.txt`): 300 default-pool stands with keys `plan73` (not the run's stands), noise-free and
**undistorted**. It prints each drawing's true displacement per window, its angle, and each other drawing's
best-rate prediction from the same true start. No distorted look was scored by any flow call before this
file was written. Its main facts, used below:
- Per window the cells move far: median height falls of 0.06-0.09 (tent), 0.04-0.06 (sector) and
  0.06-0.21 (sweep), with departure falls about twice that.
- **Direction of motion** (angle from straight down toward straight inward), medians:
  - tent about 61 degrees, sector about 69, sweep about 58-61;
  - from the same start, the sweep's prediction is about 3 degrees more downward than the tent's;
  - the sector's is about 7-8 degrees more inward than the tent's.
  - So the tent and the sweep are about 3 degrees apart; the sector is far from both.
- Windows starting within 0.0875 of the surface: 6% (tent), 2% (sector), 16% (sweep). The sweep is the drawing
  whose cells reach the surface within three windows.

**What was run after the first draft (sha256 2bafdfa7...), also disclosed.** None of it changed a predicted
number or range.
- **A wiring smoke test** (`SHARED73_SMOKE=1`: 80 stands, keys `smoke73`, not the run's; output kept in
  `dev/smoke-output.txt`). The owner read only its stage, timing and clip-count lines. It did not read the
  tallies.
- **A timing probe** of `score` on 12 stands (keys `timing73`, undistorted): about 0.1 s per stand on one
  core while another pilot was running; the route-only arm costs almost nothing beside the timed arm.
- **A unit check of the four tests and T3 on made-up numbers** (no flow call, no pilot stand): random places,
  two readers, a known offset or date drift, 400 batches per setting.
  - It gave T1 power at an offset of 0.005 of 34%, 63% and 96% at N = 10, 20 and 40. At 0.01 it gave 94%,
    100% and 100%. These are inside P8's ranges, which were already written.
  - The drift control gave T3h 53%, 89% and 100%, inside P12.
  - It also showed that **T2's false-alarm rate is about 0, not 1%**: 0 of 400 at every N with no bias. See
    E-4, last item, added after the check.
- **Changed after the first draft:**
  - the stage order (e2 now runs before family c; §0);
  - P14 (runtime, with the probe's figure);
  - E-4's last item;
  - this disclosure.

## 0. Frozen design and the rules for reading the run

**Design.** As in `shared73.py`'s docstring, which is part of this freeze:
- **Stands.** #64's default pool with #64's own keys: the same 2,000 stands, paces, noise-free records and
  reader-A blur. N = 10, 20, 40, with 200, 100 and 50 nested batches per truth. Four looks per stand, blur
  0.01 in height and departure.
- **Decision.** The governing stand-by-stand family of v2.1 at the check σ ×1.25. Condition (a) is off in the
  decision arm: the arm measures what pooling answers when the bias goes unchecked. The timed answer
  governs; route-only is reported beside it (W-033).
- **Distortions**, each the same for every look of every stand, applied as g(true place) followed by the blur:
  - (a) height offset;
  - (b) departure offset;
  - (c) both coordinates, the same signed size (+s, +s) and (-s, -s);
  - (d) departure × f and height × f.
  - (e) rounding after the blur. e1 rounds both coordinates to 0.1, exactly #64's rounding model. e2 rounds
    height to 0.1 and departure to 0.25 (#52's round_d0.25). The check σ is per coordinate,
    √(0.01² + q²/12) × 1.25. The route σ for e2 is the root mean square of the two coordinates' σ.
  - After a distortion, height is clipped to [0, 0.999] and the axis distance to ≥ 0. Both clips are counted.
- **Reader B and the tests.** Reader B has its own blur and is one of: clean; same (the shared case); mirror;
  indep (a random option of the same family and size, drawn per batch).
  - The tests are SCOPE-V2 §3.1's (a2) tests, each at 1%:
    - T1h and T1d: the mean of the per-look A − B differences, in height and in departure;
    - T2h and T2d: the correlation of the per-window differences of the two readers' displacements with the
      window's date.
  - "Detected" means any of the four.
  - T3, the correlation of the per-look differences with the look's date, is reported beside them and is
    **not** the scope's test.
  - Dates are synthetic: first look U(0, 10), then a gap U(0.5, 2) per stand. The decision never uses them.
- **Control (detection only).** Reader A has a date-linked height drift of 0.002 × (date − 5). Reader B is
  clean, or has the same drift.
- **Order and budget.**
  - Stages run in this order: generation, base, e1, family d, a, b, e2, then c. Family c goes last because it
    is predicted to repeat family b, so a cut costs the least there.
  - Dispatch stops at 33 minutes. The stage in progress and every later stage are INCOMPLETE, and no rate
    is computed on them.
  - 4 workers.

**Gates (P0).** If a gate fails, everything is printed and nothing is interpreted.
- **G-a.** With no distortion the run must reproduce #64's results.json tallies for
  `D|gauss|0.01|n3|x1.25|PS|all|N10/20/40` exactly. That covers named, wrong (timed and route-only), both
  confusion rows, reasons, stands used and the symptom count, per truth.
- **G-b.** e1 must reproduce `D|round|0.01|n3|x1.25|PS|no_a|N10/20/40` exactly.

**Definitions used below.**
- *Wrong wins* at a (distortion, truth, N) when the batches naming a wrong drawing (both wrong drawings
  together) outnumber those naming the right one. Wins on fewer than 10 named batches are reported but
  marked "thin".
- *The size at which the wrong drawing wins*, per family, direction and truth: the smallest size in the
  frozen list at which wrong wins at N = 40. Sizes are 0.005, 0.01, 0.02 and 0.05 for offsets. For
  factors the steps run 0.9 then 0.8 when squeezing, and 1.1 then 1.25 when stretching.
- *Counts* is #64's counting rule applied per setting: under each truth, named in at least 80% of batches,
  timed error among named at most 5%, and its Clopper-Pearson 95% upper bound at most 15%. The *tolerance*
  of a family is the largest size at which the setting still counts.
- *Leans to*: the wrong drawing named most often.
- *Held / missed*: each prediction below states its own criterion. A prediction with a range is held if the
  measured value is inside the range.

## 1. What follows from the equations alone (stated, so the run's content is not over-read)

- **E-1. A constant offset does not move any displacement.**
  - Every displacement is unchanged, so the sign test, the motion check M and the straight-line check G1 see
    exactly what they saw without it (unless a clip fires).
  - An offset can only move the decision in three ways:
    - the drawings' predictions are evaluated at a shifted place, a second-order effect through how
      the field changes with position;
    - the checks that look at absolute place: W at the surface and floor, and the zone check at 0.35;
    - the check that the rule beats a straight line (G2).
  - **Reworded estimand:** how far the drawings' predictions change when read from a shifted place, as seen
    through the checks. It is not "whether a shared offset is added N times". It is, but the decision reads
    displacements, which the offset leaves alone.
- **E-2. A bias that is identical in both readers cancels exactly in their difference.** No test built on
  A − B can see it. The "same" rows therefore measure only the false-alarm rate of the four tests with two
  independently blurred readers. **Reworded estimand:** the false-alarm rate of (a2) when the bias is
  shared exactly. It is not a detection rate.
- **E-3. T1's power against a constant offset is closed form.**
  - For an offset Δ between the readers, the per-look difference is Δ plus blur of 0.01·√2.
  - Over 4N looks the test statistic is about Δ·√(4N)/(0.01·√2).
  - The run checks the implementation, not the statistics.
- **E-4. The scope's trend test, as worded (displacement differences against date), is blind by
  construction to two things:**
  - a constant offset, which cancels in a displacement;
  - a drift linear in date. That adds the constant c·(date gap) to each window's difference, which is not
    correlated with the window's date.
  - So it can see only a drift whose rate changes with date. The control row tests this. T3 is shown beside
    it as a candidate repair (proposed, not adopted).
  - Added after the unit check: consecutive windows share a look, so a stand's window differences telescope.
    Their sum is the last look's difference minus the first's. The stand-to-stand part of T2's variance is
    therefore about a third of what an independent-windows test assumes, and T2 is far below its nominal 1%
    when nothing is biased. It is conservative as well as blind.
- **E-5. A scale error on one coordinate rotates every observed direction of motion.**
  - With angle θ measured from straight down, the observed angle is atan(f·tan θ) for departure × f, and
    atan(tan θ / f) for height × f.
  - At θ ≈ 61°: departure × 0.9 turns the direction 2.6° downward; × 0.8, 5.7°; × 1.1, 2.3° inward;
    × 1.25, 5.1° inward. Height × f turns it the opposite way by about the same amounts.
  - Set against the plan's gaps (tent-sweep about 3°, tent-sector about 7-8°), this rotation gives the
    flips predicted in P5 to first order. The run adds the blur, the per-stand rate fit, the checks, the
    shift of place that comes with a scale, and clipping.

## 2. Predictions

**P0. Gates.** G-a and G-b both reproduce exactly. *Held* if both report no mismatch.

**P1. Family (a), height offset.**
- Wrong never wins at any size up to ±0.05, under any truth, at any N.
- For |s| ≤ 0.02 the timed error among named is within ±3 points of the base row at every (truth, N). At
  |s| = 0.05 it is within +10 points.
- The setting counts at every N where the base counts (10, 20, 40) for |s| ≤ 0.02; at 0.05, it counts at
  N = 20 and 40.
- Any extra error stays inside the tent-sweep pair: a tent truth named the sweep, a sweep truth named the tent.
- No-answer shares are within ±3 points of the base row.
- **Size at which wrong wins: none. Tolerance: at least 0.02 (prediction), at least 0.05 at N ≥ 20.**

**P2. Family (b), departure offset.**
- As P1, with one exception: **+0.05**. With +0.05, the windows of stands that have reached the surface read
  0.05 off it, W keeps them, and every drawing's prediction from there lands short of the observed place.
  - So the sweep's timed error rises at least 5 points above the base row at N = 10, leaning to the tent.
  - Wrong still does not win.
  - The setting does not count at N = 10.
- At −0.05, the sweep's no-answer share may rise. Its error stays within the base row +3 points.
- **Size at which wrong wins: none. Tolerance: 0.02 (prediction).**

**P3. Family (c), both offsets.** As P2: the departure part decides. At (+0.05, +0.05) the sweep's error rises
at least 5 points at N = 10, leaning to the tent. Otherwise as P1. **Size at which wrong wins: none.**

**P4. Leans under offsets.** Where an offset row's error exceeds the base row, the extra wrong answers go to
the sweep under a tent truth, and to the tent under a sweep truth. *Held* if that holds in at least 80% of the
extra wrong batches, pooled over offset rows.

**P5. Family (d), scale factors.** Predicted outcome per (factor, truth). W = wrong wins at N = 40 (and at
N = 10 and 20 unless marked borderline), with the drawing it leans to. R = wrong never wins.

| factor | tent in force | sector in force | sweep in force |
|---|---|---|---|
| departure × 0.8 | W, sweep | borderline, tent | R |
| departure × 0.9 | W, sweep | R | R |
| departure × 1.1 | R | R | W, tent |
| departure × 1.25 | W, sector | R | W, tent |
| height × 0.8 | W, sector | R | W, tent |
| height × 0.9 | R | R | W, tent |
| height × 1.1 | W, sweep | R | R |
| height × 1.25 | W, sweep | borderline, tent | R |

*Held* if:
- every W cell has wrong winning at N = 40 and leaning as stated;
- every R cell has wrong winning at no N;
- "borderline" makes no claim on W or R, only that wrong answers, if any, lean to the tent.

**Size at which wrong wins:**
- tent: departure squeezed to 0.9 (to the sweep), departure stretched to 1.25 (to the sector), height
  stretched to 1.1 (to the sweep), height squeezed to 0.8 (to the sector);
- sweep: departure stretched to 1.1, and height squeezed to 0.9 (both to the tent);
- sector: none, or 0.8 / 1.25 (borderline).

**No factor setting counts at any N.** Every row has at least one W truth. **Tolerance below 10%** in the scale of
departure relative to height. By E-5, the scale error at which the tent-sweep call starts to fail is about
5-6%. That is an extrapolation, not measured here (no factor between 0.9 and 1.1 is run).

No-answer shares are within ±5 points of base for the departure factors. No claim for the height factors:
- at × 1.25, heights above 0.8 clip at the top;
- at × 0.8, the zone check removes stands whose first look falls below 0.35.

**P6. Family (e), rounding.**
- **e1** equals #64's no_a row exactly (gate G-b): the tent is named in 6/200, 1/100 and 4/50 batches; the
  sweep in all of them, wrong in 11/200 at N = 10.
- **e2:**
  - the tent is named in at most 15% of batches, and the sector in at most 40%, at every N, mostly through
    the sign test's no-count or too few stands passing;
  - the sweep is named in at least 80% of batches at N ≥ 20, with timed error at most 10%;
  - where a wrong drawing is named under e2, it leans to the sector (#52 probe A's round_d0.25 leaned that way).
- **Size at which wrong wins:** e1, for the tent at every N, but thin (4 of 6, 1 of 1 and 3 of 4 named, from
  #64). e2, no claim beyond thin counts.

**P7. Detection, the shared case (reader B = same).** "Detected" in at most 6% of batches, pooled over truths,
for every distortion and N. This is E-2's false-alarm rate, not a detection.

**P8. Detection of offsets, reader B clean.** Batches detected, pooled over truths, mostly through T1 in the
offset's coordinate:

| size | N = 10 | N = 20 | N = 40 |
|---|---|---|---|
| 0.005 | 15-50% | 50-85% | ≥ 90% |
| 0.01 | ≥ 90% | ≥ 95% | ≥ 99% |
| 0.02, 0.05 | ≥ 99% | ≥ 99% | ≥ 99% |

- **Mirror** (reader B biased the opposite way): as clean at twice the size, so ≥ 90% even at 0.005.
- **Indep:** within ±10 points of the average of the same row and the mirror row.

**P9. Detection of scale factors.**
- Reader B clean, or mirror: ≥ 99% at every N and factor. A scale moves the mean place by (f − 1) times the
  mean height or departure, about 0.5, far above the test's resolution.
- Indep: 35-65%.
- Same: P7.

**P10. Detection of rounding** (e1, e2), every reader-B option including clean: detected in at most 8% of
batches. A rounding error is a fixed function of place but averages to about zero over a population's
spread of places. **The mean-difference test cannot be what catches rounding.** The scope's (a1) re-read
dither check is.

**P11. The scope's trend test (T2h, T2d).**
- Flags at most 6% of batches in every offset row, under every reader-B option. This is E-4: exactly blind.
- At most 15% in the factor and rounding rows.

**P12. Control (a date-linked drift in reader A, detection only).**

| test | N = 10 | N = 20 | N = 40 |
|---|---|---|---|
| T3h (not the scope's) | 25-75% | ≥ 70% | ≥ 95% |
| T2h (the scope's trend test) | ≤ 6% | ≤ 6% | ≤ 6% |
| T1h (part of the drift is a mean shift) | 10-70% | 10-70% | 10-70% |

- With the same drift in reader B: every test at most 6%.
- **If P12 holds, the scope's trend test cannot see a reader whose placements drift steadily with the date.**
  That is the case it was written for. This is a design finding for v2.2, not a result about any reader.

**P13. Wrong and undetected** (named wrong and not flagged), pooled over truths, family (d):
- reader B clean or mirror: at most 1 batch per (factor, N);
- reader B same: equal to the wrong count, since nothing is flagged beyond false alarms;
- reader B indep: 30-70% of the wrong count.

**P14. Runtime.** 22-33 minutes on 4 workers. Generation takes about 2 minutes; each of the 35 scoring stages
about 35-45 s. No stage is cut. *Missed* if outside that range or if any stage is cut.
- A timing probe after this file's first draft measured about 0.1 s per stand on one core while another pilot
  was running, about 50 s per stage on 4 workers, so the run sits close to the cap under contention.
- If a cut happens, it falls in family c, which runs last.
- The head is asked to launch the run when no other pilot is running.

## 3. What the line for Will is predicted to say (for the head, not a ruling)

If P1-P5 hold, the tolerance to demand of the blur study is:
- **A shared offset is cheap.** At these sizes it barely moves the decision, and a clean second reader finds
  an offset of a hundredth.
- **The ratio of the departure scale to the height scale has to be known to within a few percent.** A 10%
  squeeze or stretch of one against the other turns the tent into the sweep or the sweep into the tent. A
  second reader catches it only if that reader does not share it, and the run does not test anchors at
  known places.

The scale is the reader's conversion. #52's probe A and #56 already treat it as declared and varied; this
predicts it is the governing tolerance.
