# Predictions: the counted calendars (tracker #87)

```text
tracker: #87   owner: quintus-prime   reviewer: as the issue names (never the owner)
written: 2026-10-28, BEFORE the run (counted87.py run). The head commits this file, counted87.py, brief.md,
  predtables87.py and the pre-run outputs listed below before the run; the run prints HEAD, this file's sha256 and
  the commit that last touched it.
script: counted87.py, with the thresholds frozen inside it. The run prints the blob it ran.
what was computed before writing this (disclosed; none of it on the run's keys cc87, stands 600000-600959):
  - a design profile, keys pf87 stands 650000-650003, one process (design-profile87.py, its printed line in its
    header): cost per calendar per stand.
  - smoke, keys sk87 stands 630000-630023, plus gate C1 on 8 of #82's run stands (su82 500000-500070, step 10;
    the list C1 used before it was changed, below): self-tests, wiring, bit-identity (all held; smoke-output.txt).
  - calibration, keys ca87 stands 610000-613999, honest movers only, every calendar (calib-output.txt,
    calib-time.txt, calib87.json): the sixteen thresholds in §1.5, copied into counted87.py by hand.
  - planning, keys pc87 stands 620000-620599, every world and calendar, with the frozen thresholds (plan-output.txt,
    plan-time.txt, plan87.json). Populations by resampling those 600 stands with replacement, 200 groups per cell,
    one sequence per N shared by the arms. I read all of it.
  - predtables87.py applied the §3 rules mechanically to plan87.json and to #78's results78.json
    (predtables-output.txt). No range was tuned by hand.
  - two wiring tests of the run path, keys sw87 stands 640000-640079 plus 8 C1 stands. The first (800-stand
    design, C1 on #82's 500000 + 10 j) showed every claim failing on the counting rule with 80 stands, which is how
    I found that N 40 needs at least 23 named groups (§1.8). The design then moved to 960 stands, C1 to 60 other
    stands of #82's (500010 + 20 j, none of them six78-identity stands, to save time), and counted87.py gained the
    decidability line. The second wiring test (wiring-output.txt): I looked at the exit status and the gate, stage
    and decidability lines (all gates passed; 143 s).
  - edits to counted87.py since planning: the run's BLOCKS, C1_STANDS, MIN_NAMED_COUNT and its decidability line,
    and the docstring. The stand jobs, calibration and thresholds are as planning ran them.
  - read: #82's brief, predictions.md, RESULTS.md and uneven82.py; #78's six78.py and RESULTS.md (four-look
    numbers); #86's RESULTS.md and AMENDMENT-DRAFT.md (§0, §1, §7) and rule86-output.txt (the share lists); #81's
    RESULTS.md §3 and count-output.txt (the dates).
nothing below is adopted; all of it is about the declared synthetic system (W-030), not real writers. The
look-counting rule (#86 AMENDMENT-DRAFT.md) is NOT IN FORCE; it is used here only to say which calendars to try.
```

## 1. The design, frozen (also in counted87.py's docstring)

### 1.1 The question, and one job per stand

What does #78's settler test do on the calendars the look-counting rule would actually produce? Three groups of
calendars, all on the same made-up writers:
1. **The five-look burst.** Madison's apportionment run as the head's lean for the rule counts it: his lone first
   essay set aside, five essays in eight days (gaps 1 : 3 : 3 : 1), read as five looks.
2. **The middle band.** Real runs whose longest window is half to two thirds of the span (#86 §1 and its [F6]
   count: 8 of 15 distinct runs), at their real look counts.
3. **Even spacing** at four, five and six looks, as controls.

One job per stand builds **every calendar on the same writer**: the same start, pace and target depth d*, the same
random place and random drawing, and the same look-by-look blur (pilot64.blurred draws look k's noise from one key,
so look k carries the same draw in every calendar). One job also builds every world, so no calendar, kind or look
count survives a cut that another does not.

### 1.2 The calendars, and how days become rule time

**Which runs, and why these.** The head's lean for the rule is #86's Option E at k 3 (#86 RESULTS §7: the first
essay is set aside iff its gap is at least three times the longest later gap). Under it, #81's main reading (W1)
leaves these runs of four or more counted looks with a longest-window share between 0.50 and 0.66 (#86
rule86-output.txt, "[F6]"; distinct sets of essays):

| share | looks | run (#81) | gaps (days) |
|---|---|---|---|
| 0.50 | 4 | Hamilton on armies (clause const-p036), after Fed 8 is set aside | 1 : 2 : 1 |
| 0.50 | 4 | Brutus on Article III section 2 (section) | 7 : 14 : 7 (= 1 : 2 : 1) |
| 0.50 | 4 | Madison on Article I section 8 (section) | 3 : 1 : 2 |
| 0.50 | 6 | Hamilton on Article II section 2 (section) | 3 : 11 : 1 : 6 : 1 |
| 0.55 | 5 | Hamilton on treaties and appointments (clause const-p063) | 3 : 12 : 6 : 1 |
| 0.57 | 4 | Hamilton on Article I section 3 (section) | 107 : 1 : 81 |
| 0.60 | 4 | Hamilton on executive vesting and term (clause const-p054) | 1 : 3 : 1 |
| 0.66 | 4 | Hamilton on necessary and proper (const-p042) = supremacy (const-p082) = Article VI | 3 : 8 : 21 |

The brief asks for three shapes near 0.50, 0.58 and 0.66 at four or six looks. **Selection rule (declared): for
each target, the shape at four or six looks whose share is nearest; at 0.50, where four runs tie, the six-look run
(the only one, needed for the brief's N 10 at six looks) and the four-look ratio shape that stands for the most
runs.** That gives four calendars, not three; the fourth costs about a tenth of the run and covers two real runs,
one of them the clause run the rule produces by setting an essay aside:

| arm | looks | calendar | gaps | share | dates (#81's count-output.txt) |
|---|---|---|---|---|---|
| **T50** | 4 | Hamilton on armies after set-aside, = Brutus on Article III §2 | 1 : 2 : 1 | 0.500 | Fed 23 Dec 18, 24 Dec 19, 25 Dec 21, 26 Dec 22 1787 (Fed 8, Nov 20, set aside: 28 ≥ 3 × 2); Brutus XI Jan 31, XII Feb 7, XIII Feb 21, XIV Feb 28 1788 |
| **T57** | 4 | Hamilton on Article I §3 | 107 : 1 : 81 | 0.566 | Fed 9 Nov 21 1787; 65 Mar 7, 66 Mar 8, 84 May 28 1788 (kept whole: 107 < 3 × 81) |
| **T66** | 4 | Hamilton on necessary and proper = supremacy = Article VI | 3 : 8 : 21 | 0.656 | Fed 15 Dec 1, 16 Dec 4, 21 Dec 12 1787; 33 Jan 2 1788 |
| **S50** | 6 | Hamilton on Article II §2 | 3 : 11 : 1 : 6 : 1 | 0.500 | Fed 67 Mar 11, 69 Mar 14, 74 Mar 25, 75 Mar 26, 76 Apr 1, 77 Apr 2 1788 |
| **B5** | 5 | Madison on apportionment, as the rule counts it | 1 : 3 : 3 : 1 | 0.375 | Fed 54 Feb 12, 55 Feb 13, 56 Feb 16, 57 Feb 19, 58 Feb 20 1788 (Fed 10, Nov 22 1787, set aside: 82 ≥ 3 × 3) |
| **E4** | 4 | even (control for T50, T57, T66) | 1 : 1 : 1 | 0.333 | |
| **E5** | 5 | even (control for B5) | 1 : 1 : 1 : 1 | 0.250 | |
| **E6** | 6 | even (control for S50) | 1 : 1 : 1 : 1 : 1 | 0.200 | |

- For 0.58 the nearest is 0.566 (Article I §3), against 0.600 for the executive clause (1 : 3 : 1). The executive
  run is not run. Madison on Article I §8 (3 : 1 : 2, 0.50) and the five-look treaties run (0.55) are not run.
- **Fed 54-58's authorship was once disputed** (#81). That bears on whose stand B5 is, not on its dates' shape.
- **Article I §3 is a section, not a clause**, and T57's two middle essays are a day apart between two silences
  of 107 and 81 days. It is a real calendar the rule leaves standing (fixed day thresholds would drop it, #86
  §3.3), so it is in.

**The mapping (declared; #82's convention, extended to other look counts).** A calendar with n windows spans n
even intervals, which is #78's even span at that look count (four looks 3, five looks 4, six looks 5; one even
interval is DT × pace = 0.25 × the writer's own pace). Window w lasts r_w = n × g_w / Σg intervals. Only the
**ratios** of the gaps carry over. #82 §1.2 gives the reasons (the reader fits a per-writer rate; holding the
span removes a confound); they hold here unchanged. **What this convention does to the burst:** Madison's eight
days become four intervals, the same span as five even looks, so the convention by itself makes the burst a
mild calendar (E6 below). Under #82's own frame for that writer the same eight days were 0.44 of one interval.

Dated times τ_k (in even intervals):
- E4 0, 1, 2, 3; T50 0, 0.75, 2.25, 3; T57 0, 1.698, 1.714, 3; T66 0, 0.281, 1.031, 3;
- E5 0, 1, 2, 3, 4; B5 0, 0.5, 2, 3.5, 4;
- E6 0, 1, 2, 3, 4, 5; S50 0, 0.682, 3.182, 3.409, 4.773, 5.

### 1.3 What the reader knows, and four windows (my declaration)

The reader knows every date, so every fit uses each window's own r_w (uneven82's declarations, unchanged: G1's
straight line in dated time; the rule (a) at k × DT × r_w with one rate k per writer on v2.1's grid; the stopped
rule (c) on each window's own scaled grid; the settle (b) in dated time). At three windows every check is v2.1's
and at five #78's and #82's. **At four windows (five looks), declared here**, every check is pilot64's and
uneven82's own code with n = 4, which is how it is written for any n:
- **zone** unchanged (one look); **W** on each window's start look at check blur sc = 1.25 × 0.01;
- **M**: look 0 to look 4, |d|² / (2 sc²) > χ²₉₉(2) (one 2-D displacement, unchanged);
- **G1**: the straight constant-speed line in dated time through the five looks is rejected at
  SSE / sc² > χ²₉₉(2 × 5 − 4) = χ²₉₉(6) = 16.81;
- **G2**: best / (6 nw) / sc² < SSE / 6;
- **the sign test** over the batch's windows, four per stand (thresholds unchanged); **k_min(N)** unchanged;
- **(a)** over the kept windows' non-empty masks: pilot64.MASKS[4] = 1..15 is set at run time (declared; six78
  sets MASKS[5] the same way);
- **(b) and (c)** as uneven82 at four windows.

The even five-look arm E5 is the six-look records read at four windows with these checks. It is new: no earlier run
read five looks.

### 1.4 Worlds and kinds

As #78 and #82, with every settle in dated time: straight settlers toward each drawing's path (0.6 per even
interval), gentle settlers (0.8), the random place (0.6), the slowing drifter (decel in dated time; at even gaps
six78.decel6's first looks), stoppers on each drawing's path (held at H_Y once departure reaches d*; a writer not
held within the calendar's looks is the mover), and stoppers on a random drawing's path. Twelve kinds, fractions
0, 25, 50, 75 and 100% of the group (mixed74.slots).

### 1.5 Arms and frozen thresholds

| arm | looks | calendar | τ_b | τ_c | calibration rates (tent / sector / sweep) | honest movers passing, of 4,000 |
|---|---|---|---|---|---|---|
| **E4** | 4 | even | 16.1657 (sector's) | 3.9022 (sector's) | 1.0 / 4.5 / 2.4% | 1,257 / 1,609 / 3,852 |
| **T50** | 4 | 1 : 2 : 1 | 17.0363 (sector's) | 4.3849 (sector's) | 0.8 / 4.6 / 2.6% | 1,034 / 1,420 / 3,762 |
| **T57** | 4 | 107 : 1 : 81 | 19.2390 (sector's) | 4.0219 (sector's) | 1.2 / 4.6 / 3.3% | 1,377 / 1,683 / 3,873 |
| **T66** | 4 | 3 : 8 : 21 | 16.7362 (sector's) | 3.8097 (sector's) | 1.6 / 4.2 / 2.6% | 980 / 1,441 / 3,764 |
| **E5** | 5 | even | 15.5613 (sweep's) | 4.0390 (sector's) | 1.1 / 4.2 / 2.8% | 2,028 / 2,150 / 3,961 |
| **B5** | 5 | 1 : 3 : 3 : 1 | 15.9415 (sweep's) | 4.3881 (sector's) | 1.0 / 4.1 / 2.9% | 1,857 / 1,957 / 3,940 |
| **E6** | 6 | even | 15.8395 (sweep's) | 3.0654 (sector's) | 0.9 / 4.0 / 3.2% | 2,624 / 2,595 / 3,975 |
| **S50** | 6 | 3 : 11 : 1 : 6 : 1 | 17.9437 (sweep's) | 3.2233 (sector's) | 1.1 / 4.5 / 3.4% | 2,563 / 2,447 / 3,958 |
| A4 | 4 | even (E4's stands) | 16.7331 | 4.2072 | #78's (cx78); here 1.0 / 4.2 / 2.2% | as E4 |
| A6 | 6 | even (E6's stands) | 15.7864 | 3.0128 | #78's (cx78); here 0.9 / 4.2 / 3.3% | as E6 |

- **Recalibrated per calendar**, as #76, #78 and #82 did, on **the same calibration stands** for every calendar
  (keys ca87, stands 610000-613999, honest movers only; each threshold at the worst drawing's 2.5% point). The
  calibration's per-stand values are in calib87.json, its printout in calib-output.txt.
- The even arms agree with earlier calibrations: E4's thresholds against #78's A4 give 1.0 / 4.2 / 2.2% on the
  same stands; E6's against #78's A6 and #82's E6 give 0.9 / 4.2 / 3.3% and 0.9 / 4.4 / 3.2%.
- At four looks few honest movers under the tent pass the checks (25-34% here, against 66% at six looks), so the
  four-look thresholds rest on about 1,000-1,700 stands per drawing.

### 1.6 The claims, frozen

- **Per calendar P, against the even control of its own look count** (T50, T57, T66 against E4; B5 against E5;
  S50 against E6): "P costs nothing at this operating point" is **uneven82.spacing_claim, unchanged**, each
  stratum on its own, no average:
  - (i) P's false-settler rate on honest movers passing on their own is at most 7.5% **under each drawing**;
  - (ii) **every** (kind, N) of the twelve kinds at N 20 and N 40 that the control separates, P separates;
  - (iii) for **each** of the eleven settler worlds, P's catch among passing stands is at least the control's minus
    10 points;
  - (iv) the counting rule counts under P at N 20 **and** at N 40.
- **"The band costs nothing"** holds iff T50, T57, T66 and S50 **each** cost nothing.
- **Adversarial self-tests (gate 1).** uneven82's own (perfect straight-settler detection with every stopper
  missed gives "costs"; a 9% false rate; a lost (kind, N); a catch 11 points lower; the counting rule failing at
  N 20; a missing rate; a gain is not a cost). Here, run through this file's pairing for every calendar: every
  stopper missed gives "costs" and an identical table "costs nothing"; a band with three calendars costing
  nothing and one costing gives "costs"; a missing band calendar gives "costs"; a calendar paired with a control
  of another look count raises.
- N 10 at six looks (E6, S50, A6) is measured and reported. It enters no claim.

### 1.7 What is measured

Per arm: false-settler rates per drawing; pass shares and catch per world (route worlds split by first-held look);
the paired subset (stands passing under the calendar and its control); R_set separation per (N, kind, fraction),
the kind verdicts and their counts; the counting rule on pure movers (named share, timed error, decided stands per
named group, R_p); unflagged wrong answers (named wrongly, neither warning raised) pooled over the truths. N 20 and
40 for every arm; also N 10 for the six-look arms.

### 1.8 Gates, order, budget, stops

- **Gate 1.** uneven82.selftests() unchanged (it runs six78's and settler76's), plus this file's (calendars and
  shares; the dated settle and line at three, four and five windows; the even arms' identities with pilot64's line,
  decel6 and chord_world; G1 at four windows against χ²₉₉(6); the claims above). Before dispatch. A failure: STOP.
- **Gate C1 (the control against #82; the brief's two gates).** On 60 of #82's own run stands (keys su82, 500010
  + 20 j, j = 0..59, both of #82's blocks), for **every** world:
  - six78.stand_job's four- and six-look (pass, Δ_b, Δ_c) and first-held looks equal #82's committed
    stands82.json (git blob b48c5388…, asserted in the preamble) **E4** and **E6** bit for bit: the even control
    reproduces #82's even numbers;
  - arm87 at #82's Hamilton and Madison calendars equals stands82.json's **H6** and **M6** bit for bit: the
    five-window reading of this file's copies equals #82's where look counts coincide;
  - arm87 at even gaps at three and five windows equals six78.stand_job's E4 and E6 in every stand statistic, bit
    for bit: the copies that build T50, T57, T66, B5, E5 and S50 are #78's machinery at even gaps at both ends of
    the look counts they serve.
  C1 runs **first**, inside the run's budget, capped at 6 minutes from process start. **If C1 fails or is cut,
  nothing else runs**: it is the shared baseline of every arm. (Before this file, C1 ran on 8 of
  #82's stands three times, all PASS: in the smoke test and the first wiring test on 500000 + 10 j, j < 8, and in
  the second wiring test on the first 8 of the run's list.)
- **Gate 3 (asserted)** on every stand, world and arm: the copied rule fit equals the scored best, and
  S_c ≤ S_a ≤ S_a(v2.1 grid).
- **Gate 4.** six78's own identity check on every 20th stand, and on the same stands arm87 at even gaps reproduces
  E4 and E6 bit for bit. A failure stops the run before any table.
- **Order.** Calibration and planning ran before this file; the run never re-fits a threshold. In the run: gate 1,
  gate C1, block A, block B, the tallies.
- **Stands.** 960 on fresh keys cc87, in two blocks: A 600000-600479, B 600480-600959. That gives 48 groups at
  N 20, 24 at N 40 and 96 at N 10. **Why 960:** the counting rule's Clopper-Pearson bound (pilot64.cp_upper, 97.5%
  one side) needs at least 23 named groups even with none wrong, so N 40 needs at least 920 stands; the first
  wiring test (80 stands) showed every arm failing the rule for that reason alone. 960 stands at the wiring test's
  1.6 s of wall time per stand (planning: 1.77 s) take 26-29 minutes. **The claims are decidable only with both
  blocks**: with block A alone (12 groups at N 40) claim stratum (iv) cannot be met by any arm, so every table is
  reported and no claim is interpreted.
- **Budget.** One process with at most 4 workers owns it. Dispatch stops at 34 minutes from process start; the
  process stops at 40.
- **What a cut does.** A cut in C1: STOP, nothing runs. A cut in block A: INCOMPLETE, no rate is computed. A cut
  in block B: block B is dropped whole and every table uses block A. The cap reached in the tallies: INCOMPLETE,
  nothing is interpreted. Timing cannot select an arm: every stand's job builds all of them, a block is kept or
  dropped whole, and C1's timeout blocks every later stage.

## 2. What follows from the construction (not findings)

- **E1. Nested even arms.** E4 and E6 are six78.stand_job (#78's pipeline, #82's E arm); E5 is the same six-look
  records read at four windows. So E4, E5 and E6 share looks 0-3 exactly, and E5 and E6 looks 0-4. Differences
  among them are the look count alone.
- **E2. The same span gives the same last look, per look count.** Every calendar of one look count ends at the same
  dated time with the same noise draws for its first and last looks. So zone, M and the set of route settlers held
  within the looks are the same across those calendars (up to integration rounding); pass differences come only
  from W, G1 and G2, and the route kinds differ only in the look at which they are first held.
- **E3. Where a settle shows** (share of the way covered by each look; per window in brackets):

  | calendar | at 0.6 per interval | at 0.8 |
  |---|---|---|
  | E4 | 40, 64, 78 (40 / 24 / 14) | 20, 36, 49 |
  | T50 | 32, 68, 78 (32 / 37 / 10) | 15, 40, 49 |
  | T57 | 58, 58.3, 78 (58 / **0.3** / 20) | 32, 32, 49 |
  | T66 | 13, 41, 78 (13 / 28 / 37) | 6, 21, 49 |
  | E5 | 40, 64, 78, 87 | 20, 36, 49, 59 |
  | B5 | 23, 64, 83, 87 (23 / 42 / 19 / 4) | 11, 36, 54, 59 |
  | E6 | 40, 64, 78, 87, 92 | 20, 36, 49, 59, 67 |
  | S50 | 29, 80, 82, 91, 92 (29 / 51 / 2 / 9 / 1) | 14, 51, 53, 66, 67 |

- **E4. T57's middle window is noise.** It lasts 0.016 of an interval. The rule and every settler move at most
  0.3% of the way in it, so it carries only the blur. T57 is in effect two windows with motion (1.70 and 1.29
  intervals) plus one of noise. Before planning I expected this to cost (each long window with a free rate is
  close to the clock-free route fit, #82 E6). Planning says the opposite (§3 P4); the predictions follow
  planning, and the expectation is recorded here only because it was held.
- **E5. T66 is "short, short, long".** Its last window holds 61% of the span and, at 0.6, 37% of the way: the
  one-long-window mechanism of #82 E6, at a milder share than Madison's 0.91.
- **E6. The burst is mild only by the convention.** Under the span convention B5 is 0.5 : 1.5 : 1.5 : 0.5 over
  four intervals: milder than Hamilton's taxing calendar, which cost little in #82. Its eight real days do not
  enter. At #82's own frame for Madison's run (90 days = five intervals, so the burst is 0.44 of one interval), a
  straight settler at 0.6 is already 90% of the way home at the first burst essay and covers 2.0% of its way
  during the burst (3.4% at 0.8). Reading the burst alone at that frame follows from the equations: almost nothing
  moves, so almost nothing can be told apart. It is not run; it is the reason B5's result is a statement about the
  convention as much as about the rule.
- **E7. N 10 at six looks.** k_min(10) = 2; at N 10 the fractions give 2, 5, 8 and 10 slots (#82 E7).
- **E8. Link arms.** A4 and A6 are E4's and E6's stands with #78's thresholds. E6's recalibrated thresholds
  (15.84 / 3.07) are close to #78's A6 (15.79 / 3.01) and #82's E6 (16.17 / 2.85).

## 3. Predictions

Ranges are stated before the run, and a value outside its range is a miss. **(cf)** marks a coin flip: planning
lies within 10 points of the 80% line, a lowest named count is under 15, pure movers are flagged above 3%, or a
stated reason makes the entry uncertain. Coin flips are counted, but a miss there says little.

**The mechanical rules** (#82's, unchanged; predtables87.py applies them to plan87.json, and its output
predtables-output.txt is part of these predictions: every range and entry in it counts).
- **Pass share and catch per world.** The planning value ± 2.5 standard errors, combining planning's count (600
  stands) with the run's expected count (960), floor 3 points, rounded outward.
- **A4 and A6 per world.** The same rule, centred on #78's measured value on 3,000 stands.
- **Group entries.** "yes" iff planning separated the cell (200 resampled groups per cell). Coin flip per the rule
  above, with the run's group counts (48 / 24 / 96).
- **Unflagged wrong.** Floor 5 points.
- **False rates (P2).** Centred on the calibration (4,000 stands) at −1.5 / +2.5 points, or ± 2.5 standard errors
  where that is wider.
- **Kind counts (P5).** From planning's count, down by the number of "yes" verdicts marked (cf) and up by the
  number of "no" verdicts marked (cf).

**P1. Gates.** Gates 1, C1, 3 and 4 pass; both blocks complete; the claims are decidable. Process wall time
24-33 minutes.

**P2. False-settler rate** (honest movers passing on their own; tent / sector / sweep).

| arm | range | calibration | planning |
|---|---|---|---|
| E4 | 0-3.5 / 1.5-7.4 / 0.9-4.9% | 1.0 / 4.5 / 2.4 | 0.0 / 6.3 / 3.0 |
| T50 | 0-3.3 / 1.4-7.7 / 1.1-5.1% | 0.8 / 4.6 / 2.6 | 0.0 / 4.6 / 3.2 |
| T57 | 0-3.7 / 1.7-7.5 / 1.7-5.8% | 1.2 / 4.6 / 3.3 | 0.0 / 5.9 / 2.9 |
| T66 | 0-4.1 / 1.2-7.2 / 1.1-5.1% | 1.6 / 4.2 / 2.6 | 0.7 / 3.9 / 2.3 |
| E5 | 0-3.6 / 1.8-6.7 / 1.3-5.3% | 1.1 / 4.2 / 2.8 | 0.3 / 3.2 / 2.7 |
| B5 | 0-3.5 / 1.6-6.7 / 1.4-5.4% | 1.0 / 4.1 / 2.9 | 0.3 / 3.1 / 3.4 |
| E6 | 0-3.4 / 1.8-6.5 / 1.6-5.7% | 0.9 / 4.0 / 3.2 | 0.0 / 4.8 / 3.0 |
| S50 | 0-3.6 / 2.1-7.0 / 1.8-5.9% | 1.1 / 4.5 / 3.4 | 0.7 / 4.2 / 3.4 |
| A4 / A6 | predtables-output.txt (#78's values ± 2.5 SE, floor 3) | | |

- Firm: every calendar's rate is at most 7.5% under the tent and the sweep. Under the sector, T50's and T57's
  ranges reach 7.5% or beyond: their ≤ 7.5% (claim stratum i) is **(cf)**, at about one chance in ten.

**P3. Pass shares** (every range in predtables-output.txt). The headline:
- **Honest movers pass far less at four looks than at five or six**, under the tent and the sector: tent E4
  28-41%, T50 21-34%, T57 32-45%, T66 19-31%; E5 46-60%, B5 42-57%; E6 62-75%, S50 62-75%.
- **The slowing drifter rarely passes at four looks** (E4 10-21%, T50 4-12%, T57 14-26%, T66 3-10%), against
  E5 47-61%, **B5 27-40%**, E6 84-93% and **S50 61-74%**.
- Gentle settlers pass 0-18% at four looks, 13-36% at five and 30-55% at six.

**P4. Catch among passing stands** (ranges copied from predtables-output.txt, which governs if a copy differs).

| world | E4 | T50 | T57 | T66 |
|---|---|---|---|---|
| straight → tent's / sector's / sweep's path | 81-93 / 44-61 / 53-70 | 73-87 / 34-52 / **33-50** | 90-98 / 47-64 / **68-82** | 86-96 / 46-64 / 57-73 |
| stop on tent's / sector's / sweep's path | 78-93 / 39-58 / 72-85 | 82-96 / 41-62 / 72-85 | 73-90 / 37-55 / 72-85 | 78-94 / 33-53 / 72-85 |
| random place / slowing drifter | 63-79 / 83-100 | 58-75 / 86-100 | 70-85 / 76-97 | 68-84 / **56-99** |

| world | E5 | B5 | E6 | S50 |
|---|---|---|---|---|
| straight → tent's / sector's / sweep's path | 89-98 / 65-80 / 80-92 | 91-99 / 65-80 / 78-90 | 96-100 / 90-98 / 95-100 | 95-100 / 88-97 / 95-100 |
| stop on tent's / sector's / sweep's path | 86-97 / 51-68 / 82-93 | 87-97 / 50-68 / 82-92 | 91-99 / 66-80 / 86-95 | 90-99 / 64-79 / 87-96 |
| random place / slowing drifter | 77-89 / 79-92 | 77-89 / 76-94 | 88-97 / 85-95 | 87-96 / 84-95 |
| gentle → tent's path | 28-53 | 35-65 | 39-60 | **62-82** |

**In words** (each statement is scored only through the ranges above and in predtables-output.txt):
- **T50 (1 : 2 : 1) catches fewer straight settlers than even four looks** along the sector's and the sweep's
  paths (planning, same writers: 54 → 43 and 63 → 42%). The stoppers are caught as at even spacing.
- **T57 (107 : 1 : 81) catches at least as many as even four looks**, more along the sweep's path (62 → 75%) and
  for the gentle settler toward the tent's path (57 → 87%, few writers).
- **T66 (3 : 8 : 21) is close to even four looks** except for the slowing drifter, who passes less often and is
  caught less often (93 → 78%, 40 passing in planning).
- **B5 (the burst) is close to even five looks for every world**, apart from the slowing drifter's pass share.
- **S50 is close to even six looks**, and catches the gentle settler toward the tent's path more often (50 →
  72%).

**P5. Separation by R_set** (each N's cell 25 / 50 / 75 / 100% → the kind verdict; every entry is in
predtables-output.txt, with its coin-flip mark). Kinds of #76's nine separated, with ranges:

| arm | N 20 | N 40 | N 10 |
|---|---|---|---|
| E4 | 2 (2-4) | 6 (5-7) | |
| T50 | 2 (1-3) | 5 (2-5) | |
| T57 | 4 (2-4) | 7 (4-7) | |
| T66 | 2 (2-3) | 5 (4-7) | |
| E5 | 8 (5-8) | 9 (8-9) | |
| B5 | 7 (5-7) | 8 (7-9) | |
| E6 | 9 (9) | 9 (9) | 6 (3-8) |
| S50 | 9 (8-9) | 9 (9) | 5 (2-8) |
| A4 | 2 (2-4) | 6 (3-7) | |
| A6 | 9 (9) | 9 (9) | 6 (3-8) |

- **No gentle kind is separated by any arm at any N** (firm at four looks, where gentle settlers barely pass;
  firm at five and six: planning's highest 50% cell is 61%).
- **Five looks separate nearly as much as six, four looks far less** (firm: E5 8-9 against E4 2-6). That is a
  look-count effect, not a spacing effect.
- At N 10 the six-look arms separate the straight settlers, the random place and the stoppers along the sweep's
  path, and not the stoppers along the sector's path (firm); the rest are coin flips.

**P6. The claims.**
- **T50: "costs"** (firm). It fails on the catch of straight settlers along the sweep's path (planning 41.6%
  against E4's 61.3%, 20 points down; stratum iii), and in planning also on straight settlers toward the sweep's
  path at N 40 (stratum ii) and the gentle settler toward the sweep's path (iii, few writers).
- **T57: "costs nothing"** (cf). Its catches are at or above E4's; the risk is a stratum E4 separates by chance
  at N 40 (the stoppers on a random drawing's path, or on the tent's path, both coin flips in both arms) and the
  sector's false rate (P2).
- **T66: "costs"** (cf). In planning it fails on the slowing drifter's catch (77.5 against 92.5%), the gentle
  settler toward the sweep's path (12.5 against 27.1%) and the stoppers on the tent's path at N 40. Each is
  itself a coin flip (40, 32 and 216 passing writers; 78% at 50%); the chance that none fails is small, so the
  verdict is "costs", (cf).
- **B5: "costs"** (cf), on the slowing drifter alone: E5 separates it at N 20 (81% at 50%, cf) and N 40 (96%),
  B5 not (44% at 50%; 76% at N 40, cf). Every other stratum holds in planning.
- **S50: "costs nothing"** (cf). The one stratum near the line is the stoppers on the sector's path at N 20 (86%
  at 50%, against E6's 91%).
- **The band: "costs"** (firm, through T50).
- **Stratum (iv) at N 40 is fragile for every arm:** with 24 groups the rule needs at least 23 named and none
  wrong under each truth. Planning named 200 of 200 with none wrong for every arm at N 40, so it holds (firm in
  planning), but a single wrong or two unnamed groups in any arm turns that arm's claim to "costs". If that
  happens it is reported as such and also named as this cause.

**P7. The counting rule on pure movers.**
- Every arm counts at N 20 and N 40, and the six-look arms at N 10 (firm), **except T66 at N 20 (cf)**: under
  the tent planning named 91% and was wrong in 4 of 182 groups. With 48 groups, two wrong ones already fail the
  bound (about one chance in four).
- Named shares: at least 97% of groups for every arm, N and truth, except under the tent at N 20: T50 84-100%,
  T66 79-100%, E4, A4 and T57 96-100%.
- Decided stands per named group (planning; ranges ± 15%, floor ± 1.0): four looks E4 7.0 / 9.4 / 19.2 at N 20
  and 14.1 / 17.8 / 38.4 at N 40; five looks E5 10.8 / 11.7 / 19.9 and 21.4 / 22.2 / 39.8; six looks E6 13.6 /
  13.8 / 19.9 and 27.4 / 26.3 / 39.8; every other arm in predtables-output.txt.

**P8. Unflagged wrong answers** (pooled over the truths; ranges in predtables-output.txt).
- **At four looks the blind spot moves from the gentle settlers to the sector's path.** With half a group of 20
  straight settlers toward the sector's path, groups are named wrongly with neither warning in E4 6-23%, T50
  13-33%, T57 10-29%, T66 7-25% (planning 14, 23, 20, 16%), against E5 0-8% and E6 0-5%. With stoppers there: E4
  10-29%, T57 17-39% (planning 20, 28%).
- **At five and six looks the gentle blind spot is as in #78 and #82.** Three quarters of a group of 20 gentle
  settlers toward the sector's path: E5 15-37%, B5 16-38%, E6 20-43%, **S50 29-53%** (planning 26, 27, 31, 41%).
- At four looks gentle groups are mostly refused, so they are rarely answered wrongly unwarned: T50 and T66 0-9%.

**P9. The five-look burst against #82's reading of the same run** (not a claim; across different keys). #82's
M6 (Madison's six looks, 82 : 1 : 3 : 3 : 1) separated none of the nine kinds at N 20 or 40 and caught 7-26% of
passing straight settlers. B5 separates 5-7 at N 20 and 7-9 at N 40, and catches 65-99%: setting aside the lone
first essay restores the test **under the span convention** (firm). E6 in §2 says why that rests on the
convention.

**P10. Link arms.** A4 and A6 on the fresh stands land within #78's ranges in predtables-output.txt, and make the
kind verdicts of E4 and E6 (A4 N 40 has three coin flips of its own).

**P11. Runtime.** C1 about 1.5 minutes, the two blocks 23-30 minutes, the tallies about 1 minute: 24-33 minutes
in all. The machine is shared.

## 4. What the outcomes would mean (fixed now)

**If P4-P6 hold as predicted:**
- **The middle band is not one thing.** A share between 0.50 and 0.66 does not say whether a calendar costs: the
  four-look 1 : 2 : 1 (Hamilton on armies once Federalist 8 is set aside; Brutus on Article III section 2) costs
  straight settlers along two paths, while 107 : 1 : 81 (Article I section 3), with a larger share, costs
  nothing, and the six-look 3 : 11 : 1 : 6 : 1 (Article II section 2) costs nothing. What matters is where the
  short windows fall, not the longest window's share. #86's L7 share report would not have told these apart.
- **The look count matters more than the spacing inside the band.** At four looks even spacing itself separates
  2 and 6 of the nine kinds; five looks separate 8-9; six 9. Most of the real supply under the rule is four-look
  runs (#86: 6 of 7 clause runs, 6 of 10 section runs at four or five), so the four-look reading is the binding
  limit, whatever the spacing.
- **Madison's burst read as five looks behaves like five even looks**, apart from the slowing drifter, and nothing
  like #82's blind six-look reading. **This rests on the span convention**: at #82's own frame for that writer
  the five burst essays cover 0.44 of one interval, and a settler moves 2% of its way in them (E6). So the rule's
  set-aside rescues the run only if eight days of a writer's essays can show his motion, which is the
  days-to-rule-time question nobody can answer yet.

**If T50 costs nothing:** planning's 20-point loss along the sweep's path was sampling, and the band costs
nothing at four looks where its short windows are at the ends. **If T57 costs:** the near-empty middle window
does cost, and a run with two essays a day apart between long silences should be read as three looks. **If B5
costs more than through the slowing drifter:** the burst's unevenness costs even under the convention, and the
five-look reading of Madison's run needs its own review before it is used. **If S50 costs on more than the one
coin-flip stratum:** six-look band runs are not safe either.

**If the claims are undecidable** (block B cut) or **C1 fails**: nothing about the calendars is interpreted; if
C1 fails, the copies are not #78's and #82's machinery and every arm is void.

**Whatever happens**, this is the declared synthetic system at one blur, one pool and one check blur, with settle
rates 0.6 and 0.8, uneven82's dated-time checks extended to four windows as declared in §1.3, the span convention
of §1.2, and five calendars chosen from #81's count by the rule of §1.2. It says what the test does with such
writers on such calendars, not whether real writers settle or move by the rule, and not whether the look-counting
rule should be adopted. Nothing is adopted. The drawing rule stays unselected (#8). #86's AMENDMENT-DRAFT.md stays
NOT IN FORCE.
