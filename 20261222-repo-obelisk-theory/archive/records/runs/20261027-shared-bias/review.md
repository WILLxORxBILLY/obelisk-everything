# Review: shared-bias sensitivity of the pooled decision (tracker #73)

```text
tracker: #73   owner: quintus-prime   reviewer: starscream (independent; not the owner)
reviewed: predictions, script, brief, plan files and dev/ at b52e7be; results at 7206975 (RESULTS.md, run-output.txt,
  results73.json, time files, load-wait.txt, posthoc73.py + output, check73.py + output)
date: 2026-10-27
verdict: PASS WITH CHANGES (8 findings: 2 high, 2 medium, 4 low). No rerun of the pilot is needed; the changes are to
  the wording of sections 1, 6 and 7 (the line for Will) and the commit-level headline, plus two reviewer cases to cite.
```

## What I did

- **Provenance (check 1).** `predictions.md` at b52e7be hashes to 5672f19f… (the value the run printed); `shared73.py` is
  blob 7856356a at b52e7be and at HEAD, unchanged; neither file nor `dev/` changed after b52e7be. b52e7be is an ancestor
  of ca2ed7b (the HEAD the run printed). `git diff 2d057bc ca2ed7b` touches only `.github/scripts/test_claims_register.py`
  and `records/runs/20261027-lean-attraction/review.md`; `git diff ca2ed7b HEAD` is empty over `package/` and the three
  imported run folders. Every blob the run printed (six package files, pilot64.py, timescale_check*.py, lik.py, sector
  grid 5ec09901…) equals the file in this worktree.
- **Gates.** From the committed JSON, both gates match #64's `results.json` on every compared field (G-a base, G-b e1).
  I also re-derived G-a by replay (below).
- **Replay (check 2).** From an empty scratch directory, with the committed `shared73.py` imported unchanged, 4 workers,
  the same sector grid: base, b+0.05 (an offset), departure × 0.9 (a squeeze), departure × 1.1 (a stretch). The full
  tallies, decision arm **and** detection arm (every reader-B option, every test, every N and truth), are **identical**
  to `results73.json` for all four. G-a passes again. Wall 4.6 min for everything including the cases below.
- **check73.py and posthoc73.py** rerun on the committed `results73.json`: output byte-identical to the committed files.
- **Claims (check 3)** traced to the tallies: offsets never let the wrong drawing win; b+0.05 tent N=10 7/178 → 16/178
  (3.9% → 9.0%), all to the sweep; 20–25% factors win for the wrong drawing as stated; departure × 0.9 tent 56/48/44%
  of named; departure × 1.1 counts at N=20, 40; height × 0.9 at N=40; the sector never wrong more often than right; path-
  alone 97/100/100% wrong for a true sweep under departure × 1.1; detection figures (94–100% at offsets ≥ 0.01; 100% for
  every factor tried; same-bias ≤ 3.3%; rounding ≤ 6% for e1; T2 0 flags under offsets and the drift control; T3h
  59.5/96/100%). All as reported.
- **W-030** quote is verbatim from `theory/APPROVALS.jsonl` (string match). Nothing is stated as adopted; the pick is
  labelled proposed for the head; 5% is labelled extrapolated and 10% measured.
- **Predictions scoring (check 5).** check73's verdicts follow the frozen criteria; P0, P1, P4, P7, P9, P12 held; P13 held
  outside thin cells; P2, P3, P5, P6, P8, P10, P11, P14 partly or wholly missed and said so. The misses are reported
  plainly, including the wrong mechanism for P2. Honest.
- **Standing checks.** The expected effects were written down first from the equations (E-1 to E-5) and the estimands
  reworded; this is what was asked after D2. Runtime accounting (`/usr/bin/time`) covers the whole process from start,
  generation included. No "original" per-seed claim: the gates compare to #64's retained tallies, which exist.
- **Reviewer cases (checks 4, 7, adversarial)**, run in the same replay, not committed in advance. Script and output:
  `/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-handover-a8d468/a0119b2f-1660-49cc-864b-7333a2e7cf45/scratchpad/rev73/code/rev73.py`
  and `…/scratchpad/rev73/rev73-out.txt` (same scratch folder; the lead may copy them into this run folder, as was done
  for #74). They patch only `g_map` (a centre for the squeeze) and add 0.95↔1.05 to the mirror pairs.
  1. Departure × 0.95 and × 1.05, anchored at the surface exactly as the run's family d.
  2. Departure × 0.9 about a centre at departure 0.54 (the plan's mean window-start departure, a pre-run quantity), not
     about the surface.
  3. b+0.05 decided with the window choice (W) taken from the undistorted looks, to split the offset's effect.
- Copied into this folder: `review-probe-rev73.py` (script), `review-probe-rev73-output.txt` (its output), `review-probe-rev73.json` (its tallies); reviewer probes, not committed in advance of the run.

## Findings, by severity

**F1 (high). A squeeze about the middle is not caught by a clean second reader, and it is at least as harmful.** RESULTS
§1 says a clean second reader "notices every squeeze or stretch tried here in every group" (with a pointer to §6), the
commit headline says "catches … every scale error", and the line for Will says a second reader spots a squeeze "only if
he does not share it, and only, as far as this pilot shows, a squeeze that pulls everything toward the floor or the
surface". The owner's caveat is right, and it is decisive. Reviewer case 2 (departure × 0.9 about 0.54):
- decision, tent true: wrong in 125/173, 73/99, 39/50 of named groups (72/74/78%); the wrong drawing **wins at every N**,
  worse than the anchored × 0.9 (56/48/44%). The centred squeeze is the anchored squeeze plus a departure shift of
  +0.054, so it also shows that shift and squeeze compound (see F3);
- detection, reader B clean, pooled over truths: 197/600, 140/300, 84/150 (33/47/56%), against 100% anchored;
- tent true, wrong **and** unflagged by a clean reader: 97 of 125, 49 of 73, 23 of 39 (59–78% of the wrong groups).
The mean-difference test sees a scale error only through how far the centre of the squeeze is from the batch's mean
placement; the 100% in §4.3 is a property of anchoring at the floor and surface, not of the test. Required: §1, §6 and the
line for Will must say that a clean second reader does **not** reliably catch a scale error (a third to a half of groups
in this reviewer case), so the scale demand in the pick has to be met by anchors at known places or calibration (#69),
not by the second reader. Drop "every scale error" from the headline wording.

**F2 (high). The 5% figure is not safe at 10 or 20 writers, and the path-alone answer already fails at 5%.** The
adversarial case asked for (departure × 0.95, anchored, the gentler of the two cases above):
- tent true, dated answer wrong in 23/175 (13.1%) at N=10, 5/99 (5.05%) at N=20, 0/50 at N=40. The setting **fails the
  counting rule at N=10 and N=20** (N=20 by one group) and counts only at N=40. The tent is never outvoted, so "the tent
  survives" in the weak sense, not in the counting rule's sense;
- the path-alone answer for a true tent is wrong in 74/175, 33/99, 15/50 (42/33/30%). So the dated and path-alone answers
  disagree in at least 28–30% of tent groups at every N (lower bound |wrong_route − wrong_timed|). Under #74's head pick
  ("count a disagreement as no answer"), a 5% shared squeeze would turn 28–30% or more of honest tent groups into no
  answer, even at 40 writers. The two picks interact and should be put to Will together or the interaction stated;
- departure × 1.05 counts at every N (tent 1/181, 1/100, 0/50; path-alone wrong 31/200 for a true sweep at N=10).
RESULTS correctly labels 5% as an extrapolation, but the line for Will would put "within 5%" as the demand. Required:
replace with what is now measured: 5% in the squeezing direction is enough only from 40 writers by the counting rule,
costs a true tent 13% of groups of 10, and makes the path-alone answer wrong in 30–42% of tent groups; a tighter
figure (3%) is not measured. Cite the reviewer case as such (not part of the frozen design).

**F3 (medium). The derivation behind "offsets barely matter": the named exception is real but the smaller part, and
"second-order" is the wrong order.** E-1 calls the effect of evaluating the drawings' predictions at a shifted place
"second-order". It is first order in the offset (the offset times how fast a window's displacement changes with place);
it is small only because that rate of change is small over most of the pool. Reviewer case 3 splits b+0.05 at N=10 (tent
true): with W's window choice taken from the undistorted looks, 13/178 wrong, against 16/178 as run and 7/178 in base. So
the windows kept near the surface account for about 3 of the 9 extra wrong groups and the shifted prediction place for
about 6 (clipping, the same 69 looks in every family-b row, moves base-like rows by at most one group). RESULTS §5's
untested reading names both; it should say which dominates, and §6's "follows mostly from the arithmetic" should be
softened to "follows from the arithmetic for displacements; the remaining effect is first order and measured here
small". The same mechanism is why shift and squeeze compound (F1: +0.054 in departure takes the anchored × 0.9 from a coin
toss to a wrong-drawing win at every N). The line for Will's "A shift hardly matters" must say "on its own".

**F4 (medium). "However many writers are added" is not measured.** The line for Will says a 10% squeeze makes a true
tent the sweep "about half the time, however many writers are added". Measured: 56%, 48%, 44% of named groups at 10,
20, 40 writers, falling. Nothing beyond 40 was run, and a shared distortion's limit could be either drawing. Say "in
groups of 10 to 40 writers, falling only slowly". Likewise "At 20% the wrong drawing wins nearly every time" holds for a
true tent and, in two directions, a true sweep; it never holds for a true sector. Say which.

**F5 (low). Plain words in the line for Will.** It names "the sweep" (and §1 names "the sector"). The #74 recheck (R-a)
could not confirm these are Will's words and the head replaced them with the pictures there. Do the same here, per
CLAUDE.md principle 4 (Will's rule of 2026-10-22).

**F6 (low). Knife edges treated unevenly.** c+0.02's failure at N=10 (9/178 = 5.06%) is read as "the knife edge, not an
effect", but departure × 1.1's pass at N=20 (5/100 = 5.00%, exactly on the 5% line) is presented as "still passes our
counting rule from 20 writers" in §1 and in the commit headline. One group the other way flips it. Mark it as the knife
edge too (height × 0.9 at N=40, 1/50, is clearer).

**F7 (low). Small figure slips.** §1: offsets of half a hundredth are noticed in "70–80% of groups of 20"; measured
69–79%. §1 and §7: "44–56% of groups" are shares of named groups (at N=10, 97 of 200 groups, 48.5%, name the sweep). Say
"of the groups that gave an answer".

**F8 (low). The killed run's record.** The header says every blob the rerun printed "equals the blob list the killed run
printed at 2d057bc", but the killed run's outputs were deleted, so that comparison cannot be checked from the record. It
does not matter for the result (I checked the code identity directly: empty diffs and matching blobs), but either keep
the killed run's preamble or drop the sentence and rely on the git check.

## What holds as worded

Provenance and freeze; both gates; the four replayed cells, bit for bit; offsets alone never let the wrong drawing win
(up to ±0.05 in either coordinate and both); the 20–25% factor results and their leans; the sector's robustness; the
path-alone answer's fragility under scale; a shared bias in both readers being invisible (false alarms ≤ 3.3%); rounding
not caught by the mean-difference test; the scope's trend test blind to offsets and steady drift (0 flags) while the
per-look date test catches the drift (59.5/96/100%); the honest scoring of predictions; synthetic status, W-030 quoted,
nothing adopted.

## What I did not check

- I did not replay e1, e2, families a and c, the height factors, the 0.8/1.25 factors or the drift control (gates and
  those tallies were checked from the JSON only; G-b was not re-derived by replay).
- My centred squeeze uses one centre (0.54) and one size (× 0.9, departure only); detection depends on how far the centre
  is from each batch's mean placement, so other centres give other rates. No centred height squeeze, no curved
  distortion, no shift-plus-squeeze grid, no 3% or 7% factor.
- I did not compute the per-group joint of the dated and path-alone answers; the disagreement figures in F2 are lower
  bounds from the two confusion rows.
- I did not read pilot64.py line by line against the copied functions; the gates and the byte-identical replay are my
  evidence that the copies behave as #64's.
- I did not rerun `python -m pytest package/tests` (no package change in the reviewed range).
- No Lean is involved.

tracker #73.

REVIEW: pass with changes (8 findings)

## Recheck (starscream, 2026-10-27; RESULTS.md at 3011c5e)

Scope: wording and figures only, against F1–F8 and the reviewer cases (`review-probe-rev73-output.txt`, `.json`). 3011c5e
changes only RESULTS.md. Tables 4.1–4.3 and section 5 are unchanged from 7206975.

**F1–F8: applied.**
- **The reviewer cases are quoted correctly** (§1, §4.4, §6, §7), all matching my output:
  - middle-centred squeeze: 72/74/78% wrong (125/173, 73/99, 39/50); clean reader 197/600, 140/300, 84/150 (33/47/56%);
    59–78% unflagged (97/125, 49/73, 23/39); path-alone 145/173, 88/99, 48/50;
  - ×0.95: 23/175 = 13.1%, 5/99 = 5.05%, 0/50; counts n n Y; path-alone 74/175, 33/99, 15/50 (42/33/30%);
    disagreement at least 51/175, 28/99, 15/50 (28–30%);
  - ×1.05: 1/181, 1/100, 0/50; path-alone for a true cone-hanging drawing 31/200, 5/100, 0/50; clean flags 598–600/600.
- **F1.** "Catches every scale error" is gone. Detection of scale is attributed to anchoring, not to the test (§4.3). The
  scale demand is assigned to anchors at known places or calibration (§1, §6, §7 and the question). A centred squeeze
  equals the anchored one plus a +0.054 shift, as stated.
- **F2.** The interaction with #74's pick is stated in §1, §4.4, §6, §7, and the question is to be put together with it
  or with a note.
- **F3.** Done: 3 of 9 from the window choice, about 6 from the shifted prediction place; first order, not second;
  compounding; "on its own" in §1, §6, §7.
- **F4–F8.** Applied as worded: 10–40 writers, falling slowly, nothing beyond 40; the own-distance drawing never; plain
  names by picture (the tent, the cone-hanging drawing, the own-distance drawing; the tables keep sector/sweep, with
  the key in §1); both knife edges marked; 69–79% and "groups that gave an answer"; the killed-run comparison dropped.
- **The pick.** The line for Will gives it as the head's ("The head's pick"), and the head's commit 3011c5e records it as
  the head's. Nothing is adopted; W-030 is still quoted word for word.

**Residuals (3, all low, wording; no new figures needed):**
- **R-a. "Nearly every time" at 20–25% overstates two of the tent's four directions.** This came from my own F4
  wording. Departure × 1.25 and height × 0.8 make a true tent wrong in 70–82% of answered groups. The other two
  directions give 93–100%. The phrase appears in:
  - §1: "holds for a true tent (all four directions)";
  - §6: "nearly every answered group, in all four directions";
  - §7: "At 20%, a true tent is called a wrong drawing nearly every time". Height × 0.8 is a 20% case at 75–82%.

  Say "in 70–100% of answered groups", or "in most groups, nearly all in some directions".
- **R-b. The pick's last sentence is broader than the 5% case.** "5% is enough only from 40 writers, and only for a
  squeeze toward the floor and the surface" has two problems:
  - only a squeeze of distance toward the surface was run at 5%; no height factor at 5% was run (§6 and §8 say so);
  - "enough" holds for the dated answer only. With #74's disagreement rule, 30% of honest tent groups at 40 writers
    still become no answer, as the paragraph just above in the same line says.

  Say "enough for the dated answer only from 40 writers, for a squeeze of distance toward the surface".
- **R-c. Stale status lines.** The header ("changes applied here, not yet rechecked") and §8 ("A recheck of this
  revision by the reviewer") should be updated to name this recheck.

Not rechecked: anything beyond wording and figures; no new runs.

tracker #73.

REVIEW: pass with changes (3 findings)
