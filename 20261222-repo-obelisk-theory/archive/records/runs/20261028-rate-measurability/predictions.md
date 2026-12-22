# Predictions: can the days-to-time mapping be measured from a writer's own essays? (tracker #89)

```text
tracker: #89   owner: quintus-prime   reviewer: as the issue names (never the owner)
written: 2026-10-28, BEFORE the run (rate89.py run). The head commits this file, rate89.py, brief.md,
  predtables89.py and the pre-run outputs listed below before the run; the run prints HEAD, this file's sha256 and
  the commit that last touched it.
script: rate89.py (git blob 9e0d78e3...), everything frozen inside it; its docstring governs where it and this file
  differ. The run prints the blob it ran.
what was computed before writing this (disclosed; none of it on the run's keys rp89, stands 1000000-1000799):
  - dev profiles, keys pf89 stands 1300000-1300001, 1300003 and 1300005, one process each, scratch only (not kept
    in the record): cost per arm and where a stand job spends its time (70% in the rule's integration).
  - planning, keys pp89 stands 1100000-1100399, on rate89.py blob 61d1f984 (before the edits below): the full
    pipeline on 400 stands (both populations at both blurs) plus noise-free looks of the same stands
    (plan-output.txt, plan-time.txt, plan89.json; 1,095 s wall, 157 MB peak). I read all of it.
  - predtables89.py applied the rules in its docstring mechanically to plan89.json, recomputing every verdict with
    the frozen rate89.py's verdict functions (predtables-output.txt, predtables89.json). No range there was tuned
    by hand; the hand-written predictions are §2.
  - smoke, keys sk89 stands 1200000-1200007 plus gate C on 4 stands of each control, three times: on the first
    blob (all passed); on an intermediate blob, which stopped at gate 1 because the V4 self-test still assumed the
    old floor of 20 (fixed: the self-test now checks 14 and 15 groups); and on the frozen blob 9e0d78e3
    (smoke-output.txt, smoke-time.txt: every gate passed, 3.4 s per stand per worker).
  - two wiring tests of the run path, keys sw89 stands 1400000-1400079 plus gate C on 4 stands each, the second on
    the frozen blob (wiring-output.txt, wiring-time.txt): every gate passed, 8.1 s per stand per worker. I looked at
    the gate, stage, status and item-39 lines, the timing and the tables' layout; its numbers are 80 stands of other
    keys and add nothing to planning's 400.
  - edits to rate89.py since planning (none touches the stand job of the spread population or the common
    population at 0.01, nor any tally):
      1. the common population is read at σ 0.01 only (POP_SIGMAS), for the budget;
      2. V1n added (the pace under the drawing each stand's own fit names; reported, not used for item 39);
      3. V4's floor of groups lowered from 20 to 15 (a shared pace changes every 40 stands, and a slow block leaves
         few tent writers passing, so 20 decidable groups at N 40 cannot be had at this size);
      4. item 39's classes: MPd added (pooled only and drawing-dependent), so a pooled-only calendar is not read as
         drawing-free;
      5. run size 1,200 stands (as planned) cut to 800 after the wiring test's 8.1 s per stand per worker (blocks
         A 1000000-1000399, B 1000400-1000799); gate C samples 30 cut to 20 per control;
      6. the V4 self-test (14 and 15 groups) and the printed format of K*.
  - read: #87's brief, RESULTS.md, review.md (F1, the recheck's R3) and counted87.py; #82's uneven82.py; #78's
    six78.py; settler76.py, mixed74.py, pilot64.py, timescale_check.py and _v2; #43's SCOPE.md §3.2 and its two
    pace tables; #64's SCOPE-V2.md §0-§2; the W-030 record in theory/APPROVALS.jsonl; head batch 9's item 39 and
    batch 10's plan.
nothing below is adopted; all of it is about the declared synthetic system (W-030), not real writers. The drawing
rule stays unselected (#8). #86's look-counting rule is NOT IN FORCE. Neither span framing is proposed for the
theory; both are declared here only to show what each assumes.
```

## 0. The question, and what follows from the equations alone

**The question (the brief).** A made-up writer truly moves by our declared rule (W-030) at a pace nobody tells the
reader, and is looked at on one of #87's real calendars. Three things are measured: how well his pace is recovered
from his own four to six looks; whether the recovered pace depends on which drawing the reader assumes; and what
using the recovered pace, instead of the true one, does to the dated answer. Then: does fitting one pace to a group
of 10, 20 or 40 writers pin it, and how many writers would pin it to within 10% and 25%?

**Facts from the equations (labelled; not findings).** These are true before anything runs. Where a predicted
effect follows from them, the estimand below is reworded so that the run measures a size, not a direction.

- **E1. Only ratios of the gaps reach the fit.** The fit asks for window w to last k × DT × r_w. Multiplying every
  gap by a constant c is the same as replacing k by k c, so the fitted k is divided by c and nothing else changes.
  The stand-in "one even interval at pace 1 is one week" therefore changes no error in this report; every error is
  ln(k̂ / true pace). Gate 1 checks it for c = 2 on the refined grid (max difference 0 in the smoke).
- **E2. A framing is a statement about the truth, not about the fit, and one writer cannot tell the two framings
  apart.** Both framings keep the gaps' ratios; they differ only in how much rule time the calendar spans (the
  table in §1.2). A writer of pace p under the per-writer framing is exactly a writer of pace p × (span_writer /
  span_look) under the per-look framing. The pool's paces run over a factor of four (one half to two), so for E4,
  E5, T50 against Brutus's run and T57 (span ratios 1.67, 1.25, 1.67, 1.67) the two framings are two overlapping
  ranges of the same worlds. Only for Madison's burst (ratio 1/9) and Hamilton's armies (ratio 1/4.8) do they part.
  **Reworded estimand:** what the pilot can show is how well a writer's own looks measure the rule time his run
  covered (pace × span), as a function of that rule time; "which framing is right" is not measurable from one
  writer's looks at all. It could only be tested across runs (do measured paces per day line up with essay counts,
  with runs, or with days?), and that is not run here.
- **E3. The pace recovered under a wrong drawing absorbs the drawings' difference in speed.** For fixed looks, the
  fit finds the time the assumed drawing needs to carry the writer from one look to the next. The drawings move a
  writer at different speeds from the same place (their drawn regions shrink at different rates), so the fitted
  pace under a wrong drawing differs from the right one by roughly the ratio of the two speeds along the observed
  step, whatever the blur. **That a difference exists follows from the equations; its size does not.** Reworded
  estimand: the size of ln(k̂_wrong / k̂_right) at these calendars, against the 10% and 25% lines, and whether it
  is larger than the pace's own blur-driven spread.
- **E4. Precision scales with how far the writer moves.** Each window's step is known to about σ√2 (its two ends
  are each blurred by σ in two coordinates). A step of length d therefore fixes the pace to about σ√2 / d in log
  terms, and several windows combine roughly as 1 / sqrt(Σ (d_w / σ√2)²). This "delta heuristic" is printed in
  planning from the noise-free steps; it ignores the slowing, the checks and landing, so it is a guide, not a
  prediction. It implies that runs covering little rule time (B5W, T50H) cannot fix the pace.
- **E5. Pooling a shared pace shrinks blur-driven spread about as 1 / √K and does not shrink a bias** (a wrong
  drawing, a landing plateau, the grid). **Under the pool's own spread, pooling estimates the group's typical pace,
  not any writer's:** with log2 pace uniform on (−1, 1), a writer lies within 25% of the group's geometric mean
  about 32% of the time and within 10% about 14% of the time (less for writers far from the middle), however many
  writers are pooled. Selection by the checks shifts this a little (faster writers move more and pass more).
- **E6. The known pace can only add information.** With the true pace the dated answer compares drawings at one
  time instead of at each drawing's best time; in expectation it errs no more often than the fitted pace. That the
  fitted pace costs something is expected; how much, per calendar, is the estimand.
- **E7. The fitted pace makes the dated reading independent of the mapping.** Because each writer's pace is fitted
  per drawing (v2.1), the dated answer itself never needs days-to-rule-time: E1. The mapping matters only for
  planning: for predicting how much rule time a real run covers, which decides what the test can see (#87 F1).
  So "measure it" is a question about planning, and the precision it needs is the precision that places a run
  on the rule-time axis (a factor of 1.25 is fine; a factor of 4 is not).

## 1. The design, frozen (also in rate89.py's docstring, which governs if the two differ)

### 1.1 Writers, populations, one job per stand

- **Writers.** Honest movers only, from the default pool (h ~ U(0.4, 0.85), axis distance max(U(0.6, 1.6),
  1 − h + 0.05), azimuth uniform), moving under each of the three drawings from the same start: three paired
  truths per stand (pilot64.stand_start; uneven82.genU builds the looks at each calendar).
- **Two populations on the same starts and the same look-by-look blur:**
  - **spread**, the pool's own law: each writer's pace 2^U(−1, 1), drawn as the pool draws it;
  - **common**, a declared what-if: every writer in a block of 40 consecutive stands shares one pace, itself
    2^U(−1, 1). **Pooling assumes a shared pace; the records do not.** The common population is the only one in
    which "the mapping" is one number to pin. It is read at σ 0.01 only (budget; planning read it at both).
- **One job per stand** builds all 13 arms (below), both populations, every blur and all three truths. No arm,
  framing, population or blur can survive a cut that another does not.

### 1.2 Calendars and framings: what each framing assumes

A framing says how much rule time a calendar's looks span, in even intervals (one even interval = 0.25 × pace law
units). **It is a statement about the truth (how far the writer moves), not about the fit** (E1, E2):
- **per look** (#87's): a calendar with n windows spans n intervals, whatever its days;
- **per writer** (#82's): the writer's whole run, as its dates stand before any look is set aside, spans 5
  intervals, whatever its days or essays.

The last two columns use the stand-in (one interval at pace 1 = one week; even calendars' gaps 7 days). Nothing
fixes the stand-in, and no error in this report depends on it (E1). They show what each framing assumes about a
writer's clock: under the per-look framing a pace-1 writer's clock runs 47 times faster in Hamilton's four days on
armies than in his six months on the Senate.

| arm | calendar | framing | r_w (intervals) | rule time covered | days of the looks | intervals per week at pace 1 that the framing assumes | the same days at the stand-in rate |
|---|---|---|---|---|---|---|---|
| E4L | even, 4 looks | per look | 1, 1, 1 | 3 | 21 | 1.00 | 3.0 |
| E4W | even, 4 looks | per writer | 1.67 × 3 | 5 | 21 | 1.67 | 3.0 |
| E5L | even, 5 looks | per look | 1 × 4 | 4 | 28 | 1.00 | 4.0 |
| E5W | even, 5 looks | per writer | 1.25 × 4 | 5 | 28 | 1.25 | 4.0 |
| E6 | even, 6 looks | both | 1 × 5 | 5 | 35 | 1.00 | 5.0 |
| H6 | Hamilton, taxing, 15 : 16 : 4 : 1 : 3 | both (#82's H) | 1.92, 2.05, 0.51, 0.13, 0.38 | 5 | 39 | 0.90 | 5.6 |
| B5L | Madison's burst, 1 : 3 : 3 : 1 | per look (#87's B5) | 0.5, 1.5, 1.5, 0.5 | 4 | 8 | 3.50 | 1.1 |
| B5W | Madison's burst | per writer (#82's M without its first window; his run is 90 days) | 0.056, 0.167, 0.167, 0.056 | 0.44 | 8 | 0.39 | 1.1 |
| T50L | 1 : 2 : 1 | per look (#87's T50) | 0.75, 1.5, 0.75 | 3 | 4 (Hamilton) or 28 (Brutus) | 5.25 or 0.75 | 0.6 or 4.0 |
| T50W | 1 : 2 : 1, Brutus on Article III §2 | per writer (his run is these four essays) | 1.25, 2.5, 1.25 | 5 | 28 | 1.25 | 4.0 |
| T50H | 1 : 2 : 1, Hamilton on armies | per writer (his run is 28 : 1 : 2 : 1, 32 days) | 0.156, 0.312, 0.156 | 0.625 | 4 | 1.09 | 0.6 |
| T57L | 107 : 1 : 81, Hamilton on Article I §3 | per look (#87's T57) | 1.70, 0.016, 1.29 | 3 | 189 | 0.11 | 27 |
| T57W | 107 : 1 : 81 | per writer | 2.83, 0.026, 2.14 | 5 | 189 | 0.19 | 27 |

E6 and H6 are the same in both framings and are built once. The last column (one fixed rate for every writer, the
stand-in) is a third possible reading; it is not an arm (§5).

### 1.3 Blur, estimators, passing

- **Blur** in the reader's coordinates (height and departure, each σ; azimuth exact), σ 0.01 and 0.03 (common
  population: 0.01), check blur 1.25 σ, pilot64's noise keys (paired across truths, arms, populations; look k's
  draw is the same on every calendar).
- **Estimators of the pace**, per stand, truth and assumed drawing, over the stand's kept windows: **KS** (v2.1's
  grid, 45 points, steps of 19%), **KF** (settler76's refined grid, 353 points, steps of 2.2%). First minimum;
  a minimum on a plateau (a landing or the path's end held) or at a grid edge is counted, not removed.
- **For the dated answer** also **KN** (the true pace, no fit), **RT** (route only, W-033) and, in groups, **PL**
  (one pace per drawing for the whole group, on every second refined point).
- **Passing** = pilot64.decide_batch's own per-stand test (zone, kept windows, M, G1 in dated time, G2) at 1.25 σ,
  asserted equal to mixed74.ps_pass at 0.01. Pace errors are over passing stands (the stands a real test would
  use); over every stand with a kept window beside.

### 1.4 Tallies and verdicts

As the docstring: (1) ln(k̂ / pace) under the right drawing; (2) ln(k̂_wrong / k̂_right), and the pace under the
drawing each stand's own fit names; (3) the dated answer's wrong share among named for KS, KF, KN, RT (and PL in
groups) at N 1, 10, 20, 40 (decide_batch unchanged; the same stands are named under every estimator, asserted);
(4) the pooled pace in groups of 10, 20, 40 with at least 3 passing stands, against the group's common pace
(common) or the passing writers' geometric mean (spread), and each writer's distance from the pooled pace; (5) the
first N that pins, else the declared extrapolation from N 40.

Verdicts, each truth on its own (no average; adversarial self-tests in gate 1):
- **V1** "pinned from one writer's own essays to within T" (KF, right drawing): under **each** truth at least 90%
  of passing stands within T, with at least 50 passing under each; otherwise UNDECIDABLE. **V1n**, the same for the
  pace under the drawing each stand's own fit names (reported; not used for item 39).
- **V2** drawing dependence: for **each** of the six (truth, wrong drawing) pairs the median |ln(k̂_wrong /
  k̂_right)|; drawing-free iff all ≤ ln 1.10; drawing-dependent iff any > ln 1.25; else partly.
- **V3** "the recovered pace costs the dated answer nothing": under **each** truth the wrong share under KS (or KF,
  PL) at most KN's plus 5 points, with at least 10 named under each.
- **V4** "pooling pins the mapping to within T": under **each** truth at least 90% of groups (≥ 3 passing) within
  T, with at least 15 such groups under each.
- **Item 39** (mechanical, σ 0.01): per calendar M1 / Md / MP / MPd / not measurable, and SUPPORTED / PARTLY / NOT
  SUPPORTED over the four real calendars (§4). UNDECIDABLE counts as not pinned.

### 1.5 Keys, gates, order, budget, stops

- **Keys** (disjoint from every earlier range, read from the scripts: rm64 0-3999, plan76 100000-100599, cal76
  200000-201999, sx78 400000-402999, cx78 410000-413999, px78 420000-420599, sm78 430000-430039, sw78
  440000-440159, su82 500000-501199, cu82 510000-513999, pu82 520000-520599, sm82 530000-530023, sw82
  540000-540079, cc87 600000-600959, ca87 610000-613999, pc87 620000-620599, sk87 630000-630023, sw87
  640000-640079, pf87 650000-650003, the #87 reviewer's rv87 700000+, 800000+, 810000+, and dev 900000-900039;
  each prefix is also new): **run rp89 1000000-1000799** (blocks A 1000000-1000399, B 1000400-1000799); planning
  pp89 1100000-1100399; smoke sk89 1200000-1200007; self-test st89 1500000; wiring sw89 1400000-1400079; my dev
  profiles pf89 1300000-1300005 (four of them used).
- **Stand counts.** 800 run stands: N 10 80 groups, N 20 40, N 40 20 per (arm, population, blur, truth). The
  common population's pace changes every 40 stands, so it has 20 distinct shared paces.
- **Gates.** (1) self-tests (verdicts on adversarial tables, KS ⊂ KF, only ratios matter, pilot64's counting-rule
  self-test). (C) **the controls, bit for bit, on earlier runs' own keys**, before the blocks: 20 of #87's run stands
  (cc87 600000 + 48 j; E4L, E5L, E6, B5L, T50L, T57L against stands87.json), 20 of #82's (su82 500010 + 60 j; E6, H6
  against stands82.json), 20 of #78's (sx78 400000 + 150 j; E4L, E6 against six78.cal_job run live): pass, Δ_b and
  Δ_c of every honest mover through uneven82.mergedU. This is how "the even control reproduces #78's, #82's and
  #87's numbers" is checked: per stand and bit for bit, rather than as rates. (3) on every stand, asserted. (4) on
  every 20th stand, this file's tables against uneven82.scoreU and mergedU, bit for bit.
- **Order and stops.** Gate 1, gate C (capped at 8 minutes from process start; it is the shared baseline of every
  arm, so a failure or a cut stops the run before any block), block A, block B. One process with at most four
  workers owns the budget: dispatch stops at 34 minutes from process start, the process at 40. A cut in block A:
  INCOMPLETE, no rate. A cut in block B: block B dropped whole, every table on block A, V4 at N 40 not
  interpreted (10 groups). The cap reached in the tallies: INCOMPLETE, nothing interpreted. Timing cannot select
  evidence: the baseline blocks every later stage, a job holds every arm, a block is kept or dropped whole.

## 2. Predictions (hand-written; ranges before the run; "(cf)" marks a coin flip, scored as held either way)

Planning (keys pp89, 400 stands, the same pipeline) is what these rest on; every number below is from
plan-output.txt unless it is marked as following from the equations. The run has twice the stands. §3 lists the
mechanical ranges for every cell.

**P1. Gates and budget.** Gate 1, gate C (60 control stands, bit for bit), gate 3 and gate 4 pass. Both blocks
complete; nothing is cut. Process wall **12-31 minutes** (the wiring test ran at 8.1 s per stand per worker, the
smoke at 3.4; the machine's four fast and six slow cores make the rate vary by two). Peak memory per process below
400 MB.

**P2. One writer's own looks, right drawing, σ 0.01 (spread).**
- **Runs that cover three or more intervals of rule time** (E4L, E4W, E5L, E5W, E6, H6, B5L, T50L, T50W, T57L,
  T57W; "the long arms" below): the median of ln(k̂ / pace) lies within ±0.02 under every drawing, and the 10th-90th percentile band within
  ±0.12, except the sweep under T57W (lower 10th percentile, about −0.4: landing plateaus).
- **Within 25%** (KF, passing stands): 91-100% for every such arm and truth, except T57W under the sweep (77-89%) and
  H6 under the sweep (88-96%, cf).
- **Within 10%**: 80-100%, except T57W under the sweep (64-76%).
- **V1 at 25%: PINNED** for E4L, E4W, E5L, E5W, E6, B5L, T50L, T50W, T57L; H6 PINNED (cf); **T57W NOT PINNED**
  (firm). V1 at 10% as predtables lists (many cf).
- **KS (v2.1's grid)** within 25%: within 4 points of KF in every cell (its 19% steps cost little at 25%).
- **B5W and T50H** (0.44 and 0.625 intervals): **fewer than 50 passing stands under the tent and the sector**
  (planning: 0 of 400 each), so V1 is **UNDECIDABLE** (firm). Over every stand with a kept window, ignoring the
  checks: within 25% only 60-90% under the tent and the sector and 95-100% under the sweep. **The pace of a writer
  whose looks cover under one interval is not pinned even before the checks remove him.**

**P3. σ 0.03 (spread).** Within 25%: 82-100% for E4W, E5L, E5W, E6, H6 and T50W under every truth, T57W 68-97%;
within 10%: 40-75%. V1 at 25% PINNED for E6, and for E5L and E5W (cf); NOT PINNED for E4W, H6, T50W, T57W (cf
each); UNDECIDABLE for E4L, B5L, T50L, T57L (cf: the run may reach 50 passing tent writers) and for B5W, T50H
(firm). At 10%: NOT PINNED or UNDECIDABLE everywhere. Pass shares fall (tent 2-31%).

**P4. The pace depends on the drawing (E3; the direction follows from the equations, the sizes are predicted).**
V2 **drawing-dependent** for every decided arm at both blurs (firm; the sweep pairs alone settle it). Median
ln(k̂_wrong / k̂_right) at σ 0.01, every long arm:
- truth tent: sector +0.30 to +0.60 (the sector needs a pace 1.35-1.8 times faster), sweep −0.62 to −0.80;
- truth sector: tent −0.15 to +0.10 (median |.| 0.17-0.30, cf against the 25% line), sweep −0.85 to −1.02;
- truth sweep: tent +0.53 to +0.75, sector +0.68 to +0.88.
In words: **a writer's measured pace changes by a factor of about 1.4 to 2.7 with the drawing assumed**, against a
blur-driven spread of a few percent at a hundredth. **So the mapping cannot be measured without first choosing the
drawing.**
- **The pace under the drawing each writer's own fit names** (what "measure it" gives when the drawing is not
  chosen first): within 25% for 70-90% of passing writers under the tent truth, 95-100% under the sector, 72-92%
  under the sweep. V1n NOT PINNED for every decided arm (firm).

**P5. The dated answer (spread).**
- **One writer at a time, σ 0.01:** with the fitted pace (KS or KF) wrong 14-30% under the tent, 0-5% under the
  sector, 9-19% under the sweep; with the true pace (KN) 0-8%; route only (RT) 17-35%. **V3: "costs" at N 1 for every
  decided arm** (firm).
- **Groups of 10, 20 and 40, σ 0.01:** KS, KF and KN all 0-5% wrong; V3 "costs nothing" for KS and KF at N 20 and 40
  for every decided arm; at N 10, cf for E4L, T50L and T57L (tent, 3% in planning). PL at N 10 wrong 0-12% under the
  tent (cf against "costs nothing").
- **σ 0.03:** fitted pace wrong 40-80% under the tent at N 1 against KN's 0-35%; in groups, "costs" at N 10 and 20
  for most long arms, "costs nothing" at N 40 for E4W, E5W, E6, T50W (cf each).
- The arms with almost no passing stands (B5W, T50H, and the short arms at 0.03) are UNDECIDABLE.

**P6. Pooling (σ 0.01).**
- **A shared pace, right drawing (common):** the pooled pace within 10% of the shared pace in 95-100% of groups at
  N 10 and N 20 for every long arm; V4 at 10% and 25% **PINNED at N 10** for every arm but B5W and T50H (firm). At
  N 20 and N 40, PINNED, or UNDECIDABLE under the tent for E4L, E5L, B5L, T50L and T57L (cf): a block of slow shared
  pace leaves few tent writers who move enough to pass, so fewer than 15 groups may have three passing writers.
  B5W and T50H: UNDECIDABLE at every N (firm).
- **Under a wrong drawing the pooled pace stays off by the single-writer factors** (E5): median |ln(k_pool,wrong /
  k_pool,right)| 0.00-0.30 for tent-sector pairs, 0.4-1.1 for pairs with the sweep, at every N.
- **The pool's own spread:** the pooled pace within 25% of the group's geometric mean in 90-100% of groups; but each
  writer lies within 25% of the pooled pace only for 28-55% of writers under the sector and the sweep (E5: about
  32% from the equations), and 40-90% under the tent (the checks pass mostly the faster tent writers, which
  narrows their spread). **Pooling under the pool's spread measures the group's typical pace, not any writer's.**

**P7. Stand counts (V5).** With a shared pace, one writer pins it to 25% on most long arms (N 1), and 10 writers
pin it to 10%; the extrapolated K* from N 40 is under 20 passing writers for every long arm (cf where N 40 is
undecidable). With the pool's spread, each writer's own pace is pinned to 25% at N 1 on the long arms and to 10% on
about half of them; pooling then measures only the typical pace.

**P8. Item 39 (mechanical).**
- **Per calendar:** E4, E5, E6 and H6 "Md: measurable per drawing only" (H6 cf through its V1); B5 and T50 "not
  measurable" (the burst and Hamilton's armies under the per-writer framing; firm); T57 "MPd: pooled only and per
  drawing only" (firm: T57W misses the 25% line under the sweep and a shared pace pins both arms).
- **Overall: NOT SUPPORTED** (firm: no calendar can be M1 while every arm is drawing-dependent), with the reasons
  Md, MPd and "not" (the set of reasons is cf).

**Statements in words (scored by hand in RESULTS):**
- W1. Once a run covers three or more intervals of rule time, the look count and the spacing matter little to the
  pace: at σ 0.01, E4W, E5W, E6 and T50W (all five intervals; four, five, six and four looks) are within 5 points of
  one another at 25% under every truth. What matters is the rule time covered, which the framing sets (E2).
- W2. Runs covering under one interval of rule time (B5W, T50H) cannot be measured here: almost none of their
  writers pass the checks, so neither one writer nor a pool of them gives a pace; and even counting every writer
  with a kept window, the pace is within 25% for at most 90% under the tent and the sector.
- W3. The refined grid changes nothing that matters at 25%; at 10% it matters only where KS's 19% steps straddle the
  line.

## 3. Mechanical ranges (predtables89.py; committed with this file)

predtables89.py's docstring holds its rules: share ranges ± max(4 points, three combined binomial errors), median
ranges ± max(0.03, three robust errors), every verdict recomputed with rate89.py's own functions, and a coin flip
wherever a deciding stratum lies within two planning errors of its line. Its output lists:
- t1 206 ranges (per arm, population, blur, truth: KF within 10% and 25%, KF median, KS within 25%);
- t2 206 (median and median |.| of ln(k̂_wrong / k̂_right) per pair);
- t3 1,927 (the dated answer's wrong share per estimator, N and truth);
- t4 298 (pooled pace within 10% and 25% and median, per N);
- verdicts: V1 78 (27 coin flips), V1n 78 (26), V2 39 (2), V3 429 (372: groups of 10 in planning cannot settle a
  5-point line), V4 234 (100), and item 39's classes and overall reading.
score89.py, written while the run is in progress and before results89.json exists, will read predtables89.json and
§2's ranges and score results89.json, as #87's score87.py did.

## 4. What each outcome would mean for queue item 39 (fixed now, before the run)

Item 39 asks how the days between a writer's essays should become the time over which he moves. The three options
put to Will (#87 §7): **(a)** declare a rule for it now (and if so, which); **(b)** measure it from the real essays'
own pace once the first check on their direction has run; **(c)** leave every comparison between calendars and
between run lengths out of the planning until then. The head's pick is (b) with (c) until then; #87's recheck R3
says (b) is untested. This run tests (b) only, in the synthetic system. It cannot test (a) (a declared rule is a
choice, not a measurement) and it cannot say which framing is true (E2).

The mechanical reading (rate89.py, item39(), σ 0.01, the bar W-032 set) and what each outcome means:

| outcome over the four real calendars (H6, B5, T50, T57) | what it means for the options |
|---|---|
| **SUPPORTED**: every real calendar M1 (each arm, both framings, pinned to 25% from one writer's looks under every drawing, and the pace the same whichever drawing is assumed) | (b) is workable as worded in the synthetic system: a writer's own looks measure the rule time his run covered, well enough to place the run before the drawing is chosen. The pick stands, with the measured precision stated beside it. (c) is needed only until the measurement is made. |
| **PARTLY**: M1 for some real calendars | (b) is workable for the calendars named and for no others; for the rest the pick needs (a) or (c). The head should say which runs it covers. |
| **NOT SUPPORTED (Md)**: pinned, but the pace differs by drawing | (b) gives one mapping per drawing, so it cannot be measured before the drawing is chosen, and the dated reading already fits it per drawing (v2.1), so measuring adds nothing to the reading. After the direction check the drawing is still unknown (that check does not choose it); only the dated reading itself names one. For planning, every calendar comparison would have to be made three times, once per drawing, or after the dated reading, which is the thing being planned. (b) as worded is not available; the pick falls to (c), or to (b) reworded "measure it per drawing and plan each drawing's comparison separately". |
| **NOT SUPPORTED (MP)**: only pooling a shared pace pins it | (b) works only if writers share one pace, which the records do not assume and nothing has tested. The pick falls to (c), or to (b) with a new restriction that would have to be put to Will in plain words ("may we assume every writer moves at the same pace?"). |
| **NOT SUPPORTED (MPd)**: only pooling a shared pace pins it, and the pooled pace too differs by drawing | Both of the last two rows at once: a shared pace would have to be assumed and the drawing chosen first. (b) as worded is not available. |
| **NOT SUPPORTED (not)**: neither one writer's looks nor pooling pins it | (b) is not available from these essays; the pick is (c), or (a) if planning must go ahead, with its arbitrariness stated. |

Two readings beside the mechanical one, also fixed now:
- **If V3 says "costs nothing"** for the governing estimator on most arms: the dated answer does not need the
  mapping (E7), and the whole of item 39 is about planning, not about the reading. If it "costs": knowing the
  pace would sharpen the dated answer, but only if it were known; a declared rule would not know it per writer.
- **Whatever the outcome, (b) cannot tell the framings apart** (E2). If (b) works, it replaces the framing
  question by a measured rule time per run; it does not answer which framing is right.

## 5. Not run (declared now)

- **A third reading of days: one fixed rate for every writer** (the stand-in's last column in §1.2: T57's six months
  would be 27 intervals, Hamilton's four days on armies 0.6). Not an arm; what a run at 27 intervals would show was
  not computed.
- **Telling the framings apart across runs** (E2): whether measured paces per day line up with essay counts, with
  runs or with days. That needs several calendars in one population of writers who share a clock; not built.
- **Settlers, stoppers, drifters and every other kind of #78**: only honest movers are made. Whether a settler's
  fitted pace is wrong in a way that hides it is not asked here.
- The other band runs of #87 (3 : 8 : 21, 3 : 11 : 1 : 6 : 1, the executive clause, Madison on Article I §8,
  treaties), Madison's run kept whole (#82's M6), other pools, the rounding blur, other check blurs, settle rates,
  the drop, groups below N 10, mixed calendars within a group.
- A declared rule's cost (option (a)): fixing the pace for every writer is #43 v2's "rate assumed known, wrongly"
  arm (about 20% per-cell error at a hundredth with paces between half and double, from one window or five, against
  8-21% with each writer's own pace fitted); not rerun.
- Any real text. `python -m pytest package/tests` (no package file is touched).
