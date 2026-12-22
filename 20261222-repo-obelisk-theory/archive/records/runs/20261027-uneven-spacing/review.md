# Review: uneven spacing and small groups (tracker #82)

```text
tracker: #82   owner: quintus-prime   reviewer: starscream (never the owner; I wrote none of this)
reviewed: brief.md, predictions.md (sha256 9d420a18...), uneven82.py (blob 4be775f5), predtables82.py and the
  pre-run outputs at 39fe577 (committed 23:52:35, before the run started at 23:52:54); the run, RESULTS.md,
  score82.py, tables82.py and outputs at 3edd798. HEAD was 3edd798 throughout. 3edd798 adds files only; it changes
  neither predictions.md, uneven82.py nor predtables82.py.
verdict: PASS WITH CHANGES (9 findings: 0 major, 3 moderate, 6 minor). Every number in results82.json and
  stands82.json reproduces bit for bit. The changes concern what the Madison collapse rests on, the wording
  that reaches Will, the drafted pick, and a few copied-over numbers.
probes (reviewer scripts, NOT pre-committed; all under
  /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev82/):
  scripts/rerun_full82.py  uneven82.py's run mode unchanged, with only the output folder redirected
                           (full/rerun-output.txt, full/results82.json, full/stands82.json); compared by
                           scripts/cmp82.py (full/cmp82-output.txt)
  scripts/thr82.py         the six frozen thresholds recomputed from calib82.json
  scripts/calchk82.py      21 calibration stands regenerated with the committed cal_job82 (calchk/calchk-output.txt)
  scripts/mlook82.py, mlook_an82.py   Madison's calendar with the straight-line check in look number, all 1,200
                           run stands and all 4,000 calibration stands (mlook/mlook-output.txt)
  scripts/adv82.py         adversarial: noise-free consistency at uneven gaps; looks read with the wrong dates
                           (adv/adv-output.txt)
  scripts/c1alt82.py       120 other #78 stands through six78.stand_job (c1alt/c1alt-output.txt)
  score/                   score82.py, predtables82.py and tables82.py rerun from an empty directory
  All were run from an empty directory with /usr/bin/python3 -I 3.9.6 and at most 4 workers per process. The
  look-number probe and c1alt82 overlapped the full rerun (8 of 10 cores), which is why my rerun took 1,477 s
  against the run's 1,324 s.
```

## Verdict in one paragraph

The run is honest and it reproduces. The predictions, the script and the mechanical prediction tables were
committed before the run. The thresholds in the script are exactly what calib82.json gives. Run mode never
re-fits a threshold. The earlier, stopped calibration is disclosed. My full rerun of all 1,200 stands matches
results82.json key by key (everything except the preamble and the wall time) and stands82.json byte for byte.
The control gate also reproduces. The scoring is mechanical and reproduces, and the coin-flip marks were fixed
before the run. What needs changing is how the result is told:
- **Madison.** The look-number probe shows that "most honest writers fail the checks" comes from this run's own
  declared straight-line check, not from the calendar. The blindness to settlers does not depend on that check:
  with the other reading it gets worse. §6 and the Will line point the dependence the wrong way.
- **Hamilton.** The Will line softens it the same way #78's line was softened (#78 review F2).
- **The pick.** It offers one rule for counting looks. It does not show what that rule would do to #81's supply.
  It leaves out the obvious alternative of setting the lone early essay aside.

## What I reproduced

1. **Order and provenance (check 1).**
   - Hashes and HEAD:
     - predictions.md has sha256 9d420a18... at 39fe577 and in the working copy.
     - uneven82.py has blob 4be775f5 at 39fe577 and at 3edd798.
     - run-output.txt line 1 prints HEAD 39fe577, the same sha, 39fe577 as the last commit touching
       predictions.md, and the same blob.
   - Reused inputs. Every reused input in the preamble has the blob I get from the working tree: six78.py
     f587a66b (the blob #78 ran with), settler76.py 640c9795, mixed74.py b297c4d9, pilot64.py e63ac53f,
     own_target_pilot.py ba380d1b, timescale_check v1 to v4, lik.py, _load.py and the six package files. The
     sector grid is 5ec09901ab51 and is asserted.
   - Dirty files. The only uncommitted files the run reported were its own three outputs.
   - Thresholds. thr82.py recomputes the worst-drawing 2.5% points from calib82.json's 4,000 stands. They are
     bit-equal to TAU_SP: E 16.170942209185043 / 2.8504743978768396, H 17.87113981409629 / 3.512543958123259,
     M 32.34947305552729 / 3.750498881475938. The binding drawing is the one the comments name.
   - Earlier blobs. Calibration and planning ran on blobs that were never committed (6cffbcac and 6a0aa38b;
     disclosed, and not in the object store). So I regenerated 21 calibration stands (every 199th, plus the last)
     with the committed cal_job82. All 189 (stand, calendar, drawing) entries are identical: pass, Δ_b and Δ_c.
     The owner's scratch copies of calib82.json and plan82.json are byte-identical to the committed ones.
   - main_run calls no quantile code.
   - The stopped first calibration is disclosed in predictions.md and RESULTS §9. I cannot verify that its
     output was deleted unread.
2. **The mapping (check 2).** uneven82.py does what RESULTS §2 and predictions §1.2 say:
   - r_w = 5 g_w / Σg, so every calendar spans five of #78's even intervals (DT × pace).
   - genU runs window w for DT × pace × r_w.
   - The reader's rate grid is k × DT × r_w, with one k per writer across windows (scoreU takes the minimum over
     k of the summed windows).
   - G1 uses τ.
   - The settle and the settler worlds use q^τ.
   - The look-by-look noise is pilot64.blurred's sequential draw from one key, so look k carries the same noise
     on every calendar.
   - adv82.py (1): the package's integrator (genU) and the reader's lik.flow agree within 1.1e-5 at the writer's
     true pace over every window on all three calendars (30 stands, 3 drawings, 5 windows; blur 0.01). So the
     uneven generator and the uneven reader are consistent. No gate checks this at uneven gaps.
3. **The control gate and gate 4 (check 3).** My rerun prints gate C1 PASS (137.4 s, 120 stands, bit for bit).
   The 14 C1 sample lines are identical to the run's. Gate 3 held, and gate 4 passed on 60 of 60. C1 and gate 4
   compare two fresh executions: six78.stand_job against the copies. #78 kept no per-stand outputs, so "#78's
   pipeline" means #78's code, not #78's stored numbers. #78's reviewer reproduced results78.json in full with
   that code, so the chain holds.
4. **Stands and cells (check 4).** I reran the whole run instead of sampling. Every population cell (all arms,
   N 5 to 40, both calendars), every per-world row, the paired table, the verdicts, the spacing claims and the
   counting rule are identical. score82.py, predtables82.py and tables82.py, rerun from an empty directory,
   reproduce score-output.txt, predtables-output.txt and tables-output.txt byte for byte.
5. **Scoring (check 6).**
   - score82.py's coin-flip rule is predtables82.py's own code, committed before the run. Its marks match
     predtables-output.txt line for line.
   - The tally is 1,223 entries: 1,197 held, 11 unmarked misses, 15 coin-flip misses.
   - Every verdict-level miss carried a coin-flip mark before the run: the E6 and A6 stopper verdict at N 20, H's
     "costs nothing", the counting rule for M6 at N 40 and for A4 and R4 at N 10, and the five small-group
     entries.
   - None of the 11 unmarked misses changes a verdict (but see F5).
6. **The Will line's quotation of W-030 (check 9).** It is verbatim: I matched it by string comparison against
   the `scope` field of the W-030 line in theory/APPROVALS.jsonl. Nothing is presented as adopted.

## Findings (by severity)

### F1 (moderate): Madison's "honest writers fail the checks" is this run's own straight-line check; the blindness to settlers does not depend on it and gets worse without it

RESULTS §6 says: "Madison's collapse leans on it: with a straight line fitted in look number instead, his
writers would pass G1 for the wrong reason." I ran exactly that comparison. I took all 1,200 run stands and all
4,000 calibration stands on Madison's calendar, changed only G1 (and so G2's SSE) to look number, and kept every
other part of uneven82.py. The dated pass matched stands82.json and calib82.json with 0 mismatches.
- **Honest writers.** They pass 99.0-99.2% under every drawing, against 22 / 13 / 56% with the dated line. The
  whole "most honest writers fail the motion checks" result comes from the declared dated-time G1.
- **Settlers.** I recalibrated on the look-number passing set (worst drawing's 2.5% point, giving 30.77 / 3.50
  against M6's 32.35 / 3.75). Most kinds are then caught at about the honest writers' false rate:
  - false rate 1.3 / 4.1 / 0.8%;
  - straight settlers 11.4 / 7.8 / 4.5%;
  - stoppers 11.1 / 8.5 / 5.5%;
  - gentle settlers 4-6%;
  - slowing drifter 4.1%.

  The exception is the random-place kind, at 40.6%. With M6's own thresholds the catches are almost the same.
- **What this means.** The dated line does not cause the blindness. It selects the few writers whose burst
  shows visible motion, and that is why M6's catch (7-34%) is higher than the look-number reading's.

So the collapse in catching settlers survives and deepens. The collapse in pass shares does not survive. §6 should
say this both ways, with "most honest writers fail the checks" marked as a consequence of the declared check. The
Will line's sentence "Most honest writers fail the motion checks" should go or be qualified.

Calling the run "two looks" is fair as a mechanism (predictions E6: one long window with a free rate is the
clock-free route fit), and the probe supports it. But it is an interpretation; no two-look arm was run. "Acts much
like two looks", with the reason in one clause, would be accurate. This is a probe of the brief's check 7, not
pre-registered, and it was read per writer only (no group tallies).

### F2 (moderate): the Hamilton paragraph of the Will line, and the commit headline, soften a frozen test that failed

The frozen claim "this calendar costs nothing" failed ("costs"). RESULTS §1 and §6.2 say so plainly, and fairly:
it was the coin flip named in advance; the cell was 75% against E6's 80% on the same writers; the paired catch
was 66.2 against 68.4%. The line for Will does not say it:
- "On Hamilton's calendar the test works as it did with even spacing. It catches nine in ten or more of the writers
  heading for a place of their own."
  - Nine in ten holds only for the straight settlers (93-99.9%).
  - The gentle settlers, also heading for a place of their own, are caught 25-76%. The stoppers along the
    sector's path are caught 66%.
- "It missed him by a few points, as it did before." With even spacing on these same writers the cell passed
  (80%). "As before" refers to #78's stands.
- The line also leaves out three things RESULTS reports:
  - groups answering wrongly with no warning rise from 37 to 47% at three quarters gentle settlers (the
    gentle blind spot grows);
  - the slowing drifter's pass share falls from 89 to 66%;
  - the sector false rate rises from 4.5 to 5.3%.
- The commit headline says "cost almost nothing".

This is the same pattern as #78 review F2. Suggested fix:
- say "heading straight for a place of their own";
- add one sentence that the test fixed in advance failed on the one borderline cell, which had passed by a hair
  on the even calendar;
- add one sentence that groups of the gentle kind are answered wrongly without warning a little more often.

The verdict wording "costs almost nothing" is fair in RESULTS. It should not reach Will as "works as it did".

### F3 (moderate): the drafted pick offers one way to count looks, does not say what it does to #81's supply, and omits the obvious alternative

1. **The example rule is fragile.** The rule is "an essay counts as a separate look only if the gap before it is
   at least a stated fraction of the run's longest gap". Hamilton's gaps are 15, 16, 4, 1 and 3; Madison's are
   82, 1, 3, 3 and 1. The rule keeps Hamilton at six looks and cuts Madison to two only if the fraction lies in
   (3/82, 1/16], that is 3.7-6.25%. At 10%, Hamilton becomes five looks; at 20%, four; at 30%, three. The pick's
   second bullet, "read runs like Hamilton's as six looks", holds only inside that narrow band.
2. **Supply.** The pick says six-look groups "are not available at that level anyway". It does not say that the
   rule would also shrink the supply #81 counted.
   - Madison's run becomes two looks, so the clause-level six-look runs fall from two to at most one.
   - Runs led by a long early gap lose looks too. All of these are from #81 §3.4, at a fraction inside the band
     that keeps Hamilton at six:
     - Hamilton on armies (28, 1, 2, 1) goes from five looks to three;
     - Madison on House elections (78, 1, 10) goes from four to three;
     - at section level, Hamilton I.3 (107, 1, 81) goes from four to three, and Madison I.2 (78, then gaps of 1-3)
       loses looks.
   - The runs without a long lead gap keep their looks: Hamilton on treaties (3, 12, 6, 1), on necessary and
     proper (3, 8, 21) and on the executive (1, 3, 1).
   - So the four-look count that #64's design needs (at least ten stands) would have to be redone.
3. **An alternative rule is missing.** #81 notes that long gaps come from "an early essay [that] touches the same
   clause". Setting the lone early essay aside leaves Madison as a five-look burst with gaps 1 : 3 : 3 : 1, a
   ratio of 3. Under this run's own convention (only the ratios carry over) that is a usable run. "Count by
   spread" and "set the lone early essay aside" move the supply in opposite directions, and Will should be shown
   both.
4. **"Counting rule" is already taken.** The pick's "counting rule" collides with the run's existing "counting
   rule" (naming the drawing, rarely wrongly).
5. **The "yes" is not tested.** No rule for reading clustered runs was tried (§8), so the pick rests on the
   collapse alone.

The question to Will itself is plain. It asks rather than decides, and the essays-first caveat is right.

### F4 (minor): several numbers in §3 and §4 are planning's or are mislabelled

- §4.3 says Madison "fails on 17 (kind, N) strata, on 10 of the 11 catches". The run's failed list
  (results82.json verdicts.spacing_claim.M) has **18** strata and **9** catches. 17 and 10 are planning's
  figures (predictions P6); in this run E6 separated all nine kinds at N 20.
- §4.4, decided writers per named group, against results82.json:

  | arm, N | truth | RESULTS | results82.json |
  |---|---|---|---|
  | H6, N 20 | sweep | 19.9 | 19.75 |
  | H6, N 40 | sweep | 39.7 | 39.5 |
  | M6, N 40 | sweep | 22.0 | 22.37 |
  | A6, N 5 | tent | 3.5 | 3.446 |
  | A4, N 5 | sweep | 4.9 | 4.787 |
  | A4, N 10 | sweep | 9.7 | 9.575 |

  Several of these equal planning's values. run-output.txt prints the right ones.
- §3, "On Madison's calendar 94-98% of those held are first held at look 1": this leaves out, without saying so,
  the 49 writers held already at look 0. Counting them, the figure is 88-98%.
- "Never held" in §5's miss list is #78's `held_none` group, which also holds the writers held at look 0.
- predictions §1.2 cites "E7 below" for the same-last-look argument. That is E5.

None of these touches a verdict.

### F5 (minor): verbal predictions in P4 missed and are not reported

score82.py scores the mechanical ranges only, so §5 reports P4 as "held except 8 misses". Three verbal P4
statements in predictions.md also missed:
- "Fewer than one in four passing straight settlers is caught along any path" under M: tent 26.0%.
- "Stoppers are caught 7-40%": the sweep's path gives 5.7%.
- The paired subset "8-40% against 90-100% under E on the same writers": M6 gives 5.7 and 7.0%; E6 gives 84.7
  and 84.9%.

They decide nothing, but §5 should list them. Separately, the unmarked miss on M6's gentle catch along the tent's
path (20% against 84-100, a range built from 1-2 planning stands) is one of M's failed strata in (iii). M's
"costs" is decided many times over, so "touches no verdict" is true in effect. Its wording should be "changes no
verdict".

### F6 (minor): "groups of five never tell a mixed group from an honest one" overstates

§1 and the Will line ("five writers never tell a mixed group from an honest one") turn the frozen separation rule
into a plain claim. The rule fails at the half-group cell, which has two settlers in five slots. But A6 flags
groups of five with four or five settlers 85-100% of the time for straight settlers and the slowing drifter
(tables-output.txt). Better: "a group of five is never warned reliably when only two of its five are settlers;
with four or five it often is". The same applies to "with four essays for none" at N 10, where A4 flags 92-99% of
groups mostly or wholly made of straight settlers toward the tent's path.

### F7 (minor): the case against a real-span arm is right, but the equivalence it states is incomplete

Predictions §1.2 argues that such an arm "equals the pattern arm with every writer's pace multiplied by c × Σg /
(5 × DT)". That holds for movers and route settlers. The straight, gentle and slowing worlds settle at 0.6 or 0.8
per even interval of τ, so a real-span arm would also re-declare their speed of settling (q^F), unless the settle
were declared per day. This makes the conclusion (no defensible days-per-rule-time) stronger, not weaker, but
the sentence should say it.

The span convention is also what makes Madison's burst last 0.44 of one interval. That dependence was not probed.
On the mechanism, a longer span would make the first window more dominant still, but this is not checked.

### F8 (minor): C1's sample is not "within the binomial spread" for the straight settlers

- **The claim.** §3 says the C1 sample rates are within a 120-stand sample's spread.
- **The sample.** Straight settlers along the sector's path are caught 90 of 90, against #78's 92.7% (2,068 of
  2,230). Drawn at random, that has probability about 0.927^90 ≈ 0.1%.
- **A second sample.** c1alt82.py ran 120 other #78 run stands (400012 + 25j) through the unchanged
  six78.stand_job. It gives 92.0% (80 of 87), with the other worlds near #78's.
- **Reading.** The C1 figure is a sampling fluke, and the code is fine. The sentence was not scored, but it is not
  true as written.

### F9 (minor): labels and an authorship note in the Will line

- **Labels.** The line uses the pilots' own terms: "settler", "kinds of settler", "honest writer" and "motion
  checks". Will did not make them up, and none is in theory/APPROVALS.jsonl. "Settler" is defined only
  indirectly. #78's line set the precedent, but the rule is about Will's words, not precedent. The line already
  has plain alternatives: "writers heading for a place of their own" and "writers moving our way".
- **Authorship.** "Madison ... wrote one essay, then nothing for twelve weeks, then five essays in eight days":
  #81 marks Federalist 54-58 as of once-disputed authorship. The run uses the calendar as a shape only, and
  says so in predictions §1.2. Half a clause in the line ("essays usually given to Madison") would keep that.

## Adversarial case (checked; not a finding)

adv82.py (2) generated looks on Madison's calendar and read them with Hamilton's dates. Gate 3's assertions
passed on all 60 stand-drawings, as did every other gate, which check only even gaps. So no gate would catch a
wrong calendar. It would still show at once: 39 of the 59 passing honest movers came out settler-like under
H6's thresholds, a false rate of about 66%, which the false-rate table would expose. The self-tests plus the noise-free consistency in
reproduced item 2 are what vouch for the uneven code. A self-test like adv82 (1) inside uneven82.py would have
made that explicit.

## Not findings (checked and fine)

- The H cost is fairly stated in RESULTS. It is one stratum, the coin flip named in advance. The paired catch is
  within about 2 points, and the pass share of those stoppers is 5 points lower (72.9 against 68.0%), which is
  enough to move a cell sitting on 80. The E6 and A6 cell at exactly 80% (48 of 60) is reported as being on the
  line.
- The small-group counts match the tallies:
  - A6 at N 10 separates exactly the six kinds named;
  - A4 and R4 separate none;
  - N 5 separates none;
  - the named shares are 52.1 / 93.3% at N 5 and 90 / 100% at N 10;
  - the counting-rule verdicts follow pilot64.counts on the per-truth counts.
- The other §1 numbers I checked match results82.json (rounded).
- W-030's scope is quoted verbatim, the drawing rule stays unselected, and nothing is adopted. The span
  convention, the dated checks and the calendars are labelled declarations.
- Resource accounting: `/usr/bin/time -l` covers the whole process from start. RESULTS correctly says that 214 MB
  is one process's peak, not the total.

## What I did not check

- Group-level tallies (separation, the counting rule, unflagged wrong answers) with G1 in look number on Madison's
  calendar. My F1 probe is per writer only.
- Hamilton's calendar with G1 in look number.
- Any real-span arm, or another span convention.
- A two-look arm, or any rule that reads clustered runs as fewer looks.
- The first-held split beyond re-tallying it.
- Hamilton's last six looks.
- #81's dates against the sources. I took #81's table as given; its own review covers it.
- Whether the stopped first calibration's output was deleted unread.
- The package tests (`python -m pytest package/tests`). Not run; the package files' blobs are unchanged from those
  #78's reviewer ran against.

## Recheck (tracker #82; RESULTS.md at c795f44, diff e677951..c795f44)

c795f44 changes RESULTS.md only. predictions.md, uneven82.py, results82.json and stands82.json are byte-unchanged
since 3edd798, and review.md is as I wrote it. I checked every changed passage against results82.json,
tables-output.txt and my probe outputs. One new probe, `scripts/supply82.py` (output `recheck/supply82-output.txt`
in my scratchpad), recounts #81 §3.4's runs, typed in by hand, under three readings of "a lone early essay
followed by a long silence" and under the example fraction rule at 5%.

- **F1: closed, with one residual (R1).**
  - §1, §6.3, §6's "does not establish" and §8 now say that the pass collapse rests on the dated-time line and
    the blindness does not.
  - The figures match mlook-output.txt: 99.0-99.2% pass; recalibrated thresholds 30.77 / 3.50; false rate
    1.3 / 4.1 / 0.8%; straight settlers 11.4 / 7.8 / 4.5%; stoppers 11.1 / 8.5 / 5.5%; gentle 4-6%; drifter
    4.1%; random place 40.6% named as the exception.
  - "Much like two looks" now carries "no two-look arm was run".
- **F2: closed.**
  - The Hamilton paragraph now says "heading straight". It gives gentle settlers 25-76 (25.2 / 26.7 / 75.6)
    and the sector-path stoppers 66 (65.9).
  - It states that the advance test failed, at 75 against 80, with the even calendar at exactly 80.
  - It adds the rise from 37 to 47 in groups answered wrongly with no warning, and the slowing drifter's pass
    share falling from 89 to 66 (88.8 to 65.5).
- **F3: closed, with one residual (R2).**
  - Recount of the pick against #81's table (supply82.py). All of these hold under every reading I tried:
    - Madison's clause run becomes a five-look burst with gaps 1 : 3 : 3 : 1.
    - Hamilton on the taxing power is the only clause run left at six or more (7, or 6 under a median-based
      reading).
    - Madison on House elections drops from 4 to 3.
    - Hamilton on armies keeps 4 under the set-aside rule and drops to 3 under the fraction rule. The owner's
      correction of the head is right.
    - At section level, Brutus I.8 goes from 7 to 6 and Madison I.2 from 8 to 7; the other runs of six or more
      keep theirs.
  - The 3.7-6.25% band is quoted as mine and labelled a property of the example.
  - "Counting rule" is no longer used for the new rule.
- **F4: closed.**
  - 18 strata and 9 catches.
  - The six decided-per-group values are now 19.8, 39.5, 22.4, 3.4, 4.8 and 9.6, all matching results82.json.
  - The 49 held at look 0 are stated. My recount gives 88-93% (Madison) and 77-90% (Hamilton) including them,
    as now written.
  - `held_none` is explained, and the E7 → E5 slip is noted.
- **F5: closed.** The three P4 statements in words are listed with the right figures (26.0; 5.7; 5.7 / 7.0
  against 84.7 / 84.9). "Changes no verdict" now replaces "touches no verdict", and the gentle catch along the
  tent's path is named as feeding one of Madison's strata.
- **F6: closed.** Groups of five: at most 5% at two in five; 85-100% at four or five in five (A6, straight
  settlers and the slowing drifter). The four-look groups of ten: 92-99%. These match tables-output.txt.
- **F7: closed.** The equivalence is now limited to movers and route settlers. The settle speeds and the span
  convention are named, and the span convention is listed as not run.
- **F8: closed.** The sentence is corrected, with the 0.1% figure and the second sample (80 of 87, 92.0%).
- **F9: closed.** The Will line no longer uses "settler", "honest writer" or "motion checks"; it uses "writers
  who move our way" and "heading for a place of their own". The dispute over Federalist 54-58 is stated.

**What remains (two wording points; no rerun needed):**

- **R1 (Will line, Madison paragraph).** "Either way, no kind is told from groups of writers who all move our
  way" claims a group-level result for the reading that ignores the dates. My probe was per writer only, and
  §6.3 and §8 say so. Either drop "Either way" (the group result holds for the checks as set), or say that the
  other reading was checked writer by writer only.
  - In the same paragraph, "caught hardly more often than writers who move our way are wrongly flagged" holds
    for the straight, stopping, gentle and slowing writers (4-11% against 1-4%), but not for writers heading for
    a random place (41%). Add "except those heading for a random place", as §6.3 already does.
- **R2 (pick, supply).** "At section level, Hamilton on Article I section 3 (107 : 1 : 81) drops below four"
  depends on what counts as a long silence.
  - Under a relative reading it keeps four: a lead gap at least 3 times every later gap, or at least 5 times
    the later median. The reason is that its later gap of 81 days is itself long.
  - It drops (to 3) only under an absolute threshold, or under the example fraction rule.
  - Likewise "Hamilton's first gap of 15 days is no lone silence beside his second of 16" holds for a reading
    against the longest later gap. Against the later median (3 days) his first essay would be set aside, which
    still leaves six.
  - Since the rule is to be fixed before reading, the pick should either name the reading it counted with or
    give I.3 as "four or three, depending on the rule". The owner's note already says the figures were not
    recounted with code; supply82.py now has recounted them.

Recheck verdict: F1-F9 closed; R1 and R2 remain open as two wording points for the owner to close. Neither changes
a number or a verdict.
