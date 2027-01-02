# Results: can the days-to-time mapping be measured from a writer's own essays? (tracker #89)

```text
tracker: #89   owner: quintus-prime   reviewer: as the issue names (never the owner)
worktree: .claude/worktrees/obelisk-head-2-a53011
predictions and script: committed by the head at a3f8eed BEFORE the run (predictions.md sha256 4986ddc3…,
  rate89.py git blob 9e0d78e3…). The run printed the same sha256 and blob, and a3f8eed as the commit that last
  touched predictions.md.
HEAD at run time: 0ae41ad, not a3f8eed. The head committed 0ae41ad ("Head batch 10 report (in progress) …") 35 s
  after a3f8eed. The diff a3f8eed..0ae41ad is one file, records/runs/20261028-head-batch-10/REPORT.md (25 lines
  added), and touches none of the run's inputs. A first launch printed HEAD 0ae41ad; I stopped it during gate C,
  before any run stand was dispatched, and reported. The head accepted HEAD 0ae41ad and made no commit until this
  report. The rerun is the run reported here; the first launch's partial outputs are kept outside the record
  (scratchpad q89/run-aborted-0ae41ad/).
run: 2026-10-28 05:48:49 to 06:13:03 CDT, /usr/bin/python3 -I 3.9.6, 4 workers, an empty scratch working directory,
  sector grid blob 5ec09901ab51 (asserted), stands87.json blob 6cd562c3 and stands82.json blob b48c5388 (asserted).
  The only uncommitted files the run reported were its own outputs (run-output.txt, start-time.txt, time-output.txt).
outputs: run-output.txt (printed tables), results89.json (every tally and verdict), stands89.json (per stand, arm,
  population, blur and truth: pass, kept windows, the pace's grid index under each drawing on both grids; a plain
  data file with no tracker field), start-time.txt, time-output.txt.
  Written after the run started:
  - score89.py: written while the run was in progress, before results89.json existed (tried once on the wiring
    test's 80-stand output to check that it runs). It reads predtables89.json and the hand ranges of predictions §2
    and scores results89.json. Output: score-output.txt.
status: complete. Synthetic pilot. Nothing is adopted. The drawing rule stays unselected (tracker #8). #86's
  look-counting rule stays NOT IN FORCE. Neither span framing is proposed for the theory.
first version: committed by the head at 2044030.
review: starscream, review.md committed at 515fed6: PASS WITH CHANGES, 5 findings (F1 high, F2-F3 medium, F4-F5
  low) and 2 notes. The full 800-stand rerun reproduces results89.json's tallies, verdicts and gates and
  stands89.json bit for bit. Reviewer probes (written during the review, not committed in advance) are beside this
  file as review-probe-*.
this version: F1-F5 and N1-N2 applied in RESULTS.md only, with no rerun; predictions.md, rate89.py, results89.json,
  stands89.json and score-output.txt are unchanged. Each change is marked [F1]-[F5], [N1], [N2]. The pick in §7 is
  the head's, replacing the owner's draft.
```

## 1. In plain words

#87 found that every comparison between calendars, and between runs of different lengths, depends on how the days
between a writer's essays become the time over which he moves. The head's pick was to measure that from the real
essays' own pace once the direction check has run. Nobody had shown that a writer's four to six dated essays can
give his pace. This run tried it on made-up writers who truly move by our rule at a pace the reader is not told,
at #87's real calendars, each read two ways: as #87 read them (the run's total time set by its number of essays,
one equal step per essay, and split among the windows in proportion to their days) and as #82 read them (the
writer's whole run one fixed stretch of time, split the same way). [F1] Both readings, and the fit, assume that
within a run the writer's time runs in proportion to the days; they differ only in the total. So what this run
measured is the **scale** of the mapping, given that **form**.

**What it found.**
- **Given the right drawing, and if time runs in proportion to days within a run, a writer's own essays give his
  pace closely** [F1]. With positions known to a hundredth, on every calendar whose essays cover three or more
  steps of the writer's time, 93-100% of the writers who pass our motion checks have their pace recovered within a
  quarter, and 86-98% within a tenth, under each drawing. [F5] Under the tent only 26-72% of writers pass those
  checks (208-576 of 800 on these readings); the shares are over those who pass. The one exception is Hamilton's
  six months on the Senate read as one whole run: under the drawing that moves writers fastest, some land before
  the last essay, and only 82% come within a quarter.
- **[F1] A wrong form of the mapping passes unseen.** The reviewer's probe (review-probe-form_probe.py, 200 run
  stands, a hundredth, the right drawing) made writers whose clock moves one equal step per essay, whatever the
  days, and read them as this run does. They pass the motion checks more often than right-form writers (555, 544
  and 551 of 600 on the Senate, taxing and burst calendars), and their pace comes back within a quarter for none of
  them on the Senate and taxing calendars and for 69% on the burst. Nothing in the test flags the wrong form.
- **But the pace depends on the drawing assumed.** [F4] Against the sweep it is off by a factor of about two
  (1.8 to 2.6), in the same direction for 97-100% of writers: that follows from how fast each drawing moves a
  writer. Between the tent and the sector it is off by a quarter to two thirds, in either direction from writer to
  writer (65 to 35 under the tent truth on E6), so that part is a disagreement, not a fixed factor. The blur moves
  the pace by a few percent. So
  **the mapping cannot be measured without first choosing the drawing**, and the direction check does not choose
  it. Read under the drawing each writer's own fit prefers, the pace is within a quarter for only 69-81% of
  writers when the tent is true (75-89% and 96-99% under the other two).
- **Two of the readings cannot be measured at all.** Madison's five essays in eight days, read as part of his
  three-month run, and Hamilton's four days on armies, read as part of his month, cover under one step of time.
  Almost none of those writers pass the motion checks (0 of 800 under two of the drawings), and even counting every
  writer, the pace is within a quarter for only 67-90% under those two drawings.
- **For the dated answer itself the fitted pace costs one writer a lot and a large group almost nothing.** One
  writer at a time, at a hundredth, the fitted pace names the wrong drawing 18-32% of the time when the tent is
  true, against 0-9% if the true pace were known. In groups of 20 or 40 writers on one calendar every way of
  handling the pace is wrong 0-2% of the time. [F2] So the reading can run without the mapping, but it does as well
  as with it only in groups of 20 or 40 writers on one calendar, at a hundredth. The real essays supply eight runs
  of four or more dated essays at clause level (ten at section level), each on its own calendar; at those sizes
  the guessed pace costs (one writer 18-32% against 0-9%; the Senate run in groups of 10, 9% against 0%), and a
  known mapping would sharpen the reading.
- **Pooling helps only if writers share one pace.** If every writer in a group shared one pace, ten writers pin it
  within a tenth in 98-100% of groups. With the pool's own spread of paces, the pooled pace is the group's typical
  pace: in groups of 20, within a quarter of it lie only 35-49% of writers under two of the drawings (48-79% under
  the tent).
- **One writer's essays cannot tell the two readings of time apart** (this follows from the equations). For each
  calendar the two readings are the same writers at different paces, except where the ratio is large (Madison's
  burst, Hamilton's armies).

The mechanical reading of queue item 39, fixed before the run, came out as predicted: "measure it" is **NOT
SUPPORTED as worded**. Four calendars are measurable per drawing only, Hamilton on the Senate only by pooling a
shared pace and per drawing, and Madison's burst and the 1 : 2 : 1 shape not at all under one of their readings.

All of this is about made-up writers moving by our declared rule, with their time running in proportion to days
within a run [F1]. It says nothing about whether real writers move that way, at what pace, or how real days relate
to the rule's time.

## 2. What was run

Exactly as frozen in predictions.md §1 and rate89.py's docstring.
- **Stands.** 800 on fresh keys rp89, in two blocks of 400. Both completed: 80 groups of 10, 40 of 20, 20 of 40.
- **Arms.** Thirteen: E4, E5, E6 (even), H6 (Hamilton, taxing, 15 : 16 : 4 : 1 : 3), B5 (Madison's burst
  1 : 3 : 3 : 1), T50 (1 : 2 : 1), T57 (107 : 1 : 81), each per look (L) and per writer (W); E6 and H6 once; T50 per
  writer twice (W: Brutus's run; H: Hamilton's armies run).
- **Populations.** The pool's own spread of paces, at blur 0.01 and 0.03; a shared pace per block of 40, at 0.01.
- **Estimators.** v2.1's pace grid (KS), settler76's refined grid (KF); for the dated answer also the true pace
  (KN), route only (RT) and one pace per group (PL).

## 3. Gates

- **Gate 1 (self-tests): PASS.** The verdicts on adversarial tables (perfect recovery under one drawing and half
  under another is "not pinned"; one bad pair is "drawing-dependent"; one truth 10 points worse "costs"; too few
  stands "undecidable"; the item-39 rule), KS inside KF bit for bit, the only-ratios check (maximum difference 0),
  pilot64's counting-rule self-test.
- **Gate C (the controls): PASS, 60 of 60 stands, 28.4 s.** Bit for bit, per honest mover, pass, Δ_b and Δ_c:
  - 20 of #87's run stands: E4L, E5L, E6, B5L, T50L, T57L equal stands87.json's E4, E5, E6, B5, T50, T57;
  - 20 of #82's run stands: E6 and H6 equal stands82.json's E6 and H6;
  - 20 of #78's run stands: E4L and E6 equal six78.cal_job, run live, at three and five windows (with nw).
- **Gate 3: held** on every stand (KS inside KF, the KF minimum at most the KS minimum, the pass test equal to
  mixed74.ps_pass at 0.01).
- **Gate 4: PASS on 40 stands (4,680 cells).** This file's fit and route tables equal uneven82.scoreU's bit for bit;
  at 0.01 uneven82.mergedU on this file's records gives the same pass and an S_a equal to this file's refined
  minimum.
- **Nothing was cut.** Block B ended at process +1,449 s, 591 s before the dispatch cap.

## 4. Results

### 4.1 One writer, right drawing (refined grid, passing stands, pool's spread)

Passing stands of 800 and % with the pace within 25% / within 10%, under tent / sector / sweep.

| arm | rule time (intervals) | passing at 0.01 | within 25% at 0.01 | within 10% at 0.01 | within 25% at 0.03 | pinned to 25%: 0.01 / 0.03 |
|---|---|---|---|---|---|---|
| E4L | 3 | 240 / 341 / 778 | 99 / 100 / 99 | 94 / 97 / 95 | 83 / 99 / 95 | yes / undecidable |
| E4W | 5 | 543 / 545 / 796 | 98 / 100 / 95 | 95 / 98 / 88 | 93 / 98 / 90 | yes / no |
| E5L | 4 | 408 / 455 / 795 | 100 / 100 / 99 | 95 / 97 / 95 | 92 / 98 / 95 | yes / yes |
| E5W | 5 | 536 / 525 / 796 | 99 / 100 / 98 | 96 / 98 / 93 | 93 / 98 / 95 | yes / yes |
| E6 | 5 | 532 / 527 / 796 | 99 / 100 / 99 | 96 / 98 / 95 | 96 / 99 / 95 | yes / yes |
| H6 | 5 | 477 / 489 / 794 | 98 / 100 / 93 | 93 / 98 / 86 | 94 / 98 / 86 | yes / no |
| B5L | 4 | 364 / 422 / 793 | 99 / 100 / 99 | 92 / 98 / 96 | 91 / 98 / 93 | yes / yes |
| **B5W** | **0.44** | **0 / 0 / 5** | – / – / 100 | – / – / 100 | none pass | **undecidable** / undecidable |
| T50L | 3 | 208 / 298 / 749 | 99 / 100 / 99 | 92 / 97 / 96 | 88 / 98 / 94 | yes / undecidable |
| T50W | 5 | 495 / 516 / 796 | 99 / 100 / 97 | 94 / 98 / 92 | 92 / 98 / 94 | yes / yes |
| **T50H** | **0.625** | **0 / 0 / 45** | – / – / 100 | – / – / 98 | none pass under two | **undecidable** / undecidable |
| T57L | 3 | 264 / 355 / 782 | 97 / 100 / 95 | 92 / 93 / 87 | 83 / 97 / 88 | yes / undecidable |
| **T57W** | 5 | 576 / 557 / 795 | 94 / 100 / **82** | 88 / 97 / **71** | 92 / 96 / 72 | **no** / no |

- **Medians** of ln(k̂ / pace) lie within ±0.02 everywhere at 0.01; the 10th-90th band within ±0.11, except T57W
  under the sweep (10th percentile −0.47; 16% of those stands' minima sit on a plateau: landed before the window's
  end).
- **v2.1's grid** gives the same within-25% shares as the refined grid to within 4 points in every cell; at 10% it
  is coarser, as expected of its 19% steps.
- **Every kept stand, ignoring the checks**, for the two short readings: B5W within 25% 84 / 67 / 97%, T50H
  90 / 77 / 98%. Even if the checks let them through, their pace would not be pinned under the tent and the sector.
- **The same writers at a shared pace** give the same picture (H6 under the sweep 86% and T57W 75% within 25%).

### 4.2 The pace under a wrong drawing (refined grid, blur 0.01, passing stands, pool's spread)

Median ln(k̂_wrong / k̂_right); in brackets the median of its size for sector-truth, tent-assumed. Then the pace
under the drawing each stand's own fit names: % within 25% under tent / sector / sweep truths.

| arm | truth tent: sector, sweep | truth sector: tent [size], sweep | truth sweep: tent, sector | named drawing within 25% |
|---|---|---|---|---|
| E4L | +0.45, −0.69 | +0.09 [0.24], −0.87 | +0.67, +0.74 | 73 / 98 / 88 |
| E4W | +0.35, −0.69 | −0.04 [0.24], −0.93 | +0.62, +0.78 | 78 / 98 / 82 |
| E5L | +0.28, −0.71 | +0.00 [0.24], −0.91 | +0.67, +0.76 | 79 / 98 / 87 |
| E5W | +0.30, −0.71 | −0.02 [0.24], −0.91 | +0.65, +0.78 | 79 / 98 / 85 |
| E6 | +0.30, −0.71 | −0.04 [0.24], −0.95 | +0.65, +0.76 | 81 / 98 / 87 |
| H6 | +0.37, −0.67 | +0.00 [0.24], −0.89 | +0.61, +0.80 | 77 / 98 / 80 |
| B5L | +0.36, −0.67 | −0.04 [0.22], −0.91 | +0.63, +0.76 | 81 / 98 / 89 |
| T50L | +0.48, −0.69 | +0.05 [0.22], −0.84 | +0.69, +0.76 | 75 / 98 / 88 |
| T50W | +0.35, −0.69 | −0.06 [0.22], −0.91 | +0.65, +0.78 | 79 / 99 / 84 |
| T57L | +0.48, −0.67 | +0.11 [0.26], −0.84 | +0.65, +0.78 | 69 / 96 / 81 |
| T57W | +0.41, −0.63 | −0.04 [0.24], −0.89 | +0.56, +0.84 | 75 / 97 / 75 |

- **Every decided arm is drawing-dependent at both blurs** (some pair beyond ln 1.25; the pairs with the sweep are
  beyond it in 97-100% of stands). In factors: e^0.28 = 1.32 to e^0.95 = 2.59. [F4] The low end of that range is the
  tent-sector pair, which is two-sided (next bullet); the one-direction factor is the sweep's, 1.8 to 2.6.
- Under the sector truth the tent's pace is off in both directions (median near zero, but half the stands beyond
  25%): the two drawings disagree on the pace stand by stand without a common bias. [F4] The same holds under the
  tent truth for the sector's pace. The reviewer's check (review-probe-geom_probe.py and stands89.json): on E6,
  ln(k_sector / k_tent) is positive for 65% of passing stands and 55% of all stands with a kept window (median +0.30
  passing, +0.13 all; T57W +0.41 and +0.23; H6 +0.37 and +0.15), and noise-free on the first window its median over
  200 stands is −0.28. So the tent-truth medians in this table's first column are set by which writers the checks
  let through. The pairs with the sweep are geometry: the fitted ratio matches the ratio of times each drawing's own
  path needs to cover the observed step (median difference 0.01-0.03 for tent against sweep, 0.15-0.16 for sector
  against sweep), with the same sign in 97-100% of stands.
- **The pace each writer's own fit gives, when the drawing is not chosen first, is not pinned on any arm** (V1n:
  NOT PINNED everywhere decidable). Its misses are the writers whose fit names the wrong drawing (§4.3).

### 4.3 The dated answer (pool's spread): wrong % among named, tent / sector / sweep truths

| arm | one writer, 0.01: v2.1 grid | refined grid | true pace | route only | groups of 10, 0.01: v2.1 grid | groups of 20 and 40, 0.01, every estimator | one writer, 0.03: v2.1 grid / true pace (tent) |
|---|---|---|---|---|---|---|---|
| E4L | 28 / 3 / 11 | 27 / 3 / 11 | 2 / 0 / 0 | 33 / 4 / 17 | 4 / 0 / 0 | 0-2 | 63 / 14 |
| E4W | 23 / 2 / 14 | 22 / 2 / 14 | 3 / 0 / 1 | 27 / 3 / 16 | 0 / 0 / 0 | 0 | 48 / 12 |
| E5L | 22 / 3 / 12 | 21 / 3 / 12 | 1 / 0 / 0 | 28 / 3 / 17 | 0 / 0 / 0 | 0 | 51 / 8 |
| E5W | 21 / 2 / 12 | 21 / 3 / 13 | 1 / 0 / 0 | 28 / 3 / 17 | 0 / 0 / 0 | 0 | 49 / 10 |
| E6 | 20 / 3 / 12 | 19 / 3 / 12 | 1 / 0 / 0 | 28 / 3 / 17 | 0 / 0 / 0 | 0 | 46 / 9 |
| H6 | 24 / 2 / 14 | 23 / 2 / 15 | 5 / 0 / 1 | 28 / 3 / 16 | 0 / 0 / 0 | 0 | 53 / 15 |
| B5L | 18 / 3 / 11 | 19 / 3 / 11 | 0 / 0 / 0 | 26 / 3 / 16 | 0 / 0 / 0 | 0-2 | 52 / 9 |
| T50L | 26 / 1 / 11 | 25 / 2 / 12 | 0 / 0 / 0 | 29 / 4 / 16 | 3 / 0 / 0 | 0-3 | 47 / 6 |
| T50W | 22 / 2 / 14 | 21 / 2 / 14 | 1 / 0 / 1 | 26 / 2 / 17 | 0 / 0 / 0 | 0 | 46 / 8 |
| **T57L** | **32 / 5 / 15** | 31 / 5 / 15 | 6 / 1 / 1 | 35 / 5 / 17 | **9 / 0 / 0** | 0-2 | 67 / 22 |
| T57W | 25 / 4 / 15 | 25 / 4 / 15 | 9 / 1 / 4 | 28 / 4 / 16 | 0 / 0 / 0 | 0 | 61 / 29 |

B5W and T50H have almost no passing writers (named 0 / 0 / 5 and 0 / 0 / 45 one at a time) and are undecidable.
- **One writer: the fitted pace costs on every decidable arm** (V3 "costs" at N 1 at both blurs).
- **Groups at a hundredth: it costs nothing in groups of 20 and 40 on one calendar** [F2], except T57L in groups of 10 (9% under the tent against 0% with the
  true pace), and one pace for the whole group in groups of 10 on E4W and E6 (6% under the tent). At 20 and 40 every
  estimator is wrong 0-2% (route only up to 3%).
- **At three hundredths** groups of 10 cost on every decidable long arm (11-29% under the tent against 0-2%), and
  groups of 40 cost nothing on E4W, E5W, E6, H6, T50W, T57W, but still cost on E5L and B5L.

### 4.4 Pooling one pace over a group (blur 0.01)

**A shared pace (the declared what-if).** Groups with at least three passing writers, tent / sector / sweep, and %
of them with the pooled pace within 10% of the shared pace:

| arm | groups of 10 | groups of 20 | groups of 40 | within 10% (every N) | pinned to 10% and 25% at N 10 / 20 / 40 |
|---|---|---|---|---|---|
| E4L | 46 / 66 / 80 | 26 / 36 / 40 | 13 / 20 / 20 | 100 | yes / yes / undecidable |
| E4W, E5W, E6, T50W, T57W | 66-74 / 75-78 / 80 | 36-39 / 40 / 40 | 20 / 20 / 20 | 98-100 | yes / yes / yes |
| E5L, H6, B5L | 57-66 / 70-74 / 80 | 32-35 / 38-40 / 40 | 17-19 / 20 / 20 | 100 | yes / yes / yes |
| T50L, T57L | 43-50 / 62-68 / 80 | 26 / 36-38 / 40 | 13 / 19-20 / 20 | 100 | yes / yes / undecidable |
| B5W, T50H | 0 / 0 / 0-12 | 0 / 0 / 0-11 | 0 / 0 / 0-7 | – | undecidable throughout |

- With a shared pace and the right drawing, ten writers pin it within a tenth in essentially every group. Where
  N 40 is undecidable, it is because a block of slow shared pace leaves too few tent writers passing (13 groups
  of the 15 needed), not because the pooled pace is off.
- **Under a wrong drawing the pooled pace stays off by the single-writer factors:** median size 0.09-0.17 for
  tent-sector pairs and 0.43-1.04 for the pairs with the sweep (E6, H6, T57W, B5L at N 20).

**The pool's own spread.** The pooled pace lies within 25% of the group's geometric mean in 90-100% of groups at
every N (V4 pinned to 25% at every N on every long arm). But in groups of 20 each writer lies within 25% of the
pooled pace for only 35-49% of writers under the sector and the sweep, and 48-79% under the tent (the checks pass mostly the faster tent
writers, which narrows their spread). Pooling here measures the group's typical pace, not any writer's.

### 4.5 Stand counts (V5)

- **A shared pace, 0.01:** pinned to 25% by one writer's essays (N 1) on every long arm but H6 and T57W, which
  need groups of 10; to 10% by one writer on E4L, E5L, E6, B5L, T50L and by groups of 10 on the other six long arms.
- **The pool's spread, 0.01:** each writer's own pace (right drawing) is pinned to 25% at N 1 on every long arm but
  T57W, and to 10% at N 1 on seven of eleven. For E4W, H6, T57L and T57W at 10% the extrapolation from groups of 40
  says 51-128 passing writers for the group's typical pace; that is the typical pace, not each writer's.
- **The two short readings** (B5W, T50H) cannot be pinned at any N: no group has three passing writers under two of
  the drawings.

### 4.6 Item 39, mechanically (blur 0.01)

| calendar | per look | per writer | class |
|---|---|---|---|
| E4, E5, E6 | pinned; drawing-dependent | pinned; drawing-dependent | measurable per drawing only |
| H6 (Hamilton, taxing) | pinned; drawing-dependent (one reading) | – | measurable per drawing only |
| B5 (Madison's burst) | pinned; drawing-dependent | undecidable (0 passing under two drawings) | not measurable |
| T50 (1 : 2 : 1) | pinned; drawing-dependent | Brutus: pinned; Hamilton's armies: undecidable | not measurable |
| T57 (Hamilton, Senate) | pinned; drawing-dependent | not pinned (82% under the sweep); a shared pace pins it | pooled only, and per drawing only |

**Overall on the four real calendars: NOT SUPPORTED (pooled only and per drawing; per drawing only; not
measurable).**

## 5. Predictions held / missed

score89.py checked 6,255 entries: the mechanical ranges and verdicts of predtables89.json and the hand ranges of
predictions §2.
- **Unmarked: 5,589 held, 71 missed.** **Coin flips: 471 held, 116 missed.** 8 had no data.
- **The verdicts that decide the question all held:** every firm V2 "drawing-dependent"; every firm V1n "not
  pinned"; V1 at 25% at 0.01 for the pool's spread on every arm (H6's coin flip held: pinned); T57W not pinned; B5W and T50H undecidable; every
  item-39 class (H6's coin flip held) and the overall reading, reasons included (a coin flip, held).

| # | prediction | outcome |
|---|---|---|
| P1 | gates pass; both blocks; 12-31 min | **held**: every gate; 24.2 min |
| P2 | one writer at 0.01: medians ±0.02, within 25% 91-100% (T57W sweep 77-89, H6 sweep 88-96 cf), within 10% 80-100% (T57W sweep 64-76); V1 list; short readings undecidable | **held** throughout, including T57W (82, 71) and H6 (93, cf held); one miss: T50H's kept stands under the tent 90.5% against at most 90% |
| P3 | 0.03 | **held** except two tent pass shares above 31% (E4W 31.1%, T57W 34.4%); two coin flips missed: T50W and B5L pinned to 25% where "not pinned" and "undecidable" were the planning verdicts |
| P4 | drawing dependence and its sizes; named-drawing pace | **held** for every verdict, 62 of 66 medians and 32 of 33 named-drawing shares; misses by 0.005-0.02 on the edges: E5L tent>sector +0.28 (range from +0.30), T50L and T57L sector>sweep −0.845 (to −0.85), T57L sector>tent +0.11 (to +0.10), T57L named-drawing 69% (from 70) |
| P5 | the dated answer | **held** except on T57L (one writer 32% and 31% under the tent against at most 30%, 5.1% under the sector against 5; groups of 10 9% against at most 5; its V3 coin flip at N 10 missed: "costs") and T57W's true pace under the tent (9.2% against at most 8) |
| P6 | pooling | **held** except one cell: T50L's writers within 25% of the pooled pace under the sector, 57% against at most 55% |
| P7 | stand counts | **held** except "each writer's own pace pinned to 25% at N 1 on the long arms": T57W needs groups of 10. That statement contradicted P2's own firm "T57W not pinned"; P2 held |
| P8 | item 39 | **held**, every class and the overall reading |
| W1 | E4W, E5W, E6, T50W within 5 points at 25% | **held** under every truth |
| W2 | the two short readings unmeasurable | **held** in substance (no passing writers; no group); the "at most 90%" for kept stands missed by half a point (T50H, tent) |
| W3 | the refined grid changes nothing at 25% | **held** (within 4 points in every cell) |

**The 71 unmarked misses by kind:**
- 22 are the median of the wrong-drawing ratio when the sweep is true and the tent assumed (11 arms, as median
  and as its size). [F3] Every one lies on the refined-grid point just below its range, which is two grid steps
  (2 × ln 2 / 32 = 0.043) below planning's median, all in the same direction; the mechanical half-width of 0.03
  allows about one step. It is one shared fluctuation counted 22 times: the eleven arms share their stands, and
  seven of the eleven are in the shared-pace population, which has only 20 distinct shared paces in the run (10 in
  planning), so ranges computed as if stands were independent understate the spread. No verdict moves.
- 14 are pooled-pace cells of the pool's spread: nine medians at 0.03 and T50H's at 0.01 (small groups of the tent
  and sector truths), and four within-10% shares at 0.01 at N 20 and 40 (70-88% against floors of 77-88%). None
  decides a verdict.
- 13 are dated-answer cells: eleven of E4L at 0.03 in groups where 3-5 groups were named; T57W's (shared pace) and
  E4L's (0.03) one-writer true-pace cells above their ranges by 0.011 and 0.0002.
- 6 are within-25% and within-10% shares of the shared-pace population (H6 and T57W under the sweep, T57W under the
  tent), 0.2-1.8 points below their ranges.
- 16 are hand-written entries, all listed in the table above.

**The 116 coin-flip misses:** 97 are V3 verdicts, 95 in groups and [N2] two for single writers (T50L at 0.03)
(planning had 10 groups at N 40 and could not settle a 5-point line; the run mostly says "costs nothing" at 0.01
and "costs" at 0.03 in groups of 10). The rest are six
V1, two V1n, one V2, six V4 and four hand entries. None of them changes an item-39 class.

**What the misses say.** The one calendar that came out worse than planning is **T57L** (Hamilton's six months on
the Senate, read with its total set by its essay count [F1]): one writer at a time it errs 32% under the tent, and groups of 10 still err 9%.
Its pace is pinned all the same (97 / 100 / 95% within 25%). Nothing else moved a conclusion.

## 6. What this establishes, and what it does not

**Within the declared synthetic system** (blur 0.01 and 0.03, the default pool, check blur 1.25 σ, honest movers
only, #87's calendars under the two declared framings, the refined grid as settler76's), the pilot establishes:
1. **The machinery is #78's, #82's and #87's.** Gate C matched their per-stand honest movers bit for bit on 60 of
   their own stands, and gate 4 matched uneven82's scoring on 4,680 cells.
2. **Given the drawing, and given that time runs in proportion to days within a run, a writer's own looks measure
   the scale of the mapping, the rule time his run covered** [F1], to within a quarter for 93-100% of passing writers
   at a hundredth (one exception, T57W under the sweep, 82%), wherever the run covers three or more intervals. The
   look count and the spacing matter little once it does (W1). [F5] Under the tent 26-72% of writers pass.
3. **The measured pace depends on the drawing** on every calendar and both blurs, far beyond its blur-driven
   spread: by a factor of 1.8 to 2.6 in one direction against the sweep, and by a quarter to two thirds in either
   direction between the tent and the sector [F4]. The mapping cannot be measured without first choosing the
   drawing. This difference is in the equations (E3); its size is the finding.
4. **Runs covering under one interval cannot be measured** from their writers' looks, alone or pooled: almost no
   writer passes the motion checks, and the pace is loose even without them.
5. **The dated reading can run without the mapping** (E1, E7), and [F2] in groups of 20 and 40 writers on one
   calendar, at a hundredth, the fitted pace is as good as the true one. At the sizes the real essays supply (eight
   to ten runs of four or more, each on its own calendar) it costs: one writer 18-32% wrong under the tent against
   0-9%, the Senate run in groups of 10 9% against 0%. There a known mapping would help the reading, not only
   planning.
6. **Pooling pins a shared pace from about ten writers, and only a shared pace**, which the records do not assume.

**It does not establish:**
- **Anything about real writers**: whether they move by our rule, at what pace, or how real days relate to the rule's
  time. Every answer is conditional on the bridge premise (#64 SCOPE-V2 §0).
- **Which framing is right.** One writer's essays cannot tell them apart (E2); the cross-run test that could (do
  measured paces per day follow essay counts, runs or days?) was not built.
- **[F1] The form of the mapping.** Whether a writer's time runs in proportion to days, to essays, or anything else
  within a run was assumed by the made-up truth and by the fit alike, and is not tested. A writer whose clock moves
  one equal step per essay passes the motion checks on the real calendars (555, 544 and 551 of 600 on the Senate,
  taxing and burst calendars) with his pace recovered within 25% for none (Senate, taxing) or 69% (burst); nothing
  in the test flags the wrong form (review-probe-form_probe.py, one adversarial form, a hundredth, the right drawing).
- **[F2] That the reading does as well without the mapping at the real supply**: groups of 20 or 40 writers on one
  calendar do not exist in the real essays, and mixed calendars in a group were not run.
- **That real looks are known to a hundredth.** At three hundredths the pace is pinned to a quarter on only three
  calendars.
- **That settlers and other non-movers would show their pace honestly**: only honest movers were made.
- **That the refined grid or the motion checks are the right ones**; both are this pilot's declarations, reused.
- **Anything about a declared rule (option (a))**: a declaration is a choice, not something this pilot can test.

**The rule's standing.** The motion rule is W-030, whose recorded scope reads, word for word from
`theory/APPROVALS.jsonl`:

> Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

Nothing here is adopted. The drawing rule stays unselected (#8). The framings, the stand-in week, the pooled what-if,
the verdicts and the item-39 rule are this pilot's declarations, not proposals for the theory.

## 7. A line for Will (plain words), with the head's pick

> We asked whether a writer's own dated essays can tell us how the days between them turn into the time over which
> he moves. We tried it on made-up writers who move by our rule at a pace we hid from the test, on the real
> calendars we have been using, with positions known to a hundredth of the cone's height.
>
> They can tell us part of it, and only once we have chosen a drawing. [F1] What we tried was how fast a writer's
> time runs, taking for granted that it runs in proportion to the days between his essays. With the right
> drawing, nearly every writer who passes our checks on his motion has his pace come back within a quarter,
> usually within a tenth, as long as his essays cover a few steps of his time [F5] (under the tent only a quarter to
> three quarters of the writers pass those checks). With a wrong drawing the pace comes back wrong: by a factor of
> about two against one of the drawings, and by a quarter to two thirds, sometimes up and sometimes down, between the
> other two [F4]. The check on the essays' direction does not tell us which drawing is right. So the pace cannot be
> measured first and the drawing chosen afterwards: the two come together.
>
> [F1] Whether a writer's time really runs with the days at all, rather than, say, one equal step per essay, is
> not something his essays showed us. Made-up writers whose time moved one step per essay passed all our checks,
> and on Hamilton's taxing and Senate runs none of them got his pace back within a quarter, with nothing to warn
> us.
>
> Two runs cannot be measured at all if we count each writer's whole run as one fixed stretch of his time: Madison's
> five essays in eight days, inside his three months on the subject, and Hamilton's four days on armies, inside his
> month. Their writers barely move in that time. Whether real runs are like that depends on how days become time,
> which is the very thing we wanted to measure, and one writer's essays cannot settle it.
>
> For the test itself this matters less than it seemed in large groups: with 20 or 40 writers on one calendar,
> guessing each writer's pace from his own essays did as well as knowing it. [F2] But the real essays give us far
> fewer writers on any one calendar, and there the guess does cost: one writer at a time it picks the wrong drawing
> about a fifth to a third of the time when the tent is right, against under a tenth if we knew the pace. It also
> matters for planning, when we compare calendars and run lengths.
>
> The question again: how should the days between essays become the time over which a writer moves? We could
> declare a rule for it now (and if so, which), measure it from the real essays (we now know this works only once a
> drawing is chosen, so it would come after the main test, or once for each drawing, and only for how fast the time
> runs, not for whether it runs with the days), or keep every comparison between calendars and run lengths out of
> the planning until then.

**Head's pick (the head's; replaces the owner's draft):**
- **"Measure it after the direction check" is not available as worded:** the direction check does not choose the
  drawing, and the measured pace differs between drawings (a factor of about two against the sweep; a quarter to a
  half, either way, between the tent and the sector [F4]).
- **The pick: (c) leave calendar and run-length comparisons out of planning until the dated reading has named a
  drawing; then the pace may be measured under that drawing.**
- [N1] **The evidence supports this no more than its alternative**, measuring the pace separately under each drawing
  and planning each drawing's comparison on its own (the frozen §4 row for "per drawing only" allows either; every
  reading of three or more intervals is measurable per drawing). The head prefers (c) first because planning once
  per drawing triples the work before any drawing is named.
- [F1] **In either case the form of the mapping (time in proportion to days within a run) stays a declared
  assumption that no check here can test**, to be said beside every calendar result.
- **The shared-pace restriction is a separate question for Will, not assumed** (new queue item): a pace common to a
  group pins the mapping from about ten writers, but nothing in the records says writers share one.
- **Not (a) on this evidence:** a declared rule is untested here, and #43 v2 put a fixed pace for every writer at
  about 20% per-cell error at a hundredth.

**Consequences stated beside the pick:**
- **Under the per-writer framing two of the band's runs are unreadable** (Madison's burst inside his whole run;
  Hamilton's armies inside his month). Under the per-look framing they read as well as even spacing. That framing
  question cannot be settled from one writer's essays; a cross-run test that could was not built.
- **Hamilton on the Senate (107 : 1 : 81) is the hardest real calendar** for the dated answer: 9% wrong in groups of
  10 under the tent, where every other calendar is at 0-4%.
- **Pooling a shared pace works**, from about ten writers, but "every writer moves at the same pace" is a new
  restriction that would have to be put to Will in plain words; the records do not assume it.
- **The dated reading can run without the mapping**, and in groups of 20 or 40 writers on one calendar at a
  hundredth it does as well (0-2% wrong whichever way the pace is handled). [F2] At the real supply (eight to ten
  runs of four or more, each on its own calendar) the guessed pace costs, so the question bears on the reading too,
  as well as on planning and on #86's set-aside rule.

## 8. What was not run

- The third reading of days (one fixed rate for every writer, the stand-in's last column of predictions §1.2).
- The cross-run test of the framings.
- Settlers, stoppers, drifters and every other kind of #78; the drop; mixed calendars in a group.
- The other band runs of #87 (3 : 8 : 21, 3 : 11 : 1 : 6 : 1, the executive clause, Madison on Article I §8,
  treaties) and Madison's run kept whole (#82's M6).
- The shared-pace population at 0.03 (planning only; dropped from the run for the budget, declared before it).
- Other pools, the rounding blur, other check blurs, groups below 10.
- A declared rule's cost (option (a)).
- Any real text. `python -m pytest package/tests` (no package file touched).

## 9. Runtime

- Process wall 1,453 s (24.2 min) of the 40-minute cap: gate C 28.4 s; block A 768 s (process +797); block B
  652 s (process +1,449; the dispatch cap was +2,040); tallies 4.5 s. Nothing was cut. Start 05:48:49, end
  06:13:03 CDT (start-time.txt).
- 5,625 s user CPU with 4 workers; 196 MB peak resident memory of the largest process (time-output.txt).
- The first launch (HEAD 0ae41ad unconfirmed at the time): self-tests and part of gate C, 16 s (start 05:47:46,
  stopped 05:48:02) [N2], before any run stand.
- Before the predictions: planning 1,095 s (pp89, 400 stands and noise-free looks); three smokes of about 16 s; two
  wiring tests of 172 s; dev profiles of a few seconds.

## Files (records/runs/20261028-rate-measurability/, tracker #89)

- **Committed at a3f8eed:** brief.md, predictions.md, rate89.py, predtables89.py, predtables-output.txt,
  predtables89.json, plan-output.txt, plan-time.txt, plan89.json, smoke-output.txt, smoke-time.txt,
  wiring-output.txt, wiring-time.txt.
- **Committed at 2044030** [N2]: run-output.txt, results89.json, stands89.json, start-time.txt, time-output.txt,
  score89.py, score-output.txt and the first version of this file.
- **Committed at 515fed6:** review.md and review-probe-* (starscream's).
- **This version:** RESULTS.md with F1-F5 and N1-N2 applied (committed at 1bcfe96; the recheck's two wording residuals applied by the head after it).

STATUS: errata applied; done, not run: the third reading of days, the cross-run framing test, settlers and other kinds, the other band runs, the shared pace at 0.03, any real text, pytest; records/runs/20261028-rate-measurability/ (RESULTS.md, run-output.txt, results89.json, stands89.json, score89.py, score-output.txt, start-time.txt, time-output.txt)
