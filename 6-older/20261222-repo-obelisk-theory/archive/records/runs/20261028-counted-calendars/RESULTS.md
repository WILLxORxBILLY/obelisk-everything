# Results: the counted calendars (tracker #87)

```text
tracker: #87   owner: quintus-prime   reviewer: as the issue names (never the owner)
worktree: .claude/worktrees/obelisk-head-2-a53011
predictions and script: committed by the head at e096aff BEFORE the run (predictions.md sha256 49e66abe…,
  counted87.py git blob 328af714…). The run printed e096aff as HEAD and as the commit that last touched
  predictions.md, with the same sha256 and blob.
run: 2026-10-28 03:08:20 to 03:38:02 CDT, /usr/bin/python3 -I 3.9.6 (resolves to the Command Line Tools python3),
  4 workers, an empty scratch working directory, sector grid blob 5ec09901ab51 (asserted), #82's stands82.json
  blob b48c5388 (asserted). The only uncommitted files the run reported were its own outputs (run-output.txt,
  start-time.txt, time-output.txt).
outputs: run-output.txt (printed tables), results87.json (every tally), stands87.json (per stand, calendar and
  world: pass, Δ_b, Δ_c, first-held look; a plain data file with no tracker field), start-time.txt, time-output.txt.
  Written after the run started:
  - score87.py: written while the run was in progress, before results87.json existed. It reads the ranges and
    entries of predtables-output.txt and the hand ranges of predictions.md §3, and scores results87.json.
    Output: score-output.txt.
  - probe87-t66.py: written after the run, not pre-registered (§4.1). Output: probe87-t66-output.txt.
status: complete. Synthetic pilot. Nothing is adopted. The drawing rule stays unselected (tracker #8). #86's
  look-counting rule (AMENDMENT-DRAFT.md) stays NOT IN FORCE; it only chose which calendars to try.
first version: committed by the head at d459080.
review: starscream, review.md committed at 67f8100: PASS WITH CHANGES, 9 findings (F1 major, F2-F4 moderate,
  F5-F9 minor). The full 960-stand rerun reproduces stands87.json byte for byte and results87.json key by key
  (all but the preamble and the wall time). Reviewer probes (written during the review, not committed in
  advance) are beside this file as review-probe-*.
this version: findings F1-F9 applied in RESULTS.md only, with no rerun; predictions.md, counted87.py,
  results87.json, stands87.json and score-output.txt are unchanged (no count changed, so score87.py was not
  rerun). Each change is marked [F1]-[F9]. The pick in §7 is the head's, replacing the owner's draft.
```

## 1. In plain words

#86 wrote out the rule that decides which of a writer's dated essays count as separate looks. Under the head's
leaning version (leave out a first essay whose silence is at least three times every later silence), the
corpus's runs take on new calendars. This run put #78's made-up writers on those calendars. They were the same
writers with the same noise on every calendar, and the test was told the dates.

**The calendars:**
- **Madison on the size of the House.** His lone first essay is left out, so five essays remain, in eight days
  (gaps 1 : 3 : 3 : 1).
- **Four real runs whose longest silence is half to two thirds of the run** (#86 counted 8 of 15 such runs and
  no simulation had tried the band):
  - Hamilton on Article II section 2, six essays (3 : 11 : 1 : 6 : 1);
  - Hamilton on armies once his lone first essay is left out, which has the same shape as Brutus on Article III
    section 2 (four essays, 1 : 2 : 1);
  - Hamilton on Article I section 3, four essays with a silence, two essays a day apart, and a silence
    (107 : 1 : 81);
  - Hamilton on the necessary-and-proper and supremacy clauses (the same four essays as Article VI;
    3 : 8 : 21).
- **Even spacing at four, five and six essays**, for comparison.

Each calendar keeps its real gaps in proportion, spread over the same total time as evenly spaced essays of the
same count (#82's convention). [F1] That convention also decides how much of a writer's time a run covers: it
counts each essay as one more equal step of his time, whatever the dates say. So every comparison below between
runs of different lengths, and Madison's burst, depends on how days become the rule's time, which nothing has
fixed.

**What it found.**
- **The middle band is not one thing.**
  - **Six essays, Article II section 2: failed the strict test on one borderline group cell; writer by writer
    nearly free** [F4]. Writers heading straight for a place of their own are caught 92-97% of the time against
    94-99% with even spacing. Honest writers are wrongly flagged 1.2 / 3.4 /
    3.6% across the three drawings.
    - Groups tell eight of the nine settler kinds from honest groups at 20 writers and all nine at 40.
    - The one miss: at 20 writers, half the group stoppers on the sector's path, 75% of groups were flagged
      against the 80% fixed in advance (even spacing: 85%). The frozen test "this calendar costs nothing"
      therefore fails on that one cell, the cell named in advance as the risk.
  - **Four essays, 1 : 2 : 1 (armies; Brutus's Article III run): costs.** Straight settlers along the sweep's
    path are caught 38% of the time against 61% with even four essays (same writers: 64 → 38%). In groups, at 20
    writers they separate only one kind; even four essays separate two.
  - **Four essays, 107 : 1 : 81 (Article I section 3): costs nothing.** It catches as many settlers as even
    spacing or more: straight settlers along the sweep's path 76% against 61%. This holds although its longest
    silence is a larger share of the run than the 1 : 2 : 1 calendar's.
  - **Four essays, 3 : 8 : 21 (necessary and proper): costs, on three weak strata** [F3]. Honest writers under the
    sector were wrongly flagged 8.8% of the time here (bound 7.5%). That is not a property of the calendar: on
    2,400 fresh stands the reviewer found 6.2%, against 6.3% for even four essays. The slowing drifter is caught
    less often (79 against 93%, about one standard error below its line). The counting rule fails at 40 writers on
    one wrong group in 24. No verdict changes; the "costs" was predicted.
- [F1] **Under the convention, longer runs see more; but that is the convention, not the essays.** With even
  spacing, four essays separate 2 of the nine kinds in groups of 20 and 6 in groups of 40; five essays 7 and 9;
  six 9 and 9. The convention gives six essays five steps of the writer's time and four essays three. The
  reviewer spread six essays evenly over the same three steps as four (review-probe-p6, writers only, 480 fresh
  stands, not pre-registered). They caught **fewer** straight settlers than the four (35 / 34 / 71% along the
  sector's, sweep's and tent's paths, against 51 / 61 / 87%), and passed no more writers. In this system it is
  the time the essays are taken to cover that the test sees.
- **Madison's burst read as five essays behaves almost like five evenly spaced essays.**
  - It separates 7 of the nine kinds at 20 writers and 8 at 40, against #82's six-essay reading of the same run,
    which separated none.
  - The one loss is the slowing drifter, who passes the motion checks less often (31 against 51%). His groups
    are therefore separated at 40 writers with even spacing but not with Madison's burst.
  - **This rests on the convention.** It treats Madison's eight days as long enough to show his movement, like
    any other five essays. On #82's frame for his whole run, the same eight days are under half of one even step.
    [F5] A settler then covers 2% of its way in them if it has been settling since the set-aside essay, and 20%
    (settling at 0.6 a step) or 9% (at 0.8) if its motion starts at the first burst essay, against 87% and 59%
    under the convention. Setting the one essay aside multiplies the burst's rule time by nine. These shares
    follow from the equations; what the checks would see at that frame was not run.

All of this is about made-up writers moving by our declared rule. It says nothing about whether real writers
settle or move that way.

## 2. What was run

Exactly as frozen in predictions.md §1 and counted87.py's docstring.
- **Stands.** 960 on fresh keys cc87, in two blocks of 480. Both completed: 48 groups at N 20, 24 at N 40 and 96
  at N 10. The claims are decidable (24 ≥ 23 groups at N 40).
- **Calendars.** E4, T50 (1 : 2 : 1), T57 (107 : 1 : 81) and T66 (3 : 8 : 21) at four looks; E5 and B5
  (1 : 3 : 3 : 1) at five; E6 and S50 (3 : 11 : 1 : 6 : 1) at six. A calendar with n windows spans n even
  intervals. E4 and E6 are six78.stand_job unchanged; the rest are arm87, uneven82's calendar arm copied with
  three declared changes.
- **Checks at four windows**, declared in predictions §1.3: G1 against χ²₉₉(6), G2 per six, and the rest
  unchanged.
- **Thresholds.** Recalibrated per calendar on the same 4,000 calibration stands (ca87). Link arms: A4 and A6
  (#78's thresholds on E4's and E6's stands).
- **Group rules.** R_set, separation and the counting rule are #76's and #78's, unchanged. The claims are
  uneven82.spacing_claim, each calendar against the even control of its own look count.

## 3. Gates

- **Gate 1 (self-tests): PASS.** uneven82's self-tests ran unchanged, including six78's and settler76's. This
  file's own: calendars and shares; the dated settle and line at three, four and five windows; the even
  identities; G1 at four windows; pairing; the band claim; the adversarial claim tables.
- **Gate C1 (the control against #82): PASS, 60 of 60 stands, 84 s.** On #82's run stands su82 500010 + 20 j:
  - six78.stand_job's four- and six-look (pass, Δ_b, Δ_c) and first-held looks equal #82's committed
    stands82.json E4 and E6 bit for bit, for every world: **the even control reproduces #82's even numbers**;
  - arm87 at #82's Hamilton and Madison calendars equals stands82.json's H6 and M6 bit for bit: **the
    five-window reading equals #82's where look counts coincide**;
  - arm87 at even gaps at three and five windows equals six78.stand_job in every stand statistic.
- **Gate 3: PASS.** The copied rule fit equals the scored best, and S_c ≤ S_a ≤ S_a(v2.1 grid). Asserted on every
  stand, world and calendar.
- **Gate 4: PASS on 48 of 48 checked stands.** six78's identity, and arm87 at even gaps against E4 and E6 bit for
  bit.
- **Nothing was cut.** Block B ended at process +1,764 s, 276 s before the dispatch cap.

## 4. Results

### 4.1 Honest writers wrongly called settlers (passing on their own)

| arm | tent | sector | sweep |
|---|---|---|---|
| E4 (even, 4) | 1.0% (3 of 300) | 5.0% (20 of 401) | 3.2% (30 of 930) |
| T50 (1 : 2 : 1) | 0.8% (2 of 240) | 6.8% (23 of 339) | 2.4% (22 of 905) |
| T57 (107 : 1 : 81) | 1.8% (6 of 334) | 4.8% (20 of 419) | 4.3% (40 of 935) |
| T66 (3 : 8 : 21) | 3.6% (8 of 220) | **8.8% (31 of 351)** | 4.4% (40 of 911) |
| E5 (even, 5) | 1.2% | 3.9% | 3.4% |
| B5 (1 : 3 : 3 : 1) | 0.9% | 3.8% | 3.6% |
| E6 (even, 6) | 0.9% | 4.4% | 3.2% |
| S50 (3 : 11 : 1 : 6 : 1) | 1.2% | 3.4% | 3.6% |
| A4 / A6 (#78's) | 1.0 / 0.9% | 4.7 / 4.4% | 3.0 / 3.4% |

**T66's sector rate is a miss** (predicted 1.2-7.2%; calibration 4.2% on 1,441 passing stands). The probe
(probe87-t66.py, written after the run, not pre-registered) recomputed the calibration job on all 351 run stands
and got the run's values bit for bit, so the pipeline is the calibration's. The excess lies in the stands:
- 18 of the 31 are flagged by each test;
- they are spread over both blocks (12 and 19);
- 14 of them are also flagged under E4 and 16 under T50.

[F3] **It is not a property of 3 : 8 : 21, and "sampling" was the wrong explanation.** Against calibration the
run's 31 of 351 is about four standard errors high, which sampling does not explain. The reviewer showed the
converse of the probe too: the committed calibration job reproduces calib87.json on the calibration keys
(review-probe-p3). On 2,400 fresh stands (review-probe-p4, keys rv87) the sector false rates at the frozen
thresholds are E4 6.3%, T50 6.6%, T57 5.1% and **T66 6.2%**, against calibration's 4.5, 4.6, 4.6 and 4.2%. So:
- T66's excess over even four essays belongs to this run's writers, not to the calendar;
- every four-look calendar's frozen sector threshold runs above its calibration rate on fresh keys. The 97.5%
  point of Δ_c at four looks under the sector is unstable at these sizes, and calibration's came out low;
- claim stratum (i) under the sector is therefore a coin flip for every four-look arm (expected about 6%), not
  only for T50 and T57 as predictions P2 marked.

T66's "costs" rests on three weak strata: this false rate; the slowing drifter's catch (57 of 72, about one
standard error below its line of 83.1%); and the counting rule failing on one wrong group in 24. No verdict
changes: T66 fails as predicted.

### 4.2 Each writer on his own (960 stands per world; pass %, then catch % among passing)

| world | E4 | T50 | T57 | T66 | E5 | B5 | E6 | S50 |
|---|---|---|---|---|---|---|---|---|
| honest mover, tent / sector / sweep (pass) | 31 / 42 / 97 | 25 / 35 / 94 | 35 / 44 / 97 | 23 / 37 / 95 | 53 / 57 / 99 | 48 / 52 / 99 | 69 / 68 / 100 | 68 / 64 / 99 |
| straight → tent's path | 63 → 84 | 57 → 81 | 64 → 93 | 59 → 93 | 71 → 93 | 68 → 95 | 75 → 99 | 73 → 97 |
| straight → sector's path | 62 → 52 | 55 → 44 | 63 → 58 | 57 → 53 | 70 → 75 | 66 → 74 | 75 → 94 | 72 → 92 |
| straight → sweep's path | 64 → 61 | 59 → **38** | 65 → **76** | 60 → 65 | 72 → 86 | 68 → 87 | 76 → 99 | 74 → 97 |
| gentle → tent's path | 8 → 64 | 5 → 51 | 11 → 68 | 4 → 69 | 28 → 49 | 22 → 52 | 44 → 54 | 41 → **72** |
| gentle → sector's / sweep's path | 6 → 39 / 10 → 20 | 4 → 39 / 5 → 28 | 8 → 35 / 12 → 26 | 4 → 41 / 5 → 23 | 25 → 20 / 29 → 13 | 18 → 25 / 24 → 18 | 42 → 26 / 46 → 17 | 38 → 24 / 42 → 24 |
| stop on tent's path | 40 → 87 | 38 → 92 | 40 → 82 | 35 → 89 | 56 → 88 | 53 → 90 | 65 → 92 | 64 → 92 |
| stop on sector's path | 49 → 51 | 44 → 54 | 50 → 48 | 45 → 53 | 63 → 59 | 60 → 61 | 72 → 70 | 69 → 68 |
| stop on sweep's path | 83 → 76 | 82 → 76 | 81 → 76 | 83 → 76 | 84 → 85 | 84 → 85 | 84 → 91 | 84 → 91 |
| straight → random place | 66 → 68 | 55 → 64 | 66 → 75 | 57 → 75 | 82 → 81 | 77 → 81 | 90 → 92 | 85 → 91 |
| slowing drifter | 14 → 93 | 7 → 94 | 16 → 89 [F9] | 8 → **79** | 51 → 85 | **31** → 88 | 89 → 90 [F9] | **67** → 86 |

**The same writers, passing under the calendar and its control** (catch under the control → under the calendar):
- **T50 against E4.** Straight settlers 89 → 81, 54 → 44, **64 → 38**; stoppers 91 → 92, 53 → 54, 77 → 76;
  random place 69 → 64; gentle toward the tent's path 77 → 51 (43 writers).
- **T57 against E4.** Straight settlers 84 → 94, 52 → 59, **61 → 77**; stoppers 87 → 87, 50 → 50, 75 → 77; random
  place 67 → 75; slowing drifter 93 → 91.
- **T66 against E4.** Straight settlers 88 → 93, 54 → 53, 63 → 65; stoppers 95 → 89, 54 → 52, 76 → 76; **slowing
  drifter 94 → 75** (53 writers); gentle toward the tent's path 89 → 66 (38) [F9].
- **B5 against E5.** Every world within 5 points (straight 94 → 95, 76 → 74, 88 → 87; stoppers 91 → 90,
  61 → 61, 85 → 85; slowing drifter 91 → 88).
- **S50 against E6.** Straight 99 → 97, 94 → 92, 99 → 97; stoppers 93 → 93, 70 → 68, 90 → 91; slowing drifter
  92 → 86; gentle toward the tent's path 56 → 72.

### 4.3 The group warning: lowest share of named groups flagged over the three truths (%), at 25 / 50 / 75 / 100%

Separation needs at least 80% under every truth at 50, 75 and 100%, with at least 10 named.

| kind | E4 N20 | T50 N20 | T57 N20 | T66 N20 | E4 N40 | T50 N40 | T57 N40 | T66 N40 |
|---|---|---|---|---|---|---|---|---|
| straight → tent's path | 21/85/96/100 **yes** | 8/**79**/98/100 no | 21/94/100/100 **yes** | 33/94/100/100 **yes** | **yes** | **yes** | **yes** | **yes** |
| straight → sector's path | 6/50/83/96 no | 0/33/52/88 no | 10/62/90/98 no | 17/46/81/96 no | 21/79/100/100 no | 4/50/88/96 no | 21/83/100/100 **yes** | 21/71/100/100 no |
| straight → sweep's path | 8/62/90/98 no | 0/33/48/67 no | 17/88/98/100 **yes** | 15/62/85/98 no | 46/88/100/100 **yes** | 12/**42**/79/92 no | **yes** | **yes** |
| stop on tent's path | no | no | no | no | **yes** | **yes** | **yes** | 21/88/96/100 **yes** |
| stop on sector's path | no | no | no | no | no | no | no | no |
| stop on sweep's path | **yes** | **yes** | **yes** | **yes** | **yes** | **yes** | **yes** | **yes** |
| straight → random place | no | no | **yes** | no | **yes** | **yes** | **yes** | **yes** |
| stop on a random drawing's path | no | no | no | no | **yes** | **yes** | **yes** | **yes** |
| slowing drifter | 0/10/27/100 no | no (5 named at 100%) | no | no | no | no | no | no |
| **kinds separated, of nine** | **2** | **1** | **4** | **2** | **6** | **5** | **7** | **6** |

| kind | E5 N20 | B5 N20 | E6 N20 | S50 N20 | E5 N40 | B5 N40 | E6 N40 | S50 N40 | E6 N10 | S50 N10 |
|---|---|---|---|---|---|---|---|---|---|---|
| straight → tent's / sector's / sweep's path | yes / yes / yes | yes / yes / yes | yes / yes / yes | yes / yes / yes | yes ×3 | yes ×3 | yes ×3 | yes ×3 | yes ×3 | yes / **no (78)** / yes |
| stop on tent's path | yes | yes | yes | yes | yes | yes | yes | yes | no (71) | no (73) |
| stop on sector's path | no (56) | no (60) | yes (85) | **no (75)** | yes (92) | yes (96) | yes | yes | no | no |
| stop on sweep's path | yes | yes | yes | yes | yes | yes | yes | yes | yes | yes |
| straight → random place | yes | yes | yes | yes | yes | yes | yes | yes | yes | yes |
| stop on a random drawing's path | yes | yes | yes | yes | yes | yes | yes | yes | no (71) | no (70) |
| slowing drifter | no (73) | no (42) | yes | yes | yes (92) | **no (79)** | yes | yes | yes (93) | no (69) |
| **kinds separated, of nine** | **7** | **7** | **9** | **8** | **9** | **8** | **9** | **9** | **6** | **4** |

(Numbers in brackets are the 50% cell.) No gentle kind is separated by any arm at any N; the closest is S50 at
N 40 toward the tent's path, 12/75/100/100. A4 and A6 make exactly E4's and E6's kind verdicts.

**The claims** (frozen: "this calendar costs nothing" against the even control of its own look count, every
stratum on its own):

| calendar | against | verdict | failing strata |
|---|---|---|---|
| T50 (1 : 2 : 1) | E4 | **costs** | straight → tent's path at N 20; straight → sweep's path at N 40; catch of straight → sweep's path (61 → 38); catch of gentle → tent's path |
| T57 (107 : 1 : 81) | E4 | **costs nothing** | none |
| T66 (3 : 8 : 21) | E4 | **costs** | false rate under the sector (8.8%); catch of the slowing drifter (93 → 79); the counting rule at N 40 |
| B5 (1 : 3 : 3 : 1) | E5 | **costs** | the slowing drifter at N 40 |
| S50 (3 : 11 : 1 : 6 : 1) | E6 | **costs** | stop on the sector's path at N 20 (75% at 50%, E6 85%) |
| **the band** (T50, T57, T66, S50 each) | | **costs** | T50, T66, S50 |

### 4.4 The counting rule, and how often a group is named

Every arm counts at every N **except T66 at N 40**: under the tent one named group in 24 was named wrongly, and
with 24 groups that alone breaks the bound (predictions P6 named this fragility). Groups were named 100% of the
time everywhere except under the tent at N 20: T50 44 of 48, T66 42 of 48 (one wrong), and T50 47 of 48 under the
sector. Decided writers per named group, tent / sector / sweep:

| arm | N 20 | N 40 |
|---|---|---|
| E4 | 6.2 / 8.4 / 19.4 | 12.5 / 16.7 / 38.8 |
| T50 | 5.3 / 7.2 / 18.9 | 10.0 / 14.1 / 37.7 |
| T57 | 7.0 / 8.7 / 19.5 | 13.9 / 17.5 / 39.0 |
| T66 | 5.0 / 7.3 / 19.0 | 9.2 / 14.6 / 38.0 |
| E5 | 10.5 / 11.3 / 19.9 | 21.1 / 22.7 / 39.8 |
| B5 | 9.6 / 10.4 / 19.7 | 19.2 / 20.8 / 39.5 |
| E6 | 13.8 / 13.6 / 19.9 | 27.5 / 27.2 / 39.8 |
| S50 | 13.6 / 12.8 / 19.9 | 27.2 / 25.6 / 39.8 |

At N 10, E6 and S50 decide about 6.4-6.9 writers per group under the tent and the sector, and both count.

### 4.5 Groups answered wrongly with neither warning raised (pooled over the three truths, % of groups)

| kind and fraction | E4 | T50 | T57 | T66 | E5 | B5 | E6 | S50 |
|---|---|---|---|---|---|---|---|---|
| straight → sector's path, half, N 20 | 14 | **22** | 15 | 16 | 1 | 2 | 0 | 0 |
| stop on sector's path, half, N 20 | 17 | 20 | **22** | **22** | 10 | 9 | 1 | 5 |
| gentle → sector's path, three quarters, N 20 | 7 | 5 | 12 | 4 | 29 | 25 | 29 | **38** |
| gentle → sector's path, whole group, N 20 | 7 | 1 | 14 | 0 | **57** | 46 | 44 | 49 |
| gentle → sector's path, three quarters, N 40 | 8 | 10 | 10 | 11 | 28 | 22 | 19 | **43** |

At four looks the blind spot is the half group along the sector's path; at five and six it is the gentle
settler, as in #78 and #82. Every cell is in run-output.txt.

## 5. Predictions held / missed

score87.py checked 2,098 entries: false rates, pass shares and catches per world (and the route worlds by
first-held look), every group entry and kind verdict, the kind counts, the claims, the counting rule, named
shares, decided writers per group, the unflagged-wrong ranges, the status and the runtime.
- **2,047 held.**
- **12 missed without a coin-flip mark.**
- **39 coin-flip misses.** 14 of them came out "too few named" (fewer than 10 groups named under some truth,
  mostly gentle kinds at four looks): [F9] 11 predicted "no" and 3 predicted "yes" (T50 and T66 at N 20, the
  slowing drifter at 100%; T66 at N 20, gentle toward the tent's path at 100%). They change no verdict.

| # | prediction | outcome |
|---|---|---|
| P1 | gates pass; both blocks; claims decidable; 24-33 min | **held**: all gates; 29.7 min |
| P2 | 24 false-rate ranges | **23 held; T66's sector rate missed** (8.8% against 1.2-7.2; §4.1). T50's and T57's ≤ 7.5% (cf) held |
| P3 | pass shares | **held** in all (e.g. B5 slowing drifter 31.2% in 27-40; S50 66.6% in 61-74) |
| P4 | catch per world and the route worlds by first-held look | **held** except 4: T57 gentle → tent's path 68.0 against 70-98 (76 writers); A4 gentle → sector's path 39.3 against #78's 4-32; two first-held subgroups of 34 and 122 writers |
| P5 | group entries, kind verdicts, kind counts | **every kind count in its range** (E4 2 / 6; T50 1 / 5; T57 4 / 7; T66 2 / 6; E5 7 / 9; B5 7 / 8; E6 9 / 9 / 6; S50 8 / 9 / 4). 5 entry misses without a mark (single fraction cells, none deciding a verdict) and 5 coin-flip verdict misses: E5 slowing drifter at N 20 (no), S50 stoppers on the sector's path at N 20 (no), S50 straight → sector's path at N 10 (no), T50 straight → tent's path at N 20 (no), T66 stoppers on the tent's path at N 40 (yes) |
| P6 | T50 costs (firm); T57 costs nothing (cf); T66 costs (cf); B5 costs (cf); S50 costs nothing (cf); the band costs (firm) | **5 of 6 held.** **S50 missed (cf)** on exactly the stratum named in advance. T66 costs through different strata than planning's: the false rate (a miss itself), the slowing drifter (named) and the counting rule at N 40 (the fragility named) |
| P7 | every arm counts, T66 at N 20 a coin flip | **T66 at N 20 counts (cf held); T66 at N 40 does not** (one wrong group of 24; missed, unmarked) |
| P8 | unflagged-wrong ranges | **held** except T57 at N 40, three quarters gentle → sweep's path, 25.0% against 0-21 |
| P9 | B5 separates 5-7 / 7-9 and catches 65-99%, where #82's M6 separated none | **held**: 7 and 8; catch 74-95% |
| P10 | A4 and A6 within #78's ranges, with E4's and E6's verdicts | verdicts **held**; one range missed (A4 gentle, above) and one A4 entry (straight → sweep's path at N 20, 75% fraction, 77 against yes) |
| P11 | runtime 24-33 min | **held**: 29.7 min |

**Statements in words** (predictions §3; not scored by score87.py):
- P5 "at N 10 the six-look arms separate the straight settlers, the random place and the stoppers along the
  sweep's path (firm)": **missed for S50.** Straight → sector's path at N 10 was 78% at 50%; its entry was a coin
  flip.
- P5 "five looks separate nearly as much as six, four looks far less": **held** (7-9 against 2-6).
- P4 "B5 close to even five looks for every world, apart from the slowing drifter's pass share": **held** (§4.2
  paired: every world within 5 points). "S50 close to even six looks": **held** for every non-gentle world
  (within 7 points; slowing drifter 92 → 86), with the gentle settler toward the tent's path caught more
  (56 → 72), as predicted.
- P4 "T50 catches fewer straight settlers along the sector's and the sweep's paths": **held** (54 → 44,
  64 → 38).
- P4 "T57 catches at least as many as E4": **held** on the same writers within 3 points for every non-gentle
  world, and higher for the straight settlers and the random place (slowing drifter 93 → 91, stoppers on the
  tent's path 87 → 87; unpaired those stoppers are 87.2 against 82.3).
- P4 "T66 close to E4 except the slowing drifter": **held**, but missed in substance under the sector: the false
  rate is above even spacing's.

**What the misses say.**
- **S50's "costs"** is the same kind of near-miss #78 and #82 had at 20 writers: the stoppers on the sector's
  path at half the group, 75% against 80, where even spacing gave 85%. Writer by writer the two calendars catch
  those stoppers alike (70 → 68 on the same writers).
- **T66's two unmarked misses** [F3] are both weak. The sector false rate is not the calendar's (6.2% on fresh
  keys, as even four essays; §4.1), and the counting rule fails on one wrong group in 24. The slowing drifter's
  loss (94 → 75 paired, on 53 writers) is the stratum planning and the run agree on, and it too is about one
  standard error from its line.
- **P2's coin-flip marks were too few** [F3]: under the sector every four-look arm's ≤ 7.5% is a coin flip on
  fresh keys, not only T50's and T57's.

## 6. What this establishes, and what it does not

**Within the declared synthetic system** (blur 0.01, the default pool, check blur × 1.25, settle rates 0.6 and 0.8,
the frozen operating point, uneven82's dated-time checks extended to four windows as declared in predictions
§1.3, and #82's span convention extended to four and five looks), the pilot establishes five things:
1. **The machinery is #78's and #82's.** It matches #82's committed per-stand file bit for bit on 60 of its
   stands, at even spacing and at #82's two calendars. At even gaps it matches six78 at three and five windows on
   108 stands.
2. **The middle band is not one thing, and the longest window's share does not sort it.**
   - 107 : 1 : 81 (share 0.57) costs nothing at four looks.
   - 1 : 2 : 1 (share 0.50) costs: straight settlers along the sweep's path, 64 → 38% on the same writers.
   - 3 : 8 : 21 (0.66) costs, mainly the slowing drifter.
   - The six-look 3 : 11 : 1 : 6 : 1 (0.50) misses "costs nothing" by one borderline group cell.

   The share does not sort the band: that rests on T50 against T57 alone (T50 costs on 565 paired writers,
   64 → 38; T57 passes every stratum) and does not need T66 [F8]. #86's L7 share report would not have told them
   apart. [F8] "Where the short windows fall" is a post-hoc hypothesis from three four-look shapes, one of them
   (T57) in effect two windows plus noise; it was not predicted and is for a later run to test.
3. [F1] **Under the span convention, the more of a writer's time his essays are taken to cover, the more the test
   sees.** The convention counts each essay as one more equal step of his time, so here that means more essays:
   at even spacing the group warning separates 2 / 6 of the nine kinds with four looks (N 20 / 40), 7 / 9 with
   five and 9 / 9 with six. The four-look calendars range from 1 / 5 to 4 / 7 and the five- and six-look
   calendars from 7 / 8 to 8 / 9. **This is not an effect of the number of essays as such.** Six essays over the
   same three steps as four catch fewer straight settlers than the four and pass no more writers (review-probe-p6;
   §1). Every comparison across look counts or calendars therefore depends on how days become the rule's time,
   the same unsettled question as Madison's burst.
4. **Madison's run counted as a five-look burst behaves like five even looks** under the span convention. It
   separates 7 / 8 of the nine kinds where #82's six-look reading separated 0 / 0, and the only lost stratum is
   the slowing drifter, who passes the checks less often (31 against 51%).
5. **The counting rule holds everywhere but once.** The exception is T66 at N 40, broken by one wrong group in 24.
   With 24 groups at N 40 the rule tolerates no wrong group at all, so that stratum is fragile for any calendar.

**It does not establish:**
- **Anything about real writers**: whether they settle, how fast, toward what, or whether they move by our rule.
- **That the burst's rescue holds in real time.** The convention spreads Madison's eight days over four even
  intervals, nine times their share of his run on #82's frame (0.44 of one interval). There a settler moves 2-20%
  of its way in the burst at 0.6, depending on whether it has been settling since the set-aside essay or starts
  at the burst (9% at 0.8 from the burst), against 87% under the convention [F5]. What the checks would see at
  that frame was not run. Whether eight days of essays can show a writer's motion is the days-to-rule-time
  question nobody can answer yet.
- [F1] **That more essays help, as such.** The look-count effect in point 3 is the convention's; at a fixed span,
  six essays did no better than four (review-probe-p6, writers only, no group tallies).
- **That the extension of the checks to four windows is the right one.** It is this run's declaration.
- **That four band shapes stand for the band.** Three band runs were not run: the executive clause (1 : 3 : 1),
  Madison on Article I §8 (3 : 1 : 2) and the five-look treaties run.
- [F3] **That the four-look sector thresholds are right.** On fresh keys every four-look calendar's frozen
  sector threshold gives a false rate above its calibration on fresh stands (by about two points for T66, T50 and even four essays, by half a point for T57; review-probe-p4) [recheck R1]. T66's 8.8% here
  is this sample's, not its calendar's. Whether the same holds at five and six looks was not probed.
- **That the look-counting rule is right.** It only chose the calendars. AMENDMENT-DRAFT.md stays not in force.

Every answer here is conditional on the bridge premise (#64 SCOPE-V2 §0): that real stands move by our law under
the drawing the theory should use.

**The rule's standing.** The motion rule is W-030, whose recorded scope reads, word for word from
`theory/APPROVALS.jsonl`:

> Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

Nothing here is adopted. The drawing rule stays unselected (#8). The calendars, the span convention, the
four-window checks, the test, its thresholds and the group rule are this pilot's declarations, not proposals for
the theory.

## 7. A line for Will (plain words), with the head's pick

[F1, F2, F4, F5, F6, F7] Rewritten after review. The pick is the head's, replacing the owner's draft.

> We tried our test on the calendars that our rule for which of a writer's essays count as separate looks would
> actually give us, with made-up writers who are told the dates. Everything that came out depends on one thing
> we have not settled: how the days between a writer's essays turn into the time over which he moves.
>
> In this run each essay counted as one more equal step of the writer's time, whatever the dates said. On that
> footing, the more essays a writer has, the more the test sees. With four essays on a subject, the group check
> that says a group holds writers heading for a place of their own picks out two of the nine kinds we tried in
> groups of 20; with five essays, seven; with six, all nine. But that is the footing at work, not the essays:
> when six essays were spread over the same time as four, they caught fewer writers heading straight for a place
> (35, 34 and 71 in a hundred along the three paths, against 51, 61 and 87 with four), and let no more writers
> through. About half the real runs we could use have four essays (7 of 15); the rest have five or more.
>
> Among four-essay runs, the spacing sometimes costs and sometimes does not, and the length of the longest
> silence does not tell which. Hamilton on armies, once his lone first essay is left out (Brutus's run on the
> federal courts has the same shape), catches 38 in a hundred of the writers heading straight along one path,
> against 61 with even spacing. Hamilton on the Senate (a silence, two essays a day apart, another silence) loses
> nothing, though its longest silence is a larger part of the run. Six essays on the president's powers failed
> our strict test on one borderline case: 75 groups in a hundred were caught, against the 80 we required (even
> spacing gave 85). Writer by writer they cost almost nothing.
>
> Madison's five essays on the size of the House, written in eight days, worked almost as well as five evenly
> spaced essays once his lone early essay is left out. That too is the footing: it lets those eight days count
> for as much of his time as any five essays. Measured against his three months on the subject, eight days is
> a small part. A writer heading for a place would cover between a fiftieth and a fifth of his way during them,
> depending on when he started. By our arithmetic the test would see little; we did not run that.
>
> The question: how should the days between essays become the time over which a writer moves? We could declare
> a rule for it now (and if so, which), measure it from the real essays' own pace once the first check on their
> direction has run, or leave every comparison between calendars and between run lengths out of the planning
> until then.

**Head's pick (the head's; replaces the owner's draft):**
- **No planning assumption that five essays in eight days count as five essays over months.**
- **Before any calendar or look-count comparison is used in planning, how days become the rule's time must be
  declared or measured.** Until then every such result is reported under both framings: a fixed span per look
  count, as here, and a fixed span per writer's run, as in #82.
- [recheck R3] Two things to know beside the pick: nobody has yet shown that the days-to-time mapping can be measured from a writer's own four to seven dated essays, so the "measure it" option is untested; and under the per-writer framing only #82's six-look calendars and the reviewer's writers-only fixed-span probe exist, with the burst at that frame and every group tally under it not run.
- **The pick on the question: measure it after the direction check; leave calendar comparisons out of planning
  until then.**
- The first check on the real dated essays' direction stays first: do they mostly move inward and downward, the
  way our rule says? A failure rules the plan out; a pass validates nothing.

**Consequences stated beside the pick** [F6] (the reviewer's points, recorded here):
- **#86's set-aside rule decides whether Madison's run can be read at all.** Kept whole it gives 0 / 0 kinds
  (#82's M6); set aside, 7 / 8 under this run's convention (B5). One more essay four weeks after the burst
  (82 : 1 : 3 : 3 : 1 : 28) makes the head's leaning wording keep the lone essay (#86 [F2]), and the burst is
  compressed again.
- **Five-essay runs need this pilot's four-window checks**, which are its own declaration and are not adopted.
  #85's single-writer route names the settler test only at four and six looks; its two five-look stands (Madison
  on apportionment, Hamilton on treaties) would need that declaration first.
- **"Two of nine at 20 writers" describes groups the real supply cannot form.** The supply is 6 clause stands and
  10 at section grain; N 10 at four and five looks was not run.
- **The owner's draft reason "the other reading makes every bunched run unreadable" is withdrawn** [F6]. It was a
  reason to want the assumption, not evidence for it.
- [F2] **The four-essay share of the supply.** Under the head's leaning wording (#86 rule86-output.txt, runs of
  four or more counted looks, distinct essay sets), 7 of 15 runs have four looks, 2 have five and 6 have six or
  more. On #85's single-writer route, 3 of the 6 stands have four looks, 2 have five and 1 has seven. Five looks
  separate 7 / 9 kinds here at even spacing (E5) and 7 / 8 on the burst. The draft's "most usable runs have four
  essays" (and predictions §4's outcome text, which is left unchanged) was wrong. The draft's "plan the real test
  around the four-essay limit" is withdrawn with it [F1].

## 8. What was not run

- The five burst essays at #82's frame for Madison's whole run (0.44 of one interval). It follows from the
  equations (predictions E6).
- Three band runs: the executive clause (1 : 3 : 1, 0.60), Madison on Article I §8 (3 : 1 : 2), the five-look
  treaties run (3 : 12 : 6 : 1, 0.55). Also every run outside the band, and Hamilton's taxing run as counted
  (#82's H is its first six looks).
- Any other span convention; any days-to-rule-time mapping. [F1] A fixed-span arm (six looks over three intervals)
  was probed by the reviewer for individual writers only (review-probe-p6); its group tallies were not run.
- Mixing calendars or look counts within one group; small groups below N 10; N 10 at four and five looks.
- The drop (#76), any other operating point, settle rates other than 0.6 and 0.8, other blurs, pools or check
  blurs.
- A follow-up on T66's sector false rate beyond probe87-t66.py.
- Any real text. `python -m pytest package/tests` (no package file touched).

## 9. Runtime

- Process wall 1,782 s (29.7 min) of the 40-minute cap:
  - gate C1 84 s;
  - block A 853 s (process +937);
  - block B 827 s (process +1,764; the dispatch cap was +2,040);
  - gates and tallies 18 s.

  Nothing was cut. Start 03:08:20 and end 03:38:02 CDT (start-time.txt).
- 6,995 s user CPU with 4 workers. `/usr/bin/time -l` reports 270 MB as the largest single process's peak resident
  memory (time-output.txt).
- Before the predictions:
  - calibration 2,248 s (ca87, 4,000 stands);
  - planning 1,165 s (pc87, 600 stands);
  - smoke 59 s and two wiring tests of 144 s and 143 s;
  - the design profile, about 30 s.
- After the run: probe87-t66.py about 3 minutes.

## Files (records/runs/20261028-counted-calendars/, tracker #87)

- **Committed at e096aff:** brief.md, predictions.md, counted87.py, predtables87.py, predtables-output.txt,
  design-profile87.py, calib-output.txt, calib-time.txt, calib87.json, plan-output.txt, plan-time.txt,
  plan87.json, smoke-output.txt, wiring-output.txt.
- **Committed at d459080:** run-output.txt, results87.json, stands87.json, start-time.txt, time-output.txt;
  score87.py, score-output.txt; probe87-t66.py, probe87-t66-output.txt; the first version of this file.
- **Committed at 67f8100:** review.md and review-probe-* (starscream's).
- **This version:** RESULTS.md with F1-F9 applied, committed at b245424; the recheck's R1-R4 wording applied by the head after it [recheck R4].

STATUS: errata applied; done, not run: the burst at #82's frame, three band runs (executive, Madison I.8, treaties), any real text, records/runs/20261028-counted-calendars/ (RESULTS.md, run-output.txt, results87.json, stands87.json, score87.py, score-output.txt, probe87-t66.py, probe87-t66-output.txt, start-time.txt, time-output.txt)
