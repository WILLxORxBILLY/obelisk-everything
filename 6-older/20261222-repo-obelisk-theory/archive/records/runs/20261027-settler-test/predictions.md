# Predictions: a settler test per stand (tracker #76)

```text
tracker: #76   owner: quintus-prime   reviewer: starscream (as the issue names; never the owner)
written: 2026-10-27, BEFORE the run (settler76.py run). The head commits this file and settler76.py before the run;
  the run prints HEAD, this file's sha256 and the commit that last touched it.
script: settler76.py, git blob 640c9795fb42… at the time of writing (thresholds frozen inside it)
what was computed before writing this (disclosed; none of it on the run's stands or noise):
  - calibration, keys cal76, stands 200000-201999, honest movers only (calib-output.txt, calib76.json): the two
    thresholds below. Calibration ran on the file before the thresholds were pasted in (blob 15d0e07d…; the
    only later edit to settler76.py is the two threshold lines).
  - planning, keys plan76, stands 100000-100599, every kind, blurred (plan-output.txt, plan76.json), with the
    frozen thresholds; populations by resampling those 600 stands with replacement (200 batches per cell).
  - design probe, keys plan76, stands 100000-100159, noise-free and blurred (design_probe76.py,
    design-probe-output.txt).
  - a smoke test on six planning stands (100000-100005), which led to one design change: the rule's pace grid
    is refined 8-fold for (a) and (c) (§1.2). The gain was small (mostly under 1 sc^2).
  - a wiring test of the run path on keys smoke76, stands 300000-300079. I looked only at the exit status, the
    self-test, stage and gate lines (gate 2b agreed on 150 of 150 cells; gates 1 and 2 differ, as they must on
    other stands), and the wall time (0.28 s per stand with 4 workers).
  - #74's RESULTS.md, review.md and results74.json, which are the run's populations' known numbers (§3).
nothing below is adopted; all of it is about the declared synthetic system (W-030), not real writers.
```

## 1. The design, frozen (also in settler76.py's docstring)

### 1.1 Stands, kinds, populations

- **Stands.** #74's exactly: pilot64's default pool on keys "rm64", stands 0-3999 (block A = 0-1999, #64's;
  block B = 2000-3999). Four dated looks, three windows, blur 0.01 in (height, departure), azimuth exact.
  Every world is built by `mixed74.stand_job`, unchanged, on the same keys.
- **Decision.** `pilot64.decide_batch` unchanged: sign test, zone, then W, M, G1, G2 stand by stand at check blur
  sc = 1.25 × 0.01; at least 3 stands must pass; the pooled timed answer governs, the route-only answer beside it.
- **Kinds.** #74's five, plus settlers aimed at *another* drawing's path, built from the same worlds (no new
  generation). Under truth X, with Y one of the three drawings:
  - *chord_to_Y*: the straight settle (0.6 per look) toward the point of Y's path at the writer's own departure
    d* (#74's chord_truth|Y). Y = X is #74's chord_truth; Y ≠ X is new as a kind.
  - *route_to_Y*: the rule's motion under Y at the writer's pace, held at that point (#74's route_truth|Y). A
    writer not held within the four looks is an honest mover under Y.
  - *chord_random*, *route_random*, *decel*: as #74.
- **Fractions and N.** 0, 25, 50, 75, 100% of N slots, N = 20 and 40, slots as #74 (`mixed74.slots`). Fraction 0
  is the pure-mover population.

### 1.2 The three fits (the misfit measure)

All three use v2.1's form. Each window starts at the observed look, taken as exact and projected onto the
domain as v2.1 does. The fit predicts the next look. The **misfit** is the summed squared 3-D distance between
each next look and its prediction, over the stand's kept windows (v2.1's `keep_window` at sc), in units of
sc². The looks share one azimuth exactly, so this is the distance in the (axis distance, height) half-plane.
- **(a) the rule.** S_a = min over drawings X and paces k of the misfit of the rule's place from look w after
  k × 0.25 law units. Free: k, 1 continuous, and X, a choice of 3. The pace grid is v2.1's 2^(i/4) refined
  8-fold to 2^(i/32), over the same range 1/64-32. This is a declared deviation. The settle's parameters are
  fitted exactly, so the rule should not lose to it through a coarse pace grid. On every stand the script
  asserts that the misfit on v2.1's own grid equals pilot64's `best`, and that S_a is at most that.
- **(b) the straight settle.** next look = H + q (this look − H). This is a straight settle toward a fixed target
  H that keeps the share q of the remaining way each look. Free: H (2: axis distance and height; the azimuth is
  the look's own) and q ∈ [0, 1] (1), so **3 continuous parameters** against the rule's 1. The start is the
  observed look, as in (a), so no start parameter is fitted. The brief's "start" is the look itself. The
  **fitting method** is exact least squares. For fixed q, (1 − q) H is the mean of (next − q · this). Then
  q* = ⟨dv, du⟩ / |du|², from the looks and next looks less their means, clipped to [0, 1]. q = 1 is the
  constant-speed straight drift. With one kept window the settle fits exactly.
- **(c) the stopped rule.** This is the rule's place from look w after k × 0.25, except that the writer stops for
  good where his departure first reaches d_s. If look w is already at or below d_s, the prediction is look w.
  If the path reaches d_s sooner, the prediction is that point. Free: k (the fine grid), d_s and X, so
  **2 continuous parameters** and a choice of 3. d_s runs over a grid of step 0.005. The grid starts at the
  largest departure of a kept window's start, rounded up, and goes down to max(0, the smallest look departure
  − 0.05). "Never stops" is included.

### 1.3 The settler-like test (margin and correction)

Δ_b = (S_a − S_b)/sc² and Δ_c = (S_a − S_c)/sc² measure how much the settle beats the rule. A stand is
**settler-like** iff **Δ_b > τ_b = 16.769** or **Δ_c > τ_c = 3.8206**. The margins are τ_b and τ_c.

**The correction for the extra degrees of freedom is a null calibration on honest movers, with no penalty
formula.** On 2,000 calibration stands (keys cal76, never the run's), each threshold is the smallest value
exceeded by at most 2.5% of the honest movers that pass v2.1's checks on their own. It is taken under the
drawing where that value is largest. Both came from the sector:
- τ_b: tent 11.51, sector 16.77, sweep 15.19.
- τ_c: tent 2.39, sector 3.82, sweep 2.13.

The union of the two is at most 5% under every drawing on the calibration stands. It came out 1.3 / 5.0 / 2.6%
(calib-output.txt). The test needs no knowledge of the truth. It is applied to every stand that passes v2.1's
checks on its own. Stands with fewer than three kept windows are included and also counted apart.

### 1.4 Group-level rules

- **R_set (the count beside the pooled answer).** A named batch is flagged iff P(Binomial(K, 0.05) ≥ s) ≤ 0.01,
  where K is its decided stands and s the settler-like ones among them. 0.05 is the false-settler rate the
  calibration is built to bound.
- **Separation per (N, kind, fraction).** As #74: under **each** truth, pure movers are flagged in at most 5%
  of named batches, and the mixed population in at least 80% with at least 10 named.
- **Kind and overall verdicts.** A kind is *separated at N* iff R_set separates it at 50%, 75% **and** 100%.
  "The count separates mixed groups from honest ones" holds only if **every** kind (nine) is separated at
  **both** N.
- **Self-tests** (printed; the run stops if any misbehaves): #74's seven separation tables. Fit checks: an
  exact settle fits (b) with q = 0.6; a constant-speed line fits with q = 1; an accelerating curve does not fit;
  one kept window fits exactly. And adversarial verdict tables, which must come out as follows:
  - "Chord settlers all separated, every route settler and drifter missed" gives *no*.
  - "Every kind separated at N 40 only" gives *no*.
  - "Yes at 75-100% only" gives a kind not separated.
- **Drop (reported, not adopted).** In each named batch, the settler-like stands are removed from the decided
  ones. If fewer than 3 remain there is no answer. Otherwise the pooled timed answer of the rest is read with
  the same tie key. Reported: the error among answered batches, the no-answer share, and the batches the drop
  fixed and those it broke.
- **Also reported:** R_p (#74's pooled disagreement), and the share of wrong named batches flagged by R_set, R_p
  or either.

### 1.5 Gates, order, budget, stops

- **Gate 1.** Block A at fraction 0 reproduces #64's rows (as #74).
- **Gate 2.** With both blocks, all 150 of #74's population cells (results74.json "main") reproduce exactly
  through `mixed74.tally`.
- **Gate 2b.** This file's tally agrees with `mixed74.tally` on every #74 cell.
- **Gate 3.** On every stand and world: the copied rule fit equals pilot64's `best`, and
  S_c ≤ S_a ≤ S_a on v2.1's grid.

A gate failure means nothing is interpreted. A failed assertion stops the run.

**Order and budget.** Block A, then block B. One job per stand builds every world and fits (a), (b) and (c) on
all of them, so no kind or fit can survive a cut that another does not. The single process owns a wall cap of
40 minutes from its start, which stops dispatch. Workers: 4.

**What a cut does.**
- A cut in block A: INCOMPLETE, and no rate is computed.
- A cut in block B: block B is dropped whole, gate 2 is unavailable, and every table uses block A.
- The thresholds come from the calibration, which is done and frozen. The run never re-fits them. So a cut can
  shrink the evidence but cannot change the rule.

## 2. What follows from the construction (not findings)

- **E1.** S_c ≤ S_a on every stand, since the stopped rule contains the rule, and so Δ_c ≥ 0. Only the margin
  τ_c carries information.
- **E2.** The chord settlers and the slowing drifters (decel is a straight settle with q = 0.6 toward
  P0 − 0.15·(1,1)/√2) are exact members of the settle family: noise-free S_b = 0. Their catch rate measures
  how far the rule's own motion is from a straight settle at this blur, not any cleverness of the test.
  **Reworded estimand:** the catch rate is *the share of passing settlers whose looks no rule path can
  imitate within the blur*. The design probe shows the limit. Honest movers' noise-free paths lie within a
  median of 0.4-1.9 sc² of the settle family. The noise-free rule misfit of passing chord settlers has a median
  of 15.5 sc² for tent targets, 4.4 for sector targets, 6.4 for sweep targets, 12.3 off every path, and 4.6
  for decel. At four looks and blur 0.01, a settle aimed along the sector's or the sweep's path is close to
  something the rule can do.
- **E3.** A route settler held from look 0 does not move and fails M. One never held within the four looks is an
  honest mover under Y: noise-free S_c = S_a = 0 with X = Y, so his "catch" is the movers' false rate by
  construction. A route settler held at look 1, 2 or 3 is fitted exactly by (c), with noise-free S_c = 0. The
  route kinds' catch is therefore bounded by the share held at looks 1-3, and it is reported both overall and
  among the held.
- **E4.** At 100%, chord_to_Y, chord_random, route_random and decel batches contain no movers and are the same
  under every truth. R_set's flag share is then one number, and the separation verdict at 100% is decided by it
  alone.
- **E5.** The false-settler rate on honest movers is bounded by design on the calibration stands: at most 5%
  under every drawing, and exactly 5.0% under the sector. On the run's stands it is an out-of-sample check.
  Because the thresholds sit at sample quantiles, the sector's rate is expected near 5%, not below it.
- **E6.** Pass rates per kind, and the dated error before any drop for #74's five kinds, are #74's numbers, which
  gate 2 reproduces. The error before drop for the new wrong-path chord kinds was measured by #74's reviewer
  probe on the same stands (§4.4 there). These are known, not predicted.

## 3. Predictions

Ranges are stated before the run, and a value outside its range is a miss. An entry marked **(coin flip)** is
one where planning sits within 10 points of the 80% line. Those are counted, but a miss there says little.

**P1. Gates.** Gates 1, 2, 2b and 3 all pass. Both blocks complete.

**P2. False-settler rate on honest movers** (stands passing on their own, 4,000 per drawing): tent 0.5-3.0%,
sector 3.5-7.5%, sweep 1.5-4.0%. Planning: 1.1 / 6.0 / 2.6%. Calibration: 1.3 / 5.0 / 2.6%.

**P3. Catch rate among passing stands** (planning in brackets):

| world | settler-like among passing | among those held at looks 1-3 |
|---|---|---|
| chord toward the tent's path | 78-90% (84.5) | — |
| chord toward the sector's path | 40-56% (48.2) | — |
| chord toward the sweep's path | 50-65% (57.3) | — |
| route, held on the tent's path | 80-93% (87.1) | 88-100% (94.9) |
| route, held on the sector's path | 38-54% (45.6) | 78-92% (85.9) |
| route, held on the sweep's path | 68-80% (74.2) | 88-97% (93.1) |
| chord toward a random place off every path | 68-82% (75.1) | — |
| slowing drifter (decel) | 78-95% (88.3, from 77 stands) | — |

Arm (c), the stopped rule, catches more chord settlers than arm (b), the straight settle, for every chord
world. Planning: 323 against 234, 175 against 66, and 217 against 77. The stopped rule's slowing mimics the
settle's slowing better than the rule mimics either.

**P4. In populations, at N = 20 and 40.**
- **Movers.** The settler-like share among decided movers in named fraction-0 batches is within 1.5 points of
  P2's per-stand rate under each truth and N.
- **Settlers.** Each kind's share among its decided stands, pooled over fractions 25-100%, is within 3 points
  of its per-stand rate in P3. For route_random the reference is the average over its drawn worlds.
- **N.** N changes only which batches are named, not the test.

**P5. R_set on pure movers.** It flags at most 3% of named fraction-0 batches under each truth and N.
Planning: at most 0.5%.

**P6. Separation by R_set** (yes / no per fraction 50 / 75 / 100%; the kind verdict needs all three):

| kind | N 20: 50 / 75 / 100 → kind | N 40: 50 / 75 / 100 → kind |
|---|---|---|
| chord_to_tent | yes / yes / yes → **yes** | yes / yes / yes → **yes** |
| chord_to_sector | no / no (coin flip) / yes → **no** | no (coin flip) / yes / yes → **no** (coin flip) |
| chord_to_sweep | no / yes (coin flip) / yes → **no** | yes (coin flip) / yes / yes → **yes** |
| route_to_tent | no / yes (coin flip) / yes → **no** | yes (coin flip) / yes / yes → **yes** |
| route_to_sector | no / no / no (coin flip) → **no** | no / yes (coin flip) / yes → **no** |
| route_to_sweep | yes / yes / yes → **yes** | yes / yes / yes → **yes** |
| chord_random | yes (coin flip) / yes / yes → **coin flip** | yes / yes / yes → **yes** |
| route_random | no / yes (coin flip) / yes → **no** | yes (coin flip) / yes / yes → **yes** |
| decel | no / no / yes → **no** | no / no / yes → **no** |

At 25%, separation is "no" for every kind at both N. The only coin flip is chord_to_tent at N 40, where
planning's lowest truth is at 70.5%.

**P7. Overall claim: no.** These entries are firm, because planning puts the 50% cell far below 80% in each:
route_to_sector and decel are not separated at either N, and chord_to_sector is not separated at N 20. The
prediction is missed if any of these is separated.

**P8. The drop, among answered batches (timed error %, N 20).** Planning is in brackets; the error before the
drop is #74's or the reviewer's known value (E6).

| truth | kind, fraction | before | after the drop |
|---|---|---|---|
| tent | chord_to_tent 25% / 50% / 75% | 15 / 41 / 72 | ≤ 8 / 3-22 / 20-50 (2.7 / 11.4 / 34.6) |
| tent | route_to_tent, every fraction | 17-76 | ≤ 5 (0), with no answer in ≥ 85% of named batches at 100% (95.5) |
| tent | chord_to_sector 25% / 50% | 58 / 94 | 20-50 / 60-90 (34.4 / 75.6) |
| tent | chord_to_sweep 25% | not run in #74 | 22-50 (35.6) |
| tent | route_to_sweep 25% | not run in #74 | 25-55 (39.5) |
| tent | chord_random 25% / 50% | 27 / 58 | 2-16 / 13-37 (8.0 / 25.1) |
| tent | route_random 25% | 56 | 8-30 (18.0) |
| sector | chord_to_tent 75% | not run in #74 | 4-22 (11.9) |
| sweep | chord_to_sector 75% | 94 | 55-85 (69.5) |

- **Pure movers (fraction 0).** Error after the drop at most 1.5% and no answer at most 1.5%, under every truth
  and N.
- **Batches broken by the drop.** At fractions at most 50%, the drop turns a right answer wrong in at most 3% of
  named batches in every cell.
- **In plain words.** The drop removes most of the error caused by settlers the test catches well: those on the
  tent's path, those stopping on any path, and the random kinds. It leaves most of the error caused by straight
  settlers aimed along the sector's or the sweep's path.

**P9. Coverage of wrong answers** (N 20, tent true). These are inferred from planning's flag share among all
named batches; planning did not split by right and wrong. R_set flags at least 80% of the wrong named
batches for:
- chord_to_tent at 50% and above;
- route_to_tent at 75% and above;
- route_to_sweep at 50% and above.

For chord_to_sector at 25% it flags at most 40%.

**P10. Runtime.** Both blocks complete. Process wall time is 15-30 minutes (planning: 0.285 s per stand with 4
workers, but the machine is shared).

## 4. What the outcomes would mean (fixed now)

- **If P2 holds and P6/P7 come out as predicted.** The count the head's pick promises exists. It is a test of
  "fits a settle better than our rule by more than honest movers ever do, at 5%". Beside the pooled answer it
  warns reliably about mixtures of settlers on the tent's path, of writers stopping along the sweep's path, and
  (at N = 40) of random-direction settlers. It does not warn about straight settlers along the sector's or the
  sweep's path, or about slowing drifters, until they are the whole group. That is because at four looks and
  this blur such settles are close to something the rule can do (E2). The pick could then promise the count
  only together with a plain statement of which settlers it cannot see.
- **If P2 misses high** (the sector's false rate is above 7.5% on the run's stands): the calibration did not
  carry over, and the thresholds would need a larger calibration set before any use.
- **If any of chord_to_sector, route_to_sector or decel is separated:** the test is stronger than planning
  showed for that kind.
- **If a gate fails:** nothing is interpreted.
- **Whatever happens,** this is the declared synthetic system at one blur, one pool, four looks and one settle
  rate (0.6). It says what the test does with such writers, not whether real writers settle. The settle kinds,
  the targets and the drift are our declarations.
