# Design note: anchors and a per-reader calibration against a shared squeeze (tracker #77)

```text
tracker: #77   owner: quintus-prime   reviewer: starscream (review.md, c3cc16b)
written: 2026-10-27, worktree obelisk-head-handover-a8d468 (brief at HEAD 90b49ed; HEAD 33c82f9 when written)
status: a DESIGN note and a declared synthetic simulation (anchors77.py, predictions.md). Nothing is adopted.
  The reader protocol (records/runs/20261022-ratification-reader/PROTOCOL.md v3.7, awaiting Will) is not edited;
  where this note proposes a change to it, the change is for the head and Will. #50's and #73's folders are not edited.
inputs read: #73 RESULTS.md (§4.4) and review.md; #69 PRIOR-ART.md §(b); PROTOCOL.md v3.7 §2-§5.3; #50 BLUR-STUDY.md
  (step P) and DESIGN.md §4, §6; theory/CURRENT-POSITION.md (height and departure)
revised: after the run (results at b88c376) and starscream's review (c3cc16b, review.md: pass with changes, 8 findings);
  the changes are marked [M#] / [L#]; no rerun. Figures marked "reviewer's probe" come from review-probe-*.py in this
  folder (not committed before the run, not part of the frozen design)
```

## 0. The picture

Think of a reader as a ruler laid against the cone. #73 showed that what matters most is not where the ruler starts
but whether its two scales agree: if every distance from the surface comes out 10% short while heights come out right,
every observed direction of motion turns about two and a half degrees downward, and the tent and the cone-hanging
drawing are only about three degrees apart. A second reader catches that only when the squeeze also moves the
average placement (a squeeze pulled toward the surface does; one centred in the middle of the writers mostly does not).

Calibration is the old remedy: show the reader a few passages whose places are already known, see where it puts
them, and correct everything it reads by the straight line that maps its readings back onto the known places
(JCGM 100:2008 §3.2.3, "a correction ... or correction factor ... can be applied"). Before: the reader puts a passage
known to sit at distance 1.2 at 1.08, and one known to sit at 0 at 0. After: every distance it reports is divided by
0.9, and the squeeze is gone, up to the noise in those few readings.

The whole question is the word **known**. This note separates three kinds of place:
1. places known **by design**, from the theory and the rubric, without any reader;
2. places fixed **by restriction**: a number we declare for a passage before anyone reads it, arbitrary but the same
   for every reader and session (King et al. 2004, p.199: "since their values are arbitrary, we make the identifying
   restrictions");
3. places fixed **by a reader**: the mean of some reader's own readings (as #50's step P does for the Confederation
   anchor).

Only the first removes a reader's error relative to the cone. The second removes each reader's and each session's
difference from a shared, declared scale. The third imports that reader's own error into everyone pinned to it.

## 1. Places known by design

**K1. The 1787 text, at departure 0.** Each topic's provision unit, presented as "A proposal that the reference text
contain the following: {anchor text}" (PROTOCOL §5.3), holds within A as written. The theory says zero departure is
full compatibility and departure is distance beyond the surface, d = r − (1 − h) (CURRENT-POSITION.md, the height
and departure paragraphs); the rubric scores it 0 under both D7 options. So its departure is known without any reader:
const-p025 (T1), const-p036 (T2), const-p042 (T3), const-p067 (T4), const-p004 (T5). [L5] "Known by design" here
means known **given the protocol's declared reading of departure** ("can the claim be held together with A as
written", d = score; PROTOCOL §4 marks it "declared, not adopted"). Under that reading it is close to a tautology and
much stronger than a restriction, but it rests on the reading, not on the theory alone. Three limits:
- **It gives departure's zero and nothing else.** All five sit at the same departure. Their heights are not known: how
  falsifiable a provision is, is a reading.
- **It may be read by recognition.** A reader can score it 0 because it recognises A's own words, not because it
  measures compatibility. Then the anchor shows the reader's zero for recognised text, not for the unrecognised
  passages that are the stands. King et al. call the needed assumption "response consistency" (p.194). It can be
  checked, not assumed (K2).
- **It sits at the end of a bounded scale.** A reader that cannot score below 0 reads it with a one-sided error: every
  slip moves it up. A squeeze centred in the middle (#73's reviewer case) pushes the reader's own zero below its floor,
  where the anchor cannot show it. The simulation measures both (the I readers).

**K2. A verbatim restatement of a provision, written by someone else.** If a passage repeats a provision word for
word and adds nothing, its departure is 0 by the same argument. None in the probe set is exactly verbatim:
**b14-p001** is a near-verbatim quotation of const-p069 ("not word for word", #44; quotation share 0.83), **f44-p018**
of const-p082 (three punctuation differences; 0.98). Each added or changed word is a reading, so these are "expected
0", not known 0. Their use here is not as further scale points (they sit at the same place as K1) but as the check of
K1's limit: if a reader scores the 1787 anchors 0 and these 1 or 2, it reads A's text by recognition, and K1 does not
fix its zero for ordinary passages. Their high quotation share also confounds them with a quotation reader (PROTOCOL
§5.3, restatement contrast); that confound does not matter for a zero check.

**K3. Heights: nothing.** The theory names two heights, 0 (the material end) and 1 (A, the apex, which no cell
occupies; W-020). No passage is known to sit at either. The protocol's "0 = concrete, checkable claim about fact" and
"9 = principle or definition no observation could overturn" (§4), mapped by h = s/10, are the protocol's **declared
reading**: a passage written to be a pure dated report sits at score 0 by that reading, which is a restriction, not
the theory. A's own text, presented as a proposal, is a cell at h ≤ 0.9 and not a placement of A (A13).

**K4. A second departure: nothing.** The theory does fix that height and departure are measured in one unit (unit
height, base radius 1, 45° sides), so the ratio of the two scales is not free in the cone. But no passage has a known
departure other than 0 in that unit. The Confederation anchors are expected at "d ≥ 2" steps under option 2 and
"d ≥ 3" under option 1: a range on the reader's step scale, and the steps have no cone size (#50 DESIGN §6:
"No conversion exists").

**So by design there is one number per topic: departure's zero.** It fixes departure's shift, per reader, session and
topic. It fixes no scale, and nothing about height. One consequence is useful on its own: with departure's zero fixed,
a squeeze centred in the middle becomes a squeeze pulled toward the surface (the shift part is removed, the scale part
stays; predictions.md E-3). #73 found the centred squeeze the worse case for the decision (wrong drawing wins at every
group size) and for a second reader (flagged in only 33-56% of groups), and the anchored one milder (a coin toss) and
always flagged. That reading comes from #73's tables; this study does not rerun the decision.

## 2. Places fixed only by restriction

- **R1. The Confederation anchors** (aoc-p19 T1, aoc-p03 T3, aoc-p21 T4, aoc-p08 T5). Declare a departure value for
  each before any read, the same for every reader and session (King's θ2 = 1). T2 has none (aoc-p24 was dropped in
  v3.3), so T2's departure has no second point.
- **R2. The amendment anchors** (bor-p02, bor-p07, bor-p10), expected 0-2. Their expected range overlaps both ends, so
  they serve better as order checks (1787 ≤ amendment ≤ Confederation, as #50 DESIGN §4 uses them) than as scale
  points. Restricted to a declared value, they would give T3 and T4 a third point.
- **R3. Height anchors.** The protocol has none. Two or more passages would be chosen and verified like the probes,
  each with a declared height score (for example one near the concrete end and one near the principle end), before any
  read. The height rubric does not depend on the topic, so in principle height anchors can serve every topic; in
  practice each call shows a topic's provision text, so each height anchor must be assignable to a topic or be shown
  with a fixed one.
- **R4. The 1787 anchors' heights** could be restricted too, which would give height a point in every topic at no
  extra calls.

**What restriction buys.** Every reader and every session is put on one declared scale. A reader that squeezes
departure against height **more or less than the other readers, or more today than yesterday**, is corrected. This is
what King et al.'s method targets: differences in how respondents use the scale (p.199).

**What restriction cannot buy.** A distortion common to every reader relative to the cone is absorbed into the
declared values (PRIOR-ART §(b), the M2 note on King). In particular the ratio of departure's unit to height's unit,
which #73 found decides the test, is then set by the declared values and the declared conversions (h = s/10; some
departure-step size). Anchors make that ratio **the same for every reader**. They cannot show that it is **the cone's**.
For real text, the ratio is a declaration, with the standing of W-030's synthetic law (a choice we label ours), and
its error relative to the cone is exactly #73's shared squeeze. The simulation's arm C5 shows the arithmetic: a
declared position 10% off passes into every calibrated placement unchanged.

**Contrast with #50's step P.** PIN-2 sets the Confederation anchor's target at the present reader's step-1 mean: a
place fixed by a reader. That costs twice. It carries the present reader's re-read noise (the floor near 0.05, from
0.079/√3, which no replicate run can see), and it carries the present reader's own squeeze into every reader pinned to
it (arm C3). A declared number has neither cost; its price is that the unit is arbitrary, which it was anyway.

## 3. How a per-reader linear calibration would be estimated

- **Model.** For each reader and session, and for departure each topic, a reading is y = a + b·x + noise, with x the
  anchor's known or declared place, separately for height and for departure. Fit a and b by least squares on k reads
  of each of m anchors; correct every reading by (y − a)/b. With two anchors this is King et al.'s formula,
  μ = (y − z1)/(z2 − z1), scaled to the declared values.
- **Departure:** x = 0 for the 1787 anchor (by design), the declared value for the Confederation anchor (restriction),
  optionally the amendment anchor (restriction). **Height:** at least two restricted height anchors.
- **Height is calibrated even if no height squeeze is suspected.** The analyst cannot know height is clean, and
  calibrating it adds its own noise to the ratio of the two scales (the S0 rows of the simulation show that cost).
- **How precise.** To first order the leftover ratio of departure's scale to height's, ρ, has
  sd(ρ − 1) ≈ σ · √(1/(f² k S_d) + 1/(k S_h)),
  with σ the reader's per-read noise, f the squeeze, and S_d, S_h the anchors' spread (the sum of squared distances of
  the m anchor places from their mean). Reads needed for a 95% bound of 3%: k ≈ (1.96/0.03)² σ² (1/(f² S_d) + 1/S_h).
  So the reads needed grow with the square of the reader's noise and fall with the square of the anchors' spread; the
  centre of the squeeze does not enter, and its size enters only weakly, through f in the departure term [L1].
- **How many anchors.** For a fixed number of calls, two anchors at the ends of the stands' range give the most
  precise straight line. A third in the middle adds calls and no precision on the scale (its spread term is zero); it
  does narrow the leftover shift a little, through the intercept's 1/(km) term (run: 95th percentile 0.009 → 0.007 at
  k = 3), about a wash per call [L2]. Middle anchors earn their calls on the scale only by testing straightness (lack of fit) and by letting two disjoint anchor sets check each other,
  the check Gagnon-Bartsch and Speed (p.4) ask for because judging a correction on the controls it was fitted to is
  circular.
- **Where the anchors sit.** They should span the stands' range. #73's stands' first looks run from departure about
  0.05 to 1.45 (q10 0.29, q90 1.15) and height 0.40 to 0.85; later looks go lower and nearer the surface. A narrow
  span (the simulation's departure 0 to 0.4 and height 0.4 to 0.8) multiplies the reads needed by about 6
  (closed-output.txt: 11.9 against 2.1 reads per anchor at σ = 0.01).
- **Which unit is calibrated.** The distortion #73 studied is the reader's own, shared by every stand it reads. So the
  calibration is per reader; per session as well if the reader drifts, which re-reading the same anchors each session
  shows (these re-reads are Gagnon-Bartsch and Speed's negative controls: their true places do not change); and, for
  departure, per topic, because departure is read against the topic's provision and the 1787 anchor is per topic.
- **How the reads are made.** k fresh, blinded calls per anchor, interleaved with the stands in the frozen dispatch
  order, so that the anchors share the session's conditions; not a block at the start.
- **For a pairwise reader** an anchor's read is its fitted place in one run, so k reads are k runs. The anchors ride
  along in each run, at about c/2 extra calls per anchor per run (c comparisons per passage). The per-read noise is
  then #50 v2's per-run placement error: about 0.10 at 8 comparisons per passage, 0.07 at 16, 0.05 at 32 (scale units,
  RESULTS §12.2). That is why 0.05 and 0.10 are on the simulation's grid.
- **Call cost for the present reader** (one call reads every axis): k × (number of passages) per reader, session and
  topic. #50's step 1 already reads each Set A anchor 5 times (k = 5): three anchors in T4, two in T1.
- **[M1] The layout decides the cost.** The run's layouts let each passage serve as **both** a height anchor and a
  departure anchor (wide: one passage at height 0.1 and departure 0, one at height 0.9 and departure 1.2), so m = 2 is
  two passages. Provision texts are unlikely to sit at those heights. The layout this note proposes (§6) has
  **separate** passages: two for departure (the 1787 text and the Confederation passage), two for height. By the
  formula, for a reader at #73's blur (σ = 0.01): height passages at 0.1 and 0.9, about 2 reads each, so 3 reads × 4
  passages = 12 calls; height passages inside the writers' height range (0.40 and 0.85), about 5 reads each, 20 calls;
  at 0.45 and 0.80, about 8 reads each, 32 calls. The run's 6 calls hold only for two passages each carrying a declared
  height near 0.1 and 0.9 and a declared departure at the two ends of the range.
- **The calibration's own uncertainty belongs in the bar.** JCGM 100:2008 (Note to §3.2.3): after a correction the
  systematic effect's expected value is taken as zero, but the correction's uncertainty still counts.

## 4. What no anchor can fix

- **(a) A squeeze that varies with place.** Example: distances squeezed by 20% right at the surface and not at all far
  out. A straight-line calibration fits the anchors and leaves the curve. Near the surface the leftover squeeze is
  close to the original; far out the line over-corrects a little. More anchors can **show** the curve (lack of fit, if
  the reads are precise enough) and could fit one, only inside their span and only where they are dense. Near the
  surface, where the cone-hanging drawing's cells end up, that needs anchors near the surface, and the only place
  known there by design is 0 itself. Arm C1.
- **(b) A reader whose error is not a straight line.** A reader that scores in whole steps rounds; one that cannot go
  below 0 or above 9 is clipped. Both make the anchors' own readings biased by a fixed amount that more reads do not
  shrink, unless the reader's slips are large enough to dither the steps (#50's present reader, half a step, nearly
  does). Restriction can place the anchors on whole steps, but the reader's squeeze moves them off. The 1787 anchor,
  at the floor of departure's scale, is the one most exposed. Arms I0.5 and I0.1.
- **(c) A bias shared with the anchors' own reads.**
  - (c1) The anchors' places were set from a reader's readings (step P's Confederation target). Calibrating that
    reader, or any reader that shares its squeeze, against them removes nothing. Arm C3.
  - (c2) The reader treats the anchors differently from the stands (it recognises A's text, or the anchors are written
    differently from the debate's paragraphs). The calibration corrects the anchors' scale, not the stands'. Arm C4
    ran only the harmless direction (stands squeezed, anchors not: the squeeze passes through, 0.900, and the anchors
    look clean). [M2] The reverse is harmful: if the reader squeezes the anchors by a tenth and reads the stands
    correctly, the correction **adds** an 11% error (reviewer's probe: 1.11; by the equations the leftover is the
    stands' factor over the anchors' factor), and the anchors' own slope test flags a squeeze in every replicate. From
    the anchor readings this is indistinguishable from the case where the correction is right.
    **Under the protocol's rubrics this is the normal condition, not an edge case.** Every departure anchor (1787,
    amendment, Confederation) is a short provision text presented as "A proposal that the reference text contain the
    following", KIND recommend by design (PROTOCOL §5.3); most stands are argumentative paragraphs, KIND describe. Under
    D7 option 2 both are scored for compatibility, but with different guidance; under D7 option 1 recommendations are
    scored by the size of the change they ask for and descriptions by compatibility, so the anchors calibrate a scale
    the stands are not scored on. The proposed height anchors (a dated factual report, a pure principle) differ from
    the stands in form too.
    **What would show it, and what exists.** The near-verbatim restatements (b14-p001, f44-p018; quotation share 0.83
    and 0.98) do not: a reader that recognises A's words recognises them too, so they check the zero only for
    recognisable text and say nothing about ordinary paragraphs. What would show it is a passage with a declared place
    that is an **argument in the stands' own form, not a quotation**. No such passage has a place known by design. The
    nearest that exist are the protocol's ordering probes (PROTOCOL §5.3; probes.jsonl), KIND describe, quotation share
    0.00-0.17: argued but accurate descriptions written down as expected at 0 (ff2-p003, f81-p021, f44-p019, f44-p014,
    with the plain ff15-p005, f81-p015, ff4-p006) and contested constructions expected at 1 (pamin-p057, lm-p120,
    f81-p020, b5-p004, f33-p002). Declaring their places would make them describe-rubric anchors at departure 0 and at
    the first step, read in the stands' own form. Their places are the protocol owner's expectations, not known: six of
    the seven expected-0 probes have a stated route to 1, and the protocol's own design estimate (PROTOCOL §5.3, from guessed
    rates) gives a working reader only about a 0.28 chance of passing the ordering test on them. They give departure only (nothing comparable exists for
    height), they reach only the bottom of the scale (0 and 1 steps), and some are paragraphs of possible motion cells
    (BLUR-STUDY §2's flag on probes), so using them as anchors needs the same care. With them, the check compares the
    calibration from the provision anchors with the reader's placement of argued paragraphs at declared places; a
    disagreement shows the two kinds are read differently, an agreement shows it only at the bottom of the scale.
  - (c3) The declared place is wrong relative to the cone. It passes into every corrected placement unchanged. Arm C5.
  - (c4) A distortion shared by every reader and by the anchors: removed only relative to the declared scale (§2).
- **(d) Drift between anchor reads,** unless the anchors are re-read in every session the stands are read in.

## 5. What the simulation adds, and what follows from the equations alone

For a straight-line squeeze, anchors at places known exactly, and Gaussian reading noise, least squares is unbiased
and everything about the leftover follows from the formula in §3; the leftover does not depend on where the squeeze is
centred, and with the same noise draws a squeeze about the middle and one about the surface leave the **identical**
leftover (predictions.md E-1). So for those rows the run checks the implementation and gives the exact tail of 1/b,
nothing more. Its content is elsewhere: the step-scoring readers (rounding and the floor at the 1787 anchor), the
curved squeeze, the three ways a bias is shared with the anchors, the leftover shift at #73's stands' placements, and
what the anchors' own tests (slope and straightness) would show. Design and mappings: anchors77.py's docstring and
predictions.md §0.

## 6. Proposal for the blur study (for the head; not adopted; numbers filled in after the run)

1. **Restrict now.** Before any read, declare a departure value for each Confederation anchor and replace step P's
   PIN-2 target (the present reader's mean) by it. Keep the amendment anchors as order checks. [L5] The value depends
   on the D7 option (expected d ≥ 2 under option 2, d ≥ 3 under option 1), which Will has not decided: declare one
   value per option, or declare after his answer.
2. **Add height anchors [M1].** Two new passages, chosen and verified like the probes, with declared height scores
   **near the two ends of the height scale** (a dated, checkable report of fact; a principle no observation could
   overturn). Cost for a reader at #73's blur: four passages × 3 reads = about 12 calls per reader, session and topic.
   If such passages cannot be found and the height anchors sit inside the stands' height range (0.40-0.85), about 5
   reads each, 20 calls (8 reads, 32 calls, at 0.45-0.80). Declaring the 1787 anchors' heights instead adds no
   passages but puts the height anchors wherever the provisions happen to sit.
3. **Spread the anchors over the stands' range,** not the middle of it.
4. **Re-read the anchors in every session,** interleaved with the stands; k from the formula for the reader's
   measured noise and the layout chosen. [M3] For the present whole-step reader, no k reaches 3% in the simulation: the
   floor at the 1787 anchor leaves a fixed error (mean leftover 1.023 on the wide layout under a stretch centred in the
   middle, which does not shrink with reads; about 4.8% at the 95th percentile at 70 reads, by the formula). Those
   figures assume a departure step of 0.1 cone, a simulation mapping; the protocol's 0-4 scale has no cone size, and
   with about four steps across the stands' range the reads needed on the distance term are about nine times as many (two to four times in total, since the height term is unchanged) and the floor bias
   about three times larger; and the 0-4 scale tops out at 4, which would clip a Confederation passage declared at or near 4, a ceiling the simulation does not have. Meeting 3% needs a finer reader.
5. **Check the zero, and say what it cannot show [M2].** Read the near-verbatim restatements (b14-p001, f44-p018)
   beside the 1787 anchors; if they differ, the 1787 anchor fixes only a recognised-text zero. If they agree, that does
   not show the reader treats ordinary paragraphs alike. For that, declare places for the ordering probes (argued
   descriptions at 0, contested constructions at 1; §4 c2) and compare; they are the only argued passages with a
   written-down place, and none has a place known by design.
6. **Report the calibration's uncertainty inside the bar,** and state that the ratio of the two scales in cone units
   is a declaration that no anchor tests.

tracker #77.
