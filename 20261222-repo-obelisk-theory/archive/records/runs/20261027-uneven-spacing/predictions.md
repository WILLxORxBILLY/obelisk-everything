# Predictions: unevenly spaced six-look runs, and groups of 5 and 10 (tracker #82)

```text
tracker: #82   owner: quintus-prime   reviewer: as the issue names (never the owner)
written: 2026-10-27/28 night, BEFORE the run (uneven82.py run). The head commits this file, uneven82.py, brief.md,
  predtables82.py and the pre-run outputs listed below before the run; the run prints HEAD, this file's sha256 and
  the commit that last touched it.
script: uneven82.py, with the thresholds frozen inside it. The run prints the blob it ran.
what was computed before writing this (disclosed; none of it on the run's keys su82, stands 500000-501199):
  - smoke, keys sm82, stands 530000-530023, plus 8 of the control stands (sx78 400000-400175, step 25), with
    patterns E, B, F (see the next item): self-tests, wiring, bit-identity of the copies at even gaps (all held).
    Profile on sm82 530100-530105 (cost per arm).
  - a first calibration with two hand-built patterns from #43 (B, Brutus-shaped 1:2:1:3:1; F, the Federal Farmer
    1:82:3:1:3). It was stopped partway when the head relayed #81's count (below). Its output was not read past
    the preamble and was deleted. Both patterns were then dropped.
  - calibration, keys cu82, stands 510000-513999, honest movers only, patterns E, H, M (calib-output.txt,
    calib82.json): the six thresholds in §1.5.
  - planning, keys pu82, stands 520000-520599, every world and arm, with the frozen thresholds (plan-output.txt,
    plan82.json). Populations by resampling those 600 stands with replacement, 200 batches per cell, one sequence
    per N shared by the arms.
  - edits to uneven82.py: the calibration ran with the thresholds empty; the six threshold lines were then copied
    in by hand and planning ran on that file; since planning, only the docstring's stand-count line changed.
  - predtables82.py applied the §3 rules mechanically to plan82.json and to #78's results78.json
    (predtables-output.txt). No range was tuned by hand.
  - a wiring test of the run path, keys sw82, stands 540000-540079, plus 8 control stands. I looked at the exit
    status and at the gate, stage and claim lines (all gates passed; 86 s).
  - read: #78's predictions.md, RESULTS.md (§1, §4, §6, §8), review.md (F5, recheck), results78.json; #43's
    SCOPE.md §1.2; #81's RESULTS.md §1 and count-output.txt (landed at d9e1f37, relayed by the head before this
    file was written).
nothing below is adopted; all of it is about the declared synthetic system (W-030), not real writers.
```

## 1. The design, frozen (also in uneven82.py's docstring)

### 1.1 Two questions, one job per stand

1. **Spacing.** Do #78's six-look results survive when the six dated looks are spaced the way real runs of
   essays are spaced?
2. **Small groups.** At even spacing, with #78's own arms (A4 and R4 at four looks, A6 at six), what happens in
   groups of 5 and 10 writers, and how often is such a group named at all?

One job per stand builds **every spacing arm on the same writer**: the same start, pace and target depth d*, the
same random place and random drawing, and the same look-by-look blur. Noise is drawn look by look from one key
(pilot64.blurred), so look k carries the same noise draw in every arm. One job also builds every world, so no arm,
kind or look count survives a cut that another does not.

### 1.2 The spacing patterns, and how days become rule time

**Taken from #81's count** (records/runs/20261027-corpus-count/count-output.txt, clause level, rule W1), as the head
directed. There are exactly two clause-level runs of six or more looks:

| arm | run (#81) | dated looks | gaps in days | used |
|---|---|---|---|---|
| **H** | Hamilton (Publius) on the taxing clause (const-p025), 7 looks | Federalist 12 Nov 27, 21 Dec 12, 30 Dec 28 1787, 31 Jan 1, 32 Jan 2, 34 + 35 Jan 5, 36 Jan 8 1788 | 15, 16, 4, 1, 3, 3 | the **first six looks**: **15 : 16 : 4 : 1 : 3** |
| **M** | Madison (Publius) on apportionment (const-p004), 6 looks | Federalist 10 Nov 22 1787, 54 Feb 12, 55 Feb 13, 56 Feb 16, 57 Feb 19, 58 Feb 20 1788 | 82, 1, 3, 3, 1 | **82 : 1 : 3 : 3 : 1** |
| **E** | #78's even spacing (control) | | | 1 : 1 : 1 : 1 : 1 |

- Hamilton's seventh look is dropped because #78 reads a longer run by keeping its first looks. A reading of his
  last six (16 : 4 : 1 : 3 : 3) was not run.
- #81 notes that Madison's run rests on essay numbers whose authorship was once disputed. That bears on whose
  stand it is, not on the shape of its dates. The pattern is used as a shape only.
- **#43's hand examples are not used.** #81 found that Brutus on the judiciary splits across clauses, and that
  the Federal Farmer reaches four looks only at section level. #43's six Federal Farmer dates were its own
  unrecorded reading. The brief's example ratios (1:2:1:3 and 1:12:12:12:12) paraphrased those hand examples,
  and #81's table replaces them, as the head directed.
- Together the two patterns span #81's range at clause level: Hamilton's longest gap is 16 times his shortest,
  Madison's 82 times. #81's median gap is 3 days, and it found no run evenly spaced.

**The mapping (declared).** Window w lasts r_w × DT × pace law units, where r_w = 5 × g_w / Σg, g_w is the gap in
days, and DT × pace (0.25 × the writer's own pace, #64) is #78's even interval. So every pattern's span is #78's
even span of five intervals, and only the **ratios** of the gaps carry over. The reasons:
- **The reader fits each writer's rate.** The timed fit has a free per-writer rate k on v2.1's grid (1/64 to 32).
  That rate absorbs both the writer's pace and any conversion from days to rule time. What the reader learns from
  the dates is how the span is divided between windows, and nothing else.
- **Holding the span fixed removes a confound.** At the same span each writer reaches the same point by his last
  look under every pattern (E7 below), so the arms differ only in where the four middle looks fall. A different
  span would also change how much motion each writer shows.
- **No arm at the span the real days imply.** I cannot defend a days-per-rule-time. Suppose a corpus-wide c (rule
  units per day) were declared. Window w would last c × g_w × (the writer's own speed), and because the reader
  fits the rate, that arm equals the pattern arm with every writer's pace multiplied by c × Σg / (5 × DT). The
  only thing c would set is a new pace prior for that writer, and nothing known fixes it. #64's prior was itself
  declared without days. Hamilton's six looks span 39 days and Madison's 90. A choice such as "one even interval
  is a week" would multiply paces by 1.1 and by 2.6, and that is a statement about how fast real writers move,
  which nobody knows. **Not run.**

Dated times τ_k = r_0 + … + r_{k−1}, in even intervals:
- E: 0, 1, 2, 3, 4, 5;
- H: 0, 1.923, 3.974, 4.487, 4.615, 5.000;
- M: 0, 4.556, 4.611, 4.778, 4.944, 5.000.

### 1.3 What the reader knows: the checks and the fits under dated looks (my declaration)

The reader knows every date, so every fit uses each window's own r_w. At even spacing everything below is #78's
machinery **bit for bit**. Gates C1 and 4b check this on 120 of #78's own stands and on every 20th run stand.
- **Zone, W (keep_window), M (first-to-last displacement), the sign test, k_min.** Unchanged. None of them
  involves time.
- **G1.** The straight constant-speed line is fitted in **dated time** τ, not in look number. A drift at constant
  speed is constant in calendar time. The threshold is unchanged: χ²₉₉(8).
- **G2.** Unchanged in form: best/(6·nw)/sc² < SSE/8.
- **(a) The rule.** Look w+1 is predicted as the rule's place from look w after k × DT × r_w, with one rate k per
  writer on v2.1's grid (copies places_atU, scoreU and places_pathU).
- **(c) The stopped rule.** The same, with the stop placed on each window's own scaled grid (_stop_tableU).
- **(b) The settle**, in dated time: next look = H + q^{r_w}(this − H), with q per even interval. It is fitted by a
  grid of 241 q values and a golden-section refinement, with H by least squares at each q, written as
  a = (1 − q)H so that q = 1 is the constant-speed drift in dated time. At even spacing it **is**
  settler76.settle_fit (dispatched).

### 1.4 Worlds and kinds

As #78, with every settle in dated time:
- **chord_to_Y**: look k = H_Y + (P0 − H_Y) · 0.6^{τ_k}.
- **gentle_to_Y**: the same at 0.8.
- **chord_random**: the same at 0.6 toward the random place.
- **decel**: distance 0.15 (1 − 0.6^{τ}) along (1, 1)/√2 in (axis distance, height). At whole-number τ this is
  #43's decel exactly.
- **route_to_Y**: the rule's motion under Y, held at H_Y once departure reaches d*. It is
  own_target_pilot.route_world unchanged, applied to the mover's dated records. A writer not held within the six
  looks is the mover.
- **route_random**: as #74, #76 and #78.

The H_Y targets (mixed74.target_point) do not depend on spacing.

There are twelve kinds and five fractions (0, 25, 50, 75 and 100%). The spacing arms are read at N 20 and 40, and
the small-group arms at N 5 and 10. Slots are mixed74.slots. At N 5 the fractions give 1, 2, 4 and 5 slots, and
at N 10 they give 2, 5, 8 and 10 (Python's round).

### 1.5 Arms and frozen thresholds

| arm | pattern | looks | τ_b | τ_c | calibration |
|---|---|---|---|---|---|
| **E6** | even | 6 | 16.1709 (sweep's) | 2.8505 (sector's) | cu82, this run |
| **H6** | Hamilton | 6 | 17.8711 (sector's) | 3.5125 (sector's) | cu82, this run |
| **M6** | Madison | 6 | 32.3495 (sector's) | 3.7505 (sector's) | cu82, this run |
| A6 | even | 6 | 15.7864 | 3.0128 | #78's (cx78) |
| A4 | even | 4 | 16.7331 | 4.2072 | #78's (cx78) |
| R4 | even | 4 | 16.7693 | 3.8206 | #76's |

- **Recalibrated per spacing arm**, as #76 and #78 did, on **the same calibration stands** for all three patterns
  (keys cu82, 4,000 stands, honest movers only). Each threshold is at the worst drawing's 2.5% point.
- **Rates on the calibration stands** (union of the two thresholds; tent / sector / sweep):
  - E6 1.0 / 3.9 / 3.3%;
  - H6 0.9 / 4.9 / 2.7%;
  - M6 0.4 / 4.2 / 0.4%.

  #78's A6 thresholds give 1.0 / 3.8 / 3.4% on the same stands, so the two even calibrations agree.
- **Honest movers passing on their own** (tent / sector / sweep, of 4,000):
  - E 2,657 / 2,665 / 3,977;
  - H 2,452 / 2,445 / 3,968;
  - M **853 / 478 / 2,200**.

  M's sector threshold rests on 478 stands.
- The small-group question uses **#78's A4, R4 and A6 unchanged**, as the brief asks. They are the arms whose
  numbers #78 reported, at even spacing and on the same machinery, so no recalibration is needed.
- A6 is also tallied at N 20 and 40 beside E6, to link the fresh keys to #78.

### 1.6 Group rules, verdicts and the frozen claims

- **R_set, R_p, separation per (arm, N, kind, fraction), kind verdict.** #76's and #78's, unchanged. A kind is
  separated at N iff it separates at 50, 75 and 100%. Under each truth, pure movers must be flagged in at most 5%
  of named batches, and the mixture in at least 80% with at least 10 named.
- **The spacing claim, per uneven pattern P ∈ {H, M}, against E6 on the same stands: "P costs nothing at this
  operating point."** It holds iff all four of the following hold, each stratum on its own, with no average:
  - (i) P's false-settler rate (honest movers passing on their own) is at most 7.5% **under each drawing**;
  - (ii) **every** (kind, N), of the twelve kinds at N 20 and N 40, that E6 separates, P6 also separates;
  - (iii) for **each** of the eleven settler worlds (straight, gentle and stop toward each drawing's path, the
    random place, the slowing drifter), P's catch among passing stands is at least E6's minus 10 points;
  - (iv) the counting rule counts under P at N 20 **and** at N 40.

  Otherwise the verdict is "costs", with the failing strata named.
- **Adversarial self-tests (gate 1).** Each of the following must give "costs": perfect straight-settler
  detection with every stopper missed; a 9% false rate under one drawing; a single lost (kind, N); a catch 11
  points lower for one world; the counting rule failing at N 20; a missing false rate. The case "P separates a
  gentle kind that E misses" must give "costs nothing", since a gain is not a cost.
- **Small groups.** "The nine kinds are separated at N" (per arm, N 5 and N 10 separately) needs all nine of
  #76's kinds. The named share is reported per truth, and so are the counting rule and the unflagged wrong
  answers.

### 1.7 What is measured

1. False-settler rates per arm and drawing.
2. Pass shares and catch per world, every arm, with route worlds split by first-held look. Also the **paired
   subset**: stands passing under both E and P.
3. R_set separation per (arm, N, kind, fraction), the kind verdicts, the count of the nine and of the twelve, and
   the spacing claim.
4. The counting rule on pure movers per arm and N: named share, timed error, decided stands per named group, R_p.
5. Unflagged wrong answers (named wrongly, neither warning raised), pooled over the three truths, every cell.
6. Small groups: all of the above at N 5 and 10 for A4, R4 and A6.

### 1.8 Gates, order, budget, stops

- **Gate 1.** six78.selftests() unchanged, plus this file's self-tests (§1.6; the dated-time settle fit; the
  dated-time line; the dated decel; the patterns). They run before dispatch. If one fails: STOP.
- **Gate C1 (the control; the brief's gate).** Stands sx78 400000 + 25j, j = 0..119, are 120 of #78's own run
  stands, spread over both of its blocks. On them, six78.stand_job (the code that produced #78's numbers, which
  its reviewer reproduced bit for bit) and this file's copies run with even gaps must give **identical** worlds,
  six-look stand statistics, Δ_b, Δ_c, pass and first-held look for every world. six78's own gate 4 must also
  hold on those of them it checks. The sample's per-world rates under A6 are printed beside #78's.
  - C1 runs **first**, inside the same budget, with its own cap of 6 minutes from process start.
  - **If C1 fails or is cut, nothing else runs.** It is the shared baseline: every uneven arm is measured with
    the copies that C1 vouches for.
- **Gate 3 (asserted).** On every stand, world and arm: the copied rule fit equals the scored best, and
  S_c ≤ S_a ≤ S_a(v2.1 grid).
- **Gate 4.** six78's own identity check on every 20th stand (inside six78.stand_job), and on the same stands the
  copies with even gaps reproduce E bit for bit. A failure stops the run before any table.
- **Order.**
  1. Calibration and planning, both done before this file. The run never re-fits a threshold.
  2. In the run: gate 1, gate C1, block A (500000-500599), then block B (500600-501199).
  3. The tallies.
- **Stands.** 1,200, giving 60 batches at N 20, 30 at N 40, 120 at N 10 and 240 at N 5. That is fewer than #78's
  3,000, because one stand now costs about 4 CPU-seconds against #78's 1.7. Planning ran at 0.99 s of wall time
  per stand with 4 workers, and the wiring test at 0.83 s.
- **Budget.** One process with at most 4 workers owns the budget. Dispatch stops at 34 minutes from process start,
  and the whole process stops at 40.
- **What a cut does.**
  - A cut in C1: STOP, nothing runs.
  - A cut in block A: INCOMPLETE, and no rate is computed.
  - A cut in block B: block B is dropped whole, and every table uses block A (600 stands).
  - The cap reached in the tallies: INCOMPLETE, and nothing is interpreted.

  Arms cannot be selected by timing: every stand's job builds all of them, and a block is kept or dropped
  whole.

## 2. What follows from the construction (not findings)

- **E1.** E is #78's six-look pipeline, so the E arm on fresh keys is a fresh sample of #78's distributions. E6
  differs from A6 only in its thresholds (16.17 / 2.85 against 15.79 / 3.01).
- **E2.** Every straight, gentle, random-place and slowing world is an exact member of the dated-time settle
  family, so its noise-free S_b is 0. Catch is again the share of passing settlers whose looks no rule path
  imitates within the blur.
- **E3. Where a settle shows.** Share of the way covered by looks 1-5 at 0.6 per even interval:
  - E: 40, 64, 78, 87, 92%;
  - H: 63, 87, 90, 90.5, 92%;
  - M: **90**, 90.5, 91, 92, 92%.

  At 0.8: E 20, 36, 49, 59, 67%; H 35, 59, 63, 64, 67%; M **64**, 64, 66, 67, 67%.

  Under M the arrival happens inside the first window. The other four windows together last 0.44 of one even
  interval and move 2% of the way between them at 0.6 (3% at 0.8), each under 1.5%. Under H it happens in the
  first two windows, and the last three are short.
- **E4. Madison's dates come in two clusters.** One look, then five looks within 0.44 interval. A straight line in
  dated time passes through the lone look and the cluster's centre, so its misfit is only the motion inside the
  cluster. G1 ("reject the constant-speed line") then has little to reject. So under M **most honest movers fail
  the checks** (calibration: 21 / 12 / 55% pass against 66 / 67 / 99% at even spacing). This is a consequence of
  dating plus the declared G1, not of the rule.
- **E5. The same span gives the same last look.** Under every pattern a writer's last look is at τ = 5 and gets
  the same noise draw, and so does his first. So the zone check and M (first-to-last displacement) are the same
  across patterns up to integration rounding, and so is the set of route settlers held within the six looks.
  Pass differences come only from W, G1 and G2, and the route kinds differ only in the look at which they are
  first held.
- **E6. One long window is clock-free.** With a free rate, a single window's timed fit is the clock-free route fit
  (#43, equations alone). Under M one window carries nearly all the motion, so the rule can match nearly any
  arrival in that window, and the short windows add little: both the rule (at the fitted rate) and the settler
  barely move in them. This is why planning shows M's settlers caught only 8-40%. The mechanism is stated, not
  examined further.
- **E7. Small groups.** k_min(5) = k_min(10) = 2 (V.kmin). R_set flags a named group with K decided stands iff
  at least s*(K) are settler-like: s* = 2 at K = 2-3, 3 at K = 4-9, 4 at K = 10-13. At N 5 and 50%, only 2
  slots hold settlers. The counting rule's Clopper-Pearson bound needs at least 23 named groups even with none
  wrong.
- **E8. Same decisions.** A4 and R4 make the same decisions (#78 E5), so their named shares, errors and counting
  are identical. Only settler-likeness differs.

## 3. Predictions

Ranges are stated before the run, and a value outside its range is a miss. **(cf)** marks a coin flip: planning
lies within 10 points of the 80% line, a lowest named count is under 15, or a stated reason makes the entry
uncertain. Coin flips are counted, but a miss there says little.

**The mechanical rules** (predtables82.py; its output predtables-output.txt is part of these predictions, and every
range and entry in it counts).
- **Pass share and catch per world.** The planning value ± 2.5 standard errors, combining planning's count with
  the run's expected count, floor 3 points, rounded outward.
- **A4, R4 and A6 per world.** The same rule, centred on #78's measured value on 3,000 stands.
- **Group entries.** "yes" iff planning separated the cell. Coin flip per the rule above.
- **Unflagged wrong.** Floor 5 points.
- **False rates (P2).** Centred on the calibration (4,000 stands) at −1.5 / +2.5 points, or ± 2.5 standard errors
  where that is wider.

**P1. Gates.** Gates 1, C1, 3 and 4 pass, and both blocks complete.
- C1's 120-stand sample rates lie within the binomial spread of #78's (printed; not scored).
- Process wall time is 18-32 minutes.

**P2. False-settler rate** (passing honest movers; tent / sector / sweep).

| arm | range | calibration | planning |
|---|---|---|---|
| E6 | 0-3.5 / 2.4-6.4 / 1.8-5.8% | 1.0 / 3.9 / 3.3 | 1.0 / 3.5 / 2.7 |
| H6 | 0-3.4 / 3.4-7.4 / 1.2-5.2% | 0.9 / 4.9 / 2.7 | 1.1 / 5.9 / 3.7 |
| M6 | 0-2.9 / 0-9.3 / 0-2.9% | 0.4 / 4.2 / 0.4 | 0.0 / 0.0 / 0.3 |
| A6 / A4 / R4 | the ranges in predtables-output.txt (#78's values ± 2.5 SE, floor 3) | | |

- Firm: E6 and H6 are at most 7.5% under every drawing.
- M6's sector rate rests on about 140 passing stands. Its ≤ 7.5% is a **(cf)**, and it decides nothing: the M
  verdict is set by P6.

**P3. Pass shares** (all ranges in predtables-output.txt). The headline:
- Honest movers, tent / sector / sweep: E6 59-72 / 61-74 / 96-100%; H6 52-65 / 55-68 / 96-100%; M6
  **13-24 / 6-14 / 47-61%**.
- Under M the gentle settler and the slowing drifter almost never pass: 0-4% each.
- Under H the slowing drifter passes 63-76% against E's 84-93%.

**P4. Catch among passing stands** (ranges in predtables-output.txt; planning in brackets).

| world | E6 | H6 | M6 |
|---|---|---|---|
| straight → tent's / sector's / sweep's path | 95-100 / 91-99 / 95-100 (98.7 / 95.1 / 98.5) | 97-100 / 92-99 / 96-100 | **15-40 / 2-22 / 0-15** |
| gentle → tent's / sector's / sweep's path | 41-61 / 11-27 / 9-24 | 66-85 / 15-34 / 15-34 | (almost none pass) |
| stop on tent's / sector's / sweep's path | 89-98 / 60-75 / 88-96 | 89-98 / 61-76 / 86-95 | **26-54 / 5-27 / 2-13** |
| straight → random place / slowing drifter | 89-97 / 86-95 | 91-98 / 90-98 | 12-60 / — |

**In words:**
- **Hamilton's spacing changes nothing that matters for catching settlers.** Every world is within a few points
  of even spacing. The gentle settler is caught more often under H (planning 51 → 76% along the tent's path,
  16-19 → 24% along the others), because his arrival falls in the long first windows.
- **Madison's spacing makes the test nearly blind.** Fewer than one in four passing straight settlers is caught
  along any path, and stoppers are caught 7-40%.
- The paired subset (passing under both E and P) shows the same, both ways. Under H it is within 3 points for
  every non-gentle world. Under M it is 8-40% against 90-100% under E on the same writers.

**P5. Separation by R_set** (each N cell is 25 / 50 / 75 / 100% → the kind verdict; all entries are in
predtables-output.txt).
- **E6 and A6: 8 of #76's nine kinds at N 20 and all 9 at N 40.** That is #78 again. The one left at N 20 is the
  stopper on the sector's path, decided at 50% (planning 76%, **cf**). The gentle kinds are not separated at
  either N. Gentle toward the tent's path is "no" through its 50% cell even where its 75% or 100% cell is a
  **cf**.
- **H6: the same as E6, kind for kind.** 8 of 9 at N 20 (the stopper on the sector's path, planning 74%, **cf**)
  and 9 of 9 at N 40, with no gentle kind separated. Gentle toward the tent's path at N 40 is decided at 50%
  (planning 71%, **cf**).
- **M6: none of the twelve kinds at either N** (firm). Planning's highest 100% cell is 56% (stop on the tent's
  path, N 40), and every 50% cell is at most 4%. Several M cells have fewer than 15 named groups (**cf** as
  entries; the verdict is firm).

**P6. The spacing claim.**
- **H: "costs nothing" (cf).** Two ways it could fail:
  - The stopper on the sector's path at N 20 and 50%: if E6 separates it and H6 does not, that is a lost
    stratum. Both sit at 74-76% in planning, so either can land on either side of 80. They share their writers'
    starts and noise, so the outcomes are correlated, not independent.
  - H's sector false rate, planning 5.9% against the 7.5% bound.
- **M: "costs" (firm).** It fails (ii) on 17 strata, (iii) on 10 worlds and (iv) at both N in planning. One
  stratum alone would decide it.

**P7. The counting rule on pure movers.**
- E6, H6 and A6 count at N 20 and N 40 (firm). Named at least 97% of groups, wrong at most 1 per truth.
- **M6 does not count at N 20** (firm: under the sector only 14-49% of groups are named; planning 31.5%).
  **M6 at N 40: does not count (cf)**: the sector's named share is 59-99% (planning 79%, right at the 80% line).
- Decided stands per named group (planning):
  - E6: 13.5 / 13.5 / 19.9 at N 20, and 26.1 / 27.0 / 39.7 at N 40;
  - H6: 12.2 / 12.3 / 19.9, and 23.5 / 24.5 / 39.7;
  - M6: 4.4 / 3.5 / 10.6, and 7.8 / 4.6 / 21.5.

  Ranges: planning ± 15%, floor ± 1.0 stand.

**P8. Unflagged wrong answers** (pooled over the truths; ranges in predtables-output.txt).
- **Under H the gentle blind spot is at least as large as under E.**
  - At N 20 and three quarters gentle toward the sector's path: E6 26-47%, H6 32-54% of groups (planning 36 and
    43%).
  - Toward the sweep's path: E6 11-29%, H6 19-40%.
- **Under M a different blind spot opens.**
  - Half a group of 20 straight settlers toward the sector's path: answered wrongly with neither warning in
    **31-53%** of groups (planning 42%), against E6's 0-5%.
  - Stoppers there: 23-44% against 0-11%.
  - The gentle groups are mostly not named under M (0-6% unflagged wrong), because gentle settlers do not pass.

**P9. Small groups, the named share** (pure movers; tent / sector / sweep).

| arm, N | range (planning) |
|---|---|
| A6, N 5 | 88-100 / 94-100 / 97-100 (94 / 98 / 100) |
| A6, N 10 | 97-100 each |
| A4 = R4, N 5 | **33-57 / 57-81** / 97-100 (45 / 69 / 100) |
| A4 = R4, N 10 | 74-96 / 92-100 / 97-100 (85 / 97 / 100) |

- **At four looks a group of five under the tent is named less than three times in five. At six looks it is
  named nineteen times in twenty.**
- Decided writers per named group: A6, N 5: 3.4 / 3.4 / 5.0; N 10: 6.6 / 7.0 / 9.9. A4, N 5: 2.4 / 2.6 / 4.9;
  N 10: 3.5 / 4.3 / 9.7. Ranges as P7.

**P10. Small groups, the counting rule.**
- **A6 counts at N 5 and at N 10** (firm at N 10. At N 5 it is firm on naming; the tent's wrong share was 3 of
  188 in planning, and 5% is the bound).
- **A4 and R4 do not count at N 5** (firm: the tent is named at most 57%). **They do not count at N 10 (cf)**:
  the tent was named 85% in planning but wrong in 13 of 170 groups, which is 7.6% against the 5% bound.

**P11. Small groups, separation.**
- **N 5: no kind is separated by any arm** (firm). Every 50% cell is at most 6% flagged in planning: with 2 of 5
  slots, R_set needs both settlers decided and caught and almost nothing else decided (E7).
- **N 10, A6: 6 of the nine.** The straight settlers toward each path, the stopper on the sweep's path, the
  random place and the slowing drifter are separated; chord_to_sector is a **cf** (planning 86% at 50%). The
  stoppers on the tent's and the sector's paths are not separated (planning 68 and 52% at 50%), and neither is
  the stopper on a random drawing's path (74%, **cf**). No gentle kind is separated.
- **N 10, A4 and R4: none of the nine** (firm on the count: every kind fails at 50%, planning at most 65%).
- "The nine kinds are separated" holds for **no** small-group arm at either N (firm).
- **Unflagged wrong at small N** (ranges in predtables-output.txt).
  - A6 at N 10, three quarters gentle toward the sector's path: 32-49% of groups, about as at N 20.
  - A4 at N 10, half a group straight settlers toward the sector's path: 22-38%, against A6's 0-7%.

**P12. Runtime.** C1 takes about 2 minutes, the two blocks 17-28 minutes, the tallies about 1 minute: 18-32
minutes in all. The machine is shared.

## 4. What the outcomes would mean (fixed now)

**If P4-P7 hold as predicted:**
- **Hamilton-shaped dates (a run of weekly-to-fortnightly essays, then a burst of one-to-four-day gaps) cost the
  settler test nothing at this operating point.** #78's results carry over: eight of the nine kinds separated in
  groups of 20, all nine in groups of 40, and the gentle blind spot as before or a little larger.
- **Madison-shaped dates (one early essay, then five essays within a week, twelve weeks later) make the
  six-look reading nearly useless.**
  - Most honest writers fail the motion checks (E4).
  - The settlers who pass are mostly not caught (E6).
  - No kind is separated, the counting rule fails, and groups with straight settlers answer wrongly without a
    warning.

  For such a run, "six looks" is in effect two looks: one before the gap and one cluster after it.
- **What a real test would do differently.** It would have to treat a run's spacing as part of its look count,
  for example by counting looks only where the windows are comparable, or by setting runs with one dominant gap
  aside. Which rule to use is not decided here.

**If H "costs" only through the stopper on the sector's path at N 20 (the coin flip):** the cost is the same
near-miss #78 had at even spacing, landing on the other side of the line. It is not a cost of spacing, and the
paired catch numbers will show this. It still counts as "costs", as frozen.

**If M does not collapse** (catch near E's, or kinds separated): the E4 and E6 reasoning is wrong for these
stands, and #82's mapping needs review before anything about Madison-shaped runs is said.

**If C1 fails:** the copies are not #78's machinery at even gaps, and nothing about the uneven arms is
interpreted.

**Small groups:**
- **If P9-P11 hold:** groups of five tell nothing about settlers at either look count. Groups of ten at six looks
  separate the straight settlers, the random places, the slowing drifters and the stoppers along the third
  drawing's path, but not the stoppers along the other two. At four looks they separate none.
- At six looks, five writers are enough to count (name the drawing, rarely wrongly) but not to warn. At four
  looks, five are not even enough to count.

**Whatever happens**, this is the declared synthetic system at one blur, one pool and one check blur, with settle
rates 0.6 and 0.8, this run's dated-time extension of the checks and fits, and two spacing shapes taken from
#81's count. It says what the test does with such writers, not whether real writers settle or move by the rule.
The settle kinds, rates, targets and drift are declarations. Nothing is adopted. The drawing rule stays
unselected (#8).
