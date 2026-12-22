# Review: can the days-to-time mapping be measured from a writer's own essays? (tracker #89)

```text
tracker: #89   owner: quintus-prime   reviewer: starscream (independent; not the owner)
reviewed: commit 2044030 (RESULTS.md, results89.json, stands89.json, score89.py, score-output.txt, run outputs),
  predictions.md and rate89.py as committed at a3f8eed (predictions.md sha256 4986ddc3ecc8..., rate89.py blob
  9e0d78e3f07c...), the run at HEAD 0ae41ad (diff a3f8eed..0ae41ad: one file, records/runs/20261028-head-batch-10/
  REPORT.md, 25 lines added; touches no input).
probes: /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/
  b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev89/ (probes/: full_rerun.py, geom_probe.py, form_probe.py,
  compare.py; out/: the rerun's outputs, geom200.json, form_probe.txt). Every probe ran with /usr/bin/python3 -I
  3.9.6 from an empty scratch directory; the rerun with 4 workers, outputs redirected to the scratchpad (the run
  folder was not written except for this file).
nothing here adopts anything; the drawing rule stays unselected (#8).
```

## Verdict: PASS WITH CHANGES (5 findings to close; 2 notes)

The run is what the predictions froze, and it reproduces: my full rerun of all 800 stands (frozen blob, HEAD
2044030, 4 workers, 1,518 s) gives results89.json's tallies, verdicts, gates and status and stands89.json bit for
bit, and the same printed tables. The gates are real (gate C 60 of 60 bit for
bit in my rerun as well); the item-39 verdict "NOT SUPPORTED (MPd, Md, not)" is the frozen rule's own output,
recomputed by me from the committed tallies with the frozen functions, and it does not depend on the post-planning
edit to V4's floor (floor 20 gives the same classes). The drawing dependence is a property of the drawings'
geometry, not an artefact of the fit. What needs changing is the wording of three claims that go further than the
evidence: what "the mapping" means (only its scale was measured; its form was assumed by both truth and fit, and a
wrong form passes the checks), what "the dated reading does not need the mapping" rests on (groups the real
essays do not supply), and the explanation of 22 of the misses.

## Findings, by severity

### F1 (high; wording, no rerun). Only the scale of the mapping was measured; its form was assumed, and a wrong form passes unseen.

Both the truth (`uneven82.genU`, window w lasts DT x pace x r_w) and the fit (window w lasts k x DT x r_w) make a
window's rule time proportional to its days, under both framings: the framings differ only in the total
(predictions §1.2; B5L's r_w are 0.5, 1.5, 1.5, 0.5, not equal). So "given the right drawing, one writer's looks pin
his pace" means "pin the one number that scales a mapping already assumed to run in proportion to days". The
item-39 question ("how should the days between essays become the time over which he moves") includes the form.

Adversarial probe (form_probe.py, run keys rp89 stands 1000000-1000199, σ 0.01, right drawing, this file's own
score_one, stand_statsU and pass test): writers whose clock advances one equal step per essay, whatever the days,
read with the days-proportional r_w.

| calendar read | wrong-form writers passing the motion checks | of them, pace (= rule time covered / span) within 25% | control (right form), passing / within 25% |
|---|---|---|---|
| T57L (107 : 1 : 81) | 555 of 600 (93%) | **0** | 338 / 324 |
| H6 (15 : 16 : 4 : 1 : 3) | 544 of 600 (91%) | **0** | 427 / 407 |
| B5L (1 : 3 : 3 : 1) | 551 of 600 (92%) | 379 (69%) | 383 / 379 |

The wrong-form writers pass the checks more often than the right-form ones, and on the two long-silence calendars
every one of them gets a wrong rule time with nothing flagging it. (The probe's control cells equal stands89.json's
pass and refined-grid index on all 200 stands of each arm, so the probe uses the run's machinery as run.)

**Change:** in §1, §6 item 2 and the Will line, say "if time runs in proportion to days within a run" wherever the
pace is said to be pinned; add to "does not establish" that the form of the mapping (days, essays, or anything else)
was assumed by both the truth and the fit and is not tested, with this probe's numbers; and correct §1's
description of #87's reading, "each essay one more equal step of the writer's time", which is wrong (the per-look
framing keeps the days' ratios inside a run; only the total is one step per essay). The Will line should not tell
Will the mapping "can" be measured once a drawing is chosen without saying that only its scale was tried.

### F2 (medium; wording). "The dated reading itself does not need the mapping" rests on groups the real essays do not supply.

The statement (§1 bullet 4, §6 item 5, §7's consequences, and the Will paragraph "in groups of 20 or 40 writers,
guessing each writer's pace from his own essays did as well as knowing it") is true only for groups of 20 or 40
writers on one calendar at a hundredth. Elsewhere the fitted pace costs: one writer 18-32% wrong under the tent
against 0-9% with the true pace (I reproduced every cell of §4.3's first four columns from results89.json); T57L in
groups of 10, 9% against 0%; at three hundredths groups of 10 cost on every decidable long arm. The real supply
(#81, records/runs/20261027-corpus-count/RESULTS.md §6, the line for Will) is eight runs of four or more dated essays at clause level
(ten at section level), from two to four writers, each on its own calendar; no group of 20 single-calendar writers
exists, and mixed calendars in a group were not run (§8). Also, the true pace's advantage is the drawing dependence
seen from the other side: a known clock separates the drawings because they move at different speeds, so a known
mapping would sharpen the reading at exactly the sizes the real essays offer.

**Change:** scope every occurrence to "in groups of 20 or 40 writers on one calendar, at a hundredth", and say in the
Will line that the real essays supply far fewer writers per calendar, where the guessed pace does cost. Keep "the
reading can run without the mapping" (E1, E7), which is right; drop "does not need".

### F3 (medium; record accuracy). The explanation of the 22 wrong-drawing-median misses is wrong in its detail.

RESULTS §5 says each lies "on a refined-grid point one step (0.022) below its range" and that "the values are
those of planning to within one grid step". The first half is right (each value is the grid point just below the
range's floor). The second is not: in grid steps (ln 2 / 32), every one of the eleven is **two** steps below
planning's median, all in the same direction (E4L common 30 vs 32, E4W common 28 vs 30, H6 common 27 vs 29, T57W
common 24 vs 26, E5W spread 0.03 31 vs 33, B5L spread 0.01 29 vs 31, and so on), and the mechanical half-width of
0.03 allows about one step. The cause is not the grid alone: the eleven arms share their stands, so this is one
fluctuation counted 22 times, and seven of the eleven are in the common population, which has only 20 distinct
shared paces in the run and 10 in planning, so "three robust errors" computed as if stands were independent
understates the spread. No verdict moves.

**Change:** reword the bullet (two grid steps below planning, one shared shift, clustering in the common
population).

### F4 (low; wording). The tent-sector part of "1.3 to 2.6" is a two-sided, selection-dependent disagreement, not a factor.

Geometry, checked (geom_probe.py, noise-free looks, E6's first window, 200 run stands): with the sweep in the pair
the fitted ratio matches the ratio of times each drawing's own path needs to cover the observed step (no fit):
median difference 0.01-0.03 for tent against sweep, either truth, and 0.15-0.16 for sector against sweep; the sign is the same in 97-100% of stands (stands89.json). So
the dependence is the drawings' speeds, not the fit. But for tent against sector the sign flips stand by stand: under
the tent truth, ln(k_sector / k_tent) is positive for 65% of passing stands and 55% of all stands with a kept window
on E6 (median +0.30 passing, +0.13 all; T57W +0.41 and +0.23; H6 +0.37 and +0.15), and noise-free on the first
window its median over all 200 stands is -0.28. So the passing-stand median that §4.2 reports for the tent truth is
set by which writers the checks let through. §4.2 says this for the sector truth only.

**Change:** extend §4.2's second bullet to the tent truth, and in §1 and the Will line say "off by a quarter to a
half either way between the two drawings that keep a writer near his own place, and by a factor of about two against
the third", or similar. The conclusion (the pace depends on the drawing) does not change: the pairs with the sweep
settle it alone.

### F5 (low; Will line). "Nearly every writer's pace comes back within a quarter" drops "of those who pass the checks".

Under the tent truth at a hundredth only 26-72% of writers pass the motion checks (208-576 of 800 on the long
readings), and the 93-100% is over those. **Change:** "nearly every writer who passes our checks on his motion".

## Notes (no change required to pass)

- **N1. The pick does not follow from the evidence more than its alternative does.** The frozen §4 row for "Md"
  allows either (c) or (b) reworded "measure it per drawing and plan each drawing's comparison separately". The
  evidence supports the second as well as the first on every reading of three or more intervals (V1 pinned per
  drawing; recomputed, under the per-look framing alone every real calendar is "measurable per drawing only"; the
  "not measurable" classes come entirely from the per-writer framing), and every planning simulation so far is
  already run once per drawing. The draft pick picks (c) without saying why. The head should know the run does not
  choose between them; F1 applies to both. The shared-pace restriction is correctly stated as a new restriction that
  would have to go to Will, not assumed.
- **N2. Small record slips.** The first launch ran 16 s (start 05:47:46, time-output.txt 05:48:02 in the moved-out
  folder), not "about 1 minute". "Files" calls the report "uncommitted"; it is committed at 2044030. "97 are V3
  verdicts in groups" includes two at N 1 (T50L at 0.03). P7's "pinned at N 1 on the long arms" contradicted P2's firm
  "T57W not pinned", so one of the two had to miss; RESULTS says so, and it is scored as a miss.

## What I checked, and how

1. **Order and provenance.** a3f8eed (05:47:06) holds predictions.md (sha256 4986ddc3..., matches), rate89.py (blob
   9e0d78e3, matches), predtables89.json, plan89.json and the pre-run outputs; the run's preamble prints HEAD 0ae41ad,
   the same sha256 and blob, and a3f8eed as the last commit of predictions.md. The diff a3f8eed..0ae41ad is one
   report file. The aborted launch's outputs (q89/run-aborted-0ae41ad/) show HEAD 0ae41ad, gate 1 passed, killed in
   gate C before any block. Planning (05:27) ran on blob 61d1f984; plan89.json is byte-identical in every scratch
   copy and in the record; predtables89.json in the record equals the last scratch build. score89.py (mtime 05:50)
   was written after the launch (05:48:49) and before results89.json existed (06:13), as disclosed; its hand ranges
   match §2, and its readings of loose wording are stated beside each. Every imported script, the package files, the
   sector grid (5ec09901ab51) and the two gate C reference files have the blobs the run printed. The post-planning
   edit 3 (V4 floor 20 to 15) changes no item-39 class (recomputed at floor 20). I could not verify edits 1-6 against
   blob 61d1f984 (that blob is not kept); the wiring tests on blobs c094ed80 and 9e0d78e3 gave byte-identical
   per-stand outputs.
2. **Arms, framings, gate C.** The thirteen arms' r_w, spans and framings in rate89.py equal predictions §1.2 and the
   run's preamble. Gate C: PASS, 60 of 60 stands, bit for bit, in my rerun (28.2 s).
3. **Estimators and grid.** KF is 2^(m/32)/64 (I decoded stands89.json's indices and reproduced the in-25% counts);
   KS is every 8th KF point (asserted in gate 3 on every window). The true pace lies in 0.5-2, far from the grid's
   edges; KF's step (2.2%) cannot affect a 10% or 25% line; KS's half step (9%) sits just inside 10%. A plateau
   minimum (landing) is counted as the estimate, which is fair to the estimator. The 22 misses: F3.
4. **Drawing dependence:** F4 (geometry confirmed; two-sided for tent-sector).
5. **Reproduction.** The whole run, rerun (probes/full_rerun.py imports rate89.py unchanged and only redirects
   its two output files to the scratchpad): start 06:21:34, end 06:46:53, process wall 1,518 s (block B ended at
   +1,513 s, under the 2,040 s dispatch cap), 181 MB peak resident set. Gate 1, gate C (60 of 60), gate 3 and gate
   4 (40 stands, 4,680 cells) pass. compare.py: tallies, verdicts, gate_c, gate4, stands, blocks_done, cut, status
   and selftests IDENTICAL; stands89.json IDENTICAL (800 stands); the printed tables equal run-output.txt's line for
   line (only HEAD, cwd, the uncommitted-files line and timings differ). Separately, the probe control matched stands89.json on 200 stands of T57L, H6 and
   B5L (pass and within-25% counts per truth).
6. **Dated answer and pooling.** §4.3's one-writer cells, §4.4's shared-pace pooling (100% within 10% at N 10 in
   every truth and long arm, 98% on T57W at N 10 under the sweep) and the spread population's 35-49% (sector and
   sweep, N 20) all recomputed from results89.json.
7. **Scoring.** 5,589 + 71 + 471 + 116 + 8 = 6,255; the 71 unmarked misses split 22 / 14 / 13 / 6 / 16 exactly as
   RESULTS says; coin-flip misses 97 V3, 6 V1, 2 V1n, 1 V2, 6 V4, 4 hand.
8. **Item 39.** The frozen rule's verdict, recomputed: classes E4, E5, E6, H6 Md; B5, T50 not; T57 MPd; overall NOT
   SUPPORTED (MPd, Md, not). "NOT SUPPORTED as worded" is the frozen reading, neither softer nor harsher. It was
   effectively fixed before the run by E3 and planning's noise-free table (every pair with the sweep beyond ln 1.25);
   RESULTS §6 item 3 says the difference is in the equations and its size is the finding, which is right.
9. **Will line and pick.** No labels Will did not make up; nothing adopted; W-030's scope is quoted word for word
   (checked against theory/APPROVALS.jsonl); W-032's bar (a hundredth) and W-033's route-only answer beside the timed
   one are respected. "The direction check does not choose the drawing" is right (#85's check is a sign test on
   direction). The pick: N1. The wording: F1, F2, F4, F5.

## What I did not check

- Whether the post-planning edits 1-6 leave the stand job unchanged relative to planning's blob 61d1f984 (not kept;
  rerunning planning on the frozen blob, 18 minutes, was not done).
- The predtables89.py rules (ranges ± max(4 points, three binomial errors); coin-flip marking) beyond F3's case.
- The internals of the reused machinery (pilot64.decide_batch, the motion checks, lik.flow against the package's
  flow), beyond gate C and gate 4 passing.
- σ 0.03 cells beyond those cited; the common population's V5 extrapolations.
- The wrong-form probe at other calendars, at σ 0.03, or with other forms (it is a single adversarial case).
- Any real text; `python -m pytest package/tests` (no package file was touched).

REVIEW: pass with changes (5 findings)

## Recheck (tracker #89; commit 1bcfe96, RESULTS.md only)

Scope: `git diff 515fed6 1bcfe96` touches RESULTS.md alone (127 lines added, 54 removed); predictions.md, rate89.py,
results89.json, stands89.json and score-output.txt are unchanged, so the full rerun above still stands for the
numbers. The working-tree RESULTS.md equals the commit. I compared each change against this review and the probe
outputs, and recomputed the factor ranges from results89.json.

| item | status | checked against |
|---|---|---|
| F1 | **CLOSED** | §1 now says the two readings and the fit all assume time in proportion to days and differ only in the total, and that the scale was measured given that form; #87's reading is described correctly (total one step per essay, split by days). The wrong-form probe's numbers are quoted correctly (555, 544, 551 of 600 passing; within 25% for none, none, 69%) in §1, §6 "does not establish" and the Will line, which now says "they can tell us part of it" and that whether time runs with the days "is not something his essays showed us". §6 item 2 carries the condition. |
| F2 | **CLOSED** | "Does not need" is gone everywhere (searched); it now reads "can run without the mapping", does as well only in groups of 20 or 40 on one calendar at a hundredth, with the real supply (eight to ten runs of four or more, each on its own calendar) and the costs at those sizes (18-32% against 0-9%; the Senate run in groups of 10, 9% against 0%) in §1, §4.3, §6 item 5, §6 "does not establish", §7's consequences and the Will line ("about a fifth to a third ... against under a tenth"). |
| F3 | **CLOSED** | Two grid steps (0.043) below planning, one direction, one shared fluctuation counted 22 times, seven of eleven in the shared-pace population with 20 (10) distinct paces; no verdict moves. |
| F4 | **CLOSED, one number to fix** | The split is in §1, §4.2, §6 item 3, the pick and the Will line; the sweep's one-direction factor "1.8 to 2.6" matches the medians of size (1.76-2.59), and the 65/35 split, the passing-against-all medians and the geometry check are quoted correctly. **Remaining:** "a quarter to a half" for the tent-sector pair understates its upper end: the median sizes are 0.22-0.26 (sector truth) and 0.41-0.50 (tent truth), factors 1.24-1.65, so "a quarter to two thirds". That wording was my own suggestion in F4, so the slip is mine; it should be corrected in §1, §6 item 3, the pick and the Will line ("by a quarter to two thirds, sometimes up and sometimes down"). |
| F5 | **CLOSED** | "Of those who pass" / "who passes our checks on his motion" added in §1, §6 item 2 and the Will line, with 26-72% (208-576 of 800) and "a quarter to three quarters" for Will. |
| N1 | **CLOSED** | The head's pick is stated as the head's: (c) until the dated reading names a drawing, then the pace measured under that drawing; it says the evidence supports this no more than measuring per drawing, and gives the head's reason (planning once per drawing triples the work before any drawing is named), which is a judgement about effort, labelled as such. The form is "a declared assumption that no check here can test", to be said beside every calendar result, which matches the probe (no motion check flags it; a cross-run test was not built). The shared-pace restriction is a separate question for Will, not assumed. Nothing is presented as adopted. |
| N2 | **CLOSED, one slip of the same kind** | 16 s (05:47:46 to 05:48:02), "committed at 2044030", and the 95 / 2 split of the V3 coin-flip misses are right. **Remaining:** "Files" now says "This version: RESULTS.md with F1-F5 and N1-N2 applied (uncommitted)"; it is committed at 1bcfe96. |

The Will line still uses no labels Will did not make up ("the tent" is his own word, as in W-030's scope), and
W-030's scope quotation is unchanged.

**Recheck verdict: CLOSED.** Every finding is addressed and none of the conclusions changes. Two one-line wording
fixes remain for the owner and need no further review: "a quarter to two thirds" for the tent-sector pair (four
places), and "committed at 1bcfe96" in Files.

REVIEW (recheck): pass (closed; 2 one-line wording residuals, non-blocking)
