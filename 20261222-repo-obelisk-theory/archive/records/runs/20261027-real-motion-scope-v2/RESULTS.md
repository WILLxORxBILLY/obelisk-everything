# Results: population pilot for the real-motion scope, revision 2 (tracker #64)

```text
tracker: #64   owner: quintus-prime   reviewer: starscream (review.md, d10f7e1: pass with changes, 8 findings)
committed before the run: d55f6e8 (SCOPE-V2.md, predictions.md sha256 b1cbe1e3..., pilot64.py blob e63ac53f...,
  brief.md, plan files, dev/); the run printed HEAD d55f6e8, the predictions' sha256 and that commit
  (2026-10-27T17:01:23-05:00) as the last to touch predictions.md
run: 2026-10-27 17:01:43 to 17:19:26 -0500, /usr/bin/python3 3.9.6, 4 workers, an empty working directory,
  sector cache git hash-object 5ec09901ab51...; outcome COMPLETE (no stage cut; no draws cut)
after the run (not committed before it; marked post-hoc where used): falsepass64.py (the restated checks'
  false-pass rates, noise only), posthoc64.py (tables from results.json; the share of stands (b) excludes)
commits: first version and post-run files at c2e982e (by the head); review d10f7e1; reviewer's probes 4d41723
this version: the review's F1-F8 applied with no rerun; every change is marked [F<n>]. On F1 the head decided
  that the batch-level check family may NOT govern without a mixed-batch criterion; the stand-by-stand family
  governs (SCOPE-V2 v2.1 §3.6). Uncommitted when written.
  [status correction 2026-10-29, tracker #104: this revision and SCOPE-V2 v2.1 are committed at c386fd6; recheck at 6e12120; both on main.]
status: synthetic pilot. Nothing is adopted. The drawing rule stays unselected (tracker #8).
```

## 1. In plain words

**The question.** #49 showed that adding up the evidence of many independent stands can pick the drawing
where many looks at one stand cannot. It works only if the blur is independent from stand to stand and the
stands do not sit mostly low near the surface. #55 showed that a writer settling on a target of his own gets
past every check on one stand. This pilot asked: if the real test watches **many lone stands, each through a
few dated looks, and adds up their evidence**, which designs give a trustworthy answer in our made-up worlds,
once every condition the scope requires is checked first?

**What it found, in the declared synthetic system only.**
- **[F1] Each stand must show the rule's motion on its own.** Two ways of applying the motion and drift checks
  were compared: to the batch as a whole (PB), or stand by stand (PS).
  - The rule fixed before the run chose PB. That rule tested pure batches of drifters only.
  - The reviewer's mixed batches show why that was not enough. With one true mover among 19 constant-speed
    drifters, PB let the batch be named and the drifters picked the drawing: one sweep mover with 19 inward
    drifters was named in 150 of 200 batches and wrong in 114.
  - Checked stand by stand, no batch with two or fewer movers out of 20 was named.
  - The head therefore decided that **the stand-by-stand checks govern**. Everything below about what counts
    uses them.
- **At a hundredth of blur, with four dated looks per stand (three steps), adding up stands works.** The right
  drawing was named in at least 89% of batches under each truth (named: a drawing answered; at 10 stands with the tent in force the 200 repeats were 171 right, 7 wrong and 22 with no answer), and wrong in at most 3.9% of them.
  [F3] The worst case is 7 of 178, default pool, 10 stands, tent in force.
  - Default pool: this holds from **10 stands**.
  - Pools rich in stands near the surface or the floor: it holds only at **40 stands**.
  - Altogether 5 of the 24 eligible designs counted. Under the batch-level checks 8 would have, including the
    default pool at 5 stands, where the tent was named in 321 of 400 batches, one batch above the floor of
    320.
- **At three hundredths with four looks per stand, nothing counted under the governing checks.**
  [F2, F3] At the frozen check blur (×1.25) the tent's batches were rarely named (default pool: 5/400, 9/200,
  3/100 and 10/50). Where they were named, about half were wrong.
  - At the true blur (×1.0) more tent batches are named, but they are still wrong about half the time (40 of
    50 named at 40 stands, 17 wrong, 14 of them as the sweep). The stand-by-stand check passes the tent's
    stands that the noise makes look curved, and those read as the sweep (an explanation, not measured).
  - Under the batch-level checks, by contrast, the ×1.0 rows do count at three hundredths (default pool at 20
    and 40 stands; surface-rich at 40).
  - So "nothing counts at three hundredths" under the batch-level checks came from the ×1.25 margin. Under
    the governing checks it comes from which tent stands the check lets through. The earlier sentence "this
    is #43's asymmetry, and pooling does not remove it" is withdrawn as worded.
  - W-032 allows three hundredths only "with five looks in a row". Four looks are outside Will's words, so
    this run shows a cost, not a proposal.
- **One step per stand cannot be trusted, whatever the error.** Straight drifts were then named a drawing in
  nearly every batch: a reader drifting mostly downward was read as the sweep in 49 of 50 batches of 40
  stands. At three hundredths the pooled one-step answer also leans against the tent even in the default
  pool: 9 of 50 tent batches of 40 stands were named wrongly, 8 of them as the sweep.
- **The guards hold against pure batches of the adversaries they were built for.** Stationary stands and
  constant-speed straight drifts were never named, in either family, with four looks per stand. [F7] That is
  8 sets of the same 2,000 stands (four adversaries, two blurs) regrouped into batches of each size, not
  thousands of independent batches.
  - The slowing straight drift (#43's row 12) was not caught. It was named in 46 of 50 batches of 40 stands
    stand by stand, and in all 50 batch-wide.
- **The restated checks keep their promised false-pass rate.** #43's motion and drift checks, used on a
  reader's height-and-departure blur, pass stationary or straight-line stands 4.2% and 4.7% of the time
  instead of 1%. Restated in height and departure they pass 1.0% and 1.0% (Section 7).
  - [F5] The restated form assumes height and departure errors are uncorrelated with equal blur. A real
    reader will need a form that uses the measured correlation.
- **The own-target symptom has a base rate even when every stand moves by the rule.** Under the governing
  checks with four looks, 4-6% of decided stands at a hundredth and about 10% at three hundredths answer
  differently by timing and by route alone. A real count means something only well above that.
- **The lean of low stands is real at both blurs.** In the floor-rich pool at three hundredths with one step,
  leaving the low stands in raised the tent's error from 51% to 63% (20 stands). The extra errors went to the
  sector and the sweep. Excluding them costs about 59% of stands in that pool.

## 2. The gate (P0): held

| control | measured | reference | within 6 points? |
|---|---:|---:|---|
| #29's blur, one window, timed, 0.01 | 20.9% | 20.9% (#43 v2, mixed paces) | yes |
| #29's blur, one window, route, 0.01 | 21.1% | 20.7% | yes |
| #29's blur, one window, timed, 0.03 | 44.2% | 42.0% | yes |
| #29's blur, one window, route, 0.03 | 45.1% | 42.6% | yes |
| reader blur, one window, route, 0.01 | 32.2% | 31.0% (#52 probe A) | yes |

The counting rule passed its seven adversarial score tables before any scoring (printed by the run). The
reviewer reproduced 56 tallies from the committed script, identical dict for dict.

## 3. What counts, and which check family governs

**The counting rule** (predictions.md §0; SCOPE-V2 §5.3): four looks per stand, Gaussian blur, check σ ×1.25,
every condition on. A setting counts if, **under each truth**, a drawing is named in at least 80% of
batches, the timed answer is wrong in at most 5% of them, and the 95% upper bound on that rate is at most 15%.

| pool | σ | PS (stand by stand; **governs**) counts at N = | PB (batch-level) counts at N = |
|---|---|---|---|
| D (default) | 0.01 | **10, 20, 40** | 5, 10, 20, 40 |
| D | 0.03 | none | none |
| SURF (surface-rich) | 0.01 | **40** | 20, 40 |
| SURF | 0.03 | none | none |
| FLOOR (floor-rich) | 0.01 | **40** | 20, 40 |
| FLOOR | 0.03 | none | none |
| **total of 24** | | **5** | 8 |

**[F1] Which family governs.**
- **The rule as fixed chose PB.** Under PB no pure batch of stationary stands or constant-speed drifters was
  named (worst share 0.0, limit 5%), and PB counted in 8 settings against PS's 5.
- **The rule was incomplete.** It tested pure adversary batches only, and "counts in more settings" favours
  the more permissive family.
- **The review's mixed batches** (`review-probe-mixed64.py`; D pool, 0.01, four looks per stand, N = 20; a
  reviewer probe, not committed before it ran), batches named out of 200:

  | true movers + drifters | PB named (wrong) | PS named |
  |---|---|---|
  | 1 tent + 19 drifting mostly downward | 21 (21, all as the sweep) | 0 |
  | 1 sweep + 19 drifting mostly inward | 150 (114) | 0 |
  | 2 sweep + 18 drifting down and in | 188 (47) | 0 |
  | 4 sweep + 16 drifting mostly inward | 200 (38) | 200 (1) |

- **The head's decision:** PB may not govern without a mixed-batch criterion. So the stand-by-stand family
  governs, and every stand must pass the motion and drift checks on its own before its score enters the sum.
  A mixed-batch criterion is added to the choice rule for any future revision (SCOPE-V2 §3.6). It was checked
  after the fact on the reviewer's probe only: PS meets it, PB does not.

**The governing family's figures** (PS, four looks per stand, ×1.25; named/batches and the timed error among
named, per truth tent · sector · sweep; route-only error in brackets for some rows; not every differing row carries one, see results.json for all):

| pool σ | N = 5 | N = 10 | N = 20 | N = 40 |
|---|---|---|---|---|
| D 0.01 | 213/400 9.4 (15.0) · 274/400 0 · 400/400 0.2 (1.2) | **178/200 3.9 (7.9) · 194/200 0 · 200/200 0** | **99/100 1.0 (2.0) · 100/100 0 · 100/100 0** | **50/50 ×3, all 0** |
| SURF 0.01 | 134/400 31.3 · 68/400 0 · 250/400 1.6 (4.8) | 166/200 22.9 · 109/200 0 · 198/200 3.5 | 94/100 11.7 · 70/100 0 · 100/100 1.0 | **50/50 0 (2.0) · 50/50 0 · 50/50 0** |
| FLOOR 0.01 | 54/400 1.9 · 75/400 0 · 262/400 3.1 | 80/200 6.2 · 104/200 0 · 191/200 0.5 | 54/100 3.7 · 70/100 0 · 99/100 1.0 | **48/50 0 · 49/50 0 · 50/50 0** |
| D 0.03 | 5/400 40 · 26/400 3.8 · 356/400 9.8 (19.7) | 9/200 56 · 42/200 2.4 · 200/200 4.0 (12.0) | 3/100 33 · 26/100 0 · 100/100 0 (4.0) | 10/50 50 · 35/50 0 · 50/50 0 |
| SURF 0.03 | 2/400 · 5/400 · 57/400 7.0 (26.3) | 4/200 · 7/200 · 134/200 11.2 | 0/100 · 1/100 · 89/100 4.5 (22.5) | 3/50 67 · 10/50 0 · 50/50 2.0 (16.0) |
| FLOOR 0.03 | 1/400 · 3/400 · 110/400 15.5 | 2/200 · 5/200 · 144/200 11.8 | 0/100 · 1/100 · 88/100 3.4 | 0/50 · 7/50 0 · 50/50 2.0 |

Bold marks the 5 settings that count. Unnamed batches under PS were stopped mostly because fewer than k_min(N)
stands passed on their own: for D at 0.03 and N = 5, 366 of the tent's 395 unnamed batches. Every other row is
in `posthoc-output.txt` §1 and `run-output.txt`.

**[F2] The true-σ (×1.0) rows beside the frozen ×1.25 rows, four looks per stand.**
- **PS at ×1.0 counts in the same 5 settings** (plus none at 0.03). At 0.03 the tent is named more often but
  is wrong about half the time:
  - default pool: 41/400 (24 wrong), 63/200 (38), 38/100 (21), 40/50 (17);
  - of the 17 wrong at 40 stands, 14 were named the sweep.
- **PB at ×1.0 counts at 0.03** in the default pool at N = 20 (tent 82/100, 1 wrong) and N = 40 (50/50 under
  every truth, 0 wrong), and in the surface-rich pool at N = 40. Its constant-speed adversaries are named in
  at most 1 of 200 batches (0.5%).
- **The multiplier's cost, per stand.**
  - Under PB the batch-level drift check names a batch, for many stands, only if the stands' mean
    noncentrality exceeds **4(f² − 1)**: 2.25 at f = 1.25 and 0.84 at 1.1. This is a fixed cost per stand, and
    it **does not shrink as stands are added**. The tent's mean at 0.03 is 2.77 (median 0.67; review.md F2).
  - Under PS the multiplier raises each stand's own threshold (13.28 to 20.75 at f = 1.25), and the stands
    that pass are selected by their noise.
- **What follows.** How well S1 knows σ_look's upper bound decides whether the tent can be named at 0.03 at all
  (SCOPE-V2 §9).

**[F3] The batch-level tent counts at 0.03**, per denominator (default pool, ×1.25): 25/400, 17/200, 13/100
and 3/50, that is 6-13% of batches. The earlier "3-25 of 400" mixed denominators.

**One step per stand** (not eligible by rule C1). For example, PS at 0.01, default pool: N = 10 named 200/199/200
of 200 (tent 3.0% wrong), and N = 20 and 40 were all right. At 0.03, default pool, N = 40, PB: tent 18% wrong (8
of 9 to the sweep), sector 0%, sweep 2%. With 5 stands and one step, a drawing is never named, as R1 says.

## 4. Adversaries (default-pool stands, Gaussian blur, the same noise as the true worlds)

Batches naming a drawing / batches, PS ; PB, at ×1.25:

| adversary | looks per stand | σ | N = 5 | 10 | 20 | 40 |
|---|---|---|---|---|---|---|
| stationary | 2 or 4 | 0.01, 0.03 | 0 ; 0 | 0 ; 0 | 0 ; 0 | 0 ; 0 |
| straight drifts at constant speed (three) | 4 | 0.01, 0.03 | 0 ; 0 | 0 ; 0 | 0 ; 0 | 0 ; 0 |
| drift mostly downward | 2 | 0.01 | 0 ; 0 | 118 ; 119/200 | 99 ; 100/100 | 50 ; 50/50 (PB: 49 named the sweep) |
| drift mostly inward | 2 | 0.01 | 0 ; 0 | 43 ; 51/200 | 89 ; 99/100 | 50 ; 50/50 (PB: all the sector) |
| drift down and in | 2 | 0.01 | 0 ; 0 | 64 ; 67/200 | 96 ; 100/100 | 50 ; 50/50 |
| slowing straight drift (row 12) | 4 | 0.01 | 51 ; 274/400 | 76 ; 193/200 | 45 ; 100/100 | 46 ; 50/50 |
| slowing straight drift | 4 | 0.03 | 0 ; 0 | 0 ; 0 | 0 ; 0 | 0 ; 0 |

- **[F7] What the pure-batch table rests on.** Each adversary and blur uses the same 2,000 stands, regrouped
  into 400, 200, 100 and 50 nested batches. The "never named" rows are therefore 8 sets of the same 2,000
  stands (four adversaries, two blurs) in each family. They are not thousands of independent batches.
- **[F3] At the true σ (×1.0)**, four looks per stand, constant-speed drifts were named in at most 1 batch at
  any N: at most 1 of 200 (0.5%). Stationary stands were never named.
- At three hundredths the one-step drifts were named in at most 2 of 50 batches, because the sign test then
  sees too few moved windows.
- The slowing drift under PB was named mostly the sector (at N = 40: tent 11, sector 39). This direction
  carries no information about any drawing.
- **[F1] Mixed batches of true movers and drifters:** see Section 3. Under PS no batch was named with two or
  fewer movers out of 20. Under PB the drifters set the answer once one mover joined them.

## 5. How often each condition rejects a batch when every stand truly moves by the rule

Gaussian blur, four looks per stand, ×1.25; the batch counts are the governing family's (PS) except where
marked:
- **(a) blur independence:** rejects every rounding batch by construction (all 24 rounding settings, 100%),
  and never a Gaussian one.
- **(d) the sign test** (the same in both families; it runs before them):
  - at N ≥ 20, at most 4 of 300 batches in any pool and σ;
  - at N = 5 and 0.03: default pool 127 of 400 under the sector truth and 13-29 under the others;
    surface-rich 991 of 1,200; floor-rich 560 of 1,200;
  - with one step and N = 5: all 1,200 in every setting (no count, by arithmetic).
- **(b) the lean zone:**
  - stands excluded (post-hoc, from the frozen keys): default 0-0.1%, surface-rich 18.4-18.6%, floor-rich
    59.1-59.2%;
  - batches left with too few stands: floor-rich, N = 5, 405 of 1,200 (34%); N = 10, 24 of 600; default and
    surface-rich, at most 5 of 1,200.
  - [F4] This counts only the first look. Later windows can still sit in the zone, and W drops windows by
    positions that depend on the drawing (SCOPE-V2 §3.2).
- **The stand-by-stand motion and drift checks** (fewer than k_min(N) stands passing):
  - at 0.01: default pool 313 of 1,200 batches at N = 5 and 28 of 600 at N = 10; floor-rich 403 and 201;
  - at 0.03: most tent-truth and sector-truth batches at every N (Section 3).
- **(c) loneness:** not exercised; every stand is lone by construction.
- **(e) the symptom:** never rejects, by design.

## 6. What the ablations show

(Batch-level family unless marked; the ablations were run for both families. The no-check rows are
family-free.)
- **Without (b) (low stands kept), floor-rich pool:**
  - At 0.03 with one step, the tent's error rose from 51% to 63% at N = 20, and from 34% to 48% at N = 40. With
    no checks at all it was 70% and 62%.
  - The extra wrong answers went to the sector and the sweep. At N = 20, tent / sector / sweep named: with all
    checks 48 / 17 / 34, without (b) 37 / 23 / 40.
  - At 0.01 the lean is smaller but not negligible: up to 4.7 points worse under the tent truth (one step,
    N = 10), and 4.0 points under PS with four looks at N = 40.
- **Rounding with (a) ignored:** the remaining checks themselves rejected most tent and sector batches. At
  0.01, default pool, N = 20, 3 and 45 of 100 were named, stopped by the drift check at rounding's larger σ.
  Where named, the timed answer was right except the floor-rich pool's tent (1 of 4 batches).
- **Rounding with no checks at all:**
  - At 0.01 with 40 stands the timed answer was right in every default-pool batch. The route-only answer erred
    38% under the tent in the floor-rich pool.
  - At 0.03, floor-rich pool, N = 20: the timed answer was wrong for 41 of 100 tent batches.
  - So rounding's lean shows up in the route-only answer and in the floor-rich pool. This does not show that the
    timed pooled answer is safe from rounding.

## 7. The restated motion and drift checks: false-pass rates measured (post-hoc, falsepass64.py)

Per stand, noise only, 200,000 draws per row (target 1%): stationary looks for M, a straight line at constant
speed for G1 (four looks).

| blur | form of the check | check σ | M passes | G1 passes |
|---|---|---|---:|---:|
| #29's (x, y, h) | #43's (x, y, h) | ×1.0 | 1.02% | 0.99% |
| reader's (height, departure) | #43's (x, y, h) | ×1.0 | **4.15%** | **4.71%** |
| reader's | restated (height, departure) | ×1.0 | **1.01%** | **0.97%** |
| reader's | #43's (x, y, h) | ×1.25 | 1.02% | 0.79% |
| reader's | restated | ×1.25 | 0.09% | 0.04% |

- **The restatement restores the designed 1% at the true σ.** The reviewer derived the exact values in closed
  form: 4.11% and 4.72% for the old form; exactly 1.000% for the restated form; 0.075% and 0.036% at ×1.25.
- **[F5] The pre-run check is not on record.** SCOPE-V2 §1 cited a pre-run 400,000-draw check that was not
  kept in the record. These post-hoc figures and the reviewer's derivation replace it.
- **The old form near 1% at ×1.25 is a coincidence.** Under the reader's blur it happens to land near 1% at
  that margin; that is not a property of the check.
- **The restated form at ×1.25 is very conservative.** That is part of why few tent stands pass at 0.03
  (Section 3, F2).
- **[F5] The restated form assumes uncorrelated height and departure errors with equal σ.** That is the
  pilot's model. A real reader's errors may be correlated (#58 A.2). The real test needs a covariance-aware
  (Mahalanobis) form built from S1's measured σ and correlation.

## 8. Predictions, held and missed (predictions.md)

| id | verdict | detail |
|---|---|---|
| R1, R2, R4, R5 | held | N = 5 with one step never named; rounding always stops at (a); one-step symptom at most 2.8% of decided stands; stationary never named |
| P0 | held | Section 2 (iso3 0.03 route 45.1% sits just above the "most likely 39-45" but within the gate) |
| P1 | held | PB 8 (range 5-9), PS 5 (range 2-6), none at 0.03 at ×1.25. Per pool, D's PB also counted at N = 5 and PS at N = 10; both were listed as "possible" |
| P2 | held as the rule was fixed; **superseded** [F1] | the rule chose PB; the head's decision on F1 makes PS govern |
| P3 | held | tent named least at 0.03; D PB tent 6.3% at N = 5 and 6% at N = 40; sweep at least 95% at N ≥ 10 |
| P4, P5 | held | 0 named at ×1.25; at most 1 of 200 at ×1.0 [F3] |
| P6 | **partly missed** | PB at 0.01, N ≥ 10: 97-100% named (held). PS at N = 10: 38% against "at least 40%" (missed); 45% and 92% at N = 20 and 40 (held). At 0.03, PB at N = 40: 0% against 5-50% (missed); PS 0% (held) |
| P7 | held | one-step drifts named in 89-100% of batches at 0.01, N ≥ 20 |
| P8 | held | N ≥ 20 at most 1.3%; N = 5 at 0.03: D sector 32%, SURF 83%, FLOOR 47% |
| P9 | held | 0-0.1%, 18.4-18.6%, 59.1-59.2%; FLOOR N = 5 too few stands in 34% |
| P10 | **half missed** | at 0.01 the difference with and without (b) reached 4.7 points against "at most 2" (missed); at 0.03 the tent's error rose and the extra errors went to the sector and the sweep (held) |
| P11 | held | route-only 0% for D 0.01, N ≥ 20 (PB); at 0.03 the route-only error is at least the timed error where both are named |
| P12 | **partly missed** | 0.01: 5.4-6.3% under PB (in 5-25%), 4.0-5.7% under PS (partly below 5); 0.03: 9.4-12.7% against 15-45% (missed, lower); pooled disagreement at D 0.01, N ≥ 10, at most 2.3% (held) |
| P13 | **held only formally; read as missed** | the one case meeting the wording is FLOOR's tent, 1 wrong of 4 named batches. In substance the counter-result occurred: with (a) ignored the other checks stopped most rounded batches, and the timed answer was right where named |
| P14 | missed | 17.7 minutes, below the predicted 20-35 |
| K1-K4 | did not occur | [F2] K3 (any 0.03 setting counts) did not occur at the frozen ×1.25; at ×1.0, PB settings at 0.03 do count, PS settings do not |

## 9. What this establishes and what it does not

**Establishes, in the declared synthetic system only.** These hold under W-030's law, speed rule `gradient`,
lone stands, even spacing, paces between half and double fitted per stand, and blur in the reader's
coordinates.
- **At a hundredth, the design meets the frozen counting rule** when every stand passes the motion and drift
  checks on its own (the governing family), with four dated looks per stand:
  - from 10 stands in the default pool;
  - from 40 in pools rich in stands near the surface or the floor.
- **At three hundredths it does not**, at any N up to 40, at either check blur. At ×1.25 the tent's batches are
  rarely named. At ×1.0 they are named but wrong about half the time.
- **[F1] Batch-level checks are not safe against mixed batches.** They stop pure batches of stationary stands or
  constant-speed drifters, but a few true movers let a batch of drifters be named, and the drifters then set
  the answer (reviewer's probe, 0.01, N = 20). The stand-by-stand checks did not name such batches with two or
  fewer movers.
- **[F2] Under the batch-level checks, "nothing at three hundredths" is the check margin's doing.** The margin
  costs 4(f² − 1) of noncentrality per stand and does not shrink with stands.
- **One-step designs** are unprotected against straight drifts, and at three hundredths they lean against the
  tent.
- **#43's checks on a reader's blur** have about four times their designed false-pass rate. Restating them in
  height and departure fixes that for uncorrelated errors.

**Does not establish.**
- **Anything about real writers, real readers or real text.** No reader was called. W-030's recorded scope,
  word for word from `theory/APPROVALS.jsonl` (Will's words: "okay agreed"):

  > Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

- **The bridge premise.** That real stands move by our law under the drawing the theory should use is untested
  here and untestable by any synthetic run. The sign test on the blur study's real looks is the first evidence
  on it.
- **That the corpus holds such a population.** #43 §1.2 expects tens of stands with two or more looks and few
  with six or more. Whether 10 to 40 stands with four looks each exist is the next count (S0).
- **Conditions not exercised:**
  - a shared bias across stands (pooling would make it confident; untested);
  - neighbours (every stand is lone);
  - [F1] mixed batches beyond the reviewer's one setting (0.01, N = 20, default pool);
  - writers settling on targets of their own at population level;
  - three dated looks per stand;
  - uneven date gaps;
  - other speed laws;
  - [F5] correlated height and departure errors.
- **Nothing is adopted.** The drawing is not selected. W-032's bar stands as worded, and the three-hundredths
  settings here have four looks, not "five looks in a row".

## 10. Questions for Will (plain words; cheapest first)

[F6] Each pick below was **drafted by quintus-prime for the head**. It is a proposal until the head adopts it.

1. **Before any essay is read, should we count how many writers have at least four dated essays on one
   subject?**
   - In our made-up test, adding up the evidence of 10 such writers gave an answer in most repeats and the right
     drawing in almost all of those, at a hundredth of the cone's height of blur. The worst case was 171 right,
     7 wrong and 22 with no answer in 200 repeats where the tent was in force. That holds when the writers' positions are spread the way our default made-up
     writers start.
   - When many positions sit near the side of the cone or at its bottom, it took 40 writers.
   - If the essays do not hold that many, the test should stop there.
   - *Drafted pick:* yes. It costs no reading at all.
2. **Should a writer seen at only two dates count toward the answer?**
   - With only one step between two essays, we cannot tell a writer's real change of position from a reader
     whose placements drift steadily in one direction. In our made-up test, such drifts produced an answer
     almost every time.
   - *Drafted pick:* no. Count only writers with at least four dated essays on the subject, which is what we
     tested. Three essays were not tested.
3. **[F1] Should each writer count only if his own essays show his position moving the way our rule moves?**
   The alternative is to let the whole group pass that check together.
   - In our made-up test, in a group of 20 writers where one truly moved and 19 only drifted steadily, checking
     the group as a whole let the 19 drifters decide the answer. In one case it was wrong in 114 of 200 repeats.
   - Checking each writer on his own gave no answer at all when two or fewer of the 20 truly moved.
   - It needs more writers: 10 instead of 5 in the default case.
   - *Drafted pick:* yes. Each writer must show the movement on his own.
4. **Should writers whose positions sit very low, at plain factual claims, be left out of the adding up?**
   - There the three drawings predict almost the same movement, and our way of comparing them tilts toward
     whichever drawings pull positions together fastest, whatever the truth. Adding more such writers makes a
     wrong answer more certain.
   - Leaving them out cost about 6 in 10 writers in our made-up group rich in them.
   - *Drafted pick:* yes. Leave them out, and report how many were left out.
5. **Should a second, different reader place every essay too?**
   - Adding up many writers makes any lean the first reader has on everyone look more certain. A second reader
     is how we would catch that.
   - It nearly doubles the reading: about 7,700 calls for 20 writers with four essays each, instead of about
     4,300.
   - *Drafted pick:* yes, if question 1's count shows enough writers. Otherwise the test stops before this
     matters.

## 11. What was not run

- **Conditions:** (c) loneness (no neighbours); the shared-bias part of (a) (no shared-bias world); the date
  probe; the twin.
- **Worlds and designs:**
  - own-target writers and off-route targets at population level;
  - mixed populations beyond the reviewer's one probe (0.01, N = 20, default pool; not by the owner);
  - three or five looks per stand;
  - uneven date gaps;
  - the `gradient_x_departure` speed law;
  - batches beyond N = 40;
  - correlated height and departure errors.
- **Rules:** the pooled-start linearised rule (it needs a shared start, and stands have none); the per-window
  linearised rule with a fitted rate (not cheap; SCOPE-V2 §2); the mixed-batch criterion, which was checked
  after the fact on the reviewer's probe only.
- **Process:**
  - [F8] the review was done (review.md, d10f7e1); F1-F8 are applied here and in SCOPE-V2 v2.1 with no rerun;
  - no reader call, real text or Founding Reader fetch;
  - no edit to #43's SCOPE.md, #50's or #55's files, the package, the theory carriers, Lean or the tracker;
  - the owner commits nothing; the head committed the earlier versions.

## 12. Runtime

| item | wall | CPU |
|---|---:|---:|
| the run (`/usr/bin/time -l`, start-up included) | **1,062.5 s (17.7 min)** of the 38-minute cap | user 4,004 s + sys 22 s = **4,026 s (1.12 core-hours)**, workers included |
| generation: D, SURF, FLOOR | 124 s, 41 s, 303 s | |
| scoring: the gate; Gaussian; adversaries; rounding | 30 s; 38-55 s per condition; 66-70 s per σ; 16-39 s per condition | |
| tallies and writing results.json | about 15 s | |

- **Before the run:** the plan (92 s wall, 256 s CPU); the wiring test (32 s); noise-free timing (seconds).
- **After the run:** falsepass64.py, about 1 minute on one core. It was run twice because of a header fix, and
  the numbers were identical. posthoc64.py took seconds.
- **Machine:** shared with the #65 run, with a load average of about 8 on 10 cores at the start.
- **[F8] Memory.** The parent's peak resident memory was 455 MB. **The four workers' memory was not measured.**
  It must be measured before the twin's budget is quoted.
- No stage was cut and no draws were reduced.

## Files

- **Committed before the run (d55f6e8):** `brief.md`, `SCOPE-V2.md` (v2; v2.1 now), `predictions.md`,
  `pilot64.py`, `plan-output.txt`, `plan.json`, `dev/`.
- **From the run (c2e982e):** `run-output.txt` (every setting and adversary line), `time-output.txt`,
  `start-time.txt`, `results.json` (1.1 MB).
- **After the run (post-hoc, c2e982e):** `falsepass64.py` and `falsepass-output.txt`; `posthoc64.py` and
  `posthoc-output.txt`.
- **Review:** `review.md` (d10f7e1); `review-probe-repro64.py`, `review-probe-mixed64.py` and their outputs
  (4d41723; reviewer's probes, not committed before they ran).
- **This file:** first version at c2e982e; this revision (F1-F8) committed at c386fd6; recheck pass with three wording changes, applied by the head.

To reproduce, from an EMPTY working directory: `/usr/bin/python3 -u pilot64.py run <sector_cache.json> 4`, then
`/usr/bin/python3 -I falsepass64.py 200000` and `/usr/bin/python3 -I posthoc64.py`.

STATUS: done, not run: loneness (c), shared-bias worlds, own-target populations, mixed populations beyond the reviewer's probe, the twin, three- and five-look stands, uneven gaps, correlated errors, linearised rules; review applied (F1-F8, no rerun); records/runs/20261027-real-motion-scope-v2/ (RESULTS.md and SCOPE-V2.md revisions uncommitted; earlier versions at d55f6e8 and c2e982e)
*Status correction (2026-10-29, tracker #104):* both revisions are committed at c386fd6, and the recheck at 6e12120 (both on main).
