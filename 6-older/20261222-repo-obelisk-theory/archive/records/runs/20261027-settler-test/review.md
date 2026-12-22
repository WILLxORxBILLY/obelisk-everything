# Review: a settler test per stand (tracker #76)

```text
tracker: #76   owner: quintus-prime   reviewer: starscream
reviewed: design, predictions, calibration and script at be17e63; results at 963b96d (the last commit touching
  records/runs/20261027-settler-test/ before this review). HEAD was a14c7f8 when the review finished; the two later
  commits do not touch this folder or any input.
verdict: PASS WITH CHANGES (5 findings: 2 major, 1 moderate, 2 minor). The numbers are right; two framings that
  reach Will are not.
probes: reviewer scripts in the session scratchpad (not in this folder; the head may copy them):
  .../scratchpad/rev76/probes/{rep76.py, tau76.py, six76.py, cal76chk.py}, logs in .../rev76/out/.
  All were run from an empty directory with /usr/bin/python3 3.9.6 and 4 workers, nothing else of mine running.
  They import settler76.py unchanged (blob 640c9795). The sector grid is 5ec09901ab51 (checked).
copied into this folder after the review (not committed in advance): review-probe-rep76.py, review-probe-tau76.py,
  review-probe-six76.py, review-probe-cal76chk.py, review-probe-rep76-output.txt, review-probe-tau76-output.txt,
  review-probe-six76-output.txt (cal76chk's one-line output was not saved; it is quoted under 'What I reproduced').
```

## Verdict in one paragraph

The run is honest and it reproduces. The predictions and the script were committed before the run. The thresholds
come from separate keys, and the committed code regenerates them. Every gate holds. I re-ran all 4,000 stands
with the committed script, and all eleven per-world rows match exactly. So do all 270 population cells. The
predictions are scored correctly. Two statements need rewording before the line goes to Will.

First, the blind spot is presented as a property of four looks: "not the test's design but the looks
themselves", "no comparison of fits can tell them apart", "never the sector-path kinds". It is partly a property
of the frozen operating point. One stricter setting, with its thresholds taken from the calibration keys only,
separates both sector-path kinds at 40 writers, and it nearly triples the warnings on the quarter-group case.

Second, "warns reliably once settlers are half the group or more" is false for the very settlers the next
sentence of the Will line is about.

A small reviewer probe also bears on the pick's open question. At six looks, straight settlers along the sector's
path are caught 97% of the time per writer, against 56% at four looks on the same stands.

## What I reproduced

1. **Order and provenance.** predictions.md at be17e63 has sha256 2d6af171… (equal to the working copy).
   settler76.py has blob 640c9795 at both be17e63 and HEAD. run-output.txt prints HEAD be17e63, that sha and that
   blob. The inputs' blobs are printed, and the only dirty files are the run's own outputs. Start 19:50:25
   follows the commit at 19:50:13.
2. **Thresholds.** From calib76.json, the worst drawing's 2.5% points are again 16.7693 (sector, straight settle)
   and 3.8206 (sector, stopped rule). The union rates are 1.3 / 5.0 / 2.6%. Those are the values frozen in the
   script, and `main_run` never calls the quantile code, so nothing was re-fitted.

   The calibration ran on an uncommitted blob, 15d0e07d, which git no longer holds. So I recomputed 200 of the
   2,000 calibration stands (every tenth) with the committed `cal_job`. Pass, kept windows, Δ_b and Δ_c are
   bit-identical on all 600 stand-drawings.
3. **Three cells, and in fact all of them.** I re-ran `run_job` on stands 0-3999 (keys rm64) in 770 s. `build_st`
   asserts gate 3 on every stand and world, and it held: the copied rule fit equals pilot64's `best`, and
   S_c ≤ S_a ≤ S_a on v2.1's grid. The stand table matches results76.json exactly on every world (pass,
   settler-like, by (b), by (c), the three-window counts, the Δ quantiles and the held-at splits):
   - honest movers under the tent: 17 of 1,267;
   - straight settlers toward the tent's path: 2,222 of 2,584;
   - straight settlers toward the sector's path: 1,265 of 2,507.

   Re-tallying every population cell with the committed `tally` gives 270 of 270 identical to results76.json
   "main". Gates 1 and 2 (through `mixed74.tally`) I did not re-run separately (see the
   end).
4. **Claims in RESULTS** checked against results76.json and tables-output.txt:
   - the false rates 1.3 / 5.4 / 2.6%;
   - the catch rates 86.0 / 50.5 / 60.0 / 87.3 (93.8 when held) / 47.1 (86.8) / 76.5 (94.5) / 72.9 / 90.4%;
   - the kinds separated: 3 at N 20 (to the tent's path, stoppers on the sweep's path, random place) and 6 at N 40;
     never chord_to_sector, route_to_sector or decel;
   - the quarter group: 15 / 19 / 33 of 117, and 105 (R_p 6) of 188 at half;
   - the drop: 17.1 → 2.2, 58.5 → 33.3, 11 → 81.6 (N 40, sweep, random stoppers at 100%), 21 → 72 at N 20, and
     a broken-answer maximum of 5 of 100.

   All are correct.
5. **Predictions scored.** I re-scored all 54 entries of P6 by hand. Exactly two were missed, and both were marked
   as coin flips (chord_to_sector at N 20 and 75%; route_to_sector at N 20 and 100%). All 18 kind verdicts held.
   P2, P3, P4, P5, P7, P9 and P10 hold as stated. P8 is honestly called "partly missed". The two misses are as
   described: route_to_tent at 100% left 6.7% wrong against a limit of 5, and broken answers reached 5% against
   3%. I count 16 checkable P8 entries, not 15. That is immaterial.
6. **W-030.** The quoted scope is an exact substring of the record in theory/APPROVALS.jsonl. Nothing is
   presented as adopted. The drawing rule stays unselected, and the pick is labelled as drafted for the head.
7. **Standing check, equations alone.** The owner wrote the equations-alone consequences down before the run
   (E1-E3: Δ_c ≥ 0; chord settlers and drifters are exact members of the straight-settle family; stoppers are
   exact members of the stopped rule). The estimand was reworded to "the share of passing settlers whose looks
   no rule path can imitate within the blur". That is what the standing check asks for.

## Check (4): degrees of freedom, units, and null calibration against a penalty

- **Degrees of freedom.**
  - Straight settle (b): 3 continuous parameters (the target's axis distance and height, and q).
  - Rule (a): 1 continuous parameter (pace) plus a choice of 3 drawings.
  - Stopped rule (c): 2 continuous parameters (pace and the stopping departure) plus the choice.

  These are counted correctly. With three kept windows there are 6 scalar residuals. The start is not fitted,
  which is disclosed (the brief's "start" is the observed look). At q = 1 the target is unidentified and (b)
  degenerates to a 2-parameter constant drift. The code handles this correctly by fitting a = (1 − q)H.
- **Units.** All three misfits are summed squared Euclidean distances in the (axis distance, height) half-plane,
  divided by sc² = (0.0125)². They are commensurate across the arms.

  But the blur is isotropic in (height, departure), not in (axis distance, height). In (r, h) its covariance is
  σ²[[2, −1], [−1, 1]], whose eigenvalues differ by a factor of 6.9. So the misfit is not the likelihood. It is
  also an errors-in-variables fit (each window's start look is taken as exact), consecutive windows share a look,
  (b) is not nested in (a), q is clipped, and (a) and (c) are grid minima.
- **Why null calibration is right here.** For all of those reasons Δ is not chi-square distributed. Any penalty
  formula (a χ² difference, AIC or BIC) would therefore be miscalibrated by an unknown amount. A null calibration
  on honest movers is the adequate correction, and here it is the better choice. It carried over: 5.4% on 1,661
  passing sector movers, against 5.0% on the calibration stands, which is within sampling error (see F5).
- **Its limits.**
  - It is marginal over the number of kept windows. On the calibration stands, three-window sweep movers are
    flagged 3.4% of the time and one- or two-window ones 0.6-0.8%.
  - It is conservative under the tent (1.3%), because each threshold is the worst drawing's.
  - It holds only for this pool, blur, look count and pass filter (all stated in §6).
  - The operating point (2.5% per arm, and a group null of 0.05) was not chosen for the group warning's power.
    F1 shows this matters.

## Findings (by severity)

### F1 (major): the blind spot is stated as a property of the looks; at four looks it is partly the operating point's

**Where.**
- RESULTS §1: "The reason is not the test's design but the looks themselves … no comparison of fits can tell them
  apart", and the group warning "never" separates the sector-path kinds.
- §6.2: "What it can catch is limited by the looks, not by the test."
- §6.3, the Will line's "can still get through", and the pick's "state the blind spot".
- The head's draft batch-5 report (a14c7f8) repeats the cause.

**Evidence.** The evidence for the cause is the design probe. Honest four-look paths lie within a median of 0.4-1.9
sc² of a straight settle. Sector-path settles lie within a median of 4.4 sc² of the rule family. Both are measured
in the test's own Euclidean metric with the start taken as exact. That shows that *this test* finds them close. It
does not bound what any comparison of fits can do. §8 itself lists noise-weighted fits and fitted starts as not
run.

**Adversarial probe (tau76.py).** This was the brief's "raise the thresholds" case. Raising the straight-settle
threshold alone cannot reach 1% under every drawing. The stopped-rule arm alone flags 2.5% of calibration sector
movers. With τ_b at the worst 1% point (23.35) and τ_c unchanged, the run's movers are flagged 0.7 / 4.6 / 1.2%.

So I raised both thresholds to the worst drawing's 0.5% point on the calibration keys only. That gives τ_b 26.27
and τ_c 5.78, and the union is at most 1% on calibration. I matched the group rule's null to the design
(p0 = 0.01; α = 0.01 unchanged) and re-tallied the run's stands with the committed `tally`:

| | frozen (16.77, 3.82, p0 0.05) | stricter (26.27, 5.78, p0 0.01) |
|---|---|---|
| honest movers called settlers, tent / sector / sweep | 1.3 / 5.4 / 2.6% | 0.2 / 1.4 / 0.4% |
| per-writer catch: straight settlers to the tent's / sector's / sweep's path | 86.0 / 50.5 / 60.0% | 71.3 / 33.9 / 35.6% |
| per-writer catch: stoppers on the tent's / sector's / sweep's path | 87.3 / 47.1 / 76.5% | 84.4 / 42.7 / 74.9% |
| per-writer catch: random place / drifters | 72.9 / 90.4% | 54.8 / 76.8% |
| pure groups flagged (worst truth) | 0 of 200 (N 20), 1 of 100 (N 40) | 1 of 200, 2 of 100 |
| kinds separated, N 20 / N 40 | 3 / 6 | 5 / 8 (only drifters fail at N 40) |
| sector-path straight settlers, lowest flagged % at 25 / 50 / 75 / 100%, N 40 | 18 / 69 / 98 / 100 (no) | 40 / 83 / 97 / 99 (**yes**) |
| sector-path stoppers, same, N 40 | 11 / 49 / 90 / 99 (no) | 42 / 82 / 97 / 100 (**yes**) |
| tent true, quarter aimed along the sector's path, N 20: wrong groups flagged by the count / by either warning | 15 / 33 of 117 | 41 / 56 of 117 |
| tent true, quarter stopping on the sector's path, N 20 | 15 / 26 of 98 | 36 / 43 of 98 |

**Answer to the brief's question ("is the power all in the tail?").** For straight settlers, per writer, a third or
more of the catch lies between the 2.5% and the 0.5% points. For stoppers almost none does: their stop sits far in
the tail. In groups, the opposite holds. The frozen point's false rate is high relative to its catch, so the
binomial count needs many hits. A stricter point with a matched null sees more mixtures, not fewer.

**Caveats.** This is one post-hoc variant, evaluated on the run's stands. Its thresholds came from the calibration
keys only, and its p0 was my choice. It is a reason to reword, not a result to adopt. The sector false rate came
out 1.4% against a 1% design, which is the same overshoot as the frozen 5.4% against 5%.

**Change.**
- Scope §1, §6.2, §6.3 and the Will line to "this test at its frozen operating point (each threshold at the worst
  drawing's 2.5%; group null 5%)".
- Drop "no comparison of fits can tell them apart" and "not the test's design".
- State that the size of the blind spot depends on the operating point. Cite the reviewer's variant as the
  reviewer's.
- The pick's "state the blind spot" should not state it as fixed. A frozen re-test of the operating point (and of
  look count, F3) belongs before any real use.

### F2 (major): "warns reliably once settlers are half the group or more" is false for the kinds the Will line is about

**Where.** The Will line ("Counted over a group, it warns reliably once settlers are half the group or more") and
RESULTS §1 ("the count works when settlers are half the group or more").

**Evidence.** Lowest-truth flag shares at 50%, frozen rule:
- sector-path straight settlers: 38% (N 20) and 69% (N 40);
- sector-path stoppers: 21.5% and 49%;
- drifters: 3% and 11%.

At 75% the sector-path stoppers are 48% at N 20 and the drifters 31% and 50%. The Will line's next sentences are
about exactly the sector-path settlers, so a reader takes the "half" sentence to cover them.

**Change.** Say, in plain words: for settlers the test sees well, from half the group; for those heading along the
path of the drawing that keeps each cell within its own distance from the top point, only from three quarters with
40 writers, or when they are the whole group with 20; for slowing drifters, only when they are the whole group.

### F3 (moderate): six looks, the pick's open question; a reviewer probe says the per-writer blind spot largely closes

**Probe (six76.py; 397 s).** 1,200 fresh stands (keys sr76six). Each stand was generated with six noise-free looks.
The four-look and six-look versions are the same records and the same noise draws, truncated. For each look count
I recalibrated both thresholds the owner's way (2.5% each, worst drawing) on stands 0-599, and tested on stands
600-1199:

| | 4 looks | 6 looks |
|---|---|---|
| thresholds τ_b / τ_c | 14.93 / 3.44 | 14.57 / 2.29 |
| honest movers called settlers (test half), tent / sector / sweep | 2.5 / 5.7 / 3.5% | 2.1 / 6.0 / 5.7% |
| straight settlers to the tent's / sector's / sweep's path, caught among passing | 86.1 / **55.8** / 67.9% | 99.4 / **96.7** / 98.5% |
| noise-free rule misfit of sector-path settlers, median (sc²) | 4.2 | 14.3 |

The four-look column agrees with the run (50.5% on the run's stands), which is a sanity check.

**Caveats.**
- I extended v2.1's pass checks to five windows (chi-square at 8 degrees of freedom; nothing else changed).
- The calibration is small (about 200-600 passing per drawing), and the six-look sweep false rate (5.7%) is above
  5%.
- At the declared settle rate of 0.6, a settler has covered 87% of his way by the fourth look. The extra looks
  therefore show near-stillness, and a gentler settle would gain less.
- I did not run stoppers, drifters or group tallies at six looks.

**Change (recommended).** RESULTS §6 and §8 correctly say "not run". Record this as the reviewer's probe beside
that line, so the head's pick ("measure whether more looks close it") carries the evidence that they probably do
for straight settlers. That partly bears out the owner's "limited by the looks", but as "limited by four looks at
this operating point".

### F4 (minor): §6.4 contradicts its own numbers

"Together they still miss most wrong answers when a quarter of the group settles along the sector's or the sweep's
path … (28% and 67% of those wrong groups flagged at N 20)." 67% flagged is not missing most. Either drop the
sweep's path from the sentence or say "miss most along the sector's path (28% flagged) and a third along the
sweep's (67% flagged)".

### F5 (minor): "held up on fresh writers"

§1 says the 5% design "held up on fresh writers". Under the sector it came out 5.4% (90 of 1,661). That is within
sampling error: the 95% interval is about 4.4-6.6%, and the threshold rests on 20 exceedances among 800
calibration movers. But it is above the design. The group null p0 = 0.05 sits below the realized rate, which had
a small cost here (1 of 100 pure sector groups flagged at N 40). Say "came out 5.4%, within sampling error of the
5% design". The Will line's "about one time in twenty at worst" is acceptable.

## Not findings (checked and fine)

- The settle fit uses the raw look, while the rule fit projects it onto the domain. Kept windows require
  departure and height above 3 sc, so the projection can only clip heights above the cap. Starts are at
  0.4-0.85, so it is a no-op here.
- The "87-95% once the stop shows" figure is correct for stoppers held at looks 1-3. The overall stopper catch
  (47% on the sector's path) is also reported.
- Resource accounting: `/usr/bin/time -l` wraps the whole process from start. The 380 MB is correctly called
  the largest single process's peak and not the total.
- No GitHub, no external writes, no adoption language.

## What I did not check

- I did not re-run gates 1 and 2 through `mixed74.tally` myself. I reproduced results76.json's per-stand table
  and all 270 population cells with this file's own `tally`, and gate 3's assertions held in my run.
- I did not re-run the planning run (plan76) or the design probe.
- At six looks: stoppers, drifters, random kinds, group-level separation, the drop, and a calibration the size of
  the owner's.
- Operating points other than the one in F1. I did not search for the best one, and it should not be searched
  for on the run's stands.
- Whether noise-weighted fits in (height, departure) or fitted starts gain power at four looks.
- The tracker itself: I had no tracker tool. The brief names #76, and the run folder and commits cite it.
- The package test suite (`python -m pytest package/tests`). No package file changed in the reviewed commits.
- Lean: none is involved.

## Recheck (tracker #76; RESULTS.md at cd48d38, wording and figures only)

**What I compared.** I compared the diff 963b96d..cd48d38 of RESULTS.md against review-probe-tau76-output.txt,
review-probe-six76-output.txt and results76.json. Nothing was re-run.

**Correct and labelled.**
- **The stricter variant (§4.4, §1, §6, §7, §8).** All of these are quoted correctly, and the variant is labelled
  as the reviewer's, post hoc, not frozen and not adopted:
  - the thresholds 26.27 / 5.78;
  - the false rates 0.2 / 1.4 / 0.4%;
  - per-writer catches of 34% (against 50.5%), 71%, 36%, 55% and 77%;
  - 5 and 8 kinds, with both sector-path kinds separated at 40 writers and only the drifters failing there;
  - 41 of 117 (against 15) and 56 (against 33);
  - pure groups flagged 1 of 200 and 2 of 100.

  The caveats are also there: one post-hoc choice, a sector rate of 1.4% against the 1% design, and no search on
  these stands.
- **The half-the-group shares.** 38 / 69, 21.5 / 49 and 3 / 11 are correct in §1 and in the Will line.
- **The six-look probe.** 97% against 56%, 86 → 99, 68 → 98.5, and the median misfit 4.2 → 14.3 are all correct.
  All five caveats appear in §4.4 and again beside the pick, labelled as the reviewer's and "not run under
  predictions".
- **F4.** 28% and 67%, "miss most … miss a third", is correct.
- **F5.** 5.4% (90 of 1,661), within sampling error but above the design, with the group rule's chance rate
  slightly below the realised rate. Correct.
- **The pick.** It is stated as the head's. The question to Will is unchanged, and nothing is adopted.

**Still to change (minor; none changes a conclusion).**
- **R1. A sentence in §1 is wrong, and the error is mine.** §1 now says: "Settlers heading along the sector's path
  are separated only at three quarters with 40 writers, or when they are the whole group with 20." That follows
  the wording I suggested in F2, and that wording was wrong for *straight* settlers. results76.json shows they
  separate from three quarters at **both** sizes: 83.5% lowest at 20 writers and 98% at 40. The sentence is right
  only for *stoppers* on that path, which separate from three quarters with 40 and only as the whole group with 20.
  Suggested correction: "straight settlers along the sector's path from three quarters of the group; stoppers on
  that path from three quarters with 40 writers, and only as the whole group with 20."
- **R2. The Will line reads the shares as typical.** It says "it warned on only 38% of groups of 20 and 69% of
  groups of 40". These are the lowest of the three drawings (with the tent true they are 55% and 89%). Say "in
  the worst of the three drawings, only 38% …" or "as few as 38% …".
- **R3. The markers "[F1]" and "[F2]" sit inside the quoted Will line.** These are labels Will did not make up.
  Strip them from the text that reaches him (CLAUDE.md, principle 4).
- **R4. §6 item 1 still says the false rate "carried over to fresh writers: 1.3 / 5.4 / 2.6%, against a design of
  at most 5%".** Add F5's qualifier there ("the sector's 5.4% within sampling error of the design").

**Recheck verdict.** The figures are right and the labels are right. Four small text changes remain: R1 to R4.

REVIEW: pass with changes (4 findings)
records/runs/20261027-settler-test/review.md
