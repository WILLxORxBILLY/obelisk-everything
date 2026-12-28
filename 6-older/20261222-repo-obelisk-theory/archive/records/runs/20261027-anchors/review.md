# Review: anchors and a per-reader calibration against a shared squeeze (tracker #77)

```text
tracker: #77   owner: quintus-prime   reviewer: starscream
reviewed: pre-run commit 1364f44 (brief.md, DESIGN.md, predictions.md, anchors77.py, check77.py, closed-output.txt)
          and result commit b88c376 (RESULTS.md, run-output.txt, results77.json, check-output.txt, tables77.py,
          tables-output.txt, start-time.txt, time-output.txt); the run folder had no uncommitted changes when reviewed
date: 2026-10-27
verdict: PASS WITH CHANGES (8 findings: 3 medium, 5 low). Nothing here is adopted; approval is Will's.
```

## Verdict in one paragraph

The simulation is sound and reproduces exactly. The predictions came before the run. The equations-only claim
(E-1/E-2) is correct and the run matches it. The design's split between places known by design, fixed by restriction
and fixed by a reader is right, and so is the reading of King et al. The problems are all in turning the result into
the pick and the line for Will. (1) The "6 calls" cost depends on an anchor layout the pick does not propose.
(2) The "anchors read differently from the writers' passages" hazard is named, but only its harmless direction was
run and reported. The harmful direction is that calibration *adds* an error while the anchors seem to confirm it.
And in the pick that hazard is built in, not an edge case. (3) The present-reader figures ("about seventy reads",
"about 7%") ignore the run's own floor bias and depend on a departure step size that is a simulation mapping. These
are text changes. No rerun is needed.

## What I reproduced

- **Order (check 1).** 1364f44 was committed at 19:46:52 and the run started at 19:47:05 (start-time.txt). The run
  printed HEAD 1364f44, predictions.md sha256 f8d4e644…, which I recomputed from the committed file and which matches,
  and script blob 999067de…, which matches `git rev-parse 1364f44:…/anchors77.py` and the working file.
  predictions.md, anchors77.py, check77.py and DESIGN.md are unchanged between 1364f44 and b88c376. The result commit
  adds files only in the run folder. The protocol and #50's and #73's folders are not touched.
- **Cells (check 2).** I imported the committed anchors77.py (with no bytecode written) and reran six cells at
  R = 10,000 with the frozen keys. Each was **bit-identical** to results77.json in every field:
  - a sharp reader, 2×3: main G0.01 S1 wide m2 k3;
  - a noisy reader: G0.05 S3 wide m2 k5;
  - two step readers: I0.5 S4 narrow m2 k10, and I0.1 S4 wide m5 k10 (one of the P4-miss cells);
  - a curved squeeze: C1 G0.01 m5 k10 (0.870 / 0.955 / 1.026; out3 0.293; lack of fit 0.995);
  - the anchors read without the squeeze: C4 G0.01 m2 k3.
  I reran check77.py and tables77.py against results77.json, and both outputs are identical to the committed ones.
- **E-1/E-2 (check 3), derived independently.** Reads are y = c + f·x + e. With known x, the OLS slope is
  b̂_d = f + Σ(x−x̄)ē/(Σ k(x−x̄)²), with Var = σ²/(k S_d). The shift c goes into the intercept only. Under common draws,
  S3 is therefore exactly S1, and S4 exactly S2. ρ = f·b̂_h/b̂_d, so to first order ρ − 1 ≈ (b̂_h − 1) − (b̂_d − f)/f.
  Its variance is σ²[1/(f²kS_d) + 1/(kS_h)], which is the stated formula. I compared it against all 288 squeezed
  G-reader cells with my own code, not check77. Where sd ≤ 0.05 (140 cells), measured/closed P95 is
  **0.983–1.031**. Above that it is 0.986–1.248, as P1 allowed. For evenly spaced anchors, S(m = 3) = S(m = 2) = L²/2,
  so the middle anchor does nothing for the slope. That is confirmed, but see L2 for the shift.
- **Design (check 4).**
  - PROTOCOL v3.7 §5.3: anchors are "instrument checks, never placements". The 1787 anchors' 0 "follows from the
    rubric". The Confederation range is d ≥ 2 (option 2) or d ≥ 3 (option 1), with no cone size.
  - BLUR-STUDY.md step P (lines 150–152, 173–175): PIN-2's Confederation target is the present reader's step-1 mean,
    with the 0.079/√3 ≈ 0.046 floor.
  - #69 PRIOR-ART §(b) quotes King p.199: "since their values are arbitrary, we make the identifying restrictions".
    "Fixed by restriction" is the right description. King's "response consistency" is DESIGN's c2.
  - CURRENT-POSITION confirms that departure is distance beyond the surface, with full compatibility at zero.
  - The DESIGN §1–§2 claims hold, with the qualifier in L5.
- **Arms (check 5).** The figures for the curved squeeze, whole-step scoring, the floor and C3–C5 all match
  tables-output.txt and my reruns. The floor figure is wrongly attributed (L3).
- **Predictions (check 6).** check77.py was committed before the run and applied mechanically. P4, P6 and P10 are
  reported as missed, with the failing cells listed. P3's knife-edge cell is labelled. The scoring is honest.
- **Standing checks.** No "original" per-seed claim. time-output.txt covers the whole process, including startup.
  The equations-first standing check is met: E-1 states the expected result before the run and rewords the estimand
  (predictions §1).

## Findings (by severity)

### M1 (medium). The "6 calls" cost assumes an anchor layout the pick does not propose

The cost for a sharp reader in the pick and the line for Will rests on the *wide* layout. That layout has two
passages, and each serves as **both** a height anchor and a departure anchor: one at (h 0.1, d 0), one at
(h 0.9, d 1.2). So the height span is 0.8. That is wider than the writers' height range, 0.40–0.85 (q10/q90 0.45/0.80,
closed-output.txt). The pick (RESULTS §7 item 1, DESIGN §6 item 2) instead proposes two things:
- departure anchors: the 1787 passage and the Confederation passage;
- **two new height passages "near the two ends of the writers' height range"**, or declared heights for the 1787
  passages.

I applied the committed closed form at σ = 0.01, f = 0.9, with departure anchors at 0 and 1.2:
- height anchors at 0.40/0.85: P95 0.0385 at k = 3, 0.0298 at k = 5; k ≈ 4.9 needed;
- height anchors at 0.45/0.80: k ≈ 7.7 needed.

If the height passages are separate from the departure passages, a session reads four passages, not two. Then the
cost for a #73-blur reader is about 4 × 5 = 20 calls per reader, session and topic, not 6. The 6-call figure holds
only if two passages carry declared heights near 0.1 and 0.9 *and* declared departures at the two ends. Two
constitutional or Confederation provisions are unlikely to sit at those height extremes.

**Change:** do one of two things. Either state the cost for the layout actually recommended (passages × reads), or
recommend height anchors at the scale's ends (a dated factual report and a pure principle) and say that the 6-call
figure needs this. Carry the corrected count into the line for Will.

### M2 (medium). Anchors read differently from the writers' passages: the harmful direction is not reported, and in the pick the risk is built in

DESIGN names this case: §1 K1 (recognition), §4 (c2), arm C4. But C4 runs only the direction where calibration does
nothing (anchors unsqueezed, passages squeezed; ρ 0.900; anchor test about 1%). I ran the adversarial case with the
committed `ols` at G0.01, m = 2, k = 3, 4,000 replicates:

| anchors' squeeze | passages' squeeze | median ρ after calibration | anchors' slope test rejects b = 1 |
|---|---|---|---|
| ×1.0 | ×0.9 | 0.8995 (= C4) | 0.9% |
| **×0.9** | **×1.0** | **1.1105** | **100%** |
| ×0.95 | ×0.9 | 0.947 | 94% |
| ×0.9 | ×0.9 | 0.9995 | 100% |

In the second row, the calibration **adds an 11% squeeze to a reader that had none**. The anchors' own test flags a
squeeze in every replicate, and from the anchor data this cannot be told apart from the fourth row, where the
correction is right. So the anchors seem to confirm the very correction that does the damage. RESULTS §1 and §4.5
report only the harmless direction ("the anchors look perfectly clean").

In the pick, this is the normal condition, not an edge case:
- Every departure anchor (1787, amendment, Confederation) is a short provision text. Each is presented as "A proposal
  that the reference text contain the following: …", **KIND recommend by design** (PROTOCOL §5.3).
- The writers' passages are argumentative paragraphs, mostly "describe".
- Under D7 option 1, recommendations and descriptions are scored on **different rubrics** (size of change against
  compatibility). The anchors would then calibrate a scale the passages are not scored on.

The pick's "check the zero" (b14-p001, f44-p018) tests only the zero, and only one way. Those passages are 0.83 and
0.98 quotation, so a reader that recognises A's words will recognise them too and score them 0. That passes the check
without showing that the reader treats ordinary paragraphs consistently.

**Change:**
- Report the harmful direction in §1 and §4.5, as a consequence of the equations or as a run row.
- Add to the line for Will that the correction is only as good as the assumption that the reader treats the reference
  passages like the writers' passages, and that the reference passages cannot show this.
- Note that the pick's declared values and anchor frame depend on the D7 option.

### M3 (medium). The present-reader figures ignore the run's floor bias and rest on a simulated departure step

RESULTS §7 item 3 says that for the present whole-step reader, "ten reads are not enough … so either about seventy per
passage … or accept that its squeeze is known only to about 7%". Two problems:

- **(a) Seventy reads would not reach 3%.** "Seventy" appears in neither predictions.md nor the run (k ≤ 10). It is the
  Gaussian formula with a per-read sd of 0.058: k ≈ 69 at f = 0.9. But the run's own exact first-moment table gives a
  bias that does not shrink with reads: I0.5 wide m2 mean ρ is 1.023 under S4 and 0.982 under S3 (closed-output.txt;
  run 1.024 / 0.983). At k = 70 the noise sd is about 0.015, so P95|ρ − 1| ≈ 0.023 + 1.645 × 0.015 ≈ 0.048. That is
  not under 3%.
- **(b) The step size is a simulation mapping.** The I reader's departure step of 0.1 cone is declared in the
  docstring as a mapping. The protocol's departure scale is 0–4 with "no conversion" (#50 DESIGN §6). RESULTS §2 and
  the pick do not repeat this. If about four steps span the writers' departure range, per-read noise and the floor
  bias on departure are about three times larger, and the reads needed are about nine times as many (my rough
  estimate: about 260 per anchor before the bias). That promotes a simulation assumption into a recommendation for
  the real reader.

**Change:**
- Drop "about seventy", or qualify it with the bias.
- Label the step-reader figures (7–8%, 2–4%, 0.6%/4.5%) as holding for a departure step of 0.1 cone, a simulation
  choice.
- Say that for the protocol's 0–4 departure scale they are optimistic.

### L1 (low). "Whatever its size"

RESULTS §1 ("does not depend on the size of the squeeze"), §6, §8 ("does not depend on the size … by E-1") and the
commit message all say this. E-1 and E-2 themselves say the size enters through f in the departure term (S1 0.0247
against S2 0.0232 at 2×3). Correct wording: the squeeze is *removed* whatever its size; the leftover depends weakly on
its size and not at all on its centre.

### L2 (low). "A third anchor in the middle adds calls and no precision"

This is true for the scale (the slope). It is not true for the leftover shift. The intercept term 1/(km) shrinks:
P95|e_d| 0.0092 → 0.0074 at k = 3 (closed sd 0.0046 → 0.0038). Per call it is about a wash. Say "no precision on the
scale".

### L3 (low). The floor figure is misattributed

RESULTS §1 says the floor "by itself … turns into a scale error of about 0.6% with anchors at both ends". From the
committed `exp_int_read` (I0.5, wide, m = 2, S0):
- the floor alone gives 1/b̂_d = 1.0135 (+1.35%);
- the height ceiling clamp at 9 steps gives b̂_h = 0.980 (−2.0%);
- the net is ρ = 0.993.

§4.2 says the ceiling "partly cancels", but §1 credits the net figure to the floor. Give the floor's own effect, or
say that the 0.6% is net of the ceiling.

### L4 (low). Line for Will: wording

- It uses "#73" twice. Will's plain-words rule bars labels; say "an earlier made-up test".
- "Works completely for an even squeeze" should say "up to the noise in the reference passages' own readings, and if
  the reader treats them like the writers' passages" (see M2).
- "About fifty readings of each" is the formula, not the run (k ≤ 10 was run). Say "by the formula".

### L5 (low). How far "known by design" goes

K1's departure 0 for the 1787 text rests on the protocol's declared reading of departure: "can the claim be held
together with A as written", d = score, a reading PROTOCOL §4 marks "declared, not adopted". It is close to a
tautology, and much stronger than restriction. But it is "known given the declared reading", not given by the theory
alone. Also, the Confederation value to be declared depends on the D7 option (d ≥ 2 against d ≥ 3), which Will has
not decided.

## What is established, as worded after the changes

In the declared synthetic system, for #73's first looks:
- A per-reader straight-line calibration against anchors at correctly declared places, read the same way as the
  passages, removes a straight shared squeeze to within σ√(1/(f²kS_d) + 1/(kS_h)). The squeeze's centre does not
  matter.
- The 1787 text alone fixes departure's zero and no scale.
- Curved squeezes, whole-step readers and shared mistakes are not removed.

The cost figures for a real study depend on the anchor layout (M1), on response consistency (M2) and on the real
reader's step size (M3).

## What I did not check

- I did not rerun the whole 174 s run. I reproduced six cells exactly and reran check77.py and tables77.py.
- I did not audit check77.py line by line. I relied on its rerun, my independent formula comparison and the cell
  reruns.
- I did not check the closed-form power integrals (noncentral t and F) independently.
- I did not check the #73 and #75 figures quoted in RESULTS (the consequences of the centred squeeze; second-reader
  flag rates).
- I did not open King et al. or JCGM directly; I relied on #69's quotations.
- I did not read the tracker. No ArtifactData tool was available in this session. I relied on the brief's tracker #77.
- I checked no Lean; none is involved.

- Reviewer probes, written during the review and **not committed in advance**: review-probe-repro.py (the six cell reruns), review-probe-formula.py (the closed-form comparison, the height-span costs for M1 and the read counts for M3), review-probe-adv.py (the M2 table; the floor-and-ceiling split in L3 was run inline from that file and is not in it). Each takes the run folder as its argument. Their outputs were not saved; the figures are those quoted above.

tracker #77.

REVIEW: pass with changes (8 findings)

## Recheck (errata commit b52e754)

```text
tracker: #77   rechecked: b52e754 (DESIGN.md, RESULTS.md only; the commit touches no other file); wording and figures
only, no rerun. recheck verdict: PASS WITH CHANGES (2 findings, both small text changes; 2 optional nits)
```

**Closed.**
- **M1.** The four-passage costs match the committed closed form at σ = 0.01, f = 0.9, with departure anchors at 0 and
  1.2. Height passages at 0.1 and 0.9 need k ≈ 2.1, so 3 reads and 12 calls. At 0.40 and 0.85, k ≈ 4.9, so 5 reads and
  20 calls. At 0.45 and 0.80, k ≈ 7.7, so 8 reads and 32 calls. All are labelled "formula, not run". The run's 6 calls
  are tied to the two-passage layout. The line for Will now says four passages, about three reads each (about five
  inside the writers' range).
- **M2.**
  - RESULTS §1, the new §4.5 table, §6 and DESIGN §4 c2 state the reverse case, labelled as the reviewer's probe:
    11%, with the anchors' test flagging in 100%, and indistinguishable from a correct correction. All of them call it
    the normal condition under the protocol.
  - The "no argued passage with a place known by design" conclusion is right, and the substitutes are described
    accurately. I checked them against probes.jsonl. The seven expected-0 probes are argued or plain descriptions
    with quote share 0.00–0.12. `route_to_1_stated` is true for six of the seven (f44-p019 is the exception). The five
    expected-1 probes are describe-kind with quote share 0.00–0.17. The ≈ 0.28 pass chance is PROTOCOL line 26's.
  - The line for Will carries the second catch in plain words.
- **M3, mostly closed.** The present-reader figures are now labelled.
  - 1.023 is the exact first-moment value for I0.5 wide m2 under the stretch centred in the middle (run: 1.024).
  - 15% is the narrow layout under the same stretch (1.145 / 1.147).
  - 4.8% at 70 reads is attributed to me as a formula figure.
  - The 0.1-cone departure step is named as a simulation choice in §1, §4.2, §6 and DESIGN §6.
  - The two factors are taken up in R1 below.
- **L1–L5.** All are worded as asked.
  - L1: "removed whatever its size; depends weakly on size, not at all on centre" (§1, §6, §8, DESIGN §3).
  - L2: "no precision on the scale", with the shift's 0.009 → 0.007.
  - L3: floor +1.35%, ceiling −2.0%, net −0.7%.
  - L4: the line for Will has no "#" labels, and "fifty" is marked "by the formula".
  - L5: the zero is given "by the way we chose to read distance", and the D7 dependence is stated in pick item 1.
- **Status of the work.** The pick is headed "drafted" for the head. Nothing is stated as adopted. The protocol is
  not edited.

**R1 (low; the error was mine, carried over from M3). "About nine times the reads" is right only for the departure
term.**
- In the formula, k ∝ σ_d²/(f²S_d) + σ_h²/S_h. A departure step three times larger triples σ_d and multiplies the
  departure term by 9. The height term is unchanged: height keeps the protocol's h = s/10, a step of 0.1.
- So the total reads rise about 3.8 times in the run's wide layout (≈ 264 against ≈ 69 for I0.5 at f = 0.9; my own
  "about 260" in M3 already implied this) and about 2.2 times with height passages at 0.40–0.85.
- My review's "about nine times" was inconsistent with my own figure, and the errata copied it (RESULTS §1 and §4.2;
  DESIGN §6 item 4).
- **Change:** "about nine times on the distance term; about two to four times in total, depending on where the height
  passages sit (formula)".

"About three times the floor bias" is defensible.
- At the zero anchor the bias is 0.16 of a step whatever the step size, so it goes from 0.016 to about 0.048 cone at
  a step of 0.3. The cone span is unchanged, so the scale error it causes also triples (+1.35% → about +4%).
- One caveat should be added. The protocol's 0–4 scale also has a ceiling at 4. A Confederation passage declared at
  or near 4 would be clipped there, and the simulated I reader has no upper clamp on departure. So "three times" is
  the floor's effect before any ceiling at 4.

**R2 (low).** RESULTS §1 says noisier readers with height passages inside the writers' range need "two to three times
as many" reads. The formula gives 2.4 times at 0.40–0.85 and 3.7 times at 0.45–0.80. **Change:** "two to four times".

**Nits (optional).**
- DESIGN §4 c2 lists ff4-p006 among the passages "expected at 0", but probes.jsonl gives it 0–1. Pick item 6 lists
  lm-p120 among those "expected at 1", but it is 1–2.
- The question for Will says "the blur study", which is project shorthand. Under Will's plain-words rule, describe it
  ("the planned study that measures how blurred each reader's placements are").

**Not rechecked.** Everything outside the errata. Nothing was rerun. The figures above come from the committed closed
forms, probes.jsonl and PROTOCOL.md.

tracker #77.

REVIEW: pass with changes (2 findings)
