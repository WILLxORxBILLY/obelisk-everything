# Review: evidence per drawing (tracker #67)

```text
tracker: #67    reviewer: starscream    owner: alpha-trion (second instance; synthesis only)
reviewed: commit c27c2f7 (EVIDENCE.md, brief.md; the working tree matches the commit for this folder)
date: 2026-10-27
verdict: PASS WITH CHANGES (7 findings: 3 medium, 4 low). No finding needs new computation; all are
         wording, scoping or citation fixes inside EVIDENCE.md.
```

## What I reproduced

- **Region sizes (§1).** I ran `obelisk.regions.gap_one_cell` from this worktree's `package/src` (version
  metadata stubbed; `regions.py` resolved to the worktree) on the near-apex cell (0.25, 0, 0.875),
  distance 0.2795: tent 0.02854, sector 0.00119, sweep 0.07535. These match 0.029 / 0.0012 / 0.075.
- **Pace and landing (T-B1, T-B2, S-B1, S-B3, W-B1).** `pull_size` at (0.15, 0.9) gives 0.3746 / 0.0069 /
  1.0347 (ratios 54.3, 150.0 and 2.76); at (0.35, 0.7) the ratios are 9.2 and 20.4. `one_cell_landing`
  from (0.8, 0.8) gives times 1.326 / 4.971 / 0.671; from (1.5, 0.9) heights 0.124 / 0.353 / 0.001; from
  (1.0, 0.9) heights 0.403 / 0.552 / 0.348. All match. The 4.971 against the record's 4.970 is a rounding
  difference.
- **#29 numbers** against `report.md` (confusion matrices, n = 1) and RESULTS.md:
  - two-way timed: 0.000 / 2.12 / 21.7 / 40.7 (tent–sector); 0.062 / 0.75 / 7.2 (tent–sweep);
    0.05 / 4.3 (sector–sweep);
  - route: 1.8 / 11.6 / 32.8, 4.1 / 17.9 / 36.1 and 0.9 / 5.4 / 18.7;
  - landing: 9.0 / 17.0 / 30.9 and 2.2 / 4.1 / 10.5;
  - clock_dep: tent→sweep 2,046 of 4,800, and sweep 4,800 of 4,800;
  - null control: 0 / 231 / 230;
  - five-window figures: 0.42 and 5.6.

  All exact.
- **Other records:**
  - #49: 0.0 / 5.2 / 0.1, tent 57 / 19 / 0, 63%;
  - #52: 3.0% and 31%, 247/155/198, 38.5%, 113/282/205, 64.0%;
  - #55: 318/351, 329/351, 210 of 281, 33 of 33, the off-route probe;
  - #56: 0.033 / 0.002 / 0.021, the threshold angles, 11 / 3 / 1 and 14 of 15, 0.194;
  - #30: 3,315 steps, 24.5 / 20.3 / 25.6;
  - #31: +0.045, +0.0021, 0.056, 5.38 at t = 396;
  - #43 SCOPE §3.2: 8.3%, about 20% per-cell one window;
  - #54: 4,000 pairs, 0.061, 0.184.

  All traced. The exceptions are F3 and F7 below.
- **Lean.** Every Lean name cited on the three pages and in §5 exists at c27c2f7 (30 names checked by
  `git grep` on the declaration line). The statements say what the rows say. Points of note:
  - `shadowOf_neverRaises_pull` and the `_cell`/`_cellS` forms cover finite configurations.
  - The `Sec_pull_raises` witness is (3/4, 0, 1/2) → (7/8, 0, 1/4) beside (0.825, 0, 1/2).
  - `shadowOf_subset_Sec_iff` holds for slab cells with the condition 2 ≤ dist².
  - `tentForm_deriv` and `sweepForm_deriv` are about the formulas only.
  - `sector_gap_towardA` holds within distance 1.

  I ran `lake build`, then `lake build Obelisk.NeverRaisesInstances Obelisk.CellAdmissibility`, because
  `Obelisk.lean` does not import those two modules. Both builds succeeded. Axiom reports:
  NeverRaisesInstances 114, CellAdmissibility 70, WeekFacts 62, CellRules 155 and Heredity 36
  declarations, every one `[propext, Classical.choice, Quot.sound]`.
- **"Not in Lean", confirmed.** No committed Lean file states the pair result ("two cells never push
  apart"). The untracked `Wedges.lean` (#66) is about azimuth wedges, not pairs. The tent's linearity, the
  sector's eightfold beyond distance 1 and the sweep's doubling factor are not in Lean. The lean formulas
  are in Lean as formulas only. So F-2 and F-3 are true.
- **Rulings.**
  - W-030's scope is quoted word for word (string match against `theory/APPROVALS.jsonl`).
  - W-031's verbatim matches. Its scope is paraphrased faithfully as "its recorded reading", not
    presented as a quotation.
  - The W-032 to W-035 verbatims match.
  - The S54 wording matches.
- **Flags.**
  - **F-1 is true.** CURRENT-POSITION line 271, RULES §E3 (line 139) and W-028's scope all list "shadow,
    sector, Minkowski, fin". No approval drops the fin. #52 item 6 is quoted correctly, and the queue item
    with the head's pick exists in QUESTIONS.md.
  - **F-2 is true.** #30's title says "[proved]", and QUESTIONS §3 and §7 say "The research proved".
  - **F-4 is true.**
  - **F-5 is true.** W-035's recorded reason is quoted exactly. The real-motion SCOPE §3.2 says the same:
    the per-cell-rate figure for one window is 20.5%, against 20.9% for the route on the same draws.
  - **F-6 is true.**
  - **F-7.** I agree: no definition on the pages is supplied by the application.
- **Nothing adopted or ranked.** The activation standing fact is repeated in §0. The closing table ranks
  pairs by how hard they are to tell apart, not the drawings themselves.

## Findings, by severity

**F1 (medium): the closing table's real-text column asks for what §6 says real text cannot give.**
§6 states two limits, from the real-motion SCOPE §3.2 and §3.4:
- with each writer's pace unknown, one window carries only the route, and speed helps only through how
  pace *changes* from two windows on;
- landing heights are not available on real text.

The right-hand column of §7 nonetheless asks the reader to watch three things:
- "under the tent it moves several times faster" (absolute pace across writers);
- "(it lands higher)";
- "an abstract stand near the text that creeps against one that drops fast" (absolute pace again).

The third column also leads each pair with the known-clock figure in bold (2.1%, 0.05%). Its header
discloses "known clock unless stated". Even so, the real-text-relevant pairwise figures are the route-only
ones (11.6%, 17.9%, 5.4% at 0.01). The per-writer-pace figure exists only as a three-way error (8.3%, against
9.9% for the route), and it is not pair-specific.

Change:
- restate the right-hand column in terms of direction (the ratio of downward to inward travel) and the
  change of pace between windows;
- drop or rephrase "lands higher";
- in the third column, mark the bold known-clock figures as not available on real text, or lead with the
  route-only figure.

**F2 (medium): the plain-words parts use labels Will did not make up, and §0 says they do not.**
- The brief asked for "the drawing that hangs copies of the cone below each cell" and "the drawing that
  keeps each cell within its own distance from the top point". After §1, the plain paragraphs and the
  right-hand column use coined short forms: "the own-distance drawing", "own distance", "the cone-hanging
  drawing", "cone-hanging". Page one's opening uses "the own-distance drawing's region" before any page
  has introduced it.
- Protocol terms also appear:
  - "when the clock is used", "the timed and route-only answers", "The route-only answer" (pages 1 and 3,
    §7 column);
  - "seen over at least two windows" (§7);
  - "tent truths", "pooled", "the scoring rule used so far" (page 1);
  - "the speed choice".

Change: use the long forms, or a form anchored to Will's words, in the parts marked plain. Replace "window",
"clock", "timed" and "route-only" with what they mean, for example "with the time between looks known",
"from which way it goes alone" and "between two dated pieces". Then make §0's sentence true.

**F3 (medium): the own-target namings are stated more generally than the record shows.**
- **The settler.** T-C2 and page one's plain paragraph read: "named the tent by his route but the
  cone-hanging drawing by his timing; so if the tent is right, the timed and route-only answers are
  expected to disagree for writers who stop short". The supporting figure (329 of 351) is the quick settler
  (`own_chord`, factor 0.6). For the gentle settler (`own_chord_08`, factor 0.8) on the tent's route, the
  per-cell-rate arm names the tent: 90 / 7 / 65 cells, batches 7 / 0 / 1. Timing and route then agree on
  the tent (#55 §4.3). #55 itself says the timed answer is "the drawing whose slowing best matches the way
  he slows". The disagreement therefore holds for quick settlers and for the rule-then-stop shape
  (`own_route`, 8 of 8). It does not hold for every writer who stops short.
- **S-C3** mixes two shapes. "346–348 of 353": own_route has 354 decided cells (6 / 346 / 2). "353 of 353"
  is `own_chord` only; `own_route` gives 350 of 354.

Change: name the settling speed in T-C2 and page one, and correct the S-C3 counts.

**F4 (low): page three's neighbour account (adversarial case) is one-sided, and pages one and two omit the
selection caveat.** I tried to write the opposite case for the sweep from the same records. On the sweep's
favourable side the page omits little: it already has both "never" properties in Lean, convexity, the
DEA analogue, and the fact that neighbour shifts settle below 0.003 from 120°. One small favourable omission
is #49's pooled figure: sweep truths are missed 0 of 300 at blur 0.1. The unfavourable side of #56 is
missing:
- the largest observed shifts at close range are the sweep's: 0.194 at 15° against the tent's 0.109 and
  the sector's 0.103; 0.081 at one 45° point; the reviewer's 0.0574 at 45° against the tent's 0.047;
- the screen *under*estimates the sweep where it was not tested: 6.3 times at 15° with neither cell
  covered;
- covered neighbours move a sweep cell by up to 0.057, against 0.024 for the sector and 0.009 for the
  tent.

W-B4's "the screen overestimates it 2 to 70 times" holds only in the runs selected, as #56 §3.3 says: "an
upper bound only where it was tested and held: 60 to 120 degrees, with neither cell covered". Pages one and
two say "at most of the points where all three were compared" and "at nearly every point compared". They do
not tell Will that those 15 points were picked by a screen that misranks the sweep. F-6 tells agents only.

Change: add the close-range worst cases and the underestimation to page three and W-B4. Add "at the handful
of points picked for comparison" to the plain sentences on pages one and two.

**F5 (low): "the hardest pair with the clock" needs its blur range.** It holds for tent/own distance at
0.01 to 0.1. At 0.003, tent/cone-hanging is the only pair with any timed error (0.062% against 0.000%),
and #29 §7.2 records that "tent–sweep [carries most] at σ = 0.003". Page three's "Against the tent it is easy
with the clock" has the same gap. Add the blur.

**F6 (low): the §5 heredity row needs a qualifier.** The row puts "the package's dropping of covered cells
draws the same region" under "proved in Lean". Lean proves this for an *encoding* of the package's selection
(`droppedAt`, `keptCells`), with exact membership. The claim map says the package's tolerances, snapping and
quadrature are not covered. Add that qualifier.

**F7 (low): two citations are ambiguous.**
- "SCOPE" names two different files: `20261024-identifiability-scope/SCOPE.md` (§2.1(b), (d)) and
  `20261027-real-motion-scope/SCOPE.md` (§1.1, §3.2, §3.4). Both appear in the same "Sources for the
  right-hand column" sentence, and F-5 cites only "SCOPE §3.2".
- §5's "40° ends 24.5° / 20.3° / 25.6° apart" follows #30's sector / tent / sweep order. Every other
  triple in the document is in tent / own-distance / cone-hanging order. Label the triple.

## What I did not check

- **The tracker.** I have no tracker access in this session. I took `tracker #67` from the brief.
- **Simulation reruns.** I did not rerun #29's jobs, #49's or #55's runs, #56's FULL runs, #54's
  convexity check, or #52's probes. I checked their numbers against the committed records and their reviews
  only. #29's 616 report cells were recounted in that run's own review.
- **Prose proofs.** I did not check the derivations behind the closed forms (#17 F2/F5, #31 T1/T2/T4) or
  #30's layer-cake proof. Their statuses are taken from their records.
- **Other records.** I did not check #36/#38 beyond the items cited, CL-166's content, or the item 2/4/7
  wording of #52 beyond the quoted sentences.
- **Package tests.** I did not run `python -m pytest package/tests`; this deliverable changes no code.
- **Lean default target.** `lake build`'s default target (`Obelisk.lean`) does not include
  NeverRaisesInstances, CellAdmissibility, WeekFacts or Heredity. I built the two modules named above
  explicitly. This affects how anyone reproduces "proved in Lean"; it is not a finding against #67.

tracker #67

## Recheck (wording only), commit 6fe79b5

Scope: the errata for F1–F7 in EVIDENCE.md, applied by the owner and committed by the head at 6fe79b5. I
checked wording and traced the new figures only. I ran nothing new.

**Each finding as worded:**

- **F1: closed.**
  - §6 now lists what real text can and cannot show. The right-hand column of §7 asks only for:
    - route shape (how much more concrete a stand becomes for each step closer to the text);
    - change of pace;
    - the disagreement symptom;
    - counts added up over many stands;
    - the rounding, step-size and speed-choice warning signs.
  - "Moves several times faster", "lands higher" and "creeps" are gone from the column.
  - Route-only figures lead each row. The known-clock and landing-only figures are labelled "not
    available on real text".
  - The note under the table says the route-shape ordering is inferred from the computed landing heights.
    That is an honest label.
  - **The owner's "how pace changes from three dated looks on" is acceptable.** It is what §6 item 3 and
    the real-motion SCOPE §3.2 say: "Speed starts to help only from two windows on, through how the
    cell's pace changes", and two windows are three looks. See R4 for the figure attached to it.
- **F2: closed.**
  - I scanned the plain-words parts (§1, the nine paragraphs under "In plain words", and the §7 right-hand
    column) for these terms: own-distance, cone-hanging, window, clock, route, timed, pooled, sweep,
    sector, truth, arm, P0. None remains. The only matches for "own distance" are inside the long form.
  - What remains is plain English: "blur" (the word Will was asked in), "a quick screen" (explained where
    used), "stand" and "a reader who rounds to tenths". §0's sentence now matches the text.
- **F3: closed.** I traced all three settling cases to #55 RESULTS §4.3 (blur 0.01, five windows, ×1.0):
  - Quick settler (`own_chord`), tent target: route 318 / 6 / 27 [8/0/0]; timed 0 / 22 / 329 of 351
    [0/0/8]. The two disagree.
  - Gentle settler (`own_chord_08`), tent target: route 155 / 3 / 4 of 162 [8/0/0]; timed 90 / 7 / 65
    [7/0/1]. Both name the tent: 7 of 8 batches by the dates, 8 of 8 by the path alone.
  - Stopped rule motion (`own_route`), tent target: timed [0/0/8]. By stand: 210 of 281 cells for stands
    that stop, and 33 of 33 named the tent for the 13 that never stop.
  - S-C3 matches the record: own_chord 5 / 348 / 0 and 0 / 353 / 0 of 353; own_chord_08 2 / 175 / 0 and
    0 / 177 / 0; own_route 6 / 346 / 2 and 0 / 350 / 4 of 354. Every batch reads [0/8/0].
  - See R2 and R3 for two leftovers.
- **F4: closed.** The cone-hanging page's close-neighbour figures trace to #56:
  - At 15°, 0.109 / 0.103 / 0.194 tent / sector / sweep (`analyse_output.txt` line 11, conversion 0.25:
    0.1087 / 0.1030 / 0.1935; the tent's case is a covered cell).
  - At 45°: the reviewer's 0.0574 against the tent's 0.047 (RESULTS §1, F3, step 0.10), and the
    comparison point 0.046 / 0.044 / 0.081 (§3.4 table, conversion 0.25).
  - Covered neighbours 0.009 / 0.024 / 0.057, and the underestimate of up to 6.3× at 15° (tent 1.5×):
    RESULTS §3.3 (F1 there).
  - The page now compares like with like (15° with 15°, 45° with 45°). That is correct, and better than
    pairing 0.194 at 15° with 0.047 at 45°.
  - "Two to 70 times, only where tested (60–120°, neither cell covered)" matches §3.3.
  - The favourable pooled figure (0 of 300 missed) is added and traces to #49 §3.5.
  - Pages one and two now carry the screen caveat in plain words.
- **F5: closed in the tables.** T-C1, S-C1, W-C1 and §7 now read "from 0.01 up". They also give 0.062% at
  0.003 (tent→sweep 2 and sweep→tent 4 of 4,800 each, with tent–sector and sector–sweep at 0.000%: #29
  report.md). See R1 for the plain-words sentence.
- **F6: closed.** §5's heredity row now names the encoding (`droppedAt`, `keptCells`), exact membership,
  and the uncovered tolerances, snapping, search and quadrature.
- **F7: closed.**
  - Every scope citation is now "ident SCOPE" or "real-motion SCOPE". No bare "SCOPE" remains.
  - "Real-motion SCOPE §3.3" for the conversion bullet is the right section: line 247 says it, pointing
    to §2.3.
  - The meeting-angle triple is now 20.3° / 24.5° / 25.6° in tent / own distance / cone-hanging order.
    #30 S6 has sector 24.5, tent 20.3 and sweep 25.6, so the reorder is correct, and #30's own order is
    noted.

**New wording findings from the errata (all low; no recheck needed after they are applied):**

- **R1.** Page three's plain paragraph says "at the finest blur tried (three thousandths of the cone's
  height) this is the only pair the test ever confused". #29 also tried 0.001, where every timed error is
  0.000%. Say "at three thousandths of the cone's height".
- **R2.** §7's "Settling writers" bullet says "The timed and route-only answers disagree only for abrupt
  stops on the tent's route". That is true for targets placed on a drawing's route. It is false in general:
  in the reviewer's off-route probe (T-C3, #55 §1), every batch was named the tent by route and the sector
  by timing. Scope the sentence to on-route targets, or add the off-route case.
- **R3.** §10's F3 row says S-C3 gives "each shape's counts with its own denominator (353, 353 and 354)".
  The three numbers are not per shape. They are the quick settler's route and timed totals (353, 353) and
  the stopped motion's (354). The gentle settler's total is 177, which S-C3 does not print. Add "of 177"
  to the gentle settler's counts in S-C3 and correct the §10 row. The S-C3 counts themselves are right.
- **R4.** Two remarks on the real-text column:
  - In the tent / own-distance cell, "With three or more dated looks ... this adds little (about eight
    wrong in a hundred instead of ten)" attaches a figure measured with six looks (five windows: 8.3%
    against 9.9%) to "three or more". With three looks the per-writer figure was not measured. Say "with
    six dated looks" for the figure.
  - In the own-distance / cone-hanging cell, "drops fast toward the concrete" can be read as speed, which
    §6 excludes. "Drops steeply" says the route-shape thing intended.

Recheck verdict: F1–F7 are closed as worded. The four findings above are small wording corrections the
owner can close without a further recheck.

tracker #67

REVIEW: pass with changes (4 findings)

