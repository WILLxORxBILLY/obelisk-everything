# Review: real-motion scope v2, population pilot (tracker #64)

```text
tracker: #64   owner: quintus-prime   reviewer: starscream
reviewed: c2e982e (post-run files) on top of d55f6e8 (SCOPE-V2.md, predictions.md, pilot64.py, brief.md,
  plan files, dev/). The branch HEAD at review time was 71ebbd0. The commits after c2e982e touch only #70 and #68,
  and none of them changes the run folder, the imported #43/#29 modules or package/src.
verdict: PASS WITH CHANGES (8 findings: 1 high, 2 medium, 5 low)
```

## What I did

- **Provenance.** `run-output.txt` prints HEAD d55f6e8, predictions sha256 `b1cbe1e3…` and that same commit
  (17:01:23) as the last one to touch predictions.md. The run started at 17:01:43, from an empty scratch directory.
  At start the run folder held nothing uncommitted except the run's own output files. I recomputed the
  predictions' sha256 and it matches. pilot64.py is blob e63ac53f at both d55f6e8 and HEAD, and the sector cache
  hash-object is `5ec09901ab51…`. **Check (1) holds.**
- **Reproduction from the committed script.** I imported pilot64.py unchanged and ran it from an empty scratch
  directory with 4 workers, about 4 minutes in all. I regenerated all 2,000 D-pool stands and scored them at
  Gaussian blur 0.01 and 0.03, plus every adversary at 0.01. I then recomputed 56 tallies against
  `results.json`. All 56 are **identical, dict for dict**:
  - D at 0.01 and at 0.03, three windows, both families, ×1.25 and ×1.0, at every N. This covers settings that
    count (D 0.01 PB at N = 5 to 40) and every 0.03 setting.
  - decel_dd, drift_down and stationary at 0.01, both families, at every N.
  - The scripts are at `/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-handover-a8d468/a0119b2f-1660-49cc-864b-7333a2e7cf45/scratchpad/scripts/repro64.py` and `…/scratchpad/scripts/mixed64.py`. Their output is in `…/scratchpad/out64/`. These are scratch files and are not committed.
- **Gate (2).** From `run-output.txt` (GATE line):

  | arm | measured | reference |
  |---|---:|---:|
  | iso3 timed 0.01 | 20.88% | 20.9% |
  | iso3 route 0.01 | 21.13% | 20.7% |
  | iso3 timed 0.03 | 44.15% | 42.0% |
  | iso3 route 0.03 | 45.08% | 42.6% |
  | reader route 0.01 | 32.23% | 31.0% |

  All are within the 6 points the gate allows. All seven self-test tables printed the required verdict. I read
  `counts()` and `rule_selftest()`, and the four "must not count" cases and the "1 in 50 under each truth" case
  test what predictions.md §0 says they test.
- **Counting rule and choice (3).** From `results.json`:
  - 24 eligible settings (gauss, n3, ×1.25, `all`).
  - PB counts in 8 and PS in 5. The CHOICE line reads PB worst adversary share 0.0, so PB governs, as the
    pre-fixed rule says.
  - The code applies C1 to C4 exactly as written. One-window and rounding settings are never entered in the
    count, and the choice reads only the n3 ×1.25 PB rows for the four named adversaries.
- **The claims (4).** Each matches the data:
  - **Stationary and constant-speed drifts:** 0 batches named at ×1.25, both families.
  - **decel_dd:** PB 193 + 100 + 50 = 343 of 350 at N ≥ 10. Named tent 11 and sector 39 at N = 40.
  - **Tent at 0.03, D, PB:** named 25/400, 17/200, 13/100 and 3/50, against sweep 379/400.
  - **One step, 0.03, D, PB, N = 40:** tent confusion [41, 1, 8], so 9 of 50 wrong and 8 of those named the sweep.
  - **Rounding, no checks, FLOOR 0.01, n3, N = 40:** tent route-only wrong 19 of 50 (38%), timed wrong 2 of 50.
  - **(b) excluded shares and P10's 4.7 points:** both rechecked against `results.json`. P10's 4.7 points is
    FLOOR, n1, N = 10, tent, named 192 and 200, so both arms are at least 80% named, as the prediction requires.
- **False passes (5).** I derived the rates in closed form; see F5 below and the box after the findings. Exact
  values:

  | form of the check | check σ | M | G1 |
  |---|---|---:|---:|
  | #43's (x, y, h) form | ×1.0 | 4.11% | 4.72% |
  | #43's (x, y, h) form | ×1.25 | 1.01% | 0.78% |
  | restated (height, departure) | ×1.0 | 1.000% | 1.000% |
  | restated (height, departure) | ×1.25 | 0.075% | 0.036% |

  falsepass64.py's Monte Carlo figures (4.15 / 4.71, 1.02 / 0.79, 1.01 / 0.97, 0.09 / 0.04) agree within
  sampling error. **Confirmed.**
- **Will's words.** I checked them programmatically against `theory/APPROVALS.jsonl`:
  - RESULTS §9's W-030 quote is identical to the record's scope field.
  - The quoted words of W-030 to W-033 and W-035 in SCOPE-V2 §0 are substrings of the record.
  - W-034 is given as "we can determine later" followed by a gloss ("activation stays out of the motion"). The
    gloss matches the record's reading, which says no ruling either way.
- **Adversarial runs.** I ran two:
  - mixed populations (row 20), which became F1;
  - the check-margin question, answered by the run's own ×1.0 rows plus a noise-free noncentrality calculation,
    which became F2.

- **Probe files.** review-probe-repro64.py, review-probe-mixed64.py, review-probe-repro64-output.txt and review-probe-mixed64-output.txt in this folder are the reviewer's probes, copied from the scratchpad after they ran; they were not committed in advance.

## Findings, by severity

**F1 (high). PB, the governing family, lets a batch of drifters be named once one true mover joins it, and the
drifters then set the answer.** RESULTS calls the PB guards adequate without that qualifier.

*What I ran.* I reused the committed functions (`stand_stats`, `decide_batch`) on the reproduced stands:
- D pool, Gaussian 0.01, three windows, ×1.25, N = 20, 200 batches per cell;
- m true movers from stands 0-999 and 20 − m constant-speed drifters from stands 1000-1999, so no mover and
  drifter share a stand.

| movers (truth) + drifters | PB named | PB names (tent / sector / sweep) | PS named |
|---|---:|---|---:|
| 0 movers + 20 drifters (any of the three) | 0/200 | – | 0/200 |
| 1 tent + 19 drift_down | 21/200 | 0 / 0 / **21** (all wrong) | 0/200 |
| 1 tent + 19 drift_in | 19/200 | 2 / **17** / 0 | 0/200 |
| 1 sweep + 19 drift_in | 150/200 | **63 / 51** / 36 (114 wrong) | 0/200 |
| 2 sweep + 18 drift_dd | 188/200 | 46 / 1 / 141 | 0/200 |
| 2 tent + 18 drift_down | 40/200 | 14 / 0 / **26** | 0/200 |
| 4 sweep + 16 drift_in | 200/200 | 37 / 1 / 162 | 200/200 (199 right) |

*What it shows.* A single true mover lifts the pooled M and G1 statistics over their batch thresholds. Every
drifter then enters the pooled score, and the drifters' straight paths choose the drawing. PS never names a
batch with m ≤ 2: k_min(20) = 3 stands must pass on their own. When PS does name a batch, it is almost always
right. So **the batch-level checks can name a drawing from the drifters alone**, the case SCOPE-V2 §5.4 row 20
flags as untested.

*Where this leaves the write-up.* SCOPE-V2 discloses the weakness ("weaker against a batch that mixes true
movers with drifters (row 20, untested)"), and the pre-fixed choice rule was applied correctly. But:
- that rule's adversary criterion only tests pure populations;
- its second criterion ("counts in strictly more settings") structurally favours the more permissive family.

As a result, the run picked the family that is weaker against the population a real corpus is most likely to
contain. RESULTS §1 and §9 say PB "stop[s] stationary stands and constant-speed straight drifts as well as the
per-stand checks do". That holds only for batches made entirely of drifters.

*Required.*
1. Qualify that sentence wherever it appears (§1, §9, the commit summary as carried forward).
2. Record row 20 as now shown to fail under PB, not merely untested.
3. Before SCOPE-V2 goes to Will or into a protocol, take to the head the question of whether PB may govern
   without a mixed-population criterion.

I am not proposing the remedy. A mixed-batch criterion in the choice rule, or a per-stand floor under PB, are
the obvious candidates.

**F2 (medium). "Nothing counts at three hundredths" is a product of the ×1.25 check margin. The run's own ×1.0
rows show it, and RESULTS does not report them.**

*From `results.json`, reproduced exactly.* At the true σ (×1.0), PB counts at 0.03 in:
- D at N = 20 (tent 82/100 named, 1 wrong) and N = 40 (50/50 under every truth, 0 wrong);
- SURF at N = 40.

At ×1.0 the constant-speed adversaries are still named in at most 0.5% of batches.

*Why the margin does this.* The pooled G1 gate compares Σ SSE/(f²σ²) with χ²₉₉(4K). With true per-stand
noncentrality λᵢ, the batch passes for large K only if the mean λ exceeds 4(f² − 1):

| check factor f | 1.0 | 1.1 | 1.25 | 1.5 |
|---|---:|---:|---:|---:|
| mean λ needed | 0 | 0.84 | 2.25 | 5.0 |

This is an offset per stand, and it does not shrink with N. Noise-free, on all 2,000 D stands, the tent's mean λ
at 0.03 is 2.77 (median 0.67; 71% of stands below 2.25). So at f = 1.25 the tent clears the offset only by about
0.33 per stand, against a √K term of about 6.6/√K. That needs on the order of 400 stands, against about 6 at
f = 1.0 and about 17 at f = 1.1.

*What should change.* "This is #43's asymmetry, and pooling does not remove it" (§1) is therefore not established
as worded. Under PB, pooling does remove the asymmetry when σ is known, and the tent's rare naming at 0.03 comes
from how much the guard depends on knowing σ. The answer to the brief's question is **yes**:
- it is a check artefact that a different multiplier changes;
- the scope should say so;
- the 0.03 line, and K3 ("withdrawn" if any 0.03 setting counts), should be read with the ×1.0 rows beside them.

The counting result under the frozen ×1.25 rule stands as reported. What needs rewording is the reading of it.
The scope should also state that the real test's ability to name the tent at 0.03 depends on how tightly σ_look's
upper bound is known, which is a quantity S1 has to supply.

**F3 (medium). The plain-words figures in §1 and in question 1 to Will are misstated.**

- "With at most 0.6% wrong" (§1) and "at most 6 wrong in 1,000 batches" (§10 question 1) are both wrong. Among
  the 8 counting settings, the worst per-truth timed error is **1.0%**: SURF N = 20 sweep, 1 of 100, and FLOOR
  N = 20 sweep, 1 of 99. Pooled over all 8 settings it is 5 wrong of about 3,000 named.
- "named in only 3-25 of 400 batches when the tent was in force" (§1, and the commit message) mixes
  denominators. The counts are 25/400, 17/200, 13/100 and 3/50, that is 6-13%, and they are for D only.
- "At most 1 of 400 batches" at ×1.0 (§4) is in fact up to 1 of 200 (0.5%).
- Question 1 says the right drawing was picked "nearly every time" from 5 writers. At N = 5, D, PB, the tent is
  not named in 79 of 400 batches. The setting counts only because 321/400 is one batch above the 80% floor (320).
  "From 5 stands" is a knife-edge result, and that should be said wherever N = 5 is cited.

These figures go to Will, so they must be right.

**F4 (low). (b)'s "first placed look only" is drawing-independent as claimed, but that covers less than the text
implies.**

What holds: in the pilot the three truths share the start and the noise. In a real population the first look is a
function of the observed start alone. So the exclusion cannot depend on the drawing.

What the text does not say:
1. **Later windows can still sit in the lean zone.** A stand that starts above 0.35 and descends into the zone in
   windows 2-3 keeps those windows.
2. **W selects windows by drawing.** W drops windows by their *later* starts, which do depend on the drawing in
   force, so the set of scored windows is drawing-dependent (E10 at the window level, PB included).
3. **Selecting on a blurred first look biases the first window near the threshold.** The kept stands are those
   whose first-look noise pushed them up, which biases the first window's Δh downward.

SCOPE-V2 §3.2 should state all three.

**F5 (low). The restatement fixes the pilot's noise model, not the real reader's.**

The derivation is in the box below: #43's statistic sums (2.618 χ² + 0.382 χ²), while the restated form is an
exact χ²(2) or χ²(4). But the restated form assumes height and departure errors are independent with equal σ.
S1 measures their correlation (#58 A.2), and §3.6 does not use it. A correlated reader would break χ²(2) the same
way the reader's blur broke χ²(3). The real test needs a Mahalanobis form with the measured covariance, and
SCOPE-V2 §3.6 should say so.

Also, SCOPE-V2 §1's pre-run "400,000-draw check" is not retained in d55f6e8: dev/ holds only timing.py, and
falsepass64.py is post-hoc. The figure is confirmed analytically above.

**F6 (low). Questions for Will: picks beyond the evidence, and some shorthand (CLAUDE.md principle 4).**

- **Question 2's pick goes beyond the pilot.** "At least three dated essays, preferably four" was not tested: the
  pilot ran two and four looks.
- **Shorthand.** "Batches" (question 1), "stands" and "the rule leans toward some drawings" (question 3) are
  project shorthand. Say "writers", say "repeats of the made-up test", and say what leans.
- **Attribution of the picks.** They are labelled "Head's pick", but the owner drafted them. They are proposals
  until the head adopts them.
- **What is fine.** The questions are ordered cheapest first, and the budget is given in counts. The arithmetic
  checks: 7,680 calls with two readers against 4,320 with one.

**F7 (low). "0 of 6,000 batches" overstates independence.** The batches are nested (#49 design B): every N reuses
the same 2,000 stands per adversary and σ. The evidence is therefore 8 sets of 2,000 stands, not 6,000
independent batches. State it that way.

**F8 (low). Stale status lines and worker memory.**

- **Stale status lines.** Each was true when written and is now overtaken by the head's commit or the run:
  - RESULTS' STATUS line ends "uncommitted", and §11 says "nothing committed by the owner";
  - SCOPE-V2's header says the pilot "has NOT been run".
- **Worker memory.** `/usr/bin/time -l` covers process start (standing check met: 1,062.5 s wall, 4,026 s CPU,
  workers included). But the 455 MB is the parent's peak only. The workers' memory is disclosed as not measured,
  which is acceptable for a pilot. It should be measured before the twin's budget is quoted.

```text
Derivation of the false-pass rates (F5).

Reader's blur, as modelled: height h and departure d each get independent N(0, σ²) error, azimuth is exact,
and the axis distance is r = d + 1 − h.

So one look's error in (radial, tangential, h) has covariance σ²·[[2, 0, −1], [0, 0, 0], [−1, 0, 1]].
Its eigenvalues are σ²·{(3+√5)/2, (3−√5)/2, 0} = σ²·{2.618, 0.382, 0}.

#43's M statistic, |Δ|²/(2σ²) over (x, y, h), is therefore 2.618·χ²₁ + 0.382·χ²₁, not χ²₃.
  - Same mean (trace 3), heavier tail.
  - P(> 11.345) = 4.11%.

#43's G1 (four looks, two residual degrees of freedom per coordinate) is 2.618·χ²₂ + 0.382·χ²₂.
  - P(> 16.812) = (a·e^(−c/2a) − b·e^(−c/2b)) / (a − b) = 4.72%.

The restated forms, using (Δh² + Δd²)/(2σ²) and the line SSE in (h, d), are exact χ²₂ and χ²₄.
```

## Predictions (7): scored honestly

I checked R1-R5, P0-P14 and K1-K4 against `results.json`.

| prediction | verdict in RESULTS | my check |
|---|---|---|
| P6 | partly missed | correct: PS N = 10 38%, against at least 40%; PB at 0.03, N = 40, 0%, against 5-50% |
| P10 | half missed | correct: 4.7 points against at most 2, in a setting that meets the 80% qualifier |
| P12 | partly missed | correct: 0.03 base rate 9.5-12.7% under PB, against 15-45% |
| P13 | held formally, read as missed | candid: FLOOR tent 1 of 4 named |
| P14 | missed | correct: 17.7 minutes, against 20-35 |

The sector-sized and runtime misses are not dressed up. P0's iso3 0.03 route figure (45.1%) sits just outside
the stated "most likely" band, and RESULTS discloses it.

## Other checks that passed

- **No application leakage.** Nothing is adopted, and the conclusion form says "favoured … not chosen".
- **Bridge premise.** It is stated as untested and untestable by synthetic runs (SCOPE-V2 §0, RESULTS §9).
- **The own-target symptom (e).** The code only counts it and never filters on it (`decide_batch`).
- **The five conditions.** Each has a check from the data and a NO RESULT form:
  - (a), (b) and (d) are checkable before the decision;
  - (c) honestly waits on the azimuth conversion, on f and on the meaning of "present";
  - (e) is reported, not checked.
- **Standing check on prediction from the equations.** The expected one-window and rounding outcomes are written
  down as facts from the rules (R1-R5, E1, E8-E11) before the run, and are not presented as findings.

## Not checked

- **Not reproduced:** the SURF and FLOOR pools, the rounding stages, the one-window tallies, and the 0.03
  adversaries. I trusted `results.json` there, and spot-checked it against RESULTS' tables.
- **Not rerun:** falsepass64.py and posthoc64.py, beyond the analytic check above.
- **Not checked:** the plan mode, or whether plan-output.txt was produced by the earlier blob it names.
- **Mixed populations:** run only at 0.01, N = 20, D pool, with constant-speed and slowing drifters. I did not
  test them at 0.03, at other N, or with own-target writers.
- **Not checked:** the gate's reference figures against #43 v2's and #52's own records. I took the numbers as
  quoted in predictions.md.
- **Not checked:** the call-count budget against the reader protocol's own figures.
- **Tracker:** I did not read it. Its number is from the brief.

REVIEW: pass with changes (8 findings)
records/runs/20261027-real-motion-scope-v2/review.md

## Recheck (tracker #64; errata commit c386fd6)

```text
rechecked: c386fd6 (SCOPE-V2.md v2.1, RESULTS.md). That is the latest commit touching the run folder, and the
  folder is clean at review time. Wording and figures only; no rerun. Every figure below was recomputed from
  results.json or from review-probe-mixed64-output.txt.
recheck verdict: PASS WITH CHANGES (3 findings, all low, all wording)
```

**F1, closed.**
- **What the record now says.** The stand-by-stand family governs. The pre-fixed rule's choice of PB and the
  reason it was incomplete are both recorded (SCOPE-V2 §3.6, RESULTS §3). The P2 row is marked "superseded".
- **The mixed-batch table is correct.** RESULTS §3 and SCOPE row 20 match the probe output:

  | movers + drifters | PB named (wrong) | PS named (wrong) |
  |---|---|---|
  | 1 tent + 19 downward drifters | 21 (21, all as the sweep) | 0 |
  | 1 sweep + 19 inward drifters | 150 (114) | 0 |
  | 2 sweep + 18 down-and-in drifters | 188 (47) | 0 |
  | 4 sweep + 16 inward drifters | 200 (38) | 200 (1) |

- **The new criterion, checked after the fact.** The criterion is proposed for future revisions. I recomputed
  it on the probe's constant-speed rows:
  - PS names no batch with m < 3. Its worst pooled error for m ≥ 3 is **9 wrong of 344 named (2.6%)**, tent
    truth with inward drifters, as stated.
  - PB fails (i): 196 of 200 batches named at m = 2 with the sweep in force and inward drifters.
  - PB also fails (ii) in two cells (tent with downward drifters 25 of 467, 5.4%; sweep with inward drifters
    38 of 600, 6.3%). That is not stated, but it does not change the conclusion.
  - The text says "m = 3 not run". That is correct.
- **The 5 counting settings are correct:** default pool at N = 10, 20 and 40; surface-rich at 40; floor-rich
  at 40.
  - The worst case is 7 wrong of 178 named (default pool, N = 10, tent in force).
  - The PS table matches results.json throughout, including both stop counts: 366 of 395 unnamed batches, and
    313, 28, 403 and 201 batches stopped because too few stands passed.

**F2, closed.**
- **×1.0 rows.** They are reported correctly:
  - PB counts at 0.03 in the default pool at N = 20 (82/100 named, 1 wrong) and N = 40, and in the surface-rich
    pool at 40.
  - PS at ×1.0 counts in the same 5 settings and none at 0.03.
- **Tent at 0.03 under PS (×1.0), from results.json.** The default pool names the tent in 41/400 (24 wrong),
  63/200 (38), 38/100 (21) and **40/50 (17 wrong)**. At N = 40 the tent row's confusion is [23, 3, 14], so
  **14 of the 17 wrong were named the sweep**, as stated.
- **The multiplier's cost.** The 4(f² − 1) figures and the 13.28 → 20.75 threshold are stated correctly.
- **The withdrawn sentence.** "#43's asymmetry, and pooling does not remove it" is withdrawn.

**F3, mostly closed.**
- **Corrected:** the per-denominator tent counts (25/400, 17/200, 13/100, 3/50; 6-13%), "at most 1 of 200" at
  ×1.0, and the 321/400 knife edge. The new 3.9% (7/178) is correct.
- **Remaining:** see R1.

**F4, F5, F7 and F8.** Applied as worded (SCOPE §3.2, §1 and §3.6; RESULTS §4, §5, §7 and §12). The worker
memory is recorded as not measured.

**F6, closed.**
- No shorthand remains in the questions: no PS/PB, "batches" or "stands".
- The picks are marked "drafted by quintus-prime for the head".
- Question 2's pick is now "four", which is what was tested.
- Question 3, the new question about stand-by-stand checks, is in plain words. Its "10 instead of 5" matches
  the counting table.

**Remaining findings (low).**

- **R1. Named and right are still conflated in text that reaches Will.** At 10 writers in the default pool,
  with the tent in force, the 200 repeats split as follows:

  | outcome | repeats |
  |---|---:|
  | right | 171 (85.5%) |
  | no answer | 22 |
  | wrong | 7 |

  - RESULTS §1 says "the right drawing was named in at least 89% of batches". The figure is a drawing
    *named*; the right one was named in at least 85.5%.
  - Question 1 says 10 writers "gave the right drawing in almost every repeat … 7 wrong in 178 repeats". That
    omits the 22 repeats with no answer, and 178 is the named count, not the number of repeats.
  - Suggested plain form: "of 200 repeats with the tent in force, 171 right, 7 wrong, 22 no answer".
- **R2. A mechanism is stated as a finding.** It is a plausible explanation (E10), but it was not measured;
  nobody tallied which tent stands pass G1 or what they are named. Label it as an explanation in both places:
  - RESULTS §1: "the stand-by-stand check passes the tent's stands that the noise makes look curved, and those
    read as the sweep";
  - SCOPE §5.3: "stands are selected by a drawing-dependent check (E10), so the answer goes wrong".
- **R3. Bookkeeping.**
  - RESULTS' header, Files list and STATUS line still say the revision is "uncommitted"; it is at c386fd6.
  - RESULTS §3's governing table says the route-only error appears "in brackets where it differs", but several
    differing values are omitted. Examples: SURF 0.01 N = 5, tent 31.3 against route 35.1; D 0.03 N = 5, tent
    40 against route 60. Either show them all (W-033's "beside it every time") or point to
    `posthoc-output.txt` for them.

**Not rechecked:** the plan, the predictions file, and anything outside the two revised files and the probe
files. Nothing was rerun.

REVIEW: pass with changes (3 findings, low: R1 named-vs-right wording in §1 and question 1; R2 mechanism stated as finding; R3 stale "uncommitted" and route brackets)
records/runs/20261027-real-motion-scope-v2/review.md
