# Results: a settler test per stand (tracker #76)

```text
tracker: #76   owner: quintus-prime   reviewer: starscream (as the issue names; never the owner)
worktree: .claude/worktrees/obelisk-head-handover-a8d468
predictions and script: committed by the head at be17e63 BEFORE the run (predictions.md sha256 2d6af171…,
  settler76.py git blob 640c9795…). The run printed be17e63 as HEAD and as the commit that last touched
  predictions.md.
run: 2026-10-27 19:50:25 to 20:05:27 CDT, /usr/bin/python3 3.9.6, 4 workers, an empty scratch working directory,
  sector grid blob 5ec09901ab51. The only uncommitted files reported were the run's own outputs: run-output.txt,
  start-time.txt and two temporary files of the timing wrapper, merged into time-output.txt. The machine was
  shared with the #75 run and the #77 simulation.
outputs: run-output.txt (printed tables), results76.json (every tally), time-output.txt, start-time.txt.
  tables76.py and tables-output.txt were written AFTER the run; they only re-read results76.json.
status: synthetic pilot. Nothing is adopted. The drawing rule stays unselected (tracker #8).
first version: committed by the head at 963b96d.
review: starscream, review.md committed at 0e2755f: PASS WITH CHANGES, 5 findings (F1, F2 major; F3 moderate;
  F4, F5 minor). The full run reproduces: all 4,000 stands, all 270 group cells, and the calibration recomputed
  bit for bit on a sample. Reviewer probe files (written during the review, not committed in advance):
  review-probe-rep76.py, review-probe-tau76.py, review-probe-six76.py, review-probe-cal76chk.py and their
  outputs.
this version: findings F1-F5 applied in RESULTS.md only, with no rerun. Each change is marked [F1]-[F5].
```

## 1. In plain words

The question was: **does a writer's sequence of looks fit a settle better than our rule?** A writer "settles"
when he heads for a place of his own choosing and stops there, instead of moving the way our rule says. For each
writer, four dated looks at a blur of a hundredth were fitted three ways:
1. by our rule, with his own pace;
2. by a straight settle: a fixed target, and a factor by which each step shrinks;
3. by our rule's own motion stopped at a fitted point.

A writer was called **settler-like** when either kind of settle beat the rule by more than a margin. The
margin was set in advance, on separate made-up honest writers, so that at most about one honest writer in
twenty is called settler-like whatever drawing is true. The run used #74's made-up groups exactly; the first
checks reproduced every one of #74's numbers. On those groups:

**Honest writers are rarely called settlers.** 1.3% under the tent, 5.4% under the drawing that keeps each
cell within its own distance from the top point (the sector), and 2.6% under the drawing that hangs copies of
the cone below each cell (the sweep). [F5] The margin was tuned to 5% on the worst of the three. On fresh writers that
drawing came out at 5.4% (90 of 1,661), which is within sampling error of the 5% design but above it. The group
rule's assumed chance rate of 5% therefore sits slightly below the realised rate.

**The test sees some settlers far better than others**, among settlers who pass the motion checks:
- Writers who move by our rule and then stop are caught 87-95% of the time once the stop shows within the looks.
- Straight settlers toward a place on the tent's path are caught 86% of the time.
- Straight settlers toward random places are caught 73%, and slowing straight drifters 90%.
- Straight settlers toward a place on the sweep's path are caught 60%, and on the sector's path 51%.

[F1] Part of the reason lies in the looks. Over four looks at this blur, an honest writer's path is very nearly a
straight slowing line. A straight settle aimed along the sector's or the sweep's path is close to something our
rule can do, *as this test measures closeness* (predictions.md E2). The size of the blind spot also depends on
this test's frozen operating point: each margin at the worst drawing's 2.5%, and the group rule's chance rate at
5%. The reviewer's post-hoc variant (§4.4) shows how much. Noise-weighted fits and fitted starts were not tried
(§8), so the run does not show that no comparison of fits could tell these settles from the rule.

**Carried beside the group's answer, the count works for the settlers it sees well, from half the group.** [F2]
For the others it needs more. Straight settlers heading along the sector's path are separated from three quarters at both group
sizes (83.5% at 20 writers, 98% at 40); stoppers on that path only at three quarters with 40 writers, or when
they are the whole group with 20. Slowing drifters are separated only when they are the
whole group. At half the group, the lowest share of groups flagged across the three drawings, at 20 / 40
writers, is:
- straight settlers along the sector's path: 38% / 69%;
- stoppers on that path: 21.5% / 49%;
- slowing drifters: 3% / 11%.

The group is warned when it holds more settler-like writers than chance allows. The warning never fired on more than 1% of
honest groups. By the rule fixed in advance, it separates mixed groups from honest ones for:
- settlers on the tent's path and stoppers on the sweep's path, in groups of 20 and 40;
- random-direction settlers, in groups of 20 and 40;
- settlers aimed at the sweep's path, stoppers on the tent's path and random stoppers, in groups of 40 only.

At this test's frozen operating point [F1], it does not separate stoppers on the sector's path, straight
settlers aimed at the sector's path, or slowing drifters at either group size. So the claim "the count tells
mixed groups from honest ones" fails, as predicted. In the reviewer's stricter variant (§4.4), both sector-path
kinds are separated with 40 writers.

**At a quarter of the group, the dangerous settlers still mostly get through.** With the tent true and a
quarter of the group aimed at the sector's path, the answer is wrong in 58% of groups of 20. The new count warns
on only 15 of those 117 wrong groups. The earlier warning (the group's dated and path-alone answers disagree)
warns on 19, and the two together on 33 (28%). From half the group up, the new count catches most of these: it
warns on 105 of 188 wrong groups, where the earlier warning caught 6.

**Throwing out the settler-like writers is not a cure.** (This was reported only, not adopted.) It cuts the
error a great deal where the test sees well. For example, the tent with a quarter of writers stopping along its
path goes from 17% wrong to 2%. It cuts less where the test sees poorly: the tent with a quarter aimed at the
sector's path goes from 58% to 33%. Where most of the group is settlers, it can turn right answers wrong.
Because it removes only the settlers it can see, the ones it cannot see then decide the answer. For example,
with the sweep true and every writer a random stopper, groups of 40 go from 11% wrong to 82% wrong.

## 2. What was run

Exactly as frozen in `predictions.md` §1 and the script's docstring:
- **Stands.** #74's 4,000 stands on keys rm64, block A then block B. Both completed.
- **Fits.** (a) the rule, on v2.1's pace grid refined 8-fold; (b) the straight settle, with target and factor;
  (c) the stopped rule, with pace and stopping departure.
- **The test.** A stand is settler-like iff Δ_b > 16.769 or Δ_c > 3.8206, in units of (1.25 × 0.01)². Both
  thresholds were calibrated on honest movers on keys cal76.
- **Kinds.** #74's five, plus straight and stopping settlers aimed at another drawing's path, built from the
  same worlds. They are named chord_to_Y and route_to_Y, where Y is the drawing whose path holds the target.
- **Fractions and N.** Fractions 0-100%, N 20 and 40.
- **Group rules.** R_set: flag when P(Binomial(K, 0.05) ≥ s) ≤ 0.01. #74's separation rule applies under each
  truth. A kind counts as separated at N only if it separates at 50%, 75% and 100%. The drop is reported, not
  adopted.

## 3. Gates and self-tests

- **Self-tests:** all passed (run-output.txt lines 21-37). They cover #74's seven separation tables and four
  fit checks. They also cover the adversarial verdict tables, including "chord settlers all separated, every
  route settler and drifter missed", which gives *no*.
- **Gate 1:** block A at fraction 0 reproduces #64's rows exactly (named groups, both confusions, decided
  stands 663/836/1935, symptom 50/13/106, pooled disagreement 1/0/0).
- **Gate 2:** all 150 of #74's population cells are reproduced exactly through `mixed74.tally`.
- **Gate 2b:** this script's tally agrees with `mixed74.tally` on 150 of 150 cells.
- **Gate 3:** on every stand and world, the copied rule fit on v2.1's grid equals pilot64's `best`, and
  S_c ≤ S_a ≤ that value.
- **GATE PASS.**

## 4. Results

### 4.1 Each writer on his own (4,000 stands per world; rates among stands passing v2.1's checks on their own)

| world | passes | settler-like | by the straight settle (b) | by the stopped rule (c) |
|---|---|---|---|---|
| honest mover, tent | 1267 | **17 (1.3%)** | 9 | 8 |
| honest mover, sector | 1661 | **90 (5.4%)** | 36 | 64 |
| honest mover, sweep | 3869 | **101 (2.6%)** | 84 | 22 |
| straight settle toward the tent's path | 2584 | **2222 (86.0%)** | 1543 | 2150 |
| straight settle toward the sector's path | 2507 | **1265 (50.5%)** | 442 | 1211 |
| straight settle toward the sweep's path | 2612 | **1567 (60.0%)** | 506 | 1431 |
| rule then stop, tent's path | 1581 | **1380 (87.3%)**; held at looks 1-3: 1377 of 1468 (93.8%) | 1057 | 1377 |
| rule then stop, sector's path | 1988 | **936 (47.1%)**; held at looks 1-3: 879 of 1013 (86.8%) | 674 | 917 |
| rule then stop, sweep's path | 3305 | **2527 (76.5%)**; held at looks 1-3: 2512 of 2659 (94.5%) | 2332 | 2513 |
| straight settle toward a random place off every path | 2518 | **1836 (72.9%)** | 1275 | 1306 |
| slowing straight drifter | 534 | **483 (90.4%)** | 162 | 477 |

Stoppers never held within the four looks are honest movers under their drawing (E3). They are called
settler-like at the movers' rate: 3 of 113, 57 of 975 and 15 of 646.

Δ_b and Δ_c at their 10 / 50 / 90% points (run-output.txt):
- **Honest movers.** Δ_b medians are 1.6-3.1 and Δ_c medians 0.0.
- **Straight settlers toward the sector's path.** Δ_b is 2.7 / 8.4 / 21.2 and Δ_c is 0.1 / 3.6 / 12.0. These
  sit across both margins, which is why only half are caught.

The stopped rule (c) catches more chord settlers than the straight settle (b) does. Its slowing at the stop
imitates a settle's slowing, and the rule cannot.

**In groups (N 20 and 40).**
- **Honest movers.** The settler-like share among decided honest movers in named groups is 1.3 / 5.4 / 2.6% at
  both N, the same as on their own.
- **Each kind.** Its share among its own decided stands (fractions 25-100% pooled) is within 1.1 points of the
  per-stand rate at both N. Examples: 85.9-86.1% for tent-path straight settlers, 49.6-50.2% for sector-path
  ones, and 89.7-91.1% for drifters (tables-output.txt).
- **N.** N changes only which groups are named.

### 4.2 The group rule R_set

**Pure movers.** R_set flagged 0 of the named groups of 20 under every truth, and 1 of 100 groups of 40 under
the sector.

**Flagged share of named groups, lowest over the three truths**, at fractions 25 / 50 / 75 / 100%. Separation
needs at least 80 under every truth.

| kind | N 20 | separated (N 20) | N 40 | separated (N 40) |
|---|---|---|---|---|
| straight → tent's path | 19.5 / 96.5 / 100 / 100 | **yes** | 66 / 100 / 100 / 100 | **yes** |
| straight → sector's path | 3.5 / 38 / 83.5 / 94 | no | 18 / 69 / 98 / 100 | no |
| straight → sweep's path | 3.5 / 61 / 94.5 / 99 | no | 34 / 93 / 100 / 100 | **yes** |
| stop on tent's path | 8 / 52.5 / 92 / 100 | no | 25 / 88 / 100 / 100 | **yes** |
| stop on sector's path | 1 / 21.5 / 48 / 84.5 | no | 11 / 49 / 90 / 99 | no |
| stop on sweep's path | 20.5 / 92 / 100 / 100 | **yes** | 77 / 100 / 100 / 100 | **yes** |
| straight → random place | 10 / 84 / 99.5 / 100 | **yes** | 44 / 95 / 100 / 100 | **yes** |
| stop on a random drawing's path | 7.5 / 67 / 95 / 99.5 | no | 34 / 94 / 100 / 100 | **yes** |
| slowing drifter | 0.5 / 3 / 31 / 98.9 | no | 0 / 11 / 50 / 100 | no |

The lowest truth is nearly always the sweep. Under the sweep, settlers toward the tent's path do no harm,
and more of the honest movers pass, so the settlers are a smaller share of the decided stands.

**Overall claim** (every kind separated at both N): **no.**

**Coverage of wrong answers** (N 20, tent true): the wrong named groups, with how many R_set, R_p and either
flagged.

| kind | 25% | 50% | 75% | 100% |
|---|---|---|---|---|
| straight → tent's path | 30: 24 / 30 / 30 | 82: 82 / 82 / 82 | 144: all | 193: all |
| straight → sector's path | **117: 15 / 19 / 33** | 188: 105 / 6 / 107 | 200: 174 / 2 / 174 | 200: 188 / 0 / 188 |
| straight → sweep's path | 135: 41 / 72 / 90 | 191: 138 / 63 / 157 | 199: 190 / 29 / 190 | 200: 198 / 6 / 198 |
| stop on tent's path | 34: 15 / 32 / 32 | 62: 56 / 61 / 62 | 113: 112 / 112 / 113 | 152: 152 / 151 / 152 |
| stop on sector's path | **98: 15 / 13 / 26** | 179: 73 / 11 / 76 | 196: 131 / 2 / 131 | 200: 169 / 0 / 169 |
| stop on sweep's path | 192: 122 / 40 / 137 | 199: 192 / 6 / 192 | 200: all | 200: all |
| straight → random place | 54: 29 / 14 / 35 | 115: 108 / 51 / 112 | 169: all | 198: all |
| stop on a random drawing's path | 113: 48 / 65 / 80 | 164: 138 / 100 / 150 | 186: 183 / 126 / 186 | 193: all |

The two warnings are complementary:
- R_p catches settlers on the true drawing's path.
- R_set catches settlers the rule cannot imitate, whichever path they follow.
- Neither catches most wrong answers caused by a quarter of the group settling along the sector's path.

### 4.3 Dropping settler-like stands (reported, not adopted)

Timed error among named groups, before → after the drop, with the share left with no answer in brackets. N 20,
fractions 25 / 50 / 75%:

| truth | kind | 25% | 50% | 75% |
|---|---|---|---|---|
| tent | straight → tent's path | 15 → 4.4 (9) | 41 → 10.2 (21.5) | 72 → 32.2 (41) |
| tent | stop on tent's path | 17 → 2.2 (8) | 31 → 1.3 (23) | 56.5 → 1.3 (62.5) |
| tent | straight → sector's path | 58.5 → 33.3 (2.5) | 94 → 74.5 (2) | 100 → 96.4 (2) |
| tent | straight → sweep's path | 67.5 → 36.3 (3.5) | 95.5 → 70.5 (5) | 99.5 → 92.5 (6.5) |
| tent | stop on sector's path | 49 → 29.9 (3) | 89.5 → 72.1 (5) | 98 → 94.7 (5.5) |
| tent | stop on sweep's path | 96 → 41.6 (5) | 99.5 → 75 (6) | 100 → 94.4 (11.5) |
| tent | straight → random place | 27 → 8.9 (4.5) | 57.5 → 24.3 (11.5) | 84.5 → 50.9 (17.5) |
| tent | stop on a random drawing's path | 56.5 → 14.9 (3) | 82 → 41.8 (8) | 93 → 59.6 (19.5) |
| sector | straight → tent's path | 0.5 → 0 | 8.5 → 1.1 | 50 → 13.1 (35) |
| sector | stop on sweep's path | 35 → 6.2 (3) | 91 → 38.3 (2) | 100 → 83.7 (11) |
| sweep | straight → sector's path | 3 → 1.5 | 35 → 18 | 93.5 → 68.5 |
| sweep | stop on sector's path | 3 → 2 | 29 → 23.5 | 87 → 74.5 |

- **Pure movers.** After the drop the error is 1.0% (tent, N 20) or 0, and there is never "no answer".
- **The drop also breaks right answers.** At fractions up to 50% it turned a right answer wrong in at most 5% of
  named groups: N 40, random stoppers at 50%, tent true, 5 of 100. At high fractions it breaks far more, when
  the uncaught settlers are left to decide. With the sweep true and every writer a random stopper, error went
  from 21% to 72% (N 20) and from 11% to 82% (N 40). With the sweep true and every writer stopping on the tent's
  path, it went from 25.5% to 100% of the 7.5% still answered (N 20). Eleven cells broke more than 3% of named
  groups (tables-output.txt).

The full table for both N and every fraction is in tables-output.txt.

### 4.4 The reviewer's post-hoc variant and six-look probe (not frozen; reasons to reword, not results to adopt) [F1, F3]

These are the reviewer's probes (review.md F1 and F3; review-probe-tau76.py and review-probe-six76.py with their
outputs). Neither was predicted or frozen before the run. They are recorded here as reasons to scope the wording,
not as results to adopt.

**[F1] A stricter operating point on the same stands.** The reviewer set both thresholds to the worst drawing's
0.5% point, using the calibration keys only (τ_b 26.27, τ_c 5.78). He set the group rule's chance rate to 1%,
with the 1% significance level unchanged, and re-tallied the run's stands with the committed tally:
- **Honest movers flagged:** 0.2 / 1.4 / 0.4% (tent / sector / sweep), against 1.3 / 5.4 / 2.6% frozen.
- **Per writer, catches fall:**
  - straight settlers along the sector's path: 34% (frozen 50.5%);
  - straight settlers to the tent's path: 71%;
  - straight settlers to the sweep's path: 36%;
  - random places: 55%;
  - drifters: 77%.
- **Per group, more is seen.**
  - Kinds separated: 5 at 20 writers and 8 at 40 (frozen: 3 and 6). Both sector-path kinds separate at 40
    writers, and only the drifters fail at 40.
  - Tent true, a quarter aimed along the sector's path: 41 of 117 wrong groups flagged by the count (frozen 15),
    and 56 by either warning (frozen 33).
  - Pure groups flagged: 1 of 200 (N 20) and 2 of 100 (N 40) under the worst drawing.

The reviewer's caveats: the variant is one post-hoc choice, evaluated on the run's stands. Its sector false rate,
1.4%, sits above its 1% design. No operating point should be searched for on these stands.

**[F3] Six looks per writer.** The reviewer used 1,200 fresh stands (keys sr76six) and the same records and noise
truncated to four looks. He recalibrated each look count the owner's way on half the stands and tested on the
other half:
- **Straight settlers along the sector's path:** caught 97% at six looks, against 56% at four on the same stands.
  The tent's path rose from 86% to 99%, and the sweep's path from 68% to 98.5%.
- **Noise-free rule misfit of sector-path settlers:** median 14.3 at six looks, against 4.2 at four.

The reviewer's caveats:
- The calibration is small (about 200-600 passing per drawing).
- The six-look sweep false rate was 5.7%.
- He extended v2.1's motion checks to five windows himself.
- At a settle rate of 0.6, a settler has covered 87% of his way by the fourth look, so a gentler settle would gain
  less.
- No stoppers, drifters or group tallies were run at six looks.

## 5. Predictions held / missed

| # | prediction | outcome |
|---|---|---|
| P1 | gates pass; both blocks complete | **held** |
| P2 | false rate tent 0.5-3, sector 3.5-7.5, sweep 1.5-4% | **held**: 1.3 / 5.4 / 2.6% |
| P3 | catch rates per world (eight ranges, three held-only ranges); (c) above (b) for every chord world | **held** in all: 86.0, 50.5, 60.0, 87.3 (93.8), 47.1 (86.8), 76.5 (94.5), 72.9, 90.4%; (c) above (b) everywhere, narrowly for random places (1306 against 1275) |
| P4 | in-group rates within 1.5 (movers) and 3 points (kinds) of the per-stand rates | **held** (largest gap 1.1 points). For random stoppers the reference is the pass-weighted average of the three stopping worlds, 70.5%, against 70.0 / 70.4% |
| P5 | R_set flags ≤ 3% of pure-mover groups | **held**: at most 1% |
| P6 | separation, 54 fraction entries and 18 kind verdicts | **held in all 18 kind verdicts** (the coin flip for random-place settlers at N 20 came down yes). **Two of 54 fraction entries missed, both marked coin flips**: straight → sector's path, N 20, 75% (predicted no, got yes at 83.5%), and stop on sector's path, N 20, 100% (predicted no, got yes at 84.5%). At 25% "no" everywhere held |
| P7 | overall no; stop on sector's path and drifters not separated at either N, straight → sector's path not at N 20 | **held** (straight → sector's path is not separated at N 40 either) |
| P8 | drop table, pure movers, broken answers | **partly missed**: 13 of 15 entries held. Missed: stop on tent's path at 100% (tent true) left 6.7% wrong among answered against ≤ 5. Missed: broken right answers at fractions ≤ 50% reached 5% (N 40, random stoppers, 50%, tent true) against ≤ 3%. The plain-words prediction held |
| P9 | coverage of wrong answers (N 20, tent true) | **held**: 100%, 99-100%, 96.5-100%; 15 of 117 (13%) against ≤ 40% |
| P10 | 15-30 minutes | **held**: 15.0 minutes |

**What the misses say.** Neither changes a conclusion:
- The two separation misses were coin flips and fell on the side of the test seeing more.
- The drop's misses show that a filter which removes only the settlers it can see leaves the rest to decide.
  That was predicted in direction but not in size.

## 6. What this establishes, and what it does not

**Within the declared synthetic system** (one blur 0.01, the default pool, four looks, check blur × 1.25, one
settle rate 0.6), the pilot establishes five things:
1. A per-writer settler test exists, with a false rate fixed in advance that carried over to fresh writers:
   1.3 / 5.4 / 2.6%, against a design of at most 5% on the worst drawing (the sector's 5.4% is within sampling
   error of the design, but above it).
2. [F1] At this test's frozen operating point, what it can catch is limited by four looks and by the operating
   point together. At four looks and blur 0.01, honest paths are nearly straight slowing lines, so a settle that
   the rule can imitate (as this test measures it) is mostly not caught. This holds for half the
   straight settlers aimed along the sector's path and two fifths of those aimed along the sweep's path. Rule
   motion that then stops, and settles that the rule cannot imitate, are caught 86-95% of the time. The
   reviewer's probes (§4.4) suggest that a stricter operating point and more looks each shrink the blind spot.
   Neither was frozen.
3. As a group warning, at its frozen operating point [F1], the count separates three kinds of mixture at N 20
   and six at N 40 under the rule fixed in advance. It does not separate stoppers along the sector's path, straight settlers aimed at the sector's
   path, or slowing drifters. The general claim that the count separates mixed groups from honest ones fails.
4. The count and the dated-against-path-alone disagreement warn about different settlers. [F4] Together, with
   the tent true and a quarter of the group settling, they miss most wrong answers when the settlers head along
   the sector's path (28% of those wrong groups flagged at N 20). They miss a third when the settlers head along
   the sweep's path (67% flagged).
5. Dropping settler-like writers is not a safe filter. It lowers error where the test sees well, leaves it where
   it does not, and turns right answers wrong when unseen settlers are left to decide.

**It does not establish:**
- Anything about real writers: whether they settle, how, or how often. The settle shapes, the 0.6 rate, the
  targets (departure 0.1-0.5), the random directions and the drift are our declarations.
- That the thresholds carry over to other blurs, pools or numbers of looks. They were calibrated for this
  setting only.
- That more looks would close the gap. That is the obvious next lever, but it was not run under predictions.
  [F3] The reviewer's six-look probe (§4.4) suggests it largely closes for straight settlers.
- [F1] That the frozen operating point is the right one. The blind spot's size depends on it (§4.4).
- That any warning is safe as a stop rule. The warnings were measured as flags, and the drop was reported, not
  adopted.

Every answer here is conditional on the bridge premise (#64 SCOPE-V2 §0): that real stands move by our law under
the drawing the theory should use.

**The rule's standing.** The motion rule is W-030, whose recorded scope reads, word for word from
`theory/APPROVALS.jsonl`:

> Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

Nothing here is adopted. The drawing rule stays unselected. The test, its thresholds and the group rule are this
pilot's declarations, not proposals for the theory.

## 7. A line for Will (plain words), with the head's pick

> In made-up groups, we can now tell, writer by writer, whether someone's four dated looks fit "heading
> straight for a place of his own and slowing down" better than they fit our rule. An honest writer is wrongly
> called a settler about one time in twenty at worst.
>
> The test catches about nine in ten of the writers who move our way and then visibly stop, and most who head
> for places our rule would never take them. It misses about half of those who head for a place along the path of the drawing that
> keeps each cell within its own distance from the top point. With four looks and the settings we fixed in
> advance, that kind of heading looks almost like our rule's own motion.
>
> Counted over a group, it warns reliably from half the group for the settlers it sees well. It is weaker
> for the others. With half the group heading along that drawing's path, it warned on as few as 38% of groups of 20
> and 69% of groups of 40 (those are the worst of the three drawings; with the tent true, 55% and 89%), and on
> as few as 21.5% and 49% when they stop on that path. For writers drifting in a straight
> line and slowing down it warned on only 3% and 11%. When they are a quarter of the group, aimed along that drawing's path with the tent true, the answer is
> wrong more than half the time, and this warning and the earlier one (the group's dated answer
> disagreeing with its path-only answer) together flag only about a quarter of those wrong groups. Throwing out the writers it flags does not fix the answer and can spoil a right one.
>
> How big this blind spot is depends partly on the settings we fixed in advance. With stricter settings
> tried afterwards by our reviewer (not adopted), the group warning told groups with settlers heading along that
> drawing's path from honest groups when there were 40 writers, and flagged 41 of those 117 wrong groups instead of 15.
>
> Should a real group's answer always carry both warnings beside it, without throwing anyone out, and say plainly
> that a quarter of writers heading for places along another drawing's path can still get through?
>
> **Head's pick:** yes. Carry both warnings beside every answer, and never remove writers on their strength.
> State the blind spot, and say that its size depends on the settings fixed in advance. Before any real test,
> run six looks per writer under predictions.

(The pick is the head's, as given in the head's instruction to apply the review.)

[F3] Beside the pick: in the reviewer's six-look probe (§4.4; not run under predictions), straight settlers along
the sector's path were caught 97% of the time per writer, against 56% at four looks on the same stands. The
reviewer's caveats:
- small calibration;
- a six-look sweep false rate of 5.7%;
- the motion checks extended by the reviewer;
- a settler at rate 0.6 has covered 87% of his way by the fourth look;
- no stoppers, drifters or groups were run.

## 8. What was not run

- Six or more looks per writer under predictions, the obvious lever on the blind spot. [F3] Only the reviewer's
  per-writer probe for straight settlers was run (§4.4).
- [F1] Any operating point other than the frozen one, under predictions. Only the reviewer's post-hoc variant
  was run (§4.4).
- Blur 0.03, the surface-rich and floor-rich pools, check blur × 1.0, and the rounding blur model. The thresholds
  were not calibrated there.
- N = 5 and 10.
- The gentle settle (0.8 per look), constant-speed straight drifters, mixtures of several misfit kinds in one
  group, and settlers in neighbouring stands.
- Fits that weight each window by its own noise, or fits with a fitted start instead of the observed look.
- Either warning, or their union, used as a stop rule over the grid; the drop used as a filter.
- Any real text.

## 9. Runtime

- Process wall 901 s (15.0 min) of the 40-minute cap: block A 418 s, block B 464 s, tallies and gates about 19 s.
  Nothing was cut.
- 3,496 s user CPU with 4 workers. On macOS, `/usr/bin/time -l` reports 380 MB as the largest single process's
  peak resident memory. That is not the total over the five processes.
- Started 19:50:25 and ended 20:05:27 CDT (start-time.txt, time-output.txt).
- Before the predictions: calibration 187 s (keys cal76), planning 171 s (keys plan76), design probe about 90 s,
  wiring test 23 s (keys smoke76).
