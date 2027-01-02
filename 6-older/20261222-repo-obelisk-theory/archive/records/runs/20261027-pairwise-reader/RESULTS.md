# Results: a reader that only orders passages, simulated (tracker #50)

```text
tracker: #50   owner: quintus-prime   reviewer: starscream (to be named by the head; never the owner)
  [status correction 2026-10-29, tracker #104: starscream was named; review.md committed at 331f4f5 (pass with changes, 13), recheck at 612881d, recheck findings applied at 3c81592; all on main.]
run: pairwise_sim.py as committed at d5a31ad (sha256 2d89be9f...6d5f), with predictions.md committed in the
  same commit before the run (sha256 24ca780d...efdb2a7; the script printed both, HEAD d5a31ad and
  "last commit touching predictions.md: d5a31ad"). The script's working-tree line also listed
  pairwise_sim_output.txt and pairwise_sim_time.txt as untracked: the shell redirect created them
  before the script started; no committed file was changed.
started 2026-10-27 14:49:00 CDT; ended 14:57:01; exit 0; 1,120 tasks on 8 workers; machine shared with #49.
after the run (post-hoc, labelled): check_predictions.py (scores each prediction against the report;
  bands copied from predictions.md) and diag_span.py (what two runs share; reuses the committed
  functions and seeds).
status: simulation of a declared comparator. No model called. Nothing adopted.
review: starscream, review.md (pass with changes, 13 findings). Applied in place; every change is
  marked "applied after review (Fn)". F1, F2, F5, F6 and F7 needed a rerun: pairwise_sim_v2.py with
  predictions-v2.md, committed at c7a6e99 before it ran. v2 ran 15:33-15:50; its results are §12, and
  every figure that waited on it is filled in and marked "v2". §1-§11 stay as the record of v1, the
  design that counted repeated pairs and used a prior tied to s.
recheck: starscream, review.md "Recheck" (pass with changes, R1-R5; no rerun). Applied in wording and
  tables only, marked "recheck Rn": the pin table re-indexed by spread/s (§12.2), the pin results
  labelled as declared consequences, one counting convention for stops (§12.1).
```

## 1. In plain words

**After the review's rerun (v2, §12), in plain words.**
- **Still, no setting placed passages to a hundredth of the cone's height,** even with 128 comparisons
  per passage.
- **The best honest figure:** the sharp reader with nearest-partner pairing and 200 passages was off by
  about 0.013 of the cone's height at 128 comparisons, and 0.019 at 32. "Honest" means the scale pinned
  the way the study would actually pin it, by lining the positions up with the present reader's own
  mean scores.
- **Ideal against honest pinning.** The figures pinned ideally, with the true positions, were almost the
  same in v2: 0.013 and 0.019. Honest pinning by that method costs almost nothing, but only because our
  simulated present reader is assumed to be unbiased and evenly spread (recheck R3); a real one brings
  its own errors with it. Pinning by only the two fixed passages is much worse: it never gets below
  about 0.045 of the cone's height (a figure that follows from our assumptions alone, recheck R3), because those
  two passages' own readings wobble.
- **Three hundredths with honest pinning:** reached by the sharp and middling readers at 32
  comparisons with nearest-partner pairing and 200 passages; by the blunt reader only at 128.
- **The two new stops.**
  - The stop for a reader that prefers longer passages caught a strong preference 199 times in 200 and
    a weak one 39 times in 200. It raised a false alarm 32 times in 3,500 runs of a good reader, about
    once in a hundred.
  - The stop for a reader that always picks the passage shown first caught it every time. It raised one
    false alarm in the same 3,500 runs of a good reader, and that one came with only 4 comparisons.
  - Both counts follow the counting convention of §12.1 (recheck R4).
- **At the 8 comparisons the planned measurement uses,** positions are off by 0.10–0.15 of the scale
  whatever the reader's sharpness, and the measurement can barely tell a sharp reader from a middling
  one. I propose 16 comparisons (BLUR-STUDY.md, for review).
- **Nearest-partner pairing does not work with so few comparisons.** The fit never settles.

The v1 account follows.

We simulated a reader that is shown two passages at a time and says only which one sits higher on a
scale (for example, which one is the more general claim). From many such answers a standard method
rebuilds a position for every passage. The simulated reader makes mistakes in a declared way. We tried
three readers:
- a **sharp** one, which puts two passages a twentieth of the scale apart in the wrong order about one
  time in six;
- a **middling** one, which does the same for passages a tenth apart;
- a **blunt** one, which does it for passages a fifth apart.

We varied the number of comparisons each passage takes part in (2 to 32, and for the larger pool also
64 and 128) and the number of passages (60 or 200). Partners were picked either at random or, in the
second way, as the passages currently thought to be nearest. For height, a hundredth of the cone's
height is 0.011 of this scale, under the conversion we declared (§2).

**What came out.**
- **Within the brief's range, up to 32 comparisons per passage, no setting placed passages to a
  hundredth of the cone's height.** The best was the sharp reader, with nearest-partner pairing and 200
  passages. Its positions were off by about three hundredths of the cone's height. After an **ideal**
  pinning of the scale, they were off by about one and a half hundredths. "Ideal" means pinned using the
  true positions themselves, which no real study has; a real pin adds its own error (*applied after
  review (F9)*). v2, with honest pinning: 0.019 at 32 comparisons and 0.0135 at 128 (§12).
- **Even 128 comparisons per passage did not quite reach a hundredth.** With the sharp reader,
  nearest-partner pairing and 200 passages, the error left after an ideal pinning of the scale was about
  0.012 of the cone's height. The error between passages close to each other was about 0.010. That costs 12,800
  questions per run, for one of the two measures that matter (height or fit with the Constitution).
- **Random partners are wasteful.** With the sharp reader most random pairs are too far apart to teach
  anything, so it did no better than the middling one.
- **The method bends the scale in a way that repeat runs cannot see.** With few comparisons, the
  rebuilt positions are squeezed toward the middle. With nearest-partner pairing at 8 to 32
  comparisons, they are stretched by up to a third. Two independent runs, or two readers, bend the
  scale the same way, so comparing them shows less error than there really is. It was down to a third
  of it with only 2 comparisons, where the comparisons do not even link all passages together, and at
  most about 1.7 times too little at the 8 comparisons the planned measurement uses (*applied after
  review (F10)*). Pinning the scale at two fixed points removes the straight part of this bend, not the
  rest. *Applied after review (F1):* the bend is the work of the fit's built-in assumption about how
  spread out positions are. With few comparisons the answers do not fix the spread, so that assumption
  does. A fit whose assumption does not depend on the reader's unknown sharpness is now specified. In
  v2 it squeezes even more than v1's: with 8 comparisons and the sharp reader, positions span about a
  fifth of their true range. Honest pinning undoes the straight part (§12).
- **The errors of nearby passages are linked, not independent.** That matters for the earlier result
  that said how much blur the drawing survives, which assumed independent errors (§6).

**What this says for Will's bar.** It does not change it, and it adopts nothing. A reader that orders
passages reaches a hundredth only if it is much sharper than our sharpest simulated reader, or with
more than a hundred comparisons per passage. Whether a real reader is that sharp is exactly what the
small measurement in BLUR-STUDY.md would find out. Three hundredths, the bar that counts only with five
looks in a row, is within reach of the sharp and middling readers with nearest-partner pairing, once
the scale is pinned ideally. With honest pinning (v2, §12): the sharp and middling readers at 32
comparisons with nearest-partner pairing and 200 passages; the blunt reader only at 128.

## 2. What was run (declared; DESIGN.md §8)

- Passages i.i.d. uniform on [0, 1].
- Comparator: P(i above j) = Φ((x_i − x_j)/s), with s ∈ {0.05, 0.1, 0.2}. Comparisons are independent;
  there are no ties and no position effect.
- m ∈ {2, 4, 8, 16, 32}, in rounds of perfect matchings. N = 200 also has m = 64 and 128, an exploratory
  extension. Two arms, random and adaptive (Swiss).
- Fit: MAP probit with s known and a prior N(0.5, 0.5²).
- Replicates: 100 (N = 60) and 20 (N = 200), each with two independent runs.
- Bias adversary: N = 60, s ∈ {0.05, 0.1}, 100 replicates, a per-passage bias of sd 0.01 for each of
  two readers.
- **Declared conversion (not adopted): cone = 0.9 × scale (height).** The scale spans the present
  reader's height scores 0 to 9, mapped by h = score/10. A hundredth of the cone is 0.0111 scale
  units; three hundredths is 0.0333. Departure has no conversion (SCOPE §7 question 5). Its figures are
  scale units only: for a declared factor c (cone heights per scale unit), the bar needs c × error ≤ 0.01.

**Metrics (scale units).**
- **E_T**: error after removing the mean (total).
- **E_A**: error after the best straight-line map onto the truth. This is the error left if the scale
  is pinned perfectly at both ends.
- **E_L**: error between passages within 0.05 of each other (local).
- **E_S**: error estimated from two independent runs, with no truth used. This is what a real study
  can measure.

## 3. Tables (scale units; cone = 0.9 × scale)

Each cell: **E_T / E_A / E_L / E_S**. Rows are s (how often a close pair is put in the wrong order:
0.05 sharp, 0.1 middling, 0.2 blunt); columns are m. Full output, with the spread across replicates,
informative-pair shares, repeat pairs and fit health, is in `pairwise_sim_output.txt`; the numbers are
in `pairwise_sim_report.json`.

**N = 60, random pairing**

| s \ m | 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|
| 0.05 | 0.226 / 0.195 / 0.069 / 0.067 | 0.176 / 0.143 / 0.074 / 0.074 | 0.115 / 0.097 / 0.070 / 0.070 | 0.069 / 0.066 / 0.059 / 0.058 | 0.051 / 0.046 / 0.041 / 0.044 |
| 0.1 | 0.207 / 0.201 / 0.111 / 0.108 | 0.152 / 0.150 / 0.115 / 0.114 | 0.109 / 0.108 / 0.105 / 0.102 | 0.086 / 0.076 / 0.083 / 0.083 | 0.061 / 0.052 / 0.052 / 0.058 |
| 0.2 | 0.213 / 0.212 / 0.162 / 0.160 | 0.174 / 0.169 / 0.164 / 0.162 | 0.142 / 0.128 / 0.142 / 0.141 | 0.108 / 0.095 / 0.105 / 0.107 | 0.075 / 0.068 / 0.071 / 0.075 |

**N = 60, adaptive pairing**

| s \ m | 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|
| 0.05 | 0.221 / 0.191 / 0.071 / 0.068 | 0.144 / 0.121 / 0.077 / 0.073 | 0.073 / 0.062 / 0.061 / 0.056 | 0.052 / 0.034 / 0.030 / 0.039 | 0.042 / 0.030 / 0.024 / 0.034 |
| 0.1 | 0.200 / 0.195 / 0.112 / 0.110 | 0.133 / 0.133 / 0.121 / 0.118 | 0.123 / 0.082 / 0.103 / 0.096 | 0.077 / 0.045 / 0.050 / 0.056 | 0.046 / 0.035 / 0.035 / 0.041 |
| 0.2 | 0.210 / 0.208 / 0.166 / 0.162 | 0.181 / 0.163 / 0.184 / 0.179 | 0.173 / 0.116 / 0.160 / 0.154 | 0.120 / 0.074 / 0.095 / 0.096 | 0.064 / 0.052 / 0.056 / 0.059 |

**N = 200, random pairing** (m = 64 and 128: exploratory extension)

| s \ m | 2 | 4 | 8 | 16 | 32 | 64 | 128 |
|---|---|---|---|---|---|---|---|
| 0.05 | 0.229 / 0.201 / 0.071 / 0.068 | 0.180 / 0.150 / 0.078 / 0.076 | 0.114 / 0.099 / 0.073 / 0.072 | 0.068 / 0.068 / 0.062 / 0.061 | 0.052 / 0.046 / 0.044 / 0.046 | 0.038 / 0.030 / 0.027 / 0.032 | 0.021 / 0.018 / 0.017 / 0.020 |
| 0.1 | 0.207 / 0.200 / 0.108 / 0.108 | 0.154 / 0.152 / 0.115 / 0.113 | 0.106 / 0.105 / 0.103 / 0.102 | 0.085 / 0.075 / 0.082 / 0.083 | 0.061 / 0.054 / 0.056 / 0.059 | 0.038 / 0.034 / 0.034 / 0.037 | 0.025 / 0.024 / 0.023 / 0.024 |
| 0.2 | 0.214 / 0.213 / 0.160 / 0.157 | 0.175 / 0.169 / 0.165 / 0.162 | 0.143 / 0.130 / 0.143 / 0.143 | 0.106 / 0.096 / 0.104 / 0.107 | 0.072 / 0.067 / 0.070 / 0.073 | 0.049 / 0.047 / 0.048 / 0.049 | 0.034 / 0.033 / 0.034 / 0.035 |

**N = 200, adaptive pairing** (m = 64 and 128: exploratory extension)

| s \ m | 2 | 4 | 8 | 16 | 32 | 64 | 128 |
|---|---|---|---|---|---|---|---|
| 0.05 | 0.223 / 0.192 / 0.071 / 0.068 | 0.147 / 0.124 / 0.077 / 0.077 | 0.088 / 0.071 / 0.069 / 0.067 | 0.105 / 0.035 / 0.038 / 0.036 | 0.035 / 0.017 / 0.016 / 0.019 | 0.018 / 0.014 / 0.013 / 0.015 | 0.017 / 0.013 / 0.011 / 0.015 |
| 0.1 | 0.202 / 0.195 / 0.111 / 0.109 | 0.132 / 0.132 / 0.118 / 0.117 | 0.136 / 0.088 / 0.109 / 0.107 | 0.130 / 0.052 / 0.068 / 0.067 | 0.066 / 0.028 / 0.032 / 0.035 | 0.027 / 0.020 / 0.020 / 0.022 | 0.020 / 0.018 / 0.018 / 0.019 |
| 0.2 | 0.211 / 0.210 / 0.166 / 0.164 | 0.182 / 0.164 / 0.181 / 0.177 | 0.184 / 0.121 / 0.165 / 0.166 | 0.168 / 0.087 / 0.123 / 0.123 | 0.111 / 0.053 / 0.070 / 0.068 | 0.050 / 0.035 / 0.038 / 0.039 | 0.030 / 0.028 / 0.028 / 0.029 |

**Against the bar (height, cone units).**

| | a hundredth (0.0111 scale) | three hundredths (0.0333 scale) |
|---|---|---|
| E_T, m ≤ 32 | never; best 0.0351 (0.032 cone), adaptive, s = 0.05, N = 200 | never (0.0351 is just over) |
| E_A (ideal pinning, with the truth; *F9*), m ≤ 32 | never; best 0.0165 (0.015 cone), same cell | adaptive N = 200 at s = 0.05 (0.017) and 0.1 (0.028); adaptive N = 60 at s = 0.05 (0.030) |
| E_T, m = 64 / 128 (extension) | never; best 0.0166 (0.015 cone), adaptive s = 0.05, m = 128 | adaptive at every s by m = 128; random at s ≤ 0.1 by m = 128 |
| E_A / E_L, m = 128 | never; best 0.0129 / 0.0115 (0.0116 / 0.0104 cone) | yes at every s (adaptive) |

**Calls (arithmetic), per run, per axis, one pool: N·m/2.** At N = 60: 60, 120, 240, 480, 960 calls
for m = 2 to 32. At N = 200: 200, 400, 800, 1,600, 3,200, 6,400 and 12,800 calls for m = 2 to 128.

**Bias adversary (N = 60).** E_T rose as predicted by adding 0.01 in quadrature, for example from
0.0417 to 0.0435 (adaptive, s = 0.05, m = 32). The two-reader difference E_2 exceeded the one-reader
E_S by at most 0.002 in every cell. **At these error levels a bias of a hundredth is invisible to every
measurement, including a second reader.** Full table in `pairwise_sim_output.txt`.

## 4. Predictions against measurement

Scored mechanically by `check_predictions.py` (output `check_predictions_output.txt`), using the bands
of predictions.md as committed at d5a31ad. "Held" means inside the stated band or as stated.

| prediction | measured | verdict |
|---|---|---|
| E0–E2, from the equations | not tested; stated, not findings | — |
| P1 no cell with m ≤ 32 reaches E_T ≤ 0.0111 | smallest 0.0351 | **held** |
| P1 the smallest E_T is 0.025–0.04 | 0.0351 (adaptive) | **held** |
| P1 random arm at s = 0.05, m = 32: 0.025–0.04 | 0.051 / 0.052 | **missed** (worse) |
| P1 E_L reaches 0.0111 in at most one cell; adaptive, s = 0.05, N = 200, m = 32 in 0.010–0.018, more likely a miss | no cell; 0.0160 | **held** |
| P1 adaptive N = 60 local floor 0.020–0.03 | 0.0242 | **held** |
| P1 relaxed bar: random E_T meets 0.0333 at s = 0.05, m = 32 | 0.0513 | **missed** |
| P1 relaxed bar: E_T never at s ≥ 0.1, m ≤ 32 | min 0.046 | **held** |
| P1 relaxed bar: adaptive E_L at s = 0.05 from m = 16 | N = 60 0.030 yes; N = 200 0.038 no (0.016 at m = 32) | **half held** |
| P1 relaxed bar: adaptive E_L at s = 0.1, N = 200, m = 32 | 0.0316 | **held** |
| P1 m for a hundredth: random about 250–500 / 500–1,000 / 1,000–2,000 | extrapolating m = 128 as 1/√m: about 460 / 650 / 1,200 | **held** (extrapolated, not simulated) |
| P1 adaptive local floor at N = 200, s = 0.05, about 0.012, just above the bar | 0.0125 (m = 64), 0.0115 (m = 128) | **held** |
| P2 random E_T bands, N = 60 (15 cells) | 9 of 15 inside; s = 0.05 at m = 4–32 and s = 0.1 at m = 16–32 worse than banded | **missed** (6 cells) |
| P2 N = 200 within 10% of N = 60 | ratios 0.96–1.02 | **held** |
| P2 log-log slope −0.4 to −0.6 for s ≥ 0.1 | −0.42, −0.46 | **held** |
| P2 steeper fall at s = 0.05 from m = 2 to 8 (−0.7 to −1.0) | −0.49 | **missed** |
| P3 random E_A/E_T in 0.9–1.0; E_L/E_T in 0.85–1.05 | 17 and 16 of 30; E_L/E_T down to 0.31 at small m | **missed** |
| P3 edges 1.2–1.5 times the interior | approximately 1.0–2.0; 8 of 18 inside | **missed** (approximate) |
| P4 adaptive within 20% of random at m ≤ 4 | ratios 0.82–1.04 | **held** |
| P4 adaptive m = 32 bands (12 cells) | 10 of 12; s = 0.2, N = 200 worse (E_L 0.070, E_T 0.111) | **mostly held** |
| P4 E_L adaptive < E_L random at m = 32 | every cell | **held** |
| P4 E_T adaptive within ±30% of random at m = 32 | ratios 0.67–1.53 | **missed** |
| P5 adaptive E_T/E_L ≥ 1.5 (s = 0.05, N = 200, m = 32) | 2.20 | **held** |
| P5 E_A/E_T in 0.5–0.9, same cell | 0.47 | **missed** (narrowly; more of the error is a change of span than predicted) |
| P5 random E_T/E_L ≤ 1.2 everywhere | 17 of 30; up to 3.28 at small m | **missed** |
| **P6 E_S within ±15% of E_T everywhere** | **25 of 60; E_S/E_T as low as 0.30** | **missed** (the main surprise; §5) |
| P7 E_T² ≈ E_T0² + 0.01² | e.g. 0.0435 vs 0.0428 predicted | **held** |
| P7 E_S ≈ E_T0 (±15%) | 5 of 8 tabled cells; fails at m = 8 except random, s = 0.1 | **missed** at small m |
| P7 E_2 within ±15% of E_T | 4 of 8 | **missed** (E_2 ≈ E_S: the second reader does not see the bias) |
| P7 E_T/E_S 1.05–1.25 (adaptive, s = 0.05, m = 32) | 1.20, but 1.22 without any bias | **held in number, for the wrong reason** |
| P7b extension bands (12 cells) | 11 of 12 (random s = 0.05, m = 64: 0.038 against 0.018–0.03) | **mostly held** |
| P7b random misses 0.0111 at m = 128 | best 0.021 | **held** |
| P7b adaptive local stalls, E_L(128)/E_L(32) ≥ 0.8 | 0.72 | **missed** |
| P7b adaptive E_T at m = 128 > 0.02 at every s | 0.0166 at s = 0.05 | **missed** |
| P7b no extension cell reaches 0.0111 in E_T; adaptive E_L does not touch it | best 0.0166; 0.0115 | **held** |
| P9 no non-convergence, no CG cap | 0 and 0 | **held** |
| P9 adaptive repeat pairs zero at N = 200, a handful at N = 60 | means 56 (N = 200) and 69 (N = 60) per run at m = 32 | **missed** |

**What the misses have in common.** I predicted from Fisher information, which describes noise only.
Most misses come from something the information arithmetic leaves out: the fitted scale is
**systematically squeezed or stretched** (§5). This squeezes the scale at few comparisons and in the
random arm with the sharp reader, and stretches it in the adaptive arm at 8–32 comparisons. The random
arm with the sharp reader is also worse than its Fisher figure: most of its pairs are uninformative,
and positions are rebuilt from few effective comparisons. predictions.md's E1 note, that "the
simulation's random arm at large m mostly confirms this arithmetic", did not hold (*applied after review
(F8)*).

**Repeated pairs** (*corrected after review (F6)*). The greedy pairing in the adaptive arm leaves about
7% repeat pairs at m = 32 (N = 60) and 9% at m = 128 (N = 200), against my "a handful". The **random
arm repeats far more**, which this paragraph first left out:
- 22% of comparisons at N = 60, m = 32 (214 of 960);
- 26% at N = 200, m = 128.

In the simulation a repeat is an independent comparison; with a real reader it would not be. Every
projection in §3 therefore comes from a design the protocol now forbids. v2 reran them without repeats:
the ideal-pinned figures at 32 comparisons came out within 0.93–1.04 of v1's in the random arm at 60
passages (§12.3, Q9).

**A vacuous self-test check** (*applied after review (F12)*). v1's check "Swiss repeats counted …
reps_total >= 0" always passes. v2's corresponding check asserts that sit-outs occur when no new partner
is left.

## 5. Post-hoc finding: what two runs share (diag_span.py; not a prediction test)

The mean slope of recovered on true positions (1 = right span; below 1 squeezed; above 1 stretched;
first 5 replicates × 2 runs of the main grid's own seeds):

| cell | m = 2 | 4 | 8 | 16 | 32 | 64 | 128 |
|---|---|---|---|---|---|---|---|
| N = 60, s = 0.05, random | 0.24 | 0.43 | 0.71 | 0.92 | 1.04 | | |
| N = 60, s = 0.2, random | 0.49 | 0.78 | 0.97 | 1.04 | 1.03 | | |
| N = 200, s = 0.05, adaptive | 0.27 | 0.56 | 1.09 | 1.27 | 1.08 | 1.02 | 1.01 |
| N = 200, s = 0.1, adaptive | 0.41 | 0.78 | 1.22 | 1.34 | 1.16 | 1.05 | 1.02 |
| N = 200, s = 0.2, adaptive | 0.53 | 0.90 | 1.24 | 1.36 | 1.27 | 1.10 | 1.02 |

- **With few comparisons the prior squeezes the scale.** A passage with only a few, nearly certain
  outcomes is pulled toward the middle. *Applied after review (F1):* this is the known behaviour of a
  penalised paired-comparison fit under separation.
  - The reviewer counted the win graphs. They were strongly connected, which is when an unpenalised fit
    exists (Ford 1957), in 0 of 100 runs at N = 60 for s ≤ 0.1 and m ≤ 16, and in 0 of 20 at N = 200
    for s ≤ 0.1 and every m ≤ 32.
  - So the spread there is set by v1's prior, N(0.5, 0.5²) in scale units with s known. A real fit
    cannot use that prior.
- **Adaptive pairing at 8–32 comparisons stretches it by up to 36%.** I wrote that pairs are chosen
  because their current estimates are close and their outcomes then push them apart, a selection effect
  of the design. *Applied after review (F1):* **the run does not show that.** The random arm also
  stretches: the slope is 1.04 at s = 0.05, m = 32 and 1.04 at s = 0.2, m = 16. The outward bias of
  finite-sample estimates (the bias Firth 1993 corrects) is a plausible further cause. The cause is
  left open.
- **Both distortions come from the procedure acting on the passages, not from the comparator's noise,**
  so two runs and two readers share them. That is why E_S (and E_2) fell to 0.3–0.5 of E_T. E_S and E_2
  measure only the part that differs between runs.
- **Consequences.**
  - A real study's replicate measurement would understate the blur by a factor of that kind. How large
    it is depends on the fit and the pin actually used. v2: with the empirical-Bayes fit the unpinned
    replicate error is 2–6 times too small at 8 comparisons, while the pinned replicate error matches
    the pinned true error (0.92–1.01; §12).
  - Anchoring the scale (DESIGN.md §4: two fixed points, or the regression on the present reader's
    scores) removes the straight-line part of the distortion. E_A shows what remains: at m = 32 in the
    adaptive arm, E_A is close to E_L. So **pinning the scale is required, not optional**, and the
    blur to check is the error after pinning, plus the error of the pinning itself. E_A is an ideal
    pin, onto the truth (*F9*). v2 simulated the protocol's pins: the regression pin matches the ideal
    one, and the two-anchor pin has a floor of about 0.05 (§12). Both are consequences of the declared
    present reader (recheck R3).

## 6. Scale drift, and the identifiability table's independence assumption

The identifiability result (#29) measured how often the drawing is guessed wrong under **independent,
isotropic Gaussian blur at every record**. A pairwise reader's errors are not like that:
- **They are correlated along the scale.** Nearby passages share a slow drift: adaptive E_T/E_L = 2.2
  at s = 0.05, N = 200, m = 32. On top of that comes the shared bend of §5.
- **The bend is the same in every run and for every reader,** so it acts like a calibration distortion of
  the field (SCOPE §2.3). It changes routes and speeds systematically. Re-reading does not reveal it, and
  averaging does not remove it.

Therefore:
1. #29's table cannot be read with a pairwise reader's E_T, or its local E_L, standing in for "blur".
   Using E_T would treat shared error as independent, and I cannot say which way that misstates the
   wrong-drawing rate. Using E_L would ignore the bend.
2. If a protocol relies on a pairwise reader, it must rerun the synthetic twin (SCOPE §3.3) under the
   measured, correlated error model: local error, drift and a residual bend after pinning. SCOPE §2.4
   already requires this whenever the parts of the blur are correlated from look to look. This run
   shows they are, by construction of the method, even for a perfectly well-behaved comparator.
3. DESIGN.md §5.2's σ_look keeps the drift as its own term and counts it in full. That stays the
   conservative check. The bend after pinning (E_A against E_L) is a new, small calibration term that
   §5.2 does not yet carry.

## 7. Consequences for DESIGN.md and BLUR-STUDY.md

*Status (applied after review):* these corrections are applied in BLUR-STUDY.md (marked "applied after
the run, from RESULTS §7") and, for the pairing, in DESIGN.md §3 and §7. The review then changed three
of them:
- **The model check** compares the pinned measurement with v2's **pinned** replicate figure, not v1's
  E_S (F2).
- **The projection** uses v2's pinned errors, which already include the pin's own error, not v1's E_A
  (F1, F2).
- **Repeats are forbidden** in both documents (F6).

The text below is the proposal as first written.

- **BLUR-STUDY.md step 2, model check.** Compare the measured replicate error with the simulation's
  **E_S**, not its E_T. As written, the check would fail a perfectly model-conforming reader, because
  E_S/E_T falls as low as 0.6 at m = 8.
- **BLUR-STUDY.md check A, projection.** Project from the simulation's **E_A** (error after pinning) and
  E_L at the measured s, not from the measured E_S. Add the error of the pinning itself.
- **BLUR-STUDY.md step 5 and DESIGN.md §5.1 (reader bias).** A second reader detects a per-passage bias
  only when it is comparable to the comparator error. A bias of 0.01 under errors of 0.04 added at most
  0.002. Step 5 can bound the bias only to about the comparator error. "Build the fine reader" should
  therefore require the bias bound itself to be under the bar, not just the point estimate.
- **DESIGN.md §3 pairing.** Adaptive pairing was better than random at m ≥ 16 after pinning (E_A) in
  every cell, and worse before pinning in several. Its stretch needs the pinning. If adaptive pairing
  is used, the protocol should forbid repeat pairs outright, or count them as one comparison, since a
  real reader's repeats are not independent.
- **DESIGN.md §9 calls.** A hundredth needs well over 32 comparisons per passage even for the sharp
  simulated reader. The cost example there (m = 32) is therefore a lower bound for reaching the bar,
  not a plan.

## 8. What this establishes, and what it does not

**Establishes (simulation of a declared comparator only):**
- Under Thurstone case V with independent comparisons and the declared conversion, no setting in the
  brief's grid places passages to a hundredth of the cone's height. An **ideally** pinned scale (*F9*)
  reaches three hundredths with adaptive pairing at s ≤ 0.1, N = 200, m = 32. A hundredth needs m above
  128 even at s = 0.05. These figures come from v1's fit, with its prior tied to s, and from a design
  that counted repeated pairs (F1, F6). v2 re-measured them (§12): with honest pinning, three
  hundredths is reached by the sharp and middling readers at 32 (adaptive, 200), and a hundredth is
  still not reached at 128 (best 0.0150 scale, 0.0135 cone).
- The fitted scale is systematically squeezed or stretched by the method. Replicate runs and second
  readers do not see this, and it makes their error estimates low: by up to a factor of three at 2
  comparisons, and about 1.7 at most at 8 (*F10*).
- The errors are correlated along the scale, so #29's independent-blur table does not apply to such a
  reader without a twin run under the correlated model.

**Does not establish:**
- Anything about real readers. In particular, it does not establish that comparing is sharper than
  rating for them; at equal noise it is not (predictions.md E0, from the equations). The value of s for
  a real reader is unknown and is what BLUR-STUDY.md would measure.
- Anything about the conversion of scale units to cone units: 0.9 for height is declared, not adopted,
  and departure has none.
- Anything about the drawing. Will's ruling W-031 stands: "Keep the tent as the working default; let a
  test on real motion decide the drawing."

**The bar is unchanged.** W-032, as recorded in `theory/APPROVALS.jsonl`: Will answered "Ok" to the
head's offer to record his ruling in the words "positions known to a hundredth of the cone's height;
three hundredths only with five looks in a row." This run applies that bar. It does not move it, and it
adopts nothing.

## 9. The sequencing question for Will (plain words)

> Before the reader study places its passages, should we first fix how the readers' numbers will be
> turned into distances on the cone?
>
> Why it matters. Three of the passages that study places for testing are from Brutus's fifth, sixth
> and seventh essays on taxes. Those are three successive looks at one writer's stand on one subject:
> exactly what the motion test would later use. Once we have seen where they land, any choice we then
> make about turning numbers into distances could be bent, even without meaning to, toward one drawing.
> That choice comes close to choosing the drawing, because it sets the balance between moving toward
> fitting the Constitution and moving toward concrete claims.
>
> 1. Fix the conversion first, and record it, before the reader study runs.
> 2. Run the reader study first, and leave those three passages out of the motion test later.
>
> The head's pick: 1, fix the conversion before the reader study runs.

## 10. What was not run

- No model call; no real passage was read; no blur study.
- No anchored fit. The simulation's E_A is the best possible straight-line pinning, not the error of
  pinning on two anchors or on the present reader's scores. v2 simulated both real pins (§12).
- In v2: no pairwise direction axis; no paraphrase, ties, scale-dependent s or shared bias; the
  present reader only as a noisy rounding target; no rerun with the three changes v2 suggests.
- No position effect, ties, scale-dependent s, correlated repeat comparisons, paraphrases or shared
  bias in the comparator.
- No pairwise direction axis. No run at N other than 60 and 200, and no m above 32 at N = 60.
- No synthetic twin of #29 under the correlated error model (§6 item 2).
- *Updated after review:* the corrections of §7 are applied (see §7's status note).

## 11. Runtime accounting

| item | wall | CPU |
|---|---|---|
| `pairwise_sim.py` full run (8 workers; machine shared with #49) | 481.1 s | 2,432.8 s user + 15.5 s system (about 0.68 core-hours) |
| `diag_span.py` (post-hoc; 8 workers) | 80.0 s | 426.1 s user |
| before the run: `--selftest` (4 runs) | under 1 s each | |
| before the run: `--timing` (2 runs) | 4.0 s and 23.5 s | |
| `fisher_plan.py` (twice, plus one inline evaluation of its formulas at m = 64 and 128, disclosed in predictions.md), `check_predictions.py` | about 1 s each | |

The `pairwise_sim.py` run's parent process had a peak resident memory of 26 MB (`pairwise_sim_time.txt`;
workers not included). No installs, no GPU, no network.

## 12. Version 2: the run after review (tracker #50, #58)

```text
run: pairwise_sim_v2.py as committed at c7a6e99 (sha256 e4fb1135…b374), with predictions-v2.md committed
  there before the run (sha256 25c6cd57…ba355; the script printed both, HEAD c7a6e99 and "last commit
  touching predictions-v2.md: c7a6e99"). Untracked at start: only the redirect targets
  pairwise_sim_v2_output.txt and pairwise_sim_v2_time.txt.
started 15:33:18 CDT; ended 15:50:09; exit 0; 1,670 tasks on 8 workers; machine shared.
scored by: check_predictions_v2.py, written while the run was in progress, before any v2 figure was seen
  (bands copied from predictions-v2.md); output check_predictions_v2_output.txt.
```

v1 (§1–§11) stays as the record of the design that counted repeated pairs and used a prior tied to s.
v2 changes three things:
- **the fit:** empirical Bayes in the comparator's own units, never using s;
- **the design:** no repeated pairs, and odd pools;
- **the pins:** the protocol's own, PIN-R by regression and PIN-2 by two anchors.

It also adds display order and the two adversaries. Definitions are in predictions-v2.md §1.

### 12.1 What v2 changes about the answer

- **Still no setting reaches a hundredth of the cone's height** (0.0111 scale), with either pin, at any
  m up to 128.
  - The best honest figure, PIN-R, is **0.0150 scale = 0.0135 cone**. That is the sharp reader with
    nearest-partner pairing, 200 passages and 128 comparisons per passage.
  - At 32 comparisons it is **0.0213 = 0.019 cone**.
- **Ideal against honest pinning.**
  - The ideal-pinned figures for those cells are 0.0147 and 0.0212 in v2. In v1 they were 0.0129 and
    0.0165: v1 counted repeated pairs and used an s-tied prior.
  - **The regression pin costs almost nothing over an ideal pin** (0.0150 against 0.0147; 0.0213 against
    0.0212). *A declared consequence, not a finding about the pin (recheck R3):* the simulated present
    reader is unbiased, linear in the truth and dithered, so regressing on its means is nearly an oracle.
    A real present reader's calibration enters PIN-R whole.
  - **The two-anchor pin is much worse,** with a floor of about 0.05 at large m (0.051 at 128). It is set
    by the noise of the anchor's five-read target, which replicate runs cannot see. *Also a declared
    consequence (recheck R3):* the target at 3.2 steps with 0.5-step jitter has sd 0.063 scale over five
    reads, a 0.079 relative error in the unit, and the RMS of u × 0.079 over uniform u is 0.079/√3 ≈
    0.046. A real reader with little jitter would instead give a fixed rounding bias: round(3.2) = 3 is
    a 6% unit error.
- **Three hundredths with honest pinning** (0.0333 scale):
  - **sharp reader:** nearest-partner pairing, 200 passages, 32 comparisons (0.0213); random pairing
    needs 64 (0.0288);
  - **middling reader:** nearest-partner, 200, 32 (0.0332, just under); random needs 128 (0.0228);
  - **blunt reader:** nearest-partner, 200, 128 (0.0285).
- **At the study's 8 comparisons, the pinned error is 0.10–0.15 whatever the reader's sharpness.** The
  pin's slope barely tells the readers apart (0.30, 0.33, 0.42). The study should run at 16 comparisons
  or ask more pairs twice (proposed, BLUR-STUDY.md).
- **The like-with-like model check works.** The pinned replicate error is 0.92–1.01 of the pinned true
  error at 8 comparisons, in every pool and every s.
- **Nearest-partner pairing breaks the fit at 8 comparisons.**
  - The empirical-Bayes loop did not converge in any of 210 adaptive runs at 8 comparisons, and in only
    17 of 70 blunt-reader runs at 16.
  - The fitted spread collapses: τ̂·s is 0.005–0.034 against a true 0.29.
  - Random pairing converged in 1,794 of 1,800 study-regime runs and in every G2 run.
- **The two stops.**
  - **Counting convention (recheck R4; the same in DESIGN.md §2).**
    - Stops are counted per **run snapshot**: run A of one replicate at one reported number of
      comparisons.
    - "Good comparator" means the good comparator and the length comparator at γ = 0 only.
    - v2 has **3,500 good-comparator snapshots** (G1 1,800, G2 1,500, G3 200), from 1,220 distinct
      replicates.
  - **Length stop:**
    - fires in **199 of 200** snapshots at a strong length preference and **39 of 200** at a weak one;
    - false alarms: **32 of the 3,500** good-comparator snapshots (G1 21, G2 9, G3 2; 0.9%, as its
      p ≤ 0.01 implies).
  - **Order stop:**
    - fires in **50 of 50** always-first snapshots;
    - false alarms: **1 of the 3,500** good-comparator snapshots, at 4 comparisons in a pool of 31,
      where only about 6 pairs are asked twice;
    - none in the 2,900 snapshots at 8 or more comparisons.
  - (The earlier figures "2,400", "3,300" and "3,900" mixed units and counted the length comparators
    with the good one.)
- **The bar is unchanged.** "positions known to a hundredth of the cone's height; three hundredths only
  with five looks in a row." (W-032, as recorded.) Nothing is adopted.

### 12.2 Tables (scale units; cone = 0.9 × scale)

Full output: `pairwise_sim_v2_output.txt`; numbers: `pairwise_sim_v2_report.json`.

**The study-regime table re-indexed by the pool's spread relative to the noise (recheck R1; arithmetic
on the figures below, no rerun).**
- **Why re-index.** The fit is invariant when positions and s are scaled together. So b, E_R and E_RL,
  each divided by the pool's spread (sd of positions, 0.289 for v2's uniform pools), depend on spread/s
  (with N, m and the pool's shape), not on s alone.
- **How to read it.** This is the table BLUR-STUDY.md step 2 inverts. It holds only for pools shaped like
  v2's: uniform over the scale, with the two anchors at 0 and 0.8.

| pool | m | spread/s | b/spread | E_R/spread | E_RL/spread |
|---|---|---|---|---|---|
| 31 | 4 | 1.44 / 2.89 / 5.77 | 3.87 / 2.69 / 2.70 | 0.942 / 0.655 / 0.649 | 0.926 / 0.673 / 0.654 |
| 31 | 8 | 1.44 / 2.89 / 5.77 | 1.50 / 1.14 / 1.06 | 0.509 / 0.383 / 0.353 | 0.518 / 0.392 / 0.351 |
| 31 | 16 | 1.44 / 2.89 / 5.77 | 0.97 / 0.64 / 0.54 | 0.337 / 0.251 / 0.235 | 0.350 / 0.248 / 0.220 |
| 61 | 4 | 1.44 / 2.89 / 5.77 | 3.41 / 2.64 / 2.48 | 0.829 / 0.666 / 0.638 | 0.819 / 0.670 / 0.644 |
| 61 | 8 | 1.44 / 2.89 / 5.77 | 1.46 / 1.13 / 1.05 | 0.485 / 0.389 / 0.363 | 0.495 / 0.398 / 0.367 |
| 61 | 16 | 1.44 / 2.89 / 5.77 | 0.94 / 0.62 / 0.53 | 0.335 / 0.259 / 0.230 | 0.342 / 0.257 / 0.218 |

**What the re-indexed table shows.**
- **At 8 comparisons the pinned error is a third to a half of the pool's own spread,** whatever the
  reader.
- **b/spread barely separates spread/s of 2.89 from 5.77** (1.13 against 1.05).
- **A pool outside 1.44–5.77, or of another shape, gives NO PROJECTION.** That includes a narrow pool
  whose anchors still sit at the scale's ends. Rerunning with the study's own pool is a precondition
  to freeze, left for the next version.

**Study regime (G1: random round robin, pools of 31 and 61, 100 replicates × 2 runs).**

| pool | s | m | E_T* (s known) | E_A (ideal pin) | **E_R (PIN-R)** | E_RS (pinned replicate) | E_RL (pinned local) | E_2 (PIN-2) | E_2S | b/s | b | reversal | fits converged |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 31 | 0.05 | 4 | 0.2718 | 0.1533 | **0.1873** | 0.1832 | 0.1888 | 0.3326 | 0.2861 | 15.60 | 0.780 | 0.061 | 100/100 |
| 31 | 0.05 | 8 | 0.2455 | 0.1001 | **0.1019** | 0.0937 | 0.1013 | 0.1583 | 0.1322 | 6.13 | 0.306 | 0.049 | 100/100 |
| 31 | 0.05 | 16 | 0.2016 | 0.0688 | **0.0678** | 0.0542 | 0.0636 | 0.1124 | 0.0793 | 3.10 | 0.155 | 0.050 | 100/100 |
| 31 | 0.1 | 4 | 0.2542 | 0.1588 | **0.1891** | 0.1960 | 0.1944 | 0.3654 | 0.4109 | 7.76 | 0.776 | 0.086 | 100/100 |
| 31 | 0.1 | 8 | 0.2059 | 0.1059 | **0.1104** | 0.1085 | 0.1133 | 0.1922 | 0.1721 | 3.28 | 0.328 | 0.099 | 100/100 |
| 31 | 0.1 | 16 | 0.1401 | 0.0723 | **0.0725** | 0.0678 | 0.0716 | 0.1169 | 0.1059 | 1.84 | 0.184 | 0.096 | 100/100 |
| 31 | 0.2 | 4 | 0.2354 | 0.1781 | **0.2720** | 0.2818 | 0.2673 | 0.4415 | 0.4234 | 5.59 | 1.118 | 0.192 | 94/100 |
| 31 | 0.2 | 8 | 0.1671 | 0.1297 | **0.1470** | 0.1469 | 0.1496 | 0.2153 | 0.2216 | 2.17 | 0.433 | 0.189 | 100/100 |
| 31 | 0.2 | 16 | 0.1090 | 0.0927 | **0.0973** | 0.0964 | 0.1011 | 0.1570 | 0.1480 | 1.40 | 0.279 | 0.192 | 100/100 |
| 61 | 0.05 | 4 | 0.2707 | 0.1550 | **0.1842** | 0.1836 | 0.1859 | 0.2664 | 0.2412 | 14.34 | 0.717 | 0.049 | 100/100 |
| 61 | 0.05 | 8 | 0.2442 | 0.1012 | **0.1049** | 0.1012 | 0.1058 | 0.1566 | 0.1519 | 6.04 | 0.302 | 0.052 | 100/100 |
| 61 | 0.05 | 16 | 0.1992 | 0.0663 | **0.0663** | 0.0585 | 0.0630 | 0.1097 | 0.0859 | 3.07 | 0.153 | 0.053 | 100/100 |
| 61 | 0.1 | 4 | 0.2529 | 0.1575 | **0.1924** | 0.1930 | 0.1933 | 0.4776 | 0.5047 | 7.63 | 0.763 | 0.103 | 100/100 |
| 61 | 0.1 | 8 | 0.2055 | 0.1063 | **0.1123** | 0.1108 | 0.1148 | 0.1704 | 0.1585 | 3.28 | 0.328 | 0.104 | 100/100 |
| 61 | 0.1 | 16 | 0.1374 | 0.0737 | **0.0747** | 0.0712 | 0.0742 | 0.1168 | 0.1022 | 1.80 | 0.180 | 0.102 | 100/100 |
| 61 | 0.2 | 4 | 0.2307 | 0.1728 | **0.2394** | 0.2472 | 0.2365 | 0.3515 | 0.8062 | 4.92 | 0.985 | 0.162 | 100/100 |
| 61 | 0.2 | 8 | 0.1641 | 0.1249 | **0.1400** | 0.1411 | 0.1428 | 0.2120 | 0.2036 | 2.11 | 0.422 | 0.173 | 100/100 |
| 61 | 0.2 | 16 | 0.1053 | 0.0924 | **0.0967** | 0.0967 | 0.0987 | 0.1476 | 0.1376 | 1.35 | 0.270 | 0.181 | 100/100 |

**Projections without repeated pairs (G2; 50 replicates at 60, 20 at 200; × 2 runs).** Each cell: E_A (ideal pin) / **E_R (PIN-R)** / E_RL / E_2 (PIN-2); fits converged.


*Pool 60, random pairing*

| s | m = 8 | m = 16 | m = 32 |
|---|---|---|---|
| 0.05 | 0.0961 / **0.0999** / 0.1004 / 0.1597 | 0.0655 / **0.0657** / 0.0614 / 0.1087 | 0.0476 / **0.0473** / 0.0388 / 0.0881 |
| 0.1 | 0.1044 / **0.1107** / 0.1123 / 0.1727 | 0.0726 / **0.0736** / 0.0733 / 0.1122 | 0.0511 / **0.0510** / 0.0491 / 0.0831 |
| 0.2 | 0.1269 / **0.1415** / 0.1427 / 0.2500 | 0.0927 / **0.0967** / 0.0982 / 0.1537 | 0.0635 / **0.0645** / 0.0650 / 0.0987 |

*Pool 60, adaptive pairing*

| s | m = 8 | m = 16 | m = 32 |
|---|---|---|---|
| 0.05 | 0.1396 / **0.2634** / 0.1914 / 0.2232 (conv 0/50; no pin 20) | 0.0451 / **0.0449** / 0.0318 / 0.0844 | 0.0359 / **0.0356** / 0.0257 / 0.0714 |
| 0.1 | 0.1483 / **0.3286** / 0.2525 / 0.7526 (conv 0/50; no pin 17) | 0.0575 / **0.0589** / 0.0525 / 0.0977 | 0.0400 / **0.0398** / 0.0368 / 0.0741 |
| 0.2 | 0.1596 / **0.2086** / 0.2073 / 0.3284 (conv 0/50; no pin 14) | 0.1144 / **0.1124** / 0.1063 / 0.2764 (conv 17/50; no pin 21) | 0.0583 / **0.0595** / 0.0578 / 0.0979 |

*Pool 200, random pairing*

| s | m = 8 | m = 16 | m = 32 | m = 64 | m = 128 |
|---|---|---|---|---|---|
| 0.05 | 0.0952 / **0.0998** / 0.0996 / 0.1477 | 0.0630 / **0.0636** / 0.0613 / 0.0933 | 0.0424 / **0.0424** / 0.0379 / 0.0693 | 0.0288 / **0.0288** / 0.0248 / 0.0601 | 0.0182 / **0.0183** / 0.0157 / 0.0514 |
| 0.1 | 0.1021 / **0.1078** / 0.1091 / 0.1707 | 0.0707 / **0.0720** / 0.0715 / 0.1120 | 0.0505 / **0.0506** / 0.0487 / 0.0777 | 0.0342 / **0.0342** / 0.0325 / 0.0587 | 0.0228 / **0.0228** / 0.0217 / 0.0526 |
| 0.2 | 0.1235 / **0.1374** / 0.1388 / 0.2115 | 0.0913 / **0.0956** / 0.0966 / 0.1275 | 0.0666 / **0.0678** / 0.0674 / 0.0932 | 0.0474 / **0.0476** / 0.0472 / 0.0764 | 0.0336 / **0.0336** / 0.0330 / 0.0625 |

*Pool 200, adaptive pairing*

| s | m = 8 | m = 16 | m = 32 | m = 64 | m = 128 |
|---|---|---|---|---|---|
| 0.05 | 0.1376 / **0.1573** / 0.1485 / 0.2099 (conv 0/20; no pin 0) | 0.0403 / **0.0402** / 0.0283 / 0.0865 | 0.0212 / **0.0213** / 0.0154 / 0.0586 | 0.0151 / **0.0154** / 0.0126 / 0.0506 | 0.0147 / **0.0150** / 0.0123 / 0.0506 |
| 0.1 | 0.1470 / **0.1905** / 0.1786 / 1.0998 (conv 0/20; no pin 0) | 0.0565 / **0.0571** / 0.0490 / 0.0934 | 0.0332 / **0.0332** / 0.0290 / 0.0688 | 0.0213 / **0.0213** / 0.0200 / 0.0558 | 0.0193 / **0.0194** / 0.0185 / 0.0551 |
| 0.2 | 0.1581 / **0.2094** / 0.2031 / 0.3068 (conv 0/20; no pin 2) | 0.1612 / **0.2354** / 0.2211 / 0.4107 (conv 0/20; no pin 7) | 0.0573 / **0.0585** / 0.0546 / 0.0928 | 0.0357 / **0.0358** / 0.0346 / 0.0681 | 0.0285 / **0.0285** / 0.0279 / 0.0620 |

**Adversaries (G3: pool 61, 8 comparisons, s = 0.1).**

| comparator | replicates | length stop fires | order stop fires | mean reversal |
|---|---|---|---|---|
| good (γ = 0) | 200 | 2 | 0 | 0.100 |
| length-preferring, γ = 0.03 | 200 | 39 | 0 | 0.097 |
| length-preferring, γ = 0.1 | 200 | 199 | 0 | 0.087 |
| always-first | 50 | 0 | 50 | 1.000 (fit did not converge in any; no pin in all 50) |

### 12.3 Predictions-v2 against measurement (check_predictions_v2.py)

| prediction | measured | verdict |
|---|---|---|
| Q1 strongly connected share at 8 comparisons: 0 at s ≤ 0.1; ≤ 20% at s = 0.2 | 0 of 100 in every cell | **held** |
| Q2 E_T* (v2) / v1 E_T in 0.7–1.4 | 1.54–2.90 at s ≤ 0.1; 0.97–1.33 at s = 0.2 | **missed** (6 of 9): the empirical-Bayes fit squeezes far more than v1's prior (disclosed in predictions-v2 §3 before the run) |
| Q3 apparent unit b/s: 1.1–1.6 (s = 0.05, m = 8); 0.9–1.15 (s = 0.2, m = 16); falls toward 1 with m | 6.04; 1.35; falls at every s | **missed**, **missed**, **held** |
| Q4 E_R at 8 comparisons, pool 61 | 0.105, 0.112, 0.140, each in band | **held** |
| Q5 E_RS / E_R in 0.75–1.05 | 0.92–1.01 | **held** |
| Q6 inflation E_RS / E_S*: 1.1–1.6 (s = 0.05); 0.95–1.2 (s = 0.2) | 5.95–5.99; 2.05–2.10 | **missed**: the unpinned replicate is squeezed with the fit, so it is not a usable figure |
| Q7 E_2 / E_R in 1.3–2.5 | 1.46–1.74 | **held** |
| Q8 no NO PIN at m ≥ 8; ≤ 5% at m = 4, s = 0.05 | random: none; adaptive at m = 8: 14–20 of 50 (pool 60) and 2 of 20 (pool 200, s = 0.2); adaptive s = 0.2 at m = 16: 21 of 50 and 7 of 20; m = 4: 0 | **missed** (adaptive only) |
| Q9 no-repeat random E_A at m = 32 / v1, in 0.75–1.05 | 1.04, 0.99, 0.93 | **held** |
| Q10 adaptive pool 200: E_A at m = 128 in band (s = 0.05, 0.1); E_L in band; no E_A ≤ 0.0111 at m ≤ 32 | 0.0147, 0.0193, 0.0117; none; not reached at 128 (the one-in-three hit did not happen) | **held** |
| Q11 E_R at m = 32 (s = 0.05, adaptive, 200) in 0.015–0.03; no pinned cell reaches 0.0111 at m ≤ 32 or at 128 | 0.0213; none; none | **held** |
| Q12 length stop: ≥ 90% at γ = 0.1; 15–60% at 0.03; ≤ 3% at 0 | 99.5%, 19.5%, 1% | **held** |
| Q13 always-first stop 100%; good-comparator reversal 0.1–0.3; no false order stop; \|β̂\| < 1 | 100%; 0.049–0.192; 1 false stop (pool 31, s = 0.2, m = 4); max 0.55 | **held**, **missed** (sharp reader reverses less), **missed**, **held** |
| Q14 every fit converged; repeats 0; one sit-out per round in odd pools | adaptive m = 8 never converged, and adaptive s = 0.2 at m = 16 rarely; 6 of 100 at pool 31, s = 0.2, m = 4; always-first never; repeats 0; sit-outs exactly 1 | **missed**, **held**, **held** |

The headline predictions (Q10, Q11: no hundredth; Q4, Q5: the pinned figures and the like-with-like
check; Q12: the length stop) held. The misses are all about the fit's squeeze and the adaptive arm at
few comparisons. Predictions-v2 §3 disclosed before the run that Q3 would very likely miss.

### 12.4 What v2 establishes and what it does not

**Establishes (declared comparator, simulation only):**
- With the protocol's own regression pin and a fit that never uses s, no setting up to 128 comparisons
  per passage reaches a hundredth.
- The regression pin is as good as an ideal one. The two-anchor pin is not.
- The pinned like-with-like model check is calibrated.
- The length and order stops catch their adversaries at the stated rates, with false-alarm rates near
  1% and near 0.
- Nearest-partner pairing is unusable below 16 comparisons with this fit.

**Does not establish:** anything about real readers, their sharpness, a shared length preference, or the
drawing. The conversion to cone units stays declared. The three design changes it suggests (BLUR-STUDY
"proposed after v2") are not applied and need review.

### 12.5 Runtime (v2)

| item | wall | CPU |
|---|---|---|
| `pairwise_sim_v2.py` full run (8 workers; shared machine) | 1,010.7 s | 6,646.8 s user + 31.3 s system (about 1.85 core-hours) |
| before the run: `--selftest` (4 runs, the first failing on pure-noise data, then fixed) and one convergence probe (4 single fits) | about 2 s each; probe under 5 s | |
| before the run: `--timing` (1 run) | 59.6 s | |
| `check_predictions_v2.py` | under 1 s | |

Peak resident memory of the parent: 28 MB (`pairwise_sim_v2_time.txt`; workers not included). No
installs, no GPU, no network.

## Files

- **As committed at d5a31ad:** `brief.md`, `DESIGN.md`, `BLUR-STUDY.md`, `predictions.md`,
  `pairwise_sim.py`, `fisher_plan.py`, `fisher_plan_output.txt`.
- **From the run:** `pairwise_sim_output.txt`, `pairwise_sim_report.json`, `pairwise_sim_time.txt`.
- **Post-hoc:** `check_predictions.py`, `check_predictions_output.txt`, `diag_span.py`,
  `diag_span_output.txt`.
- **After review:** `review.md` (starscream); `predictions-v2.md` and `pairwise_sim_v2.py` (committed
  at c7a6e99 before the run); `pairwise_sim_v2_output.txt`, `pairwise_sim_v2_report.json`,
  `pairwise_sim_v2_time.txt`; `check_predictions_v2.py` and `check_predictions_v2_output.txt`.
- This file.

STATUS (v2, tracker #50 and #58): done, records/runs/20261027-pairwise-reader/ (RESULTS.md §12, pairwise_sim_v2_output.txt, pairwise_sim_v2_report.json, pairwise_sim_v2_time.txt, check_predictions_v2.py, check_predictions_v2_output.txt; DESIGN.md and BLUR-STUDY.md filled), not run: any model call or real reading, the blur study, the #29 twin under correlated error, a rerun with the three changes proposed after v2 (not applied; for review)

STATUS (as of the first run, kept for the record): done, records/runs/20261027-pairwise-reader/ (RESULTS.md, pairwise_sim_output.txt, pairwise_sim_report.json, pairwise_sim_time.txt, check_predictions.py, check_predictions_output.txt, diag_span.py, diag_span_output.txt), not run: any model call or real reading, the blur study, an anchored fit, the #29 twin under correlated error; §7 corrections proposed, not applied
