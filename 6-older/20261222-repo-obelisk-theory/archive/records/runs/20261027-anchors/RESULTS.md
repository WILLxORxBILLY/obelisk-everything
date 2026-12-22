# Results: anchors and a per-reader calibration against a shared squeeze (tracker #77)

```text
tracker: #77   owner: quintus-prime   reviewer: starscream (review.md, c3cc16b)
predictions and script: committed by the head at 1364f44 BEFORE the run (predictions.md sha256 f8d4e644…, anchors77.py
  git blob 999067de…, check77.py, DESIGN.md, closed-output.txt); the run printed both and "predictions last committed:
  1364f44 2026-10-27T19:46:52-05:00", HEAD 1364f44
run: 2026-10-27 19:47:05 to 19:49:59 CDT (174.0 s wall, 337 s user CPU, peak memory 27 MB), /usr/bin/python3 3.9.6,
  2 workers, an empty scratch working directory; machine shared (1-minute load about 13 from other runs)
outputs: run-output.txt (the run's own print), results77.json (every cell), time-output.txt, start-time.txt;
  check-output.txt (check77.py, written and committed with the predictions); tables-output.txt (tables77.py, written
  AFTER the run: it only arranges results77.json and computes nothing new)
committed: results at b88c376 (by the head); review at c3cc16b (starscream, review.md: pass with changes, 8 findings:
  M1-M3, L1-L5). This revision applies them without a rerun; each change is marked [M#] or [L#]. The reviewer's probes
  are in this folder as review-probe-repro.py, review-probe-formula.py and review-probe-adv.py (reviewer cases, not
  committed before the run, not part of the frozen design); figures quoted from them are labelled as such.
status: declared synthetic system. Nothing is adopted. The reader protocol (PROTOCOL.md v3.7) is not edited. The
  drawing rule stays unselected (#8). This study does not run the population decision; where it speaks of what a
  leftover squeeze does to the decision, it reads #73's and #75's tables.
```

## 1. In plain words

**What an anchor is.** An anchor is a passage whose place we already know. The reader reads it several times
alongside the writers' passages; we see where it puts the anchors and correct everything it reads by the straight line
that carries its readings back onto the known places. #73 showed that the mistake that matters is a squeeze of distance
from the surface against height, shared by every placement. A second reader does not reliably catch it. Anchors are
the published remedy (calibration).

**What an anchor can fix.** If the reader's squeeze is a straight one (every distance multiplied by the same factor,
whether pulled toward the surface or centred in the middle), the anchors' places are right, and the reader reads the
anchors the same way it reads the writers' passages, the squeeze is removed whatever its size, up to the noise in the
anchors' own readings. What is left depends on how noisy the reader is, how many times each anchor is read and how far
apart the anchors sit; it depends weakly on the squeeze's size and not at all on where it is centred [L1]. In the run,
a squeeze centred in the middle and one pulled toward the surface left exactly the same leftover. Concretely:
- a reader with the blur the earlier made-up test assumed (noise of a hundredth) needed **two passages read three times
  each: 6 calls** per reader, session and topic, in the run's layout. The leftover squeeze was then within 2.5% in 95%
  of trials, and the leftover shift within 0.009. [M1] That layout has each passage serve as both a height anchor and a
  distance anchor, at heights 0.1 and 0.9 and distances 0 and 1.2. Constitutional or Confederation provisions are
  unlikely to sit at those heights. With **four separate passages** (two for distance, two for height), the formula
  gives: height passages at 0.1 and 0.9, about 2 reads each, so 3 reads × 4 = **12 calls**; height passages only at the
  writers' own height range (0.40-0.85), about 5 reads each, **20 calls**; at 0.45-0.80, about 8 reads each, 32 calls.
  These four-passage figures are from the formula (review-probe-formula.py and closed forms), not run;
- a reader with three hundredths of noise did not get under 3% with up to 10 reads of 5 anchors; by the formula it
  needs about 19 reads of each of two end anchors in the run's layout (37 calls). At five hundredths, about the
  precision #50's pairwise reader reaches with 32 comparisons per passage, about 52 reads each (103 calls). At a tenth,
  about 207 each. All by the formula, in the run's layout; height passages within the writers' range need two to
  three times as many;
- anchors bunched in the middle of the range need about six times as many reads;
- a third anchor in the middle adds calls and no precision on the scale; it does narrow the leftover shift a little
  (95th percentile 0.009 → 0.007 at three reads), about a wash per call, and it lets the anchors show whether the
  squeeze is straight [L2].

**What an anchor cannot fix.**
- **A reader that reads the anchors differently from the writers' passages [M2].** If the reader squeezes the writers'
  passages but not the anchors, the squeeze passes through untouched (run: 0.900) and the anchors look clean. If it is
  the other way round, the reader squeezes the anchors by a tenth but reads the writers' passages correctly, the
  correction **adds** an 11% error to a reader that had none (reviewer's probe: 1.11, which is 1/0.9 by the equations),
  and the anchors' own check flags a squeeze in every trial. From the anchor readings this cannot be told apart from
  the case where the correction is right. Under the reader protocol this is the normal condition, not a corner: every
  distance anchor is a short provision text, presented as a proposal and scored as a recommendation, while most
  writers' paragraphs are arguments scored as descriptions; under one of the two measuring options still open for
  recommendations (the protocol's D7 option 1), the two kinds are scored on different questions altogether.
- **A squeeze that changes along the way.** Distances squeezed by a fifth at the surface and not at all far out: after
  a straight-line correction, writers near the surface are still squeezed by about 13%, and writers far out are
  stretched by about 3%. Between 29% and 67% of writer placements were still off by more than 3%, at any number of
  reads. Five anchors read ten times showed that the squeeze was curved in 99.5% of trials for a sharp reader, and in
  under 5% for a reader at five hundredths of noise. Showing it is not removing it.
- **A reader that scores in whole steps.** All step-reader figures assume a step of a tenth of the cone in distance
  from the surface, a simulation choice; the protocol's 0-4 distance scale has no cone size, and if about four steps
  span the writers' range the figures below are optimistic [M3]. #50's present reader (whole steps, slips of half a
  step) never got under 3% with up to 10 reads of up to 5 anchors: the leftover was within 7-8% in 95% of trials at
  best. More reads do not rescue it: a fixed error of up to 2.3% on the wide span (15% with anchors bunched near the
  surface; from the floor, below) stays, so even 70 reads would
  leave about 4.8% by the formula (reviewer's figure) [M3]. A reader that slips less, a tenth of a step, is worse in a
  different way: the rounding leaves a fixed error of 2-4% (up to 10% with anchors bunched in the middle) that more
  reads do not remove.
- **The floor.** The 1787 text sits at distance 0, the bottom of a scale that cannot go below 0. A reader that slips
  reads it a little too high on average (+0.016 for half-step slips), never too low. In the run's wide layout the floor
  alone makes a +1.35% scale error, and the ceiling at the top of the height scale (9 steps) makes −2.0%; the net is
  the −0.7% seen (mean ρ 0.993-0.994) [L3]. With anchors bunched near the surface the floor gives about +4.5%. A
  stretch centred in the middle pushes the reader's own zero below its floor, where the 1787 anchor cannot show it.
- **A mistake the anchors share.** If the anchors' places were set from the same reader's own readings (as #50's step
  P sets the Confederation anchor), the 10% squeeze came through untouched (leftover 0.900). If the declared places are
  10% off, every corrected placement is 10% off (1.100). The anchors' own check flags the last case, but cannot say
  whether the reader or the declared places are wrong.

**What the 1787 text buys.** It is the only anchor whose place is known without any reader. Given the protocol's
declared reading of distance from the surface ("can the claim be held together with A as written"), A's own words hold
within A, so their distance is 0; that is close to true by definition, much stronger than a declared number, but it
rests on that declared reading, not on the theory alone [L5]. It fixes where distance starts, for each reader, session
and topic. On its own it leaves the squeeze exactly as it was (factor 0.9 stays 0.9 in every trial) but it removes the
shift. So a squeeze centred in the middle becomes one pulled toward the surface. #73 found that change matters: the
centred squeeze made the wrong drawing win at every group size, the surface-pulled one was a coin toss, and only the
surface-pulled one is always noticed by a second reader. (That reading is from #73's tables; this study did not rerun
the decision.) It fixes nothing about height and nothing about scale. And it is read as a recommendation of A's own
text, which a reader may score 0 by recognising the words; the near-verbatim quotations proposed as a check would be
recognised the same way, so they cannot show that ordinary paragraphs share the 1787 text's zero [M2].

**What a declared number buys, and what it cannot show.** No passage has a known height, or a known distance other than
0. Every other anchor, the Confederation passages, the amendments, any new height passage, can only be given a place by
declaring a number before anyone reads it. That puts every reader and every session on one shared scale: a reader that
squeezes more than the others, or more today than yesterday, is corrected. It cannot show that the shared scale is the
cone's own. In particular the ratio of the distance scale to the height scale, the thing #73 found decides the test,
becomes a declaration for real text, and its error relative to the cone is exactly the shared squeeze #73 measured.
The Confederation passages' declared value also depends on how recommendations are measured (at least 2 steps under
the protocol's D7 option 2, at least 3 under option 1), which Will has not decided [L5].

## 2. What was run

As frozen in `predictions.md` §0 and `anchors77.py`'s docstring (committed at 1364f44). In short:
- **Placements:** the first looks of #73's 2,000 default-pool stands (keys rm64), from shared73.py's `stand_start`,
  copied verbatim (gate G-s reproduces #73's plan quantiles). Mean height 0.623, mean departure 0.721.
- **Readers:** G(σ), Gaussian noise σ ∈ {0.01, 0.03, 0.05, 0.10}; I(j), whole steps of 0.1 with jitter j ∈ {0.5, 0.1}
  steps, height clamped to 0-9 steps, departure clamped at 0.
- **Squeezes (departure only):** S0 none; S1 × 0.9 and S2 × 1.1 about the surface; S3 × 0.9 and S4 × 1.1 about 0.54.
- **Anchors:** m ∈ {2, 3, 5} evenly spaced on wide (departure 0-1.2, height 0.1-0.9), narrow (0-0.4, 0.4-0.8) or
  wideoff (wide shifted 0.05 off the step lattice; step readers only); k ∈ {3, 5, 10} reads each; m1 = the 1787 anchor
  alone. Least squares per coordinate; 10,000 replicates per cell, the same noise draws across squeezes.
- **Arms:** main (630 cells), m1 (90), C1 curved squeeze (18), C3 targets from the same reader (18), C4 anchors read
  without the squeeze (18), C5 declared places 10% off (18).
- **Leftover:** ρ = departure's leftover factor over height's, at the stands; "under 3%" = at most 5% of (stand,
  replicate) pairs off by more than 3%; leftover shift e_d, e_h averaged over the stands.
- **Order and budget:** gates, main G, main I, m1, C arms; 20-minute cap; **no stage cut**.

## 3. Gates

- **G-s:** the copied `stand_start` with keys plan73 gives h 0.4460/0.6205/0.7935 and d 0.3096/0.7435/1.1852, #73's
  plan-output values exactly. PASS.
- **G-c:** with no noise every straight squeeze is removed to 3.8e-14, and the 1787 anchor alone leaves ρ = f to
  4.1e-14. PASS. Interpretable: True.

## 4. Results

### 4.1 Straight squeezes, Gaussian readers (main arm)

Worst over the four 10% squeezes of the 95th percentile of |ρ − 1| (no squeeze in brackets); \* = all four under 3%.
Calls = k·m per reader, session and topic. Full table: tables-output.txt T1.

| reader | anchors | k = 3 | k = 5 | k = 10 |
|---|---|---|---|---|
| G 0.01 | wide, m = 2 | 0.025 [0.024] \* (6 calls) | 0.020 \* (10) | 0.013 \* (20) |
| G 0.01 | wide, m = 3 | 0.025 \* (9) | 0.019 \* (15) | 0.014 \* (30) |
| G 0.01 | wide, m = 5 | 0.022 \* (15) | 0.017 \* (25) | 0.012 \* (50) |
| G 0.01 | narrow, m = 2 | 0.060 | 0.047 | 0.033 |
| G 0.01 | narrow, m = 5 | 0.054 | 0.041 | 0.029 \* (50) |
| G 0.03 | wide, m = 2 | 0.074 | 0.059 | 0.040 |
| G 0.03 | wide, m = 5 | 0.066 | 0.051 | 0.037 |
| G 0.05 | wide, m = 2 | 0.130 | 0.098 | 0.068 |
| G 0.05 | wide, m = 5 | 0.111 | 0.087 | 0.061 |
| G 0.10 | wide, m = 2 | 0.253 | 0.195 | 0.137 |
| G 0.10 | wide, m = 5 | 0.227 | 0.174 | 0.122 |
| G 0.05 | narrow, m = 2 | 0.313 | 0.239 | 0.165 |
| G 0.10 | narrow, m = 2 | 0.747 | 0.514 | 0.344 |

- **Cheapest under 3% for all four 10% squeezes:** G 0.01 wide: m = 2, k = 3 (6 calls; two passages each serving as
  height and departure anchor at heights 0.1 and 0.9; with four separate passages about 12-20 calls by the formula,
  §1 [M1]). G 0.01 narrow: m = 5, k = 10
  (50 calls; the knife-edge cell, 0.029). No other reader or layout in the grid.
- **The centre does not matter:** every statistic of S3 equals S1's and S4's equals S2's to 1e-9 (1,920 comparisons).
- **Calibrating costs something even with no squeeze:** the no-squeeze leftover is 90-97% of the squeezed one,
  because both scales are calibrated and both fits' noise enters the ratio.
- **Leftover shift at the stands (S1, 95th percentile of |e_d|):** G 0.01 wide 0.003-0.009; G 0.05 wide 0.016-0.046;
  G 0.10 wide 0.032-0.092; narrow layouts 2-4 times larger. #73's offsets became harmful, on their own, only above
  about 0.02 in departure; a shift and a squeeze compound (#73 §4.4).
- **What the anchors themselves show (departure slope test, 1%, S1):** 100% for G 0.01 on the wide span; 24%, 67% and
  99% at k = 3, 5, 10 for G 0.05 with two wide anchors; 6-63% for G 0.10 on the wide span. They flag a 10% squeeze before they can
  correct it to 3%. False alarms on the clean height scale: 0.5-2% everywhere.

### 4.2 Step readers (main arm)

Mean ρ at k = 10 for S0, S1, S2, S3, S4, and the worst 95th percentile of |ρ − 1| over S1-S4 at k = 3 and k = 10
(tables-output.txt T2):

| reader | anchors | mean ρ (S0 / S1 / S2 / S3 / S4) | worst P95, k = 3 → 10 |
|---|---|---|---|
| I 0.5 | wide, m = 2 | 0.994 / 0.995 / 0.993 / 0.983 / 1.024 | 0.126 → 0.076 |
| I 0.5 | wide, m = 5 | 0.995 / 0.996 / 0.994 / 0.986 / 1.018 | 0.117 → 0.069 |
| I 0.5 | narrow, m = 2 | 1.045 / 1.049 / 1.041 / 1.010 / 1.147 | 0.430 → 0.308 |
| I 0.5 | wideoff, m = 2 | 0.999 / 1.000 / 0.999 / 0.997 / 1.009 | 0.157 → 0.085 |
| I 0.1 | wide, m = 2 | 1.000 / 0.982 / 1.015 / 1.039 / 1.020 | 0.080 → 0.069 |
| I 0.1 | wide, m = 5 | 1.000 / 0.999 / 1.001 / 1.011 / 1.032 | 0.053 → 0.041 |
| I 0.1 | narrow, m = 2 | 1.000 / 0.938 / 1.060 / 1.078 / 1.100 | 0.200 → 0.161 |
| I 0.1 | wideoff, m = 2 | 1.000 / 1.010 / 0.993 / 0.982 / 1.015 | 0.131 → 0.074 |
| I 0.1 | wideoff, m = 5 | 1.028 / 1.025 / 1.031 / 1.027 / 1.029 | 0.116 → 0.076 |

- [M3] Every figure in this section assumes a departure step of 0.1 cone (a simulation mapping, anchors77.py
  docstring). The protocol's departure scale (0-4) has no cone size; with about four steps across the writers' range
  the per-read noise and the floor bias on departure are about three times larger, and the reads needed about nine
  times as many (formula). So these figures are optimistic for the real present reader.
- **No step-reader cell is under 3%.** With half-step slips (#50's present reader) the noise dominates; with a tenth
  of a step, the rounding leaves a fixed error that depends on where the squeeze carries each anchor relative to the
  steps.
- **The floor.** With no squeeze, the half-step reader's mean ρ is 0.994 on the wide span and 1.045 on the narrow
  span. On the wide span that is a net of two clamps: the 1787 anchor read at +0.016 on average gives +1.35%, and the
  top height anchor clipped at 9 steps gives −2.0% [L3]. On the narrow span the floor alone acts. Under S4 (a stretch centred in the middle) the 1787 anchor's true reading would be
  −0.054, below the floor: mean ρ 1.024 (wide), 1.147 (narrow).
- **The mean slopes match their exact expected values** in every step-reader cell (an implementation check; P4).

### 4.3 The 1787 anchor alone (m1)

- ρ = f exactly in every replicate, for every reader: it fixes no scale.
- Leftover shift averaged over the stands: G readers −0.072 under S1 and S3, +0.072 under S2 and S4, to the third
  decimal. **The centred squeeze becomes the surface-pulled one.**
- Step readers (means): the half-step reader leaves −0.016 with no squeeze (the floor), −0.088 / +0.056 under S1 / S2,
  −0.074 under S3 and only +0.016 under S4, where the reader's zero is below its floor.

### 4.4 A squeeze strongest at the surface (C1)

Local factor 0.8 at the surface, 1 far out; wide anchors; straight-line calibration (tables-output.txt T4):

| reader | m | leftover factor at departure 0.05 / 0.2 / 0.75 | share off by > 3% (k = 3, 5, 10) | curve shown (k = 3, 5, 10) |
|---|---|---|---|---|
| G 0.01 | 2 | 0.873 / 0.958 / 1.030 | 0.44 / 0.43 / 0.44 | (needs m ≥ 3) |
| G 0.01 | 3 | 0.873 / 0.958 / 1.030 | 0.44 / 0.43 / 0.43 | 25% / 60% / 96% |
| G 0.01 | 5 | 0.870 / 0.955 / 1.026 | 0.35 / 0.32 / 0.29 | 31% / 75% / 99.5% |
| G 0.05 | 2 | 0.874 / 0.959 / 1.030 | 0.67 / 0.61 / 0.53 | (needs m ≥ 3) |
| G 0.05 | 5 | 0.869 / 0.953 / 1.025 | 0.63 / 0.56 / 0.48 | 2% / 2% / 4% |

The near-surface squeeze survives calibration whatever the reads; more anchors show the curve for a sharp reader and
remove none of it. The writers that #73's cone-hanging drawing carries toward the surface are the ones left squeezed.

### 4.5 A mistake shared with the anchors (C3, C4, C5)

Median ρ [95% range], departure slope test (tables-output.txt T5):

| arm | what is shared | G 0.01, k = 10 | G 0.05, k = 10 | anchors' slope test |
|---|---|---|---|---|
| C3 | anchor places set from the same reader's own reads (as step P) | 0.900 [0.886, 0.914] | 0.899 [0.831, 0.974] | 1-6% (looks clean) |
| C4 | the reader reads the anchors without its squeeze | 0.900 [0.888, 0.912] | 0.900 [0.843, 0.960] | about 1% (looks clean) |
| C5 | the declared places are 10% too large | 1.100 [1.086, 1.114] | 1.100 [1.031, 1.173] | 100% at G 0.01; 24-62% at k = 3 and 99-100% at k = 10 for G 0.05 (flags; cannot say which side is wrong) |

All three pass the error through whole, at every k and m. None is under 3%.

**[M2] The reverse of C4 (reviewer's probe, review-probe-adv.py; G 0.01, m = 2, k = 3, 4,000 replicates; not part of
the frozen design).** C4 ran only the direction in which the correction does nothing. The reverse adds an error:

| anchors' squeeze | writers' passages' squeeze | median ρ after correction | anchors' slope test flags |
|---|---|---|---|
| × 1.0 | × 0.9 | 0.8995 (= C4) | 0.9% |
| × 0.9 | × 1.0 | 1.1105 | 100% |
| × 0.95 | × 0.9 | 0.947 | 94% |
| × 0.9 | × 0.9 | 0.9995 | 100% |

By the equations the leftover is the passages' factor over the anchors' factor (1/0.9 = 1.111 in the second row). The
second and fourth rows give the same anchor readings: the anchors cannot tell a correct correction from a harmful one.
Under the protocol the distance anchors are provision texts scored as recommendations and most passages are arguments
scored as descriptions (under D7 option 1, on a different question), so a difference between how the reader treats the
two is the expected condition (DESIGN.md §4 c2).

## 5. Predictions held / missed

Applied mechanically by check77.py (committed with the predictions; check-output.txt).

| | prediction | verdict |
|---|---|---|
| P0 | both gates pass | **held** |
| P1 | Gaussian readers' leftover matches the closed form (±10% where its sd ≤ 0.05; 0.9-1.5× up to 0.15; ≥ 0.25 beyond); median ρ within ±0.005 / ±0.03 of 1; ≤ 0.1% failed fits | **held** (1,080 of 1,080) |
| P2 | the centre does not matter after calibration (S3 = S1, S4 = S2 to 1e-9) | **held** (1,920 of 1,920) |
| P3 | under 3% exactly in G 0.01 wide (every m, k), the narrow m = 5, k = 10 knife edge either way, nowhere else | **held** (the knife edge came out under, 0.029) |
| P4 | step readers: mean slopes = exact expected values; I 0.5 never under 3% and P95 ≥ 0.05; I 0.1 under 3% at most in wideoff m = 2, 3; I 0.1 bias does not shrink with reads (P95 at k = 10 ≥ 0.8 × k = 3 where the first-moment error ≥ 0.02); narrow worse than wide in ≥ 80% of pairs | **missed in one part** (689 of 695). Everything held except the "does not shrink" clause in six m = 5 cells (I 0.1 wide S4, narrow S3, wideoff S1-S4): P95 fell to 0.61-0.77 of its k = 3 value. No step-reader cell was under 3%; narrow was worse in 87 of 90 pairs |
| P5 | 1787 anchor alone: ρ = f exactly; leftover shifts as listed | **held** (270 of 270) |
| P6 | curved squeeze: share off by > 3% within ±0.05 of the zero-noise value at σ = 0.01; ≥ 0.4 at σ = 0.05; never under 3%; leftover factor at 0.05 and 0.75 as computed; curve shown at the exact power ±0.03 | **missed in one part** (63 of 72). The share at σ = 0.01 was 0.43-0.44 for m = 2, 3 (predicted 0.52) and 0.29-0.35 for m = 5 (predicted 0.10). Every other clause held |
| P7 | shared mistakes pass through (0.900, 0.900, 1.100 ± 0.01); never under 3%; C4 test 0.5-2%, C3 ≤ 8%, C5 at its exact power | **held** (162 of 162) |
| P8 | anchors' slope test at its exact power ±0.03; false alarms 0.5-2% | **held** (504 of 504) |
| P9 | leftover shift matches its closed form (±15%), median within ±0.003 of 0 | **held** (264 of 264) |
| P10 | 3-12 minutes, no stage cut | **missed**: 174 s, faster than the lower bound; no stage cut |

What the misses say:
- **P6.** At zero noise the far writers' leftover factor sits within half a percent of the 3% line (1.026-1.034), so
  the zero-noise share is a knife edge: a percent of noise in the calibration moves about half of the far writers
  across the line in each direction. The prediction treated the zero-noise share as stable under small noise. It is
  not; the substantive clauses (the near-surface squeeze survives at 0.87; never under 3%) held.
- **P4.** With five anchors, more of them land near a half step after the squeeze, where a tenth-of-a-step slip decides
  the rounding by a coin toss, and that part averages away with reads. The rounding error is fixed only where every
  anchor lands clearly inside a step. The cells stayed far from 3% (P95 0.04-0.14 at k = 10).
- **P10.** The smoke run's timing was taken on a busier machine; the cap was never in question.

## 6. What this establishes and what it does not

**Establishes (in the declared synthetic system only; first looks of #73's default pool; the readers and squeezes
above):**
- Anchors at correctly known places, read the same way as the writers' passages, remove a straight, shared squeeze of
  departure against height whatever its size and centre. What is left is set by the reader's noise, the reads per
  anchor and the anchors' spread, depends weakly on the squeeze's size and not at all on its centre [L1], as the closed
  form says (held to within 10% in every cell where it is meant to). For a reader at #73's blur, two passages each
  carrying a height and a distance (heights 0.1 and 0.9, distances 0 and 1.2) read three times give under 3% (6 calls
  per reader, session and topic); four separate passages need about 12 calls with height passages at 0.1 and 0.9, about
  20 with height passages inside the writers' range (formula, not run) [M1]; noisier readers need reads in proportion
  to the square of their noise.
- The 1787 text alone fixes departure's zero and nothing else; it turns a centred squeeze into a surface-pulled one.
- No straight-line calibration removes a squeeze that changes along the way; more anchors can show it if the reader is
  sharp and the reads many.
- Readers that score in whole steps cannot be calibrated to 3% with these reads, for a departure step of 0.1 cone (a
  simulation mapping; optimistic for the protocol's 0-4 scale) [M3]; the floor at the 1787 anchor adds a scale error
  that more reads do not remove.
- A mistake shared with the anchors, by how their places were set, by how they are read, or by a wrong declared
  number, passes through whole, and in the first two cases the anchors look clean. A reader that squeezes the anchors
  and not the writers' passages is given an error by the correction while the anchors seem to confirm it (reviewer's
  probe) [M2].

**Does not establish:**
- Anything about any real reader, text or anchor passage. Whether a real reader treats the anchors and the writers'
  paragraphs alike is an empirical question, and no passage with a place known by design can answer it (DESIGN.md §4
  c2) [M2]. How noisy the real readers are, and the real departure step, are what the blur study measures [M3].
- That any declared ratio of the distance scale to the height scale is the cone's (DESIGN.md §2). For real text it is
  a declaration.
- Effects on the population decision. The study measures leftover squeeze and shift; what a leftover of a given size
  does to the decision comes from #73 and #75, not from here.
- Later looks of the stands (lower and nearer the surface; they need the package flow); height squeezes; curved
  calibrations; drift between sessions; the pairwise reader's own fit (its anchor reads were modelled as Gaussian with
  #50's per-run error).
- Nothing is adopted. The reader protocol is not edited: the protocol calls its anchors "instrument checks, never
  placements", and using them to correct placements is a change for the head and Will.

## 7. A line for Will (plain words), with the pick drafted for the head

[L4, M1, M2, M3 applied in this section.]

> Every reader may squeeze one direction against the other, and an earlier made-up test showed that a squeeze of a
> tenth can turn one drawing into another. The standard cure is to give the reader a few passages whose places we
> already know, see where it puts them, and correct everything else by the same amount. On made-up readers this works
> for an even squeeze, wherever it is centred, up to the noise in those passages' own readings, and only if the reader
> treats them the way it treats the writers' passages. A reader as sharp as the earlier test assumed needs four such
> passages (two for distance from the surface, two for height) read about three times each in every session, if the
> height passages sit near the two ends of the height scale; about five times each if they can only be found inside
> the writers' own range. By the formula, a reader five times blurrier needs about fifty readings of each, or more.
> It does not work for a squeeze that is stronger near the surface than far from it, nor for a reader that only gives
> whole-number scores.
>
> There are two catches. The first is the word "known". Only one passage has a place we know without asking any
> reader: the 1787 text itself, which sits on the surface by the way we chose to read distance. It tells us where
> distance from the surface starts, and that alone turns the worst kind of squeeze (centred in the middle) into the
> milder kind (pulled toward the surface). It says nothing about scale. Every other reference passage only has a place
> because we declare one. Declaring them puts every reader on the same scale, so readers can be compared and a reader
> that drifts is corrected; but no passage can show that the declared scale matches the cone's own. That stays a choice
> we make and label as ours.
>
> The second catch is that the reference passages are not like the writers' passages: the ones for distance are short
> pieces of the Constitution and of the old Articles, read as proposals, while the writers argue. If the reader handles
> the two kinds differently, the correction can make things worse while the reference passages seem to confirm it, and
> nothing in the reference passages themselves can show which is happening.

**The head's pick (drafted):**
1. **Declare places now**, before anything is read [L5]: a distance from the surface for each Confederation passage
   (taxing power, necessary-and-proper, judiciary, size of the House; the armies topic has none), replacing the blur
   study's use of a reader's own average. The value depends on how recommendations are measured (the protocol's D7,
   which Will has not decided): declare one value per option, or declare after his answer.
2. **Height passages [M1]:** two new passages chosen and checked like the probes, **near the two ends of the height
   scale** (a dated, checkable report of fact; a principle no observation could overturn), with declared heights. Cost
   for a reader as sharp as #73 assumed: four passages × 3 reads = **about 12 calls** per reader, session and topic. If
   such passages cannot be found and the height passages sit inside the writers' range (0.40-0.85): about 5 reads each,
   **about 20 calls** (8 reads, 32 calls, at 0.45-0.80). The 6-call figure of the run holds only if two passages each
   carry a declared height near 0.1 and 0.9 and a declared distance at the two ends of the range, which provision texts
   are unlikely to do.
3. **Spread** the reference passages over the writers' whole range, not the middle.
4. **Reads for other readers [M3]:** for a noisier reader, in proportion to the square of its measured noise (formula).
   For the present whole-step reader, no number of reads reaches 3% in this simulation: the floor leaves a fixed error
   of up to about 2.3% with anchors spread over the range (more with bunched anchors), so 70 reads would still leave about 4.8% (formula), and these figures assume a step of a tenth of
   the cone in distance; on the protocol's 0-4 scale they are worse. Its squeeze can be known only to about 5-8% at
   best; meeting 3% needs a finer reader.
5. **Re-read the reference passages in every session**, interleaved with the writers' passages.
6. **Check that the reader treats reference passages like the writers' passages [M2].** The near-verbatim
   restatements (Brutus XIV's, Federalist 44's) check only the zero, and only for text a reader can recognise; they
   cannot show it. What would show it is a reference passage that is an argument in the writers' own form with a
   declared place. None has a place known by design. The nearest that exist are the protocol's ordering probes:
   argued but accurate descriptions written down as expected at 0 (for example ff2-p003, f81-p021, f44-p014) and
   contested constructions expected at 1 (pamin-p057, lm-p120, f81-p020, b5-p004, f33-p002). Declaring their places
   would give a check on the describe rubric's zero and first step, from the writers' own kind of paragraph, but only
   as declared numbers that rest on the owner's reading, with stated routes to another score for six of the seven
   expected-0 probes (DESIGN.md §4, §6). Nothing comparable exists for height.
7. **Report the correction's own uncertainty inside the bar**, and state that the ratio of the two scales in the cone's
   units is a declaration that no reference passage tests.

Question for Will, if the head puts it (plain words): "Should the study that measures how blurry the readers' placements are declare, before anything is read, where a
handful of reference passages sit (the old Articles' passages for distance from the surface, and two new passages for
height near the ends of the height scale), re-read them in every session, and correct each reader by them, accepting
that the declared places put all readers on one scale but cannot prove that scale is the cone's own, and that the
correction is only as good as the assumption that the reader treats those passages like the writers' paragraphs?"

## 8. What was not run

- The population decision on calibrated placements (the leftover's effect on naming a drawing is read from #73 and
  #75, not measured).
- Later looks of #73's stands (need the package flow); placements of the surface-heavy or floor-heavy pools.
- Height squeezes; squeezes of other sizes than 10% (for straight squeezes the size enters the leftover only weakly,
  through the departure term, by E-1 and E-2; confirmed only at 0.9 and 1.1) [L1].
- The reverse response-consistency case (anchors squeezed, passages not) in the frozen run; it is the reviewer's probe
  only [M2]. Anchor layouts with four separate passages, and a departure step coarser than 0.1 cone for the step
  readers: formula only [M1, M3].
- Curved (non-straight) calibrations through three or more anchors; a split-anchor cross-check.
- Drift between sessions, and pooling anchor reads across sessions.
- A pairwise reader's actual fit with anchors in the pool (its anchor reads were modelled as Gaussian at #50's
  per-run error).
- Real readers and real anchor passages; the response-consistency check of the 1787 passages against the restatements.
- Reads beyond k = 10 and spans other than the three layouts (larger k is extrapolated from the closed form).

## 9. Runtime

- Wall 174.0 s (19:47:05 to 19:49:59 CDT), 337 s user CPU, 27 MB peak; 2 workers; 20-minute cap not reached; no stage
  cut. Stages: main G 85.9 s, main I 67.4 s, m1 2.6 s, C arms 17.9 s.
- check77.py and tables77.py each take a few seconds.

tracker #77.
