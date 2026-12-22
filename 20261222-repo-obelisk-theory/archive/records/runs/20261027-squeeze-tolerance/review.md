# Review: squeeze tolerance of the pooled decision (tracker #75)

Reviewer: starscream (independent; owner ratchet). 2026-10-27.
Reviewed commits: **33c82f9** (brief.md, predictions.md, squeeze75.py, precheck files) and **4648753** (RESULTS.md,
results75.json, run-output.txt, check75.py, check-output.txt, start/time files). Working tree clean in the run
folder when reviewed. Reviewer scripts and outputs are in the session scratchpad, not in the repo:
`rev75_probe.py`, `rev75_probe_output.txt`, `rev75_joint.py` (run from empty scratch directories, 3 workers).
Since copied into this folder at the lead's request as `review-probe-rev75.py`, `review-probe-rev75-output.txt` and `review-probe-joint.py` (reviewer scripts and output; not committed in advance of the run or the review).

## Verdict: pass with changes (7 findings)

The run is sound and honestly reported. The predictions came before the run, the four gates match, the machinery is
the one that was declared, and three cells I reran came out bit-identical. Every number in the tolerance table is
what results75.json says. The changes needed are in what the result is used for: the drafted pick and the line for
Will. Findings F1 and F2 should be fixed before the head puts the question to Will. The rest are corrections of
wording and scoring.

## What I checked and reproduced

1. **The predictions came before the run.** predictions.md and squeeze75.py were committed at 33c82f9 at
   19:35:45 CDT, and the run started at 19:35:55 (start-time.txt). The run printed HEAD 33c82f9, predictions.md
   sha256 `f380babf…48c` and "last committed 33c82f9". The file's current sha256 is the same. squeeze75.py has git
   blob e57529a0 both in the precheck (HEAD 90b49ed, predictions MISSING) and in the run, and it is unchanged at
   4648753. The precheck printed only gate match/mismatch on cells that #64, #73 or the reviewer had already
   published, as disclosed. check75.py was written after the predictions, as disclosed. It encodes §5's rules
   faithfully, apart from F4.
2. **Machinery.** shared73.py is imported unchanged (blob 7856356a, checked by the script and by me). The g_map
   replacement is the #73 reviewer's patch line for line (compared with review-probe-rev73.py). It is installed at
   module level, so spawned workers carry it too, and the dc_dx0.9 gate passing confirms this. The centres are
   0.54 and 0.511, from #73's plan-output.txt line 32 ("mean h 0.511, mean d 0.540"). Groups of 80 are groups 2t
   and 2t+1 of 40 (stands t·80 … t·80+79, the same stands and keys, 25 groups per drawing), as stated.
3. **Gates.** In the run, G-a (base vs #64) and the three G-r cells (anchored ×0.95, ×1.05 and centred ×0.9 vs
   review-probe-rev73.json) are all true, and the precheck agrees.
4. **Reproduction.** I imported squeeze75.py unchanged and reran three cells on #64's keys:
   - **dc_dx0.97** (3%, centred, departure);
   - **d_hx1.05** (5%, anchored, height);
   - **dc_dx0.93** (7%, centred, departure).

   All three came out **identical to results75.json in every field, at every N including 80, for every truth**
   (generation 131 s, 362 s in all).
5. **Tables.** I reran check75.py from an empty directory and its output is byte-identical to check-output.txt.
   The tolerance table in RESULTS §4.1 matches the run's own printout:
   - departure squeezed toward the surface: none / 3% / ≥7% / ≥7%;
   - departure squeezed about the middle: none / none / 5% / ≥7%;
   - height grown, both centres: none / 5% / ≥7% / ≥7%;
   - the other direction: ≥7% in every cell.

   Wherever the rule fails, the tent's own row fails. The Clopper-Pearson bounds are right: 0 of 25 gives 13.7%,
   0 of 22 gives 15.4%, 1 of 25 gives 20.4%. So the caveat that 25 groups of 80 bound the error only below about
   14% is correct, and it is repeated in §1, §4.1, §6 and §7.
6. **Disagreement rates.**
   - At 3% in the binding direction: 10.1–12.4 / 4.0–5.1 / 0–2.0 / 0.
   - At 5% toward the surface: 29.1 / 28.3 / 30.0 / 20.0.
   - At 7% toward the surface: 36.8 / 52.5 / 62.0 / 76.0 (rising). Height ×1.07 stays at 32–37.

   All match. The dated error at 10% about the middle is 72.3 / 73.7 / 78.0 / 76.0, as stated.
7. **Prediction scores.** Recomputed: P1 27/32 (lean 6 held, 3 missed), P2 26/32 as scored (but see F4), P4 111/114,
   P5 70/90, P7 115/117, with the headline held only for departure toward the surface, P8 1.1 points, and P9 16.3 min
   with no cut. The listed misses are the real ones, and the honest direction holds: no miss is hidden.
8. **W-030** is quoted word for word: the `scope` field of theory/APPROVALS.jsonl, checked by string match.
   "Nothing is adopted" appears, and the pick is labelled a draft for the head.
9. **Adversarial case** (run, 6 min with 3 workers): a 7% departure squeeze toward the surface plus a 0.02 shift
   away from the surface (d → 0.93 d + 0.02). **At 40 writers the tent does not count**: 5 of 50 groups wrong
   (10%), and the two answers differ in 26%. At 80 it counts (0 of 25 wrong, differ in 19 of 25). The anchored ×0.93
   alone had 1 of 50 wrong at 40, and the centred one (equivalent shift +0.038) had 7 of 50. So the shift compounds
   as #73's review said, and a 0.02 shift is enough to break 40 writers at 7%. With a 3% squeeze plus the same 0.02
   shift, the tallies are identical to the centred 3% cell: it fails at 20 writers by one group (5 of 99), counts
   at 40 and 80, and has no disagreement at 40. **The drafted pick (3%, at least 40 writers) survives this case.**

## Findings, by severity

**F1 (major; the pick and the question for Will). The pick asks anchors to show something that #77 says anchors
cannot show.**

The drafted pick reads: "demand that the blur study show heights and distances from the surface are on one scale to
within 3%, shown with placements at known places". The question for Will repeats this. But the squeeze this run
measures is the squeeze relative to the cone's own scale, which is the synthetic truth. #77 (b88c376, committed
before 4648753) found three things that bear on this:

- apart from the 1787 text, which fixes only the zero of departure, every "known place" is a declared number;
- anchors put every reader on the declared scale, but "no passage can show that the declared scale matches the
  cone's own";
- calibrating to 3% works for a reader as sharp as #73's blur (6 calls), needs far more reads for noisier readers,
  and does not work for the present whole-step reader (7–8% at best with ten reads, about seventy reads per passage
  otherwise), nor for a squeeze that is stronger near the surface.

RESULTS §6 mentions #77 only as "the separate piece of work". The pick should say three things:

- (a) The 3% that anchors can show is the leftover between each reader and the declared scale.
- (b) Any error in the declared ratio of distance to height counts against the same 3% in full, and no anchor
  reveals it. It is a declaration labelled as ours.
- (c) Whether 3% can be reached depends on the reader. In #77's terms, the present whole-step reader does not
  reach it.

Without these, the question would put to Will a demand that cannot be met as worded.

One supporting point is worth adding. #77 shows that the 1787 zero turns any leftover squeeze into one anchored at
the surface. That is exactly the form in which 5% fails once a disagreement counts as no answer (F2). So it
strengthens the case for 3% over 5%.

**F2 (moderate; the line for Will). "One direction is harmless" holds only for the dated answer on its own, not
under the disagreement pick the head has already drafted.**

I recomputed the counting rule from the committed 3×3 joints with a disagreement counted as no answer (#74's head
pick). In that version a group answers only when the dated and path-alone answers agree, and it is wrong only when
they agree on the wrong drawing (rev75_joint.py). The results:

- **The stretch direction at 7% fails the rule at every group size.** The cone-hanging drawing is answered in:
  - departure ×1.07: 95/200, 48/100, 24/50 and 12/25 groups;
  - height ×0.93: 17/25 at 80;
  - centred departure ×1.07: 20/25 at 80, which fails on the bound.

  At 5% every stretch cell passes at every size. Under the combined rule, the "harmless" direction's tolerance is
  therefore 5%, not "≥7% even at 10 writers".
- **3% passes the combined rule in every form at 20, 40 and 80 writers.** That includes the centred 3% squeeze,
  which fails the dated answer alone at 20.
- **5% fails the combined rule only for the departure squeeze toward the surface, and at every size.** At 40,
  35 of 50 groups answer (70% < 80%). At 80, 20 of 25 answer and the 0-of-20 bound is 16.8%.
- **7% in the binding direction fails at 40** in all four forms.

§7's first paragraph ("the test still names the right drawing at 7%, even with only 10 writers") should add: "but
if a disagreement counts as no answer, the cone-hanging drawing then goes unanswered about half the time, so the
safe limit that way is 5%". The pick itself (3%, at least 40 writers) is confirmed under the combined rule. "At
most one honest group in fifty" holds: 49/50 at departure ×0.97 toward the surface.

**F3 (minor; factual). "When the two differ, the dated answer is right apart from 13 and 3 groups in one setting"
is wrong as worded (§4.2, "the only exceptions").**

Across the 3–7% grid, 39 of the 1,755 groups in which the answers differ have the dated answer wrong and the
path-alone answer right. They are spread over 21 cells in 14 conditions:

- 16 in centred departure ×0.93;
- 5 in centred ×0.95, including one at 40 writers;
- 3 in anchored ×0.93;
- 1–2 in each of the others;
- none at 80 writers.

There are also 3 in the base at 10 writers. "Nearly always (98%)" is true, but "the only exceptions" is false.

**F4 (minor; scoring, against the owner). One P2 cell is scored a miss on a string mismatch.** The anchored
departure squeeze at 80 writers was predicted "7% (lean)" and measured "≥ 7%". Since 7% is the largest factor run,
the two are the same outcome, and §2 of the predictions says the same thing ("not within 7% (lean)" for the tent).
P2 should read 27/32 held (lean: 8 held, 2 missed). The text "the same cells" as P1 is not exact either: P2's
misses include this artefact cell, and P1's include none at that place. This does not inflate anything. It
understates the hit rate.

**F5 (minor; wording).**

- §1 says "At 3%, every form: 10–12% at 10 writers …". That holds for the binding-direction forms only. In the
  stretch forms the disagreement is 0.6–1.7% at 10.
- §1 and §6 say "the dated answer's error falls as writers are added in every setting". That holds for the truth
  pushed wrong. For the tent under departure ×1.05 (both centres) it goes 0.6% → 1.0% (one group each), so it does
  not fall there. Say "for the drawing the squeeze pushes" or "never rises by more than one group".
- §2 says centred height factors "clip 6–210 looks". The centred height squeezes ×0.95 and ×0.93 clip none, so the
  range is 0–210.

**F6 (minor; scope of "5% at 40 in every form").** The 40-writer tolerance of 5% covers the two centres tried and no
added shift. The adversarial case shows that a 0.02 shift on top of 7% breaks 40 writers, and #73's review showed
that shift and squeeze compound. RESULTS already lists shift-plus-squeeze as not run. Add one sentence saying that a
modest shift moves the 40-writer limit, and that the 3% pick was checked against a 0.02 shift in this review and
held.

**F7 (low; resource accounting).** The wall time includes startup: generation, 99 s, is inside the 977 s, which
satisfies the standing check. But "peak RSS 644 MB" is /usr/bin/time's maximum for the largest single process. On
macOS the children's rusage gives a maximum, not a sum, so it is not the footprint of the parent plus 4 workers.
Say "largest single process". The total was not measured.

## What I did not check

- I did not rerun the full 26-stage grid. I reproduced 3 of 22 factor cells. The other cells rest on the
  bit-identical reproduction, the gates and the shared common random numbers.
- I did not re-derive #64's or #73's own numbers beyond the gates the run checks.
- I did not check the one-line Φ(−Δ√N) calibration model in predictions §1 beyond reading it. It is a forecasting
  device, and no claim rests on it.
- I did not check the anchor study (#77) itself. I used its committed conclusions only to check this pick for
  consistency.
- Shift sizes other than 0.02, shift toward the surface, squeezes between 7% and 10%, more than 25 groups of 80, and
  fresh stands were not run.
- I did not run `python -m pytest package/tests`, because `package/` was not touched.
- I did not read the tracker. The brief gave tracker #75, and the lead owns tracker writes.

tracker #75

REVIEW: pass with changes (7 findings)

## Recheck (errata commit f13b40a)

I rechecked wording and figures only, in RESULTS.md as committed at f13b40a, the latest commit touching it. I did
not rerun anything: the figures are compared with the committed results75.json joints, recomputed with
review-probe-joint.py, and with review-probe-rev75-output.txt.

**Applied correctly:**

- **F2, the §4.4 table** under "a disagreement counts as no answer". Every row matches the recomputation:
  - departure squeezed toward the surface: none / 3% / 3% / 3%;
  - departure squeezed about the middle: none / 3% / 5% / 5%;
  - height grown, both centres: none / 5% / 5% / 5%;
  - departure stretched and height squeezed, both centres: 5% at every size, the base counting at 10 under the
    combined rule.

  The bullets below the table also match:
  - 5% toward the surface: 35 of 50 answer at 40; 20 of 25 at 80, where the 0-of-20 bound is 16.8%.
  - The cone-hanging drawing under departure ×1.07: 95/200, 48/100, 24/50 and 12/25 answering. Under height ×0.93
    at 80: 17 (floor) and 13 (middle) of 25. Under centred departure ×1.07 at 80: 20 of 25.
  - 3% passes in every form at 20, 40 and 80, with at most 1 of 50 lost at 40.

  The §1 and §6 summaries agree with the table, and "harmless on its own" is now qualified.
- **F1.** The declared ratio of distance to height is named as a declaration that no passage can check, and its
  error is said to count in full against the 3% (§1, §6, §7, §8). The whole-step reader wording ("does not get
  there"; "about 5-8% at best") matches #77's RESULTS.md as it now stands (lines 358-360: "no number of reads
  reaches 3% in this simulation … about 5-8%").
- **F3.** 39 of 1,755 groups over 21 cells in 14 settings: 16 in centred ×0.93, 5 in centred ×0.95 (one at 40
  writers), 3 in anchored ×0.93, none at 80, and 3 in the base at 10. Correct.
- **F4.** P2 is rescored 27/32 (lean 8 held, 2 missed), with the five real misses listed correctly and the
  string-match artefact explained.
- **F5.**
  - "Every form of the dangerous direction" at 3% (0.6-1.7% at 10 in the harmless direction).
  - "For the drawing the squeeze pushes", with the 0.6% → 1.0% exception; it is the only one.
  - Clips 0-210.
- **F6.** The 40-writer column is scoped to the two centres with no shift. The shift-plus-squeeze case is cited as
  the reviewer's: 7% + 0.02 fails at 40 with 5 of 50 wrong and counts at 80 with 0 of 25; 3% + 0.02 is identical to
  centred 3% (5 of 99 at 20, counts at 40 and 80, no disagreement at 40). Correct, apart from R1.
- **F7.** Worded as I put it.
- **The line for Will** is in plain words, with no labels in the quoted paragraphs or in the question. The pick is
  headed "the head's pick", and §6 still says nothing is adopted.

**Residuals:**

- **R1 (minor; a figure, and the error is mine).** In review.md item 9 I wrote that in the 7% + 0.02 case "the two
  answers differ in 26%" at 40 writers. The probe output gives dis_groups = 26 of 50, which is **52%**. RESULTS §4.1
  ("Scope of the 40-writer column") repeats "26%". Both should read "in 26 of 50 groups (52%)". I have not edited
  item 9, so the record stays as it was reviewed; this line is the correction. The 80-writer figure, 19 of 25, is
  correct.
- **R2 (minor; wording).**
  - In §6 ("The path-alone answer"), the first sub-bullet still reads "a 3% squeeze costs 10-12% of honest tent
    groups at 10 writers, 4-5% at 20 …" without the F5 qualifier that this is the dangerous direction. §1 has the
    qualifier.
  - In §7, "With 20 writers 3% is just acceptable" has lost the earlier qualifier "only when the mistake pulls
    toward the surface". For the timed answer alone, a centred 3% squeeze fails at 20 (5 of 99). The sentence is
    true without the qualifier only under the no-answer rule, which the paragraph states later.

  Either restore the qualifier or say which rule the sentence uses.

Neither residual changes a conclusion, the table or the pick. The owner can close both without another review.

REVIEW: pass with changes (2 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-squeeze-tolerance/review.md
