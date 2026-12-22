# Results: unevenly spaced six-look runs, and groups of 5 and 10 (tracker #82)

```text
tracker: #82   owner: quintus-prime   reviewer: as the issue names (never the owner)
worktree: .claude/worktrees/obelisk-head-2-a53011
predictions and script: committed by the head at 39fe577 BEFORE the run (predictions.md sha256 9d420a18…,
  uneven82.py git blob 4be775f5…). The run printed 39fe577 as HEAD and as the commit that last touched
  predictions.md, with the same sha256 and blob.
run: 2026-10-27 23:52:54 to 2026-10-28 00:14:58 CDT, /usr/bin/python3 -I 3.9.6 (resolves to the Command Line Tools
  python3, as #78), 4 workers, an empty scratch working directory, sector grid blob 5ec09901ab51 (asserted). The
  only uncommitted files the run reported were its own outputs (run-output.txt, start-time.txt, time-output.txt).
outputs: run-output.txt (printed tables), results82.json (every tally), stands82.json (per stand, arm and world:
  pass, Δ_b, Δ_c, first-held look; a plain data file with no tracker field), start-time.txt, time-output.txt.
  Written after the run, reading results82.json only:
  - score82.py: written while the run was in progress, before results82.json existed. It re-derives every range
    with predtables82.py's rules. Output: score-output.txt.
  - tables82.py: written after the run. Output: tables-output.txt.
status: complete. Synthetic pilot. Nothing is adopted. The drawing rule stays unselected (tracker #8).
first version: committed by the head at 3edd798.
review: starscream, review.md committed at e677951: PASS WITH CHANGES, 9 findings (F1-F3 moderate, F4-F9 minor).
  The full 1,200-stand rerun reproduces results82.json and stands82.json bit for bit. Reviewer probes (written
  during the review, not committed in advance) are beside this file as review-probe-*.
this version: findings F1-F9 applied in RESULTS.md only, with no rerun; predictions.md, uneven82.py, results82.json
  and stands82.json are unchanged. Each change is marked [F1]-[F9]. The pick in §7 is the head's, replacing the
  owner's draft [F3].
```

## 1. In plain words

#78 gave each made-up writer six dated essays, a quarter of his own pace apart. It asked of each writer whether his
essays fit "heading straight for a place of his own and slowing down" better than they fit our rule, and in a group
whether more writers look like that than chance allows. Real essays are not evenly spaced. #81 counted the
collection. Only two writers have six or more dated essays on one clause:
- **Hamilton on the taxing power.** His essays come a fortnight apart, then a few days apart: gaps of 15, 16, 4,
  1 and 3 days for his first six.
- **Madison on the apportionment of representatives.** One early essay, then five within eight days, twelve
  weeks later: gaps of 82, 1, 3, 3 and 1 days.

This run gave the same made-up writers their six essays on each of those two calendars, and on #78's even one.
Everything else stayed #78's, and every writer was read on all three calendars. The test was told the dates, as
a real test would be.

**On Hamilton's calendar almost nothing changes.**
- Each writer on his own is caught as often as with even spacing: 93-99% of the straight settlers along each
  drawing's path, against 93-99%.
- Honest writers are still rarely called settlers: 1.0, 5.3 and 3.0% across the three drawings, against 1.4,
  4.5 and 2.4%.
- In groups, eight of the nine kinds of settler #78 separated from honest groups are separated at 20 writers,
  and all nine at 40.
- The one missed at 20 is the writer who moves by our rule and then stops, along the path of the drawing that
  keeps each cell within its own distance from the top point. With half the group such writers, 75% of groups
  were flagged, against the 80% fixed in advance.
- With even spacing the same cell came out at exactly 80%, on the same writers. The test fixed in advance ("this
  calendar costs nothing") therefore failed on that one cell. It was the coin flip named in advance. Writer by
  writer the two calendars catch these stoppers equally (66% against 68% on the same writers), so the cost
  is the same near-miss #78 had, landing on the other side of the line.
- The gentle settler, who covers a fifth of his remaining way each time, is caught somewhat more often. But groups
  answering wrongly with no warning raised are a little more common than with even spacing: 47% against 37% of
  groups of 20 when three quarters are gentle settlers along that same path.

**On Madison's calendar the test goes nearly blind.**
- [F1] Under this run's declared check, most honest writers fail the motion checks before the test even starts:
  only 22, 13 and 56% pass, against 66, 67 and 99% with even spacing. Five of his six essays fall within eight
  days, and the declared check fits its straight line in dated time, so a writer drifting at a constant speed
  and a writer moving by our rule look alike. That drop in passing comes from the declared check, not from the
  calendar alone. The reviewer refitted the line in look number instead (review-probe-mlook82.py, after the
  run, not pre-registered): 99% of honest writers then pass, but settlers are caught at about the honest
  writers' false rate (straight settlers 4.5-11%, stoppers 5.5-11%). So the blindness to settlers does not
  depend on the declared check; without it the blindness is worse.
- Of the settlers who do pass, few are caught: 26, 15 and 7% of the straight settlers along the three paths
  (99, 93 and 99% with even spacing), and 34, 18 and 6% of the stoppers. On the same writers, read on the
  even calendar, these were caught 95-100% and 85-96%.
- No kind of settler is told from honest groups at 20 writers or at 40.
- With half a group of 20 straight settlers along that path, 47% of groups name the wrong drawing with neither
  warning raised (none with even spacing).
- [F1] So six essays on Madison's calendar behave much like two looks, one before the long gap and one cluster
  after it: one long window with a free pace is matched by the rule for almost any arrival. No two-look arm was
  run.

**Small groups, even spacing.**
- [F6] **Groups of five** fail the frozen separation test for every kind, at four looks or at six. The test
  requires the half-group cell, which holds only two settlers in five, and there the warning fires in at most 5%
  of groups. Groups with four or five settlers in five are flagged 85-100% of the time at six looks for the
  straight settlers and the slowing drifter.
- **Groups of ten at six looks** separate six of the nine kinds: the straight settlers along each path, those
  heading for random places, the slowing drifters, and the stoppers along the third drawing's path. They do not
  separate the stoppers along the other two drawings' paths, or those on a random drawing's path. At four looks,
  groups of ten separate none by the frozen test [F6], though groups mostly or wholly of straight settlers
  toward the tent's path are flagged 92-99%.
- How often a group is named at all, under the tent:
  - a group of five at four looks: half the time (52%);
  - a group of five at six looks: 93%;
  - a group of ten: 90% at four looks and 100% at six.
- The counting rule (name the drawing, rarely wrongly) holds:
  - at six looks, for groups of five and of ten;
  - at four looks, for groups of ten (predicted to fail, a coin flip) but not for groups of five.

All of this is about made-up writers moving by our declared rule. It says nothing about whether real writers
settle or move that way.

## 2. What was run

Exactly as frozen in predictions.md §1 and uneven82.py's docstring.
- **Stands.** 1,200 on fresh keys su82, in two blocks of 600. Both completed. That gives 60 groups at N 20, 30 at
  N 40, 120 at N 10 and 240 at N 5.
- **Calendars.**
  - E: even, #78's.
  - H: 15 : 16 : 4 : 1 : 3, Hamilton's first six looks from #81.
  - M: 82 : 1 : 3 : 3 : 1, Madison from #81.

  Each was scaled to #78's even span. The reader knows the dates: each window's fits use its own length; the
  straight-line check G1 is fitted in dated time; the settle (b) is in dated time. Every settler world settles
  in dated time.
- **Thresholds.** Recalibrated per calendar on the same calibration stands (cu82, 4,000): E6, H6 and M6. Groups
  of 5 and 10 use #78's own A4, R4 and A6. A6 was also tallied at N 20 and 40 beside E6.
- **Group rules.** R_set, separation and the counting rule are #76's and #78's, unchanged.

## 3. Gates and self-tests

- **Gate 1 (self-tests): PASS.**
  - six78's and settler76's self-tests ran unchanged.
  - This file's own: the dated-time settle fit under H and M, the dated-time line, the dated decel, the
    calendars, and the adversarial tables for the spacing claim and the small-group verdict (run-output.txt
    lines 1-79).
- **Gate C1 (the control on #78's own keys): PASS.** On 120 of #78's run stands (sx78 400000 + 25j), #78's
  pipeline (six78.stand_job) and this run's time-aware copies with even gaps gave identical worlds, stand
  statistics, Δs, pass and first-held look for every world. six78's own identity check held on the 30 of
  them it checks. It took 137 s.
  - The sample's catch under #78's thresholds, against #78's 3,000-stand figures: chord toward the three paths
    100 / 100 / 100% (#78: 98.9 / 92.7 / 98.7); stop on them 88.3 / 67.4 / 87.5% (92.6 / 69.1 / 91.1); random
    place 96.3% (92.6); slowing drifter 94.7% (89.4); honest movers 1.3 / 4.9 / 3.4% (1.1 / 4.5 / 3.2).
  - [F8] Not all of these are within the binomial spread of a 120-stand sample, as the unscored P1 sentence
    said. Straight settlers along the sector's path were caught 90 of 90 against #78's 92.7%, which a random
    120-stand sample gives about 0.1% of the time. The reviewer's second sample of 120 other #78 stands through
    the unchanged six78.stand_job (review-probe-c1alt82.py) gives 92.0% (80 of 87). So the 90 of 90 is a sampling
    fluke; the code is fine.
- **Gate 3: PASS.** The copied rule fit equals the scored best, and S_c ≤ S_a ≤ S_a(v2.1 grid). Asserted on every
  stand, world and calendar.
- **Gate 4: PASS** on 60 of 60 checked stands: six78's identity, and the copies with even gaps against E bit for
  bit.
- **Both blocks complete; nothing was cut. Status: complete.**

**A construction check that came out as stated (E5).** The number of route settlers never held within the six
looks is identical on all three calendars: 267 / 362 / 65 of 1,200 per drawing. Only the look at which the
others are first held moves.
- [F4] 49 writers per drawing are held already at look 0 (their start is at or below d*) on every calendar.
- On Madison's calendar, of the rest that are held, 94-98% are first held at look 1, the end of the long gap
  (88-93% counting the 49 held at look 0).
- On Hamilton's, 82-94% are first held at looks 1-2 (77-90% counting them).

## 4. Results

### 4.1 Honest writers wrongly called settlers (passing on their own)

| arm | tent | sector | sweep |
|---|---|---|---|
| E6 (even) | 1.4% (11 of 787) | 4.5% (36 of 799) | 2.4% (29 of 1,191) |
| H6 (Hamilton) | 1.0% (7 of 714) | 5.3% (39 of 735) | 3.0% (35 of 1,185) |
| M6 (Madison) | 0.8% (2 of 264) | 7.3% (11 of 151) | 0.3% (2 of 671) |
| A6 / A4 / R4 (#78's) | 1.4 / 0.8 / 1.1% | 4.6 / 4.1 / 4.5% | 2.5 / 2.2 / 2.3% |

R_set flagged at most 1 named pure-mover group per truth, arm and N (at most 2 of 226 at N 5). M6's sector
rate rests on 151 stands.

### 4.2 Each writer on his own (1,200 stands per world; pass %, then catch % among passing)

| world | E6 | H6 | M6 |
|---|---|---|---|
| honest mover, tent / sector / sweep (pass) | 65.6 / 66.6 / 99.2 | 59.5 / 61.2 / 98.8 | **22.0 / 12.6 / 55.9** |
| straight → tent's path | 76.4 → 99.0 | 74.9 → 99.9 | 23.1 → **26.0** |
| straight → sector's path | 75.4 → 93.4 | 73.8 → 93.4 | 20.6 → **15.4** |
| straight → sweep's path | 76.7 → 98.7 | 75.2 → 99.3 | 25.0 → **7.0** |
| gentle → tent's path | 45.8 → 56.5 | 38.2 → 75.6 | 0.4 → (1 of 5) |
| gentle → sector's path | 43.3 → 24.2 | 35.2 → 26.7 | 0.3 → (1 of 4) |
| gentle → sweep's path | 46.9 → 16.5 | 39.4 → 25.2 | 0.5 → (2 of 6) |
| stop on tent's path | 64.5 → 90.1 | 60.8 → 91.6 | 19.4 → **33.9** |
| stop on sector's path | 72.9 → 67.1 | 68.0 → 65.9 | 18.2 → **17.8** |
| stop on sweep's path | 84.2 → 88.6 | 82.7 → 88.7 | 39.8 → **5.7** |
| straight → random place | 88.3 → 93.2 | 82.8 → 96.1 | 4.6 → 25.5 (14 of 55) |
| slowing drifter | 88.8 → 89.1 | 65.5 → 93.3 | 0.1 → (0 of 1) |

**The same writers, passing on both calendars** (catch on the even calendar → on the other):
- **Hamilton.** Straight settlers 99.2 → 99.9, 93.4 → 93.4, 98.9 → 99.3; stoppers 93.0 → 92.0, 68.4 → 66.2,
  88.4 → 88.7; random place 93.9 → 96.1; slowing drifter 91.4 → 93.2; gentle settlers 58.5 → 75.4, 24.5 → 25.9,
  15.6 → 24.0.
- **Madison.** Straight settlers 100 → 26.0, 95.5 → 15.4, 99.3 → 7.0; stoppers 96.1 → 34.2, 84.9 → 17.8,
  84.7 → 5.7; random place 100 → 25.5 (55 writers).

Four-look arm A4 on the same fresh stands: catch 84.3 / 46.3 / 53.1% for the straight settlers along the three
paths, as in #78.

### 4.3 The group warning R_set: lowest share of named groups flagged over the three truths (%), at 25 / 50 / 75 / 100%

Separation needs at least 80% under every truth at 50, 75 and 100%, with at least 10 named.

| kind | E6, N 20 | H6, N 20 | M6, N 20 | E6, N 40 | H6, N 40 | M6, N 40 |
|---|---|---|---|---|---|---|
| straight → tent's path | 38/100/100/100 **yes** | 37/97/100/100 **yes** | 0/0/5/19 no | 97/100/100/100 **yes** | 97/100/100/100 **yes** | 0/3/23/33 no |
| straight → sector's path | 33/97/100/100 **yes** | 27/97/100/100 **yes** | 0/0/2/8 no | 90/100/100/100 **yes** | 90/100/100/100 **yes** | 0/0/10/10 no |
| straight → sweep's path | 38/100/100/100 **yes** | 37/97/100/100 **yes** | 0/0/0/0 no | 97/100/100/100 **yes** | 97/100/100/100 **yes** | 0/0/0/0 no |
| stop on tent's path | 18/92/100/100 **yes** | 20/90/100/100 **yes** | 0/0/4/26 no | 73/100/100/100 **yes** | 63/100/100/100 **yes** | 0/0/17/62 no |
| stop on sector's path | 7/**80**/97/100 **yes** | 12/**75**/95/100 no | 0/0/0/5 no | 30/97/100/100 **yes** | 30/93/100/100 **yes** | 0/0/3/3 no |
| stop on sweep's path | 38/100/100/100 **yes** | 32/98/100/100 **yes** | 0/0/0/0 no | 83/100/100/100 **yes** | 87/100/100/100 **yes** | 0/0/3/3 no |
| straight → random place | 52/100/100/100 **yes** | 43/100/100/100 **yes** | 0/0/0/20 no | 97/100/100/100 **yes** | 97/100/100/100 **yes** | 0/0/0/29 no |
| stop on a random drawing's path | 22/95/98/100 **yes** | 18/95/100/100 **yes** | 0/0/0/5 no | 70/100/100/100 **yes** | 67/100/100/100 **yes** | 0/0/3/3 no |
| slowing drifter | 40/100/100/100 **yes** | 20/97/100/100 **yes** | 0/0/0/0, none named at 100% | 97/100/100/100 **yes** | 70/100/100/100 **yes** | 0/0/0/0, none named at 100% |
| gentle → tent's path | 2/30/65/95 no | 2/43/85/97 no | 0/0/0/0, none named at 100% | 10/60/97/100 no | 3/73/97/100 no | 0/0/0/0, none named at 100% |
| gentle → sector's path | 0/3/7/22 no | 0/2/10/28 no | 0/0/0/0, none named at 100% | 0/7/17/57 no | 0/3/23/50 no | 0/0/0/0, none named at 100% |
| gentle → sweep's path | 0/0/0/15 no | 0/0/7/22 no | 0/0/0/0, none named at 100% | 0/3/13/30 no | 0/3/13/50 no | 0/0/0/0, none named at 100% |

- **Kinds separated, of #76's nine.**
  - E6: 9 at N 20 and 9 at N 40.
  - H6: 8 and 9.
  - M6: 0 and 0.
  - A6 (#78's thresholds) gives the same verdicts as E6, so on these fresh stands the "overall" verdict at even
    spacing is yes. On #78's stands it was no, by the same cell, 77% against 80% here. That cell sits on the
    line.
- No gentle kind is separated by any arm at either N.
- M6's "none named" entries are kinds whose writers almost never pass on Madison's calendar (0-6 of 1,200), so
  at 100% no group has enough passing writers to be named.

**The spacing claim** (frozen: "this calendar costs nothing", every stratum on its own):
- **Hamilton: costs.** Exactly one stratum fails: the stopper on the sector's path at N 20, 75% at 50% where E6
  has 80%. The false rates, the eleven catches (each within 10 points of E6's) and the counting rule all held.
- **Madison: costs.** [F4] It fails on 18 (kind, N) strata, on 9 of the 11 catches, and on the counting rule at
  N 20 (results82.json; 17 and 10 were planning's figures).

### 4.4 The counting rule, and how often a group is named

| arm, N | counts | named, tent / sector / sweep | wrong (timed) | decided writers per named group |
|---|---|---|---|---|
| E6, N 20 | yes | 60 / 60 / 60 of 60 | 0 / 0 / 0 | 13.1 / 13.3 / 19.9 [F4: 19.85] |
| H6, N 20 | yes | 60 / 60 / 60 | 0 / 0 / 0 | 11.9 / 12.3 / **19.8** [F4] |
| M6, N 20 | **no** | 53 / **28** / 60 | 1 / 0 / 0 | 4.8 / 3.9 / 11.2 |
| E6, N 40 | yes | 30 / 30 / 30 of 30 | 0 | 26.2 / 26.6 / 39.7 |
| H6, N 40 | yes | 30 / 30 / 30 | 0 | 23.8 / 24.5 / **39.5** [F4] |
| M6, N 40 | yes | 29 / 26 / 30 | 0 | 9.1 / 5.6 / **22.4** [F4] |
| A6, N 5 | yes | 224 / 226 / 240 of 240 | 4 / 0 / 1 | **3.4** / 3.5 / 5.0 [F4] |
| A6, N 10 | yes | 120 / 120 / 120 of 120 | 0 / 0 / 0 | 6.6 / 6.7 / 9.9 |
| A4 = R4, N 5 | **no** | **125** / 171 / 240 of 240 | 5 / 0 / 2 | 2.4 / 2.7 / **4.8** [F4] |
| A4 = R4, N 10 | yes | 108 / 116 / 120 of 120 | 2 / 0 / 0 | 3.4 / 4.4 / **9.6** [F4] |

[F4] The decided-per-group values are the run's (results82.json), rounded to one decimal; the first version
copied six of them from planning.

### 4.5 Groups of 5 and 10 (even spacing): R_set separation

| kind | A6, N 5 | A6, N 10 | A4, N 5 | A4, N 10 |
|---|---|---|---|---|
| straight → tent's path | 0/5/95/100 no | 2/91/100/100 **yes** | 0/3/66/89 no | 0/60/92/99 no |
| straight → sector's path | 0/4/85/96 no | 2/85/98/100 **yes** | 0/0/16/37 no | 0/15/44/58 no |
| straight → sweep's path | 0/5/93/100 no | 2/90/100/100 **yes** | 0/2/22/43 no | 0/26/57/78 no |
| stop on tent's path | 0/3/69/94 no | 0/62/94/98 no | 0/1/45/85 no | 1/22/58/94 no |
| stop on sector's path | 0/1/41/67 no | 0/48/81/89 no | 0/0/12/30 no | 0/11/27/45 no |
| stop on sweep's path | 0/5/84/97 no | 2/85/100/100 **yes** | 0/3/54/72 no | 1/63/96/99 no |
| straight → random place | 0/4/90/99 no | 2/94/100/100 **yes** | 0/2/43/73 no | 1/42/79/94 no |
| stop on a random drawing's path | 0/3/61/88 no | 1/66/95/98 no | 0/1/32/59 no | 1/30/65/85 no |
| slowing drifter | 0/5/85/95 no | 2/88/100/100 **yes** | 0/0/15/73 no | 0/5/12/78 no |
| gentle (three paths) | at most 40% anywhere, no | at most 56%, no | at most 50%, no | at most 42%, no |

- At N 5 the 50% cell holds 2 settlers in 5 slots, and it is flagged in at most 5% of groups, at either look
  count.
- R4 makes the same verdicts as A4 (all "no").

### 4.6 Groups answered wrongly with neither warning raised (pooled over the three truths)

| kind and fraction | E6, N 20 | H6, N 20 | M6, N 20 | E6, N 40 | H6, N 40 | M6, N 40 |
|---|---|---|---|---|---|---|
| gentle → sector's path, three quarters | 37% | **47%** | 2% (40 of 180 named) | 27% | 37% | 1% |
| gentle → sector's path, whole group | 52% | 48% | 0 (none named) | 29% | 33% | 0 |
| gentle → sweep's path, three quarters | 28% | 33% | 1% | 13% | 18% | 1% |
| straight → sector's path, half | 0 | 0 | **47%** | 0 | 0 | **53%** |
| stop on sector's path, half | 6% | 9% | **36%** | 0 | 1% | **47%** |
| straight → tent's path, half | 0 | 0 | 24% | 0 | 0 | 27% |

Small groups, even spacing, unflagged wrong answers:

| kind and fraction | A6, N 5 | A6, N 10 | A4, N 5 | A4, N 10 |
|---|---|---|---|---|
| gentle → sector's path, three quarters | 37% | 38% | 8% | 14% |
| straight → sector's path, half | 13% | 3% | 21% | 31% |
| stop on sector's path, half | 17% | 12% | 19% | 29% |

Every cell is in tables-output.txt and score-output.txt.

## 5. Predictions held / missed

score82.py checked 1,223 entries: the per-world pass and catch ranges, every group entry and kind verdict, the
counting rule, the named shares and decided counts, the unflagged-wrong ranges, and the spacing claims.
- **1,197 held.**
- **11 missed without a coin-flip mark.**
- **15 coin-flip misses.**

| # | prediction | outcome |
|---|---|---|
| P1 | gates 1, C1, 3, 4 pass; both blocks; 18-32 min | **held**: all gates; 22.1 min |
| P2 | false rates in 18 ranges; E6, H6 ≤ 7.5% (firm); M6 sector ≤ 7.5% (cf) | **held** in all 18; M6 sector 7.3% |
| P3 | pass shares per world and arm | **held** in all (e.g. M6 honest movers 22.0 / 12.6 / 55.9% in 13-24 / 6-14 / 47-61) |
| P4 | catch per world and arm, route first-held groups; three statements in words | **held** except 8 range misses (below): five on M6 cells with 4-18 stands, one rounding edge, two first-held groups. [F5] **Three statements in words missed** (not scored by score82.py): under M "fewer than one in four passing straight settlers is caught along any path" (tent's path 26.0%); "stoppers are caught 7-40%" (sweep's path 5.7%); the paired subset "8-40% against 90-100% under E" (M6 5.7 and 7.0%; E6 84.7 and 84.9%) |
| P5 | group entries and kind verdicts, E6 / H6 / M6 / A6 at N 20, 40 | 4 entry misses and 2 verdict misses, **all coin flips**: E6 and A6 stoppers on the sector's path at N 20 came out yes (80%) where planning had 76%; H6 gentle → tent's path at N 20, 75% (85, yes); H6 slowing drifter at N 40, 25% (70, no) |
| P6 | H "costs nothing" (cf); M "costs" (firm) | **H missed (the coin flip named in advance)**: costs, on the one stratum named; **M held** |
| P7 | counting rule; named shares; decided per group | E6, H6, A6 count at both N, **held**; M6 at N 20 does not, **held**; **M6 at N 40 counts (cf miss)**: sector named 26 of 30 against planning's 79%; decided per group under M6 at N 40 tent 9.1 and sector 5.6, just above ranges 6.6-8.9 and 3.6-5.6 (2 misses) |
| P8 | unflagged wrong ranges | **held** except one: E6 at N 40, whole group gentle → sector's path, 28.9% against 32-61 |
| P9 | named shares at N 5 and 10 | **held** in all (A4 tent, N 5: 52.1% in 33-57) |
| P10 | A6 counts at N 5 and 10 (firm); A4 / R4 not at N 5 (firm), not at N 10 (cf) | **held** except the coin flip: A4 and R4 count at N 10 (tent wrong 2 of 108, not the 7.6% planning had) |
| P11 | small-group separation; nine kinds at no small N; A6 N 10: 6 of 9 | **held**: A6 N 10 separates exactly the six kinds named, A4 none, N 5 none. 5 entry misses, all coin flips (A4 / R4 N 10 random place at 75%, 79; slowing drifter at 100%, 78; A6 N 5 stop on tent's path at 75%, 69) |
| P12 | 18-32 min | **held**: 22.1 min |

**The 11 misses without a coin-flip mark:**
- M6 gentle catches toward the three paths (1 of 5, 1 of 4 and 2 of 6 passing). Their ranges came from 1-2
  planning stands.
- M6 stoppers on the sector's path, first held at looks 4-5 (2 of 7) and in the "not held" group (2 of 18).
  [F4] That group (`held_none`) also holds the writers held at look 0, not only those never held.
- E6 stoppers on the sweep's path held at looks 4-5: 75.0% against 77-100.
- H6 stoppers on the sweep's path in the "not held" group: 2 of 65 (3.1%) against 0-3.
- A4 gentle → sector's path: 27 of 87 (31.03%) against 5-31.
- M6 decided per named group at N 40, tent and sector (above).
- E6 unflagged wrong at N 40, whole gentle group along the sector's path (above).

[F5] None of them changes a verdict. One of them feeds a Madison stratum: the gentle catch along the tent's path
(1 of 5, 20% against 84-100) is one of the catches failing condition (iii) of Madison's spacing claim. Madison's
"costs" is decided many times over without it.

[F4] Predictions.md §1.2 cites "E7 below" for the same-last-look argument; it is E5. Predictions.md is left
unchanged.

**What the misses say.** Every verdict-level miss was a coin flip, and the three that matter most come from two
cells.
- **The stopper on the sector's path at N 20 and half the group.**
  - On even spacing it came out 80% (yes) under #78's and under this run's thresholds, where planning had 76%
    and #78 had 77%.
  - On Hamilton's calendar it came out 75% (no).

  So "even spacing separates all nine at 20" and "Hamilton's calendar costs" both turn on a cell that keeps
  landing within a few points of 80. The per-writer catch of those stoppers is the same on both calendars
  (68.4 against 66.2% on the same writers).
- **The counting rule at N 40 under Madison** (sector named 87%, not 79%).

## 6. What this establishes, and what it does not

**Within the declared synthetic system** (blur 0.01, the default pool, check blur × 1.25, settle rates 0.6 and 0.8,
the frozen operating point, #78's five-window checks extended to dated looks as declared in predictions.md §1.3,
spans held at #78's), the pilot establishes six things:
1. **The time-aware machinery is #78's at even spacing.** It matches bit for bit on 120 of #78's own stands and on
   60 fresh ones, and the even arm on fresh writers reproduces #78's per-writer numbers.
2. **A Hamilton-shaped calendar** (fortnightly gaps, then a burst of one- to four-day gaps) **leaves the per-writer
   test and its false rates as they were.** The group warning separates eight of nine kinds at 20 writers and
   nine at 40. The one stratum lost is the borderline stopper cell, and per writer those stoppers are caught
   alike on both calendars. By the frozen rule this calendar "costs", on that one stratum, and the result
   stands as frozen. The gentle blind spot is a little larger on it (unflagged wrong answers 37 → 47% at three
   quarters of a group of 20).
3. **A Madison-shaped calendar** (one early essay, then five within eight days, twelve weeks later) **defeats the
   six-look reading.**
   - [F1] Under the declared dated-time check most honest writers fail the checks (22 / 13 / 56% pass); with the
     line in look number 99% pass (reviewer's probe).
   - The settlers who pass are mostly not caught: 7-34%, against 85-100% for the same writers on the even
     calendar.
   - No kind is separated in groups.
   - Groups with straight settlers or stoppers along the sector's path answer wrongly unwarned in 36-53% of
     groups.

   This follows from the dates as the construction predicted (predictions E4 and E6). With one long window
   carrying nearly all the motion and the rest crowded together, the rule fitted at a free pace imitates
   almost any arrival. [F1] The two collapses rest on different things:
   - **The pass collapse rests on the declared dated-time G1.** With G1 fitted in look number (the reviewer's
     probe on all 1,200 run stands and 4,000 calibration stands; after the run, per writer only, no group
     tallies), honest writers pass 99.0-99.2%.
   - **The blindness to settlers does not rest on it.** Recalibrated on the look-number passing set (30.77 /
     3.50), the false rate is 1.3 / 4.1 / 0.8%, and settlers are caught near it: straight settlers 11.4 / 7.8 /
     4.5%, stoppers 11.1 / 8.5 / 5.5%, gentle settlers 4-6%, the slowing drifter 4.1%. The exception is the
     random place, at 40.6%.
   - So the dated check does not cause the blindness. It selects the few writers whose burst shows visible
     motion, which is why M6's catch (7-34%) is higher than the look-number reading's.

   "Much like two looks" is an interpretation of the mechanism: no two-look arm was run.
4. [F6] **Groups of five fail the frozen separation test for every kind** at four or six looks, because it
   needs the half-group cell (two settlers in five), where the warning fires in at most 5% of groups. Groups of
   five with four or five settlers are flagged 85-100% at six looks for the straight settlers and the slowing
   drifter.
5. **Groups of ten separate six of the nine kinds at six looks and none at four.** At six looks the stoppers
   along the tent's and the sector's paths, and on a random drawing's path, are not separated.
6. **Naming the drawing at all:** a group of five is named about half the time under the tent at four looks
   and 93% at six. The counting rule holds at six looks for groups of five and of ten, and at four looks only
   for groups of ten.

**It does not establish:**
- Anything about real writers: whether they settle, how fast, toward what, or whether they move by our rule at
  all.
- That the mapping of days to rule time is right. Only gap ratios were used, with the span held at #78's. An arm
  at the span the real days imply was not run, because no days-per-rule-time is defensible (predictions.md
  §1.2). [F7] The equivalence stated there ("the pattern arm with every writer's pace rescaled") holds for
  movers and route settlers only. The straight, gentle and slowing worlds settle at 0.6 or 0.8 per even
  interval of dated time, so a real-span arm would also re-declare how fast they settle, unless the settle were
  declared per day. That strengthens the conclusion. The span convention is also what makes Madison's burst
  last 0.44 of one interval. How much Madison's result depends on the convention was not probed.
- That the dated-time extension of the checks is the right one, for G1 especially. It is this run's
  declaration. [F1] Madison's pass collapse depends on it; his blindness to settlers does not, and with the
  line in look number it is worse (point 3 above).
- That these two calendars stand for the corpus. They are its only two six-look runs at clause level (#81), and
  both are Publius, defending clauses they describe.
- That a real test can use six-look groups at all. #81's clause-level supply is two six-look stands, below the
  five and ten tried here. Groups of 5 and 10 were measured as synthetic groups, not as available ones.
- Whether a rule for reading clustered runs (for example, as fewer looks) would recover anything. It was not
  tried.

Every answer here is conditional on the bridge premise (#64 SCOPE-V2 §0): that real stands move by our law under
the drawing the theory should use.

**The rule's standing.** The motion rule is W-030, whose recorded scope reads, word for word from
`theory/APPROVALS.jsonl`:

> Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

Nothing here is adopted. The drawing rule stays unselected (#8). The calendars, the mapping, the dated-time checks
and fits, the test, its thresholds and the group rule are this pilot's declarations, not proposals for the theory.

## 7. A line for Will (plain words), with the head's pick

[F1, F2, F3, F6, F9] Rewritten after review. The pick is the head's.

> Real essays do not come evenly spaced, so we re-ran the six-essay test on the calendars of the only two writers in
> the collection with six or more dated essays on one clause. Hamilton on the taxing power wrote a fortnight apart
> and then every few days. On the apportionment of representatives, the essays usually given to Madison came as
> one essay, then nothing for twelve weeks, then five essays in eight days. Federalist 54 to 58 were once disputed
> between Madison and Hamilton. We used the same made-up writers on each calendar, and the test was told the
> dates.
>
> On Hamilton's calendar, writers heading straight for a place of their own are caught nine times in ten or more,
> as with even spacing. A writer who moves our way is wrongly flagged about one time in twenty or less. Others are
> caught less often:
> - a writer heading for his place more gently: 25 to 76 times in a hundred, depending on the path;
> - a writer who moves our way and then stops, along the path of the drawing that keeps each cell within its own
>   distance from the top point: 66 times in a hundred.
>
> Over a group, the warning tells mixed groups from groups of writers who all move our way for eight of the nine
> kinds we tried when there are 20 writers, and for all nine when there are 40.
>
> But the test we fixed in advance, "this calendar costs nothing", did not pass. It failed on that stopping writer
> in groups of 20: 75 groups in a hundred were flagged, against the 80 required. On the even calendar the same
> writers came out at exactly 80. Two other things got worse:
> - When three quarters of a group of 20 head gently along that drawing's path, groups that name the wrong drawing
>   with no warning rise from 37 in a hundred to 47.
> - A writer who drifts in a straight line and slows down is less often accepted as really moving: 66 times in a
>   hundred, against 89.
>
> On Madison's calendar the test goes nearly blind. With the checks as we set them, most writers who move our way
> fail the checks that a writer's essays really move. If those checks ignore the dates, nearly all of them pass,
> but then writers heading for a place of their own are caught hardly more often than writers who move our way are
> wrongly flagged, except those heading for a random place (about two in five) [R1]. With the checks as we set them,
> no kind is told from groups of writers who all move our way, and groups often name the wrong drawing with no
> warning; for the reading that ignores the dates we checked writers one by one only, not groups [R1]. Six essays bunched like that behave much like two looks, one before the long
> silence and one after it. We did not run a two-look version.
>
> With even spacing and small groups:
> - In groups of five, the warning fires reliably when four or five of the five are heading for a place of their
>   own, but almost never when two are.
> - Ten writers with six essays each are enough for six of the nine kinds.
> - With four essays, groups of ten pass the test we fixed for none.
>
> Should a real test count a writer's looks by how his essays are spread in time, with the rule fixed before any
> essay is read, so that a lone early essay followed by a long silence is set aside rather than counted?
>
> **Head's pick:** yes.
> - Count a writer's looks by their spread in time, under a rule fixed before any essay is read.
> - A lone essay followed by a long silence is set aside, not counted. So Madison's run reads as a five-look burst
>   (gaps 1 : 3 : 3 : 1), not as two looks and not as six.
> - State what any such rule does to #81's supply:
>   - Madison's run drops out of the six-look count, leaving one clause-level run of six or more: Hamilton on the
>     taxing power, whose first gap of 15 days is no lone silence beside his second of 16 (counting, here and below, with a rule that compares the first gap with the later ones; a fixed day threshold or the owner's fraction rule can count differently) [R2].
>   - Runs led by a long gap shrink. Madison on House elections (78 : 1 : 10) drops below four looks. At section
>     level, Hamilton on Article I section 3 (107 : 1 : 81) keeps four under a rule that compares the first gap with the later ones (its later 81-day gap is itself long) and drops to three under a fixed day threshold or the fraction rule: "four or three" [R2].
>   - Hamilton on armies (28 : 1 : 2 : 1) keeps exactly four once its lone first essay is set aside. It drops
>     below four under the owner's example rule below.
>   - So the four-look supply that #64's design needs, at least ten stands, moves further away.
> - The reviewer's observation about the owner's example rule: "an essay counts as a separate look only if the gap
>   before it is at least a stated fraction of the run's longest gap". That rule keeps Hamilton at six and cuts
>   Madison to two only for a fraction between 3.7 and 6.25% of the longest gap. That narrow window is a property
>   of that example, not a rule proposed here.
> - Before any of this, the first check on the real dated essays comes first: do they mostly move inward and
>   downward, the way our rule says? A failure rules this plan out; a pass validates nothing.

[F3] **Owner's note on the head's supply wording.** The head's list put Hamilton on armies among the runs that
drop below four. Setting aside its lone first essay (Federalist 8, 28 days before 23) leaves four looks (23, 24,
25, 26; gaps 1 : 2 : 1). It drops below four only under the example fraction rule (the reviewer's count, five
looks to three). The line above states both. At section level, the runs of six or more each keep six or more
once a lone lead essay is set aside (Brutus on Article I section 8, 7 to 6; Madison on Article I section 2, 8
to 7), from #81's count-output.txt. The supply figures here are the owner's reading of #81's table and were not
recounted with code.

## 8. What was not run

- An arm at the span the real days imply (no days-per-rule-time is defensible; predictions.md §1.2).
- Hamilton's last six looks (16 : 4 : 1 : 3 : 3), his full seven, and any other run from #81's table (the
  section-level runs, the four- and five-look runs).
- Four looks under uneven spacing; five looks; seven or more; mixing calendars or look counts within one group.
- A rule that reads a clustered run as fewer looks, a two-look arm [F1], or the head's rule that sets a lone
  early essay aside (Madison as a five-look burst, 1 : 3 : 3 : 1).
- G1 in look number on the uneven calendars, in the run. [F1] The reviewer ran it after the run, per writer only,
  on Madison's calendar (review-probe-mlook82.py). Its group tallies and Hamilton's calendar were not run.
- [F7] Any other span convention: how much Madison's result depends on holding the span at #78's five even
  intervals was not probed.
- Small groups on the uneven calendars; small groups at N 20 and 40 beyond #78's arms; groups of 15.
- The drop (#76), any other operating point, settle rates other than 0.6 and 0.8, other blurs, pools or check
  blurs.
- Any real text.

## 9. Runtime

- Process wall 1,323 s (22.1 min) of the 40-minute cap:
  - gate C1 137 s (process +137);
  - block A 602 s;
  - block B 570 s;
  - gates and tallies 14 s.

  Nothing was cut. Start 23:52:54 and end 00:14:58 CDT (start-time.txt).
- 5,188 s user CPU with 4 workers. `/usr/bin/time -l` reports 214 MB as the largest single process's peak resident
  memory, not the total over the five processes (time-output.txt).
- Before the predictions:
  - calibration 1,194 s (keys cu82, 4,000 stands);
  - planning 642 s (keys pu82, 600 stands);
  - wiring test 86 s;
  - smoke 93 s;
  - the stopped first calibration, about 20 minutes.
