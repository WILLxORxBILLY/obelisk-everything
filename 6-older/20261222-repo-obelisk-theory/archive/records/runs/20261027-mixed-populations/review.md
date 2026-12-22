# Review: mixed populations at population level (tracker #74)

```text
tracker: #74   reviewer: starscream   owner: quintus-prime (second instance)   date: 2026-10-27
reviewed: predictions.md, mixed74.py, brief.md, plan files at ef5a00f; RESULTS.md, run-output.txt, results74.json,
  start-time.txt, time-output.txt at 2d057bc (no file in the folder changed between the two commits except the
  added outputs; mixed74.py blob b297c4d9, predictions.md sha256 3bc9757e… at both)
replay: full 4,000-stand replay of the committed mixed74.stand_job at 2 workers from an empty scratch directory
  (1,292 s wall, shared machine), driver and analysis in the session scratchpad (rev74/replay74.py, rev74/analyse74.py,
  output rev74/analyse.log); nothing in the run folder was written except this file
```

Reviewer probe files (written by the reviewer during the review, not committed in advance): review-probe-replay74.py (full replay), review-probe-analyse74.py (comparison and adversarial tallies), review-probe-analyse-output.txt (their output).

## Verdict: pass with changes

The numbers are sound. The predictions and script came before the run, the gate holds, and my full replay reproduces
all 150 population cells and every per-stand table in `results74.json` exactly. The changes concern the wording.
The line for Will says the group-level disagreement warning "catches all the settling that follows a drawing's path".
That is false once the path belongs to a drawing other than the true one (finding 1, from my adversarial run).
The plain-words summary also counts as "random stoppers" a group of writers that includes a quarter who never stop at
all (finding 2). Do not put the line for Will to him until finding 1 is fixed.

## What I checked and reproduced

1. **Order.** At ef5a00f, predictions.md has sha256 3bc9757e3190cf1f… and mixed74.py has blob b297c4d9. The run's
   preamble prints HEAD ef5a00f and the same hash, with ef5a00f as the commit that last touched predictions.md
   (18:01:42). The run started at 18:01:54. Between ef5a00f and 2d057bc only the five output files were added.
2. **Inputs unchanged.** pilot64.py (e63ac53f), own_target_pilot.py (ba380d1b) and #64's results.json (2f6b2f62)
   match the blobs the run printed. They are clean at HEAD, with no diff ef5a00f..HEAD in any input folder or in
   `package/src`. The sector cache blob is 5ec09901ab51….
   - Both copied functions are marked as copies.
   - `target_point` is equivalent to `own_target_pilot.target` except for the explicit start.
   - `off_quad` has a second change that the docstring does not declare (finding 7).
   - The pairing rule holds. Every kind's world goes through `pilot64.blurred` with the noise key
     `rm64|noise|D|i|0.01`. The route kinds use the mover's own records, so they keep his pace. The chord and decel
     kinds start from the stand's start.
   - `ps_use` restates the pass filter and is asserted against `decide_batch` batch by batch. The assert held
     throughout my replay.
3. **Gate.** In my replay, block A at fraction 0 equals #64's `…|N20` and `…|N40` rows in named groups, both
   confusions, decided stands (663/836/1935), symptom count (50/13/106) and pooled disagreement (1/0/0). GATE PASS.
4. **Cells reproduced.** All 150 `main` cells and all six per-stand tables are identical to results74.json. That
   covers the cells I was asked for:
   - chord_truth under the tent: 15/41/72/96%.
   - chord_random under every truth.
   - decel: 4/5/23/87% under the tent at N 20.
5. **Claims checked against the JSON.**
   - Pure movers: 596 of 598 groups of 20 right and 300 of 300 groups of 40.
   - Base rates: 102/1263 (8.1%), 24/1661 (1.4%), 242/3869 (6.3%).
   - R_s fires on 0 of 898 pure-mover groups. R_p fires on 4 of 198 tent groups of 20.
   - R_s gives "no" in all 40 cells. R_p gives "yes" only for N 40 route_random at 100%.
   - R_p's coverage is 94-100% for the true-path kinds. For the others it is 27-90%, outside the bracketed cells.
   - Random stoppers under the tent at 25% are wrong in 56% and 54% of groups. Wrong answers name the sweep in 90 of 113.
   - Drifters pass on their own 13% of the time. All-drifter groups of 20 are unnamed in 105 of 200.
   - The W-030 quotation is verbatim from the `scope` field in `theory/APPROVALS.jsonl`.
   - Nothing is stated as adopted. The drawing rule stays unselected.
6. **Prediction scoring.** I rescored P2-P14 against the JSON. The listed misses are real, and the borderline holds
   are exact: chord_truth route-only error 6/200 = 3.0%, chord_random sweep at 50% 6/200 = 3.0%, chord_truth R_s at 25%
   12/30 = 40%. There is one omission (finding 4).

## Findings, by severity

**1. High: the line for Will (and §1, §6.3) overstates the group-level disagreement warning.** The line says the
warning "catches all the settling that follows a drawing's path". The design only placed path-following settlers on
the *true* drawing's path. Settlers along *another* drawing's path were not run as a kind; route_random mixes them in
at random. My adversarial run uses the same replayed stands, scoring a straight settler toward the point on a wrong
drawing's path. Its numbers, as timed error among named groups and the share of wrong groups R_p flags:
- *Tent true, straight settlers toward the sector's path.* At 25%: 58% wrong (N 20), with R_p on 19 of 117 wrong
  groups. N 40: 46% wrong, R_p 6 of 46. At 50%: 94% wrong, R_p 6 of 188.
- *Sweep true, straight settlers toward the sector's path.* At 50%: 35% wrong (N 20), mostly naming the tent, R_p 10
  of 70. N 40: 21%, R_p 0 of 21. At 75%: 94% and 97% wrong, R_p 37% and 37%.
- *Sector true, rule-shaped stoppers along the sweep's path.* At 25%: 35% wrong (N 20).

Settling along a drawing's path therefore moves the dated and the path-alone answers *together*, and the
disagreement warning mostly stays silent. This also bears on the brief's adversarial question. "Nothing goes wrong
under sector or sweep" is specific to targets on the true route. Off-route inward-and-downward targets (chord_random)
already make the sweep wrong in 15% (N 20) and 7% (N 40) of groups at 75%, and in 64-67% at 100%. Targets on the
sector's path make it wrong at 50% and decide it at 75%. RESULTS labels the on-route case as "by construction", which
is honest, but the Will line generalises past it.

*Change:* reword the line to "catches the settling along the true drawing's path". Say that settling along a wrong
drawing's path was not run as its own kind and that a reviewer probe found the warning mostly silent there. Add the
case to §8. Also consider showing Will the residual error once disagreement counts as no answer. From the committed
tallies, tent true with a quarter random stoppers still leaves 36% (N 20) and 23% (N 40) of the answered groups wrong.

**2. Medium: "writers stopping along randomly chosen drawings" includes many who never stop.** route_random falls back
to the mover's own records when the writer is not held within the four looks (the code says "IS the mover"). My
replay counts how many such writers there are:
- 1,480 of 4,000 route_random writers are never held.
- 571 of the 2,297 who pass are honest movers under another drawing over the looks: 313 of 660 under the sector,
  220 of 1,130 under the sweep and 38 of 507 under the tent.

So route_random measures in part a mixture of drawings, not settling. §4.1 says this for route_truth, but §1 ("do the
most damage"), §6.1 and the Will line present route_random purely as stoppers. Note too that the ranking "random
directions do the most damage" is not robust: straight settlers toward a wrong drawing's path (finding 1) do more
damage at 25% than either random kind. *Change:* qualify the wording and give the never-held share.

**3. Medium: E2's "by placement" explanation is only half right for the sweep.** For chord settlers aimed at the
sweep, the path-alone answer names the tent in 740 of 2,612 passing stands (28%). The sweep is safe from them because
a 0.6-per-look settle's timing resembles the sweep's (the same lean that drags tent groups to the sweep), not only
because of where the target was placed. RESULTS §1 says "That is how the places were chosen, not a finding". *Change:*
say that safety under the sweep also depends on the settle's shape.

**4. Low: P11's miss list is incomplete.** For route_truth at N 20 and 100%, R_s caught 103 of 152 wrong groups (68%)
against "at least 80% at 50% and above". This miss is not listed. The overall verdict "partly missed" stands. Also
note that P12's "30 of 30" includes five entries predicted as either-or outcomes, which are hard to miss.

**5. Low: small wording overstatements.**
- §1 says R_p "caught every wrong answer caused by settlers along the tent's path". For route_truth it caught 94-99%
  at N 20.
- "4 of 898 false alarms": one of the 4 flagged pure-mover groups was a wrong answer (flag_rp_wrong = 1), so there are
  3 false alarms and 1 catch.
- "The tent is the weakest truth, because…" states a cause that was not tested.

**6. Low: resource accounting.** On macOS, `/usr/bin/time -l` reports the maximum resident set of the largest single
process, 257 MB. The user CPU (2,469 s at 665 s wall) shows the workers' figures were folded in. "Peak resident memory
257 MB" therefore understates the footprint of five processes. Wall time does include startup.

**7. Low: an undeclared second change in the copied `off_quad`.** It returns (None, None) instead of raising
`RuntimeError` when no target exists, and those 8 stands then stay put. The change is disclosed in §4.1 and in a code
comment, but the docstring says "one change each". It is harmless, because stationary stands fail the motion check.

**8. Note for the head.** In §7, "Head's pick" is the owner's proposal, which RESULTS marks correctly. The head should
state its own pick before the line reaches Will.

## What I did not check

- `pilot64.decide_batch` and the check statistics internally. I relied on the gate and #64's review.
- plan-output.txt and plan74.json beyond confirming they predate the run (ef5a00f).
- That the wiring test's output really went unread.
- My adversarial kinds over the full frozen grid: one blur, one pool and four looks only.
- Wrong-path straight settlers with the #55 0.8 settle.
- Whether R_p as a stop rule is safe in general. I only computed residual error from the committed tallies.
- No Lean is involved. I did not run `python -m pytest package/tests`, since no package code changed.

REVIEW (first pass): pass with changes (7 findings)

## Recheck (errata at b91dd4d)

I rechecked wording and figures only, against b91dd4d, the latest commit touching RESULTS.md. Only RESULTS.md and
the review files changed; mixed74.py, predictions.md and results74.json are untouched, and nothing was rerun.

**Figures: all match my probe output (review-probe-analyse-output.txt) or the committed tallies.**
- §4.4, tent true, a quarter aimed at the sector's path: 58% wrong (N 20) with the warning on 19 of 117, and 46%
  (N 40) with 6 of 46. Half: 94% with 6 of 188.
- §4.4, sweep true, half aimed at the sector's path: 35% (N 20, mostly naming the tent: 60 of 70) with 10 of 70, and
  21% (N 40) with 0 of 21. Three quarters: 94% and 97%, with the warning on 70 of 187 and 36 of 97 (37% each).
- §4.4, sector true, a quarter stopping along the sweep's path: 35% (N 20).
- chord_random under the sweep: 15/7% at three quarters and 64/67% at all.
- Residual error with disagreement counted as no answer: 36% (N 20) and 23% (N 40), tent true with a quarter
  following random drawings.
- 1,480 of 4,000 never held; 571 of 2,297 passing (313 of 660, 220 of 1,130, 38 of 507).
- 28% (740 of 2,612); P11's 68% (103 of 152); 3 false alarms and 1 catch.
- [R6] memory note: correct. [R7] copied-function note: correct, 8 stands.

**Findings 1-7: closed in substance.** Every change is marked [R1]-[R7]. Nothing is stated as adopted, the probe is
labelled "not frozen in advance", and §8 lists the wrong-path kind as not run with predictions.

**Line for Will.** The pick is now stated as the head's ("The pick is the head's, as given in the head's
instruction"). Its figures are right. Three residual points remain, all low, for the head before the line reaches Will:
- R-a. *Plain words.* The line now names "the sector's path" and "the sweep". "Tent" is Will's own word (W-030 quotes
  him). I could not confirm that "sector" and "sweep" are his. If they are not, give the picture instead, as the
  head's own commit message does ("the cone-hanging drawing").
- R-b. *A claim not true as worded.* "Counting the writers who contradict themselves warns only when they stop along
  the true drawing's path, and then only if that drawing is the tent" says it warns only then. §4.3 shows the same
  count also fires on groups that are right: with the sweep true and settlers along its path, it flagged 20-71% of
  groups at three quarters and above. Say "it catches wrong answers only when…, and it also fires on some groups
  that are right".
- R-c. *An untested element in the pick.* The third clause, "carry, beside it, how many of the group's writers look
  like settlers", names no measure. The only per-writer settler sign this run measured is the self-contradiction
  count, which this run showed does not separate mixed groups from honest ones. The head may keep the pick, but the
  line should not imply that this count was tested as a settler gauge.

**Cosmetic.**
- §1 line 82 still describes the one separated mixture as "writers stopping along random drawings". About a quarter
  of that kind's passing writers do not stop (see [R2]).
- The §4.4 lead-in says the reviewer scored "straight settlers". Its third bullet, sector true, is the rule-shaped
  stopper instead.

Recheck verdict: the errata are correct in figures. R-a to R-c are wording points for the head. None changes a
number or needs a rerun.

REVIEW: pass with changes (3 findings: line-for-Will wording R-a to R-c; figures verified)
records/runs/20261027-mixed-populations/review.md
