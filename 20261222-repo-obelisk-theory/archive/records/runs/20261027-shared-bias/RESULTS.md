# Results: shared-bias sensitivity of the pooled decision (tracker #73)

```text
tracker: #73   owner: quintus-prime   reviewer: to be named by the head (never the owner)
predictions and script: committed by the head at b52e7be BEFORE the run (predictions.md sha256 5672f19f…,
  shared73.py git blob 7856356a…, sha256 17ada99f…); the run printed both and "predictions last committed:
  b52e7be 2026-10-27T18:07:27-05:00"
run: 2026-10-27 18:39:47 to 19:01:03 CDT (1,276.6 s), /usr/bin/python3 3.9.6, 4 workers, an empty scratch working
  directory, sector grid git blob 5ec09901ab51…; started after a load wait (load-wait.txt; 1-minute load 5.10 < 8)
HEAD printed by the run: ca2ed7b, not 2d057bc. The head committed 46676ce and ca2ed7b (#72's review files:
  records/runs/20261027-lean-attraction/review.md and .github/scripts/test_claims_register.py) during the load
  wait. Whole-scope check: `git diff 2d057bc ca2ed7b` is empty over package/, the three imported run folders and
  this folder, and the reviewer confirmed that every blob the run printed equals the file in the worktree. [F8: a
  comparison with the killed run's printed blob list was dropped here; that output was deleted and the
  comparison cannot be checked from the record.]
restart: a first run, started 18:19:46 at 2d057bc, was killed by a machine restart during generation. Its partial
  outputs (run-output.txt, time-output.txt, start-time.txt, load-wait.txt) were deleted; this run is the whole
  pilot again from the committed script, unchanged.
committed: results at 7206975 (by the head); review at cc8e0d8 (starscream, review.md: pass with changes, 8
  findings). This revision applies F1-F8 without a rerun; each change is marked [F#]. The reviewer's probe is
  copied into this folder as review-probe-rev73.py / -output.txt / .json (reviewer cases, not committed before
  the run, not part of the frozen design).
outputs: run-output.txt (the run's own print), results73.json (every tally), time-output.txt, start-time.txt,
  load-wait.txt; posthoc-output.txt (from posthoc73.py), check-output.txt (from check73.py)
post-hoc files, disclosed: posthoc73.py (sha256 8d14f298…) was written by the previous instance after the
  predictions were committed and before any tally existed; it only arranges results73.json's tallies (tables of
  sizes at which the wrong drawing wins and tolerances). I kept it unchanged because it is the table printer I
  would have written. check73.py (sha256 ea4e76da…) was written by me AFTER this run; it applies predictions.md's
  own criteria to results73.json and computes nothing about the world.
status: synthetic pilot in the declared system. Nothing is adopted. The drawing rule stays unselected (tracker #8).
  Reviewed (cc8e0d8): pass with changes; changes applied at 3011c5e; recheck pass with three wording changes, applied by the head.
```

## 1. In plain words

The real-motion test pools many writers' dated looks and names a drawing. It needs every look's blur to be
**the writer's own**, not a mistake shared by every placement. This pilot gave every look of every writer
**the same mistake** and asked two things: when does the pooled answer go wrong, and would a second, unrelated
reader notice? Three kinds of shared mistake were tried, at a blur of a hundredth with four dated looks per writer,
in groups of 10, 20 and 40 writers:

- **A shift**: every placement too high (or too low), or too far from the surface (or too near), by half a
  hundredth up to five hundredths of the cone.
- **A squeeze or a stretch**: every distance from the surface, or every height, multiplied by 0.8, 0.9, 1.1 or 1.25.
  In the run every squeeze is **anchored at the floor or the surface**: placements on the floor or the surface stay
  put and the rest are pulled toward it. [F1]
- **Rounding**: every placement snapped to steps of a tenth (as #64 already did), or the distance from the surface
  to steps of a quarter.

[F5] The drawings are named by their pictures where it helps: the **tent**; the **cone-hanging drawing** (it hangs
copies of the cone below each cell; in the tables, the sweep); the **own-distance drawing** (it keeps each cell
within its own distance from the top point; in the tables, the sector).

**A shared shift on its own barely matters.** [F3] Up to five hundredths in height, and up to two hundredths in
distance from the surface, the answers are the same as with no shift, to within a batch or two, under every truth
and group size. That was expected for the movements: the decision reads how far each writer moved between looks,
and a shift added to every look cancels in every movement. What remains is first order in the shift, not second
order as predictions.md E-1 said [F3]: the drawings' predictions are read from the shifted place, and some checks
look at absolute place. It is small here only because the predicted movement changes slowly with place over
most of the pool. The one visible effect: a shift of five hundredths away from the surface raises the tent's
error in groups of 10 from 4% to 9%, all of it naming the cone-hanging drawing. A reviewer case split it [F3]:
about 6 of the 9 extra wrong groups come from reading predictions at the shifted place, and about 3 from windows
near the surface that the window check now keeps. **A shift and a squeeze together compound** (next paragraph and
section 4.4) [F3].

**A squeeze or stretch of one direction against the other is what matters.** It turns every observed direction of
motion, and the tent and the cone-hanging drawing move only about three degrees apart.
- Multiply the distance from the surface by 0.8, or the height by 1.25, and a true tent is called the cone-hanging
  drawing in nearly every answered group (93-100%). Multiply the distance by 1.25, or the height by 0.8, and a true
  tent is called the own-distance drawing in 70-82% of answered groups. A true cone-hanging drawing is then called
  something else in every group, mostly the tent. [F4] "The wrong drawing wins nearly every time" at 20-25% holds for
  a true tent in two of its four directions (in the other two, distance stretched or height squeezed, it is wrong in 70-82% of answered groups) and for a true cone-hanging drawing (in two of the four directions); it **never**
  holds for a true own-distance drawing.
- At a 10% error the outcome depends on the direction. **Squeezing distance against height** (distance × 0.9, height
  × 1.1) makes the tent a coin toss: called the cone-hanging drawing in 44-56% of the groups that gave an answer
  [F7] when the distance is squeezed, 10-26% when the height is stretched. [F4] Only 10, 20 and 40 writers were
  tried: the error falls slowly with more writers (56%, 48%, 44%), and where it would settle with many more is not
  measured. **Stretching distance against height** (distance × 1.1, height × 0.9) costs the cone-hanging drawing
  16-20% of groups of 10, and 2-5% of groups of 20 or 40. [F6] At 20 writers the stretched distance passes our
  counting rule at exactly its 5% line (5 of 100), a knife edge. One group more and it fails. The squeezed height
  passes at 40 writers (1 of 50).
- **At 5%** (a reviewer case, not part of the frozen design; section 4.4) [F2], squeezing distance by 5% still costs
  a true tent 13% of groups of 10 and 5.05% of groups of 20. It passes the counting rule only at 40 writers. The
  path-alone answer for a true tent is then wrong in 30-42% of answered groups, so the dated and path-alone answers disagree
  in at least 28-30% of honest tent groups at every size. Stretching distance by 5% passes at every size.
- **Where the squeeze is centred matters** [F1]. A reviewer case squeezed distance by 10% about the middle of the
  writers' places instead of the surface. That is the anchored squeeze plus a shift. A true tent was then called the
  cone-hanging drawing in 72-78% of answered groups: the wrong drawing wins at every size, worse than the anchored
  squeeze.
- The own-distance drawing, whose motion points most inward, is never called wrongly more often than rightly under
  any of these.

**The path-alone answer is far more fragile.** Under the same 10% stretch of distance, the answer that uses only the
shape of each writer's path, not its timing, calls a true cone-hanging drawing the tent in 97-100% of groups, while
the dated answer is right in 80-96%. So under a scale mistake the two answers disagree, which is itself a warning
(this was not predicted and was not part of the frozen design). [F2] Under #74's proposed handling ("count a
disagreement as no answer"), that same disagreement turns honest groups into no answer: at a 5% squeeze, 28-30% or
more of true tent groups.

**Rounding to quarter steps in distance** stops the test from naming the tent or the own-distance drawing at all
(every such group ends without an answer). It makes the test call a true cone-hanging drawing something else,
mostly the tent, in 12-25% of groups.

**What a second reader sees.** A second reader with no mistake of his own, reading every look:
- notices a shift of one hundredth in 94-100% of groups at every size. A shift of half a hundredth in one direction
  he notices in about a third of groups of 10, 69-79% [F7] of groups of 20 and 96-100% of groups of 40. The same
  shift in both directions at once he notices more often;
- notices a squeeze **only because of where it is anchored** [F1]. Every anchored squeeze in the run was flagged in
  every group, because pulling everything toward the floor or the surface moves the average placement by about a
  tenth of the cone. The squeeze centred in the middle barely moves the average. Against it a clean second reader
  flagged only 33%, 47% and 56% of groups of 10, 20 and 40, and 59-78% of the wrong tent groups went unflagged.
  **A second reader is not a reliable check on a scale mistake.** Only anchors at known places, or calibration, can
  show the scale (#69);
- does not notice rounding (at most 6% for tenths, and up to 19% for quarter steps in groups of 40).

**What no second reader can see is the same mistake made by both readers.** With the second reader making exactly
the first one's mistake, the tests fire in at most 3% of groups, which is their false-alarm rate, whatever the
mistake and however wrong the answer. For a 25% stretch, 91 of 91 wrong groups of 40 went unflagged.

**The scope's date test is blind to what it was written for.** The scope's second test asks whether the two
readers' differences in each movement grow with the date. It fired in **no** group under any shift (as the
arithmetic says: a shift cancels in a movement), and in **no** group of the control where one reader's heights
drift steadily with the date (a steady drift adds the same amount to every movement over the same gap, which does
not grow with the date). A test on the readers' differences in each placement against its date (not the scope's
wording) caught that drift in 60% of groups of 10, 96% of 20 and 100% of 40.

## 2. What was run

As frozen in `predictions.md` §0 and the docstring of `shared73.py` (committed at b52e7be):
- **Stands.** #64's default pool on #64's own keys: the same 2,000 stands, paces, noise-free records and reader-A
  blur (0.01 in height and in distance from the surface). Four looks (three windows) per stand. Groups of 10, 20
  and 40: 200, 100 and 50 nested groups per truth.
- **Decision.** v2.1's stand-by-stand family at the check blur × 1.25, with the scope's condition (a) **off**
  (this arm measures what the pooled decision answers when a shared mistake goes unchecked). The dated (timed)
  answer governs; the path-alone (route-only) answer is beside it (W-033). The landing-only answer was not
  computed.
- **Distortions** applied to every look of every stand: (a) height offset; (b) departure offset; (c) both, the
  same signed size; sizes ±0.005, ±0.01, ±0.02, ±0.05. (d) departure × f and height × f, f ∈ {0.8, 0.9, 1.1,
  1.25}. (e) e1 rounding to 0.1 in both (#64's rounding model); e2 rounding height to 0.1 and departure to 0.25
  (#52's round_d0.25). After a distortion, height is clipped to [0, 0.999] and the axis distance to ≥ 0.
- **Detection arm.** A second reader B with its own blur and one of: clean; same (A's mistake); mirror (the
  opposite offset, the paired factor 0.8↔1.25 and 0.9↔1.1, or the lattice shifted by half a step); indep (drawn per
  group: same or mirror at random for families a-d, a random lattice phase for e). The scope's tests, each at 1%:
  T1h, T1d (mean A − B per look, height and departure) and T2h, T2d (correlation of the per-window differences of
  the two readers' displacements with the window's date). "Detected" = any of the four. T3h, T3d (per-look
  difference against the look's date; not the scope's) beside. Dates are synthetic and never seen by the decision.
- **Control (detection only).** Reader A = undistorted looks plus a height drift 0.002 × (date − 5); B clean, or
  B with the same drift.
- **Order and budget.** Generation, base, e1, family d, a, b, e2, c, each completely before the next; dispatch cap
  33 minutes. **No stage was cut.**

**A design fact that affects how the detection rates are read.** Reader A's and reader B's blur keys do not depend
on the truth (pilot64's choice, kept for gate G-a). So under an offset, A − B is the same under all three truths
except where a clip differs (282 of 288 offset cells have equal per-truth counts). The detection rates "pooled
over truths" are therefore rates over 200, 100 and 50 independent groups, not 600, 300 and 150. Rates are
unaffected; their precision is that of the smaller numbers. Under factors and rounding the difference depends on
place, so the truths differ.

**Clipping.** 69 looks fall below height 0 through the blur alone; the base row (as #64) applies no clip, and every
other row of families b and d clips them. A positive height offset removes them (a+0.02: 3, a+0.05: 0); a
negative one adds (a−0.05: 281). Height × 1.25 clips 766 looks, nearly all at the top. No axis-distance clip fired.

## 3. Gates and self-tests

- **Counting-rule self-test:** all seven adversarial score tables gave the required verdict (run-output.txt lines
  16-22), including "tent-sweep perfect, tent-sector at chance" and "always names the sweep", which must not count.
- **G-a:** the undistorted row reproduces #64's `D|gauss|0.01|n3|x1.25|PS|all|N10/N20/N40` exactly (named,
  wrong timed and route-only, both confusion rows, reasons, stands used, the symptom count).
- **G-b:** e1 reproduces #64's `D|round|0.01|n3|x1.25|PS|no_a|N10/N20/N40` exactly.
- **GATES {"base": true, "e1": true}; interpretable: True.**

## 4. Results

### 4.1 The decision arm, per distortion and size

Timed and path-alone error are % of named groups, per truth **tent / sector / sweep**. "Counts" is #64's counting
rule per group size (Y/n at N = 10, 20, 40): every truth named in ≥ 80% of groups, timed error ≤ 5% with its
Clopper-Pearson 95% upper bound ≤ 15%. "No answer" is % of all groups.

**Base and offsets (families a, b, c)**

| distortion | counts N10 N20 N40 | timed error % N10 | N20 | N40 | path-alone % N10 | N40 | no answer % N10 |
|---|---|---|---|---|---|---|---|
| base | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 8 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| a+0.005 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 8 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| a+0.01 | Y Y Y | 3 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 7 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| a+0.02 | Y Y Y | 3 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 7 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| a+0.05 | Y Y Y | 2 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 6 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| a-0.005 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 8 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| a-0.01 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 8 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| a-0.02 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 8 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| a-0.05 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 11 / 0 / 0 | 2 / 0 / 0 | 11 / 4 / 0 |
| b+0.005 | Y Y Y | 3 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 7 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| b+0.01 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 7 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| b+0.02 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 6 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| b+0.05 | n Y Y | 9 / 0 / 0 | 2 / 0 / 0 | 0 / 0 / 0 | 3 / 1 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| b-0.005 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 8 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| b-0.01 | Y Y Y | 3 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 9 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| b-0.02 | Y Y Y | 3 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 11 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| b-0.05 | Y Y Y | 3 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 13 / 0 / 0 | 0 / 0 / 0 | 12 / 3 / 0 |
| c+0.005 | Y Y Y | 3 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 7 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| c+0.01 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 7 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| c+0.02 | n Y Y | 5 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 6 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| c+0.05 | n Y Y | 8 / 0 / 0 | 2 / 0 / 0 | 0 / 0 / 0 | 2 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| c-0.005 | Y Y Y | 4 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 8 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| c-0.01 | Y Y Y | 3 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 9 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| c-0.02 | Y Y Y | 2 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 12 / 0 / 0 | 0 / 0 / 0 | 11 / 3 / 0 |
| c-0.05 | Y Y Y | 2 / 0 / 0 | 1 / 0 / 0 | 0 / 0 / 0 | 14 / 0 / 0 | 2 / 0 / 0 | 12 / 4 / 0 |

- Every wrong answer under an offset is a true tent named the sweep, except one true tent named the sector
  (c−0.05, N = 10).
- The base row's tent error at N = 10 is 7 of 178 named (3.9%), close to the counting rule's 5% line. c+0.02 fails
  to count at N = 10 on 9 of 178 (5.06%), two groups more than base. Read c+0.02's "n" as the knife edge, not as an
  effect.
- b+0.05 at N = 10: 16 of 178 tent groups name the sweep (9.0%), against 7 in base. The sweep is unaffected.
- A negative departure offset raises the tent's path-alone error at N = 10 (13-14% at −0.05) and a positive one
  lowers it (2-3% at +0.05). The dated answer moves the other way and by less.

**Factors (family d) and rounding (family e)**

| distortion | counts N10 N20 N40 | timed error % N10 | N20 | N40 | path-alone % N10 | N40 | no answer % N10 |
|---|---|---|---|---|---|---|---|
| departure × 0.8 | n n n | 100 / 38 / 0 | 100 / 32 / 0 | 100 / 32 / 0 | 100 / 66 / 0 | 100 / 76 / 0 | 20 / 6 / 0 |
| departure × 0.9 | n n n | 56 / 2 / 0 | 48 / 1 / 0 | 44 / 0 / 0 | 90 / 6 / 0 | 98 / 0 / 0 | 14 / 4 / 0 |
| departure × 1.1 | n Y Y | 4 / 0 / 20 | 0 / 0 / 5 | 0 / 0 / 4 | 7 / 1 / 97 | 0 / 0 / 100 | 8 / 2 / 0 |
| departure × 1.25 | n n n | 70 / 1 / 100 | 74 / 0 / 100 | 82 / 0 / 100 | 95 / 1 / 100 | 100 / 0 / 100 | 8 / 2 / 0 |
| height × 0.8 | n n n | 75 / 0 / 100 | 77 / 0 / 100 | 82 / 0 / 100 | 88 / 0 / 100 | 98 / 0 / 100 | 18 / 4 / 0 |
| height × 0.9 | n n Y | 8 / 0 / 16 | 5 / 0 / 4 | 0 / 0 / 2 | 12 / 0 / 94 | 0 / 0 / 100 | 12 / 4 / 0 |
| height × 1.1 | n n n | 26 / 1 / 0 | 18 / 0 / 0 | 10 / 0 / 0 | 71 / 2 / 0 | 86 / 0 / 0 | 10 / 3 / 0 |
| height × 1.25 | n n n | 93 / 22 / 0 | 99 / 18 / 0 | 100 / 6 / 0 | 97 / 43 / 0 | 100 / 48 / 0 | 10 / 3 / 0 |
| e1 (0.1, 0.1) | n n n | 67 / 2 / 6 | 100 / 0 / 0 | 75 / 0 / 0 | 67 / 5 / 14 | 75 / 0 / 6 | 97 / 78 / 0 |
| e2 (0.1, 0.25) | n n n | - / - / 25 | - / - / 19 | - / - / 12 | - / - / 41 | - / - / 34 | 100 / 100 / 21 |

Where the wrong answers go (named tent / sector / sweep, N = 10, 20, 40):
- departure × 0.8: tent truth 0/0/161, 0/0/98, 0/0/50; sector truth 66/118/5, 32/68/0, 16/34/0.
- departure × 0.9: tent truth 76/0/97, 51/0/48, 28/0/22.
- departure × 1.1: sweep truth 39/0/161, 5/0/95, 2/0/48.
- departure × 1.25: tent truth 56/128/0, 26/74/0, 9/41/0; sweep truth 106/94/0, 55/45/0, 33/17/0.
- height × 0.8: tent truth 41/122/0, 22/75/0, 9/41/0; sweep truth 140/60/0, 78/22/0, 44/6/0.
- height × 0.9: tent truth 162/13/1, 94/4/1, 50/0/0; sweep truth 32/0/168, 4/0/96, 1/0/49.
- height × 1.1: tent truth 134/0/47, 82/0/18, 45/0/5.
- height × 1.25: tent truth 13/0/168, 1/0/99, 0/0/50; sector truth 42/151/1, 18/82/0, 3/47/0.
- e1: tent truth named in 6, 1 and 4 groups (#64's no_a row). e2: sweep truth 33/6/119, 18/1/81, 6/0/44; the tent
  and sector truths are never named (the sign test has too few moves to count in most groups, and too few stands
  pass in the rest).

**The dated and path-alone answers disagree under scale errors.** The tallies keep the two confusion rows but not
their joint, so only a lower bound is available. Departure × 1.1 with the sweep true: the dated answer is right in
48 of 50 groups of 40 and the path-alone answer in none, so they disagree in at least 48. Height × 0.9: at least
49 of 50. Departure × 0.9 with the tent true: at least 27 of 50. This is post-hoc, not part of the frozen design.

### 4.2 The size at which the wrong drawing wins

"Wrong wins" = the groups naming a wrong drawing outnumber those naming the right one. Smallest frozen size, at
N = 40 (N = 10 where it differs):

| family and direction | tent true | sector true | sweep true |
|---|---|---|---|
| height offset, ±0.005 to ±0.05 | never | never | never |
| departure offset, ±0.005 to ±0.05 | never | never | never |
| both offsets, ±0.005 to ±0.05 | never | never | never |
| departure squeezed (0.9, then 0.8) | 0.8, to the sweep (0.9 at N = 10 only) | never | never |
| departure stretched (1.1, then 1.25) | 1.25, to the sector | never | 1.25, to the tent (106 tent, 94 sector at N = 10) |
| height squeezed (0.9, then 0.8) | 0.8, to the sector | never | 0.8, to the tent |
| height stretched (1.1, then 1.25) | 1.25, to the sweep | never | never |
| rounding e1 | thin: 4 of 6, 1 of 1, 3 of 4 named | never | never |
| rounding e2 | never named | never named | never (12-25% wrong, to the tent) |

**Tolerance** (the largest frozen size at which the setting still counts, all smaller sizes counting too):
- height offset ±0.05 at every N;
- departure offset +0.02 at N = 10 and +0.05 at N ≥ 20; −0.05 at every N;
- both offsets +0.01 at N = 10 (the knife edge above) and +0.05 at N ≥ 20; −0.05 at every N;
- departure stretched: 1.1 at N = 20 and 40, nothing at N = 10. [F6] At N = 20 it passes on 5 of 100 wrong,
  exactly the 5% line: a knife edge, as c+0.02's failure at N = 10 is. One group the other way flips either;
- height squeezed: 0.9 at N = 40 only (1 of 50 wrong);
- departure squeezed, height stretched: none at any N (a 10% error already fails);
- rounding: none.
- [F1] All of these are for squeezes anchored at the floor or the surface. Section 4.4 has a centred squeeze and
  the 5% factors (reviewer cases).

### 4.3 The detection arm

% of groups flagged by any of the scope's four tests, at N = 10 / 20 / 40, pooled over truths.

| distortion | B clean | B same | B mirror | B indep | T2 flags, all options and N |
|---|---|---|---|---|---|
| none (base) | 2 / 2 / 0 | (= clean) | - | - | 0 |
| height offset 0.005 (+ / −) | 35 / 79 / 98; 33 / 69 / 97 | 2 / 2 / 0 | 96 / 100 / 100 | 42-55 | 0 |
| height offset 0.01 | 96 / 100 / 100; 96 / 100 / 100 | 2 / 2 / 0 | 100 | 48-60 | 0 |
| height offset 0.02, 0.05 | 100 | 2 / 2 / 0 | 100 | 44-54 | 0 |
| departure offset 0.005 (+ / −) | 32 / 69 / 100; 34 / 69 / 96 | 2 / 2 / 0 | 94-96 / 100 / 100 | 43-54 | 0 |
| departure offset 0.01 | 94 / 100 / 100; 96 / 100 / 100 | 2 / 2 / 0 | 100 | 44-53 | 0 |
| departure offset 0.02, 0.05 | 100 | 2 / 2 / 0 | 100 | 44-61 | 0 |
| both offsets 0.005 (+ / −) | 56 / 97 / 100; 55 / 92 / 100 | 2 / 2 / 0 | 100 | 43-64 | 0 |
| both offsets 0.01 to 0.05 | 100 | 2 / 2 / 0 | 100 | 42-58 | 0 |
| every factor (0.8 to 1.25, either coordinate) | 100 / 100 / 100 | 2-3 / 2 / 0 | 100 / 100 / 100 | 44-64 | 17-226 per factor |
| e1 | 2 / 1 / 1 | 0 / 1 / 3 | 5 / 3 / 6 | 5 / 4 / 3 | 4 |
| e2 | 1 / 1 / 1 | 0 / 1 / 3 | 4 / 5 / 19 | 6 / 5 / 9 | 1 |

- **Through which test.** Offsets are caught by T1 in the offset's coordinate only. Factors are caught by T1 in the
  factor's coordinate in every group. [F1] That is a property of anchoring each squeeze at the floor or the
  surface, which moves the mean placement by (f − 1) times the mean height or departure, about a twentieth to a
  tenth of the cone. It is not a property of the test. A squeeze centred near the middle of the places is caught
  in only 33-56% of groups (section 4.4). T2 fires only under factors, and only where T1 already fires (the most: T2d
  in 36 of 150 at departure × 1.25, mirror, N = 40). This is because the movement shrinks as a cell slows, and later
  windows have later dates.
- **The same mistake in both readers is invisible.** With B = same, every row returns the two independent blurs'
  false-alarm rate (2% at N = 10, 2% at N = 20, 0-3% at N = 40), whatever the mistake.
- **Wrong and unflagged**, factors: B clean or mirror 0 in every cell. B same: every wrong group but a few false
  alarms (departure × 0.8: 228 of 232, 128 of 130, 66 of 66; height × 1.25: 205 of 211, 115 of 117, 53 of 53).
  B indep: 33-64% of wrong groups in every cell with ≥ 10 wrong.
- **Rounding.** The mean-difference test does not see rounding to tenths (≤ 6%). Against a mirrored second reader
  at quarter steps in departure it fires in 19% of groups of 40: 29 flagged groups, all through T1d, 21 of them
  under the sweep. A
  reading, not tested: the sweep's cells pile up near the surface, where the departure clip at zero makes the
  rounding error one-sided, so it no longer averages to zero.

**Control: one reader's heights drift with the date** (0.002 per date unit; per truth identical, so 200 / 100 / 50
independent groups):

| test | N = 10 | N = 20 | N = 40 |
|---|---|---|---|
| T3h (per-look difference against date; not the scope's) | 59.5% | 96% | 100% |
| T2h (the scope's trend test) | 0% | 0% | 0% |
| T1h (the drift's mean shift) | 14.5% | 31% | 62% |
| any of the scope's four | 16% | 31% | 62% |
| any, with the same drift in both readers | 2.5% | 2% | 0% |

### 4.4 Reviewer cases (starscream, cc8e0d8; not part of the frozen design) [F1, F2, F3]

The reviewer ran these with the committed `shared73.py` imported unchanged, patching only the distortion map (a
centre for the squeeze) and the mirror pairs (0.95↔1.05). The script, output and tallies are copied here as
review-probe-rev73.py, -output.txt and .json. The same replay reproduced base, b+0.05, departure × 0.9 and × 1.1
bit for bit, detection arm included, and G-a passed again. Truth is the tent unless stated. Figures are wrong among
answered groups at N = 10 / 20 / 40.

| case | dated answer wrong | path-alone wrong | counts N10 N20 N40 | clean second reader flags (pooled) |
|---|---|---|---|---|
| departure × 0.95, anchored at the surface | 23/175 (13.1%), 5/99 (5.05%), 0/50 | 74/175, 33/99, 15/50 (42/33/30%) | n n Y | 598/600, 300/300, 150/150 |
| departure × 1.05, anchored at the surface | 1/181, 1/100, 0/50 (true cone-hanging drawing: 0) | true cone-hanging drawing: 31/200, 5/100, 0/50 | Y Y Y | 599/600, 300/300, 150/150 |
| departure × 0.9 about departure 0.54 (centred) | 125/173, 73/99, 39/50 (72/74/78%), all to the cone-hanging drawing | 145/173, 88/99, 48/50 | n n n | 197/600, 140/300, 84/150 (33/47/56%) |
| b+0.05 with the window choice taken from the undistorted looks | 13/178 at N = 10 (as run 16/178, base 7/178) | - | - | - |

- **[F2] 5% is not safe below 40 writers.** Departure × 0.95 fails the counting rule at 10 writers and at 20 (by
  one group), and passes at 40. The tent is never outvoted. The dated and path-alone answers disagree in at least
  51/175, 28/99 and 15/50 tent groups (28-30%; a lower bound from the two confusion rows). Under #74's pick
  ("count a disagreement as no answer") those honest groups become no answer, even at 40 writers. The two picks
  interact. A 3% or 7% factor is still not measured.
- **[F1] A centred squeeze is worse and much harder to see.** The centre 0.54 is the plan's mean window-start
  departure, a pre-run quantity. Squeezing about it equals the anchored × 0.9 plus a departure shift of +0.054.
  The wrong drawing wins at every size, where the anchored × 0.9 was a coin toss. A clean second reader flags a
  third to a half of groups. Per the reviewer's count, 97 of 125, 49 of 73 and 23 of 39 wrong tent groups (59-78%)
  go unflagged. The mean-difference test sees a scale mistake only through how far the squeeze's centre is from
  the group's mean placement. One centre and one size were tried. Other centres give other rates.
- **[F3] The offset exception, split.** Holding the window choice at the undistorted looks removes about 3 of the 9
  extra wrong groups at b+0.05. The other 6 come from reading the drawings' predictions at the shifted place, which
  is first order in the shift. The centred case shows the same mechanism compounding with a squeeze: a shift of
  about five hundredths turns the anchored × 0.9's coin toss into a wrong-drawing win at every size.

## 5. Predictions held / missed

Applied mechanically by check73.py (check-output.txt).

| | prediction | verdict |
|---|---|---|
| P0 | both gates reproduce exactly | **held** |
| P1 | height offset: wrong never wins; error within ±3 pts (≤ 0.02) and +10 (0.05); counts as base; extra error inside the tent-sweep pair; no-answer ±3 | **held** (largest change −1.7 pts) |
| P2 | departure offset as P1, except +0.05 raises the **sweep's** error ≥ 5 pts at N = 10, leaning to the tent, and fails to count at N = 10 | **partly missed.** The setting fails to count at N = 10 and the tolerance is 0.02, as predicted. But the error came from the **tent** (3.9 → 9.0%, to the sweep); the sweep stayed at 0%. The predicted mechanism (sweep stands at the surface) is not what moved. |
| P3 | both offsets as P2 | **missed** in two places: the same +0.05 miss as P2 (tent 7.9%, sweep 0%); and c+0.02 fails to count at N = 10 (9 of 178, against base's 7), where "otherwise as P1" said it would count |
| P4 | ≥ 80% of extra wrong answers under offsets stay inside the tent-sweep pair | **held** (24 of 25, 96%) |
| P5 | factor table: 10 cells W, 12 cells R, 2 borderline | **partly missed.** All 12 R cells held. Both borderline cells lean to the tent as stated. 6 of 10 W cells held, with the stated lean: departure × 0.8 and × 1.25 (tent), × 1.25 (sweep), height × 0.8 (tent, sweep), × 1.25 (tent). **All four W cells at the 10% factors missed**: departure × 0.9 (tent; wins at N = 10 only, then 48% and 44%), departure × 1.1 (sweep; 20/5/4%), height × 0.9 (sweep; 16/4/2%), height × 1.1 (tent; 26/18/10%). "No factor setting counts at any N" **missed** (departure × 1.1 counts at N = 20 and 40; height × 0.9 at N = 40). Departure-factor no-answer within ±5 pts **missed** at × 0.8 (tent +8.5 pts at N = 10). |
| P6 | e1 = #64's no_a row; e2: tent ≤ 15%, sector ≤ 40% named, sweep named ≥ 80% at N ≥ 20 with error ≤ 10%, wrong answers lean to the sector | e1 **held**. e2: named shares **held**. Sweep error **missed** (19% at N = 20, 12% at N = 40). Lean **missed**: the tent, not the sector (57 of 64 wrong). |
| P7 | B same: detected ≤ 6% everywhere | **held** (max 3.3%) |
| P8 | offset detection ranges by size; mirror ≥ 90%; indep within ±10 pts of mean(same, mirror) | **held** for height and departure offsets at every size and N, and for every mirror cell. **Missed** for both offsets at 0.005 (55-57% at N = 10, 92-97% at N = 20): the two coordinates give T1 two chances, which the prediction's single table ignored. Indep held in 71 of 72 cells; c−0.005 N = 40 gave 64% against 50%, from the coin that picks same or mirror per group. |
| P9 | factors: clean and mirror ≥ 99%; indep 35-65% | **held** (100%; indep 44-64%) |
| P10 | rounding detected ≤ 8% under every option | e1 **held** (≤ 6%). e2 **missed** at N = 40: mirror 19.3%, indep 8.7%. |
| P11 | T2 ≤ 6% under offsets; ≤ 15% under factors and rounding | offsets **held** (0 flags in every cell, every option); rounding **held** (≤ 0.3%). Factors **missed** in four cells at N = 40 (16-24%), all where T1 already flags 100%. |
| P12 | control: T3h 25-75 / ≥ 70 / ≥ 95%; T2h ≤ 6%; T1h 10-70%; same drift ≤ 6% | **held** (59.5 / 96 / 100; 0; 14.5 / 31 / 62; ≤ 2.5%) |
| P13 | factors, wrong and unflagged: clean or mirror ≤ 1; same = wrong; indep 30-70% of wrong | clean, mirror and same **held**. Indep **held** in every cell with ≥ 10 wrong groups. Outside 30-70% in three cells with 1-5 wrong groups (thin). |
| P14 | runtime 22-33 min, stages 35-45 s, none cut | **missed**: 21.3 min (stages 27-40 s) on a machine just rebooted; no stage cut |

What the misses say:
- **The 10% factors are milder than predicted in one direction and not in the other.** E-5's arithmetic puts a
  10% factor at about 2.5° of turn against a 3° gap between the tent and the sweep, so a 10% factor sits at the
  edge, not past it. The run places the edge for the tent near departure × 0.9, a coin toss at every size. It
  places the sweep's edge beyond × 1.1, where more writers push the answer back to the truth. The asymmetry has a
  likely source, not tested: a true sweep's writers pass the motion checks almost always and carry much evidence,
  while only about a third of true tent writers pass (#74 §4.1).
- **The departure offset's effect is on the tent, not the sweep.** A reading, not tested: a +0.05 shift keeps
  near-surface tent windows that the window check would otherwise drop, and the tent's predictions read from the
  shifted place favour the sweep. [F3] The reviewer's split (section 4.4) shows the window part is the smaller:
  about 3 of the 9 extra wrong groups. About 6 come from the shifted prediction place, an effect first order in the
  shift, which E-1 had called second order.
- **The prediction for e2's lean was carried over from #52's probe**, which used another pool and decision; it does
  not transfer.

## 6. What this establishes and what it does not

**Establishes (in the declared synthetic system only, on #64's default pool, blur 0.01, four looks, the
stand-by-stand family with condition (a) off):**
- A shared shift **on its own** [F3] of up to five hundredths in height, or two hundredths in distance from the
  surface, leaves the pooled decision as it was. Five hundredths in distance costs the tent at N = 10 only.
  [F3] For the movements this follows from the arithmetic (E-1). The remaining effect, through where the
  predictions are read and the checks of absolute place, is first order in the shift and measured here as small.
  A shift **together with** a squeeze compounds (section 4.4).
- A shared error in the ratio of the departure scale to the height scale is the governing tolerance. 20-25% turns
  the tent into a wrong answer in nearly every answered group, in all four directions. It does the same to the sweep
  in two directions (departure stretched, height squeezed) and never to the sector [F4]. 10% in the direction that
  squeezes departure against height makes the tent a coin toss in groups of 10 to 40, falling slowly (56/48/44%)
  [F4]. [F2] In the reviewer's 5% case (anchored), the dated answer meets the counting rule only from 40 writers,
  and the path-alone answer is already wrong in 30-42% of tent groups.
- A second reader without the mistake sees every offset of one hundredth or more. [F1] He sees a scale mistake
  only through how far its centre lies from the group's mean placement. Every anchored squeeze here was flagged in
  every group; the reviewer's centred squeeze in only 33-56%, with 59-78% of its wrong groups unflagged. **A second
  reader is not a reliable check on scale.** The scale demand has to be met by anchors at known places or by
  calibration (#69). A second reader with the same mistake sees nothing, by construction (E-2), and the run confirms
  the false alarms stay at 0-3%.
- The scope's trend test, as worded, is blind to a shared offset and to a steady date-linked drift (E-4,
  confirmed: 0 flags in every such group). A per-placement test against the date would see the drift
  (proposed, not adopted).
- Under a scale error the path-alone answer fails long before the dated one (post-hoc observation). [F2] So under
  #74's proposed "count a disagreement as no answer", a shared squeeze of 5% would turn 28-30% or more of honest tent
  groups into no answer. The two picks interact.

**Does not establish:**
- Anything about any real reader, conversion or text. This is a synthetic pilot. Its speed comes from the declared
  synthetic law Will agreed to, and the dated answer rests on that choice (W-033). W-030's recorded scope, word
  for word from `theory/APPROVALS.jsonl`:

  > Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

- **Any scale tolerance tighter than 5%, or 5% in any other form.** [F2] The frozen run tried no factor between 0.9
  and 1.1. The reviewer's 0.95 and 1.05 are departure squeezes anchored at the surface, and a single draw of stands.
  3% and 7%, height factors at 5%, and centred 5% squeezes are not measured.
- **Behaviour beyond 40 writers.** [F4] A shared distortion's limit with many writers could be either drawing.
- **Detection of scale mistakes in general.** [F1] Only one centre (departure 0.54) and one size (× 0.9) were
  tried off the anchors. No curved distortion (compression near the surface) and no shift-plus-squeeze grid.
- **Any removal of a shared mistake.** No anchors or calibration items were simulated. #69 names them as the only
  published routes that remove a shared distortion.
- That the detection rates are as precise as 600 groups would make them: the three truths share the noise draws,
  so offset rates rest on 200 / 100 / 50 groups.
- Nothing is adopted. The drawing rule stays unselected (#8). The scope's tests and the counting rule are
  proposals of #64. The per-placement date test (T3) is a candidate repair, not a rule.

## 7. A line for Will (plain words) [F1-F5]

> Every reader makes some mistakes that are the same on every page. This pilot tried them on made-up data: a shift
> (every placement a little too high, or too far from the surface), a squeeze (every height, or every distance from
> the surface, a few percent too small or too large, pulled toward the floor or the surface), and rounding.
>
> **A shift on its own hardly matters.** Up to two hundredths of the cone, the answer did not change at any group
> size. A second reader who does not share the shift spots one hundredth almost every time. A shift together with a
> squeeze makes the squeeze worse.
>
> **A squeeze matters.** Suppose distances from the surface come out 10% too short compared with heights. Then a true
> tent is called the drawing that hangs copies of the cone below each cell in about half of the groups that gave an
> answer, in groups of 10 to 40 writers, falling only slowly as writers are added. At 20%, a true tent is called a
> wrong drawing in 70% to nearly all of the groups that answer, depending on the direction of the squeeze, and so is a true cone-hanging drawing when distances are stretched or heights
> squeezed by that much. The drawing that
> keeps each cell within its own distance from the top point is never called wrongly more often than rightly.
>
> At 5% (squeezed toward the surface), the test still names the tent wrongly in 13% of answered groups of 10 and in 5% of
> groups of 20. It meets our standard (an answer in at least 80% of groups, wrong in at most 5%) only from 40
> writers. The answer from path shapes alone, without timing, is
> wrong for a true tent in 30-42% of answered groups at every size. If we count a disagreement between the two answers as
> no answer, as proposed after the pilot on mixed groups, that 5% squeeze turns more than a quarter of honest tent groups into no
> answer.
>
> **A second reader is not a check on the squeeze.** He spots it when it pulls everything toward the floor or the
> surface. When the same 10% squeeze is centred in the middle of the writers' places, he spots it in only a third to
> a half of groups, while the wrong drawing wins at every size. Only placements at known places, or a calibration,
> can show that the scale is right.
>
> Placements that only come in steps of a quarter in distance from the surface are not good enough: with them the
> test never names the tent or the drawing that keeps each cell within its own distance.
>
> **The head's pick:** demand that the blur study show the two directions on one scale to within 5%. Show it with
> placements at known places, not with a second reader. Before the study is frozen, measure the 3-7% range in a
> small extra run. At 5% only a squeeze of distance toward the surface was tried, never height; there the answer using the dates
> meets the counting rule only from 40 writers, and even then, if a disagreement with the path-alone answer counts
> as no answer, about 30% of honest tent groups end with no answer.

Question for Will, if the head puts it (plain words): "Should the blur study have to show, using placements at
known places rather than a second reader, that heights and distances from the surface are on one scale to within
5%, with the range from 3% to 7% measured in a small extra run before the study is frozen?" [F2] It is to be put
together with, or with a note on, the earlier question about counting a disagreement between the dated answer and the
path-alone answer as no answer: at a 5% squeeze the two interact.

## 8. What was not run

- In the frozen run, factors between 0.9 and 1.1. [F2] The reviewer ran departure × 0.95 and × 1.05, anchored at
  the surface (section 4.4). 3% and 7%, and height factors at 5%, are still not run: the head's pick asks for them.
- [F1] Squeezes about a centre other than the floor and the surface, except the reviewer's one case (departure
  × 0.9 about 0.54); curved distortions; a shift-plus-squeeze grid.
- Anchors at known places, or calibration, as a way to remove a shared mistake.
- A shared date-linked drift tested through the date-guessing probe (#58 A.3); only its invisibility to the
  difference tests was shown.
- Blur 0.03; the surface-heavy and floor-heavy pools; other decision families; condition (a) applied in the decision
  arm. The decision arm is (a)-off by design.
- Truth-specific noise in the detection arm (the three truths share draws).
- The landing-only answer (W-033 asks for it "where computed"; not computed here).
- The joint of the dated and path-alone answers per group (only lower bounds, sections 4.1 and 4.4).
- Groups larger than 40 writers.
- (Recheck done: pass with three wording changes, applied.)

## 9. Runtime

- Load wait 18:33:47 to 18:39:47 (6 min, load-wait.txt).
- Run 1,276.6 s wall: 21.3 min, 4,870 s user CPU, peak memory 875 MB. Generation 100 s; 35 scoring stages of 27-40 s
  each; tallies, control and print 37 s.
- Cap 33 min, not reached; no stage cut.
- posthoc73.py and check73.py each take under 2 s.

tracker #73.
