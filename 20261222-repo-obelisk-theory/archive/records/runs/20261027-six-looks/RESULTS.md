# Results: six dated looks per writer against four (tracker #78)

```text
tracker: #78   owner: quintus-prime   reviewer: starscream (as the issue names; never the owner)
worktree: .claude/worktrees/obelisk-head-2-a53011
predictions and script: committed by the head at cca0ae8 BEFORE the run (predictions.md sha256 6e15cba1…, six78.py
  git blob f587a66b…, including the head's decisions on gate 2 recorded there). The run printed cca0ae8 as HEAD
  and as the commit that last touched predictions.md, with the same sha256 and blob.
run: 2026-10-27 21:27:17 to 21:49:11 CDT, /usr/bin/python3 -I 3.9.6, 4 workers, an empty scratch working
  directory, sector grid blob 5ec09901ab51 (asserted). The only uncommitted files the run reported were its own
  outputs (run-output.txt, start-time.txt).
outputs: run-output.txt (printed tables), results78.json (every tally), time-output.txt, start-time.txt.
  tables78.py was written while the run was in progress, before results78.json existed. It and
  tables-output.txt only re-read results78.json.
status: synthetic pilot. Nothing is adopted. The drawing rule stays unselected (tracker #8).
first version: committed by the head at c76ed6f.
review: starscream, review.md committed at a5b1f43: PASS WITH CHANGES, 6 findings (F1, F2 moderate; F3-F6 minor).
  The full 3,000-stand rerun reproduces bit for bit. Reviewer probe files (written during the review, not
  committed in advance): review-probe-rerun_full78.py, review-probe-cmp78.py, review-probe-calchk78.py,
  review-probe-calrep78.py, review-probe-ident78.py, review-probe-unflag78.py, with their outputs.
this version: findings F1-F6 applied in RESULTS.md only, with no rerun. Each change is marked [F1]-[F6]. The pick
  in §7 is the head's, replacing the owner's draft.
```

## 1. In plain words

#76 built a test, writer by writer: do a writer's dated looks fit "heading straight for a place of his own and
slowing" better than they fit our rule? With four looks it missed about half of the writers heading for a place
along the path of the drawing that keeps each cell within its own distance from the top point (the sector). This
pilot gave every made-up writer **six** dated looks. It then read the very same writers twice: once with all six
looks, and once with only their first four. Each reading has its own margin, set in advance on separate honest
writers. Everything else was #76's.

**Honest writers are still rarely called settlers.** Across the three drawings the rate is 1.1 / 4.5 / 3.2% at
six looks, against 1.4 / 4.5 / 2.3% at four. The designed bound is one in twenty.

**Six looks see most of what four looks missed, writer by writer.** On the same writers:
- Straight settlers heading for a place along the sector's path are caught 93.5% of the time at six looks,
  against 46.6% at four. Along the other two drawings' paths, 99.6% and 99.2%, against 84.6% and 56.4%.
- Writers who move by the rule and then stop are caught 99-100% of the time once the stop shows within the first
  four looks. Those who stop at look four or five are seen only with six looks: 82-91% caught.
- Settlers heading toward random places are caught 94% (against 70%). Slowing drifters are caught 93%; at four
  looks only 13% of them pass the motion checks at all.

**Counted over a group, six looks separate almost every kind of settler #76 tried from honest groups.** At four
looks the count separates 2 of #76's nine kinds in groups of 20 and 6 in groups of 40. [F3] #76 found 3 at 20:
here the random-place settlers fell to 76.7% at half the group, against #76's 84%. At 40 the six kinds are the
same as #76's. At six looks the count separates 8 of 9 in groups of 20 and all 9 in groups of 40. The gentle
settlers below are separated at neither size.

The one left at 20 is writers who move by our rule and stop along the sector's path. With half the group such
writers, the warning fired on 77-79% of groups under each drawing, just short of the 80% the rule fixed in
advance. Part of the reason is built into the construction. [F6] 27% of those "stoppers" who pass the checks
(576 of 2,131) are never held within the six looks, and in the code such a writer is the honest mover's own
world. So they are honest movers exactly, flagged at the movers' rate (28 of 576, 4.9%). That share was known
before the run (#76 E3, this run's E4, planning's held counts) and is part of the frozen definition of the kind,
so it explains the miss without softening it. The deciding cell, 116 of 150 groups, has a 95% interval of
69.8-83.8%. The three truths share the same settler writers, so the three near-misses are not three independent
confirmations.

So the claim fixed in advance, that six looks close the four-look blind spot along that path, **comes out "not
closed"**. It fails by about three points, at groups of 20, for the stoppers only. For straight settlers along
that path it closes at both sizes.

**Six looks do not see a gentler settler, and they let him in.** A writer who covers only a fifth of his
remaining way each look (instead of two fifths) stays close to our rule's motion even over six looks. Heading
along the sector's path he is caught 23% of the time, and along the third drawing's path 17%.

At four looks such writers mostly fail the motion checks and never count: 7-9% pass. At six looks 42-46% pass,
so they enter the group's answer. With the tent true and three quarters of a group of 20 gently settling along
the sector's path, the answer is wrong in 101 of 150 groups, and the two warnings together flag 11 of them.

[F1] **So six looks make this blind spot larger, not smaller.** At four looks most such groups are refused for
too few passing writers. At six they are all answered, often wrongly and with no warning. These figures are
pooled over the three truths, from the reviewer's probe on results78.json. With three quarters of a group of 20
gently settling along the sector's path, groups that name the wrong drawing with neither warning raised rise
from 10% (43 of 450) at four looks to **31%** (140 of 450) at six. With the whole group so made, they rise from
11% to 52%. Along the sweep's path the three-quarter figure goes from 6% to 16%. For straight settlers and
stoppers along the sector's path the trade runs the other way: at half a group of 20, unflagged wrong answers
fall from 22% to 0% and from 23% to 5%. This wrong-answer consequence was **not predicted**, since P11 bounded
only the quarter-group cells. It is a measured observation and is not scored.

So the general claim, that the count tells mixed groups from honest ones, still fails at six looks, now on
gentle settlers. Six looks against four is a trade between kinds of settler, not a clear win.

**What six looks buy and cost.** Under the tent, a group of 20 six-look writers gives about as many writers who
count (13.1) as a group of 40 four-look writers (13.2). But the corpus is expected to hold few writers with six
or more dated looks on one subject, and the pilot spaced its looks evenly where real ones are not (§6, [F5]).
Groups smaller than 20 were tested at neither look count.

## 2. What was run

Exactly as frozen in predictions.md §1 and the script's docstring:
- **Stands.** pilot64's default pool on fresh keys sx78: 3,000 stands in two blocks of 1,500. Both completed.
- **Looks.** Six dated looks each, at blur 0.01. The four-look reading is the same records and noise cut to four
  looks.
- **Five-window checks.** The motion checks at five windows are pilot64's own code at n = 5 (predictions.md
  §1.3). This is this run's declaration, not v2.1's.
- **Kinds.** #76's nine (straight settlers toward each drawing's path; rule-then-stop on each drawing's path;
  random places; random drawings; slowing drifters), plus the gentle straight settle at 0.8 per look toward each
  drawing's path.
- **Arms.** A4 (four looks) and A6 (six looks) had thresholds recalibrated on the same calibration keys:
  16.733 / 4.2072 and 15.786 / 3.0128. R4 is four looks at #76's thresholds.
- **Group rules.** The group warning R_set and the separation rule are #76's. N is 20 and 40; fractions are
  0-100%. The drop was not run.

## 3. Gates and self-tests

- **Gate 1 (self-tests): PASS.** settler76's own self-tests ran unchanged, followed by this file's: the
  five-window settle fits, the truncation identity, and the adversarial tables for the extended verdict and the
  closing claim (run-output.txt lines 24-55).
- **Gate 2: PASS, on all 14 of #76's ranges, read on R4.** The soft range came in: straight settlers toward a
  random place, 71.7%, with a fresh 95% interval of 69.6-73.7%, against #76's 68-82%. So the head's decision on
  it was not needed.
- **Gate 3: PASS.** The copied rule fit equals pilot64's best, and S_c ≤ S_a ≤ S_a(v2.1 grid). It was asserted
  on every stand, world and look count.
- **Gate 4: PASS.**
  - Asserted on every stand: decel6's first four looks equal adversary_world's, and every late stopper's first
    four looks equal the mover's.
  - On 150 of 150 checked stands: gen6's first four records equal #76's generator's; the five-window scoring read
    at three windows equals a fresh three-window scoring; and **#76's whole pipeline (settler76.run_job) gives
    identical stand statistics, Δs, pass and first-held look for all eleven of #76's worlds**.
- **Both blocks complete; nothing was cut. Status: complete.**

A4 against #76's ranges, reported and not gating: all 14 also in.

## 4. Results

### 4.1 Honest writers wrongly called settlers (passing on their own)

| | tent | sector | sweep |
|---|---|---|---|
| four looks, A4 (passing) | 1.4% (14 of 988) | 4.5% (56 of 1,252) | 2.3% (68 of 2,898) |
| four looks, R4 (#76's thresholds) | 1.4% | 4.7% | 2.4% |
| six looks, A6 (passing) | 1.1% (21 of 1,958) | 4.5% (90 of 1,983) | 3.2% (95 of 2,977) |
| paired (passing at both): A4 / A6 | 1.4 / 1.3% | 4.5 / 4.4% | 2.3 / 3.3% |

R_set flagged **none** of the pure-mover groups, in any arm, at either N.

### 4.2 Each writer on his own (3,000 stands per world; among stands passing the checks on their own)

| world | pass, four → six looks | settler-like, A4 → A6 | of A6's: by straight settle (b) / by stopped rule (c) |
|---|---|---|---|
| straight → tent's path | 63.3 → 75.5% | 84.6 → **98.9%** | 86 / 98% |
| straight → sector's path | 61.3 → 74.3% | 46.6 → **92.7%** | 69 / 91% |
| straight → sweep's path | 63.9 → 75.8% | 56.4 → **98.7%** | 83 / 98% |
| gentle → tent's path | 8.2 → 44.9% | 58.4 → 51.7% | 26 / 46% |
| gentle → sector's path | 6.8 → 41.6% | 18.2 → **22.8%** | 6 / 19% |
| gentle → sweep's path | 9.3 → 46.4% | 20.8 → **17.1%** | 5 / 14% |
| stop on tent's path: all / held 1-3 / held 4-5 | 39.9 → 63.9% | 86.5 → 92.6 / 94.3 → 100.0 / — → 90.8% | 77 / 93% |
| stop on sector's path: all / held 1-3 / held 4-5 | 49.2 → 71.0% | 46.2 → 69.1 / 86.1 → 99.8 / — → 84.1% | 54 / 69% |
| stop on sweep's path: all / held 1-3 / held 4-5 | 82.7 → 83.7% | 74.8 → 91.1 / 92.9 → 98.7 / — → 81.8% | 86 / 91% |
| straight → random place | 65.0 → 88.8% | 70.3 → 92.6% | 76 / 85% |
| slowing drifter | 13.4 → 89.7% | 87.3 → 89.4% | 38 / 89% |
| honest mover, tent / sector / sweep | 32.9 / 41.7 / 96.6 → 65.3 / 66.1 / 99.2% | (§4.1) | |

**The paired subset** (the same writers, passing at both look counts; A4 → A6):
- straight settlers: 84.6 → 99.6 (tent's path), 46.6 → **93.5** (sector's path, +46.9), 56.4 → 99.2 (sweep's
  path);
- stoppers: 86.5 → 99.1 (tent's path), 46.0 → 75.6 (sector's path, +29.6), 74.7 → 91.3 (sweep's path);
- random place: 70.3 → 94.0;
- slowing drifter: 87.3 → 92.8;
- gentle settlers: 58.6 → 75.0 (tent's path), 18.3 → **22.8** (sector's path), 20.5 → **19.1** (sweep's path).

Writers with "stop on the sector's path" who pass at six looks fall into three groups. 868 are held at looks
1-3 (99.8% caught). 687 are held at looks 4-5 (84.1% caught). 576 are not held within the looks, or are held
from look 0 (28 flagged). That third group is honest movers by construction (predictions E4).

### 4.3 The group warning R_set: lowest share of named groups flagged over the three truths (%), at 25 / 50 / 75 / 100%

Separation needs at least 80% under every truth at 50%, 75% and 100%.

| kind | four looks, N 20 | six looks, N 20 | four looks, N 40 | six looks, N 40 |
|---|---|---|---|---|
| straight → tent's path | 16.7 / 90.7 / 99.3 / 100 **yes** | 44.7 / 100 / 100 / 100 **yes** | 68 / 100 / 100 / 100 **yes** | 94.7 / 100 / 100 / 100 **yes** |
| straight → sector's path | 2.7 / 37.3 / 68 / 90.7 no | 32 / 98.7 / 100 / 100 **yes** | 6.7 / 66.7 / 92 / 97.3 no | 92 / 100 / 100 / 100 **yes** |
| straight → sweep's path | 4 / 58 / 86.7 / 99.3 no | 44.7 / 100 / 100 / 100 **yes** | 18.7 / 90.7 / 100 / 100 **yes** | 94.7 / 100 / 100 / 100 **yes** |
| stop on tent's path | 5.3 / 56.7 / 94 / 99.3 no | 17.3 / 91.3 / 100 / 100 **yes** | 17.3 / 88 / 100 / 100 **yes** | 77.3 / 100 / 100 / 100 **yes** |
| stop on sector's path | 2.7 / 24 / 47.3 / 84 no | 7.3 / **76.7** / 98 / 100 no | 5.3 / 37.3 / 92 / 100 no | 49.3 / 98.7 / 100 / 100 **yes** |
| stop on sweep's path | 18.7 / 92.7 / 100 / 100 **yes** | 48 / 100 / 100 / 100 **yes** | 70.7 / 100 / 100 / 100 **yes** | 93.3 / 100 / 100 / 100 **yes** |
| straight → random place | 10 / 76.7 / 95.3 / 99.3 no | 54.7 / 100 / 100 / 100 **yes** | 48 / 97.3 / 100 / 100 **yes** | 100 / 100 / 100 / 100 **yes** |
| stop on a random drawing's path | 6.7 / 64.7 / 90.7 / 99.3 no | 21.3 / 94.7 / 100 / 100 **yes** | 36 / 90.7 / 100 / 100 **yes** | 78.7 / 100 / 100 / 100 **yes** |
| slowing drifter | 0 / 4 / 29.3 / 93.8 no | 54.7 / 100 / 100 / 100 **yes** | 0 / 14.7 / 56 / 98.5 no | 100 / 100 / 100 / 100 **yes** |
| gentle → tent's path | 0 / 0 / 4 / 63.2 no | 0.7 / 27.3 / 54 / 81.3 no | 0 / 1.3 / 8 / 55.3 no | 9.3 / 49.3 / 90.7 / 100 no |
| gentle → sector's path | 0 / 0 / 1.3 / 4 no | 0 / 2.7 / 8.7 / 22 no | 0 / 0 / 0 / 8.1 no | 0 / 8 / 20 / 44 no |
| gentle → sweep's path | 0 / 0 / 0 / 12.8 no | 0 / 1.3 / 2 / 12 no | 0 / 0 / 0 / 5.4 no | 0 / 0 / 14.7 / 25.3 no |

- **Kinds separated, of #76's nine.** Four looks: 2 (N 20) and 6 (N 40). Six looks: 8 (N 20) and 9 (N 40). With
  #76's thresholds (R4) the four-look verdicts are the same.
- **The deciding cell.** Stop on the sector's path, six looks, N 20, 50%: 116 / 118 / 115 of 150 groups flagged
  under the tent / sector / sweep (77.3 / 78.7 / 76.7%). [F6] The 95% interval for 116 of 150 is 69.8-83.8%. The
  three truths share their settler writers, so they are not independent.
- **Overall** (#76's nine kinds at both N): **no** at four looks and **no** at six. **Extended** (with the
  gentle settles): **no** at both.
- **The closing claim: not closed.** Condition (i) holds: at four looks neither sector-path kind separates.
  Condition (iii) holds: the six-look false rate is at most 4.5% under each drawing. Condition (ii) fails at
  N 20 for the stoppers.

### 4.4 Coverage of wrong answers (tent true, N 20, quarter of the group)

Wrong named groups (of about 150), and how many R_set / R_p / either flagged:

| kind | four looks | six looks |
|---|---|---|
| straight → tent's path | 16: 12 / 16 / 16 | 22: 19 / 22 / 22 |
| straight → sector's path | **80: 10 / 23 / 30 (38%)** | **43: 26 / 29 / 41 (95%)** |
| straight → sweep's path | 92: 23 / 52 / 64 (70%) | 63: 43 / 53 / 62 (98%) |
| stop on tent's path | 10: 5 / 8 / 9 | 7: 4 / 7 / 7 |
| stop on sector's path | **59: 11 / 12 / 18 (31%)** | **35: 12 / 20 / 25 (71%)** |
| stop on sweep's path | 139: 81 / 28 / 90 (65%) | 119: 85 / 59 / 99 (83%) |
| straight → random place | 41: 23 / 14 / 32 (78%) | 14: 11 / 9 / 13 (93%) |
| stop on a random drawing's path | 75: 26 / 49 / 57 (76%) | 59: 36 / 52 / 52 (88%) |
| slowing drifter | 2: 0 / 0 / 0 | 0 |
| gentle → tent's / sector's / sweep's path | 3 / 3 / 6, flagged 1 / 0 / 1 | 0 / 1 / 3, flagged 0 / 0 / 2 |

At a quarter of the group, six looks halve the wrong answers caused by sector-path settlers, and the warnings
catch most of what remains.

**Where six looks make things worse** (tent true, N 20):
- **Straight settlers on the tent's own path.** At half the group the answer is wrong in 106 of 150 groups at
  six looks, against 50 at four. Every one of those wrong groups is flagged by both warnings, and the path-alone
  answer stays right.
- **Gentle settlers at three quarters.** Along the sector's path, 101 of 150 wrong at six looks with 11 flagged,
  against 29 of 63 named groups at four. Along the sweep's path, 92 of 150 with 39 flagged, against 26 of 76.
  They enter because they now pass the checks.

[F1] **Groups answered wrongly with neither warning raised**, pooled over the three truths (450 groups at N 20,
225 at N 40). These are from the reviewer's probe review-probe-unflag78.py, which reads results78.json.

| kind and fraction | four looks, N 20 | four looks, N 40 | six looks, N 20 | six looks, N 40 |
|---|---|---|---|---|
| gentle → sector's path, three quarters | 43 (10%) | 31 (14%) | **140 (31%)** | 67 (30%) |
| gentle → sector's path, whole group | 48 (11%) | 68 (30%) | **234 (52%)** | 84 (37%) |
| gentle → sweep's path, three quarters | 26 (6%) | 27 (12%) | 74 (16%) | 35 (16%) |
| straight → sector's path, half | 97 (22%) | 16 (7%) | 0 | 0 |
| stop on sector's path, half | 105 (23%) | 24 (11%) | 23 (5%) | 1 (0%) |

[R1] At four looks many gentle groups are refused (more than half under the tent at three quarters of a group of 20, 87 of 150; 53 under the sector; none under the sweep; more than eight in ten when the whole group is such writers). For example, at three quarters of a group of 20, only 310 of
450 are named. At six looks all are named.

Timed error for every kind and fraction is in tables-output.txt.

### 4.5 Honest groups, and the counting rule

**R_p on pure movers.** At four looks, 3 of 147 named groups of 20 under the tent, and 0 elsewhere. At six
looks, 0 everywhere.

**The population test's counting rule** (pilot64.counts): it **counts at both look counts and both N**. Pure
movers' timed error: 1 of 147 named groups (tent, four looks, N 20), and 0 otherwise.

| decided writers per named group | tent | sector | sweep |
|---|---|---|---|
| four looks, N 20 | 6.7 | 8.4 | 19.3 |
| six looks, N 20 | 13.1 | 13.2 | 19.9 |
| four looks, N 40 | 13.2 | 16.7 | 38.6 |
| six looks, N 40 | 26.1 | 26.4 | 39.7 |

Share of honest stands passing on their own, four → six looks: 32.9 → 65.3% (tent), 41.7 → 66.1% (sector) and
96.6 → 99.2% (sweep).

**In groups.** The settler-like share among decided movers matches the per-stand rate to within 0.1 point in
every arm. Each kind's in-group share is within 3 points of its per-stand rate (tables-output.txt).

## 5. Predictions held / missed

| # | prediction | outcome |
|---|---|---|
| P1 | gates 1, 3, 4 pass; both blocks; gate 2 in all 14 ranges (the soft one at risk) | **held**: all gates; chord_random 71.7% |
| P2 | false rates in 6 ranges; six looks ≤ 7.5% (firm); paired within 2 points | **held**: 1.4 / 4.5 / 2.3 and 1.1 / 4.5 / 3.2%; paired differences 0.1-1.0 |
| P3 | pass shares, 28 ranges | **held** in all 28 |
| P4 | catch, 31 ranges; (c) above (b) for chord, gentle and drifter worlds, with three coin flips named in it (chord_random at four and at six looks, gentle toward the sector's path at four); (b) alone above half at six and under 25% at four (sector and sweep paths); gentle along the sweep's path lower at six (coin flip) | **31 ranges held**. [F4] **One coin-flip miss**: the statement named chord_random among its coin flips, so it covered it. At four looks (b) beat (c), 986 against 921 (R4: 985 against 982). At six looks (c) won, 2,263 against 2,033. Every other shape statement held, as did the coin flip on the gentle settler (17.1 against 20.8%) |
| P5 | paired, 22 ranges; gains: sector-path straight ≥ 30, sector-path stoppers ≥ 30 (coin flip), five others ≥ 10, gentle sector and sweep ≤ 10, drifter within ±10 | **22 ranges held**; **one word claim missed, a coin flip**: sector-path stoppers gained +29.6, against ≥ 30. All others held (+46.9; +15.1, +42.8, +12.6, +16.5, +23.7; +4.5, −1.4; +5.5) |
| P6 | in-group shares within 1.5 / 3 points | **held** |
| P7 | R_set on pure movers ≤ 3% | **held**: 0 everywhere |
| P8 | 96 fraction entries, 48 kind verdicts, kind counts | **2 of 96 entries missed, both coin flips**: four looks, N 40, stop on sweep's path at 25% (predicted yes, got 70.7%), and six looks, N 20, stop on sector's path at 50% (predicted yes, got 76.7%). **47 of 48 kind verdicts held**; the miss is the second of those cells, a coin flip. Kind counts 2 / 6 / 8 / 9, each within its range (6-look N 20: 8, in 8-9) |
| P9 | four looks overall no (firm); six looks overall yes (coin flip); extended no (firm) | **two held, one missed**: the six-look overall verdict is no (the same coin-flip cell) |
| P10 | closing claim "closed" (coin flip) | **missed**: "not closed", the same cell. Conditions (i) and (iii) held as predicted (firm) |
| P11 | fewer wrong groups at six looks; coverage bounds; R_set alone more at six; ≤ 5% wrong for drifters and gentle at 25%; error directions | **held** in all, including the coin flip (straight on tent's path at 50%: 33.3 → 70.7%) |
| P12 | R_p on honest groups ≤ 4% / ≤ 2% | **held**: 2.0% and 0 |
| P13 | counts yes everywhere; ≥ 98% named; error ≤ 1.5%; 12 ranges of decided per group | **held** in all (tent, four looks, N 20: named exactly 98.0%) |
| P14 | 18-32 minutes | **held**: 21.9 minutes |

**What the misses say.** There are six misses [F4], and every one was marked a coin flip. Three of them are one
cell seen three times: stoppers on the sector's path, six looks, groups of 20, half the group. That cell decides
the six-look overall verdict and the closing claim. It fell about 3 points short under all three truths, which
share their settler writers [F6], and its 95% interval (69.8-83.8%) contains the 80% line.

The other three:
- the same kind's paired gain, short by 0.4 point;
- a quarter-group cell that does not enter any verdict;
- [F4] the straight settle edging out the stopped rule for random-place settlers at four looks.

## 6. What this establishes, and what it does not

**Within the declared synthetic system** (blur 0.01, the default pool, check blur × 1.25, settle rates 0.6 and
0.8, this run's five-window extension of v2.1's checks, the frozen operating point of 2.5% per threshold and a
group chance rate of 5%), the pilot establishes six things:
1. The per-writer test calibrated at six looks carries over to fresh writers. It wrongly calls an honest writer
   a settler 1.1 / 4.5 / 3.2% of the time, within its designed bound of 5% under each drawing.
2. **On the same writers, six looks largely close the per-writer blind spot for settlers who arrive within the
   looks.** Straight settlers along the sector's path are caught 46.6% → 93.5% of the time. Stoppers along it
   are caught 86.1% → 99.8% among those held at looks 1-3.
3. **As a group warning, six looks separate eight of #76's nine kinds with 20 writers and all nine with 40.**
   Four looks separate two and six. The one kind left at 20 is stoppers along the sector's path, about 3 points
   short. [F6] 27% of the passing writers of that kind are honest movers exactly, by construction. The share was
   known before the run and frozen into the kind's definition. The cell's 95% interval is 69.8-83.8%.
4. **The frozen claim "six looks close the four-look blind spot along the sector's path" is not closed**, by
   that one stratum. It closes for straight settlers at both sizes, and for stoppers at 40.
5. **Six looks do not see a gentle settler** (0.8 per look) along the sector's or the sweep's path: caught 23%
   and 17%. [F1] **They make his blind spot larger.** [R1] At four looks many groups of such writers are refused (more than half under the tent at three quarters, more than eight in ten for the whole group).
   At six they are answered, wrongly and unwarned. At three quarters of a group of 20 along the sector's path,
   unflagged wrong answers rise from 10% to 31% of groups. The general claim that the count tells mixed groups
   from honest ones fails at six looks too. Six against four is a trade between kinds of settler: six looks are
   better for settlers who arrive within the looks and worse for the gentle settler. The run does not say which
   kind matters more.
6. Under the tent, six looks double the writers who count per group (6.7 → 13.1 of 20). The counting rule
   holds at both look counts.

**It does not establish:**
- Anything about real writers: whether they settle, how fast, or toward what. The settle shapes, rates,
  targets, drift and random kinds are declarations.
- That the five-window extension of the checks is the right one. It is this run's declaration.
- That the thresholds carry to other blurs, pools, look counts or operating points. The reviewer's stricter
  variant was not used.
- That six looks are available. The cost depends on a count of the corpus that has not been made. #43 §1.2
  expects tens of writer-subject stands with two or more dated looks, many with two or three, and few with six
  or more. [F5] Its three worked examples, found by hand:
  - Brutus on the judiciary has five looks.
  - Hamilton on taxing has six essays but five looks, because two share a date.
  - Only the Federal Farmer on the size of the House reaches six looks, with gaps of a day and then about twelve
    weeks.

  This pilot spaces every writer's looks evenly (a quarter of his own pace apart). Five looks and uneven spacing
  were not run. A six-look reading can use only writers with six or more looks, while a four-look reading can
  use anyone with four or more by keeping his first four. Twenty is the smallest group tested, not a measured
  break-even, and at twenty the frozen claim failed. If fewer than about twenty writers have six looks on one
  subject, none of the six-look gains measured here is known to be reachable. Groups smaller than twenty were
  tested at neither look count.
- That any warning is safe as a stop rule. Both were measured as flags only.

Every answer here is conditional on the bridge premise (#64 SCOPE-V2 §0): that real stands move by our law under
the drawing the theory should use.

**The rule's standing.** The motion rule is W-030, whose recorded scope reads, word for word from
`theory/APPROVALS.jsonl`:

> Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

Nothing here is adopted. The drawing rule stays unselected (#8). The test, its thresholds, the five-window
checks and the group rule are this pilot's declarations, not proposals for the theory.

## 7. A line for Will (plain words), with the head's pick

[F1, F2] Rewritten after review. The pick is the head's.

> We gave each made-up writer six dated essays instead of four and asked the same question as before: do his
> essays look like someone heading for a place of his own and slowing down, rather than moving the way our rule
> says? We read the very same writers twice, once with all six essays and once with only the first four.
>
> With six essays, the test catches about nine in ten of the writers who head for a place along the path of the
> drawing that keeps each cell within its own distance from the top point and arrive within the six essays.
> With four it caught fewer than half. It still wrongly calls an honest writer a settler at most about one time
> in twenty.
>
> Over a group there are two warnings beside the answer. The first fires when more writers look like settlers
> than chance allows. The second fires when the group's dated answer disagrees with the answer it gives from
> the paths alone, ignoring the dates. With six essays the first warning tells a mixed group from an honest one
> for eight of the nine kinds of settler we tried before when there are 20 writers, and for all nine when there
> are 40.
>
> But the test we fixed in advance for this, "six essays close the gap along that drawing's path", did **not**
> pass. It failed by a few points, for the writers who move our way and then stop along that path, in groups of
> 20.
>
> Six essays also make one blind spot larger. A writer who settles gently, covering about a fifth of his
> remaining way each time, still looks like our rule over six essays. With four essays such writers mostly fail
> the motion checks, and the group often refuses to answer. With six they are counted, and the group answers wrongly.
> When three quarters of a group of 20 are such writers heading along that drawing's path, groups that answer
> wrongly with neither warning raised go from about one in ten to about one in three. With the tent true, 101
> of 150 such groups answered wrongly and only 11 were flagged.
>
> So six essays or four is a trade between kinds of settler, not a clear win. Groups smaller than 20 were tested
> at neither. We also expect few real writers to have six or more dated essays on one subject, and their essays
> are not evenly spaced.
>
> Should a real test read the writers who have six essays both ways, all six and the first four, and show both
> answers side by side, each with both warnings beside it?
>
> **Head's pick:** yes.
> - Before reading any essay, first count how many writers have four, five, and six or more dated essays on one
>   subject.
> - Where twenty or more writers have six, read them both ways, all six and the first four, and show both
>   answers side by side with both warnings beside each. Never pick one reading after seeing the answers.
> - State the gentle settler as a blind spot that six essays enlarge. State the writer who stops, in groups of
>   20, as the one the six-essay reading still misses by a few points.
> - Before any of this, the first check on the real dated essays: do they mostly move inward and downward, the way our rule says? That check comes first in any case. A failure rules this plan out; a pass
>   validates nothing.

## 8. What was not run

- Groups smaller than 20 (N 5 and 10). These matter if the corpus has few six-look writers.
- Five looks, seven or more, or any mixing of look counts within one group.
- [F5] Unevenly spaced looks (the pilot spaces every writer's looks a quarter of his own pace apart; #43's one
  six-look example has gaps of a day and then about twelve weeks).
- The drop (#76 reported it once and it was not re-run).
- Any operating point other than the frozen one. The reviewer's stricter variant (#76 F1) was not used.
- Settle rates other than 0.6 and 0.8, constant-speed straight drifters, mixtures of several kinds in one group,
  and settlers in neighbouring stands.
- Blur 0.03, the surface-rich and floor-rich pools, check blur × 1.0, and the rounding blur model.
- Fits weighted by each window's noise, or with a fitted start.
- A frozen calibration of the five-window checks against v2.1's own standard (they are this run's declaration).
- Any real text, and the corpus count of writers by number of dated looks.

## 9. Runtime

- Process wall 1,314 s (21.9 min) of the 40-minute cap: block A 647 s, block B 650 s, gates and tallies about
  17 s. Nothing was cut. Start 21:27:17 and end 21:49:11 CDT (start-time.txt).
- 5,181 s user CPU with 4 workers. On macOS, `/usr/bin/time -l` reports 212 MB as the largest single process's
  peak resident memory, which is not the total over the five processes (time-output.txt).
- Before the predictions: calibration 444 s (keys cx78, 4,000 stands), planning 359 s (keys px78, 600 stands),
  design checks about 1 and 2.5 minutes, smoke 23 s, two wiring tests 70 s each.
