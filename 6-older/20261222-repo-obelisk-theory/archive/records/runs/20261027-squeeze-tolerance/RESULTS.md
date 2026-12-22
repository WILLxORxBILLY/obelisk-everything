# Results: squeeze tolerance of the pooled decision (tracker #75)

```text
tracker: #75   owner: ratchet   reviewer: starscream (review.md, committed at b056fd3: pass with changes, 7 findings)
predictions and script: committed by the head at 33c82f9 BEFORE the run (predictions.md sha256 f380babf…,
  squeeze75.py git blob e57529a0…, sha256 8eb1b48b…); the run printed both and "predictions last committed:
  33c82f9 2026-10-27T19:35:45-05:00"; HEAD printed by the run: 33c82f9
run: 2026-10-27 19:35:55 to 19:52:12 CDT; process wall 977.3 s (16.3 min); /usr/bin/python3 3.9.6, 4 workers,
  an empty scratch working directory; load average 7.82 at start (no load wait)
imports: records/runs/20261027-shared-bias/shared73.py, git blob 7856356a… (checked by the script), unchanged;
  one function (g_map) replaced at import exactly as the reviewer's probe did
outputs: run-output.txt (the run's own print), results75.json (every tally), time-output.txt, start-time.txt;
  precheck-output.txt / precheck-time.txt (gates only, before the predictions; disclosed in predictions.md §0)
post-hoc file, disclosed: check75.py (sha256 in §9) was written AFTER the predictions were committed and while
  the run was in progress, before any tally existed. It computes nothing about the world: it arranges
  results75.json and applies predictions.md §5's rules mechanically (check-output.txt).
status: synthetic run in the declared system. Nothing is adopted. The drawing rule stays unselected (tracker #8).
committed: results at 4648753 (by the head); review at b056fd3 (starscream, review.md: pass with changes, F1-F7).
  This revision applies F1-F7 without a rerun; each change is marked [F#]. The reviewer's figures under "a
  disagreement counts as no answer" and the shift-plus-squeeze case are the reviewer's (review-probe-rev75.py,
  review-probe-rev75-output.txt, review-probe-joint.py; not committed before the run or the review). The owner
  recomputed the combined-rule table (§4.4) and the 39-of-1,755 count (§4.2) from results75.json's joints and got
  the reviewer's numbers.
```

## 1. In plain words: how much of a shared squeeze the test can stand

A shared squeeze is a mistake every reader makes on every page. Every distance from the surface, or every height,
comes out a few percent too small or too large. This run tried 3%, 5% and 7% each way, on distance and on height,
on made-up data. Each squeeze was pulled toward the surface or floor, or toward the middle of the writers' places.
Groups had 10, 20, 40 and 80 writers, and each drawing took its turn as the truth. The question is how large a
squeeze still lets the test meet our standard: an answer in at least 80% of groups, and wrong in at most 5%
(with room for chance).

**It depends on the direction of the squeeze.**

- **Distance shrunk compared with height** (or, the same thing for the test, height grown compared with
  distance) is the dangerous direction. It makes a true tent look like the cone-hanging drawing. In this direction:
  - **10 writers:** no squeeze is safe. Even 3% fails, because the tent is already wrong in 4% of groups with
    no squeeze at all.
  - **20 writers:** 3% is just safe when the squeeze is pulled toward the surface (3 wrong groups of 99). It is
    not safe when the squeeze is centred in the middle: 5 wrong of 99, one group over the line. For height grown,
    5% is safe.
  - **40 writers:** 5% is safe for both centres tried (the surface or floor, and the middle), with no shift
    added. 7% is safe except when distance is squeezed about the middle (14% of tent groups wrong). [F6] A modest
    shift on top moves this limit: in the reviewer's case, a 7% squeeze toward the surface plus every distance read
    0.02 too far from it fails at 40 writers (5 of 50 wrong), while 3% plus the same shift still counts at 40 and 80.
  - **80 writers:** everything up to 7% met the standard. This rests on only 25 groups per drawing, where
    meeting the standard means "never wrong in 25". That bounds the true error only below about 14%, not
    below 5%.
- **Distance stretched compared with height** (or height shrunk) is harmless **on its own** [F2]: the dated answer
  meets the standard up to 7% at every group size, 10 included. But the path-alone answer then fails for a true
  cone-hanging drawing, so if a disagreement counts as no answer (#74's pick) this direction's limit is 5% at
  every group size (§4.4).
- **Where the squeeze is centred** matters for distance and not for height. Centring a distance squeeze in the
  middle adds a shift away from the surface, and that makes it worse: at 7% with 40 writers, 14% wrong instead
  of 2%. For height, the two centres differ by at most a point.
- **More writers help, unlike at 10%.** Between 3% and 7%, the dated answer's error for the drawing the squeeze
  pushes falls as writers are added, in every setting [F5]. (For the tent under a 5% distance stretch it goes
  from 0.6% to 1.0%, one group each; elsewhere it never rises.) The reviewer's 10% squeeze about the middle does not fall: the tent is wrong in 72%, 74%,
  78% and 76% of groups of 10, 20, 40 and 80. So somewhere between 7% and 10%, centred in the middle, the
  shared mistake stops being outvoted by more writers and starts outvoting them.

**The path-alone answer and the disagreement.** The answer that uses only the shape of each writer's path, not
its timing, breaks much earlier. Under #74's proposed handling, "count a disagreement as no answer", every such
group would be lost.

- **Distance squeezed toward the surface by 5%:** the two answers differ in 29%, 28%, 30% and 20% of honest tent
  groups of 10, 20, 40 and 80.
- **The same at 7%:** 37%, 52%, 62% and 76%, rising with more writers.
- **Height grown by 5%, or distance squeezed about the middle by 5%:** the disagreement falls with more writers,
  to 0-4% at 80.
- **At 3%, every form of the dangerous direction** [F5]: it is 10-12% at 10 writers, 4-5% at 20, 0-2% at 40 and 0
  at 80. (In the harmless direction at 3% it is 0.6-1.7% at 10 writers and 0 from 20.)
- **Stretch direction (true cone-hanging drawing):** at 7%, the path-alone answer is close to a coin toss
  (20-54%) at every group size, while the dated answer is right.

[F2] **Counting a disagreement as no answer** (#74's pick, recomputed by the reviewer from the run's joints and
checked by the owner; §4.4): 3% passes in every form from 20 writers; the 5% squeeze of distance toward the surface
fails at every size, 80 included (only 20 of 25 groups answer); 7% fails in both directions at every size. So under
that pick the dangerous direction's limit is 3% from 20 writers in every form (5% for height from 20, and for
distance about the middle from 40; distance toward the surface stays at 3% up to 80), and the other direction's is
5% at every size.

[F1] **What these tolerances are measured against.** The squeeze here is relative to the cone's own scale, which
the synthetic world knows. For real text, #77 found that reference passages at declared places can put every reader
on one shared scale and remove a squeeze between a reader and that scale, but cannot show that the declared ratio
of distance to height is the cone's own. Any error in that declared ratio is a shared squeeze of exactly the kind
measured here: it counts in full against the same tolerance, and the reference passages cannot see it. Whether a
reader can be brought to 3% also depends on the reader: #77 found the present whole-step reader does not get there
(its squeeze can be known only to about 5-8% at best).

## 2. What was run

As frozen in predictions.md §0 and the docstring of squeeze75.py (committed at 33c82f9):

- **Stands.** #64's default pool on #64's keys (prefix rm64): the same 2,000 stands, paces, noise-free records
  and blur draws (0.01 in height and in departure) as #64 and #73. Four looks, three windows per stand.
  Every condition sees the same stands and blur draws.
- **Groups.** 10, 20, 40, 80 writers: 200, 100, 50, 25 nested groups per truth. **How 80 was drawn:** group t of
  80 is groups 2t and 2t+1 of 40 together. These are #64's stands with #64's keys: no new stand, no resampling,
  no overlap within a size.
- **Squeezes.** f ∈ {0.97, 1.03, 0.95, 1.05, 0.93, 1.07}, on departure and on height.
  - **Anchored** (#73's family d): x → f x, about the surface or the floor.
  - **Centred** (the reviewer's probe): x → c0 + f (x − c0), with c0 = 0.54 (departure) or 0.511 (height). Both
    come from #73's plan-output.txt, a noise-free pre-run quantity.
  - Height is then clipped to [0, 0.999] and axis distance to ≥ 0. No axis clip fired. 69 looks fall below
    height 0 through the blur alone, as in #73; centred height factors clip 0-210 looks (results75.json "clips"; the centred
    height squeezes × 0.95 and × 0.93 clip none) [F5].
- **Decision.** v2.1's stand-by-stand family at the check blur × 1.25, condition (a) off, as #73 ran (shared73's
  decide, unchanged). The dated answer governs; the path-alone answer is beside it. Per group, the full 3 × 3
  joint of the two answers is kept, so disagreement rates are exact (#73 had only lower bounds).
- **Not run in this design:** a second reader or any detection test; the landing-only answer.
- **Order and budget.** Generation; base; the three gate cells; then factors from the inside out (3%, 5%, 7%),
  under a 37-minute dispatch cap. **No stage was cut.** All 26 scoring stages completed (27-37 s each).

## 3. Gates and self-tests

- **Counting-rule self-test:** all seven adversarial tables gave the required verdict (run-output.txt).
- **G-a:** base reproduces #64's `D|gauss|0.01|n3|x1.25|PS|all|N10/N20/N40` exactly.
- **G-r:** anchored departure × 0.95 and × 1.05, and the reviewer's centred departure × 0.9, reproduce
  review-probe-rev73.json's decision fields at N = 10, 20, 40 exactly. This also checks that the centring patch
  is the reviewer's.
- **GATES all true; interpretable: True.** The same four gates also passed in the precheck before the predictions.

## 4. Results

### 4.1 The tolerance table

The largest squeeze such that **every drawing** meets the counting rule at it and at every smaller run squeeze in
the same direction. "none" means 3% already fails. "≥ 7%" means everything run counts.

| direction | centre | 10 writers | 20 | 40 | 80 (25 groups) |
|---|---|---|---|---|---|
| departure squeezed | surface | none | 3% | ≥ 7% | ≥ 7% |
| departure squeezed | middle (0.54) | none | none (5 of 99) | 5% | ≥ 7% |
| height stretched | floor | none | 5% | ≥ 7% | ≥ 7% |
| height stretched | middle (0.511) | none | 5% | ≥ 7% | ≥ 7% |
| departure stretched | surface | ≥ 7% | ≥ 7% | ≥ 7% | ≥ 7% |
| departure stretched | middle | ≥ 7% | ≥ 7% | ≥ 7% | ≥ 7% |
| height squeezed | floor | ≥ 7% | ≥ 7% | ≥ 7% | ≥ 7% |
| height squeezed | middle | ≥ 7% | ≥ 7% | ≥ 7% | ≥ 7% |

The tolerance is set by the tent in every case: wherever the rule fails, it is the tent's own row that fails. The
first three rows are the binding direction.

**Knife edges.** These cells sit at or next to the 5% line, and one group either way flips them:

- At 20 writers: the centred 3% departure squeeze (5 of 99, 5.05%, fails) and the reviewer's anchored 5%
  departure squeeze (5 of 99, fails).
- At 10 writers: the base tent itself (7 of 178; the rule allows 8).

**Scope of the 40-writer column [F6].** It holds for the two centres tried and no added shift. #73's review showed
that a shift and a squeeze compound. The reviewer's case here (review.md item 9): a 7% distance squeeze toward the
surface plus a 0.02 shift away from it (d → 0.93 d + 0.02) fails the tent at 40 writers (5 of 50 wrong, 10%; the
two answers differ in 26 of 50 groups, 52%) and counts at 80 (0 of 25 wrong; they differ in 19 of 25). A 3% squeeze plus the same
shift gives tallies identical to the centred 3% cell: it fails at 20 writers by one group (5 of 99) and counts at 40
and 80, with no disagreement at 40.

**Resolution at 80.** "Counts" at 80 writers means named in at least 23 of 25 groups and never wrong. The
Clopper-Pearson 95% upper bound for 0 of 25 is 13.7%. So "≥ 7% at 80" says the error per group of 80 is below
about 14% with 95% confidence, not that it is below 5%. Every 3-7% cell has 0 wrong of 25 at 80. The cell that
would need checking with more groups is the centred departure squeeze at 7%, which had 14% wrong at 40.

### 4.2 Dated error, path-alone error and disagreement, binding direction (true tent)

Per cell: % of named groups at 10 / 20 / 40 / 80 writers. "Differ" means the dated and path-alone answers named
different drawings. All wrong dated answers name the cone-hanging drawing (the sweep), in 100% of cells with ≥ 5
wrong.

| setting | dated wrong % | path-alone wrong % | the two differ % |
|---|---|---|---|
| no squeeze (base) | 3.9 / 1.0 / 0 / 0 | 7.9 / 2.0 / 0 / 0 | 7.3 / 1.0 / 0 / 0 |
| departure × 0.97, surface | 8.5 / 3.0 / 0 / 0 | 20.9 / 8.1 / 2.0 / 0 | 12.4 / 5.1 / 2.0 / 0 |
| departure × 0.95, surface | 13.1 / 5.1 / 0 / 0 | 42.3 / 33.3 / 30.0 / 20.0 | 29.1 / 28.3 / 30.0 / 20.0 |
| departure × 0.93, surface | 24.1 / 12.1 / 2.0 / 0 | 57.5 / 64.6 / 64.0 / 76.0 | 36.8 / 52.5 / 62.0 / 76.0 |
| departure × 0.97, middle | 10.7 / 5.1 / 0 / 0 | 19.8 / 7.1 / 0 / 0 | 10.2 / 4.0 / 0 / 0 |
| departure × 0.95, middle | 16.6 / 9.1 / 2.0 / 0 | 37.1 / 27.3 / 14.0 / 4.0 | 22.9 / 22.2 / 16.0 / 4.0 |
| departure × 0.93, middle | 36.8 / 28.3 / 14.0 / 0 | 51.7 / 57.6 / 54.0 / 68.0 | 29.9 / 35.4 / 40.0 / 68.0 |
| departure × 0.9, middle (reviewer's case) | 72.3 / 73.7 / 78.0 / 76.0 | 83.8 / 88.9 / 96.0 / 100 | 17.3 / 19.2 / 18.0 / 24.0 |
| height × 1.03, floor | 7.8 / 2.0 / 0 / 0 | 18.4 / 7.0 / 0 / 0 | 10.6 / 5.0 / 0 / 0 |
| height × 1.05, floor | 9.5 / 3.0 / 0 / 0 | 30.2 / 15.0 / 10.0 / 0 | 21.8 / 14.0 / 10.0 / 0 |
| height × 1.07, floor | 9.9 / 6.0 / 2.0 / 0 | 46.4 / 42.0 / 38.0 / 32.0 | 36.5 / 36.0 / 36.0 / 32.0 |
| height × 1.03, middle | 8.4 / 2.0 / 0 / 0 | 18.4 / 7.0 / 0 / 0 | 10.1 / 5.0 / 0 / 0 |
| height × 1.05, middle | 9.5 / 3.0 / 0 / 0 | 33.5 / 19.0 / 10.0 / 0 | 25.1 / 18.0 / 10.0 / 0 |
| height × 1.07, middle | 11.0 / 7.0 / 2.0 / 0 | 48.1 / 49.0 / 42.0 / 36.0 | 37.0 / 42.0 / 40.0 / 36.0 |

- **Who is right when they differ [F3].** Nearly always (98%) the dated answer is right and the path-alone answer
  wrong. Over the whole 3-7% grid, the dated answer is the wrong one in 39 of the 1,755 groups in which the two
  differ. These 39 are spread over 21 cells (truth and group size) in 14 settings: 16 in the centred departure
  × 0.93, 5 in the centred × 0.95 (one at 40 writers), 3 in the anchored × 0.93, 1-2 in each of the others, and
  none at 80 writers. The base has 3 such groups at 10 writers.
- **Other truths in these cells.** The own-distance drawing (the sector) and the cone-hanging drawing keep their
  base rows. The sector is wrong in at most 2 groups in any cell.
- **The disagreement does not always shrink with more writers.** At 5% toward the surface it stays at 20-30%.
  At 7% it grows to 68-76% (departure) and stays at 32-36% (height). The path-alone answer's own error rises
  with more writers where the shared squeeze already outweighs its margin.

### 4.3 The other direction (true cone-hanging drawing is the one pushed)

| setting | sweep dated wrong % | sweep path-alone wrong % (= differ %) | tent dated wrong % |
|---|---|---|---|
| departure × 1.03, surface / middle | 0 / 0 / 0 / 0 | 1.0 / 0 / 0 / 0 | 1.1 / 1.0 / 0 / 0 |
| departure × 1.05, surface | 0 / 0 / 0 / 0 | 15.5 / 5.0 / 0 / 0 | 0.6 / 1.0 / 0 / 0 |
| departure × 1.05, middle | 0 / 0 / 0 / 0 | 8.0 / 1.0 / 0 / 0 | 0.6 / 1.0 / 0 / 0 |
| departure × 1.07, surface | 0.5 / 0 / 0 / 0 | 53.0 / 52.0 / 52.0 / 52.0 | 2.8 / 1.0 / 0 / 0 |
| departure × 1.07, middle | 2.0 / 0 / 0 / 0 | 34.5 / 33.0 / 32.0 / 20.0 | 2.2 / 1.0 / 0 / 0 |
| height × 0.97, both centres | 0 / 0 / 0 / 0 | 1.0 / 0 / 0 / 0 | 1.7 / 1.0 / 0 / 0 |
| height × 0.95, floor / middle | 0 | 12.0 / 2.0 / 0 / 0; 14.5 / 4.0 / 0 / 0 | 2.3 / 1.0 / 0 / 0; 1.7 / 1.0 / 0 / 0 |
| height × 0.93, floor | 0.5 / 0 / 0 / 0 | 41.0 / 43.0 / 32.0 / 32.0 | 2.8 / 2.0 / 0 / 0 |
| height × 0.93, middle | 0.5 / 0 / 0 / 0 | 51.0 / 50.0 / 54.0 / 48.0 | 2.8 / 2.0 / 0 / 0 |

- The path-alone answer's wrong groups name the tent. At 7% it is near a coin toss and does not improve with more
  writers.
- The tent's few wrong groups here split between the sector and the sweep (e.g. height × 0.93 at 10 writers:
  4 sector, 1 sweep).
- A reading, not tested: a flat rate of about 50% at every group size says the path-alone answer's pooled margin
  for a true cone-hanging drawing sits at about zero at 7%.

### 4.4 If a disagreement counts as no answer (#74's pick) [F2]

Recomputed from the committed 3 × 3 joints (the reviewer's review-probe-joint.py; checked by the owner with the
same arithmetic): a group answers only when the dated and path-alone answers agree, and is wrong only when they
agree on a wrong drawing. The counting rule is unchanged. Tolerance as in §4.1:

| direction | centre | 10 writers | 20 | 40 | 80 (25 groups) |
|---|---|---|---|---|---|
| departure squeezed | surface | none | 3% | 3% | 3% |
| departure squeezed | middle | none | 3% | 5% | 5% |
| height stretched | floor or middle | none | 5% | 5% | 5% |
| departure stretched | surface or middle | 5% | 5% | 5% | 5% |
| height squeezed | floor or middle | 5% | 5% | 5% | 5% |

- **The 5% distance squeeze toward the surface fails at every size, 80 included.** At 40 only 35 of 50 tent groups
  answer (70% < 80%); at 80, 20 of 25 answer, and 0 wrong of 20 has an upper bound of 16.8% > 15%.
- **7% fails in both directions at every size.** In the harmless direction the cone-hanging drawing goes
  unanswered about half the time: under departure × 1.07 toward the surface it answers in 95 of 200, 48 of 100,
  24 of 50 and 12 of 25 groups. Height × 0.93 answers it in 17 (floor) and 13 (middle) of 25 at 80. Centred
  departure × 1.07 answers it in 20 of 25 at 80, which fails on the bound.
- **3% passes in every form at 20, 40 and 80 writers**, including the centred 3% squeeze, which fails the dated
  answer alone at 20. At 40 writers and 3% the most groups lost to a disagreement is 1 of 50 (departure × 0.97
  toward the surface: 49 of 50 answer).
- So the drafted pick (3%, at least 40 writers) holds under the combined rule. 5% would not, for the squeeze toward
  the surface. #77 also notes that the one anchor whose place is known without a declaration, the 1787 text at
  distance 0, turns any leftover squeeze into one pulled toward the surface, the form that fails here [F1].

## 5. Predictions held / missed

Applied mechanically by check75.py (check-output.txt).

| | prediction | verdict |
|---|---|---|
| P0 | all four gates pass | **held** |
| P1 | the tent's failure factor, 32 cells | **27 held, 5 missed**. Lean cells: 6 held, 3 missed. Misses: departure squeezed toward the surface, 40 writers (the tent holds to 7%; I said it fails at 7%). Departure squeezed about the middle, 20 writers (fails at 3% by one group; I said 5%) and 80 writers (holds to 7%; I said fails at 7%). Height squeezed, both centres, 10 writers (holds to 7%; I said fails at 5%). |
| P2 | the tolerance table, 32 cells | **27 held, 5 missed** [F4] (lean: 8 held, 2 missed). check75.py scored 26/6 because it compared strings: the anchored departure squeeze at 80 writers was predicted "7% (lean)" and measured "≥ 7%", which is the same outcome since 7% is the largest factor run (predictions §2 says the same, "not within 7%"). The 5 misses: departure squeezed toward the surface at 40 (≥ 7% against 5%); departure squeezed about the middle at 20 (none against 3%) and at 80 (≥ 7% against 5%); height squeezed, both centres, at 10 (≥ 7% against 3%). The binding direction at 10 writers (none) and at 20 for height (5%) held. The other direction (≥ 7% from 20 writers) held. |
| P3 | 80 writers rescue 5% in all eight 5% settings | **held** |
| P4 | dated error within ±5 / ±5 / ±4 / ±8 points | **111 of 114 held**. Missed: departure × 0.93 at 40 writers (2% against 8%), centred × 0.93 at 40 (14% against 21%) and at 80 (0 against 12%). |
| P5 | path-alone error within ±10 (±16 at 80) | **70 of 90 held**. Misses: on the stretch side I predicted the cone-hanging drawing's path-alone error would climb toward 80%; it sits at 20-54% and is flat (17 cells). Also: centred × 0.93 at 80 (68% against 46%), height × 1.05 at 20 (15% against 27%), centred departure × 1.05 at 10 (8% against 31%). |
| P6 | wrong groups go to the stated drawing (≥ 80%); sector wrong ≤ 2 groups | **held** (22 of 22; sector max 2) |
| P7 | disagreement within 5 points of (path-alone − dated) | **115 of 117 held** (missed: centred × 0.93 at 10 and 20, where the dated answer is sometimes the wrong one). Headline "≥ 20% at 10-40 and ≥ 10% at 80, at 5% in the binding direction": **held only for departure squeezed toward the surface**; **missed** for the other three, where the disagreement falls to 4%, 0% and 0% at 80. |
| P8 | centred height within ±3 points of anchored height | **held** (largest difference 1.1 points) |
| P9 | runtime 14-20 min, no cut | **held** (16.3 min, no cut) |
| beside | centred departure × 0.9 at 80: 80-95% wrong | **missed**, just: 76% (19 of 25) |

What the misses say:

- **More writers help more than my one-line model said, between 3% and 7%.** The model's error should fall like
  Φ(−Δ√N) with a fixed margin. At 7% the dated error fell faster than that (departure toward the surface: 24 →
  12 → 2 → 0). A reading, not tested: the margin itself grows with group size, because the checks keep a larger
  share of informative writers when there are more of them, or because a few writers carry most of the evidence.
  Either way, the binding-direction tolerance at 40 and 80 writers is looser than predicted.
- **Centring hurts at 3% more than predicted** (5 of 99 at 20 writers against 3 for the anchored squeeze). The
  centred × 0.93 cell is closer to the reviewer's centred × 0.9 than the model said at 10-20 writers. It then
  recovers fully at 80, where the × 0.9 case does not.
- **The path-alone answer under a stretch does not drift to a wrong win.** It parks near a coin toss. My
  linear-in-ε model for it was wrong in shape.

## 6. What this establishes and what it does not

**Establishes (in the declared synthetic system only, on #64's default pool, blur 0.01, four looks, the
stand-by-stand family with condition (a) off; every tolerance is relative to the cone's own scale, which only the
synthetic world knows [F1]):**

- **The binding direction.** A shared squeeze of distance against height in that direction (distance shrunk, or
  height grown) has a tolerance that grows with group size: none at 10 writers; 3% at 20 (toward the surface; a
  knife edge, and failing by one group when centred); 5% at 40 for the two centres tried with no added shift [F6];
  and up to 7% at 80 within the 25-group resolution.
- **The other direction.** Stretching distance, or shrinking height, is harmless on its own [F2]: the dated answer
  tolerates it to 7% at every group size, 10 included. If a disagreement counts as no answer, its limit is 5%.
- **The centre.** It matters for distance squeezes (the middle is worse, through the added shift away from the
  surface) and not for height.
- **Up to 7%, more writers win.** In every 3-7% setting the dated answer's error for the drawing the squeeze pushes
  falls with group size and reaches 0 of 25 at 80 [F5]. The reviewer's 10% squeeze about the middle does not fall (72-78% at every size). So
  the point where a shared squeeze stops being outvoted by more writers lies between 7% and 10% for a
  middle-centred distance squeeze.
- **The path-alone answer.** It fails much earlier, and its disagreement with the dated answer, now measured
  exactly, depends strongly on the setting. Under #74's proposed "count a disagreement as no answer":
  - a 3% squeeze in the dangerous direction costs 10-12% of honest tent groups at 10 writers, 4-5% at 20, 0-2% at 40 and none at 80;
  - a 5% squeeze toward the surface costs 20-30% at every size up to 80, and fails the counting rule at every
    size [F2];
  - a 7% squeeze costs 32-76%, growing with size in two settings; in the other direction 7% leaves a true
    cone-hanging drawing unanswered about half the time [F2].
  Under that rule the dangerous direction's limit is 3% from 20 writers in every form (higher for some forms) and
  the other direction's is 5% (§4.4).

**Does not establish:**

- **Anything about any real reader, conversion or text.** This is a synthetic run. Its speeds come from the
  declared synthetic law Will agreed to, and the dated answer rests on that choice (W-033). W-030's recorded
  scope, word for word from `theory/APPROVALS.jsonl`:

  > Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

- **That reference passages can deliver these tolerances [F1].** #77 found that passages at declared places remove
  a squeeze between a reader and the declared scale but cannot show that the declared ratio of distance to height
  is the cone's own. An error in that declaration is invisible to them and counts in full against the tolerance
  here. Whether a reader reaches 3% depends on the reader; #77 found the present whole-step reader does not.
- **Shifts other than the reviewer's one case** (0.02 away from the surface, on 3% and 7%) [F6].
- **A 5% error bound at 80 writers.** With 25 groups per drawing, "counts at 80" bounds the error per group only
  below about 14%.
- **Anything between 7% and 10%, beyond 80 writers, or about other centres.** Only two centres were tried: the
  surface or floor, and the pool's mean.
- **Other squeeze shapes.** No curved squeezes, no shift-plus-squeeze grid, and no squeeze of both coordinates
  at once.
- **Detection.** No second reader and no anchors were simulated. #73 showed a second reader is not a reliable
  check on scale. #77 (anchors) is the separate piece of work for that.
- **Independence across conditions.** Every condition shares stands and blur draws, so the comparisons between
  conditions are paired, not independent repeats.
- **Adoption.** Nothing is adopted. The counting rule and the stand-by-stand checks are #64's proposals. #74's
  "disagreement as no answer" is a proposal, not a rule.

## 7. A line for Will (plain words), with the head's pick [F1, F2]

> Every reader can make the same mistake on every page: reading every distance from the surface, or every height,
> a few percent too small or too large. On made-up data we tried 3%, 5% and 7%, both ways, with groups of 10, 20,
> 40 and 80 writers.
>
> **One direction is harmless on its own and one is not.** If distances come out too large compared with heights,
> the answer that uses the timing still names the right drawing at 7%, even with only 10 writers. But the answer
> from path shapes alone then goes wrong for the drawing that hangs copies of the cone below each cell. So if we
> count a disagreement between the two answers as no answer (the earlier proposal), that drawing goes unanswered
> about half the time at 7%, and the safe limit that way is 5%. If distances come out too small compared with
> heights (or heights too large), a true tent starts being called the drawing that hangs copies of the cone. With
> 10 writers even a 3% mistake is too much. With 20 writers 3% is just acceptable, and only when the mistake pulls toward the surface (a 3% squeeze centred in the middle fails at 20 by one group). With 40 writers 5% is
> acceptable as long as there is no other shift on top. With 80 writers everything up to 7% passed, but we only had
> 25 groups of 80, so that is weaker than it sounds. If a disagreement counts as no answer, a 5% mistake toward
> the surface fails at every group size, 80 included; 3% passes from 20 writers on.
>
> **What reference passages can and cannot do.** Passages placed at agreed places can bring every reader onto one
> shared scale, so a reader who squeezes distances more than the others, or more today than yesterday, is
> corrected. They cannot show that the agreed ratio of distance to height is the cone's own. That ratio is our
> declaration. Any error in it is exactly the kind of mistake measured here, it counts in full against the 3%, and
> no passage can reveal it. And getting a reader to within 3% depends on the reader: the reader we have now, which
> scores in whole steps, does not get there.
>
> **The head's pick:** demand that the blur study show heights and distances from the surface on one scale to
> within 3%, shown with reference passages at declared places; pool at least 40 writers per group; use a reader
> finer than whole steps; and name the ratio of distance to height as a declaration of ours, whose error the
> passages cannot see. At 40 writers and 3%, the test meets our standard with room to spare, also when a
> disagreement counts as no answer, which then costs at most one honest group in fifty. 5% would be enough for the
> timed answer alone from 40 writers, but not if disagreements count as no answer.

Question for Will, if the head puts it: "Should the blur study have to show, using reference passages at agreed
places, that heights and distances from the surface are on one scale to within 3%, with at least 40 writers in each
group and a reader finer than whole steps, accepting that the ratio of distance to height itself stays our
declaration, which the passages cannot check?" It belongs with the earlier question about counting a disagreement
between the timed and path-only answers as no answer, since the 3% figure is set by that interaction.

## 8. What was not run

- Factors between 0.9 and 0.93 or 1.07 and 1.1, and beyond 80 writers. More than 25 groups of 80, which would
  need new stands: the brief said to reuse #64's.
- Squeezes about other centres, curved squeezes, shift-plus-squeeze grids, and both coordinates squeezed at once.
  (The reviewer ran one shift-plus-squeeze case, 0.02 on 3% and 7%; §4.1 [F6].)
- Any error in the declared ratio of distance to height, and any real reader's calibration: #77's scope [F1].
- The detection arm (second reader) and anchors or calibration (#77's scope).
- Condition (a) applied in the decision; blur 0.03; the surface-heavy and floor-heavy pools; other decision
  families; the landing-only answer.
- Independent repeats on fresh stands (all cells share #64's stands and blur draws).
- `python -m pytest package/tests`: not run, because `package/` was not touched.
- No independent review yet.
- *Status correction (2026-10-29, tracker #104):* reviewed by starscream (review.md, b056fd3: pass with changes, 7 findings); errata at f13b40a; recheck at f9d779a (all on main).

## 9. Runtime and reproduction

- **Precheck** (gates only, before the predictions): 207 s, 2026-10-27 19:29:32 to 19:32:59 CDT.
- **Run:** 19:35:55 to 19:52:12 CDT, process wall 977.3 s (16.3 min), 3,812 s user CPU; 644 MB is the largest single process's maximum resident set
  (/usr/bin/time on macOS reports a maximum over the children, not a sum); the total footprint of the parent and
  4 workers was not measured [F7].
  Generation took 99 s, then 26 scoring stages of 27-37 s; tallies and print about 6 s. Cap 37 min, not reached;
  no stage cut.
- **check75.py** (sha256 ebff0027e90c65a1…): under 2 s.

Reproduce (from an empty working directory; standard library only; the sector grid must hash to 5ec09901ab51…):

```bash
RUN=<worktree>/records/runs/20261027-squeeze-tolerance
/usr/bin/python3 -u $RUN/squeeze75.py precheck   # gates only
/usr/bin/python3 -u $RUN/squeeze75.py run        # writes $RUN/results75.json; ~16 min on 4 workers
/usr/bin/python3 $RUN/check75.py                 # tables and prediction scoring from results75.json
```

tracker #75.
