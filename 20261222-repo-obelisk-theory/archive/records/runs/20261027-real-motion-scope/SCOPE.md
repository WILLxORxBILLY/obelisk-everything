# Scope: the first test on real motion (tracker #43)

```text
tracker: #43   owner: quintus-prime   reviewer: starscream (to be named by the lead; never the owner)
worktree: .claude/worktrees/obelisk-head-handover-a8d468, base HEAD 0ddb202; nothing committed by the owner
status: a SCOPE, not a frozen protocol. Nothing is adopted. The drawing rule stays unselected (tracker #8).
  Version 2 (2026-10-27): starscream's review (F1-F10) applied, committed by the lead at 45138ca.
  Version 3 (2026-10-27): the recheck (R1-R3) applied, committed by the lead at 8289f61.
  Version 4 (2026-10-27): the final recheck (S1-S3) applied with pilot v4, committed by the lead at
  c1eb638; the last recheck's two wording findings (T1, T2) applied by the head; see "Errata
  applied". Four pilots were run:
    - timescale_check.py (v1, committed at 6de17b7);
    - timescale_check_v2.py (v2, with predictions-v2.md, committed at 45138ca);
    - timescale_check_v4.py (v4; predictions-v4.md and the script committed by the lead at ba26345 before the run; output at c1eb638);
    - timescale_check_v3.py (v3; predictions-v3.md and the script committed by the lead at 2fedc47
      BEFORE the run).
  No reader was called and nothing was spent.
inputs: theory/APPROVALS.jsonl W-030..W-035; records/runs/20261024-identifiability-scope/SCOPE.md;
  records/runs/20261024-ident-protocol/PROTOCOL.md (v4 governs; v5 prepared, not in force);
  records/runs/20261025-ident-test-v4/RESULTS.md and report.json; records/runs/20261022-ratification-reader/
  PROTOCOL.md v3.4 (not frozen; D1-D7 open), especially §3, §4, §11 D5, §13; Founding Reader tools,
  source version founding-source-1.4a74854da765, for the dates in §1.
```

Three layers are kept apart throughout. **Ruled** marks what Will decided, quoted from `theory/APPROVALS.jsonl`. **Found** marks what research measured or derived, with its record. **Proposed** marks this scope's own suggestions, which bind nothing until the lead takes them to Will or into a protocol.

## 0. What Will has ruled, verbatim, and what each ruling does and does not settle

- **W-030** (2026-10-24), "okay agreed", to adopting "each cell moves to shrink its drawn region fastest" as our own declared rule for test worlds. Its recorded scope: "Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems". A test on real motion therefore applies a rule that we declared and that nobody has shown real writers to follow. Every answer it gives is conditional on that rule.
- **W-031** (2026-10-26): "Keep the tent as the working default; let a test on real motion decide the drawing." The recorded reading: the drawing stays unselected, the tent is the default for testing only, and the test "requires a route from real text to positions (the ratification-reader protocol, tracker #5) before any such test can be designed". That reader protocol is still a draft (v3.4), with Will's questions D1–D7 unanswered.
- **W-032** (2026-10-26), "Ok", to the head's wording "positions known to a hundredth of the cone's height; three hundredths only with five looks in a row." This is a bar on **blur in positions**, not on error rates. The scope reads it as a precondition that must be met before the answer counts, and §2 says how it can be checked. Two points are left open by the wording: whether "known to a hundredth" means the best estimate or a confident upper bound, and whether "five looks" counts dated essays or the steps between them (§2.5, §7).
- **W-033** (2026-10-27), "go", to "let it use speed, but report the route-only answer beside it every time, so we always see how much rests on our speed choice." Speed may be used. The route-only answer is reported beside it every time.
- **W-034** (2026-10-27), "we can determine later", on whether a cell's activation sets its speed. Deferred. Activation stays out of the motion, as W-030 recorded.
- **W-035** (2026-10-27), "ok", to "lone cells only for the first real-motion test, since one cell already decides the drawing at a hundredth of blur, and pairs come afterwards as their own test with their own budget."

Not ruled, and needed: what one moving thing is in real text (the reader protocol's D5 is still open); which date is the clock; how calendar days convert to the rule's own time; how reader numbers become distances on the cone. §7 puts each of these to Will in plain words.

## 1. What "real motion" is in the ratification corpus

### 1.1 The motion reading of D5 (proposed form)

The reader protocol places each paragraph once, at its own date, as its own cell (its §3; D5's default). Its D5 names the alternative that "a later study of motion would need": "to treat one writer's stand on one subject as a single cell and his successive dated essays as looks at that same cell at different times." Made concrete:

- **Cell** = (writer, subject). The writer is the name the Founding Reader attributes the piece to: a pen name where authorship is uncertain (Brutus, the Federal Farmer), or the edition's credited author where one pen name covers several people (Publius: Hamilton, Madison or Jay, per the edition's note). The subject is one of the reader protocol's five topics (its §3; the keyword rule decides membership), or something narrower if Will chooses (§7, question 2).
- **Look** = one dated piece by that writer that contains at least one paragraph on that subject. Its place is the combination of the reader's placements of those paragraphs. *Proposed:* the mean of each coordinate over the m paragraphs, with m recorded and the median reported beside it (§2.4).
- **Clock** = the piece's date as the source gives it. Two pieces of one cell with the same date are one look, not a window of zero length (proposed).
- **Window** = two consecutive looks of one cell, which is the unit the identifiability run scored.

**What the declared rule says a lone cell does, translated through the reader's declared axes (Found, from the flow test's criteria C2–C5 and the reader protocol's §4).** Under W-030's rule a lone cell moves inward and downward and keeps its direction around the axis, until it reaches the cone's surface, where it stops. A cell that reaches the floor first slides along it toward the surface (#29 PROTOCOL §16). Through the reader's axes this means: a writer's stand on a subject would grow steadily more compatible with the Constitution as written (departure falls), become more concrete and checkable (height falls), and keep its mix of local-versus-national and means-versus-ends. A stand that already fits the text sits on the surface and does not move. This is not a prediction about real writers. It is what our rule asserts, so the first thing a real-motion test learns is whether the rule fits these writers at all (§3.4).

Two consequences follow from the equations alone and should not be reported as findings:
- **Direction carries no drawing information for a lone cell.** The rule keeps the cell's direction around the axis, so all the information about the drawing sits in height and departure. A change in direction between looks is evidence against the lone-cell model, not for any drawing.
- **Stands on the surface carry none either.** A writer whose descriptions fit the text (most of the defenders' paragraphs, which describe the Constitution accurately) is on or near the surface. Under the rule such a stand is landed or nearly so. The identifiability run found that starts near the surface or the floor carry most of its error (RESULTS, "where the errors sit"). Most of the evidence will come from the opponents' stands, which sit farther out.

### 1.2 Worked examples (nothing here was read or placed)

**What is recorded and what is not (review F8).** The owner read these dates, attributions, quotations and paragraph ids through the Founding Reader tools while writing (source version founding-source-1.4a74854da765). The tool output was **not saved**.
- **Corroborated.** Eight dates appear independently in `records/runs/20261022-ratification-reader/probe-sources-20261027.json` (tracker #44, same source version):
  - Brutus V (1787-12-13), VI (1787-12-27), VII (1788-01-03), XIV (1788-02-28), XV (1788-03-20);
  - Federalist 33 (1788-01-02) and 36 (1788-01-08);
  - Federal Farmer X (1788-01-07).
- **Unrecorded.** All other dates: Brutus XI, XII, XIII; Federalist 30, 31, 34, 35; Federal Farmer II, III, VII, VIII, IX.
- **Unverified.** Every quotation and paragraph id below, the "Second installment" headings, the newspapers and the authorship notes. They are marked *(unverified)* where they appear.

A protocol must replace this with a sources file of tool output and hashes, as #44's errata required.

**Topic membership is also unchecked.** The look counts assume these essays fall in the named topic. The reader protocol's §3 rule, which decides that, was not run. Its own spot check names Federal Farmer IX–X for the size of the House, not II, III, VII or VIII.

**Example A: Brutus on the federal judiciary (topic T4).** Brutus XI (New-York Journal, January 31, 1788), XII (February 7), XIII (February 21), XIV (February 28) and XV (March 20). That gives five looks and four windows, with gaps of 7, 14, 7 and 21 days. This is the best shape the corpus offers: one writer, one subject, essays in a row. Three problems are already visible.
1. **The writer is a pen name.** The edition's note: authorship uncertain, "commonly associated with Melancton Smith", with Robert Yates and John Williams also proposed *(unverified)*. The cell is "Brutus" by declaration.
2. **The clock's resolution.** XII and XIV each carry a "Second installment" heading under the essay's one date (for example b14-p029), so the installment's own printing date is not in the source *(unverified)*.
3. **The essays move between clauses.** XIII opens by calling the power over cases arising under the laws "a proper one" (b13-p001, *unverified*). XIV calls the Supreme Court's appellate jurisdiction "one of the most objectionable parts of the constitution" (b14-p005, *unverified*). Placed at the topic's level, the difference between these looks is largely a change of clause, not a change of the writer's stand. If the subject is kept broad, that difference enters the blur. If it is narrowed to one clause, the cell has fewer looks.

**Example B: Hamilton (as Publius) on the taxing power (T1).** Federalist 30 (New York Packet, December 28, 1787), 31 (January 1, 1788), 33 (Independent Journal, January 2), 34 and 35 (both Independent Journal, January 5), and 36 (New York Packet, January 8). No. 32 was not checked here. That is six essays in twelve days. Two share a date, so they make five looks and four windows. Two problems:
1. **Different papers and printing days.** These are publication dates in two different papers.
2. **A defender's cell sits near the surface.** Hamilton's paragraphs mostly describe what the clause grants, accurately. Under the reader's declared departure axis they sit near the surface, where the rule says little. The prediction is that this cell carries little or no evidence about the drawing.

The cell also runs side by side with **Brutus on the taxing power**: V (December 13, 1787), VI (December 27) and VII (January 3, 1788). The two answer each other. Federalist 31 sets out the objection to an indefinite power of taxation in order to answer it (f31-p010, *unverified*). Brutus VII quotes an argument for unlimited revenue powers in order to answer it (b7-p006, *unverified*). Treating each as a lone cell, as W-035 directs for this first test, sets that interaction aside by declaration. Real cells are never alone.

**Example C: the Federal Farmer on the size of the House (T5).** Letters II (dated October 9, 1787) and III (October 10) appeared in the first pamphlet. Letters VII (December 31, 1787), VIII (January 3, 1788), IX (January 4) and X (January 7) appeared in the second (the edition: "Pamphlet 2, Letters VI-XVIII"). Three problems:
1. **The dates are the letters' own dates, not when readers saw them.** This example forces the choice of clock (§7, question 3).
2. **The gaps are very uneven.** Two looks a day apart, then about twelve weeks, then four looks within eight days.
3. **The stand is a request for change.** For example: "there ought to be an increase of the numbers of representatives" (ff7-p006, *unverified*). How far out a request for change sits depends on Will's still-open answer to the reader protocol's D7.

Authorship is unsettled (the edition: traditionally Richard Henry Lee; Melancton Smith and Elbridge Gerry also proposed; *unverified*).

**How many such cells exist was not counted.** From the collection's shape (85 Federalist essays, Brutus I–XVI, Federal Farmer I–XVIII, Cato I–VII, a few standalone pieces), the expected number is tens of cells with two or more looks, not hundreds. Many have only two or three looks, and few have six or more on one subject. Counting them is the protocol's first step, done mechanically by the reader protocol's §3 rule before any reading, like that protocol's pool count.

## 2. What the reader must deliver for the bar to be checkable

### 2.1 Per look

**Proposed.** For each look the reader delivers:
- **Height and departure in cone-height units**, which are the coordinates the drawing information lives in (§1.1).
- **The two direction items**, used only to check that the cell is lone, from its direction staying fixed.
- **The kind** (describe or recommend), together with:
  - the number m of paragraphs combined;
  - every per-paragraph placement;
  - the look's date, by the rule chosen in §7, question 3;
  - the source version.

Every read is blind to the writer, the date and the other looks. Looks are read in a frozen random order, each in a fresh context, so that a reader cannot write a story of motion into the placements (see adversary 1 in §5.3).

### 2.2 The present reader cannot deliver this (Found)

The reader protocol's scores are ordinal (its §4 says they are not on the theory's true scales; its §13 already calls them "at least ten times too coarse"):
- **Height** is 0–9, mapped by declaration to h = s/10.
- **Departure** is 0–4, and **no distance per step is stated** anywhere. So no figure in cone units exists for it until a conversion is declared (§2.3).
- **The direction items** are not in cone units at all.

**For height only:** rounding to steps of a tenth is a *declared* quantisation. If the true heights fall evenly within a step, the rounding error has a spread of about 0.1/√12 ≈ 0.029. That is nearly three times the bar of a hundredth. The figure is arithmetic from the declared mapping. It is **not measured**, and re-reading cannot measure it: a reader that always rounds a stand to the same step scatters by zero on re-reading. Two consequences:
- **Averaging many reads removes rounding only if the reader's own jitter carries a stand across step boundaries.** That would have to be shown, not assumed.
- **Rounding error is shared by successive looks of a slowly moving stand.** A stand that moves less than a step between essays gets the same score each time and looks stationary. #29's blur model, independent at every record, does not cover this. It is the no-motion failure of §3.4 and §5.3.

So the first real-motion test needs a reader that places on a fine, continuous scale in cone units. Averaging many coarse reads is a route only if dithering across steps is first demonstrated (§2.4, §4).

### 2.3 Two different things: blur and calibration

The bar is about **blur**, meaning how much the placement of the same look scatters. Blur can be measured by re-reading. **Calibration**, meaning whether a step of the reader's scale is the right distance on the cone, cannot be measured by any re-reading. Assigning cells to the true scales is the application's open measurement problem (THEORY §4, as the reader protocol's §4 cites it). A smooth distortion of the height or departure scale changes the field each cell is predicted in, and so changes routes and speeds systematically. It does not average away. So the answer also depends on a declared conversion from reader numbers to cone distances.

**The conversion sets the answer directly (recheck R1).** The decision largely reads each cell's ratio of inward travel (departure falling) to downward travel (height falling). The reviewer's straight drifts show this: mostly inward was read as the sector in 1,440 of 1,440 per-cell decisions; mostly downward as the sweep in 1,404; diagonal as the tent in 1,251 under a shared rate. How many cone units one step of departure is worth, against one step of height, scales exactly that ratio. So choosing the conversion is close to choosing the drawing.

*Proposed:*
- The conversion is declared and committed **before any look is read**.
- The decision is rerun under two or three other declared conversions, also committed before reading. This is a primary guard, not a robustness extra.
- An answer that changes between the declared conversions is reported as NO RESULT (conversion), not as the answer under the preferred one (§4, §7 question 5).

### 2.4 Measuring the blur (proposed): six parts; quantisation and the within-look spread are likely the largest

For one look's place, the spread has parts that average differently:

| part | how to measure it | averages away with more reads? |
|---|---|---|
| quantisation (the scale's step) | declared, not measured: the step size in cone units after the declared conversion (height: 0.1, so about 0.029 if values fall evenly in a step; departure: none stated); plus a test of whether repeated reads dither across steps (the share of re-reads that land on a neighbouring step) | only if reads dither; otherwise **no**, and it is shared by successive looks |
| re-read jitter | the same paragraph, the same reader, r fresh calls | yes, over r |
| wording sensitivity | the same paragraph paraphrased (the reader protocol's paraphrase step), p reads | yes, over p, if paraphrases are independent |
| reader-specific bias | a second, unrelated reader on the same paragraphs; half the variance of the two readers' look-level difference, assuming the two are alike | **no**; shared across a writer's paragraphs |
| **within-look spread** | the spread of the placements of the m paragraphs of one essay on the subject. Under the motion reading they are the same cell at the same date, so their spread is part of the noise in "where the cell is on that date" | over m, only if the paragraphs differ independently |
| calibration | not measurable by re-reading (§2.3); declared, with a sensitivity check | no |

Effective blur of a look, per coordinate, *proposed* as the quantity the bar is checked against:

  σ_look² = σ_quant² + σ_bias² + (σ_reread²/r + σ_paraphrase²/p + σ_within²) / m

All terms are estimated per coordinate (height, departure) in cone-height units, after the declared conversion. σ_quant enters undivided unless dithering is shown. The formula is for the **mean** of the m paragraphs, which this scope now proposes as the combination rule. If the median is used instead (the earlier proposal), the averaged terms are about π/2 times larger for Gaussian scatter; the median is reported beside the mean as a robustness check. If the parts are correlated from one look to the next (for example, a reader whose placement of a writer drifts with the date it guesses), the identifiability run's blur model does not apply, because it assumed independent noise at every record. *Proposed:* measure the correlation from look to look of the two readers' differences and of the paraphrase differences. If it is not small, re-measure the synthetic error under the measured blur model before relying on any table (the matched synthetic twin, §3.3).

### 2.5 Checking the bar (proposed)

The clocked answer counts for a cell only if each of its looks' σ_look, in height and in departure, meets 0.01. The relaxed bar of 0.03 applies only to a cell with "five looks in a row", a count this section leaves open. **The ambiguity:** #29's "five looks" figures are five windows, which means six dated positions. Read literally, "five looks" could mean five dated essays, which is four windows. At blur 0.03 the measured errors (D stratum, clock, all trials) are 5.6% with five windows and 5.9% with four (report.json), so the difference is small, but a protocol has to freeze one reading. Whether "meets" means the point estimate or a 95% upper bound is Will's to say (§7, question 6). Cells are classed as meeting or missing the bar before any decision about the drawing is formed. Classing by precision cannot select by outcome.

## 3. What the synthetic result licenses, and what it does not

### 3.1 Found (#29, declared synthetic system only)

The identifiability run measured the following under these conditions: W-030's rule with speed law `gradient`; a known clock; independent isotropic Gaussian blur at every record; lone cells; starts at heights 0.4–0.85; the plug-in decision rule. Under those conditions the three drawings are told apart with these error rates:
- **Timed, blur 0.01:** 1.9% from one window and 0.42% from five.
- **Timed, blur 0.03:** 19.8% from one window and 5.6% from five.
- **Route only, blur 0.01:** 19.7% from one window and 9.9% from five.
- **Wrong speed law:** 24.8% even with no blur.

None of this is evidence about real systems. Every figure assumed that the observer knew how many units of the rule's time pass between two records.

### 3.2 Found while writing this scope: the clock's rate is not known on real data

A real look is dated in days. The rule's time has its own units (speed coefficient 1), and nothing fixes how many of those units a day is. A real test must therefore choose one of three things: fix the rate in advance with no basis, fit one rate for all cells, or fit one rate per cell. The rate may also differ from writer to writer: some may revise their stand faster than others.

**Equations alone, not a finding.** With the rate fitted per cell, one window carries only the route, because minimising over the rate is minimising over the time along the route. So for a cell seen in a single window, the timed answer with a fitted per-cell rate *is* the route-only answer. Speed starts to help only from two windows on, through how the cell's pace changes from one window to the next.

**Measured: two pilots, both in our declared synthetic system only.**
- `timescale_check.py` (v1) and `timescale_check_v2.py` (v2) both use #29's starts (D seeds 0–59, heights 0.4–0.85) and #29's even spacing (records 0.25 law units apart).
- Both use the three paired truths, 8 noise draws, and a rate grid from 1/64 to 32.
- Each figure is a three-way error per cell, over 1,440 trials in v1 and in v2's runs without the checks of §4.
- v2 adds:
  - **Mixed paces:** each writer's true pace drawn between half and double (the reviewer's probe, reproduced exactly).
  - **The route arm on the same simulated draws:** v1 compared with #29's route column, a different sample.
  - **Shared-rate batches of 10 cells as well as 60.**
  - **Seeded random tie breaking, as in #29.** v1 broke ties toward the tent, but it had none.
  - **The checks of §4.**

**Every writer at the same pace** (v1 = v2 without checks; shared rate fitted over a batch of 60 cells, batch of 10 in brackets):

| blur | windows | rate known | one rate shared by all cells, fitted | each cell's own rate, fitted | route only, same draws |
|---:|---:|---:|---:|---:|---:|
| 0.01 | 1 | 2.2% | 9.2% (9.8%) | 20.5% | 20.9% |
| 0.01 | 5 | 0.2% | 3.7% (3.7%) | 8.3% | 9.9% |
| 0.03 | 1 | 17.8% | 34.2% (35.9%) | 42.4% | 43.1% |
| 0.03 | 5 | 4.7% | 15.1% (16.2%) | 24.5% | 30.2% |

**Each writer's pace drawn between half and double** (v2 without checks; the reviewer's figures reproduced exactly):

| blur | windows | rate assumed known (wrongly) | one rate shared by all cells, fitted | each cell's own rate, fitted | route only, same draws |
|---:|---:|---:|---:|---:|---:|
| 0.01 | 1 | 21.1% | 29.8% (30.3%) | 20.9% | 20.7% |
| 0.01 | 5 | 19.5% | 20.3% (21.6%) | 8.5% | 10.1% |
| 0.03 | 1 | 29.4% | 41.5% (41.9%) | 42.0% | 42.6% |
| 0.03 | 5 | 22.9% | 27.6% (28.3%) | 25.0% | 30.1% |

**What the two tables show.**
1. **A shared rate is a bet that every writer moves at the same pace.** If the bet holds, it buys about 9% error from one window and about 4% from five, at a hundredth. If paces differ by up to a factor of two, it costs more than it buys: about 30% and 20%. That is worse than giving each writer his own pace, and worse than the route alone.
2. **Each writer's own pace is safe under both, but speed then adds little beyond the route:** about 8 against 10 in a hundred from five windows, on the same simulated draws.
3. **None of these figures carries over to a real design unchanged.** They hold at #29's starts and even spacing, with 60 or 10 cells in a batch, and with independent blur at every record. Real starts, real gaps, and real numbers of cells and looks will differ, which is why §3.3's twin is needed.

The bar of a hundredth was ruled while looking at the known-rate figures: about 2% from one window, 0.4% from five. **Will's ruling stands as worded** ("positions known to a hundredth of the cone's height; three hundredths only with five looks in a row"). What it buys on real data is less than the figures he saw, and he should be told so (§7, question 4). W-035's recorded reason ("since one cell already decides the drawing at a hundredth of blur") rests on the same known-rate figure. The ruling stands; its premise is weaker under an unknown rate, and the lead may want to say so when question 4 is put.

The per-cell column also bears on the deferred activation question (W-034). If activation set speed and were not observed, each cell would in effect have its own unknown rate. Nothing here reopens that question; activation stays out.

**The pilots' predictions, and how they fared.**
- **v1.** Its predictions are in the script's docstring, committed together with the output, so the order is not independently recorded (F7).
  - P4 (clock arm against #29): holds on matched seeds. #29's clock arm on seeds 0–59 errs 2.15% at 0.01 and 19.4% at 0.03 (`per_start_D_clock_n1`); the pilot gives 2.2% and 17.8%. The all-seed figures, 1.9% and 19.8%, are a different sample.
  - P1 (one window, per-cell rate): held at 0.01 (20.5% against 19–25%). Missed low at 0.03 (42.4% against 45–52%). The same-draw route arm gives 43.1%, so most of the gap was the cross-sample comparison.
  - P2 (five windows, per-cell rate): at 0.01, 8.3% against a most-likely range of 2–8%. At 0.03, 24.5% against 15–28%.
  - P3 (one shared rate, one window): held at 9.2% against 3–12%.
- **v2.** Its predictions are in `predictions-v2.md`, whose sha256 the run printed on its first line (e99f291f…). That shows the file was present unchanged when the run happened, not that it was written first; the owner may not commit.
  - Q1: exact.
  - Q2: n = 1 held at 9.8%; n = 5 came out at 3.7%, just below the predicted 4–7%.
  - Q3, Q4, Q5, Q7 and Q8: held. Q8 covers the timed and fitted arms; the route arm alone has ties, on landed projections.
  - Q6, partly missed:
    - At 0.03 with five windows, the sector's stands passed the motion check 92% of the time, above the predicted 50–90%.
    - At 0.03 with one window, the tent's passed least often (207 of 475), not the sector's.

**Where the pilots stand in for the protocol's rule** (review F5):
- **Ties.** v1 broke ties toward the tent; it had none. v2 breaks them at random, as #29 does.
- **The timed prediction** is read by linear interpolation along one integration, not #29's clipped last step. The interpolation matches #29 on matched seeds.
- **The per-cell rate with one window** measures distance to 45 points of the route, not the route as a polyline. The reviewer's finer grid moved every figure by 0.6 points or less.

### 3.3 The conclusion the test could reach (proposed wording, to be frozen)

> Under our declared motion rule (W-030, ours, not a claim about real writers), the speed rule `gradient`, the clock rule [stated], the reader's conversion to cone distances [stated], and the lone-cell model (W-035), the dated places of these N cells, of which K met the blur bar and passed the motion check and the guard against straight drifts at constant speed (each with at least three dated looks; a straight drift that slows is not excluded by it), are fitted best by the [tent / sector / sweep] drawing. Its fit beats each of the other two by [margin per pair]. In a synthetic twin of this design (the same starts, date gaps and measured blur model, over the declared range of paces) the chance of a margin this large when the other drawing is in force is [p per pair, the largest over the range]. The route-only answer is [the same drawing / a different one / no result]. The best fit's leftover misfit is [within / beyond] what the measured blur explains. The answer [does / does not] survive the [two or three] other declared conversions.

**The matched synthetic twin (proposed; corrected after review F3).** The twin cannot be built before the looks are read. Its design depends on how far a cell moves in a real gap, and that is the unknown rate, which is estimated only from the looks. So:
- **Before any look is read, freeze:**
  - a declared range of paces (at least: every writer at one pace, over a range of shared rates; and paces mixed between half and double);
  - the twin's decision rule, which is the real rule, fitted rate included.
- **After the looks are read and the bar and motion checks of §4 are applied, but before the real decision is formed,** run the twin at the real starts and date gaps over the whole frozen range, and also at the fitted rates. The twin applies checks W, M and G with the same upper-bound σ_look that the real decision uses, not the twin's own true σ (recheck R3), because a larger σ removes more slowly moving cells and that selection depends on the drawing.
- **Report the twin's per-pair error across the range and at the fitted rates.** The conclusion quotes the largest over the range.

The twin uses the real looks' positions and gaps, but none of the real decision's scores. The #29 table is about #29's starts and spacing; the twin gives the error that applies to this design.

**Per-pair requirement (proposed; the safeguard from past reviews).** "Drawing X is favoured" requires X to beat **each** other drawing on its own pairwise margin, with the twin's error for that pair reported. A rule that separates the tent from the sweep perfectly but the tent from the sector at chance must not produce "the tent is favoured over both" (adversary 4, §5.3).

**Forms the test cannot reach**, whatever the data show:
- "the tent (sector, sweep) is right";
- "real writers move by the shrink-fastest rule";
- "the other drawings are refuted";
- "Obelisk is empirically validated".

**The conversion caveat belongs in every statement of the result.** The drawing named depends on the declared conversion between height and departure units (§2.3), because that conversion sets the ratio of inward to downward travel the decision reads. Any statement of the result names the conversion, and says whether the answer holds under every declared alternative.

Nor can the test itself select the drawing. W-031 asks that the test "decide". *Proposed reading, to be confirmed by Will (§7, question 7):* the test supplies a conditional ranking, and Will's recording of it is the decision, approved and not ratified, as with his other rulings.

### 3.4 What the route-only companion adds (W-033)

The route-only answer depends on neither the speed rule nor the clock's rate. In exact arithmetic, every speed rule we have declared, every positive rate, and per-cell differences in pace all leave a lone cell's route unchanged. Numerically, the two integrated speed rules' routes differ at the step error, and #29's route decisions under the two agreed in 91.9% of trials at its largest blur (0.1). The v2 pilot's route arm gives the same error with every writer at one pace and with mixed paces (for example 9.9% and 10.1% from five windows at a hundredth).

What the comparison shows:
- **If the timed and route-only answers agree,** the timed answer's choice does not rest on the speed rule or the rate.
- **If they disagree,** it does, and the report says which drawing each favours.
- **The route-only answer is weaker per cell:** about 10% error at a hundredth from five windows, against 0.2% when the rate is known and about 8% when each writer's pace is fitted. Pooled over cells it may still reach a result where single cells cannot.

The landing-only answer from #29 is not available on real data. A real stand is not observed reaching the surface and stopping.

**Rule fit (proposed): the rule must fit before the drawing question is asked.** Under all three drawings, a lone cell moves inward and downward and keeps its direction. If the looks show stands moving outward, rising, or turning by more than the blur explains, no drawing fits. The report then says "the declared motion rule does not describe these cells" and gives no drawing answer.

**This check does not catch stands that never move** (review F2; the earlier claim is withdrawn). With a fitted rate, a stationary stand is fitted by a near-zero rate. The best drawing's misfit then stays within the blur, and every arm names a drawing. The choice is set by which drawing moves least in a sliver of time from that start, which has nothing to do with the drawing in force:
- the reviewer's probe gives per-cell rate, five windows, blur 0.01: tent 678, sector 678, sweep 84;
- v2 reproduces it.

A separate motion check is therefore required (§4, check M).

**Rule fit does not catch a straight-line drift either (recheck R1).** The reviewer moved each stand a fixed step per look inward and/or downward in a straight line. This models a reader drifting with the date it guesses, or a change in the mix of clauses between essays. Such a drift passes M and the misfit check, and its direction alone picks the drawing. Check G (§4) is the guard against the **constant-speed** form of this drift. It asks whether the looks depart from a straight line travelled at constant speed by more than blur allows, and whether the rule explains them better than that line. Slowing alone counts as a departure, so G does **not** reject a straight drift that slows (final recheck S1; measured in v4, §4).

**The limit no per-cell geometry can remove: a drift shaped like the rule's own motion over the observed span.** Over five looks the rule's paths under the tent and the sector are nearly straight in space and slow down (v4, §4). So the class includes a drift that curves and slows like the rule, and also **a straight drift that slows**: a reader whose date-linked drift saturates, or a mix of clauses that shifts most at first. The reviewer's slowing drifts pass G (§4, v4). His two-segment line and steady bend pass at the true σ and are stopped only by the ×1.25 margin. A bend test that rejects the slowing drift also rejects all but 4 of 480 true tent paths (v4), so it was not adopted. None of these can be told from the rule by any test on one cell's looks. Beyond the reviewer's shapes, nothing in the pilots bounds this class. The guards named for it are outside the geometry:
- **two readers agree on each cell's direction of travel** (inward against downward): two unrelated readers' displacement vectors per cell must agree beyond chance, so that a direction specific to one reader cannot carry the answer. This does not catch a drift both readers share: two language-model readers that both infer an essay's period from its content would drift alike and agree. Blind reads hide the date but not the content cues to it. A reader that is not a language model (the frozen lexical control, or a person), or looks whose dates cannot be inferred from content, could catch it; neither is designed here, so this stays open (row 12);
- **a fixed mix of clauses per look**: each look's paragraphs are drawn from the same clauses of the subject, or the subject is narrowed to one clause (§7 question 2), so that a change of clause cannot pass for motion;
- **the conversion declared before reading and varied** (§2.3): an answer that depends on which declared conversion is used is NO RESULT (conversion);
- **blind, randomised reads** (§2.1), so that a reader cannot see the dates it would drift with.

## 4. What "the data cannot reach the bar" looks like, and what is reported

**Checks applied before any decision (proposed; frozen before the looks are read; tested in v2):**
- **W (windows near the surface or the floor; review F6).** A window whose start, as placed, lies within 3σ_look of the surface (landed included) or of the floor is dropped from every arm's sum. A cell with no window left is set aside, and the count is reported.
  - Why: on such windows the plug-in rule leans to the sector and the sweep (#29's null control: on non-tied landed windows the route arm never chose the tent). A pool rich in accurate descriptions near the surface would otherwise lean against the tent for reasons unrelated to the drawing.
  - Ties are broken at random by a seeded draw, as in #29.
- **M (motion; review F2).** A cell takes part only if its first-to-last displacement over its looks is beyond what blur alone would give:
  - the rule: |R_last − R_first|² / (2σ_look²) > 11.345, the 99% point of chi-square with 3 degrees of freedom. On real data, σ_look is taken at its upper bound, so that doubt counts toward "no motion". The same upper-bound σ is used by check G and by the twin (recheck R3).
  - A batch of C cells names a drawing only if at least k_min(C) cells pass. k_min is the smallest k for which P(Binomial(C, 0.01) ≥ k) ≤ 0.01: 4 for 60 cells, 2 for 10.
  - Otherwise the outcome is NO RESULT (no motion).
  - A fitted rate at the grid's lower edge is reported as a diagnostic.
- **Measured in v2.**
  - *Stationary stands with blur:* the cells passing M were 0.2–1.0% under each nominal truth. Every batch, of 60 or of 10 cells, at both blurs and both window counts, ended NO RESULT (no motion), where without M every trial got a drawing. The stationary worlds are identical under the three nominal truths, with shared noise, so each setting is 8 independent batches of 60 (48 of 10), not 24 (144) (recheck R2).
  - *Moving stands, one shared pace, at a hundredth:* 99.4% of cells passed M from five windows. With W and M on, errors moved by 1.5 points or less (for example 2.2% → 2.0% timed, 20.9% → 19.5% route, one window).
  - *At three hundredths and one window,* only 207, 238 and 440 of 475 cells passed under the tent, the sector and the sweep, so the check also removes slowly moving cells. How many pass depends on the drawing in force. That is genuine motion information, but it changes which cells decide, so the twin must apply W and M exactly as the real decision does.
  - *W rarely fired* on these starts (none at 0.01; five cells per truth at 0.03), so its effect on a surface-rich real pool is argued here, not measured.

- **G (the rule's motion, not a straight-line drift at constant speed; recheck R1).** Two tests per cell, on its looks R_0..R_n, their dates and σ_look's upper bound:
  - **G1, the path is not a straight line at constant speed.** Fit R_i = a + b·t_i by least squares. Pass if the leftover SSE_L / σ_look² exceeds the 99% point of chi-square with 3(n+1) − 6 degrees of freedom. A straight, constant-speed drift passes about 1% of the time. G1 needs **at least three dated looks**.
  - **G2, the rule explains the path better than the line.** The best drawing's per-cell-rate misfit, divided by its blur-only expectation, must be smaller than SSE_L divided by its own.

  A batch names drawings only if at least k_min(C) cells pass W, M, G1 and G2, and only those cells are decided.
- **Measured in v3** (`timescale_check_v3.py`; predictions committed by the lead at 2fedc47 *before* the run, which printed that commit; output `timescale-v3-output.txt`). Check σ is shown as the true σ (×1.0) and a conservative ×1.25 (recheck R3).
  - **The reviewer's three straight drifts:**
    - G1 passed 0.2–1.5% of cells at ×1.0 and none at ×1.25.
    - **No batch named a drawing** in any of the 24 drift settings: three drifts × two blurs × two and five windows × two check σ.
    - Each setting is 8 independent batches (recheck R2), so 0 of 8 each time.
    - Without G, M passed up to 480 of 480 drifting cells.
  - **Stationary looks:** no batch named a drawing (0 of 8 per setting).
  - **True motion at a hundredth, five windows, one pace, ×1.0:**
    - G1 passed 321, 320 and 476 of 480 cells under the tent, the sector and the sweep.
    - G2 passed almost all of those.
    - All 24 batches named a drawing.
    - The per-cell-rate error among decided cells was 8.8%, against 8.0% in v2 with W and M only. G does not sharpen the answer; it guards only against straight drifts at constant speed (and stationary looks with M).
  - **The same at ×1.25:** G1 passed 197, 265 and 473 of 480. All 24 batches still named a drawing. The error was 9.9%.
  - **Mixed paces, a hundredth, five windows, ×1.0:** G1 passed 314, 326 and 474 of 480. All 24 batches named a drawing. The per-cell rate erred 7.6% and the shared rate 22.9%.
  - **The cost: G keeps the sweep's cells far more often than the tent's whenever the blur is coarser or the looks fewer.**
    - At three hundredths with five windows (×1.0), G1 passed 34, 99 and 409 of 475 cells, and 20 of 24 nominal batches named a drawing. The per-truth split was not printed. It is consistent with about 4 of 8 tent-truth batches naming a drawing, if the sector and the sweep named one in all 8.
    - At ×1.25 the counts fell to 2, 18 and 282 of 472, and 9 of 24 batches named a drawing.
    - With only three looks at a hundredth (×1.0), G1 passed 2, 65 and 410 of 480.

    Over three looks the tent's path is nearly straight: the noise-free planning median of SSE_L/σ² was 0.2, against 21 over six looks. So **with coarser blur or fewer looks, the test can name the sweep where it could not name the tent: "no result" is likelier when the tent is in force.** A protocol must report this asymmetry beside any result, and the twin must reproduce it.
  - **Predictions** (`predictions-v3.md`, V1–V8):
    - V1 (the constant-speed drifts rejected), V2, V3, V5, V7: held.
    - V4: the tent's pass at ×1.25 was 41.0%, just above the predicted 15–40%.
    - V6: the tent's pass with three looks was 0.4%, below the predicted 1–5%.
    - V3's reason, that G would lower the error, did not hold (8.8% against 8.0%), although the figure fell inside the predicted 2–9%.
  - **The two counter-results named in advance did not occur:**
    - no drift batch named a drawing;
    - the tent's G1 pass at a hundredth with five windows was 66.9%, not below 30%.

- **Measured in v4: a straight drift that slows passes G (final recheck S1).** Pilot v4 (`timescale_check_v4.py`) had its predictions and script committed by the lead at ba26345 *before* the run. The run printed that commit and its working directory, an empty one. Output: `timescale-v4-output.txt`.
  - **The finding.** The reviewer's straight drifts that slow (first step 0.06, each later step 0.6 times the last) pass G at a hundredth with five windows. 243, 249 and 235 of 480 cells pass all checks, every batch names a drawing, and the direction still picks it: mostly inward gives the sector (747 of 747 per-cell decisions), mostly downward the sweep (705 of 705). At ×1.25, 6, 6 and 7 of 8 independent batches still name a drawing. G1 tests "straight at constant speed", and slowing alone breaks that; G2 passes because the rule slows too.
  - **Why, from the planning figures (noise-free, computed before the predictions).** Over five looks, the rule's own paths under the tent and the sector are nearly straight in space: median bend 0.41 and 0.23 in units of σ², against a bend test's 99% point of 20.09. What G1 detected in true motion was mostly the rule's slowing. So over the observed span, **the rule's motion is a slowing, nearly straight path whose direction differs by drawing**, and a straight drift that slows has the same shape.
  - **Two candidates measured side by side:** (a) add a timing-free bend test G3; (b) no new test, with "straight but slowing" moved to row 12. The choice rule, fixed in `predictions-v4.md` before the run: choose (a) only if, at a hundredth with five windows and the true σ, (1) under (a) no slowing-drift batch names a drawing, **and** (2) under (a) at least 144 of 480 tent-truth cells pass all checks. Otherwise (b).
  - **Result.**
    - Condition (1) held: under (a), 0 of 8 batches for each slowing drift, in every setting.
    - Condition (2) failed: under (a), **4 of 480** tent-truth cells passed (sector 5, sweep 107). Only sweep-truth batches ever named a drawing (8 of 8 at the true σ, 5 of 8 at ×1.25). No tent-truth or sector-truth batch did, in any setting.
    - **The rule chose (b).** Under (a) the test could only ever name the sweep.
  - **Candidate (b) as adopted for this scope** keeps W, M, G1 and G2. It rejects stationary looks and straight drifts at constant speed. **It does not reject a straight drift that slows**, which joins row 12's class, beyond any per-cell geometry.
  - **The reviewer's two-segment line and steady bend pass G at the true σ.** All checks pass for 87 and 54 of 480 cells, and every batch names a drawing. At ×1.25 they fall to 3 and 0 cells, with no batch naming a drawing, so they are stopped only by the conservative blur margin. That is a margin of one blur assumption, not a guard. They too belong with row 12.
  - **Predictions** (`predictions-v4.md`, W1–W6):
    - W1, W2, W3, W5 and W6: held. Under (b), v3 and the reviewer's probe were reproduced exactly (tent 320 and 197 of 480; slowing drifts 243, 249 and 235; batches 6, 6 and 7 of 8 at ×1.25).
    - W4 missed: under (a), twoseg kept 78 and bend 49 of 480 cells, with 8 of 8 batches each, against predicted 5–40 cells and 0–6 batches, and 2–25 cells and 0–4 batches. I had multiplied G3's pass rate by G1's as if they were independent; they are correlated.
  - **Per-truth batch counts for (b), now printed.** At three hundredths with five windows, ×1.0, the tent named a drawing in 4 of 8 batches, the sector and the sweep in 8 of 8. At ×1.25: 0, 1 and 8 of 8. With three looks at a hundredth: 0, 8 and 8 of 8.

**Proposed outcomes, none of which is a pass.**
- **NO RESULT (bar).** No cell meets the bar, or too few windows meet it for the relaxed bar. The drawing decision is **not computed**. The protocol orders the blur study before any motion reading is bought and before any decision is formed. Reported:
  - σ_look per coordinate and part, with intervals;
  - which part dominates;
  - how far from 0.01 the measurement is;
  - whether the dominant part would average away with more reads, and how many it would take (for a part that does: about (σ_part/0.01)² reads per look; for quantisation, only if reads dither, §2.2).

  The route-only answer is not computed either, because the bar governs "its answer counts" for the test as a whole (*proposed*; Will may say otherwise).
- **NO RESULT (no motion).** Check M fails for the batch. Reported: each cell's displacement against its threshold.
- **NO RESULT (not the rule's motion).** Too few cells pass G: the looks are no more than a straight drift at constant speed, or the rule does not explain them better than a line. Reported: each cell's SSE_L against its threshold, and the rule's misfit beside the line's.
- **NO RESULT (conversion).** The answer changes between the declared height-to-departure conversions (§2.3).
- **NO RESULT (rule does not fit).** The best drawing's misfit is beyond what the blur explains (§3.4). Reported: the misfit per cell, and which cells move against the rule.
- **NO RESULT (not lone).** A cell whose direction changes beyond the blur, or that comes within about 30 degrees of another cell, is reported and set aside by a rule fixed before any decision. (At the one start tried, #30 found close pairs meeting before landing within about 30 degrees under the sector and about 25 under the tent and the sweep; the protocol takes the wider figure.) If too few lone cells remain, there is no result.
- **INCOMPLETE.** A cap or timeout cut a stage. The cells affected are named. No rate is computed on survivors (§5.4).
- **FAVOURED (conditional).** Only in the form of §3.3.

**Expected outcome, stated now (proposed prediction).** With a reader like the present one, NO RESULT (bar) is close to certain. Two reasons:
- **Height steps are a tenth.** That is declared quantisation of about 0.029, which does not average away unless reads dither (§2.2).
- **The within-look spread is likely large.** Between paragraphs on different clauses of one subject (Example A), it is expected to be of the order of a tenth of the cone's height or more. At that spread, reaching a hundredth by averaging would need about a hundred paragraphs per look, and an essay has tens.

If such a reader's scores were nevertheless used, NO RESULT (no motion) would be the next most likely outcome: stands that move less than a step between essays read as stationary. A first real-motion test is therefore worth building only after a small blur study shows a σ_look within reach of 0.01. That ordering is the cheapest first step offered in §7, question 1.

## 5. Statements a protocol would have to freeze (drafted)

### 5.1 Facts from the equations, labelled as such and not as findings

- E1. With the rate fitted per cell, one window's timed answer equals the route answer.
- E2. The route answer is unchanged by the speed rule and the rate, in exact arithmetic. Integrated routes differ at the step error: #29's route and route_dep decisions agreed in only 97.5% of trials at blur 0.05 and 91.9% at 0.1.
- E3. A lone cell keeps its direction, so direction carries no drawing information.
- E4. Stands on the surface do not move under the rule and carry no information.
- E5. With no blur and a cell that fits the rule exactly, the generating drawing fits perfectly. In the twin this tests the software, as #29's check F1 did.
- E6. With a fitted rate, a stand that never moves is fitted by a rate near zero under every drawing. Misfit alone cannot tell it from motion, hence check M.
- E7. With a fitted rate, a short stretch of a rule route is nearly straight, so a straight drift in a direction some drawing predicts from that start fits the rule about as well as true motion. Misfit alone cannot tell them apart. G separates such a drift from the rule only when it moves at constant speed, because the rule slows. A straight drift that slows is not separated, and a bend test that would separate it rejects the tent's own nearly straight paths (v4). With two looks a straight line fits exactly, so G needs at least three dated looks per cell.

### 5.2 Predictions, to be written before anything runs (in a separate, earlier commit; F7)

- **Blur.** The predicted parts and the expected NO RESULT (bar) with a reader like the present one (§4). If a new reader is built, a prediction for σ_look per part is written from its pilot, before the blur study.
- **Where the evidence sits.** The opponents' cells carry most of it. Defenders' cells near the surface are mostly removed by check W, and what remains of them carries little: twin error near chance for cells with departure below a stated level.
- **Check M.** The predicted share of cells passing, from the twin's frozen range of paces.
- **The twin.** Its per-pair error over the frozen range of paces, predicted from the pilot figures before it runs. The twin itself runs after the looks are read (§3.3).
- **Rule fit.** No direction is predicted. Both "stands move inward and downward" and "they do not" are stated as possible, with what each implies (§3.4).
- **Recorded expectation, with no pass or fail.** The timed and the route-only answers agree when the twin's route error is small.

### 5.3 Adversarial score table (the checks must reject these)

| # | adversary | caught by (proposed) | tested? |
|---|---|---|---|
| 1 | a reader that drifts with the date it guesses, which makes motion | blind, randomised reads (§2.1); check G if the drift is straight at constant speed (row 11; a straight drift that slows is row 12); two readers agreeing on each cell's direction of travel; the look-to-look correlation of two-reader differences (§2.4). The shuffled-date control is withdrawn as a guard: it also collapses the margin for genuine ordered motion, so it cannot tell the two apart (recheck R1) | partly (row 11) |
| 2 | a reader that reports only the writer's side (all opposing stands at one place, none moving) | check M: stands that do not move beyond the blur give NO RESULT (no motion). **The rule-fit check does not catch this** (§3.4; the earlier claim is withdrawn) | yes, as 2a |
| 2a | stationary stands with blur (the reviewer's probe: six identical looks plus noise) | check M | **yes**. Without M, every trial named a drawing (per-cell rate, five windows, 0.01: tent 678, sector 678, sweep 84). With M, no batch named a drawing, at both blurs and both window counts (v2: 0 of 24 nominal batches of 60 and 0 of 144 of 10; the stationary worlds are the same under the three nominal truths with shared noise, so these are 8 independent batches of 60 and 48 of 10 per setting, recheck R2) |
| 2b | a coarse reader that returns the same step for a stand that moves less than a step | check M (zero displacement fails it trivially); the quantisation row of §2.4 | by construction (2a without the noise) |
| 3 | a decision that always names one drawing | the twin under each of the three truths: its error under the other two truths is about 100% | no |
| 4 | perfect tent–sweep separation with tent–sector at chance | the per-pair requirement (§3.3); a score table with that confusion must not yield "the tent is favoured" | no |
| 5 | an answer that rests on the rate or speed rule | the route-only companion (W-033); a mixed-pace range and a mismatched-rate arm in the twin, as #29's wrong-speed-law arm | partly (v2's mixed-pace arm) |
| 6 | an answer that rests on the conversion to cone distances | the two or three alternative conversions (§2.3) | no |
| 7 | choosing cells or looks after seeing the fits | the cell list, look rule, subject boundaries, date rule, checks W and M, and bar classing are frozen before the looks are read, and applied before any decision; the twin uses no real-decision scores | no |
| 8 | a budget cut that drops the hard cells | fixed order, ownership and stop propagation (§5.4); incomplete stages are reported INCOMPLETE, never as partial answers | no |
| 9 | the blur measured on easy paragraphs only | the blur study samples looks by a frozen seeded rule from the counted cell pool, not by choice | no |
| 10 | a pool rich in stands near the surface or on the floor, which leans the decision against the tent | check W; random ties | argued (W rarely fired on the pilot's starts) |
| 11 | a straight-line drift: a fixed step inward and/or downward per look (a date-drifting reader, or a change in the mix of clauses). Without G it passes M and rule fit, and its direction picks the drawing (reviewer's probe: mostly inward → sector 1,440 of 1,440; mostly downward → sweep 1,404; diagonal → tent 1,251 under a shared rate) | check G (G1: not a straight constant-speed line; G2: the rule beats the line); the reviewer's probe (`review-probe-drift.py`) is the test | **yes, for drifts at constant speed only**. v3 and v4: no batch named a drawing in any of the 24 constant-speed drift settings (0 of 8 independent batches each); G1 passed 0.2–1.5% of those cells at the true σ, none at ×1.25. **A straight drift that slows is not caught** (row 12; v4: 6–7 of 8 batches still name a drawing at ×1.25) |
| 12 | a drift shaped like the rule's own motion over the observed span: one that curves and slows, or (see §3.4 and §4) a straight drift that slows | not by any per-cell geometry (§3.4). Non-geometric guards: two readers agreeing on each cell's direction of travel; a fixed mix of clauses per look; the conversion declared before reading and varied (§2.3); blind, randomised reads. **Gap (final recheck S2):** two readers agreeing catches only a drift specific to one reader. Two language-model readers that both infer an essay's period from its content, and place it accordingly, would drift alike and agree with each other. Blind reads hide the date, not the content cues to it. What could catch a shared drift: a reader that is not a language model (the reader protocol's frozen lexical control, or a person), whose drift would not share the models' inference; or looks whose dates cannot be inferred from their content. Neither is designed here; **open** | **no**; not bounded by any pilot |
| 13 | an answer set by the declared height-to-departure conversion | the conversion committed before any look is read; the answer must hold under every declared alternative, else NO RESULT (conversion) (§2.3) | no |

### 5.4 Order, ownership and stop propagation (proposed; corrected after review F3)

The order is fixed:
- **S0.** Count the cells and looks mechanically. Freeze the list, checks W and M, the twin's range of paces, and the predictions, in a commit before any read.
- **S1.** Run the blur study on a frozen seeded sample of looks.
- **S2.** Classify each cell against the bar.
- **S3.** Read the remaining looks of the cells that meet the bar.
- **S4.** Apply W, M, G, rule fit and loneness, at σ_look's upper bound.
- **S5.** Run the twin: at the real starts and gaps, over the frozen range of paces and at the fitted rates, with W, M and G applied as in S6 at the same upper-bound σ_look.
- **S6.** Make the decision: timed, route-only, and the alternative conversions.

Rules for stopping:
- **S1 is the shared baseline for every later answer.** A stop, cap or timeout in S1 blocks S2–S6 for both the timed and the route-only answers. If S1 ends as NO RESULT (bar), nothing after it is bought.
- **A cap in S3** leaves cells unread in a fixed order. The decision runs only if every cell classed as meeting the bar in S2 was read completely. Otherwise the outcome is INCOMPLETE.
- **A NO RESULT from S4** is reported as such and not overridden.
- **A timeout in S5** blocks S6. No decision is reported without its twin.
- **Budget owner:** the lead, on Will's approval. Each reader's calls are charged to its own provider (as the reader protocol's §10).
- **Timing cannot select the evidence:** the cell list is frozen before reading, the order is fixed, and nothing is replaced or rerun.

## 6. Budget classes (no prices)

**Reader calls.** With C cells, L looks per cell, m paragraphs per look, r re-reads and p paraphrase reads per paragraph, and two readers:
- Calls ≈ 2 · C · L · m · (1 + r + p) reads, plus C · L · m · p paraphrase writes (one independent paraphrase per paraphrase read).
- For comparison, the reader protocol plans about 1,220 calls per reader.

| class | what | rough size |
|---|---|---|
| blur study only (S1) | 2–4 cells, 3 looks each, every on-subject paragraph (m ≈ 3–15), r = 4, p = 2 | 18–180 paragraphs: 252–2,520 reads + 36–360 writes = about 290–2,880 calls |
| small motion test | 10 cells × 4 looks × m ≈ 6, r = 4, p = 2 | 240 paragraphs: 3,360 reads + 480 writes = 3,840 calls |
| full counted pool | tens of cells, 3–6 looks, m up to 15 | up to tens of thousands of calls; only if S1 shows the bar is within reach |

**Computing.** The twin is about the size of #29 or smaller, which took 26 minutes of wall time and about 2 core-hours. The fitted-rate arm adds a rate grid. Pilot v1 scored 2,880 noisy worlds × 15 integrations in 23.5 s of wall time on 6 workers, after imports and the grid load. Rebuilding the sector grid took a further 101.7 s here (107 s for the reviewer) on 5 workers, plus interpreter start-up; resource accounting counts both. Pilot v2's figures are in §3.2. The decision itself takes seconds. No GPU, no installs, standard library.

**People's time.** Reviewing the date rule and the subject boundaries, checking dates against the sources, and an outside check of any word lists (as the reader protocol's D6).

## 7. Questions for Will (plain words; cheapest workable option first)

1. **Should we first measure how blurry the readers' placements are, before building anything else?**
   - Cheapest: yes. Have the two AI readers place every paragraph of a few essays several times, and paraphrased versions too, and see how much their placements scatter.
   - The alternative is to design the whole motion test now, which spends more and very likely ends with the answer "too blurry to count".
2. **What is one moving thing?** Should one writer's stand on one subject, followed through his dated essays, count as one thing that moves, with each essay a look at it?
   - Cheapest: use the five subjects already chosen (taxes; armies; the "necessary and proper" and supremacy clauses; the federal courts; the size of the House). This gives more looks per writer. But when Brutus moves from one of the courts' powers, which he seems to accept, to their power to hear appeals, which he attacks (as we read it; not yet checked against a saved copy of the text), the change would look like movement.
   - The alternative is one clause per thing. That is more faithful, but most writers then have only two or three essays on it.
3. **Which date counts as the moment of a look?**
   - Cheapest: whatever date the source gives for each piece. For Brutus and Publius that is the day the newspaper printed it; for the Federal Farmer it is the date he wrote on the letter, though readers saw the letters later.
   - The alternative is to find and use printing dates for all of them, which takes a person's time and some outside sources.
4. **How long is a day in the rule's own time?** Nothing in the texts says how fast a stand "should" move, and some writers may change their stand faster than others.
   - Cheapest workable: let each writer have his own pace, fitted from his own essays. This is safe whether or not the writers keep the same pace. But speed then adds little beyond which way the stand goes. In our made-up worlds, with positions known to a hundredth and five windows in a row (a window being the step between two consecutive dated essays), it guesses wrong about 8 times in a hundred, against about 10 from the direction of travel alone, on the same simulated cases.
   - The alternative is one pace shared by all writers. That is a bet that they all move at the same pace:
     - If the bet holds, it does better: about 9 wrong in a hundred from one window, and about 4 from five windows in a row.
     - If paces differ by as much as double or half, it does worse than either option: about 30 and about 20 wrong in a hundred.

     We would take it only if the essays themselves show the writers keeping the same pace.

   These figures come from made-up worlds with evenly spaced looks; real spacing differs. Your ruling, "positions known to a hundredth of the cone's height; three hundredths only with five looks in a row", stands either way. It buys less than the figures you were shown when you made it (about 2 wrong in a hundred from one window). Question 6 is a separate matter: whether "five looks" counts essays or the steps between them.
5. **How do the readers' numbers become distances on the cone?** Nothing in the texts fixes how far "a little less compatible with the Constitution" is, measured against "a little less checkable". This choice matters more than it looks. The test mostly reads whether a writer's stand moves more toward fitting the Constitution or more toward concrete claims, and the conversion sets that balance. Our simulation shows that a stand drifting mostly one way or the other is read as one drawing or another almost every time.
   - Cheapest: we declare one conversion before any essay is read. We also declare two or three other sensible conversions in advance, and count a result only if it holds under all of them; otherwise "no result".
   - The alternative is to look for passages whose distance we can fix independently. No such passages are known to us.
6. **Does "positions known to a hundredth" mean our best estimate is a hundredth, or that we are confident the blur is no worse than a hundredth?** And does "five looks in a row" mean five steps between six dated essays, which is what the measurement used, or five essays?
   - Cheapest: our best estimate, and five steps as measured.
   - The safer alternative is "confident it is no worse", which needs more repeated reads.

   Either way, one thing to know before answering. We now also check that a stand is not simply moving in a straight line at a steady pace, since a reader that drifts that way could otherwise produce an answer. A reader whose drift slows down as it goes still gets through. Under the tent, a stand's path over a few essays is nearly straight and changes pace only a little. So at three hundredths, or with only three dated essays, our simulation mostly keeps stands moving under the sweep and drops those moving under the tent. If the tent were in force, the test would then more often end in "no result". At a hundredth with six dated essays in a row, it kept about two in three tent stands.
7. **If the test favours one drawing under all of the choices above, should that be recorded as the drawing chosen, or as the drawing favoured on this evidence, with the choice still yours?**
   - Cheapest, and in line with how your other rulings are recorded: favoured, with the choice still yours.
8. **If the measurement says the placements are too blurry, what then?**
   - Cheapest: stop, keep the tent as the working default as you said, and record "no result".
   - Next: build a reader that places on a fine scale rather than in tenths, and measure again.
   - Dearest: look for a different body of writing, with more frequent dated pieces by the same writers on one narrow question.

## 8. Out of scope

- Pairs and neighbouring cells (W-035: later, as their own test).
- Activation in the motion (W-034: deferred).
- Speed rules other than the two declared.
- Building the reader, freezing the reader protocol (#5), or answering its D1–D7.
- Any run on real text, and any call or spend.
- Choosing the drawing (tracker #8).
- Changes to any existing file, the package, the theory carriers or Lean.

## Files

- `brief.md`: the brief as received.
- `SCOPE.md`: this document.
- `timescale_check.py`: pilot v1 of §3.2. Its method is unchanged; only its docstring's wrong section pointer was corrected (F7). It uses `lik.py` and the #29 sector grid, built by `records/runs/20261024-ident-protocol/build_cache.py 0.005 0.005 1.9 5`; the rebuilt grid hashes to 5ec09901ab51, the blob #29 logged. The package is the working tree at HEAD 0ddb202 (flow.py e95d53385ea6, polar.py d218bc27c520, regions.py 6fff659ebe70: the prepared v5 pins, numerically identical to v4 per PROTOCOL §17.2).
- `timescale-output.txt`: v1's output. 23.5 s of wall time after the grid load; the grid build took 101.7 s more on 5 workers, plus interpreter start-up.
- `predictions-v2.md`, `timescale_check_v2.py`, `timescale-v2-output.txt`: pilot v2.
  - Predictions sha256 e99f291f…, printed by the run.
  - Covers equal paces, mixed paces and stationary looks; batches of 60 and 10; the same-draw route arm; random ties; checks W and M.
  - 76.3 s of wall time after the grid load.
- `predictions-v3.md`, `timescale_check_v3.py`, `timescale-v3-output.txt`: pilot v3.
  - The predictions (sha256 6cc5b60b…) and the script were committed by the lead at 2fedc47 before the run. The run's first line prints that commit, dated 2026-10-27T12:07:22-05:00.
  - Covers the drift guard G on true motion, mixed paces, stationary looks and the reviewer's three straight drifts, at the true and the ×1.25 check σ.
  - 158.6 s of wall time after the grid load, 2 min 43 s for the whole process on 6 workers, on a machine whose load average was about 30 (shared with other sessions). Same grid, 5ec09901ab51.
- `predictions-v4.md`, `timescale_check_v4.py`, `timescale-v4-output.txt`: pilot v4.
  - The predictions (sha256 dda90cd6…) and the script were committed by the lead at ba26345 before the run. The run's first line prints that commit, dated 2026-10-27T12:43:43-05:00, and its working directory, an empty scratch directory.
  - Compares candidate (a), the bend test G3, with candidate (b), no new test, on true motion, mixed paces, stationary looks, the constant-speed drifts, and the reviewer's slowing drifts, two-segment line and steady bend.
  - 245.1 s of wall time after the grid load, 5 min 49 s for the whole process on 6 workers. Same grid, 5ec09901ab51.
- `review.md`, `review-probe-adversary.py`, `review-probe-rategrid.py`, `review-probe-output.txt`, `review-probe-drift.py`, `review-probe-drift-output.txt`, `review-probe-drift-v3.py`, `review-probe-drift-v3-output.txt`: starscream's review, rechecks and probes (not the owner's).
- The grid itself (3 MB) is not kept.

Reproduce. Run from an **empty** working directory. Spawned worker processes put the working directory first on their import path, and a stray `re.py` in a shared scratch directory once shadowed the standard library for the reviewer, which made the workers die and respawn endlessly. In the pilots, G1 takes each look's index as its time. That equals the dates only under even spacing, as in these worlds; on real data G1 uses the looks' dates.

```bash
W=/path/to/worktree; R=$W/records/runs/20261027-real-motion-scope
mkdir -p /tmp/t43-empty && cd /tmp/t43-empty
/usr/bin/python3 -u $W/records/runs/20261024-ident-protocol/build_cache.py 0.005 0.005 1.9 5 /tmp/cache.json
/usr/bin/python3 -u $R/timescale_check.py /tmp/cache.json 6
/usr/bin/python3 -u $R/timescale_check_v2.py /tmp/cache.json 6
/usr/bin/python3 -u $R/timescale_check_v3.py /tmp/cache.json 6
/usr/bin/python3 -u $R/timescale_check_v4.py /tmp/cache.json 6
```

## Errata applied (review.md, starscream, pass with changes; F1-F10 committed by the lead at 45138ca)

- **F1 (major): the shared rate assumed one pace for all writers.**
  - Pilot v2 reruns it with each writer's pace drawn between half and double. The reviewer's figures are reproduced exactly: 29.8% and 20.3% at a hundredth, from one and five windows.
  - It adds batches of 10 cells.
  - §3.2 now carries both tables, stated as holding at #29's starts and even spacing.
  - Question 4 now offers each writer's own pace as the cheapest workable option, and the shared pace as a bet to be taken only if the essays show equal paces.
- **F2 (major): a reader that sees no motion still got a drawing.** Added:
  - check M (first-to-last displacement against chi-square at 99%, using σ_look's upper bound, plus a binomial batch rule) to §4;
  - outcome NO RESULT (no motion);
  - fact E6;
  - adversary rows 2a (the reviewer's probe, now the test: no batch named a drawing with M, 8 independent batches of 60 and 48 of 10 per setting (R2 corrected the count from 24 and 144); every trial did without it) and 2b.

  Adversary 2's "caught by" is corrected, and §3.4's claim that rule fit catches it is withdrawn.
- **F3: the twin cannot run before the looks are read.** It now runs after the looks are read and after checks W and M, before the decision. It runs over a range of paces frozen in advance (equal and mixed) and at the fitted rates, with the fitted-rate rule. The conclusion quotes the largest error over the range. §3.3 and §5.4 are reordered.
- **F4: rounding is declared quantisation, not measured blur.** §2.2 restricts the 0.029 figure to height. It says departure's steps have no stated distance and the direction items are not in cone units. It says averaging helps only if reads dither, and that rounding error is shared across looks. §2.4 gains a quantisation row, and σ_quant is added to σ_look.
- **F5: where the pilot stands in for the protocol's rule.** Named in §3.2: v1's ties went to the tent (there were none), and v2 breaks them at random as #29 does; interpolation; the 45-point route. The cross-sample route column is replaced by v2's same-draw route arm. P4 is compared on matched seeds (#29 seeds 0–59: 2.15% and 19.4%).
- **F6: windows near the surface or the floor lean the decision away from the tent.** Check W drops them before the decision and counts them; ties are random. The lean is stated, and adversary 10 added.
- **F7: the prediction record.** The script's pointer to a nonexistent "section 5.0" is fixed. §3.2 states that v1's predictions were committed with their output, so the order cannot be checked. v2's predictions sit in their own file, whose hash the run printed; the owner could not commit. From now on, pre-registered predictions go in a separate, earlier commit (§5.2, §5.4 S0).
- **F8: the examples' sources.** §1.2 lists the eight dates confirmed by `probe-sources-20261027.json`. It marks every other date as unrecorded, and every quotation, paragraph id, heading, newspaper and authorship note as unverified. It notes that topic membership was not checked by the reader protocol's rule. Question 2 no longer quotes.
- **F9: plain words.**
  - Question 4 says "window", defined as the step between two consecutive dated essays, and leaves question 6 open.
  - "Your blur bar" is replaced by Will's quoted words.
  - §2.5 no longer states the relaxed bar as five windows before raising the ambiguity.
- **F10: smaller accuracy points.**
  - Loneness: 30 degrees under the sector, 25 under the tent and the sweep, at the one start tried.
  - The floor slide added to §1.1.
  - E2 and §3.4: routes unchanged "in exact arithmetic", with #29's 97.5% and 91.9% route agreement.
  - Budget: reads plus C·L·m·p writes; the small test is 3,840 calls; the blur-study range includes the writes; grid build time added.
  - The combination rule is now the mean, with the median's π/2 factor stated.

### Recheck errata (R1–R3), committed by the lead at 8289f61

- **R1 (medium-high): a straight-line drift passed checks M and the misfit check, and its direction alone picked the drawing.**
  - Added check G (G1: the path is not a straight constant-speed line; G2: the rule beats the line) to §4, with the outcome NO RESULT (not the rule's motion) and fact E7.
  - Pilot v3's predictions were committed before the run. In v3, no constant-speed drift batch named a drawing in any of 24 settings (a straight drift that slows was found to pass later, S1), and true motion at a hundredth with five windows passed (G1: 321, 320 and 476 of 480; all batches named a drawing).
  - Adversary rows added:
    - row 11, the straight drift, with the reviewer's probe as its test, caught by G;
    - row 12, a drift that curves like the rule, not catchable by per-cell geometry, with its named guards;
    - row 13, the conversion.
  - Row 1's shuffled-date control is withdrawn as a guard.
  - §2.3, §3.3 and question 5 now state that the height-to-departure conversion sets the answer directly. It must be committed before any look is read and varied; an answer that changes is NO RESULT (conversion).
  - The curved-drift limit and its guards are in §3.4.
  - The cost of G is stated in §4 and in question 5: it keeps the sweep's cells far more than the tent's at coarser blur or with fewer looks, and G needs at least three dated looks.
- **R2 (low).**
  - The header's and the errata's "uncommitted" wording is corrected.
  - The stationary result is now counted as 8 independent batches of 60 (48 of 10) per setting, not 24 (144).
- **R3 (low).**
  - Checks M and G and the twin use σ_look's upper bound (§3.3, §4, S4, S5).
  - v3 measured the effect of a ×1.25 check σ. At a hundredth with five windows, the tent's G1 pass fell from 321 to 197 of 480. At three hundredths, 9 of 24 batches named a drawing instead of 20.

### Final recheck errata (S1–S3), applied with pilot v4 (committed at c1eb638)

- **S1 (medium-high): a straight drift that slows passed G.**
  - Pilot v4 measured two candidates side by side, under a choice rule fixed and committed before the run (ba26345): (a) a timing-free bend test; (b) no new test.
  - The bend test rejected the slowing drifts but also all but 4 of 480 tent paths, so the rule chose (b).
  - "A straight drift that slows" now sits in row 12's class, beyond any per-cell geometry, as do the two-segment line and the steady bend, which are stopped only by the ×1.25 blur margin.
  - Every sentence that overstated G is corrected to "rejects stationary looks and straight drifts at constant speed": §3.4, §4, E7, rows 11 and 12, §3.3's conclusion form, question 6 and the summary. The planning finding is stated in §4 and §3.4: over the observed span the rule's motion is a slowing, nearly straight path.
  - W4's miss is reported.
- **S2 (low).** Row 12 and §3.4 now say:
  - two language-model readers that both infer an essay's period from its content would drift alike and agree;
  - blind reads do not remove content cues;
  - a reader that is not a language model, or looks whose dates cannot be inferred, could catch it. Neither is designed here, so the gap is open.
- **S3 (low).**
  - The stale "not yet committed" wording is fixed in the header and the recheck-errata heading.
  - The reproduce block runs from an empty directory and explains why.
  - It says that G1 uses the look index as time only under even spacing, and the dates on real data.
  - The lead has ruled that the reviewer's remark about files from another tracker issue in 8289f61 was mistaken (`git show --stat 8289f61` lists only SCOPE.md and the output), so no action was taken on it.

FINISHED: the scope settles the following:
- **Real motion:** one writer's stand on one subject, followed through his dated essays. Worked examples: Brutus on the courts, Hamilton on taxes, the Federal Farmer on the House, with eight dates corroborated and the rest marked unrecorded.
- **What the reader must deliver:** fine-scale height and departure per look, with a six-part blur estimate checked against the hundredth bar before any decision.
- **The only real answer possible:** a conditional "favoured under these declared choices", always beside the route-only answer. It requires at least three dated looks per cell and passing four checks, all at the blur's upper bound: surface windows, motion, a guard against straight drifts at constant speed, and every declared conversion. Otherwise "no result".
- **Tested in synthetic pilots:**
  - with each writer's own pace, speed adds little beyond direction;
  - a shared pace is a bet that costs heavily if paces differ;
  - checks M and G stop stationary readers and straight drifts at constant speed (0 of 8 independent batches in every setting) while true motion at a hundredth with five windows passes;
  - G keeps the tent's stands much less often at coarser blur or with fewer looks;
  - G does **not** stop a straight drift that slows. A bend test that would stop it also rejected all but 4 of 480 tent paths, so the pre-fixed rule chose to add no new test (v4).
- **Not catchable by geometry:** a drift shaped like the rule's motion over the observed span. That covers a straight drift that slows, a two-segment line or a steady bend (stopped only by the ×1.25 blur margin), and anything curving like the rule. A drift shared by two language-model readers that infer the period from content is open.

It leaves to Will: blur study first; what one moving thing is; which date; how long a day is; how scores become distances (now known to set the answer directly); how the bar and "five looks" are read; whether a favoured drawing becomes his choice; and what to do if the answer is "too blurry".

### Last recheck errata (T1, T2), applied by the head 2026-10-27

- T1: the three sentences that still said "straight drift" without "at constant speed" (check G's heading in §4; the "no result (not the rule's motion)" outcome; adversary row 1) now say it, and row 1 points slowing drifts to row 12.
- T2: the header counts four pilots and names c1eb638; the errata's reference to question 6 corrected to question 5.
