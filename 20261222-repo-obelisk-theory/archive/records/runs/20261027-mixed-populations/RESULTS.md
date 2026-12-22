# Results: mixed populations at population level (tracker #74)

```text
tracker: #74   owner: quintus-prime (second instance)   reviewer: starscream (named in the issue; never the owner)
worktree: .claude/worktrees/obelisk-head-handover-a8d468
predictions and script: committed by the head at ef5a00f BEFORE the run (predictions.md sha256 3bc9757e…,
  mixed74.py sha256 0cde6646…, git blob b297c4d9…); the run printed ef5a00f as HEAD and as the commit that last
  touched predictions.md (2026-10-27T18:01:42-05:00)
run: 2026-10-27 18:01:54 to 18:13:00 CDT, /usr/bin/python3 3.9.6, 4 workers, an empty scratch working directory,
  sector grid blob 5ec09901ab51; the only uncommitted file the run reported was its own output. The machine was
  shared with the #73 pilot.
outputs: run-output.txt (printed tables), results74.json (every tally), time-output.txt, start-time.txt; first
  version of this file committed by the head at 2d057bc
review: starscream, review.md committed at e848576: PASS WITH CHANGES, 7 findings. Full 4,000-stand replay
  identical. Reviewer probe files: review-probe-replay74.py, review-probe-analyse74.py,
  review-probe-analyse-output.txt (written during the review, not committed in advance)
this version: findings 1-7 applied in RESULTS.md only, no rerun; each change is marked [R1]-[R7]
status: synthetic pilot. Nothing is adopted. The drawing rule stays unselected (tracker #8).
```

## 1. In plain words

The population design of the real-motion test (#64's scope, revision 2.1) names a drawing from many writers' dated
looks at once. Before a writer's looks count, he must show the rule's kind of motion on his own. This pilot asked
what happens to that decision in **a group in which some writers settle on targets of their own, or drift**,
while the rest really move by our rule. Five kinds of misfit writer were tried, from a quarter of the group to
all of it, in groups of 20 and 40 at a blur of a hundredth with four dated looks each:
- a writer who heads straight for a place of his own and slows as he arrives, the place lying on the true
  drawing's path;
- a writer who moves exactly by the rule and then simply stops at such a place;
- the same two kinds, but with the place in a random direction (for the straight settler, off every drawing's
  path; for the stopping writer, along a drawing picked at random for him);
- a writer drifting in a straight line and slowing down.

**The group test works when everyone moves by the rule.** With no misfits, the right drawing is named in 596
of 598 named groups of 20 and in all 300 of 40 (the first half of the stands reproduce #64's
numbers exactly).

**Settlers whose places lie on the tent's path pull the answer to the sweep.** When the tent is true and a quarter
of the writers settle along its path, the dated answer is wrong in 15% of groups of 20; with half, 41%; with
three quarters, 72%; with all, 96%. Every one of those wrong answers names the sweep. The path-alone answer stays
on the tent throughout. When the sector or the sweep is true, such settlers change nothing and both answers stay
right. For the sector that follows from where the places were chosen. [R3] For the sweep it is only partly
placement. The path-alone answer of settlers aimed at the sweep's path names the tent in 28% of those who pass
(740 of 2,612). The group stays right because the dated answer, pulled by the settle's slowing (0.6 per look),
lands on the sweep, which is the same pull that drags tent groups to the sweep. [R1] Settlers aimed at a
*different* drawing's path were not run as a kind of their own. The reviewer's probe (§4.4) shows they do real
damage, and the group-level warning below mostly misses them.

**Settlers heading in random directions do serious damage, and almost nothing warns of them.** [R2] (An earlier
version said "the most damage". That ranking is dropped: in the reviewer's probe, straight settlers aimed at a
wrong drawing's path did more damage at a quarter of the group, §4.4.) With the tent true, a quarter of writers
following randomly drawn drawings makes the answer wrong in more than half the groups (56% and 54%), mostly
naming the sweep. [R2] That kind is partly a mixture of drawings, not only of settlers. 1,480 of its 4,000
writers never stop within the four looks. Of the 2,297 who pass the checks, 571 (about a quarter) are honest
movers under a drawing other than the true one, never settlers over the looks. A quarter of straight settlers
toward random places makes the tent answer wrong in 27% (groups of 20) and 19% (groups of 40). The sector holds
out longer and the sweep longest. [R5] The tent is the weakest truth here. Why was not tested; one candidate is
that only a third of true tent writers pass the motion checks on their own.

**Slowing drifters hardly matter until they are most of the group.** Only 13% of them pass the checks on their
own. Up to half the group they change almost nothing. At three quarters the tent answer goes wrong in 23% of
groups of 20. With drifters alone, about half the groups of 20 give no answer, and the rest mostly name the
sector, whatever is true.

**The warning that counts writers who disagree with themselves catches only one kind of misfit.** For each
writer whose looks count, the test compares his own dated answer with his own path-alone answer. A group is
flagged when more writers disagree than chance would allow (the rule fixed in advance). The flag never fired on
a group of true movers. It caught nearly every wrong answer caused by straight settlers along the tent's path,
once they were half the group or more (40% at a quarter), and fewer of those caused by writers who stop. **It caught at most a quarter of the wrong answers caused by
random-direction settlers or drifters**, and usually a few percent. Under the rule fixed in advance (the flag must
separate the mixed group from true movers under every truth), it separates none of the 40 mixtures.

**The disagreement between the group's dated answer and the group's path-alone answer is the better warning.**
It fired on 4 of 898 named groups of true movers. [R5] One of those 4 was itself a wrong answer, so there were 3
false alarms and 1 catch. It caught 94-100% of the wrong answers caused by settlers along the *true* drawing's
path [R5] (94-99% for those who stop, groups of 20, and 100% for straight settlers). It caught between a quarter
and nine tenths of those caused by random-direction settlers and drifters. [R1] Against settlers aimed at a
different drawing's path it was mostly silent in the reviewer's probe: it fired on 19 of 117 wrong groups and
on 10 of 70 (§4.4). Settling along any one drawing's path moves the dated and the path-alone answers together.
By the rule fixed in advance it separates one mixture from true movers (groups of 40 made entirely of writers
stopping along random drawings), because that is the only mixture whose dated and path-alone answers disagree
in at least 80% of groups under every truth.

## 2. What was run

As frozen in `predictions.md` §1 and the script's docstring:
- **Stands and blur.** pilot64's default pool on #64's keys. Block A is #64's stands 0-1999; block B is new stands
  2000-3999. Both completed, so every table uses 4,000 stands: 200 groups of 20 and 100 groups of 40 per truth,
  kind and fraction. Four looks, three windows, blur 0.01 in height and departure.
- **Decision.** pilot64.decide_batch unchanged, stand by stand (the sign test, the zone, then W, M, G1 and G2 on
  each stand at check blur 1.25 × 0.01; at least 3 stands must pass). The dated (timed) answer governs; the
  path-alone (route-only) answer is beside it.
- **Kinds.** chord_truth, route_truth, chord_random, route_random and decel, as in `predictions.md` §1. A settler
  or drifter keeps the start, pace and blur of the mover it replaces.
- **Flags.** R_s: the symptom count above chance, P(Binomial(K, 0.08) ≥ s) ≤ 0.01. R_p: the pooled timed and
  pooled route-only answers differ.
- **[R7] The copied off_quad has a second, undeclared change.** When no inward-and-downward target exists it
  returns no target, and the writer stays put, instead of raising an error as the reviewer's original does. The
  docstring says "one change each", which is wrong on this point. It affected 8 stands. It is harmless: a writer
  who stays put fails the motion check and never enters a decision.

## 3. Gate and self-tests

- **Separation self-test:** all seven made-up score tables gave the required verdict (run-output.txt lines
  20-26).
- **Gate:** block A at fraction 0 reproduces #64's rows `D|gauss|0.01|n3|x1.25|PS|all|N20` and `|N40` exactly.
  That covers named groups, the timed and route-only confusion, decided stands (663 / 836 / 1935), the symptom
  count (50 / 13 / 106) and the pooled disagreement (1 / 0 / 0). **GATE PASS**, so the results are interpreted.

## 4. Results

### 4.1 Each kind of writer on his own (4,000 stands per truth)

Passing means passing W, M, G1 and G2 on his own (and the zone). The answers are among passing stands, as counts
of tent / sector / sweep.

| kind | truth (or target) | passes | own timed answer | own route answer | symptom |
|---|---|---|---|---|---|
| mover | tent | 1267 (32%) | 910 / 134 / 223 | 848 / 134 / 285 | 8% |
| mover | sector | 1661 (42%) | 23 / 1637 / 1 | 45 / 1615 / 1 | 1% |
| mover | sweep | 3869 (97%) | 347 / 122 / 3400 | 548 / 121 / 3200 | 6% |
| chord_truth | tent | 2584 (65%) | 326 / 520 / 1738 | 2149 / 178 / 257 | 71% |
| chord_truth | sector | 2507 (63%) | 3 / 2480 / 24 | 91 / 2411 / 5 | 4% |
| chord_truth | sweep | 2612 (65%) | 5 / 74 / 2533 | 740 / 45 / 1827 | 29% |
| route_truth | tent | 1581 (40%) | 287 / 335 / 959 | 1054 / 172 / 355 | 51% |
| route_truth | sector | 1988 (50%) | 5 / 1943 / 40 | 85 / 1885 / 18 | 5% |
| route_truth | sweep | 3305 (83%) | 6 / 108 / 3191 | 457 / 80 / 2768 | 14% |
| chord_random | any | 2518 (63%) | 61 / 1205 / 1252 | 443 / 1108 / 967 | 15% |
| route_random | any | 2297 (57%) | 108 / 780 / 1409 | 532 / 707 / 1058 | 20% |
| decel | any | 534 (13%) | 37 / 300 / 197 | 144 / 266 / 124 | 32% |

Route settlers stopped within the four looks: 2,299 (tent), 1,883 (sector) and 3,328 (sweep) of 4,000. The rest
are true movers over the looks. 448 chord settlers were already at their target and did not move. For 8 stands
no random inward-and-downward target existed, and those stayed put ([R7], §2).

[R2] The same fallback holds for route_random: a writer following his randomly drawn drawing who is not stopped
within the four looks *is* a mover under that drawing. 1,480 of 4,000 are never stopped. Of the 2,297 who pass,
571 are such honest movers under a drawing other than the truth: 313 of 660 passing under the sector, 220 of
1,130 under the sweep and 38 of 507 under the tent (reviewer's count, review-probe-analyse-output.txt).

### 4.2 The named drawing: timed error among named groups (%), per truth tent / sector / sweep

Every group of true movers is named except 2 tent groups of 20. Among the mixtures, only decel groups often go
unnamed: groups of 20 are named in 189 / 196 / 200 of 200 at 25%, 169 / 187 / 200 at 50%, 146 / 156 / 200 at
75% and 95 at 100%. Groups of 40 are named in at least 98 of 100 up to 75% and in 92 at 100%. Every other
mixture is named in at least 199 of 200 (N 20) and 100 of 100 (N 40).

**Groups of 20**

| kind | 0% | 25% | 50% | 75% | 100% |
|---|---|---|---|---|---|
| chord_truth | 1 / 0 / 0 | 15 / 0 / 0 | 41 / 0 / 0 | 72 / 0 / 0 | 96 / 0 / 0 |
| route_truth | 1 / 0 / 0 | 17 / 0 / 0 | 31 / 0 / 0 | 56 / 0 / 0 | 76 / 0 / 0 |
| chord_random | 1 / 0 / 0 | 27 / 1 / 0 | 58 / 4 / 3 | 84 / 17 / 15 | 99 / 37 / 64 |
| route_random | 1 / 0 / 0 | 56 / 7 / 0 | 82 / 28 / 2 | 93 / 57 / 6 | 96 / 82 / 21 |
| decel | 1 / 0 / 0 | 4 / 0 / 0 | 5 / 0 / 0 | 23 / 2 / 0 | 87 / 41 / 72 |

**Groups of 40**

| kind | 0% | 25% | 50% | 75% | 100% |
|---|---|---|---|---|---|
| chord_truth | 0 / 0 / 0 | 7 / 0 / 0 | 41 / 0 / 0 | 76 / 0 / 0 | 99 / 0 / 0 |
| route_truth | 0 / 0 / 0 | 5 / 0 / 0 | 23 / 0 / 0 | 60 / 0 / 0 | 80 / 0 / 0 |
| chord_random | 0 / 0 / 0 | 19 / 0 / 0 | 44 / 0 / 0 | 82 / 8 / 7 | 99 / 34 / 67 |
| route_random | 0 / 0 / 0 | 54 / 1 / 0 | 84 / 18 / 0 | 95 / 56 / 1 | 100 / 89 / 11 |
| decel | 0 / 0 / 0 | 0 / 0 / 0 | 2 / 0 / 0 | 8 / 0 / 0 | 91 / 33 / 76 |

**What the wrong answers name.**
- Under the tent, chord_truth and route_truth name the sweep (all but at most 3 wrong groups per cell, which name the sector).
- At 100%, the random kinds and the drifters name the same drawing whatever is true, because the groups contain
  no movers. chord_random names the sector in 63-66% of groups and the sweep in 33-36%. route_random names the
  sweep in 79% (N 20) and 89% (N 40). decel names the sector in 59-67% of named groups.

**The route-only error.**
- chord_truth and route_truth: at most 3% in every cell. The path-alone answer stays on the truth.
- chord_random under the tent: 22, 32, 42 and 56% at 25-100% (N 20).
- route_random under the sector: 21, 56, 85 and 96% at 25-100% (N 20).
- decel at 100%: 59 / 45 / 96% (N 20).

### 4.3 The own-target symptom, its base rate, and the two flags

**Base rate on pure movers (4,000 stands):** 102 / 1,263 decided tent stands (8.1%), 24 / 1,661 sector (1.4%)
and 242 / 3,869 sweep (6.3%). The same counts hold at N 40, apart from 4 more tent stands decided (1,267). R_s
flagged 0 of 598 named pure-mover groups of 20 and 0 of 300 of 40. R_p flagged 4 of 198 named tent groups of
20, and none otherwise. [R5] One of those 4 was a wrong answer (a catch), so 3 were false alarms.

**Symptom share among all decided stands in the group**, as fraction 0 / 25 / 50 / 75 / 100% (N 20):
- chord_truth, tent: 8.1 / 34.1 / 50.3 / 62.5 / 71.0%.
- route_truth, tent: 8.1 / 20.6 / 30.7 / 41.6 / 50.8%.
- chord_truth, sector: 1.4 / 2.2 / 3.2 / 3.6 / 3.7%.
- route_truth, sector: 1.4 / 2.5 / 3.2 / 3.7 / 4.7%.
- The random kinds' and the drifters' own stands show it in 15-20% and 31-33%.

**Separation verdicts** (rule fixed in advance: under each truth, pure movers flagged in at most 5% and the
mixture in at least 80% of named groups):
- R_s: **no in all 40 cells.**
- R_p: **no in 39 cells; yes in one**, N 40 route_random at 100%: flagged in 88% of named groups under each truth
  (they are the same groups), against 0% for pure movers.

**Coverage of wrong answers** (pooled over truths: wrong named groups; % of them flagged by R_s; % flagged by R_p).
Cells with fewer than 10 wrong groups are shown in brackets.

| kind | N | 25% | 50% | 75% | 100% |
|---|---|---|---|---|---|
| chord_truth | 20 | 30; 40; 100 | 82; 91; 100 | 144; 98; 100 | 193; 100; 100 |
| chord_truth | 40 | (7; 86; 100) | 41; 100; 100 | 76; 100; 100 | 99; 100; 100 |
| route_truth | 20 | 34; 3; 94 | 62; 34; 98 | 113; 57; 99 | 152; 68; 99 |
| route_truth | 40 | (5; 20; 100) | 23; 87; 100 | 60; 82; 100 | 80; 96; 100 |
| chord_random | 20 | 55; 2; 27 | 129; 2; 43 | 233; 3; 52 | 400; 8; 43 |
| chord_random | 40 | 19; 11; 53 | 44; 5; 61 | 97; 8; 68 | 200; 12; 60 |
| route_random | 20 | 127; 0; 57 | 225; 2; 64 | 311; 5; 72 | 400; 10; 70 |
| route_random | 40 | 55; 2; 75 | 102; 8; 83 | 152; 7; 90 | 200; 24; 88 |
| decel | 20 | (7; 0; 43) | (8; 0; 25) | 36; 6; 47 | 190; 7; 36 |
| decel | 40 | (0) | (2; 0; 50) | (8; 0; 50) | 184; 18; 35 |

**R_s also flags harmless mixtures.** Settlers along the sweep's path show the symptom in 27-29% of stands: their
path-alone answer is often the tent, and their dated answer the sweep, which is right. So with the sweep true,
R_s flagged 20% (N 20) and 49% (N 40) of named groups at 75%, and 38% and 71% at 100%, though every one of those
answers was right.

### 4.4 Settlers aimed at a wrong drawing's path (reviewer's probe, not frozen in advance) [R1]

This kind was not in the frozen design. route_random only mixes it in at random. The reviewer scored straight
settlers (0.6 per look) aimed at the point on a *wrong* drawing's path, using the replayed stands
(review-probe-analyse74.py; output in review-probe-analyse-output.txt). The figures are timed error among named
groups, and how many of the wrong groups the group-level warning R_p flagged:
- **Tent true, settlers aimed at the sector's path.** A quarter of the group: 58% wrong (N 20), R_p on 19 of 117
  wrong groups; 46% wrong (N 40), R_p on 6 of 46. Half: 94% wrong, R_p on 6 of 188.
- **Sweep true, settlers aimed at the sector's path.** Half: 35% wrong (N 20, mostly naming the tent), R_p on 10
  of 70; 21% (N 40), R_p on 0 of 21. Three quarters: 94% and 97% wrong, R_p on 37%.
- **Sector true, stoppers along the sweep's path.** A quarter: 35% wrong (N 20).

From the frozen run itself, off-route settlers already make the sweep wrong too: chord_random gives 15% (N 20)
and 7% (N 40) wrong at three quarters, and 64% and 67% when all writers are settlers. So "nothing goes wrong under
the sector or the sweep" holds only for targets on the true drawing's own path.

If a disagreement between the dated and path-alone answers counted as "no answer", wrong answers would still
remain. With the tent true and a quarter of writers following randomly drawn drawings, 36% (N 20) and 23% (N 40)
of the groups still answered are wrong (reviewer, from the committed tallies).

### 4.5 Where the misfits decide the answer

The smallest fraction at which the timed answer is wrong in more than 50% of named groups ("never" if none; the
first fraction above 5% is given in brackets):

| kind | tent | sector | sweep |
|---|---|---|---|
| chord_truth | 75% (25%) both N | never | never |
| route_truth | 75% (25% N 20; 50% N 40) | never | never |
| chord_random | 50% N 20, 75% N 40 (25%) | never (75%) | 100% (75%) |
| route_random | 25% (25%) both N | 75% (25% N 20; 50% N 40) | never (75% N 20; 100% N 40) |
| decel | 100% (75%) | never (100%) | 100% (100%) |

## 5. Predictions held / missed

| # | prediction | outcome |
|---|---|---|
| P1 | gate passes | **held** (exact) |
| P2 | base rate tent 5-10, sector 0.5-3, sweep 4-7%; R_s ≤ 3%; R_p ≤ 2% on pure movers | **partly missed**: rates 8.1 / 1.4 / 6.3% and R_s 0 held; R_p 4 of 198 tent groups of 20 = 2.02%, a hair over 2% |
| P3 | pass rates per kind | **partly missed**: chord_truth passed 63-65% against 42-62% (planning had no G2 and fewer stands); all other kinds within range |
| P4 | what a passing settler says | **partly missed**: tent-target chord settlers' route answer named the tent in 83% (≥ 85 predicted) and showed the symptom in 71% (≥ 80); sweep-target chord settlers' route answer named the sweep in 69.9% (≥ 70) and showed the symptom in 29% (≤ 20). Sector targets, chord_random, route_random and decel held |
| P5 | chord_truth error table | **held** in all 8 tent cells; sector and sweep 0%; route-only error ≤ 3% (largest 3.0%) |
| P6 | route_truth error table | **held** in all 8 tent cells; sector and sweep 0%; route-only ≤ 3% |
| P7 | chord_random | **held** (sweep at 50%, N 20: 3.0% against ≤ 3) |
| P8 | route_random | **held**; the coin flip came down at 56% and 54%, so the random stoppers decide the tent at a quarter |
| P9 | decel | **partly missed**: at 75%, N 20, the tent error was 23% against ≤ 10%; every other part held |
| P10 | separation "no" in all 40 cells for both rules | **missed** in one cell: R_p separates N 40 route_random at 100%; R_s "no" in all 40 held |
| P11 | coverage of wrong answers | **partly missed**: route_truth's R_s coverage was 34% and 57% at 50% and 75% (N 20, ≥ 80 predicted) and 3% at 25% (40-100); route_truth's R_p at 25% (N 20) was 94% (≥ 95); route_random's R_p at 75% (N 40) was 90.1% (≤ 90); [R4] route_truth's R_s at 100% (N 20) was 68% (103 of 152; ≥ 80). chord_truth, chord_random and decel held |
| P12 | where the misfits decide (30 entries) | **held**, 30 of 30; [R4] five entries were predicted as either-or outcomes, which are hard to miss |
| P13 | symptom share rises to ≥ 60% at 75% (tent), ≤ 3% at every fraction (sector) | **partly missed**: chord_truth tent reached 62.5% (held); route_truth tent reached only 41.6%; under the sector it reached 3.2-4.7% from 50% upward |
| P14 | both blocks complete; 12-25 minutes | **partly missed**: both completed, but in 11.1 minutes |

**What the misses say.**
- The planning model got the decisions right: P5-P8 and P12 held in full. It overestimated how clean the
  settlers' own answers are once blur is added. Noise moves some settlers' path-alone answers away from the
  truth's drawing (P4), which raises the symptom where it does no harm (sweep targets) and lowers it where it
  would help (tent targets, stopping writers).
- The miss in P10 is the one substantive surprise. It is a corner: a group with no true movers at all.

## 6. What this establishes, and what it does not

**Within the declared synthetic system**, at one blur (0.01), one pool (the default), four looks and check blur
× 1.25, the pilot establishes four things:
1. The stand-by-stand checks let every kind of settler through in large numbers (40-83% of stands; 13% of
   drifters), and the pooled decision then follows them. A quarter of writers following randomly drawn drawings
   is enough to turn a true tent into a wrong answer in more than half the groups. [R2] About a quarter of the
   writers of that kind who pass are honest movers under another drawing, not settlers.
2. The per-stand symptom count, under the threshold fixed in advance, does not separate any mixed population
   from pure movers under every truth. It flags the wrong answers caused by straight settlers along the tent's
   path, and few of the others.
3. The pooled disagreement between the dated and path-alone answers is a better warning. It has a low base rate
   on pure movers (4 of 598 named groups of 20, 3 of them false alarms; 0 of 300 of 40). It covers 94-100% of
   the wrong answers caused by settlers along the true drawing's path, and 27-90% of the others in the run.
   [R1] It is not established against settlers aimed at a wrong drawing's path. That kind was not frozen, and the
   reviewer's probe found the warning mostly silent there (§4.4).
4. The tent is where the decision is most fragile in this setting. [R5] The cause was not tested.

**It does not establish:**
- Anything about real writers: whether they settle, toward what, or at what rate. The settling rate (0.6 per
  look), the target range (departure 0.1-0.5), the random directions and the drift are our declarations.
- That the symptom count is useless elsewhere: other blurs, more looks, other pools and the gentle settler were
  not run.
- That a disagreement rule would be safe as a stop rule. It was measured as a flag, not as a decision.

Every answer here is conditional on the bridge premise (#64 SCOPE-V2 §0): that real stands move by our law under
the drawing the theory should use.

**The rule's standing.** The motion rule is W-030, whose recorded scope reads, word for word from
`theory/APPROVALS.jsonl`:

> Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

Nothing here is adopted. The drawing rule stays unselected. The threshold rules are this pilot's declarations,
not proposals for the theory.

## 7. A line for Will (plain words), with the head's pick

[R1] Rewritten after the review.

> In a made-up group where some writers stop at places of their own choosing instead of moving the way our rule
> says, the test still names a drawing, and it is often the wrong one.
>
> Counting the writers who contradict themselves does not tell a mixed group from an honest one: it also fires
> on groups whose answer is right (in 20-71% of them when the cone-hanging drawing is true and the settlers
> follow its path). A better warning is when the group's answer using the dates and its
> answer using only the path disagree. In about 900 groups where everyone moved properly that happened 4 times,
> and one of those 4 was itself a wrong answer. It caught 94-100% of the wrong answers caused by writers settling
> along the *true* drawing's path.
>
> It mostly misses writers settling along a *different* drawing's path. With the tent true and a quarter of the
> group aimed at the path of the drawing that keeps each cell within its own distance from the top point, 58% of
> groups were wrong and the warning fired on only 19 of 117 of them. With the drawing that hangs copies of the
> cone below each cell true and half the group aimed at the own-distance drawing's path, 35% were wrong and it
> fired on 10 of 70. Writers settling toward places off every path make even the cone-hanging drawing wrong: in 15% of groups when they are three
> quarters of the group, and in 64-67% when they are all of it.
>
> Should the real test count that disagreement as "no answer", and report beside any drawing it favours that the
> warning is only partial?
> **Head's pick:** yes to both. Count a disagreement as "no answer", and say plainly that this warning is
> partial. A drawing favoured by a real group must then always carry, beside it, a count of its writers whose
> looks fit a settle better than our rule; this run tested no such count, so it is a measurement still to be
> designed, not the self-contradiction count above.

(The pick is the head's, as given in the head's instruction to apply the review.)

## 8. What was not run

- Blur 0.03.
- The surface-rich and floor-rich pools.
- Check blur × 1.0.
- N = 5 and 10.
- Six looks.
- The gentle settler (0.8 per look).
- The constant-speed straight drifters (#64's reviewer probe covered them at N = 20 only).
- Mixtures of several misfit kinds in one group.
- Settlers in neighbouring stands (everyone is lone by construction).
- The rounding blur model.
- Pooled disagreement used as a stop rule (only measured as a flag).
- Any real text.
- [R1] Settlers aimed at a wrong drawing's path as a frozen kind, with predictions. Only the reviewer's probe
  ran it (one blur, one pool, four looks, the 0.6 settle).
- Disagreement as a stop rule over the whole grid. The residual error after it was computed only for one cell
  pair, by the reviewer.

## 9. Runtime

- Process wall 665 s (11.1 min) of the 35-minute cap: block A 357 s, block B 302 s, tallies about 5 s.
- 2,469 s user CPU, 4 workers. [R6] On macOS, `/usr/bin/time -l` reports 257 MB as the largest single process's
  peak resident memory (the parent's or one worker's), not the total of the five processes, which was larger.
- Started 18:01:54, ended 18:13:00 CDT (start-time.txt, time-output.txt).
- Nothing was cut. Planning beforehand (keys plan74) took 31 s, and the wiring test (keys smoke74) 29 s.
