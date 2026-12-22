# Review: the counted calendars (tracker #87)

```text
tracker: #87   owner: quintus-prime   reviewer: starscream (never the owner; I wrote none of this)
reviewed: brief.md, predictions.md (sha256 49e66abe...), counted87.py (blob 328af714), predtables87.py and the
  pre-run outputs at e096aff (committed 03:08:00 CDT; the run started 03:08:20); the run, RESULTS.md, score87.py,
  probe87-t66.py and their outputs at d459080, the last commit touching the folder. d459080 adds files only: it
  changes none of predictions.md, counted87.py or predtables87.py.
verdict: PASS WITH CHANGES (9 findings: 1 major, 3 moderate, 5 minor). The run, its gates and every number
  reproduce. stands87.json reproduces byte for byte, and results87.json key by key except the preamble and the
  wall time. The major finding is a wording fix and needs no rerun. But the Will line and the drafted pick should
  not go to Will until F1-F4 are made.
probes: listed at the end. All were run from an empty directory with /usr/bin/python3 -I 3.9.6, at most 4
  workers per process. The fresh-key T66 probe (2 workers) overlapped part of my full rerun, which is why my
  rerun took 1,978 s against the run's 1,782 s.
```

## Verdict in one paragraph

The run is honest and it reproduces:
- **Order.** Everything committed at e096aff came before the run: predictions, script, mechanical prediction
  tables, calibration and planning.
- **Thresholds.** The frozen thresholds equal calib87.json's, and run mode never re-fits one.
- **Prediction tables.** predtables-output.txt regenerates byte for byte from the committed plan87.json.
- **Full rerun.** I reran all 960 stands with the committed script. stands87.json is byte-identical. results87.json
  matches key by key except the preamble and the wall time. The printed tables, score-output.txt and the owner's
  post-hoc probe output are identical.
- **The four-window reading.** The new reading at five looks is #78's general-n code at n = 4. On 20 run stands,
  E5 equals six78.merged(·, 4) on six78's own records on all 265 cells, a check gate C1 does not make.
- **Arithmetic.** The span arithmetic in predictions E6 is right.

What needs changing is how the result is told:
- **The headline is the span convention.** "How many essays matters more than spacing" is, in this system, how
  much of the writer's time the essays are taken to cover. Six essays spread over the same time as four even ones
  do no better than the four (probe p6). The span convention ties the essay count to that time, so the first
  point of the Will line rests on the same convention as the Madison point. Only the Madison point is flagged.
- **The four-essay supply.** The Will line says most usable runs have four essays. #86's own list has 7 of 15.
- **T66's false rate.** T66's 8.8% is not a property of 3 : 8 : 21. On 2,400 fresh stands T66 is at 6.2% and even
  four looks at 6.3%. Every four-look calendar's frozen sector threshold runs above its calibration rate there.
- **S50.** S50's frozen "costs" reaches Will as "cost almost nothing".
- **The pick.** The drafted pick does not say what it does to #85's single-writer route or to #86's set-aside
  rule.

## What I reproduced

1. **Order and provenance (check 1).**
   - **Hashes.** predictions.md has sha256 49e66abe... at e096aff, at d459080 and in the working copy. counted87.py
     has blob 328af714 at all three. run-output.txt line 1 prints HEAD e096aff, the same sha, e096aff as the
     commit last touching predictions.md, and the same blob.
   - **Reused inputs.** These are the blobs in the working tree and the blobs #82's run printed: uneven82.py
     4be775f5, six78.py f587a66b, settler76.py 640c9795, mixed74.py b297c4d9, pilot64.py e63ac53f,
     own_target_pilot.py ba380d1b. The preamble also prints timescale_check v1-v4, lik.py, _load.py and six
     package files. The sector grid is 5ec09901ab51 and stands82.json is b48c5388; both are asserted.
   - **Dirty files.** The only uncommitted files the run reported were its own three outputs.
   - **Thresholds.** TAU_CAL equals calib87.json's `<calendar>|taus` for all eight calendars, bit for bit. Each
     binding drawing is the one its comment names: the sector's b and c at four looks; the sweep's b and the
     sector's c at five and six. main_run calls no quantile code.
   - **Earlier blobs.**
     - Calibration ran on counted87.py blob d8019f47 and planning on dd1c5022. Neither was committed, and
       neither is in the object store. predictions.md discloses the post-planning edits.
     - I regenerated 40 calibration stands (ca87 610000 + 100 j) with the committed cal_job87. All 960 (stand,
       calendar, drawing) cells are identical in pass, nw, Δ_b and Δ_c (p3).
     - The owner's scratch copies of calib87.json and plan87.json are byte-identical to the committed ones.
   - **Selection.**
     - The selection rule and both 0.50 shapes (T50, S50) are in predictions §1.2 at e096aff.
     - The eight band runs and their shares match #86's rule86-output.txt [F6] list. T57 over the executive
       clause (0.566 against 0.600 for the 0.58 target) follows the rule.
     - The four calendars were already fixed in the calibration preamble at 02:34, before any outcome was
       computed. The rule was written down after planning, but it picks the same shapes.
2. **The four-window reading (check 2).**
   - **The general formula.** pilot64 and mixed74 are written for any n: G1 at χ²₉₉(2(n + 1) − 4), and G2 against
     SSE / (2(n + 1) − 4) with the same 6·nw. At four windows that gives χ²₉₉(6) = 16.81, as declared. At n = 3 and
     n = 5 it gives #78's χ²₉₉(4) and #82's χ²₉₉(8).
   - **Masks.** MASKS[4] = 1..15 is the analogue of MASKS[3] = 1..7 and of six78's MASKS[5] = 1..31.
   - **Identity (p5).** E5 (arm87 at even gaps, four windows) equals six78.merged(rec, 4) on six78's own
     five-window-scored records. That is 265 cells on 20 run stands, covering non-route worlds and route worlds
     held within looks 0-4, with 0 differences. The declared reading is #78's machinery at n = 4, consistent with
     the three-window and five-window readings.
3. **The span convention (check 3).** p7:
   - **The frame.** Under #82's frame, 90 days are five intervals, so one interval is 18 days. The burst is
     8 / 18 = 0.444 of an interval, and the lead silence 4.556.
   - **The owner's figures.** At 0.6, a settler moving since Federalist 10 is 90.2% home at the first burst essay
     and covers 2.0% of its way in the burst. At 0.8 the figures are 63.8% and 3.4%. These match the owner's.
   - **The rescaling.** Setting the one essay aside multiplies the burst's rule time by 9.0 (0.444 to 4
     intervals).
   - **Framing.** It is fair to say the rescue rests on the convention. See F5 for how the 2% is framed.
4. **The control gate, the identity check, stands and cells (check 4).** Instead of sampling, I reran the whole
   run with the committed script. A mirror tree kept its outputs out of the run folder.
   - **Gates.** Gate 1 PASS. Gate C1 PASS on 60 of 60 stands (83.3 s). Gate 3 held, and gate 4 PASS on 48 of 48.
   - **Outputs.** stands87.json is byte-identical. In results87.json every key except `preamble` and `wall_s` is
     equal, including every population cell, verdict, claim, counting-rule entry and unflagged tally. The
     preamble differs only in HEAD, module paths and dirty files, because the mirror tree has no git.
     run-output.txt is identical after the timing lines are removed.
   - **Rescoring.** score87.py on my rerun reproduces score-output.txt byte for byte.
   - **The owner's probe.** probe87-t66.py rerun reproduces probe87-t66-output.txt.
   - **Adversarial C1 case.** See the section below.
5. **Every number in RESULTS §1, §4 and the Will line (check 6).** p1 recomputes them from results87.json, and
   they match:
   - all 30 false rates;
   - pass and catch per world for all eight calendars;
   - the paired subsets (e.g. T50 against E4 along the sweep's path: 359 / 565 → 217 / 565, 63.5 → 38.4%);
   - the kind counts (E4 2 / 6, T50 1 / 5, T57 4 / 7, T66 2 / 6, E5 7 / 9, B5 7 / 8, E6 9 / 9 / 6, S50 8 / 9 / 4,
     A4 and A6 as E4 and E6);
   - no gentle kind separated anywhere;
   - the counting rule (T66 at N 40: 24 named under the tent, 1 wrong, and cp_upper(1, 24) > 0.15; the least that
     passes is 23 named with none wrong, cp_upper(0, 23) = 0.148);
   - decided writers per named group;
   - the five claims and the band.

   The Will line's numbers (2 / 7 / 9 kinds at 20 writers; 38 against 61) match. Three §4.2 percentages were
   rounded twice (F9).
6. **Scoring (check 7).**
   - **Inputs.** score87.py reads predtables-output.txt, which I regenerated byte for byte, and the hand ranges
     copied from predictions §3. I checked the copies of P2, P5, P6 and P7 against predictions.md.
   - **The tally.** 2,098 entries: 2,047 held, 12 unmarked misses, 39 coin-flip misses.
   - **The 12 unmarked misses** are T66's sector false rate; four P4 per-world ranges (A4 gentle, T57 gentle
     toward the tent's path, two first-held subgroups); five single-fraction group cells (A4, A6, E6, T50, T57);
     T66's counting rule at N 40; and one P8 cell.
   - **None of them changes a verdict:**
     - T66's false rate and its counting rule are strata of a claim whose verdict ("costs") was predicted. That
       claim also fails on the drifter's catch.
     - T57's gentle catch (68.0) stays above E4's 64.0 − 10.
     - The two 25% cells do not enter a kind verdict.
     - The T50 and A4 75% cells sit in kinds whose 50% cell already failed.
     - T57's gentle 100% cell belongs to a gentle kind.
     - Every scored kind verdict that missed carried a coin-flip mark.
   - **The word-level S50 miss** is stated in §5 ("at N 10 the six-look arms separate the straight settlers ...
     (firm)": straight → sector's path at N 10, 78% at 50%).
7. **W-030 and adoption (check 9).** The quotation matches, by string comparison, the `scope` field of
   theory/APPROVALS.jsonl's only W-030 record (2026-10-24, order 2031). Nothing is presented as adopted.
   AMENDMENT-DRAFT.md is called not in force throughout.

## Findings (by severity)

### F1 (major, wording only): "the number of essays matters more than spacing" is the span convention at work

**The confound.** Under the span convention, n looks span n − 1 even intervals. E4 therefore observes three
intervals of the writer's motion and E6 observes five. Predictions E1 says the even arms differ in "the look count
alone", but E6 is E4 plus two later looks. A straight settler at 0.6 is 78% home at E4's last look and 92% at
E6's (E3).

**The probe.** p6, not pre-registered, compares individual writers only. It tests six looks spread evenly over
three intervals (X6, r_w 0.6 each), with thresholds recalibrated on 1,600 fresh honest movers by #87's rule
(TAU_B 14.19, TAU_C 3.83). It runs on 480 fresh stands (rv87s) against E4 and E6 at their frozen thresholds:

| pass % → catch % | E4 (4 looks, 3 intervals) | X6 (6 looks, 3 intervals) | E6 (6 looks, 5 intervals) |
|---|---|---|---|
| honest movers pass, tent / sector / sweep | 30 / 42 / 96 | 27 / 40 / 96 | 65 / 66 / 100 |
| straight → tent's path | 66 → 87 | 65 → 71 | 78 → 99 |
| straight → sector's path | 65 → 51 | 62 → 35 | 77 → 92 |
| straight → sweep's path | 66 → 61 | 65 → 34 | 79 → 99 |
| stop on tent's / sector's / sweep's path (catch) | 85 / 48 / 73 | 89 / 46 / 73 | 92 / 66 / 89 |
| slowing drifter (pass) | 15 | 6 | 88 |

At a fixed span, two more essays buy nothing here. Writer by writer they cost straight settlers, and the pass
shares stay at E4's. What separates E6 from E4 in this system is the extra rule time. The convention assigns that
time by essay count, and it is exactly the quantity the Madison question asks Will about.

**What it means for the report.**
- The first point of the Will line ("how many essays a writer has matters more than how they are spaced") rests on
  the same unanswered days-to-rule-time question as the burst. Only the burst is flagged.
- The drafted pick builds on it ("plan the real test around the four-essay limit").
- If Will answered no to the Madison question, the "four-essay limit" would change with it. Four essays spread
  over months might then count for more than six in a week.

**Change.**
- Reword the estimand in RESULTS §1, §6.3 and the Will line along these lines: "the more of a writer's time his
  essays are taken to cover, the more the test sees; our convention counts each essay as one more equal step of
  his time, so here that means more essays".
- Say in the Will line that this is the same assumption the question asks about.
- Redraft the pick accordingly.

p6 is a pilot-sized probe (individual writers, 480 stands, no group tallies). It is enough to show the confound,
not to replace a frozen arm.

### F2 (moderate): "Most of the real runs we could use have four essays" contradicts #86's own count

The Will line says: "Most of the real runs we could use have four essays." Predictions §4 says the same and cites
#86, but its own parenthesis reads "6 of 7 clause runs, 6 of 10 section runs **at four or five**".

I counted look numbers from rule86-output.txt under the head's lean (E at k 3, W1, runs of four or more counted
looks, deduplicated as in [F6]):
- **Four looks, 7 of 15:** Brutus Article III §2; the Federal Farmer Article I §2; Hamilton on necessary and
  proper (= supremacy = Article VI); armies; executive vesting; Article I §3; Madison Article I §8.
- **Five looks, 2:** Madison on apportionment; Hamilton on treaties.
- **Six or more, 6:** Brutus Article I §8 (6); Hamilton Article I §8 (17); taxing (7); Madison Article I §2 (7);
  Article II §1 (6); Article II §2 (6).

On #85's single-writer route (PROTOCOL-DRAFT §8, clause grain), 3 of the 6 stands have four looks, 2 have five and
1 has seven. Five looks separate 7 / 9 kinds here (E5), and 7 / 8 on the burst.

**Change.** Give the counts ("about half the runs have four essays; the rest have five or more") in the Will line
and in predictions §4's outcome text. Make the pick a per-run caveat for four-essay runs, not the frame of the plan.

### F3 (moderate): T66's 8.8% is not a property of 3 : 8 : 21; at four looks under the sector the frozen thresholds run above calibration on fresh keys

**What RESULTS says.** §4.1: "I have no explanation beyond sampling, which puts T66's 8.8% about four standard
errors above calibration." Against calibration's 61 / 1,441 = 4.2%, the run's 31 / 351 is z = 3.84, counting both
samples' errors (p2). That is not a sampling explanation.

**The pipeline is ruled out both ways.** The owner's probe showed that the run's pipeline is the calibration's on
the run keys. I showed the converse: the committed cal_job87 reproduces calib87.json on the calibration keys
(p3). So the cause is not a code difference.

**Fresh keys.** p4 ran 2,400 stands on keys rv87 (700000-702399), sector honest movers, at the frozen thresholds:

| sector false rate | calibration (ca87) | run (cc87) | fresh (rv87) | fresh, recalibrated on one half, scored on the other |
|---|---|---|---|---|
| E4 | 4.5% (of 1,609) | 5.0% (401) | **6.3%** (1,000) | 5.0% (τ_c 4.97 against frozen 3.90) |
| T50 | 4.6% (1,420) | 6.8% (339) | **6.6%** (876) | 4.5% (τ_c 5.69 against 4.38) |
| T57 | 4.6% (1,683) | 4.8% (419) | 5.1% (1,037) | 5.4% (τ_c 4.69 against 4.02) |
| T66 | 4.2% (1,441) | **8.8%** (351) | **6.2%** (890) | 4.5% (τ_c 4.75 against 3.81) |

What the table shows:
- **No calendar effect.** On fresh keys T66 is 6.2%, the same as even four looks (6.3%). The run's T66 excess over
  E4 belongs to this sample of writers, not to the calendar.
- **The thresholds sit low.** Three of the four four-look calendars run about 2 points above calibration, about
  two standard errors each. They share writers (E2), so that is one observation, not three. The 97.5% point of
  Δ_c at four looks under the sector is unstable at these sizes, and calib87's came out low. p6's fresh E4 sector
  rate was 9% (on about 200 passing writers).

**Consequences.**
- Claim stratum (i) at four looks under the sector is a coin flip for **every** four-look arm. The expected rate
  is about 6%, and with about 350 passing writers a rate above 7.5% has roughly a one-in-five chance. P2 marked
  only T50 and T57 as coin flips.
- RESULTS §1's "honest writers are wrongly flagged more often under the sector (8.8%, above the 7.5% bound)" for
  T66 should not stand as a property of the calendar.
- T66's other two failing strata are also weak. The counting rule fails on one wrong group in 24. The drifter's
  catch (57 of 72 = 79.2%) is about one standard error below its line (93.1 − 10 = 83.1).
- T66's "costs" therefore rests on three weak strata. No verdict changes: T66 still fails as predicted.

**Change.** Replace "sampling" with this. Say in §1 and §6.2 that T66's verdict is weak on every stratum. Add to
§6's "does not establish" that the four-look sector thresholds run low on fresh keys.

### F4 (moderate): S50's frozen "costs" reaches Will as "cost almost nothing"

**What was frozen.** "S50 costs nothing" was frozen, and it failed: the stoppers on the sector's path at N 20,
75% against the 80% line. RESULTS §4.3 and §5 record this correctly.

**How it is told.** §1 heads it "nearly free". The Will line says "Six essays on the president's powers cost almost
nothing". §6.2 and the pick lean on that reading. This is the same softening that #78's review (F2) and #82's
review (Hamilton) flagged. A frozen failure on one borderline cell is still a failure, and a reader of the Will
line cannot tell that it happened.

**Change.** Use something like: "six essays on the president's powers failed the strict test on one borderline
group cell (75 in a hundred against the 80 we required; even spacing gave 85); writer by writer they cost almost
nothing".

### F5 (minor): the 2% figure is the extreme framing, and "the test would see almost nothing" was not run

**The premise behind the 2%.** It assumes the writer has been settling since Federalist 10. That is the essay the
rule sets aside because, by #86 §1, it "touches the clause in passing". If motion starts at the first burst
essay, then at #82's 18-day interval a settler covers 20% of its way in the burst at 0.6 and 9% at 0.8. Under the
convention it covers 87% and 59% (p7). "The rescue rests on the convention" holds either way.

**What was not run.** The Will line's "the test would see almost nothing" infers what the checks would see at
blur 0.01. Only the settle shares follow from the equations, and the detection step was not run.

**Change.**
- State the range of 2% to 20% and its premise.
- State the factor of nine (setting one essay aside multiplies the burst's rule time by 9).
- Write "would see little, by our arithmetic (not run)".

### F6 (minor): the drafted pick does not say what it does to #85 or #86, and one of its reasons is a convenience

**#86.** Under the pick, #86's set-aside decides whether Madison's run can be read at all. Kept, the run gives
0 / 0 kinds (#82 M6). Set aside, it gives 7 / 8 (B5). #86 [F2] shows that one more essay four weeks after the
burst (82 : 1 : 3 : 3 : 1 : 28) makes E keep the lone essay, and the convention would then compress the burst
again. So the pick makes the k-3 threshold decide that run's outcome.

**#85.**
- §8 names the settler test only "at four looks, #78 at six". Its five-look stands (Madison, treaties) would need
  #87's four-window declaration, which belongs to this pilot and is not adopted.
- The pick's caveat "two of nine at 20 writers" describes a group the real supply cannot form: 6 clause stands,
  10 at section grain. N 10 at four and five looks was not run (§8).

**The convenience reason.** The pick's first reason, "the other reading makes every bunched run unreadable", is a
reason to want the assumption, not evidence for it.

**Change.** Name these consequences beside the pick, and drop or relabel the convenience reason.

### F7 (minor): labels in the Will line

"The counting rule" (in the line and the pick) and "the warning" are agent shorthand that Will did not make up
(CLAUDE.md principle 4). **Change:** use "our rule for which of a writer's essays count as separate looks" and
"the group check that says a group holds settlers".

### F8 (minor): "what decides it is where the short windows fall" is a post-hoc mechanism from three shapes

**What holds.** "The share does not sort the band" holds, and robustly, on T50 against T57 alone. T50 costs on 565
paired writers (64 → 38), while T57 passes every stratum. It does not need T66 (F3).

**What is post hoc.** §6.2's "What decides it here is where the short windows fall" was not predicted. It rests on
three four-look shapes, and one of them (T57) is in effect two windows plus noise (predictions E4).

**Change.** State the mechanism as a hypothesis for a later run.

### F9 (minor): small errors in counts and rounding

- **The too-few-named count.** RESULTS §5 says the 39 coin-flip misses include "14 ... entries predicted 'no' that
  came out 'too few named'". Of those 14, 11 were predicted "no" and 3 "yes": T50 N 20 drifter at 100%, T66 N 20
  drifter at 100%, and T66 N 20 gentle toward the tent's path at 100%. None changes a verdict.
- **Double rounding in §4.2.** E6's drifter pass 89.48 is shown as 90, T57's 16.46 as 17, and T66's paired gentle
  control 89.47 as 90.

## Adversarial case (checked; not a finding)

Would gate C1 pass a wrong calendar? p8 fed arm87 two wrong calendars on #82's stands 500010 and 500030: Madison's
gaps reversed (1 : 3 : 3 : 1 : 82), and Madison's gaps with the last gap 1% longer (82 : 1 : 3 : 3 : 1.01). It
compared the output with stands82.json's M6 rows. The true calendar matches 28 of 28 rows, and both wrong ones
match 0 of 28. The gate is bit-level and would catch a 1% error in one gap.

## Not findings (checked and fine)

- The 23-group minimum and the move to 960 stands are disclosed along with the wiring test that found them. Both
  were fixed before the run.
- C1's stand list (500010 + 20 j) avoids six78's identity stands, as disclosed. Gate 4 covers those on the run
  keys: 48 of 48.
- Resource accounting covers process start: /usr/bin/time -l wraps the whole process, and "largest single
  process's peak" is the right reading of ru_maxrss.
- #82's per-stand data are original stored data (stands82.json, committed blob b48c5388), not a fresh replay.
- The paired statements in §5 (B5 within 5 points, S50 within 7, T57 within 3) match results87.json.
- The runtime figures in §9 add up: 937 + 827 = 1,764 s, and 2,040 − 1,764 = 276 s.

## What I did not check

- The integrator and the drawings themselves, beyond the identities above.
- #81's dates and anchors, which are taken as committed. I used #86's derived lists.
- The three band runs that were not run, and the five-look burst at #82's frame (not run by the owner either).
- Group-level tallies for p6's fixed-span arm. It is individual writers only.
- Whether p4's low four-look sector thresholds also affect five and six looks (not probed).
- `python -m pytest package/tests` (no package file touched).

## Probes

All are under
/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev87/
(reviewer scripts, not pre-committed).

- root/: a mirror tree that symlinks the worktree's records/runs/* and package/. It holds committed copies of
  counted87.py (blob 328af714), predictions.md, score87.py, predtables87.py, predtables-output.txt and
  probe87-t66.py. Run mode writes beside the script, and this kept it out of the run folder. My rerun's
  results87.json and stands87.json are in root/records/runs/20261028-counted-calendars/.
- run/: the full rerun's run-output.txt, time.txt and start.txt.
- probes/p1_numbers.py: RESULTS numbers from results87.json.
- probes/p2_t66_dist.py: calibration against run distributions per calendar (p2_t66_dist-output.txt).
- probes/p3_calib_repro.py: the committed cal_job87 on 40 calibration stands against calib87.json
  (p3_calib_repro-output.txt).
- probes/p4_t66_fresh.py: four-look sector false rates on fresh keys rv87, with a split-half recalibration
  (p4_t66_fresh-output.txt).
- probes/p5_four_window_ident.py: E5 against six78.merged(·, 4) (p5_four_window_ident-output.txt).
- probes/p6_count_vs_span.py: six looks over three intervals against E4 and E6, writers only
  (p6_count_vs_span-output.txt).
- probes/p7_burst_arith.py: the burst arithmetic (p7_burst_arith-output.txt).
- probes/p8_c1_power.py: the adversarial C1 case (p8_c1_power-output.txt).
- probes/e5/: predtables87.py and score87.py rerun (predtables-rerun.txt, score-rerun.txt), both byte-identical.
- probes/probe87-t66-rerun.txt: the owner's probe rerun, identical.

## Recheck (tracker #87; RESULTS.md at b245424, diff d459080..b245424)

```text
scope: b245424 changes RESULTS.md only. predictions.md, counted87.py, results87.json, stands87.json and
  score-output.txt are unchanged from d459080 (empty diff), so no count moved and score87.py needed no rerun.
  The committed review.md (67f8100) and the 16 review-probe-* files are byte-identical to my copies.
verdict: CLOSED. F1-F9 are applied, and every figure carried over matches my probe outputs. Three minor wording
  residuals and one stale line remain (R1-R4 below). The owner can fix them without another recheck.
```

**Figures checked against the probe outputs.**
- **Fixed span (p6).** X6 against E4: 35 / 34 / 71 against 51 / 61 / 87 along the sector's, sweep's and tent's
  paths, and "passed no more writers" (X6 pass at or below E4's in every world).
- **Fresh keys (p4).** E4 6.3, T50 6.6, T57 5.1 and T66 6.2%, against calibration's 4.5 / 4.6 / 4.6 / 4.2.
- **The drifter.** 57 of 72 against the line at 83.1.
- **The burst (p7).** 2% / 20% / 9% against 87 / 59%, and the factor of nine. The Will line's "between a fiftieth
  and a fifth" is the 0.6 range, and the 0.8 range lies inside it.
- **The supply.** 7 of 15 runs have four looks, 2 five, 6 six or more, and 3 of 6 single-writer stands four looks.
- **F9.** The 11 / 3 split, with the three "yes" entries named correctly. The three rounding fixes: T57 16, E6 89,
  and T66's paired control 89.

**Findings, one by one.**
- **F1:** closed in §1, §6.3, "does not establish", §8 and the Will line. The estimand is reworded, and the probe's
  limits (writers only, 480 stands, not pre-registered) are stated.
- **F2:** closed. The Will line and §7 give the counts. predictions.md stays frozen, with its error named in §7.
- **F3:** closed in §1, §4.1, §5 and §6, with "sampling" withdrawn. P2's coin-flip marks are now said to be too
  few. (But see R1.)
- **F4:** closed in §1 and the Will line.
- **F5:** closed. Both premises are given, "not run" is said, and the factor of nine is stated.
- **F6:** closed. All three consequences sit beside the pick, and the convenience reason is withdrawn.
- **F7:** closed. The Will line uses "our rule for which of a writer's essays count as separate looks" and "the
  group check that says a group holds ...". "Counting rule" now appears only outside the Will line.
- **F8:** closed, as a hypothesis for a later run.
- **F9:** closed.

**The head's pick as rewritten.**
- **What it says.** It makes no planning assumption on bunched essays. It reports both framings until the mapping
  is declared or measured, says to measure it after the direction check, and keeps calendar comparisons out of
  planning until then.
- **The question to Will.** It offers three options in plain words: declare a rule now (and which), measure it from
  the real essays' pace after the direction check, or leave calendar and run-length comparisons out of planning.
- **Adoption.** Nothing is adopted, and the pick is labelled the head's.
- **Whether it follows.** It follows from F1 and F5: the run cannot decide the mapping, so planning should not
  lean on either reading. The F6 consequences sit beside it.

**What remains (minor; no recheck needed).**
- **R1. §6's "does not establish" overstates T57.** It says every four-look calendar's frozen sector threshold
  gives a false rate "about two points above its calibration". T57's is 0.5 points (5.1 against 4.6). §4.1's
  wording ("runs above its calibration rate") is right. Use that wording, or "about two points for three of the
  four".
- **R2. "Cell" in the Will line.** "Failed our strict test on one borderline cell" uses "cell" for a table entry.
  In Obelisk, "cell" is Will's word for the geometric object. Say "one borderline case" (the sentence already
  explains it as 75 groups in a hundred against 80).
- **R3. The "measure it" option and the "both framings" report.**
  - **Measurability.** Nothing has shown that the days-to-time mapping can be measured from a writer's own 4-7
    dated essays at this blur. #82's look-number probe showed that the two readings of time change which writers
    pass. Add "if it proves measurable; untested" to that option and to the pick.
  - **What "both framings" can cover today.** Under the second framing (a fixed span per writer's run, as in #82)
    only two things exist: #82's six-look calendars, and the reviewer's writers-only fixed-span probe. The burst
    at #82's frame and every group tally under that framing were not run. Say so where the pick promises results
    "under both framings".
- **R4. A stale line.** Files list, "This version: RESULTS.md with F1-F9 applied (uncommitted)": it is committed
  at b245424.
