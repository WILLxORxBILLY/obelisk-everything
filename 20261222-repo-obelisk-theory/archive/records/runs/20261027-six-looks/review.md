# Review: six dated looks per writer against four (tracker #78)

```text
tracker: #78   owner: quintus-prime   reviewer: starscream (never the owner; I wrote none of this)
reviewed: brief.md at 9855d04; predictions.md, six78.py, calibration and planning outputs at cca0ae8 (committed
  21:26:50, before the run started at 21:27:17); the run, RESULTS.md, tables78.py and outputs at c76ed6f. HEAD was
  c76ed6f throughout the review; c76ed6f adds files only and changes neither predictions.md nor six78.py.
verdict: PASS WITH CHANGES (6 findings: 0 major, 2 moderate, 4 minor). Every number reproduces exactly. The changes
  are about wording that reaches Will and how the pick is framed.
probes (reviewer scripts, NOT pre-committed; session scratchpad
  /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev78/):
  rerun_full78.py   six78.py's run mode unchanged, with only the output folder redirected (full/rerun-output.txt,
                    full/results78.json); compared by cmp78.py (cmp78-output.txt)
  calchk78.py       the four frozen thresholds recomputed from calib78.json (calchk78-output.txt)
  calrep78.py       42 calibration stands regenerated with the committed cal_job (output quoted below)
  ident78.py        gate 4's identity on 23 stands the gate did not check, plus every world rescored fresh at three
                    windows (ident78-output.txt)
  unflag78.py       wrong and unflagged-wrong groups, four looks against six, read from results78.json (unflag78-output.txt)
  All were run from an empty directory with /usr/bin/python3 -I 3.9.6. Each imports six78.py unchanged (blob f587a66b).
  The full rerun used 4 workers. ident78 and calrep78 used 2 workers and overlapped with it, on a 10-core machine.
  Total probe wall time was about 26 minutes, mostly the full rerun (1,437 s).
```

## Verdict in one paragraph

The run is honest and it reproduces bit for bit. The predictions and the script were committed before the run.
The thresholds in the script are the ones calib78.json gives, and run mode never re-fits a threshold. I re-ran
all 3,000 stands with the committed script. Every key of results78.json except the preamble and the wall time is
identical: all 882 population cells, all 42 per-world rows, the paired table, the verdicts and the counting rule.
The predictions are scored honestly. Each of the five misses was marked a coin flip in advance, with one
ambiguity (F4). The "not closed" verdict follows the frozen rule and is stated without softening. Two pieces of
wording need changing before anything goes to Will. First, the drafted pick calls the gentle settler "a blind
spot that more essays do not remove". The numbers say more looks make it worse: six looks turn many of the
four-look refusals into unflagged wrong answers. So the pick's six-or-four rule is a trade between kinds of
settler, not a dominance (F1). Second, the Will line's "with 40 for all of them" and "nine in ten of the writers
heading for a place" leave out the gentle settler. The line also does not say that the claim fixed in advance
failed, and the pick uses "both warnings", which the line never explains (F2).

## What I reproduced

1. **Order and provenance.** predictions.md has sha256 6e15cba1… at cca0ae8 and in the working copy. six78.py
   has blob f587a66b at cca0ae8 and at c76ed6f. The run's preamble (run-output.txt lines 1-23) prints HEAD
   cca0ae8, that sha, cca0ae8 as the last commit touching predictions.md, and that blob. The blobs of the reused
   inputs are identical in the run's preamble and in my rerun's: settler76.py 640c9795, mixed74.py b297c4d9,
   pilot64.py e63ac53f, own_target_pilot.py ba380d1b, timescale_check v1-v4, lik.py, _load.py, and the six
   package files. The sector grid is 5ec09901ab51. The only dirty files the run reported were its own two outputs.
   The run's start (21:27:17) follows the commit (21:26:50).
2. **Thresholds frozen, nothing re-fitted.** I recomputed the worst-drawing 2.5% points from calib78.json's 4,000
   stands with settler76.quant_threshold. They are bit-equal to the frozen constants and to calib78.json's
   `taus`: 16.73308162056434 / 4.207209857690824 at four looks, and 15.786445244806352 / 3.01280408190544 at six.
   The union rates on the calibration stands are 0.88 / 4.65 / 2.38% and 0.94 / 4.17 / 3.14%, as predictions
   §1.4 states. The calibration ran on an uncommitted blob (b86be7e3, disclosed). So I regenerated 42
   calibration stands (every 100th, plus two edges) with the committed cal_job. All 252 (stand, look count,
   drawing) entries are identical: pass, kept windows, Δ_b and Δ_c. main_run calls no quantile code.
3. **The whole run.** My rerun printed gate 1 PASS, gates 3 and 4 PASS (150 of 150), all 14 gate-2 lines
   identical, GATE PASS and CLOSING "not closed". After the preamble, run-output.txt and my output are identical
   line for line, except the stage and wall-time lines. results78.json matches key by key, as stated above.
4. **The five-window extension (check 2).** I read pilot64.stand_stats, decide_batch and mixed74.ps_pass. At
   n = 5 the code does what RESULTS §2 and predictions §1.3 say:
   - M is look 0 to look 5 with 2 degrees of freedom.
   - G1 is χ²₉₉(2(n+1)−4) = χ²₉₉(8).
   - G2 is best/(6·nw)/sc² < SSE/8.
   - keep_window applies per window, and the sign test pools all windows with its thresholds unchanged.
   - The extension needs MASKS[5] added; that is declared.

   Read at three windows, the five-window scoring uses only masks 1-7 and windows 0-2, and blurred() draws noise
   look by look from one key. The three-window reading is therefore identical by construction, and gate 4 checks
   it on 150 stands. ident78.py extends the check to 23 stands the gate did not check (21 in the run's range).
   identity_check passes on 23 of 23. A fresh three-window scoring of **every** world, which covers all three
   gentle worlds, chord_random and 17 route worlds held at look 4 or 5, is identical on 23 of 23 stands. The
   gate itself rescored only five named worlds plus #76's eleven through run_job. The owner's claim holds.
5. **Numbers in RESULTS §1-§5 and the Will line** against results78.json and tables-output.txt. These are all
   correct, including:
   - the false rates 1.1 / 4.5 / 3.2 and 1.4 / 4.5 / 2.3%, and paired differences of at most 1.0;
   - the straight settlers along the sector's path, 46.6 → 93.5 paired (92.7 overall);
   - 99.6 / 99.2 against 84.6 / 56.4;
   - held at looks 1-3: 99-100%; held at looks 4-5: 81.8 / 84.1 / 90.8%;
   - random place 70.3 → 94.0; drifters 92.8, with 13.4% passing at four looks;
   - the kind counts 2 / 6 / 8 / 9;
   - the deciding cell 116 / 118 / 115 of 150;
   - the coverage table;
   - 106 against 50 (all flagged, the route-only answer right in every group);
   - gentle settlers at three quarters: 101 of 150 wrong with 11 flagged, against 29 of 63 named; 92 with 39
     flagged, against 26 of 76;
   - the decided writers per group: 6.7 / 13.1 / 13.2 / 26.1 under the tent;
   - R_p 3 of 147.
6. **Predictions rescored by hand.** All 28 P3 ranges, 31 P4 ranges, 22 P5 ranges and the P5 gain statements
   check out. So do all 96 P8 fraction entries and 48 kind verdicts. Exactly two P8 entries missed, A4 N 40
   route_to_sweep at 25% and A6 N 20 route_to_sector at 50%, and both were marked coin flips beforehand. So were
   the P5 stopper gain (+29.6 against ≥ 30), P9's six-look "yes" and P10's "closed". P2, P6, P7 and P11-P14 hold
   as stated. See F4 for one shape statement.
7. **W-030.** There is one W-030 record in theory/APPROVALS.jsonl. The quoted scope is an exact substring of it.
   Nothing is presented as adopted, and the drawing rule is said to stay unselected (#8).

## Findings (by severity)

### F1 (moderate): the pick says more essays "do not remove" the gentle settler's blind spot; the numbers show six looks make it larger, so the six-or-four rule is a trade, not a dominance

**Where.** The drafted pick (§7): "Use six where twenty or more writers have them, and four otherwise … state the
gentle settler as a blind spot that more essays do not remove". Also §6.5, which has the right content but no
four-against-six comparison of unflagged wrong answers.

**Evidence** (unflag78.py; tallies from results78.json; pooled over the three truths, 450 groups at N 20 and 225
at N 40). The figures are groups that name the wrong drawing with neither warning raised:

| gentle settlers along the sector's path | four looks, N 20 | four looks, N 40 | six looks, N 20 | six looks, N 40 |
|---|---|---|---|---|
| three quarters of the group | 43 (10%) | 31 (14%) | **140 (31%)** | 67 (30%) |
| the whole group | 48 (11%) | 68 (30%) | **234 (52%)** | 84 (37%) |

The pattern is the same along the sweep's path: 26 (6%) → 74 (16%) at three quarters, N 20. At four looks most
such groups are refused for too few passing writers (87 of 150 under the tent at three quarters). At six they are
all named. For straight settlers and stoppers along the sector's path the trade runs the other way: at half the
group of 20, unflagged wrong answers fall from 22% to 0% and from 23% to 5%.

So six looks at 20 writers are better than four at 40 for the settlers who arrive within the looks. They are worse
for the gentle settler, by about two to one at three quarters. The run cannot say which kind matters more.

Two smaller points:
- "Twenty" is the smallest group tried, not a measured break-even, and at twenty the frozen claim failed (F2).
- "Four otherwise" includes groups smaller than twenty, where neither reading was tested (§8).

This also answers the head's relayed question: RESULTS §1 and §6.5 state the gentle cell properly ("they let him
in"; "the answer is wrong in 101 of 150 groups … flag 11"). It is the pick that reduces it to a residual caveat.

**Change.**
- Reword the pick so that the gentle settler is a blind spot that six looks **enlarge**: at four looks such
  groups are mostly refused, and at six they are answered, wrongly, with no warning.
- Present the six-or-four choice as a trade between kinds, not as six being better with one exception.
- Say that twenty is the smallest size tried and that groups below it are untested at either look count.

### F2 (moderate): the Will line leaves out the gentle settler where it claims "all", does not say the advance claim failed, and the pick uses "both warnings", which the line never explains

**Where.** §7, the line for Will, and the pick.

**Evidence.**
- "With six essays, the test catches about nine in ten of the writers heading for a place along the path …" This
  holds for the 0.6 settle. The gentle settler heads for the same place along that path and is caught 22.8%.
- "It works with 20 writers for all but one kind, and with 40 for all of them." The gentle kinds are separated
  at neither N, and the extended verdict is no at both. The next paragraph introduces the gentle settler as a
  kind, so the "all" reads as wrong.
- The stoppers' miss is given as "by a few points". The line does not say that the claim fixed in advance (six
  looks close the gap along that path) came out "not closed". The pick does not carry this at all, although
  twenty, its own threshold, is exactly where the claim failed.
- "Always carry both warnings": the line mentions only "the warning". The second one, the timed answer
  disagreeing with the route-only answer, is never put in plain words. This breaks Will's rule on conventions he
  did not make up.

**Change.**
- Say "for all nine kinds tried before" (or "all but the gentle settler") in place of "all of them".
- Qualify "nine in ten" as being for writers who arrive within the six essays.
- Add one plain sentence: "The test we fixed in advance for this, that six essays close the gap along that path,
  did not pass, because of the stoppers at 20 writers."
- Either describe the second warning in plain words or drop "both".

### F3 (minor): "as #76 found" is wrong at N 20

**Where.** RESULTS §1: "At four looks the count separates 2 of #76's nine kinds in groups of 20 and 6 in groups
of 40, as #76 found." Predictions P8 contains the same tension: its prose says "3 kinds at N 20", its count says
"2 (1-4)".

**Evidence.** #76 RESULTS separated 3 at N 20: random-place settlers at 84% at half the group. Here they are
76.7%. At N 40 the six kinds are the same as #76's.

**Change.** Say "2 (where #76 found 3; random-place settlers fell to 76.7% at half the group)".

### F4 (minor): P4's shape statement is scored "held" although chord_random at four looks went against it

**Where.** RESULTS §5, P4: "every shape statement" held.

**Evidence.** Predictions P4 say that (c) catches more than (b) "for every chord_to_Y and gentle_to_Y world and for
decel". They then list chord_random at four and at six looks among that statement's three coin flips, which
implies chord_random is covered. At four looks (b) 986 > (c) 921, and under R4 985 > 982. At six looks (c) wins,
2,263 against 2,033.

**Change.** Either record a sixth miss (a coin flip, chord_random at four looks) or state that chord_random was
outside the statement. The P4 wording is ambiguous, and the scoring should say which reading it used.

### F5 (minor): the cost paragraph omits that #43's own worked examples are mostly five-look cells, and that real gaps are uneven

**Where.** RESULTS §6 ("That six looks are available") and the Will line's "The catch is supply".

**Evidence.** The paragraph quotes #43 SCOPE.md §1.2's expectation correctly: tens of cells with two or more
looks, many with two or three, few with six or more. But §1.2's three worked examples matter here too:
- Brutus on the judiciary is five looks.
- Hamilton on taxing is six essays but five looks, because two share a date.
- Only the Federal Farmer reaches six looks, with gaps of a day and then about twelve weeks.

The pilot spaces looks evenly (gen6: interval = DT × pace). Five looks and uneven spacing were not run (§8 lists
the former only).

**Change.** Add one sentence: the best cells #43 found by hand have five looks, and the one six-look example is
unevenly spaced. Add uneven spacing to §8.

### F6 (minor): the "not closed" explanation is fair, but should say that the diluting share was known and frozen in, and that the miss is within sampling

**Where.** RESULTS §1 ("Part of the reason is built into the construction: 27% … almost all of those are honest
writers by construction") and §6.3.

**Evidence.**
- 576 of the 2,131 passing six-look route|sector writers (27.0%) are not held within the looks. In code
  (stand_job), a writer who is never held is the mover|sector world itself, so these writers are honest movers
  exactly, not "almost all". Their flag rate, 28 of 576 = 4.9%, is the movers' false rate.
- This was anticipated: #76 E3, #78 E4, and planning's held counts in plan78.json. The frozen claim was defined
  on the whole kind anyway.
- The deciding cell, 116 of 150, has a 95% interval of 69.8-83.8%.
- The three truths share the same settler writers, so "under all three truths" is not three independent
  confirmations.

None of this softens the verdict, and RESULTS keeps it ("not closed", "fails by about three points"). It only
needs to be said so that "built into the construction" is not read as mitigation.

**Change.**
- Replace "almost all" with "all, by construction".
- Add "known before the run and part of the frozen definition".
- Add the interval, and that the truths share their settler writers.

## Not findings (checked and fine)

- **Gates.** Gate 2 is read on R4, as the head decided before the run. All 14 ranges are in, including the soft
  chord_random range: 71.7%, interval 69.6-73.7%. The soft-range decision was recorded in predictions §1.7 and
  enforced in code (GATE2_SOFT) before the run, and it was not needed. Gate 4's whole-scope identity with
  settler76.run_job holds on 150 of 150 stands, and on my 23 extra stands.
- **Equations-alone standing check.** E2-E4 write down before the run what the construction implies:
  - noise-free misfits of 4.8 → 16.6 sc² for 0.6 settles along the sector's path, and about 1.5 sc² for the
    gentle settle;
  - the settle geometry;
  - route writers held at look 4 or 5 becoming stoppers by construction.

  The route estimand was reworded to the writers held at looks 1-3 and the paired subset. The gentle settler's
  low catch follows from E2, and it was predicted.
- **Nothing "original".** The four-look arm is a truncation of fresh stands. No historical per-seed data are
  claimed, and #76's numbers enter only as gate-2 ranges.
- **Resource accounting.** /usr/bin/time -l covers the whole process from startup. The 212 MB figure is described
  correctly, as the largest single process and not the total.
- **The gentle-settler finding (check 8).** It is correct (101 of 150 wrong, 11 flagged; pass rates 7-9% → 42-46%).
  RESULTS §1 and §6.5 state it as a standing blind spot that enters the group's answer at six looks. The rise in
  pass share was predicted (P3: 40-52%) and so was the low catch (P4). The wrong-answer consequence at three
  quarters was not predicted, since P11 bounded only the quarter-group cells. RESULTS presents it in §1 and §4.4
  as a measured observation without scoring it, which is acceptable. A one-word label, "not predicted", would
  help.
- **Sign test on real dated looks (the head's relay of Hermes's point).** Neither RESULTS nor the pick says
  anything about running the sign test on real looks, or about what a pass would show. The pick's first step is a
  count of writers by number of dated essays, before any reading, which agrees with #43 §1.2. Nothing overclaims.
- **Scope and labels.** §6 keeps the run inside the declared synthetic system and conditional on the bridge
  premise. The Will line uses "the drawing that keeps each cell within its own distance from the top point" and
  no repo labels. "Settler" is an agent's word, but the line explains it in its first paragraph.
- **tables78.py** only re-reads results78.json. Its mtime (21:28) is before results78.json existed (21:49).

## What I did not check

- The planning run (keys px78, blob 788eb43a), beyond reading its outputs. The range rule ("p ± 2.5 SE, floor 3,
  rounded outward") was not re-derived mechanically for each range; I checked only that the outcomes fall inside
  the ranges as printed.
- The design checks (design-idchk78.py, design-riskchk78.py) and the smoke and wiring runs were not re-run.
- Whether the five-window extension is the right one against v2.1's own standard. It is declared, and I checked
  only that it is pilot64's code at n = 5.
- Whether route writers held from look 0 ever pass the checks. They are grouped with the never-held writers, and
  F6's "all" assumes they fail M, as #76 E3 states.
- Timing. My rerun overlapped my other probes, so its wall time (1,437 s) is not comparable.
- Settler76's internals beyond the functions six78 calls, and the package code (#76's review covered these at the
  same blobs).

## Recheck (tracker #78; RESULTS.md at 093edc5, diff a5b1f43..093edc5)

**Verdict: CLOSED for F1-F6, with one small wording item remaining (R1, minor). It can be fixed in place
without another recheck.** Nothing was re-run; none was needed. The diff touches RESULTS.md only. results78.json,
six78.py and predictions.md are unchanged, so the bit-for-bit reproduction above still stands.

I checked each new number against results78.json and review-probe-unflag78-output.txt:
- The §4.4 table is correct in all 20 cells:
  - gentle along the sector's path at three quarters: 43 / 31 / 140 / 67;
  - the same, whole group: 48 / 68 / 234 / 84;
  - gentle along the sweep's path at three quarters: 26 / 27 / 74 / 35;
  - straight settlers along the sector's path at half: 97 / 16 / 0 / 0;
  - stoppers along the sector's path at half: 105 / 24 / 23 / 1.
- The percentages 10 → 31, 11 → 52, 6 → 16, 22 → 0 and 23 → 5 are correct.
- So are 310 of 450 named; 576 of 2,131 and 28 of 576 (4.9%); the interval 69.8-83.8% for 116 of 150; and
  76.7% against #76's 84%.
- So are the P4 counts 986 / 921, 985 / 982 and 2,263 / 2,033.
- §6's #43 examples match SCOPE.md §1.2: five looks, five looks with two essays on one date, and six looks
  spaced a day and then about twelve weeks apart.
- "A quarter of his own pace apart" is gen6's interval DT × pace with DT = 0.25.

Finding by finding:
- **F1: closed.** §1, §4.4, §6.5, the Will line and the pick now state these points:
  - six looks enlarge the gentle settler's blind spot;
  - the four-look refusals become unflagged wrong answers;
  - six against four is a trade between kinds, and the run does not say which kind matters more;
  - twenty is not a break-even;
  - groups under twenty were tested at neither look count.

  The consequence at three quarters is labelled "not predicted … not scored". The head's pick no longer chooses
  between six and four after the fact. It reads six-look writers both ways, shows both answers, and says "never
  pick one reading after seeing the answers". That follows from the numbers better than the draft did.
- **F2: closed.** The Will line limits "nine in ten" to settlers who arrive within the six essays and "all nine"
  to "the nine kinds of settler we tried before". It explains both warnings in plain words; the second is the
  dated answer against the paths-alone answer, which is what R_p is. It says the test fixed in advance "did
  **not** pass", for the stoppers in groups of 20, and the pick carries that miss. No repo labels appear.
  "Moving inward and downward" is the plain-words gloss used in earlier protocols.
- **F3: closed.** "2 (#76 found 3: random-place settlers 76.7% against 84%)". At 40, the same six kinds.
- **F4: closed.** Scored as a sixth coin-flip miss, and "What the misses say" now counts six.
- **F5: closed.** #43's three examples and the even spacing appear in §1 and §6, and uneven spacing is added
  to §8.
- **F6: closed.** "Honest movers exactly", "known before the run … part of the frozen definition", the interval,
  and the truths sharing their settler writers. The text says it explains the miss "without softening it".
- **Head's relay (sign test).** The pick's last bullet says that a failure of the direction check rules the plan
  out and that a pass validates nothing. Nothing in RESULTS says more than that.
- **Markers.** Each substantive change carries [F1]-[F6]. Three short added sentences in §1 are unmarked: "The
  gentle settlers below are separated at neither size", "Six looks against four is a trade …" and "Groups smaller
  than 20 were tested at neither look count". They sit inside or next to marked paragraphs, which is acceptable.

**R1 (minor; partly my own wording in F1).** "Mostly refused" holds only under the tent, or for the whole group.
It does not hold pooled at three quarters:
- §1: "At four looks most such groups are refused for too few passing writers".
- §4.4: "At four looks the gentle groups are mostly refused. For example, at three quarters of a group of 20, only
  310 of 450 are named". The example contradicts the claim: 69% are named.
- The Will line: "With four essays such writers mostly fail the motion checks, and the group refuses to answer".

The facts, for gentle settlers along the sector's path at three quarters of a group of 20: refused in 87 of 150
groups under the tent, 53 under the sector and 0 under the sweep, so 140 of 450 (31%) pooled. With the whole group
of 20 such writers, 375 of 450 groups (83%) are refused. The first half of the Will line's sentence is right: 91-93%
of such writers fail the checks at four looks.

Change: say "many such groups are refused (more than half under the tent at three quarters, and more than eight
in ten when the whole group is such writers)". In the Will line, "the group often refuses to answer". The 10% →
31% comparison and every conclusion stand as written.

Optional, not a finding: in the pick, "rules the route out" uses "route" in a way Will may not share. "Rules
this plan out" would be plainer.
