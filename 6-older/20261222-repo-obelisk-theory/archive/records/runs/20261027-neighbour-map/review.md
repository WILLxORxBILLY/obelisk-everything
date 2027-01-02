# Neighbour map: independent review (tracker #56)

```text
tracker:   #56            owner: ratchet            reviewer: starscream            date: 2026-10-27
reviewed:  branch claude/obelisk-head-handover-a8d468 at aa3ee52 (predictions and script 92e818c; stage 1 07f5bb7;
           stage 2 aa3ee52). Only records/runs/20261027-neighbour-map/ is #56's; no package/ or theory/ change in #56's commits.
method:    read predictions.md, nbmap.py, stage2.py, RESULTS.md, PROPOSED-RULE.md, diag_c2*, run and stage-2 outputs,
           package flow.py and regions.py (blobs e95d5338, 6fff659e, as pinned); reran points with the committed
           nbmap.job_full / job_p0 (package unchanged), /usr/bin/python3 -I from an empty scratch directory, 4 workers.
verdict:   PASS WITH CHANGES (6 findings)
```

## Verdict in plain words

The map itself holds. I reran 15 of its full runs at 45 and 90 degrees (every drawing, both conversions, plus the
135-degree control) and got the committed numbers bit for bit; the screen values also reproduce exactly. The wedge
arithmetic is right (51.68 to 169.57 degrees on the grid). The threshold table survived a deliberate attack: 107 points
just under each threshold at and above each threshold angle, run in full, none reached its threshold and none had a
full shift larger than its screen value.

What does not hold is the claim that the screen never underestimates. It was true of the 604 runs made only because
those runs were chosen by large screen value (plus a random sample at 45 to 120 degrees). At points the selection could
not reach, the full shift is larger than the screen value, sometimes infinitely so: when the neighbour sits inside the
cell's own region, the screen says exactly zero and the full shift reaches 0.057. That matters most for the proposed
loneness rule, whose cheap form would pass such a cell as lone.

## Findings, by severity

### F1 (major). "The screen never underestimated" is a property of the selection, not of the screen.

On grid points the run screened but never ran in full, I ran (all at the committed settings via `nbmap.job_full`):

- **Neighbour inside the cell's region (B covered by A).** 925 screened (point, drawing) cases on the grid, at 15, 30
  and (sweep) 45 degrees, all with P0 = 0 (max 2.8e-17), none run in full. Of 28 I ran, 19 have a non-zero shift, for
  example: sweep `c0.25|A0.9,4|B0.1,3|15` 0.0568; sweep `c0.25|A0.9,4|B0.2,2|30` 0.0526; sector `c0.25|A0.7,4|B0.4,2|15`
  0.0243; sweep `c0.25|A0.9,4|B0.1,1|45` 0.0182; tent `c0.25|A0.9,4|B0.6,1|30` 0.0091. Mechanism, checked on the first:
  the cell moves toward the surface, its region shrinks, and the neighbour is uncovered mid-window (covered at t = 0.05,
  uncovered by t = 0.10), then moves and pulls the cell. The "shift is zero under heredity" expectation (#51) therefore
  holds only while the neighbour stays covered; it is an instantaneous statement, not a one-window one. (Seven of the 28
  stayed covered all window and gave exactly 0.)
- **Neither cell covered, small angles.** 48 deliberately chosen unrun points (cell high, neighbour low, 15 to 60
  degrees): FULL > P0 at 7, all at 15 or 30 degrees: tent `c0.25|A0.9,3|B0.3,1|15` FULL 0.00364 against P0 0.00242
  (1.50 times); tent `c0.25|A0.9,1|B0.3,1|30` 1.17; tent `c0.25|A0.9,1|B0.1,3|15` 1.10; sweep `c0.25|A0.9,2|B0.2,2|15`
  FULL 0.0713 against P0 0.0113 (6.3 times); sweep `c0.10|A0.9,2|B0.2,2|15` 2.5 times.
- **Off the grid, same azimuth directly below** (the brief's adversarial case). With neither cell covered the screen's
  direction is right (cosine between the full and screen shift vectors 0.976 to 1.000 over 21 runs; the height
  component has the right sign every time), but its size is not a bound: tent `c0.10|A0.8,3|B0.2,1|0` 1.40 times,
  tent `c0.25|A0.7,2|B0.3,4|0` 1.13, sweep `c0.25|A0.7,2|B0.3,4|0` 1.03. With the neighbour covered the screen is zero and
  its "direction" is finite-difference noise (cosine -0.94 and -0.70), while the full shift is 0.038 and 0.056.

What this changes:
- N4's "conservative part held" is true of the runs made, but the selection could not have found a miss; had these
  points been run, N4 would have missed by its own criterion (more than 3 exceptions). Say so in the N4 row.
- RESULTS §3.1, "these counts are upper bounds on the pairs whose FULL shift exceeds each threshold, as far as tested",
  is false at 15 and 30 degrees under every drawing and at 45 under the sweep (e.g. covered points count as P0 = 0 but
  shift up to 0.057; sweep at 45, conversion 0.25: a P0-zero point shifts 0.018). Restrict it to the angles where it was
  tested and held (60 to 120), or drop it.
- §3.3, §6 ("P0 bounded the full shift in every run made") and the brief's claim "never underestimated (observed, not
  proven)" need the selection stated next to them, with the covered-neighbour counterexample.
- The threshold table (§3.2) is **not** affected: every threshold angle is 60 degrees or more, no grid point at 60 or
  more has a covered cell (the screen's coverage flags), and my 107 targeted runs at those angles found no FULL > P0.

### F2 (major, for PROPOSED-RULE.md). The cheap form of the rule passes cells it should set aside.

Step 2.1 computes Ŝ from the starting pull with all present cells. A neighbour inside C's own region gives Ŝ = 0, so C
passes as lone, while its one-window shift can be 0.057, more than five times the bar (F1). A neighbour outside C's region
can give Ŝ = 0.0024, below f·b = 0.003, with a full shift of 0.0036 (tent `c0.25|A0.9,3|B0.3,1|15`). Both are a
deliberately bad input passing. The text "That is an observation, not a proof. The protocol should either prove it ..."
cannot stand: it is now known false, so it cannot be proved. Before quintus-prime takes the rule, the owner should
restrict 2.1 (for example: any neighbour that C covers, or that is within a stated angle, sends C to the full form 2.2 or
to "not lone"; or a safety factor taken from a sample that includes covered and low-screen points), and state the
covered-neighbour case explicitly. The sentence "the full shift was at most 0.94 of Ŝ" must carry the selection caveat.

### F3 (minor). The "largest shift" figures are lower bounds, chiefly for the sweep.

They are maxima over points chosen by screen value, which the report itself says misranks the sweep (§3.4). Running the
next 20 unrun points by P0: sweep at 45 degrees, conversion 0.10, `c0.10|A0.9,4|B0.9,4|45` shifts **0.0574**, above the
reported 0.049 and above the tent's 0.047 (so §1's "about 0.05" at 45 degrees is about 0.057, and at this conversion the
sweep, not the tent, has the largest found shift at 45); sweep at 90, conversion 0.25, `c0.25|A0.9,2|B0.9,4|90` shifts
0.0162 against the reported 0.013 (still below the tent's 0.022). The §1 sentence "Each figure is the largest found
among the points actually run in full" is there; add "so they are lower bounds, and for the sweep loose ones", and
recheck the N2(b) and §3.4 drawing-ranking sentences, which rest on the same selection.

### F4 (minor). "Exactly zero only beyond the wedges" overstates "only".

Beyond the wedges the shift is exactly zero, and this holds over the whole window, not only at the start: a lone cell's
wedge half-width never grew over the window (15 starts per drawing, h 0.1 to 0.9, departure 0.1 to 1.0) and its azimuth
is conserved, and in 18 interacting-pair runs no cell's outer wedge edge moved outward (interacting cells drift toward
each other). But zero also occurs inside the wedges: a neighbour that stays covered all window gives exactly 0 (e.g. tent
`c0.25|A0.9,4|B0.4,1|15`). Write "zero whenever the wedges do not overlap" (sufficient, not necessary). Also §4 says the
135-degree control shifts "at most 2e-5"; the run gives 2.05e-5 (tent), as §5 says ("≤ 2.1e-5"). Make them agree.

### F5 (minor). The height pattern for the sweep is read from the screen.

§3.4's "tent and sweep: the shift grows with both heights; sector peaks at equal heights" comes from P0 tables at 75 and
90 degrees. For the sector and tent the full/screen ratio is fairly stable, but for the sweep it runs 0.01 to 0.62, so
the sweep's pattern should be labelled a screen pattern or confirmed with full runs. (The full runs I made are consistent
with "both high" for the sweep at 45 degrees, but I did not map it.)

### F6 (low, bookkeeping).

- The run folder has no `brief.md` (records/runs/README.md: the lead writes it). For the lead.
- RESULTS' header says stage 2 ran "stage2.py at HEAD 8524a51"; stage2-output.txt says stage2.py was "(not at HEAD)"
  at run time. Its run blob 73f13ed equals the committed file at aa3ee52, so provenance holds; reword to "uncommitted at
  run time, blob 73f13ed, committed unchanged in aa3ee52".

## Confirmed

- **Predictions before the run.** 92e818c committed 15:21:32 CDT; run started 15:21:44; the run printed predictions blob
  660ba055 and nbmap.py blob 5bde0b1c, both at HEAD; nbmap.py is unchanged through aa3ee52. The wiring output in dev/ was
  committed in the same commit, so "predictions not changed after it" cannot be checked from git; it is the owner's word.
- **Reproduction.** 15 full runs reproduce bit for bit (diff 0): the top full point at 45 and at 90 degrees for each
  drawing and conversion (12, e.g. tent `c0.25|A0.9,2|B0.9,4|45` 0.0597968, sector `c0.10|A0.9,4|B0.9,4|90` 0.0018898,
  sweep `c0.25|A0.9,2|B0.9,4|45` 0.0955844) and C3 under all three drawings (max 2.05e-5). Their P0 values reproduce exactly.
- **Wedge arithmetic.** `wedge_half_width = acos((1-h)/r)`; on the grid the smallest sum is 2 × 25.84 = 51.68 degrees
  (h 0.1, departure 0.1) and the largest 2 × 84.78 = 169.57 (h 0.9, departure 1.0). The 49.2 figure is the audit's
  (height 0.0), reconciled correctly in §4.
- **N6 correction.** Read in `flow.run`: when any not-yet-flagged cell's half step has departure ≤ 0, `v1 = v0` (an
  Euler step for every cell); the script's surface neighbour (departure -5.6e-17, `landed=False`) triggers it once, then
  is flagged landed; `FlowCell.from_cell` would have flagged it at the start. The diagnosis in RESULTS §5 is right, and
  "a tiny velocity forcing a tiny step" was rightly withdrawn.
- **Scoring.** N1, N2(a), N2(b), N3, N5, N7, N8 are scored as their pre-stated criteria say. N4: see F1. Stage 2 is
  labelled not pre-declared, adds no predictions, and selects exactly the first report's "unrun" set (369 sweep points,
  3 quadrature points); its numbers match out/stage2/.
- **No application leakage, nothing adopted.** Every claim is scoped to the declared synthetic law; the W-030 scope is
  quoted verbatim from theory/APPROVALS.jsonl line 65; W-032's bar and W-035's "lone cells only" are quoted as recorded;
  the proposed rule is marked PROPOSED, with f, the azimuth conversion and "present" left open. The drawing-contrast
  result is reported as information about the drawing question, with no drawing claimed.
- **Runtime** is reported as whole-process wall time (`time`), including start-up and the report.

## Not checked

- A full rerun of nbmap.py (26 min) or stage2.py; only the 15 points above and my own adversarial points were run.
- analyse.py's worst-case and by-height tables, the N2(a) win counts, and the S2d random sample.
- The default-quadrature comparison (N7), beyond trusting stage-2 output.
- Step 1 of the proposed rule for three or more cells beyond the 18 pair runs in F4 (no counterexample found; not proven).
- Whether the cheap form can be repaired by a single safety factor; that is the owner's to propose.
- Package tests (no package change in #56).

Reviewer's scripts and outputs (not part of the record) were in the session scratchpad; every adversarial point above is
named by its `nbmap.key` and reruns with `nbmap.job_full((pt, drawing, "low", tag))`.

REVIEW: pass with changes (6 findings)
records/runs/20261027-neighbour-map/review.md

## Recheck (tracker #56)

```text
rechecked: 685e956 (errata F1-F6 by the owner, committed by the head with brief.md), diff against 6472d69 (this review)
           for RESULTS.md, PROPOSED-RULE.md, brief.md; review.md's original sections unchanged in 685e956.
method:    read the diff; checked each quoted number against my run outputs from the first pass and against the
           committed screen and full outputs (out/, out/stage2/); no new simulation.
verdict:   PASS WITH CHANGES (1 finding, a count error that originates in this review)
```

**Each finding, as worded.**

- **F1, closed.** §3.1 now limits the "upper bounds" sentence to 60 to 120 degrees and says plainly that it fails at 15
  and 30 degrees under every drawing and at 45 under the sweep. §3.3 says the 604-run result is a property of the
  selection and lists the three counterexample classes with their keys and ratios (1.50 tent, 6.3 sweep, 1.40 directly
  below, all as I found them). §6 and "Does not establish" say the screen is not an upper bound in general. The 925 count
  and its split (tent 209 and 33; sector 150 and 16; sweep 402, 107 and 8) match the screen's coverage flags exactly.
- **§3.2's argument that the thresholds are unaffected holds.** Every threshold angle in the table is 60 degrees or
  more (the lowest is the sector's 60 at conversion 0.10, below 0.01). The screen's coverage flags put no covered cell
  at 60 degrees or more. No full run at those angles exceeded its screen value: the largest ratio in the 604 committed
  runs is 0.94, and none of my 107 threshold-targeted runs, nor the 60-degree points among my 48, exceeded it. The
  paragraph correctly says the angles are "settled in that sense and not proven", since points below a threshold still
  rest on the screen.
- **F2, closed.** Step 2.1 of PROPOSED-RULE.md now always uses the full run with all present cells, and states that a
  covered neighbour counts as present and is run in full. Step 2.2 makes the screen an ordering pre-filter that "must
  not let a cell through". The old "at most 0.94 of Ŝ" and "prove it" text is gone; the counterexamples, including the
  tent point that passed below f·b, are stated. A covered neighbour cannot pass step 1 either (a covered cell lies within
  the coverer's wedge), so nothing in the rewritten rule passes it. The added open item on step 2's cost is fair.
- **F3, closed.** §1's table reads "at least", with 0.057 at 45 degrees (step 0.10); my two points (0.0574 at
  `c0.10|A0.9,4|B0.9,4|45`, 0.0162 at 90 degrees, step 0.25) are carried in §1 and §3.1, the 90-degree headline correctly
  stays the tent's 0.022, and §3.4, the worst-case paragraph and N2(b) now say they rest on a screen-chosen sample.
- **F4, closed.** "Whenever", sufficient not necessary, with the stays-covered zero example; the whole-window statement
  is attributed to my checks, not presented as proven (three or more cells stays under "Does not establish"). C3 is
  2.05e-5 in both places.
- **F5, closed.** The sweep's height pattern is labelled a screen pattern, not confirmed in full.
- **F6, closed.** brief.md is present and cites tracker #56; the stage-2 provenance line now says stage2.py was
  uncommitted at run time, blob 73f13ed, committed unchanged in aa3ee52.
- **N4 scoring, honest.** "Held on the runs made", with the statement that the selection could not have found a miss
  and that N4 would have missed by its own criterion had the reviewer's points been run.

**R1 (low; my error, carried into the record).** My F1 said 19 of the 28 covered-neighbour runs moved the cell and 7
gave exactly 0. Recounted from my output: **20 moved and 8 gave exactly 0** (zeros: tent `c0.25|A0.9,4|B0.4,1|15`,
`B0.3,1|15`, `B0.5,1|15`, `B0.4,1|30`; sector `c0.25|A0.7,4|B0.3,1|15`, `B0.4,1|15`; sweep `c0.25|A0.9,4|B0.1,1|15`,
`B0.2,1|15`). RESULTS §3.3 ("19 of the reviewer's 28", "The 7 whose neighbour stayed covered") and the N4 row ("19
covered-neighbour runs") repeat it; they should read 20 and 8. Also, "stayed covered all window" for the zeros is my
inference from an exact-zero shift, not a traced coverage history; "gave exactly 0" alone is what was measured. No
conclusion changes: the N4 miss (more than 3 exceptions) and the 0.057 maximum stand. The owner can close this without
another recheck.

**Not rechecked:** anything outside the 685e956 diff; no rerun was made for the errata, and none was needed.

REVIEW: pass with changes (1 finding)
records/runs/20261027-neighbour-map/review.md
